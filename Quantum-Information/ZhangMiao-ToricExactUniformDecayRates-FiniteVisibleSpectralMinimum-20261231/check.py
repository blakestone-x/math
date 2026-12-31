from fractions import Fraction as F
from collections import defaultdict
import random

def edges(L):
    for r in range(L):
        for c in range(L):
            u=r*L+c
            yield u,r*L+(c+1)%L, int(c==L-1)
            yield u,((r+1)%L)*L+c, 2*int(r==L-1)

def signed_rows(L,A,H,B,chi):
    es=list(edges(L));n=L*L
    rows={}
    for s in range(1<<n):
        if s.bit_count()%2:continue
        d=defaultdict(F)
        for u,v,cut in es:
            rate=(A,H,B)[((s>>u)&1)+((s>>v)&1)]
            d[s]-=rate
            d[s^((1<<u)|(1<<v))]+=rate*(-1)**((chi&cut).bit_count())
        rows[s]={x:v for x,v in d.items() if v}
    return rows

rng=random.Random(197)
count=0
cond=0
for _ in range(160):
    A=F(rng.randint(1,100),rng.randint(1,10))
    H=A+F(rng.randint(0,30),rng.randint(1,7))
    B=H+F(rng.randint(0,80),rng.randint(1,8))
    b2=A/B
    for m in range(3):
        x=(F(A,A+B),F(1,2),F(B,A+B))[m]
        assert x==(2*A+(B-A)*m)/(2*(A+B))
        cond+=1
    # column pairs vertices (0,2) and (1,3)
    for chi in (1,2):
        masks=(5,10) if chi==1 else (3,12)
        rows=signed_rows(2,A,H,B,chi)
        for s in (0,masks[0],masks[1],15):
            j=int(bool(s&masks[0]))+int(bool(s&masks[1]))
            agg=defaultdict(F)
            for y,w in rows[s].items():
                assert y in (0,masks[0],masks[1],15)
                jj=int(bool(y&masks[0]))+int(bool(y&masks[1]))
                agg[jj]+=w
            want=defaultdict(F)
            want[j]=-(2*A*(2-j)+2*B*j+4*(A,H,B)[j])
            if j<2:want[j+1]=2*A*(2-j)
            if j>0:want[j-1]=2*B*j
            assert dict(agg)==dict(want)
            count+=1
    assert signed_rows(2,A,H,B,3)[0]=={0:-8*A}
    count+=1
print(f'{count} exact side-two signed/lumped rows; {cond} local probability identities PASS')
total=0
for L in (2,3,4):
    es=list(edges(L))
    # T indexed modulo full complement by fixing last bit 0
    n=L*L
    for chi in (1,2,3):
        vals=[sum((((T>>u)^(T>>v))&1)^((chi&cut).bit_count()%2) for u,v,cut in es)
              for T in range(1<<(n-1))]
        assert min(vals)==L*chi.bit_count()
        total+=len(vals)
print(f'{total} exact equal-rate Fourier weights PASS')
N=0
for L in (2,3,4):
    n=L*L;order=[r*L+c for r in range(L) for c in (range(L) if r%2==0 else range(L-1,-1,-1))]
    for y in range(1<<(n-1)):
        s=0;prev=0
        for j,v in enumerate(order):
            nxt=(y>>j)&1 if j<n-1 else 0
            s|=(prev^nxt)<<v
            prev=nxt
        assert s.bit_count()%2==0
        z=0;prefix=0
        for j,v in enumerate(order[:-1]):
            prefix^=(s>>v)&1
            z|=prefix<<j
        assert z==y
        N+=1
print(f'{N} exact snake-path syndrome bijections PASS')
