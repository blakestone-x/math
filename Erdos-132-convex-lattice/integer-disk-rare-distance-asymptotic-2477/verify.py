from collections import Counter
from math import isqrt
from itertools import combinations

def disk(R, hx, hy, q):
    rows = {}
    for y in range((hy-R)//q, (hy+R)//q+1):
        v=R*R-(q*y-hy)**2
        if v<0: continue
        a=isqrt(v); lo=-((a-hx)//q); hi=(a+hx)//q
        if lo<=hi: rows[y]=(lo,hi)
    pts=[(x,y) for y,(a,b) in rows.items() for x in range(a,b+1)] if R<=40 else None
    N=sum(b-a+1 for a,b in rows.values())
    hi=max(b for a,b in rows.values()); lo=min(a for a,b in rows.values())
    mu=Counter()
    for dy in range(max(rows)-min(rows)+1):
        for dx in range(-hi+lo if dy else 1, hi-lo+1):
            total=0
            for y,(a,b) in rows.items():
                if y+dy not in rows: continue
                c,d=rows[y+dy]
                total+=max(0,min(b,d-dx)-max(a,c-dx)+1)
            if total:
                mu[dx*dx+dy*dy]+=total
    assert sum(mu.values())==N*(N-1)//2
    if pts is not None:
        check=Counter((x-a)**2+(y-b)**2 for (x,y),(a,b) in combinations(pts,2))
        assert mu==check
    rr=[v for v in mu.values() if v<=N]
    print(R,hx,hy,q,N,len(rr),sum(2*v<=N for v in rr),sum(4*v<=N for v in rr),sum(rr))
for args in [(0,0,0,1),(7,1,2,3),(20,-2,3,4),(30,0,0,1),(65,0,0,1),(120,0,0,1),(360,2,-1,3)]:
    disk(*args)
