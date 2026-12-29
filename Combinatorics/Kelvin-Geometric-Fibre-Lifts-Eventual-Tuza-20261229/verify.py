"""All subsets of the rank-three binary geometry and one-bit section lifts."""
from functools import lru_cache
from collections import Counter
from itertools import combinations,product

def params(n,edges):
    E=tuple(set(edges))
    @lru_cache(None)
    def cov(rem):
        if not rem:return 0
        x=rem[0];bs=[i for i in range(n) if x>>i&1]
        return 1+min(cov(tuple(y for y in rem if not y>>i&1)) for i in bs)
    @lru_cache(None)
    def pack(rem):
        if not rem:return 0
        e=rem[0]
        return max(pack(rem[1:]),1+pack(tuple(x for x in rem[1:] if not x&e)))
    return cov(E),pack(E)

hist=Counter()
for mask in range(1<<7):
    V=[v for v in range(1,8) if mask>>(v-1)&1]
    pos={v:i for i,v in enumerate(V)}
    E=[(a,b,c) for a,b,c in combinations(V,3) if a^b^c==0]
    base=[sum(1<<pos[v] for v in t) for t in E]
    lifted=[]
    for a,b,c in E:
        for x,y in product((0,1),repeat=2):
            lifted.append((1<<(2*pos[a]+x))|(1<<(2*pos[b]+y))|(1<<(2*pos[c]+(x^y))))
    t,p=params(len(V),base);T,P=params(2*len(V),lifted)
    assert T==2*t
    hist[(t,p,T,P)]+=1
print('Exact base/lift covers and packings:',sum(hist.values()))
for k,v in sorted(hist.items()):print(k,v)
