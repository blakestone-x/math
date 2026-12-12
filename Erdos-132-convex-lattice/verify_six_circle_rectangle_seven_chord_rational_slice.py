# Imports the frozen generic rectangle proof and its exact 24,674-pair ledger.
from sympy import QQ
from verify_six_circle_rectangle_seven_chord_reduction import (
    a, q, F, D, O, ints, sig, curves, same_coord, eq, reflect, squared, C1,
)

from fractions import Fraction as QF
from itertools import combinations,product
from functools import lru_cache
from collections import defaultdict,Counter
from sympy import Poly, Symbol

def fraction(x):
    return QF(int(x.numerator),int(x.denominator))
def chart(a0,q0):
    D0=1+q0*q0-a0*q0
    H0=4-a0*a0
    assert D0>0 and H0>0
    b0=2*D0-H0
    c0=a0*D0-q0*H0
    cm0=a0*b0-c0
    cvals=[a0*cm0-b0,cm0,b0,c0,a0*c0-b0]
    C0=[a0*D0,2*D0,a0*D0,cm0,b0,c0]
    E0=[-2*D0,0,2*D0,2*(a0*q0-D0+2-a0*a0),2*(2*q0-a0),2*(q0*q0-1)]
    olds=[2-a0,4-a0*a0]+[2-v/D0 for v in cvals]
    if len(set(olds))!=7 or min(olds)<=0:return None
    Co=[x/(2*D0) for x in C0];Si=[QF(x)/(2*D0) for x in E0]
    assert all(x*x+H0*y*y/4==1 for x,y in zip(Co,Si))
    return H0,Co,Si,olds,b0/D0
def sq(V,W,H0):
    p=V[0]-W[0];r=V[1]-W[1]
    return p*p/4+r*r/H0
def witness_geometry(a0,q0):
    H0,C0,E0,O,b0=chart(a0,q0);old=set(O)
    anchors=list(zip([2*x for x in C0],[H0*y/2 for y in E0]))
    assert {sq(V,W,H0) for V,W in combinations(anchors,2)}==old
    opts={}
    for i,j,k in ((0,1,4),(0,2,5),(1,2,3)):
        cj,ck=C0[j]-C0[i],C0[k]-C0[i]
        ej,ek=E0[j]-E0[i],E0[k]-E0[i]
        G=cj*ek-ck*ej
        assert G
        wx,xx,wy,yy=ek/G,-ej/G,-ck/G,cj/G
        for I,J,K in product(range(7),repeat=3):
            I0,J0,K0=O[I],O[J],O[K]
            p,r=I0-J0,I0-K0
            X,Y=wx*p+xx*r,wy*p+yy*r
            A=I0+C0[i]*X+E0[i]*Y
            if A in (1,2) or A-1!=X*X/4+Y*Y/H0:continue
            V=(X,Y)
            assert [sq(V,anchors[l],H0) for l in (i,j,k)]==[I0,J0,K0]
            N={sq(V,W,H0) for W in anchors}-old
            if len(N)>1:continue
            W=(b0*X/2+E0[4]*Y,H0*E0[4]*X/4-b0*Y/2)
            assert ({sq(W,Z,H0) for Z in anchors}-old)==N
            new=next(iter(N),None)
            for Z in (V,W):
                if Z in opts:assert opts[Z]==new
                opts[Z]=new
    opts[(QF(0),QF(0))]=None if 1 in old else QF(1)
    W=[Z for Z,n in opts.items() if n is None]
    ns={QF(1)}|{n for n in opts.values() if n is not None}|{sq(Z,U,H0) for Z,U in combinations(W,2)}
    cap=0;best=None
    for n in sorted(ns):
        A=[Z for Z,m in opts.items() if m is None or m==n]
        if len(A)<=cap:continue
        edges={i:set() for i in range(len(A))}
        for i,j in combinations(range(len(A)),2):
            d=sq(A[i],A[j],H0)
            if d in old or d==n:
                edges[i].add(j);edges[j].add(i)
        def go(S,V):
            nonlocal cap,best
            if len(V)>cap:
                cap=len(V);best=(tuple(A[i] for i in V),n)
            while len(V)+len(S)>cap:
                i=S.pop()
                go(S&edges[i],V+[i])
        go(set(range(len(A))),[])
    assert best is not None
    V,n=best
    assert all(sq(W,(0,0),H0)!=1 for W in V)
    assert {sq(Z,U,H0) for Z,U in combinations(anchors+list(V),2)}<=old|{n}
    return cap,best

