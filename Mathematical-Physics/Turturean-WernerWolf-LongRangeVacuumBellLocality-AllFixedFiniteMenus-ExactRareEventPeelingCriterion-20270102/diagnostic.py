"""Exact rational diagnostic of the rare-event peeling and base completion.
This exercises the constructive algebra on several nonsignalling tables with
two widely separated rarity levels. It is not a proof of the uniform theorem.
Only the standard library is required.
"""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
import random
rng = random.Random(20270102)

# Places 0,1 belong to Alice; 2,3 to Bob. Each local menu has four outcomes.
X,Y=range(2),range(2,4)
A=tuple(product(range(4),repeat=4))
pairs=tuple(product(X,Y))
def cell(W,x,y,i,j):
    return sum((v for l,v in W.items() if l[x]==i and l[y]==j),F(0))
def marg(P,x,i):
    if x in X:return sum(P[x,2,i,j] for j in range(4))
    return sum(P[0,x,j,i] for j in range(4))
def add(W,l,v):
    assert v>=0
    if v: W[tuple(l)]+=v
def mass(W):return sum(W.values(),F(0))
def make_table(seed):
    delta=F(1,10**4); eta=F(1,10**40)
    rs={}
    for x in range(4):
        t=F(2+((seed+x)%5),10)
        rs[x]=[t-delta-eta,1-t,delta,eta]
    P={(x,y,i,j):rs[x][i]*rs[y][j] for x,y in pairs for i,j in product(range(4),repeat=2)}
    def rectangle(x,y,i,j,v):
        for u,z,sgn in [(i,j,1),(0,0,1),(i,0,-1),(0,j,-1)]:
            P[x,y,u,z]+=sgn*v
    for x,y in pairs:
        rectangle(x,y,3,2,eta/F(10+seed%5))
        rectangle(x,y,2,3,eta/F(11+seed%7))
        rectangle(x,y,3,3,eta*eta/F(2))
        rectangle(x,y,2,2,delta*delta/F(3))
        rectangle(x,y,1,1,F(rng.randrange(-3,4),1000))
    assert min(P.values())>0
    for x,y in pairs:
        assert sum(P[x,y,i,j] for i,j in product(range(4),repeat=2))==1
        assert [sum(P[x,y,i,j] for j in range(4)) for i in range(4)]==rs[x]
        assert [sum(P[x,y,i,j] for i in range(4)) for j in range(4)]==rs[y]
    return P
def peel(P,r):
    """All settings mark outcome r rare; higher labels are 0,...,r-1."""
    H=range(r); W=defaultdict(F)
    d={(x,y):max(H,key=lambda j:P[x,y,r,j]) for x,y in pairs}
    e={(x,y):max(H,key=lambda i:P[x,y,i,r]) for x,y in pairs}
    for x,y in pairs:
        l=[0]*4
        l[x]=l[y]=r
        for a in X:
            if a!=x:l[a]=e[a,y]
        for b in Y:
            if b!=y:l[b]=d[x,b]
        add(W,l,P[x,y,r,r])
    # All rare-higher cells remain nonnegative after pair allocations.
    for x,y in pairs:
        for j in H: assert P[x,y,r,j]>=cell(W,x,y,r,j)
        for i in H: assert P[x,y,i,r]>=cell(W,x,y,i,r)
    pairW=dict(W)
    # Independent choices on opposite higher settings for each singleton.
    for x in X:
        ell=marg(P,x,r)-sum(P[x,y,r,r] for y in Y)
        v={y:[P[x,y,r,j]-cell(pairW,x,y,r,j) for j in H] for y in Y}
        assert ell>0 and all(sum(v[y])==ell and min(v[y])>=0 for y in Y)
        for a,b in product(H,repeat=2):
            l=[0,0,a,b];l[x]=r
            add(W,l,v[2][a]*v[3][b]/ell)
    for y in Y:
        ell=marg(P,y,r)-sum(P[x,y,r,r] for x in X)
        v={x:[P[x,y,i,r]-cell(pairW,x,y,i,r) for i in H] for x in X}
        assert ell>0 and all(sum(v[x])==ell and min(v[x])>=0 for x in X)
        for a,b in product(H,repeat=2):
            l=[a,b,0,0];l[y]=r
            add(W,l,v[0][a]*v[1][b]/ell)
    R={key:p-cell(W,*key) for key,p in P.items()}
    assert min(R.values())>=0
    assert all(v==0 for (x,y,i,j),v in R.items() if i>=r or j>=r)
    assert mass(W)<=sum(marg(P,x,r) for x in range(4))
    return R,W
def base(P):
    M=sum(P[0,2,i,j] for i,j in product(range(4),repeat=2))
    Q={k:v/M for k,v in P.items()}
    W=defaultdict(F)
    for l in product(range(2),repeat=4):
        pi=F(1)
        for x in range(4):pi*=marg(Q,x,l[x])
        f=1+sum(Q[x,y,l[x],l[y]]/(marg(Q,x,l[x])*marg(Q,y,l[y]))-1 for x,y in pairs)
        add(W,l,M*pi*f)
    assert mass(W)==M
    assert all(cell(W,*k)==v for k,v in P.items())
    return W
for seed in range(16):
    P=make_table(seed)
    R,W3=peel(P,3)
    T,W2=peel(R,2)
    W0=base(T)
    W=defaultdict(F)
    for src in (W0,W2,W3):
        for l,v in src.items():add(W,l,v)
    assert mass(W)==1
    assert all(cell(W,*k)==v for k,v in P.items())
    # These are strongly nonproduct rare-high cross probabilities.
    assert P[0,2,3,2]>marg(P,0,3)*marg(P,2,2)*100
print("PASS 16 exact rational nonsignalling tables; both rare-level removals, normalized base, all 64 joint cells per table, all local weights nonnegative.")
