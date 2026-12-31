"""Exact rank-five coefficient checks for sampled linear matroids over F2,F3,F5."""
import random, itertools
from functools import lru_cache

def check(vectors,p):
    n=len(vectors); full=(1<<n)-1
    @lru_cache(None)
    def rank(mask):
        B={}
        for i,v in enumerate(vectors):
            if not (mask>>i)&1: continue
            v=list(v)
            for j,u in sorted(B.items()):
                c=v[j]; v=[(a-c*b)%p for a,b in zip(v,u)]
            if any(v):
                j=next(i for i,x in enumerate(v) if x); c=pow(v[j],-1,p)
                B[j]=[(x*c)%p for x in v]
        return len(B)
    if rank(full)!=5: return None
    flats=[x for x in range(1<<n) if all(rank(x|1<<i)>rank(x) for i in range(n) if not x>>i&1)]
    fs={r:[x for x in flats if rank(x)==r] for r in range(6)}
    mu={full:1}
    for x in sorted(flats,key=rank,reverse=True)[1:]:
        mu[x]=-sum(m for y,m in mu.items() if x&y==x)
    a=abs(mu[0]); b=sum(abs(mu[x]) for x in fs[1]);
    points=lambda F: sum(x&F==x for x in fs[1])
    lines=lambda F: sum(x&F==x for x in fs[2])
    c=sum((points(x)-1)*abs(mu[x]) for x in fs[2])+sum((lines(x)-points(x))*abs(mu[x]) for x in fs[3])
    d=sum(lines(H)-points(H) for H in fs[4])-(lines(full)-points(full))
    if not (c-b==d and d>=0 and b>=a>0): raise ValueError((a,b,c,d))
    return a,b,c,d

def main():
    rng=random.Random(1432026); runs=0; min_gap=None
    for p in [2,3,5]:
        V=[v for v in itertools.product(range(p),repeat=5) if any(v) and next(x for x in v if x)==1]
        for n in range(5,11):
            for _ in range(24):
                r=check(rng.sample(V,n),p)
                if r is not None:
                    a,b,c,d=r; runs+=1
                    gap=b*b-a*c
                    if min_gap is None or gap<min_gap:min_gap=gap
    print('rank-five sampled tests:',runs,'minimum observed first Turan determinant:',min_gap)
if __name__=='__main__':main()
