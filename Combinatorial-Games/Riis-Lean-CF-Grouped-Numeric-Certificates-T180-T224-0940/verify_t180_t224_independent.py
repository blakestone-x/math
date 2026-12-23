#!/usr/bin/env python3
"""Exact independent replay of Riis T180/T224 integer certificates.

Uses Python integers, independently computes tag sets, reconstructs the
stated 768-bit integer interval recurrence, and verifies containment via
a separate tighter 1024-bit outward rational-series enclosure.
This is a numeric replay, not a Lean build or a real theorem proof.
"""
from pathlib import Path
import re, sys, hashlib, math
from collections import Counter
D=1<<768
H=1<<1024
M=50000000000000000000000000000000000000000000000002

def ceildiv(a,b): return -(-a//b)
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()

# Reconstruct formal integer series exactly.
def formal_series(scale, lo, hi, rlo, rhi, a, b, r):
    sl=sh=0
    for k in range(r):
        den=a*k+b
        sl+=lo//den
        sh+=ceildiv(hi,den)
        lo=lo*rlo//scale
        hi=ceildiv(hi*rhi,scale)
    return sl,sh,lo,hi

def formal_atanh(n,d,r):
    lo,hi,_,tail=formal_series(D,D*n//d,ceildiv(D*n,d),
                                  D*n*n//(d*d),ceildiv(D*n*n,d*d),2,1,r)
    return 2*lo,2*hi+4*tail
beta=formal_atanh(1,31,90)
two=formal_atanh(1,3,272)

# Independent exact rational-term summation, no rounded-power recurrence.
# For atanh(t) sum t^(2k+1)/(2k+1) and bound tail by t^(2r+1)/(1-t^2).
def tight_atanh(n,d,r):
    lo=hi=0
    num,den=n,d
    for k in range(r):
        a,b=H*num,den*(2*k+1)
        lo+=a//b
        hi+=ceildiv(a,b)
        num*=n*n; den*=d*d
    tail=ceildiv(H*num*d*d,den*(d*d-n*n))
    return 2*lo,2*(hi+tail)
bb=tight_atanh(1,31,130)
tt=tight_atanh(1,3,340)
for F,T in ((beta,bb),(two,tt)):
    assert F[0]*H<=T[0]*D<=T[1]*D<=F[1]*H

def formal_interval(z,o,p,q):
    r=768//(4*o+z//11)+2
    lo,hi=D*p//q,ceildiv(D*p,q)
    sl,sh,_,tail=formal_series(D,lo,hi,lo,hi,1,1,r)
    return sl*D//beta[1],ceildiv((sh+ceildiv(16*tail,15))*D,beta[0])

# Separate precision with exact multiplier p/q applied at every step,
# rather than replacing the multiplier by fixed-point approximations.
# Bound positive tail of -log(1-x) by x^(r+1)/(1-x).
def tight_interval(z,o,p,q):
    r=1024//(4*o+z//11)+4
    lo,hi=H*p//q,ceildiv(H*p,q)
    sl=sh=0
    for k in range(1,r+1):
        sl+=lo//k
        sh+=ceildiv(hi,k)
        lo=lo*p//q
        hi=ceildiv(hi*p,q)
    tail=ceildiv(hi*q,q-p)
    return sl*H//bb[1],ceildiv((sh+tail)*H,bb[0])

def read_rows(root,T):
    pref=f"RiisCFResidueT{T}Grouped"
    master=root/(pref+"Formal.lean")
    txt=master.read_text()
    rdef=re.search(r"^def R : List ResRow := (.*)$",txt,re.M).group(1)
    gids=[int(j) for j in re.findall(pref+r"G(\d+)\.R",rdef)]
    assert gids==list(range(len(gids)))
    ends=list(map(int,re.search(r"^def ends : List Nat := \[([^]]*)\]",txt,re.M).group(1).split(",")))
    ptxt=(root/(pref+"Params.lean")).read_text()
    P,Q,g=[int(re.search(rf"^def {name} : Nat := (\d+)",ptxt,re.M).group(1)) for name in ("P","Q","g")]
    rows=[]
    for j in gids:
        src=(root/(pref+f"G{j}.lean")).read_text()
        chunks={int(i):[tuple(map(int,r)) for r in re.findall(r"⟨(\d+),(\d+),(\d+),(\d+)⟩",body)] for i,body in re.findall(r"^def chunk(\d+) : List ResRow := \[([^]]*)\]",src,re.M)}
        rdef=re.search(r"^def R : List ResRow := (.*)$",src,re.M).group(1)
        cids=list(map(int,re.findall(r"chunk(\d+)",rdef)))
        assert cids==list(range(len(chunks)))
        rows.extend(r for i in cids for r in chunks[i])
    return master,ends,P,Q,g,rows,len(gids)

def check(root,T,E,pair):
    master,ends,P,Q,g,rows,groups=read_rows(root,T)
    assert 0<Q and math.gcd(P,Q)==1
    assert abs(4*two[0]*Q-P*beta[1])*Q<=beta[1]
    assert abs(4*two[1]*Q-P*beta[0])*Q<=beta[0]
    # Verify independently tighter enclosure too.
    assert abs(4*tt[0]*Q-P*bb[1])*Q<=bb[1]
    assert abs(4*tt[1]*Q-P*bb[0])*Q<=bb[0]
    assert 2*M*D<g*Q and 2*D*Q<=(1<<E)*g
    pows=[15**z for z in range(11*T+1)]
    tags={(z,o) for o in range(1,T//4+1) for z in range(1,11*T+1)
          if (1<<(4*(z+o))) <= (pows[z]<<T)}
    expected_ends=[max((z for z in range(1,11*T+1)
                        if (z,o) in tags),default=0) for o in range(1,T//4+1)]
    actual=Counter((z,o) for z,o,_,_ in rows)
    assert set(actual)==tags and set(actual.values())=={1}
    assert ends==expected_ends
    lowmargin=D; highmargin=D; gap=D; inversions=0
    prev=None
    width=0
    for z,o,lo,hi in rows:
        p,q=pows[z],1<<(4*(z+o))
        l,h=formal_interval(z,o,p,q)
        a,b=Q*l,Q*h
        assert a//D==b//D and a%D==lo and b%D==hi
        assert g<=lo<=hi and hi+g<=D
        # Strict independent high-precision interval contained in exact
        # formal scaled endpoints a,b, compare cross products.
        L,U=tight_interval(z,o,p,q)
        assert a*H<=Q*L*D<=Q*U*D<=b*H, (T,z,o)
        lowmargin=min(lowmargin,lo); highmargin=min(highmargin,D-hi)
        width=max(width,hi-lo)
        if prev is not None:
            if lo<prev[0]: inversions+=1
            gap=min(gap,lo-prev[1])
            if pair: assert prev[1]+g<=lo
        prev=(lo,hi)
    print(f"T{T} groups={groups} rows={len(rows)} tags={len(tags)} all unique; exact endpoints/coverage PASS")
    print(f"T{T} master_sha={sha(master)}; recurrence and independent 1024-bit rational enclosure PASS")
    print(f"T{T} pairMode={pair} inversions={inversions} min_adj_gap/g={gap/g:.12g} low/g={lowmargin/g:.12g} high/g={highmargin/g:.12g} max_width/g={width/g:.12g}")
    print(f"T{T} gQ/(2MD)={(g*Q)/(2*M*D):.12g} 2^E*g/(2DQ)={((1<<E)*g)/(2*D*Q):.12g}")
if __name__=="__main__":
    root=Path(sys.argv[1] if len(sys.argv)>1 else ".")
    txt=(root/"RiisDyadicNumericFormal.lean").read_text()
    for name,val in (("logBeta",beta),("logTwo",two)):
        assert tuple(map(int,re.search(rf"^def {name}:Nat×Nat:=\((\d+),(\d+)\)",txt,re.M).groups()))==val
    check(root,180,212,False)
    check(root,224,241,True)
