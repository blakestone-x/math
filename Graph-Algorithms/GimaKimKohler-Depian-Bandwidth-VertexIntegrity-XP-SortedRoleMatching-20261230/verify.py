"""Exact prefix-count DP diagnostic versus exhaustive orders (small graphs)."""
from itertools import permutations, product, combinations
from functools import lru_cache
import random
def brute(n,edges,b):
    for order in permutations(range(n)):
        pos={v:i for i,v in enumerate(order)}
        if all(abs(pos[x]-pos[y])<=b for x,y in edges):
            return True
    return False
def solve(n,edges,S,b):
    if b==0:return not edges
    if b>=n-1:return True
    S=tuple(sorted(S)); adj=[set() for _ in range(n)]
    for x,y in edges:adj[x].add(y);adj[y].add(x)
    q=(n+b-1)//b; L=n-(q-1)*b
    unseen=set(range(n))-set(S); types={}
    while unseen:
        P=[unseen.pop()]
        for v in P:
            for w in list(adj[v]&unseen):
                unseen.remove(w); P.append(w)
        s=len(P)
        K=min((s,tuple(int(p[j] in adj[p[i]]) for i in range(s) for j in range(s)),
                 tuple(int(x in adj[v]) for v in p for x in S)) for p in permutations(P))
        types[K]=types.get(K,0)+1
    def compose(N,m):
        if m==0:
            if N==0:yield ()
        elif m==1:yield (N,)
        else:
            for a in range(N+1):
                for t in compose(N-a,m-1):yield (a,)+t
    for P in permutations(range(n),len(S)):
        sp=dict(zip(S,P))
        if any(x in sp and y in sp and abs(sp[x]-sp[y])>b for x,y in edges):continue
        pertype=[]
        for (s,E,A),N in types.items():
            opts=[]
            for B in product(range(q),repeat=s):
                if any(E[i*s+j] and abs(B[i]-B[j])>1 for i in range(s) for j in range(i)):continue
                if any(A[i*len(S)+j] and abs(B[i]-sp[x]//b)>1
                       for i in range(s) for j,x in enumerate(S)):continue
                opts.append((s,E,A,B))
            if not opts:break
            pertype.append([tuple((o,c) for o,c in zip(opts,C) if c) for C in compose(N,len(opts))])
        else:
            for choice in product(*pertype):
                sub=[x for L0 in choice for x in L0]
                roles=[]; arcs=[]; sa=[]; cap=[0]*q
                for (s,E,A,B),N in sub:
                    start=len(roles)
                    roles.extend((B[i],N) for i in range(s))
                    for i in range(s):
                        cap[B[i]]+=N
                        for j in range(s):
                            if E[i*s+j] and B[i]==B[j]+1:arcs.append((start+i,start+j))
                        for j,x in enumerate(S):
                            if not A[i*len(S)+j]:continue
                            sb,sr=divmod(sp[x],b)
                            if sb==B[i]+1:sa.append((start+i,sr,N,True))
                            if B[i]==sb+1:sa.append((start+i,sr,N,False))
                for x in S:cap[sp[x]//b]+=1
                if cap!=[b]*(q-1)+[L]:continue
                target=tuple(N for _,N in roles)
                buckets=[[i for i,(B,N) in enumerate(roles) if B==j] for j in range(q)]
                @lru_cache(None)
                def dp(t,C):
                    if t==b:return C==target
                    active=[j for j in range(q) if (j<q-1 or t<L) and j*b+t not in P]
                    opts=[[i for i in buckets[j] if C[i]<target[i]] for j in active]
                    for choice0 in product(*opts):
                        D=list(C)
                        for i in choice0:D[i]+=1
                        if any(D[i]<D[j] for i,j in arcs):continue
                        if any((high and t<sr and D[i]!=0) or (not high and t>=sr and D[i]!=N)
                               for i,sr,N,high in sa):continue
                        if dp(t+1,tuple(D)):return True
                    return False
                if dp(0,(0,)*len(roles)):return True
    return False

rng=random.Random(713)
tests=0
for n in range(2,8):
    for trial in range(20):
        S=set(range(min(2,n-1)))
        E=[(x,y) for x,y in combinations(range(n),2)
           if (x in S or y in S or (x-2)//2==(y-2)//2) and rng.random()<.45]
        for b in range(n):
            a=brute(n,E,b);d=solve(n,E,S,b)
            assert a==d,(n,E,b,a,d)
            tests+=1
print("PASS",tests,"prefix-count/subtype-allocation decisions vs all permutations")
