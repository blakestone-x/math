"""Cyclic combinatorial checks only. Geometric inequalities are analytic."""
from itertools import combinations
from functools import lru_cache
from collections import Counter

def compatible(e,f):
    a,b=e
    c,d=f
    return bool(set(e)&set(f)) or a<c<b<d or c<a<d<b

def cliques(edges,chosen=()):
    yield chosen
    for j,e in enumerate(edges):
        yield from cliques([f for f in edges[j+1:] if compatible(e,f)], chosen+(e,))

def test(a):
    stats=Counter()
    for edges in cliques(list(combinations(range(a),2))):
        if len(set(x for e in edges for x in e))<a:continue
        d=len(edges)
        rows=sorted(list(edges)+[(j,i+a) for i,j in edges])
        assert rows[d:]==[(j,i+a) for i,j in rows[:d]]
        steps=[(x-i,y-j) for (i,j),(x,y) in zip(rows,rows[1:]+[(rows[0][0]+a,rows[0][1]+a)])]
        Z=(1,1)
        assert set(steps)<={(1,0),(0,1),Z}
        s=steps[:d].count(Z)
        beta=sum(z!=Z and steps[j-1]==Z for j,z in enumerate(steps[:d]))
        u=sum(z!=Z and steps[j-1]==z for j,z in enumerate(steps[:d]))
        assert a==d+s
        adj=[[(j%a) for i,j in rows if i==t] for t in range(a)]
        interior=[v for arc in adj for v in arc[1:-1]]
        assert u==len(interior)==len(set(interior))
        assert all(len(adj[v])==1 for v in interior)
        kept=set(range(a))-set(interior)
        assert all(1<=len(set(adj[x])&kept)<=2 for x in kept)
        @lru_cache(None)
        def matching(vertices):
            if not vertices:return 0
            x=next(iter(vertices))
            rest=vertices-{x}
            return max([matching(rest)]+[1+matching(rest-{y}) for y in set(adj[x])&rest])
        nu=matching(frozenset(range(a)))
        assert (a==3 and d==3) or 2*len(kept)-beta<=5*nu
        stats['forest' if s else 'one_cycle']+=1
        stats['removed']+=u
    print(a,stats['forest'],stats['one_cycle'],stats['removed'])

print('active forest one_cycle removed_leaf_instances')
for a in range(3,10):test(a)
for m in range(2,10001):
    assert 2*m-int(m>=3)<=5*(m//2)
    if m>=4: assert 2*m<=5*(m//2)
print('PASS')