def exact_generic_cap(f,rows):
    vertices=[]
    for V,n,_,_ in rows:
        for W in (V,reflect(V)):
            for X,L in vertices:
                if same_coord(f,X,W):
                    L.append(n)
                    break
            else:vertices.append((W,[n]))
    one=(F.one,F.one)
    old=[(c,D) for c in O]
    center=(F.zero,F.zero,F.one)
    vertices.append((center,[None] if any(eq(f,one,r) for r in old) else [one]))
    wildcard=[V for V,L in vertices if None in L]
    choices=[one]+[n for V,L in vertices for n in L if n is not None]
    choices += [squared(V,W) for V,W in combinations(wildcard,2)]
    best=0
    for n in choices:
        live=[V for V,L in vertices if None in L or any(eq(f,n,m) for m in L)]
        for k in range(best+1,len(live)+1):
            for U in combinations(live,k):
                if all(any(eq(f,squared(V,W),m) for m in old+[n]) for V,W in combinations(U,2)):
                    best=k;break
    return best
generic_caps={sig(f):(f,exact_generic_cap(f,L)) for f,L in curves.values()}
assert Counter(k for f,k in generic_caps.values())==Counter({1:111,2:1})
assert [f for f,k in generic_caps.values() if k==2]==[a-1]
print('only generic cap-two curve: a=1',flush=True)

def rational_roots(f0):
    f0=f0.monic()
    k=sig(f0)
    if k not in root_cache:
        if f0.is_ground:root_cache[k]=()
        elif f0.degree()==1:root_cache[k]=(-f0.get((0,),QQ.zero),)
        else:root_cache[k]=tuple(QQ.convert(c) for c in Poly.from_dict(dict(f0),qq0,domain=QQ).ground_roots())
    return root_cache[k]
def check_case(a0,q0):
    K=a0,q0
    if K not in Tested:
        Tested[K]=witness_geometry(a0,q0)
    return Tested[K]
q_anchors=set()
angular=defaultdict(list)
for f,g in ints.values():
    angular[sig(f)].append((f,g))
print('ledger first-factor count',len(angular),flush=True)
qq0=Symbol('q')
root_cache={}
Tested={}
max_denom=8
As=sorted({QF(r,d) for d in range(1,max_denom+1) for r in range(-2*d+1,2*d)})
stats=Counter(); nontrivial=[]
for a0 in As:
    av=QQ(a0.numerator,a0.denominator)
    ledger=set(); candidates=set()
    @lru_cache(maxsize=None)
    def valid(qv):
        return chart(a0,fraction(qv)) is not None
    G0={}
    def evalg(g):
        s=sig(g)
        if s not in G0:G0[s]=g.evaluate(a,av)
        return G0[s]
    for L in angular.values():
        f=L[0][0]
        f0=f.evaluate(a,av)
        if f0:
            for qv in rational_roots(f0):
                if qv in ledger or not valid(qv):continue
                if any(evalg(g).evaluate(0,qv)==0 for _,g in L):
                    ledger.add(qv)
        else:
            for _,g in L:
                g0=evalg(g);assert g0
                for qv in rational_roots(g0):
                    if valid(qv):ledger.add(qv)
    stats['physical raw ledger pairs']+=len(ledger)
    q_reps={min(fraction(qv),a0-fraction(qv)) for qv in ledger}
    stats['t-inversion ledger representatives']+=len(q_reps)
    for q0 in sorted(q_reps):
        cap,wit=check_case(a0,q0)
        stats['ledger cap '+str(cap)]+=1
        if cap>=2:
            nontrivial.append((a0,q0,cap,wit))
            if len(nontrivial)<=15 or cap>2:print('FEASIBLE',a0,q0,cap,wit,flush=True)
    if As.index(a0)%6==5:print('progress',As.index(a0)+1,'of',len(As),a0,dict(stats),flush=True)
print('SLICE COMPLETE',len(As),dict(stats),len(nontrivial),'cache',len(root_cache),flush=True)

assert len(As)==87
assert stats==Counter({'physical raw ledger pairs':86,'t-inversion ledger representatives':43,
                       'ledger cap 1':39,'ledger cap 2':3,'ledger cap 3':1})
assert {(A,Q) for A,Q,K,wit in nontrivial if K==2}=={
    (QF(1),QF(-2)),(QF(1),QF(-1,2)),(QF(1),QF(1,3))}
assert [(A,Q) for A,Q,K,wit in nontrivial if K==3]==[(QF(-5,3),QF(-4,3))]
win=next(wit for A,Q,K,wit in nontrivial if K==3)
assert win[1]==QF(44,45)
assert set(win[0])=={(QF(-14,15),QF(-11,45)),(QF(8,15),QF(22,45)),(QF(-1,5),QF(11,90))}
