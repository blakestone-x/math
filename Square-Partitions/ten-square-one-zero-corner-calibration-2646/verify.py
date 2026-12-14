"""Integer-only verifier for the 2618 five-zero Cox packet."""
from collections import defaultdict, Counter
from itertools import combinations, product
from math import comb

def reflect(v,s,t):
    kind,x,y=v
    return kind,x*s,y*t

def nodes(symbol):
    sign={'-':-1,'+':1,'0':0}
    return tuple((z[0],sign[z[1]],sign[z[2]])for z in symbol.split())

I=nodes('A-0 A+0 B++ D++ D-+ B-+')
J=nodes('A+0 B+- S+- S++ B++')
H=nodes('D++ T++ T-+ D-+')
K=nodes('B++ S++ W++ T++ D++')
rows={}
def polygon(label,base,s,t):
    L=base if s*t>0 else base[::-1]
    rows[label]=tuple(reflect(v,s,t)for v in L)
for t in (1,-1):
    polygon(('I',0,t),I,1,t)
    polygon(('H',0,t),H,1,t)
for s in (1,-1):
    polygon(('J',s,0),J,s,1)
for s,t in product((1,-1),repeat=2):
    polygon(('K',s,t),K,s,t)
assert len(rows)==10

def support_board(N):
    edges=[(('A',-1,0),('A',1,0))]
    for s,t in product((1,-1),repeat=2):
        aa,bb,dd,ss,tt=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
        edges += [(aa,bb),(bb,dd),(bb,ss),(dd,tt)]
    edges += [(('D',1,t),('D',-1,t))for t in (1,-1)]
    labels=list(rows)
    W=list(dict.fromkeys(u for e in edges for u in e))
    I0={v:i for i,v in enumerate(W)}
    IDX={frozenset(e):i for i,e in enumerate(edges)}
    V=[(I0[u],I0[v])for u,v in edges]
    dual=[[]for _ in edges]
    relations=[[]for _ in W]
    for j,(l,face)in enumerate(rows.items()):
        for i,v in enumerate(face):
            u,w=face[i-1],face[(i+1)%len(face)]
            if v[0]in'ABD':relations[I0[v]].append((IDX[frozenset((u,v))],IDX[frozenset((v,w))]))
            k=IDX.get(frozenset((v,w)))
            if k is not None:dual[k].append(j)
    assert all(len(B)==2 for B in dual)
    D=[(u,v)for u,v in dual]
    off=[]
    adjacency=[[]for _ in W]
    for j,(x,y)in enumerate(V):
        adjacency[x].append((j,y));adjacency[y].append((j,x))
    for x,rel in enumerate(relations):
        if not rel:
            assert len(adjacency[x])==1
            off.append({adjacency[x][0][0]:0});continue
        assert len(rel)==3
        o={rel[0][0]:0}
        for _ in range(3):
            for a,b in rel:
                if a in o:o[b]=(o[a]-4)%12
        assert len(o)==3==len(set(o.values()))
        off.append(o)
    bridge=[(off[u][i]+6-off[v][i])%12 for i,(u,v)in enumerate(V)]
    def anchor(x):
        k,s,t=W[x]
        if k=='S':return (0,s),6 if s==1 else 0
        if k=='T':return (1,t),(-3*t)%12
        return None
    assert len(W) == 18
    wh={i:anchor(i) for i in range(len(W)) if anchor(i) is not None}
    uv=[(1,0),(1,1),(1,1),(0,1),(-1,1),(-1,1),(-1,0),(-1,-1),(-1,-1),(0,-1),(1,-1),(1,-1)]
    pcuts=[]
    for k in range(1,(1<<10)-1):
        if not k&1:continue
        a=sum(1<<e for e,(i,j) in enumerate(D)if ((k>>i)&1)!=((k>>j)&1))
        if a not in pcuts:pcuts.append(a)
    # Minimal-by-inclusion cuts suffice for exclusion.
    pcuts=sorted(pcuts,key=int.bit_count)
    mini=[]
    for a in pcuts:
        if not any(a&b==b for b in mini):mini.append(a)
    assert min(map(int.bit_count,mini))==3
    need=[3 if i[0]=='I' else 2 if i[0]in'JH'else 1 for i in labels]
    dg=[sum(1<<e for e,ij in enumerate(D)if i in ij)for i in range(10)]
    def flavor(m):
        if any((s & ~m).bit_count()<k for s,k in zip(dg,need)):return 'positive face-area arc floor',False
        lone=[]
        for l,L in rows.items():
            e=[IDX.get(frozenset((v,w)))for v,w in zip(L,L[1:]+L[:1])]
            if l[0]=='J':
                AB=[j for j in e if j is not None and {u[0]for u in edges[j]}==set('AB')]
                assert len(AB)==2
                if all(m>>j&1 for j in AB):return 'coincident same-wall arms of a side cell',False
            elif l[0]=='I':
                assert len(e)==6 and all(j is not None for j in e)
                if (m&sum(1<<j for j in e)).bit_count()==3 and any(
                    all(m>>e[(i+k)%6]&1 for k in range(3))for i in range(6)):
                    return 'I triangle with a four-corner merge',False
            elif l[0]=='K':
                P=[j for j in e if j is not None and not m>>j&1]
                if len(P)==1:
                    if {u[0]for u in edges[P[0]]}!=set('BD'):
                        return 'lone terminal arc at a corner',False
                    lone.append(l)
        if any(a[1]==b[1] or a[2]==b[2]for a,b in combinations(lone,2)):
            return 'adjacent lone-BD corners',False
        if any(m&b==b for b in mini):return 'disconnected pressure support',False
        comp=[-1]*18; angle=[0]*18; clusters=[]
        for u in range(18):
            if comp[u]!=-1:continue
            comp[u]=len(clusters)
            group=[u]
            for v in group:
                for j,w in adjacency[v]:
                    if not m>>j&1:continue
                    a,b=V[j]
                    s=1 if v==a else -1
                    d=(angle[v]+s*bridge[j])%12
                    if comp[w]==-1:
                        comp[w]=len(clusters);angle[w]=d;group.append(w)
                    elif angle[w]!=d:return 'inconsistent turn along zero cycle',False
            clusters.append(group)
        if any(not m>>e&1 and comp[u]==comp[v]for e,(u,v)in enumerate(V)):
            return 'positive edge with zero chord',False
        tangent=False
        for group in clusters:
            if len(group)<=1:continue
            walls={}
            shifts=set()
            for u in group:
                if u in wh:
                    (a,s),b=wh[u]
                    if a in walls and walls[a]!=s:return 'opposite wall tips',False
                    walls[a]=s
                    shifts.add((b-angle[u])%12)
            if len(shifts)>1:return 'incompatible wall-normal phases',False
            z=next(iter(shifts),0)
            rays=[]
            for u in group:
                for j,v in adjacency[u]:
                    if m>>j&1:continue
                    a=(angle[u]+off[u][j]+z)%12
                    if any(uv[a][i]*s>0 for i,s in walls.items()):return 'outward ray at contracted wall vertex',False
                    rays.append(a)
            if len(rays)!=len(set(rays)):tangent=True
        return 'not excluded',tangent
    def stronger(m):
        for l,L in rows.items():
            if l[0]!='K':continue
            j=labels.index(l)
            P=dg[j]&~m
            if P.bit_count()!=1:continue
            a=l[2]
            H=dg[labels.index(('H',0,a))]&~m
            if H.bit_count()!=3:return False
        return True
    def components(m):
        par=list(range(len(W)))
        def r(x):
            while par[x]!=x:
                x=par[x]
            return x
        for j,(u,v) in enumerate(V):
            if m>>j&1:par[r(u)]=r(v)
        return [r(i) for i in range(len(W))]
    def force_span(m):
        C=components(m)
        walls=defaultdict(set)
        for tip,wall in wh.items():walls[C[tip]].add(wall[0])
        f=[]
        for l,L in rows.items():
            if l[0]=='H':continue
            visited=set()
            for v in L:
                if v[0]=='W':visited.update(((0,v[1]),(1,v[2])))
                else:visited.update(walls[C[I0[v]]])
            if any({(i,1),(i,-1)} <= visited for i in (0,1)):
                f.append(l)
        return tuple(f)
    def two_by_two(m):
        return all((dg[labels.index(('H',0,z))]&~m).bit_count()==2 for z in (1,-1))
    counts=Counter(); kept=[]
    for active in combinations(range(19),N):
        m=sum(1<<e for e in active)
        why,_=flavor(m)
        counts[why]+=1
        if why!='not excluded':continue
        counts['discrete']+=1
        if not stronger(m):continue
        counts['cap']+=1
        if two_by_two(m) and force_span(m):continue
        kept.append(m)
    assert sum(v for k,v in counts.items() if k not in ('discrete','cap'))==comb(19,N)
    return tuple(kept),counts

