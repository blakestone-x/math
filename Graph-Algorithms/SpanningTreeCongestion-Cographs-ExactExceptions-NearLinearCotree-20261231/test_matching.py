"""Standalone tests for solve.cover. Run with assertions enabled."""
from itertools import product
from random import Random
from solve import cover

def hall(g):
    # Test Hall's condition directly on the left side.
    for mask in range(1,1<<len(g)):
        ys=set()
        for x in g:
            if mask & (1<<x): ys.update(g[x])
        if len(ys)<mask.bit_count(): return False
    return True

def check(g,n,truth):
    pairs=cover(g,n)
    assert (pairs is not None)==truth, (g,pairs,truth)
    if pairs is not None:
        assert len(pairs)==len(g)==len(set(y for y,x in pairs))
        assert {x for y,x in pairs}==set(g)
        assert all(y in g[x] for y,x in pairs)

if __name__=='__main__':
    total=0
    for a,b in product(range(5),repeat=2):
        for mask in range(1<<(a*b)):
            adj={x:[y for y in range(b) if mask & (1<<(x*b+y))] for x in range(a)}
            check(adj,max(a,b),hall(adj))
            total+=1
    print('all bipartite graphs with each side of size 0 to 4:',total)
    rng=Random(314159)
    for trial in range(2000):
        a=rng.randint(5,10)
        b=rng.randint(a,a+3)
        p=rng.random()
        adj={x:[y for y in range(b) if rng.random()<p] for x in range(a)}
        for v in adj.values(): rng.shuffle(v)
        check(adj,b,hall(adj))
    print('random Hall checks passed:',trial+1)
    n=10000
    g={x:[x,x+1] for x in range(n-1)}
    g[n-1]=[0]
    check(g,n,True)
    g[n-2].pop()
    check(g,n,False)
    print('long alternating path tests passed, side size',n)
