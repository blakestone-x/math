#!/usr/bin/env python3
"""Exact finite checks of signed leaf rank-query oracle and glue.
Uses brute connected-set minimization in place of the classical subset tree DP.
The proof, not these tests, supplies the general algorithm and time bound."""
from itertools import combinations, product
from random import Random
from collections import defaultdict

def subsets(S):
    S=tuple(sorted(S))
    for mask in range(1<<len(S)):
        yield frozenset(S[i] for i in range(len(S)) if mask>>i&1)
def part(P):
    return tuple(sorted((tuple(sorted(x)) for x in P if x)))
def discrete(X):
    return part([{x} for x in X])
def join(p,q):
    blocks=[set(C) for C in p]
    for C in q:
        C=set(C)
        hit=[B for B in blocks if B&C]
        for B in hit:
            C.update(B); blocks.remove(B)
        blocks.append(C)
    return part(blocks)
def extend(p,X):
    return part(list(p)+[(x,) for x in X-set(sum(p,()))])
def partitions(X):
    X=sorted(X)
    if not X: yield (); return
    x=X[-1]
    for p in partitions(X[:-1]):
        yield part(list(p)+[(x,)])
        for i,C in enumerate(p):
            yield part(list(p[:i])+[C+(x,)]+list(p[i+1:]))
def compatible(p,q): return len(join(p,q))==1
def rowbits(p,X):
    r=min(X); others=X-{r}; bits=0
    for i,L in enumerate(subsets(others)):
        L=L|{r}
        if all(set(C)<=L or not(set(C)&L) for C in p): bits|=1<<i
    return bits
def compress(rows,X):
    basis={}; out=[]
    for p,b,U in sorted(rows,key=lambda z:z[1]):
        v=rowbits(p,X)
        while v:
            j=v.bit_length()-1
            if j in basis: v^=basis[j]
            else:
                basis[j]=v; out.append((p,b,U)); break
    return out
def comps(U,edges):
    rem=set(U); C=[]
    while rem:
        cc={rem.pop()}; repeat=True
        while repeat:
            add={u for u in rem if any(tuple(sorted((u,v))) in edges for v in cc)}
            repeat=bool(add); cc|=add; rem-=add
        C.append(cc)
    return C
def actual(U,X,edges):
    C=comps(U,edges)
    if any(not Q&X for Q in C): return None
    return part([Q&X for Q in C])
def price(U,T,w): return sum(w[u] for u in U-T)
def direct(V,E,w,K,T,X):
    if not K&T<=X: return []
    out=[]
    for I in subsets(V-T):
        U=I|X
        if not K<=U:continue
        p=actual(U,X,E)
        if p is not None:out.append((p,price(U,T,w),U))
    return out
def leaf(V,E,w,K,T,X):
    if not K&T<=X:return []
    ex=K|{v for v in V if w[v]<0}
    ans=[]
    for neg in subsets((ex-K)-T):
        B=(K-T)|neg|(X&ex)
        allowed=V-(ex-B)-(T-X)
        R=B|X
        gamma=price(B,T,w)
        c={v:0 if v in B|X else w[v] for v in V}
        trees={}
        for S in subsets(allowed):
            if not S or len(comps(S,E))!=1:continue
            cost=sum(c[v] for v in S)
            for G in subsets(S&R):
                if not G&X:continue
                if G not in trees or trees[G][0]>cost:trees[G]=(cost,S)
        dp={frozenset():[(discrete(X),0,frozenset())]}
        for M in sorted(subsets(R),key=len):
            if M not in dp:continue
            dp[M]=compress(dp[M],X)
            for G in subsets(R-M):
                if G not in trees:continue
                t,U=trees[G]; p=part([G&X]+[(x,) for x in X-G])
                dp.setdefault(M|G,[]).extend((join(q,p),b+t,W|U) for q,b,W in dp[M])
        for p,b,U in dp.get(R,[]):
            ans.append((p,b+gamma,U))
    return compress(ans,X)
def query(rows,q):
    return min((b for p,b,U in rows if compatible(p,q)),default=None)