from fractions import Fraction
from math import isqrt
from pathlib import Path
import json
import sys

def mask(es):
    return sum(1<<j for j in es)

E=[(('A',-1,0),('A',1,0))]
for s,t in product((1,-1),repeat=2):
    a,b,d,v,w=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
    E.extend(((a,b),(b,d),(b,v),(d,w)))
E.extend((('D',1,t),('D',-1,t)) for t in (1,-1))
IDX={frozenset(e):i for i,e in enumerate(E)}
assert len(E)==len(IDX)==19
ALL=(1<<19)-1
LAB=list(rows)
LF=(1<<10)-1

def wall_side(a,b):
    if a[0] in 'SW' and b[0] in 'SW' and a[1]==b[1]:
        assert a[1] in (-1,1)
        return int(a[1]>0)
    if a[0] in 'TW' and b[0] in 'TW' and a[2]==b[2]:
        assert a[2] in (-1,1)
        return 2+int(a[2]>0)
    raise AssertionError((a,b))

wall_order=nodes('W-- T-- T+- W+- S+- S++ W++ T++ T-+ W-+ S-+ S--')
wall_expected=Counter(zip(wall_order,wall_order[1:]+wall_order[:1]))
wall_found=Counter()
WALL=[]
EDGE_USE=[[]for _ in E]
for fi,f in enumerate(LAB):
    w=0; face=rows[f]
    for a,b in zip(face,face[1:]+face[:1]):
        e=IDX.get(frozenset((a,b)))
        if e is None:
            wall_found[a,b]+=1
            w|=1<<wall_side(a,b)
        else:
            EDGE_USE[e].append((fi,1 if E[e]==(a,b)else-1))
    WALL.append(w)
