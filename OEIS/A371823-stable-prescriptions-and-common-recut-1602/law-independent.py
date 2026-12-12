from collections import Counter
from itertools import combinations,permutations
from random import Random
rng=Random(371822)
sc=Counter()
def pat(x):
    order={v:i for i,v in enumerate(sorted(x))}
    return tuple(order[v] for v in x)
def words(p):
    return [x for k in range(len(p)+1) for x in combinations(p,k)]
def trial(p):
    U=words(p); n=len(p); base={frozenset(x):pat(x) for x in U}
    cnt=Counter(base.values())
    ordered={X for X,a in base.items() if cnt[a]==1}
    for rot in set((0,1,n//2,n-1)):
        v=p[rot:]+p[:rot]
        pre={X:pat(tuple(x for x in v if x in X)) for X in base}
        D=set(pre.values())
        for g in set((0,1,n//2,n-1,n)):
            E={}
            blocked=set(); rec={}
            at={x:i for i,x in enumerate(v)}
            for X in base:
                L=tuple(x for x in v[:g] if x in X); R=tuple(x for x in v[g:] if x in X)
                E[X]=pat(L+(n+1,)+R)
                if any(all(x<w for x in X) and all(not(min(at[w],g-.5)<at[x]<max(at[w],g-.5)) for x in X)
                       for w in v if w not in X):
                    blocked.add(X)
                if X not in ordered:
                    left=sum(x in X for x in p[:rot]); right=sum(x in X for x in p[:(rot+g)%n])
                    key=(base[X],left,right)
                    assert rec.setdefault(key,(pre[X],E[X]))==(pre[X],E[X])
            assert all(E[X] in D for X in blocked)
            uniqblocked=len(ordered&blocked)
            Q=len(D|set(E.values()))
            assert 2*len(D)-uniqblocked-len(rec)<=Q<=len(D)+len(ordered)-uniqblocked+len(rec)
            sc['addresses']+=1;sc['masks']+=len(U)
for n in range(1,7):
    for p in permutations(range(1,n+1)):
        trial(p)
for n in range(7,11):
    for j in range(5):
        p=list(range(1,n+1));rng.shuffle(p);trial(tuple(p))
print(dict(sc),"PASS: literal standardization with independent address and substitute checks")