def check(V,E,w,K,T,X,rows):
    expected=direct(V,E,w,K,T,X)
    for p,b,U in rows:
        assert U&T==X and K<=U
        a=actual(U,X,E); assert a is not None and join(a,p)==a
        assert price(U,T,w)<=b
    n=0
    for q in partitions(X):
        assert query(rows,q)==query(expected,q),(V,E,w,K,T,X,q,rows,expected)
        n+=1
    return n

def glue(V,E,w,K,T,Q,children,Y):
    out=[]
    for X in subsets(Q):
        if X&T!=Y or not K&Q<=X:continue
        rows=[(part(comps(X,E)),0,X)]
        for Vi,Ti in children:
            Xi=X&Ti
            ri=leaf(Vi,{e for e in E if set(e)<=Vi},w,K&Vi,Ti,Xi)
            rows=compress([(join(p,extend(q,X)),b+c,U|W) for p,b,U in rows for q,c,W in ri],X)
        for p,b,U in rows:
            if all(set(C)&Y for C in p):
                out.append((part([set(C)&Y for C in p]),b+price(X,T,w),U))
    return compress(out,Y)

def optimum(V,E,w,K):
    vals=[sum(w[v] for v in U) for U in subsets(V) if K<=U and U and len(comps(U,E))==1]
    return min(vals,default=None)
def normalize(V,E,w,K):
    ex=K|{v for v in V if w[v]<0}
    C=comps(ex,E)+[{v} for v in V-ex]
    idx={v:i for i,A in enumerate(C) for v in A}
    return frozenset(range(len(C))),{tuple(sorted((idx[u],idx[v]))) for u,v in E if idx[u]!=idx[v]}, {i:sum(w[v] for v in A) for i,A in enumerate(C)},frozenset(idx[v] for v in K)

def main():
    rng=Random(310026)
    cases=queries=mergecases=mergequeries=normcases=0
    for trial in range(260):
        n=rng.randrange(2,8);V=frozenset(range(n))
        E={e for e in combinations(V,2) if rng.randrange(2)}
        # Choose exceptional independent set anchored at the mandatory root 0.
        I={0}
        for v in range(1,n):
            if all(tuple(sorted((u,v))) not in E for u in I) and rng.randrange(2):I.add(v)
        K=frozenset({0}|{v for v in I-{0} if rng.randrange(2)})
        w={v:rng.randrange(-5,6) if v in K else -rng.randrange(1,6) if v in I else rng.randrange(6) for v in V}
        T=frozenset({0}|set(rng.sample(range(1,n),rng.randrange(min(4,n)))))
        for X in subsets(T):
            if 0 not in X:continue
            queries+=check(V,E,w,K,T,X,leaf(V,E,w,K,T,X));cases+=1
        w2={v:rng.randrange(-6,7) for v in V}
        K2=frozenset(v for v in V if rng.randrange(3)==0)|{0}
        assert optimum(V,E,w2,K2)==optimum(*normalize(V,E,w2,K2));normcases+=1
    for trial in range(180):
        n=7;V=frozenset(range(n));Q=frozenset({0,1,2})
        # Two disjoint interiors with root kept in each interface.
        C1=frozenset({3,4});C2=frozenset({5,6})
        T1=frozenset({0,1});T2=frozenset({0,2})
        V1=C1|T1;V2=C2|T2
        E={e for e in combinations(V,2) if (set(e)<=Q or set(e)<=V1 or set(e)<=V2) and rng.randrange(2)}
        I={0}
        for v in range(1,n):
            if all(tuple(sorted((u,v))) not in E for u in I) and rng.randrange(2):I.add(v)
        K=frozenset({0}|{v for v in I-{0} if rng.randrange(2)})
        w={v:rng.randrange(-4,5) if v in K else -rng.randrange(1,5) if v in I else rng.randrange(5) for v in V}
        T=frozenset({0,1})
        for Y in subsets(T):
            if 0 not in Y:continue
            mergequeries+=check(V,E,w,K,T,Y,glue(V,E,w,K,T,Q,[(V1,T1),(V2,T2)],Y));mergecases+=1
    print(f"signed leaf cases={cases}; all exterior partition queries={queries}; PASS")
    print(f"glued signed regions={mergecases}; all exterior partition queries={mergequeries}; PASS")
    print(f"signed exceptional contraction cases={normcases}; exact optimum preserved; PASS")
if __name__=="__main__": main()