assert wall_found==wall_expected and len(wall_found)==12
assert all(len(u)==2 and u[0][0]!=u[1][0] and u[0][1]==-u[1][1]for u in EDGE_USE)
DUAL=[(u[0][0],u[1][0])for u in EDGE_USE]

# Machin's identity + alternating terms. The two sums bound pi below.
def atan_part(q,n):
    return sum((Fraction((-1)**j,(2*j+1)*q**(2*j+1))for j in range(n)),Fraction(0))
PI=Fraction(3141592653589,10**12)
assert 16*atan_part(5,10)-4*atan_part(239,9)>PI
S=10**10
LIMIT=Fraction(106,25)

def fl(x):
    return (x*S).numerator//(x*S).denominator

def iso(k,factor):
    v=PI*factor*k*S*S/10
    return isqrt(v.numerator//v.denominator)

def wall_mask(q):
    w=0
    for j in range(10):
        if q>>j&1:w|=WALL[j]
    return w

def cut_support(q):
    return mask(j for j,(a,b) in enumerate(DUAL) if ((q>>a)^(q>>b))&1)

def components_cut(D):
    incident=defaultdict(list)
    for j in range(19):
        if D>>j&1:
            for a in E[j]:incident[a].append(j)
    assert all(len(es) in (1,2) for es in incident.values())
    assert all(len(es)==2 if a[0] in 'ABD' else len(es)==1 for a,es in incident.items())
    remaining={j for j in range(19)if D>>j&1};out=[]
    while remaining:
        seed=min(remaining);remaining.remove(seed);J=[seed]
        for j in J:
            for a in E[j]:
                for k in incident[a]:
                    if k in remaining:J.append(k);remaining.remove(k)
        out.append(mask(J))
    assert not any(a&b for a,b in combinations(out,2)) and sum(out)==D
    return tuple(out)

ALL_CUTS={}
ONE_CUT={}
for q in range(1,LF):
    if not q&1:continue
    D=cut_support(q);assert D and D not in ALL_CUTS
    parts=components_cut(D)
    n=min(q.bit_count(),10-q.bit_count())
    lower=min(S,iso(n,1))  # public 2599 v3
    for side in (q,LF^q):
        k=side.bit_count();W=wall_mask(side);n=W.bit_count()
        if n==0:lower=max(lower,iso(k,4))
        elif n==1:lower=max(lower,iso(k,2))
        elif n==2 and W&3 and W&12:lower=max(lower,iso(k,1))
    if len(parts)==1:
        deg=Counter(v for j,e in enumerate(E)if D>>j&1 for v in e)
        ends=[u for u,d in deg.items()if d==1]
        assert len(ends)in (0,2)
        if ends:
            a,b=ends
            assert a[0]in 'ST' and b[0]in 'ST'
            if a[0]==b[0] and a[1 if a[0]=='S' else 2]!=b[1 if b[0]=='S' else 2]:
                lower=max(lower,S)  # opposite-wall endpoints
        ONE_CUT[D]=lower
    ALL_CUTS[D]=(lower,parts)
assert len(ALL_CUTS)==511 and len(ONE_CUT)==103
assert all(C in ONE_CUT for _,parts in ALL_CUTS.values()for C in parts)

def requirements(zeros):
    p=ALL^zeros;D={}
    def add(k,l):
        assert k>0 and k&p==k and l>0
        D[k]=max(D.get(k,0),l)
    for k,(lower,parts) in ALL_CUTS.items():
        add(k&p,max(lower,sum(ONE_CUT[C]for C in parts)))
    # Additional sparse-face interior lengths from public 2606, Section 1.
    for f in LAB:
        vs=rows[f]
        original=[(i,j)for i,(a,b)in enumerate(zip(vs,vs[1:]+vs[:1]))
                  if (j:=IDX.get(frozenset((a,b)))) is not None]
        live=[(i,j)for i,j in original if p>>j&1]
        k=mask(j for i,j in live)
        if f[0]=='H' and len(live)==2:
            dd,=[j for i,j in original if E[j][0][0]==E[j][1][0]=='D']
            add(k,S if not (k>>dd&1)else fl(Fraction(5,6)))
        if f[0]=='J' and len(live)==2:
            t=[{u[0]for u in E[j]}for _,j in live]
            if t==[{'A','B'},{'A','B'}]:add(k,fl(Fraction(95,100)))
            elif {'A','B'}in t and {'B','S'}in t:
                ap,bs=[next(j for _,j in live if {u[0]for u in E[j]}==f)for f in ({'A','B'},{'B','S'})]
                B1=next(v for v in E[ap] if v[0]=='B')
                B2=next(v for v in E[bs] if v[0]=='B')
                add(k,fl(Fraction(115,100)if B1==B2 else Fraction(93,100)))
            else:raise AssertionError((zeros,f,live))
        if f[0]=='I' and len(live)==3:
            a=[i for i,_ in live]
            gaps=sorted((a[(i+1)%3]-a[i])%6 for i in range(3))
            assert gaps in ([2,2,2],[1,2,3])
            add(k,fl(Fraction(7,5)if gaps==[2,2,2]else Fraction(153,100)))
    return D

def mirror(m,s,t):
    return mask(IDX[frozenset(reflect(v,s,t)for v in E[j])]for j in range(19)if m>>j&1)


from fractions import Fraction as F
P=10**9
LIM=F(106,25)
CONTROL=(307642,181448,119502,261174,249282,181448,119502,261174,249282,181448,119502,261174,249282,181448,119502,261174,249282,338225,338225)

def hull(L):
    assert len(L) in (8,16,32,40)
    assert all(isinstance(r,list) and len(r)==2 and all(type(t)is int for t in r)for r in L)
    Z=sorted(set(map(tuple,L)))
    def det(a,b,c):
        return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def chain(Z):
        H=[]
        for a in Z:
            while len(H)>1 and det(*H[-2:],a)<=0:H.pop()
            H.append(a)
        return H[:-1]
    X=chain(Z)+chain(Z[::-1])
    assert len(X)>=3
    return X

def wulff(m,V):
    assert len(V)==10
    K=[hull(U)for U in V]
    A2=[sum(x*b-y*a for (x,y),(a,b)in zip(Z,Z[1:]+Z[:1]))for Z in K]
    assert min(A2)>0
    tests=0
    for j,(u,v) in enumerate(DUAL):
        if (m>>j)&1:continue
        a,b=K[u],K[v]
        for x,y in a:
            for s,t in b:
                assert (x-s)**2+(y-t)**2<=P*P
                tests+=1
    B=sum(max(a*x+b*y for j in range(10)if (WALL[j]>>w)&1 for x,y in K[j])
          for w,(a,b)in enumerate(((-1,0),(1,0),(0,-1),(0,1))))
    val=F(sum(isqrt(a//5)for a in A2)-B,P)
    assert val>LIM
    return val,tests


def prove_corner(V,up,a,b,corner):
    K=[hull(q) for q in V]
    def norm(e):
        f,g=DUAL[e]
        t=max((x-u)**2+(y-v)**2 for x,y in K[f] for u,v in K[g])
        a=isqrt(t)
        return a+int(a*a<t)
    assert all(norm(k)<=P for k in range(19) if k not in (2,3,4))
    KA=LAB.index(('K',1,1))
    assert KA==6 and {KA,LAB.index(('J',1,0))}==set(DUAL[3]) and {KA,LAB.index(('H',0,1))}==set(DUAL[4])
    dirs=((-1,0),(1,0),(0,-1),(0,1))
    def support(f,w):
        a,b=dirs[w]
        return max(a*x+b*y for x,y in K[f])
    M=[max(support(f,w) for f in range(10) if WALL[f]>>w&1 and (w not in (1,3) or f!=KA)) for w in range(4)]
    C=[norm(3)-P,norm(4)-P,support(KA,1)-M[1],support(KA,3)-M[3]]
    area2=[sum(x*b-y*a for (x,y),(a,b) in zip(Z,Z[1:]+Z[:1])) for Z in K]
    assert min(area2)>0
    L=sum(isqrt(a//5) for a in area2)-sum(M)-up
    assert type(up)is int and 25*L>106*P
    print('Calibration [',str(a),',',str(b),'] floor',L,'/ 10^9.')
    corner['check_corner'](a,b,[F(c,P) for c in C],F(up,P))
    return F(L,P)

def check(a,b,M,C,profiles,corner):
    B,d=support_board(1)
    assert len(B)==d['cap']==d['discrete']==19
    O={min(mirror(m,s,t) for s,t in product((1,-1),repeat=2)) for m in B}
    assert O=={1,2,4,8,16,131072}
    assert all(mirror(m,s,t) in B for m in O for s,t in product((1,-1),repeat=2))
    assert len(a)==1 and sorted(r[0] for r in b)==[1,2,8,16]
    m,c,t=a[0]
    assert m==131072 and c>0 and t
    f=requirements(m)
    assert all(q in f and q&m==0 and type(w)is int and w>0 for q,w in t)
    assert len({q for q,w in t})==len(t)
    assert c==max(sum(w for q,w in t if q>>j&1) for j in range(19))
    stat=F(sum(w*f[q] for q,w in t),c*S)
    assert stat>LIM
    print('One-zero signed support: 19 raw, 19 retained, 6 exact reflection orbits.')
    z=[(wulff(m,V),m) for m,V in b]
    print('One static signed cut; 4 pure hulls,',sum(t for (_,t),m in z),'vertex-pair squares.')
    print('Static lower floor:',str(stat),'; weakest pure hull:',str(min((x,m) for (x,_),m in z)[0]))
    assert M==4 and M in O
    q=requirements(M)
    assert [e for e,T in C]==[3,4]
    for j,W in C:
        assert all(a in q and type(w)is int and w>0 and not a>>j&1 for a,w in W)
        assert all(sum(w for a,w in W if a>>e&1)<=10**6 for e in range(19))
        assert sum(w*q[a] for a,w in W)>3547*10**13

    Jp=LAB.index(('J',1,0)); Hp=LAB.index(('H',0,1)); Kp=LAB.index(('K',1,1))
    assert set(EDGE_USE[3])=={(Kp,1),(Jp,-1)}
    assert set(EDGE_USE[4])=={(Hp,1),(Kp,-1)}
    # Independent public 2625 pressure bounds in units of 6p/pi.
    caps=(138421339047,108358412676,31739906132,185131109676)
    rates=(13843,10836,3174,18514)
    assert all(a<b*10**7 for a,b in zip(caps,rates))
    print('Two exact cut arc ceilings < .693; four public pressure caps rounded strictly outward.')
    corner['check_absent']()
    D0=[(F(l),F(h)) for l,h,_,_ in profiles]
    assert D0==sorted(D0)
    assert D0[0][0]==-3 and D0[-1][1]==3
    assert all(l<h for l,h in D0) and all(h==l1 for (_,h),(l1,_) in zip(D0,D0[1:]))
    zz=[(prove_corner(V,u,F(l),F(h),corner),F(l),F(h)) for l,h,V,u in profiles]
    print('Weakest pressure-corner floor:',str(min(zz)[0]))
    # Positive control based on the published 2544 root box.
    P0=10**43
    rad=F(1,10**31)
    C=F(1195019093714830446985551248367590380271662,P0)
    u=F(692240933901991561862548628242878182203714,P0)
    t=F(3771093417428292431866729578360072453989661,P0)
    assert C-rad>F(239,2000)
    assert 6*(u+t+2*rad)<F(43,50)*PI
    assert len(CONTROL)==19 and min(CONTROL)>0 and 25*sum(CONTROL)<106*10**6
    for g,d in requirements(0).items():
        assert S*sum(a for j,a in enumerate(CONTROL) if g>>j&1)>=10**6*d
    print('2544 control: BD > .1195 and its normalized right/top turn difference < .86, not 1.')
    print('Every exactly-one-zero support is rejected at L <= 106/25.')

def main():
    import runpy
    assert __debug__
    d=Path(__file__).resolve().parent
    a=json.loads((d/'static.json').read_text(encoding='utf8'))
    b=json.loads((d/'hulls.json').read_text(encoding='utf8'))
    M,C=json.loads((d/'caps.json').read_text(encoding='utf8'))
    keys=('corner-a.json','corner-b.json')
    profiles=sum([json.loads((d/k).read_text(encoding='utf8')) for k in keys],[])
    check(a,b,M,C,profiles,runpy.run_path(str(d/'corner.py')))
if __name__=='__main__':
    main()
