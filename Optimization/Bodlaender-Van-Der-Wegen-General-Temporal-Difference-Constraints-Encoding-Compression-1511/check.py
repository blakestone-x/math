import random,itertools
from collections import Counter
def baseline(r,edges):
    b=list(r);n=len(r)
    for i in range(n):
        c=b.copy()
        for u,v,w in edges:c[v]=max(c[v],b[u]+w)
        if c==b:return b
        b=c
    return None
def compress(r,d,edges):
    n=len(r);K=n**3;b=baseline(r,edges)
    if b is None:
        f={x:i for i,x in enumerate(sorted(set(r+d)))}
        return [f[x] for x in r],[f[x] for x in d],[(u,v,1) for u,v,w in edges]
    wins=[(x,x+K) for x in b]
    pts=sorted(set(r+d+b+[x+K for x in b]))
    f={pts[0]:0}
    for x,y in zip(pts,pts[1:]):
        f[y]=f[x]+(y-x if any(a<=x and y<=c for a,c in wins) else 1)
    e2=[(u,v,f[b[v]]-f[b[u]]-min(b[v]-b[u]-w,K)) for u,v,w in edges]
    r2,d2=[f[x] for x in r],[f[x] for x in d]
    assert baseline(r2,e2)==[f[x] for x in b]
    return r2,d2,e2
def valid(t,r,d,edges,m):
    return all(a<=x<b for a,b,x in zip(r,d,t)) and all(t[v]-t[u]>=w for u,v,w in edges) and max(Counter(t).values(),default=0)<=m
def solve(r,d,edges,m):
    return any(valid(t,r,d,edges,m) for t in itertools.product(*(range(a,b) for a,b in zip(r,d))))
def overlap(r,d):
    return {tuple(i for i,(a,b) in enumerate(zip(r,d)) if a<=t<b) for t in set(r+d)}
def normalize(t,r,d,e,m):
    b=baseline(r,e);assert b is not None
    n=len(t);t=list(t);o=sorted(range(n),key=lambda j:t[j]-b[j]);moves=0
    for i,v in enumerate(o):
        g=t[v]-b[v]-(t[o[i-1]]-b[o[i-1]] if i else 0)
        if g<=n*n:continue
        delta=next(g-s for s in range(n*n+1) if all(t[vv]-(g-s)!=t[uu] for uu in o[:i] for vv in o[i:]))
        for vv in o[i:]:t[vv]-=delta
        moves+=1;assert valid(t,r,d,e,m)
    assert all(0<=x-y<=n**3 for x,y in zip(t,b))
    return moves
rng=random.Random(1511);tests=negative=poscyc=reduced=cuts=0
for _ in range(1000):
    n=rng.randint(1,5);r=[rng.choice([-10000,-100,0,100,10000])+rng.randrange(4) for j in range(n)]
    d=[x+rng.randrange(7) for x in r]
    e=[(u,v,r[v]-r[u]+rng.randint(-5,2)) for u in range(n) for v in range(n) if rng.random()<.24]
    r2,d2,e2=compress(r,d,e)
    assert overlap(r,d)==overlap(r2,d2)
    assert max([abs(x) for x in r2+d2+[w for u,v,w in e2]])<=n**4+4*n
    poscyc+=baseline(r,e) is None
    reduced+=max(d)-min(r)>max(d2)-min(r2)
    for m in (1,2,3):
        a=solve(r,d,e,m);bb=solve(r2,d2,e2,m)
        assert a==bb,(r,d,e,m,a,bb,r2,d2,e2)
        tests+=1;negative+=not a
for _ in range(1000):
    n=rng.randint(1,9);r=[rng.randint(-10000,10000) for i in range(n)]
    t=[x+rng.randint(0,1000000) for x in r];d=[x+1+rng.randrange(100) for x in t]
    e=[(u,v,t[v]-t[u]-rng.randint(0,1000000)) for u in range(n) for v in range(n) if rng.random()<.20]
    m=max(Counter(t).values());assert valid(t,r,d,e,m)
    cuts+=normalize(t,r,d,e,m)
print(dict(exact_instances=1000,exact_comparisons=tests,infeasible=negative,positive_cycle_instances=poscyc,span_reduced=reduced,normalization_instances=1000,suffix_shifts=cuts))