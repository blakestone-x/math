"""Exact finite replay of balanced-color support dynamic programming.
No numerical rank or determinant assertion; analytic proof is in paper.tex."""
from itertools import product
from functools import lru_cache

@lru_cache(None)
def shapes(n):
    if n==1: return (("x",1,1),)
    out=[]
    for a in range(1,n):
        # Ordered trees; balanced degree necessary for a plus node.
        for l in shapes(a):
            for r in shapes(n-a):
                out.append(("*",n,l[2]+r[2],l,r))
                if l[2]==r[2]: out.append(("+",n,l[2],l,r))
    return tuple(out)

def supports(T,o=0):
    if T[0]=="x":return [1<<o]
    L,R=T[3:]
    S=supports(L,o);U=supports(R,o+L[1])
    return S+U if T[0]=="+" else [a|b for a in S for b in U]

def dp(T,t):
    z=(0,)*t
    if T[0]=="x":
        return {z:0,**{tuple(int(i==j) for i in range(t)):1 for j in range(t)}}
    L,R=dp(T[3],t),dp(T[4],t)
    if T[0]=="+":return {k:v+R[k] for k,v in L.items() if k in R}
    ans={}
    for a,u in L.items():
        for b,v in R.items():
            k=tuple(x+y for x,y in zip(a,b))
            ans[k]=min(ans.get(k,10**9),u+v)
    return ans

def brute(T,t):
    S=supports(T); n=T[1]; out={}
    for c in product(range(t+1),repeat=n):
        bits=[sum(1<<i for i,x in enumerate(c) if x==r) for r in range(1,t+1)]
        weights={tuple((m&b).bit_count() for b in bits) for m in S}
        if len(weights)==1:
            k=weights.pop();v=sum(x!=0 for x in c)
            out[k]=min(out.get(k,10**9),v)
    return out

cases=assignments=0
# Exact all formula trees through six leaves, all colorings for t=2.
# Through five leaves for t=3; canonical support caching avoids repeats.
seen=set()
for t,maxn in [(2,6),(3,5)]:
    for n in range(1,maxn+1):
        for T in shapes(n):
            if T[0]!="+" or T[2]<2: continue
            key=(t,n,tuple(sorted(supports(T))))
            if key in seen:continue
            seen.add(key)
            assert dp(T,t)==brute(T,t),T
            cases+=1;assignments+=(t+1)**n
print("PASS support minima:",cases,"distinct homogeneous plus-root supports;",assignments,"disjoint colorings.")
# Grouped cost bound exact brute for small q/r/d, using union assignments
# by one subset and comparison to explicit analytic lower bound.
checks=0
for q in (2,3):
    for groups in product(range(1,3),repeat=q):
        for d in (2,3):
            n=q+sum(groups)*(d-1)
            if n>14:continue
            S=[];off=q
            for g,r in enumerate(groups):
                for _ in range(r):
                    S.append((1<<g)|sum(1<<i for i in range(off,off+d-1)))
                    off+=d-1
            for mask in range(1,1<<n):
                vals={(mask&m).bit_count() for m in S}
                if len(vals)==1:
                    s=vals.pop(); assert mask.bit_count()-s>=(sum(groups)-1)*s-sum(groups)+q
                    checks+=1
print("PASS grouped balanced union bound:",checks,"nonempty balanced supports.")
