"""Independent finite checks of the graph-cover constructions; standard library."""
from itertools import combinations, product
from collections import defaultdict, Counter

def adj(n,edges):
    a=[[] for _ in range(n)]
    for u,v in edges:a[u].append(v);a[v].append(u)
    return a

def connected(a):
    seen={0};stack=[0]
    while stack:
        for u in a[stack.pop()]:
            if u not in seen:seen.add(u);stack.append(u)
    return len(seen)==len(a)

def graphs(n):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        edges=tuple(e for i,e in enumerate(E) if mask>>i&1)
        a=adj(n,edges)
        if connected(a):yield edges,a

def bipartite(a):
    c={0:0};stack=[0]
    while stack:
        v=stack.pop()
        for u in a[v]:
            if u in c:
                if c[u]==c[v]:return False
            else:c[u]=1-c[v];stack.append(u)
    return True

def bsolve(edges,neigh,k,a,scale=1):
    # Exact b-matching degree intervals for total domination.
    A=[scale*x for x in a];K=scale*k
    lo=[A[v] for v in range(len(a))]
    hi=[sum(A[u] for u in neigh[v])+A[v]-K for v in range(len(a))]
    if any(l>h for l,h in zip(lo,hi)):return None
    l=[max(0,A[u]+A[v]-K) for u,v in edges]
    h=[min(A[u],A[v]) for u,v in edges]
    rem=[0]*len(a)
    for (u,v),H in zip(edges,h):rem[u]+=H;rem[v]+=H
    cur=[0]*len(a);sol=[]
    def dfs(i):
        if any(cur[v]>hi[v] or cur[v]+rem[v]<lo[v] for v in range(len(a))):return None
        if i==len(edges):return tuple(sol)
        u,v=edges[i];rem[u]-=h[i];rem[v]-=h[i]
        for z in range(l[i],h[i]+1):
            cur[u]+=z;cur[v]+=z;sol.append(z)
            r=dfs(i+1)
            if r is not None:return r
            sol.pop();cur[u]-=z;cur[v]-=z
        rem[u]+=h[i];rem[v]+=h[i]
        return None
    return dfs(0)

def cover_sets(X,sizes):
    X=set(X);unused=set(X);ans=[]
    for c in sizes:
        assert 0<=c<=len(X)
        take=set(sorted(unused)[:c]);unused-=take
        take.update(sorted(X-take)[:c-len(take)])
        ans.append(take)
    assert not unused
    return ans

def build(edges,neigh,k,a,b,total):
    n=len(a);Ds=[set(range(x)) for x in a];P=set(range(k))
    B={e:x for e,x in zip(edges,b)}
    B.update({(v,u):x for (u,v),x in zip(edges,b)})
    C={}
    for v in range(n):
        inside=cover_sets(Ds[v],[B[v,u] for u in neigh[v]]) if total else [set(sorted(Ds[v])[:B[v,u]]) for u in neigh[v]]
        outside=cover_sets(P-Ds[v],[a[u]-B[v,u] for u in neigh[v]])
        for u,i,o in zip(neigh[v],inside,outside):C[v,u]=i|o
    G={ (v,i):[] for v in range(n) for i in range(k) }
    def add(u,i,v,j):G[u,i].append((v,j));G[v,j].append((u,i))
    for u,v in edges:
        X,Y=Ds[u],C[u,v];Z,W=C[v,u],Ds[v]
        for L,R in ((X&Y,Z&W),(X-Y,Z-W),(Y-X,W-Z),(P-(X|Y),P-(Z|W))):
            assert len(L)==len(R)
            for i,j in zip(sorted(L),sorted(R)):add(u,i,v,j)
    for (v,i),nb in G.items():
        assert sorted(u for u,_ in nb)==sorted(neigh[v])
        assert (not total and i<a[v]) or any(j<a[u] for u,j in nb)
    return G

