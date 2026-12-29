from itertools import combinations
from math import comb
from random import Random
from collections import deque
def union(S): return frozenset().union(*S)
def f(S): return len(union(S))-len(S)
def nonempty(S):
    return (t for k in range(1,len(S)+1) for t in combinations(S,k))
def indep(S,d): return all(f(T)>=d-1 for T in nonempty(S))
def minf(E,n,forced,weights=None):
    m=len(E); weights=[1]*m if weights is None else weights; W=sum(weights); N=m+n+2;s=N-2;t=N-1;M=n+W+1
    cap=[[0]*N for _ in range(N)];adj=[set() for _ in range(N)]
    def edge(u,v,c):
        cap[u][v]+=c;adj[u].add(v);adj[v].add(u)
    for i,a in enumerate(E):
        edge(s,i,weights[i]+(M if i in forced else 0))
        for j in a: edge(i,m+j,M)
    for j in range(n):edge(m+j,t,1)
    flow=0
    while True:
        p=[-1]*N;p[s]=s;q=deque([s])
        while q and p[t]<0:
            u=q.popleft()
            for v in adj[u]:
                if p[v]<0 and cap[u][v]>0:p[v]=u;q.append(v)
        if p[t]<0:break
        v=t;c=10**9
        while v!=s:u=p[v];c=min(c,cap[u][v]);v=u
        v=t
        while v!=s:u=p[v];cap[u][v]-=c;cap[v][u]+=c;v=u
        flow+=c
    return flow-W
def closure(E,n,d):
    B=[]
    for e in E:
        if minf(B+[e],n,{len(B)})>=d-1:B.append(e)
    assert indep(B,d)
    groups=[{i} for i in range(len(B))]
    for i,j in combinations(range(len(B)),2):
        if minf(B,n,{i,j})==d-1:
            A=next(g for g in groups if i in g);C=next(g for g in groups if j in g)
            if A is not C:groups.remove(A);groups.remove(C);groups.append(A|C)
    V=[union(B[i] for i in g) for g in groups]
    assert all(len(a&b)<=d-2 for a,b in combinations(V,2))
    assert all(f([B[i] for i in g])==d-1 for g in groups)
    C={frozenset(e) for a in V for e in combinations(a,d)}
    assert len(C)==sum(comb(len(a),d) for a in V)
    return B,C
rng=Random(1338);num=0;nh=0
for n in range(2,9):
    for d in range(2,n+1):
        U=[frozenset(e) for e in combinations(range(n),d)]
        for _ in range(60):
            E=rng.sample(U,rng.randrange(min(len(U),10)+1))
            B,C=closure(E,n,d)
            assert all(not indep(B+[e],d) for e in E if e not in B)
            expected={e for e in U if e in B or not indep(B+[e],d)}
            assert C==expected
            num+=1
        for _ in range(40):
            H=[]
            for _ in range(10):
                h=frozenset(rng.sample(range(n),rng.randrange(d,n+1)))
                if len(h)<n and all(len(h&i)<=d-2 for i in H):H.append(h)
            E=[frozenset(e) for h in H for e in combinations(h,d)]
            stars=[]
            for h in H:
                a=sorted(h);C0=set(a[:d-1])
                stars.extend(frozenset(C0|{v}) for v in a[d-1:])
            B,C=closure(stars,n,d)
            assert all(not indep(B+[e],d) for e in E if e not in B)
            assert C=={e for e in U if e in B or not indep(B+[e],d)}
            assert len(E)==sum(comb(len(h),d) for h in H)
            w=[len(h)-d+1 for h in H]
            weighted=all(len(union(H[i] for i in J))-sum(w[i] for i in J)>=d for k in range(2,len(H)+1) for J in combinations(range(len(H)),k))
            flowweighted=all(minf(H,n,{i,j},w)>=d for i,j in combinations(range(len(H)),2))
            assert weighted==flowweighted==(set(E)==C)
            nh+=1
print('arbitrary explicit families',num,'compressed hyperplane cases',nh,'PASS')
