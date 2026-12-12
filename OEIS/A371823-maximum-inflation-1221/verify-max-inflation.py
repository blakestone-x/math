from collections import Counter
from functools import lru_cache
from itertools import permutations, combinations

def std(s):
    r={v:i+1 for i,v in enumerate(sorted(s))}
    return tuple(r[v] for v in s)
def language(p,anchor=None):
    L=set()
    for k in range(1,len(p)+1):
        for ids in combinations(range(len(p)),k):
            if anchor is not None and anchor not in ids: continue
            L.add(std([p[i] for i in ids]))
    return L
def chain_r(w):
    h=0
    while len(w)>1:
        k=len(w)
        if w.index(k)!=w.index(k-1)+1: break
        w=tuple(v for v in w if v!=k)
        h+=1
    return w,h
def heights(L):
    H={}
    for w in L:
        r,h=chain_r(w)
        H.setdefault(r,set()).add(h)
    assert all(s==set(range(len(s))) for s in H.values())
    return {r:len(s) for r,s in H.items()}
cnt=hosts=0
for n in range(2,6):
  for p in permutations(range(1,n+1)):
    k=p.index(n)
    for dec in (False,True):
        # Generate reversed chain statistics independently of the direct host.
        base=p[::-1] if dec else p
        j=base.index(n)
        U=heights(language(base[:j]+base[j+1:]))
        A=heights(language(base,anchor=j))
        roots=set(U)|set(A)
        T=max([1]+[1+U.get(r,0)-v for r,v in A.items()])
        assert T<=n-1
        if base==(n,)+tuple(range(1,n)):
            assert T==n-1
        vals=[]
        for t in range(1,n+3):
            new=tuple(range(n,n+t))
            q=p[:k]+(new[::-1] if dec else new)+p[k+1:]
            profile=Counter(map(len,language(q)))
            HH={r:max(U.get(r,0),A[r]+t-1) if r in A else U[r] for r in roots}
            predicted=Counter(ell for r,h in HH.items() for ell in range(len(r),len(r)+h))
            assert profile==predicted
            vals.append(sum(profile.values()))
            cnt+=1
        dif=[b-a for a,b in zip(vals,vals[1:])]
        assert dif==sorted(dif) and all(d==len(A) for d in dif[T-1:])
        assert T==1 or dif[T-2]<len(A)
        hosts+=1
print(f"{hosts} oriented parents; {cnt} complete length profiles, all exact.")
