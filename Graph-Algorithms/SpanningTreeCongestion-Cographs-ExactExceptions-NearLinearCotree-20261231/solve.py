"""Exact STC on simple connected cographs. Vertices 0,...,n-1.
solve(g) returns (optimum, tree_edges) for a list of adjacency sets.
No dependencies. The algorithm assumes the cograph promise.
"""
from collections import deque

def components(g, V, complement=False):
    left=set(V)
    parts=[]
    while left:
        s=left.pop()
        part={s}
        stack=[s]
        while stack:
            x=stack.pop()
            new=left-g[x] if complement else left&g[x]
            left-=new
            part.update(new)
            stack.extend(new)
        parts.append(part)
    return parts

def special(g):
    """Return the disconnected side if the other side is two independent hubs."""
    V=set(range(len(g)))
    for P in components(g,V,True):
        if len(P)==2:
            C=components(g,V-P)
            if len(C)>1:
                return sorted(P), min(C,key=len)
            # Another size-two co-component would also have connected remainder
            # if there are at least three co-components.
            break
    return None

def quasi(g,V):
    """Produce a quasi-star of an induced connected cograph, without optimization."""
    if len(V)==1:
        return next(iter(V)), []
    P=min(components(g,V,True),key=len)
    r=min(P)
    return r, [(r,y) for y in V-P]+list(zip(sorted(V-P),sorted(P-{r})))

def cover(adj,n):
    """Hopcroft--Karp, iterative. Left and right labels lie in range(n)."""
    nil=n
    inf=n+1
    mate=[nil]*n
    back=[nil]*n
    while True:
        dist=[inf]*(n+1)
        q=deque()
        for x in adj:
            if mate[x]==nil:
                q.append(x)
                dist[x]=0
        if not q: return [(mate[x],x) for x in adj]
        while q:
            x=q.popleft()
            if dist[x]>=dist[nil]: continue
            for y in adj[x]:
                z=back[y]
                if dist[z]==inf:
                    dist[z]=dist[x]+1
                    if z!=nil: q.append(z)
        if dist[nil]==inf: return None
        # Each stack entry is a left vertex. Each chosen right vertex
        # leads to the next left vertex, or to nil at the last step.
        arcs={x:iter(adj[x]) for x in adj}
        for start in adj:
            if mate[start]!=nil: continue
            path=[start]
            chosen=[]
            while path:
                x=path[-1]
                for y in arcs[x]:
                    z=back[y]
                    if dist[z]==dist[x]+1 and dist[z]<=dist[nil]:
                        chosen.append(y)
                        path.append(z)
                        break
                else:
                    dist[x]=inf
                    path.pop()
                    if chosen: chosen.pop()
                    continue
                if path[-1]==nil:
                    path.pop()
                    for u,v in zip(path,chosen):
                        mate[u]=v
                        back[v]=u
                        dist[u]=inf
                    break

def matching(g,r,K):
    left=set(range(len(g)))-g[r]-{r}
    if len(left)>len(g[r]):
        return None
    adj={x:[y for y in g[x]&g[r] if len(g[x])+len(g[y])-2<=K] for x in left}
    pairs=cover(adj,len(g))
    if pairs is None: return None
    return [(r,y) for y in g[r]]+pairs

def best_quasi(g):
    n=len(g)
    if n==1: return 0,[]
    V=set(range(n))
    for r in V:
        if len(g[r])==n-1:
            return max(len(g[x]) for x in V-{r}),[(r,y) for y in g[r]]
    def witness(K):
        for r in V:
            ans=matching(g,r,K)
            if ans is not None: return ans
    lo=max(map(len,g))
    hi=2*n
    while lo<hi:
        m=(lo+hi)//2
        if witness(m) is None: lo=m+1
        else: hi=m
    T=witness(lo)
    if T is None: raise ValueError("no quasi-star, check the input")
    return lo,T

def solve(g):
    if not g: raise ValueError("nonempty graph required")
    result=special(g)
    if result is None: return best_quasi(g)
    (u,v),C=result
    r,T=quasi(g,C)
    T.extend([(u,r),(v,r)])
    T.extend((u,x) for x in set(range(len(g)))-C-{u,v})
    return len(g)-2,T

def example():
    g=[set() for _ in range(6)]
    for x,y in [(0,1),(2,3)]+[(x,y) for x in range(4) for y in (4,5)]:
        g[x].add(y)
        g[y].add(x)
    return g

if __name__=='__main__':
    g=example()
    print('optimal:',solve(g))
    print('best quasi-star:',best_quasi(g))
