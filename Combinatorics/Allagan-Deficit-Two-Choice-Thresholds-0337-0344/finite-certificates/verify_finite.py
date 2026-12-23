#!/usr/bin/env python3
"""Solver-free exact verifier of finite complete-bipartite choice thresholds.

Build finite.cpp with a C++17 compiler in this directory. Run the enumerator
and compare its output to the supplied finite-{ell}.log. This script reruns it
unless --logs-only is passed, then independently reconstructs all witness/cover
signature capacities and verifies the positive rational dual certificates.
"""
import itertools as it,math,json,sys,subprocess
from collections import defaultdict,Counter
from fractions import Fraction
from pathlib import Path

def count_mult(h,cap):
    return math.prod(math.comb(c,x) for x,c in zip(h,cap))

def verify_profile(record):
    L=record['L'];p=[tuple(x) for x in record['p']];j0=record['j0']
    assert len(p)==L
    a=sum(t[0] for t in p);b=sum(t[1] for t in p)
    assert a<=b<=L and 0<=j0<=L-b
    cap=[v for u,v,g in p for v in (g,u-g,v-g,L-u-v+g)]+[j0,L-a-j0,L-b-j0]
    assert min(cap)>=0 and all(sum(cap[4*i:4*i+4])==L for i in range(L))
    groupby=defaultdict(list)
    for k,t in enumerate(p):groupby[t].append(k)
    groups=list(groupby.values())
    # Profiles sorted by triples, so each group is consecutive.
    assert [x for g in groups for x in g]==list(range(L))
    def canon(h):
        return tuple(v for G in groups for w in sorted(tuple(h[4*i:4*i+4]) for i in G) for v in w)+tuple(h[-3:])
    def actual_orbit_count(h):
        m=count_mult(h,cap)
        for G in groups:
            multiplicities=Counter(tuple(h[4*i:4*i+4]) for i in G)
            m*=math.factorial(len(G))//math.prod(math.factorial(v) for v in multiplicities.values())
        return m
    # Independently enumerate minimal hitting-set signatures by the private-list criterion.
    # Each block contributes a nonempty one- or two-color choice. A two-color block
    # must use two distinct exclusive-center categories; otherwise one color
    # cannot have a private list. Outside colors must have private center lists.
    choices=[]
    for i in range(L):
        local=[tuple(int(j==k) for j in range(4)) for k in range(4) if cap[4*i+k]]
        if cap[4*i+1] and cap[4*i+2]:local.append((0,1,1,0))
        choices.append(local)
    outside=[(a,b,c) for a,b,c in it.product((0,1),repeat=3)
             if all(x<=k for x,k in zip((a,b,c),cap[-3:])) and a+b+c<=2]
    masks=[(1<<i)|((1<<L) if j in (0,1) else 0)|((1<<(L+1)) if j in (0,2) else 0)
           for i in range(L) for j in range(4)]+[(1<<L)|(1<<(L+1)),1<<L,1<<(L+1)]
    allmask=(1<<(L+2))-1
    W={tuple(h):Fraction(q) for h,q in record['Y']}
    assert len(W)==len(record['Y']) and all(q>=0 and h==canon(h) for h,q in W.items())
    Hcnt=defaultdict(int);Ccnt={};loadnum=defaultdict(Fraction);forced=0
    for perblock in it.product(*choices):
        if sum(sum(x)>1 for x in perblock)>1:continue # at most one doubly occupied block in any minimal set
        for out in outside:
            h=tuple(v for w in perblock for v in w)+out
            inds=[i for i,v in enumerate(h) if v]
            if len(inds)>L+2:continue
            seen=0
            for i in inds:seen|=masks[i]
            if seen!=allmask:continue
            if any(__import__('functools').reduce(int.__or__,[masks[j] for j in inds if i!=j],0)==allmask for i in inds):continue
            mult=count_mult(h,cap)
            if len(inds)==L:forced+=mult;continue
            hc=canon(h);Hcnt[hc]+=mult
            weight=W.get(hc,Fraction(0))
            if not weight:continue
            for drop in it.combinations(inds,len(inds)-L):
                c=list(h)
                for i in drop:c[i]=0
                cc=canon(c)
                if cc not in Ccnt:Ccnt[cc]=actual_orbit_count(cc)
                loadnum[cc]+=mult*weight
    assert forced==record['forced']
    assert all(h in Hcnt for h in W)
    assert all(n==actual_orbit_count(h) for h,n in Hcnt.items())
    # Aggregating cover incidences by C orbits: divide by the actual orbit size;
    # every actual C in that orbit has equal load because weights are invariant.
    assert all(v<=Ccnt[c] for c,v in loadnum.items())
    total=sum(W[h]*Hcnt[h] for h in W)
    U=L**L-2*(L-1)**L+(L-2)**L+L*(L-2)**(L-2)
    lower=forced+math.ceil(total)
    assert lower>=U and lower==record['lower']
    return lower

def verify_l(L,base,logs_only=False):
    path=base/f'finite-{L}.log'
    log=path.read_text()
    if not logs_only:
        binary=base/'finite-verify'
        run=subprocess.run([str(binary),str(L)],check=True,capture_output=True,text=True)
        assert run.stdout==log,(L,'enumeration replay differs')
    U=L**L-2*(L-1)**L+(L-2)**L+L*(L-2)**(L-2)
    seen=set();svals=[];tval=None;ccount=None
    for line in log.splitlines():
        a=line.split()
        if a[0]=='S':
            assert int(a[4])>U and int(a[5])==U
            svals.append(int(a[2]))
        elif a[0]=='T':
            assert int(a[3])>U*L*L and int(a[4])==U*L*L
            tval=int(a[3])
        elif a[0]=='T_CAND':raise AssertionError('unexpected T candidate')
        elif a[0]=='C_CAND':
            _,l,num,ast,bst,j0,raw=a;assert int(l)==L
            assert int(num)<=U*L*L
            p=tuple(tuple(map(int,t.split(','))) for t in raw.split(';') if t)
            seen.add((p,int(j0)))
        elif a[0]=='C':ccount=int(a[3])
    assert sorted(svals)==list(range(6)) and tval is not None and ccount==len(seen)
    cert=json.loads((base/f'finite-C-cert-{L}.json').read_text())
    assert len(cert)==len(seen)
    assert {(tuple(tuple(t) for t in c['p']),c['j0']) for c in cert}==seen
    for c in cert:
        assert c['L']==L
        low=verify_profile(c)
        print(f'PASS ell={L}, profile={c["p"]}, outside_shared={c["j0"]}, lower={low}')
    print(f'PASS exact threshold t2({L})={U}')

if __name__=='__main__':
    base=Path(__file__).resolve().parent
    args=sys.argv[1:];logs_only='--logs-only' in args
    ls=[int(x) for x in args if x!='--logs-only'] or [6,7,8]
    if not logs_only:
        subprocess.run(['g++','-O3','-std=c++17',str(base/'finite.cpp'),'-o',str(base/'finite-verify')],check=True)
    for L in ls:verify_l(L,base,logs_only)

