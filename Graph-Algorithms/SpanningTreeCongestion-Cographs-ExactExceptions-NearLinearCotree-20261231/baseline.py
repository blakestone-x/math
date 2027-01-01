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

def matching(g,r,K):
    V=set(range(len(g)))
    left=V-g[r]-{r}
    if len(left)>len(g[r]):
        return None
    adj={x:[y for y in g[x]&g[r] if len(g[x])+len(g[y])-2<=K] for x in left}
    partner={}
    for start in left:
        # Breadth-first alternating path search, with no recursion limit.
        q=deque([start])
        pred={}
        while q:
            x=q.popleft()
            for y in adj[x]:
                if y in pred: continue
                pred[y]=x
                if y not in partner:
                    while True:
                        x=pred[y]
                        partner[y]=x
                        if x==start: break
                        y=pred[x]
                    q.clear()
                    break
                pred[partner[y]]=y
                q.append(partner[y])
        if start not in partner.values(): return None
    return [(r,y) for y in g[r]]+list(partner.items())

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
