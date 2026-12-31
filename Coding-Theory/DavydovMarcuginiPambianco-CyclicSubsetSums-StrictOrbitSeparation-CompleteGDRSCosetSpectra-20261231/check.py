"""Exact diagnostic; the manuscript's dominance argument proves all ranges."""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from collections import Counter
from math import gcd, comb

@lru_cache(None)
def divs(n):
    return tuple(d for d in range(1,n+1) if n%d==0)
@lru_cache(None)
def mob(n):
    if n==1:return 1
    return -sum(mob(d) for d in divs(n) if d<n)
@lru_cache(None)
def ram(d,a):
    return sum(e*mob(d//e) for e in divs(gcd(d,a)))
@lru_cache(None)
def powers(g):
    out=[]
    for d in divs(g):
        if d<2:continue
        p=next(x for x in divs(d) if x>1)
        v=d
        while v%p==0:v//=p
        if v==1:out.append(d)
    return tuple(out)

def compare(n,k,mode):
    g=gcd(n,k); ds=divs(g)
    weights={d:(comb((n+k)//d-1,k//d) if mode=='multi' else comb(n//d,k//d))
             *((-1)**(k+k//d) if mode=='subset' else 1) for d in ds}
    counts={t:sum(ram(d,t)*weights[d] for d in ds) for t in ds}
    for v in counts.values():assert v%n==0
    for a,b in combinations(ds,2):
        d=next(d for d in powers(g) if (a%d==0)!=(b%d==0))
        sign=(1 if a%d==0 else -1)*((-1)**(k+k//d) if mode=='subset' else 1)
        assert (counts[a]-counts[b])*sign>0,(n,k,a,b,mode)
    return counts,len(ds)*(len(ds)-1)//2

def brute():
    totals=Counter()
    for n in range(2,13):
        for k in range(1,n):
            c=Counter(sum(A)%n for A in combinations(range(n),k))
            v,_=compare(n,k,'subset')
            assert all(n*c[a]==v[gcd(a,gcd(n,k))] for a in range(n))
            totals['subset instances']+=1
        for k in range(1,8):
            c=Counter(sum(A)%n for A in combinations_with_replacement(range(n),k))
            v,_=compare(n,k,'multi')
            assert all(n*c[a]==v[gcd(a,gcd(n,k))] for a in range(n))
            totals['multiset instances']+=1
    return totals

if __name__=='__main__':
    print('brute:',dict(brute()))
    totals=Counter()
    for n in range(2,241):
        for k in range(1,n):
            if gcd(n,k)>1:
                for mode in ('subset','necklace','multi'):
                    _,pairs=compare(n,k,mode)
                    totals[mode]+=pairs
    print('exact ordered signs (each unordered pair checked once):',dict(totals))
    for p,r in [(3,2),(5,2)]:
        c=Counter()
        for A in combinations([(i,j) for i in range(p) for j in range(2**r)],2*p):
            u=v=0
            for i,j in A:u=(u+i)%p;v^=j
            c[u,v]+=1
        assert c[0,0]==c[1,0]
        print('noncyclic collision',p,r,c[0,0])
