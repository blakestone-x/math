"""Finite non-geometric independent seam/owner stress tests."""
from collections import Counter
from itertools import product
from random import Random
from fractions import Fraction as F
from math import isqrt
rng=Random(2046)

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
    charged=Counter()
    for v in H:
        for u in flank[v]:
            if v>=u or v not in flank[u] or (v,u) in internal:continue
            slots=[(s,x) for x,y in ((v,u),(u,v)) for s in N[x] if s in A and pair(s,y) in unit]
            seam=sum(pair(*L) in seams for L in slots)
            assert (len(slots),seam) in ((2,0),(1,1))
            if seam:
                s,x=slots[0]
                y=v+u-x
                assert s in forks and x in forks
                pivot,=[z for z in high[x] if pair(x,z) in D]
                ix=N[x].index(s)
                assert y==N[pivot][ix]
                charged[y]+=1
                C['other end also fork']+=int(y in forks)
            C["seam" if seam else "ordinary"]+=1
    assert all(t<=2 for t in charged.values())
    C['two demands']+=sum(t==2 for t in charged.values())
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

for h in range(4,8):
    C=Counter()
    for shape in product(range(3),repeat=h):
        if not any(shape[i] and shape[i-1] for i in range(h)):continue
        C["orientations"]+=1
        for i in range(24):
            opts=[i]*h if i<4 else [rng.randrange(4) if rng.getrandbits(1) else rng.randrange(4,84) for _ in range(h)]
            audit(shape,opts,C)
    print(h,dict(sorted(C.items())))

# If G>0, rationalization gives G <= b-a/4.
# Full closed [0,1]^2 in equal cells. L1=tangent(first arctan),
# L2=tan(xi/2).  L1<=B/A, L2<=v/d by directed square roots.
m,d=16,10**6
upper=F(0)
for i,j in product(range(m),repeat=2):
    z=abs(i-j)+1
    A=isqrt(d*d*(4*m*m-z*z))
    B=(i+1)*d
    r=isqrt((m*m+i*j)*d*d)//m
    v=isqrt(d*d*(2*d-r)//(2*d+r))+1
    assert A*d>B*v
    ratio=F(max(2*m,4*(j+1)-i),4*m)
    upper=max(upper,ratio*F(B*d+A*v,A*d-B*v))
assert upper < F(911,1000)
print("Guard B: 256 rectangles, upper",upper)


# One empty shared junction, two seam bills. Build all records of
# which of the two opposite supports can supply a neighbor after
# each request. Include unmarked optional neighbor records as uncertainty.
for b, marked, left, right in product(range(3),range(2),range(2),range(2)):
    if not left+right:continue
    for u,v in product(range(2),repeat=2):
        if left and u or right and v:continue
        z=2-u-v if b==2 and marked else 0
        # Both requests => no ordinary uses. With one request the other
        # end has <=1 ordinary use debiting a single; the assignment
        # excludes its corresponding opposing support if b=2 and marked.
        for a1,a2 in product(range(2),repeat=2):
            if a1*left+a2*right:continue
            if b==2 and marked and (a1*u or a2*v):continue
            m=a1+a2
            assert 8-2*m+m+z-2*(b+1+marked)>=left+right
print("empty vacancies with two fork ends PASS")
