import random,itertools
from collections import Counter
def baseline(c):
    r,d,lags=c; b=[r]
    for l in lags:b.append(b[-1]+1+l)
    return b
def compress(cs):
    N=sum(1+len(c[2]) for c in cs);K=N*N
    bs=[baseline(c) for c in cs]
    wins=[(x,x+K) for b in bs for x in b]
    pts=sorted(set([x for w in wins for x in w]+[x for c in cs for x in c[:2]]))
    f={pts[0]:0}
    for a,b in zip(pts,pts[1:]):
        f[b]=f[a]+(b-a if any(x<=a and b<=y for x,y in wins) else 1)
    return [(f[r],f[d],tuple(f[y]-f[x]-1 for x,y in zip(b,b[1:]))) for (r,d,l),b in zip(cs,bs)]
def feasible(cs,m,exact):
    lists=[]
    for c in cs:
        b=baseline(c);h=c[1]-1-b[-1]
        if h<0:return False
        if exact: opts=[tuple(x+s for x in b) for s in range(h+1)]
        else: opts=[tuple(x+s for x,s in zip(b,ss)) for ss in itertools.combinations_with_replacement(range(h+1),len(b))]
        lists.append(opts)
    lists.sort(key=len);counts=Counter()
    def dfs(i):
        if i==len(lists):return True
        for opt in lists[i]:
            if all(counts[t]<m for t in opt):
                counts.update(opt)
                if dfs(i+1):return True
                counts.subtract(opt)
        return False
    return dfs(0)
def thick(cs):
    return max((sum(r<=t<d for r,d,_ in cs) for t in [r for r,d,_ in cs]),default=0)
rng=random.Random(200709023); checks=neg=compressed=0
for h in range(1000):
    cs=[]
    for _ in range(rng.randint(1,4)):
        r=rng.choice([0,1,100,1000])+rng.randint(-2,3)
        l=tuple(rng.choice([0,1,2,50,100,1000]) for _ in range(rng.randrange(3)))
        d=r+sum(x+1 for x in l)+1+rng.randint(-1,6)
        cs.append((r,d,l))
    ds=compress(cs)
    assert thick(cs)==thick(ds)
    assert min(x for c in ds for x in c[:2])>=0
    if max(d for r,d,l in cs)-min(r for r,d,l in cs)>max(d for r,d,l in ds)-min(r for r,d,l in ds):compressed+=1
    for m in [1,2,3]:
        for exact in [True,False]:
            a,b=feasible(cs,m,exact),feasible(ds,m,exact)
            assert a==b,(cs,ds,m,exact,a,b)
            checks+=1;neg+=not a
print(dict(instances=1000,checks=checks,infeasible=neg,span_reduced=compressed))