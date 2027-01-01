"""Exercise the cotree-only solver on deep and broad inputs.
Independently check witness edges and loads from cotree adjacencies.
On nonexceptional test graphs, use the quasi-star structure to compute
the loads of all branches, using LCA via binary lifting.
"""
from cotree import optimum,prepare

def audit(t):
    root,d=prepare(t)
    n=len(d)
    k,edges=optimum(t)
    # Work on the original unrefined cotree.
    parent=[]
    depth=[]
    join=[]
    leaf=[None]*n
    stack=[(root,0,0)]
    while stack:
        u,p,h=stack.pop()
        i=len(parent)
        parent.append(p)
        depth.append(h)
        join.append(u.join)
        if len(u)==1: leaf[u.lo]=i
        for v in u.kids: stack.append((v,i,h+1))
    up=[parent]
    while 1<<len(up)<=max(depth):
        f=up[-1]
        up.append([f[p] for p in f])
    def adjacent(a,b):
        assert a!=b
        a,b=leaf[a],leaf[b]
        if depth[a]<depth[b]: a,b=b,a
        diff=depth[a]-depth[b]
        for j in range(diff.bit_length()):
            if diff>>j&1: a=up[j][a]
        for f in reversed(up):
            if f[a]!=f[b]: a,b=f[a],f[b]
        return join[parent[a]]
    assert len(edges)==n-1
    adj=[[] for _ in d]
    for a,b in edges:
        assert adjacent(a,b)
        adj[a].append(b)
        adj[b].append(a)
    r=max(range(n),key=lambda x:len(adj[x]))
    seen={r}
    cuts=[]
    for x in adj[r]:
        assert x not in seen
        seen.add(x)
        if len(adj[x])==1: cuts.append(d[x])
        else:
            assert len(adj[x])==2
            y=next(y for y in adj[x] if y!=r)
            assert len(adj[y])==1 and y not in seen
            seen.add(y)
            cuts.extend((d[y],d[x]+d[y]-2))
    assert len(seen)==n and max(cuts)==k
    print('n',n,'height',max(depth),'edges in graph',sum(d)//2,'tree load',k)

if __name__=='__main__':
    deep=((),())
    for _ in range(9998): deep=((),deep)
    audit((((),(),()),deep))
    balanced=()
    for _ in range(13): balanced=(balanced,balanced)
    audit(balanced)
    audit(tuple(((),(),()) for _ in range(4000)))
