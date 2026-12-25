from itertools import product
from random import Random
from fractions import Fraction as F
from collections import defaultdict
rng=Random(260703260)
def choices(j):
    r,d,l,e=j
    return range(r,d-l+2)
def loads(T,jobs,starts):
    return [sum(e for (r,d,l,e),s in zip(jobs,starts) if s<=t<s+l) for t in range(1,T+1)]
def step(b,d,bc,bl,lin,lout):
    return min(bc,b+min(bl,lin*max(0,d)+min(0,d)/lout))
def oracle(T,jobs,forecast,bat):
    b0,bc,bl,li,lo=bat
    best=None
    for starts in product(*[choices(j) for j in jobs]):
        b=b0
        for f,e in zip(forecast,loads(T,jobs,starts)):
            b=step(b,f-e,bc,bl,li,lo)
            if b<0: break
        else:
            if best is None or b>best: best=b
    return best
def dp(T,jobs,forecast,bat,count=False):
    b0,bc,bl,li,lo=bat
    H=max([d-r+1 for r,d,l,e in jobs]+[1])
    vals=sorted(set(e for r,d,l,e in jobs))
    J=len(vals) if count else 1
    if count and not vals: J=1; vals=[F(1)]
    z=(0,)*(H*J)
    bucket=defaultdict(list)
    for j in jobs: bucket[j[0]].append(j)
    D={z:b0}
    def retain(M,p,b):
        if p not in M or b>M[p]: M[p]=b
    for t in range(1,T+1):
        for j in bucket[t]:
            r,d,l,e=j
            c=vals.index(e) if count else 0
            E={}
            for p,b in D.items():
                for s in choices(j):
                    q=list(p)
                    for v in range(s,s+l): q[(v-t)*J+c] += 1 if count else e
                    retain(E,tuple(q),b)
            D=E
        E={}
        for p,b in D.items():
            e=sum(p[c]*vals[c] for c in range(J)) if count else p[0]
            q=step(b,forecast[t-1]-e,bc,bl,li,lo)
            if q>=0: retain(E,p[J:]+(0,)*J,q)
        D=E
    return D.get(z)
def greedy(T,jobs,forecast):
    fixed=[0]*(T+1); flex=[[] for _ in range(T+1)]
    for r,d,l,e in jobs:
        if l!=1 or d-r>1: raise ValueError()
        if d==r: fixed[r]+=e
        else: flex[r].append(e)
    rem=0
    for t in range(1,T+1):
        c=forecast[t-1]-fixed[t]-rem
        if c<0: return False
        S={0}
        for e in flex[t]: S |= {x+e for x in S if x+e<=c}
        rem=sum(flex[t])-max(S)
    return rem==0
# Orientation/temporal equality for all choices.
checks=0
for _ in range(500):
    T=rng.randint(2,6); m=rng.randint(0,8)
    edges=[]
    for j in range(m):
        a,b=sorted(rng.sample(range(1,T+1),2)); edges.append((a,b,rng.randint(1,2)))
    q=[rng.randint(0,2) for _ in range(T)]
    base=[sum(w for a,b,w in edges if a<t<b) for t in range(1,T+1)]
    forecast=[b+2-x for b,x in zip(base,q)]
    jobs=[(a,b,b-a,w) for a,b,w in edges]
    for mask in product((0,1),repeat=m):
        starts=[a+z for (a,b,w),z in zip(edges,mask)]
        E=loads(T,jobs,starts)
        orient=[0]*T
        for (a,b,w),z in zip(edges,mask): orient[(a,b)[z]-1]+=w
        assert E==[x+y for x,y in zip(base,orient)]
        assert all(x<=y for x,y in zip(E,forecast))==all(x+y<=2 for x,y in zip(orient,q))
        checks+=1
print('orientation instances=500 all-assignment identities=',checks)
# Unit no-battery greedy vs exhaustive
for _ in range(1000):
    T=rng.randint(1,7); jobs=[]
    for j in range(rng.randint(0,9)):
        r=rng.randint(1,T); d=min(T,r+rng.randint(0,1)); jobs.append((r,d,1,rng.randint(1,7)))
    fore=[rng.randint(0,10) for _ in range(T)]
    assert greedy(T,jobs,fore)==(oracle(T,jobs,fore,(F(0),F(0),F(0),F(1),F(1))) is not None)
print('unit greedy vs exhaustive=1000')
# Full battery general horizon test, exact rationals, both DP representations
for _ in range(1000):
    T=rng.randint(1,7); jobs=[]
    for j in range(rng.randint(0,7)):
        r=rng.randint(1,T); d=rng.randint(r,T); l=rng.randint(1,d-r+1); e=rng.choice([F(1,2),F(1),F(3,2),F(2)])
        jobs.append((r,d,l,e))
    fore=[F(rng.randint(-2,10),2) for _ in range(T)]
    bc=F(rng.randint(0,8),2); b0=bc*rng.choice([F(0),F(1,2),F(1)])
    bat=(b0,bc,F(rng.randint(0,8),2),rng.choice([F(1),F(2,3),F(1,2)]),rng.choice([F(1),F(3,4),F(1,2)]))
    o=oracle(T,jobs,fore,bat)
    assert o==dp(T,jobs,fore,bat)==dp(T,jobs,fore,bat,True)
print('battery max-terminal DP both representations vs exhaustive=1000')
