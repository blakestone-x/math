"""Finite non-geometric independent seam/owner stress tests."""
from collections import Counter
from itertools import product
from random import Random
from fractions import Fraction as F
rng=Random(2043)

def pair(a,b): return (a,b) if a<b else (b,a)
def neighbors(seq):
    return {x:(seq[i-1],seq[(i+1)%len(seq)]) for i,x in enumerate(seq)}
def audit(shape,opts,C):
    h=len(shape)
    B=[[i] for i in range(2*h)]
    for i,s in enumerate(shape):
        if s: B[i+(s-1)*h].append(i+2*h)
    A=set(sum(B,[]))
    seams={pair(*b) for b in B if len(b)==2}
    forks={v for i in range(h) if shape[i] for v in B[i]+B[i+h]}
    D={pair(x,y) for i in range(h) for x in B[i] for y in B[i+h]}
    unit=set()
    lists=[[] for _ in B]
    internal=set()
    t=3*h
    for i,o in enumerate(opts):
        a,b=B[i][-1],B[i+1][0]
        c,e=B[i+h][-1],B[(i+h+1)%(2*h)][0]
        X=lists[i];Y=lists[i+h]
        if o<4:
            if o&1:unit.add(pair(a,e))
            if o&2:unit.add(pair(b,c))
        else:
            path,bits=divmod(o-4,16)
            for step in ('2','201','210','22','21021')[path]:
                if step!='0':X.append(t);t+=1
                if step!='1':Y.append(t);t+=1
                unit.add(pair(X[-1],Y[-1]))
            for j,E in enumerate(((a,Y[0]),(c,X[0]),(b,Y[-1]),(e,X[-1]))):
                if bits>>j&1:unit.add(pair(*E))
        for x,y in product([a]+X+[b],[c]+Y+[e]):
            L=pair(x,y)
            if L not in D:
                assert L not in internal
                internal.add(L)
    H=[v for b,s in zip(B,lists) for v in b+s]
    N=neighbors(H)
    assert len(N)==len(H)
    high={v:set() for v in H}
    for x,y in D|unit: high[x].add(y);high[y].add(x)
    flank={}
    for v in H:
        flank[v]={u for z in high[v] for u in N[z] if u not in high[v]}
        assert len(flank[v])==2
    for v in H:
        for u in flank[v]:
            if v>=u or v not in flank[u] or (v,u) in internal:continue
            slots=[(s,x) for x,y in ((v,u),(u,v)) for s in N[x] if s in A and pair(s,y) in unit]
            seam=sum(pair(*L) in seams for L in slots)
            assert (len(slots),seam) in ((2,0),(1,1))
            if seam:
                assert (v in forks) != (u in forks)
            C["seam" if seam else "ordinary"]+=1
    for j,s in enumerate(shape):
        if s: continue
        # Retain facing leaves on both sides, independently for this owner.
        retained={x[0] for x in B if len(x)==1}
        for k,b in enumerate(B):
            if len(b)==2:
                retained.add(b[-1] if (k+1)%h==j else b[0])
        reduced=neighbors([x for x in H if x not in A or x in retained])
        assert len(retained)==2*h
        shared=bool(shape[j-1] and shape[(j+1)%h])
        for x in (j,j+h):
            assert N[x]==reduced[x]
            assert high[x]&A<=retained
            C["double" if shared else "other"]+=1
    C["masks"]+=1

for h in range(4,10):
    C=Counter()
    for shape in product(range(3),repeat=h):
        if shape.count(0)>h-2 or any(shape[i] and shape[i-1] for i in range(h)):continue
        C["orientations"]+=1
        for i in range(48):
            opts=[i]*h if i<4 else [rng.randrange(4) if rng.getrandbits(1) else rng.randrange(4,84) for _ in range(h)]
            audit(shape,opts,C)
    print(h,dict(sorted(C.items())))

# Synthetic first-leaf circle data. Count sign pairs only after the
# transverse plane test; include tangent cases in the scan.
trials=feasible=tangent=0
for ib,id in product(range(1,101),range(1,100)):
    b,delta=F(ib,100),F(id,100)
    x=(b**2+delta)/(2*b)
    if x>1: continue
    y2=1-x*x
    tangent+=int(y2==0)
    for D in (F(101,100),F(21,20)):
        H2=D**2-b**2/4
        # UX^2-D^2=1-bx-2Hy. Compute sign by squared comparison.
        assert H2>0 and 1-b*x>0
        possible=[sgn for sgn in (-1,1) if sgn>0 and 4*H2*y2>=(1-b*x)**2]
        assert len(possible)<=1
        trials+=1
        feasible+=len(possible)
print("pruning sign pairs, surviving positives, tangent data",trials,feasible,tangent)