fixed=brute=double=0
for n in range(2,5):
  for edges,nb in graphs(n):
    for k in (1,2,3):
      for a in product(range(k+1),repeat=n):
        close=all(a[v]+sum(a[u] for u in nb[v])>=k for v in range(n))
        open_=all(sum(a[u] for u in nb[v])>=k for v in range(n))
        if close:
            b=[max(0,a[u]+a[v]-k) for u,v in edges]
            build(edges,nb,k,a,b,False);fixed+=1
        b=bsolve(edges,nb,k,a)
        if b is not None:build(edges,nb,k,a,b,True);fixed+=1
        if open_:
            b2=bsolve(edges,nb,k,a,2);assert b2 is not None
            build(edges,nb,2*k,[2*x for x in a],b2,True);double+=1
            if bipartite(nb):assert b is not None
        if k<=2:
            # Canonical selected slots, brute all edge matchings.
            ds=dt=False
            for ps in product(range(k),repeat=len(edges)):
                N=[[False]*k for _ in range(n)]
                for (u,v),p in zip(edges,ps):
                    for i in range(k):
                        j=(i+p)%k
                        N[u][i]|=j<a[v];N[v][j]|=i<a[u]
                ds|=all(i<a[v] or N[v][i] for v in range(n) for i in range(k))
                dt|=all(N[v][i] for v in range(n) for i in range(k))
                if ds and dt:break
            assert ds==close and dt==(b is not None)
            brute+=1
print('direct quota realizations:',fixed,'; brute fixed-k quota comparisons:',brute,'; doubled open quota realizations:',double)

def regular_cover(edges,nb,L=1):
    n=len(nb);d=len(nb[0]);A=L*d*(d-1);k=(d-1)*A
    # Euler circuit of nonbacktracking directed line graph.
    B={(u,v):[(v,w) for w in nb[v] if w!=u] for u,v in edges for u,v in ((u,v),(v,u))}
    stack=[next(iter(B))];route=[]
    while stack:
        if B[stack[-1]]:stack.append(B[stack[-1]].pop())
        else:route.append(stack.pop())
    route=route[::-1];assert route[0]==route[-1]
    route=route[:-1]*L
    assert len(route)==A*n
    used=Counter();cyc=[]
    for u,v in route:
        cyc.append((v,used[v]));used[v]+=1
    assert all(used[v]==A for v in range(n))
    G={(v,i):[] for v in range(n) for i in range(k)}
    def add(x,y):assert y not in G[x];G[x].append(y);G[y].append(x)
    for x,y in zip(cyc,cyc[1:]+cyc[:1]):add(x,y)
    cells={}
    for v in range(n):
        remain=list(range(A,k))
        for u in nb[v]:
            c=A-2*L*(d-1)
            cells[v,u]=remain[:c];remain=remain[c:]
        assert not remain
    for u,v in edges:
        def unmatched(x,y,sel=True):
            return [i for i in range(A if sel else k) if not any(z==y for z,j in G[x,i])]
        X=unmatched(u,v);Y=unmatched(v,u)
        assert len(X)==len(cells[v,u]) and len(Y)==len(cells[u,v])
        for i,j in zip(X,cells[v,u]):add((u,i),(v,j))
        for i,j in zip(cells[u,v],Y):add((u,i),(v,j))
        X=unmatched(u,v,False);Y=unmatched(v,u,False);assert len(X)==len(Y)
        for i,j in zip(X,Y):add((u,i),(v,j))
    for (v,i),N in G.items():
        assert sorted(u for u,_ in N)==sorted(nb[v])
        assert sum(j<A for _,j in N)==(2 if i<A else 1)
    assert len(cyc)==len(set(cyc)) and all(y in G[x] for x,y in zip(cyc,cyc[1:]+cyc[:1]))
    return n*k

checks=vertices=0
for n in (4,5,6):
    for edges,nb in graphs(n):
        if len(nb[0])>=3 and all(len(x)==len(nb[0]) for x in nb):
            for L in (1,2):
                vertices+=regular_cover(edges,nb,L);checks+=1
print('regular Euler cover checks:',checks,'; lifted vertices checked:',vertices)
