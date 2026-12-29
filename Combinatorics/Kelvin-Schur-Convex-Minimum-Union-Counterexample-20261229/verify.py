from itertools import combinations
from functools import lru_cache
from math import comb

def witness(blocks, sizes, m):
    blocks=[set(map(int,s)) for s in blocks.split()]
    assert sorted(map(len,blocks),reverse=True)==sizes
    assert len(set.union(*blocks))==m
    assert all(len(x&y)<=1 for x,y in combinations(blocks,2))
witness('0123 0456 078 147 158 248 267 357 368 16',[4,4]+[3]*7+[2],9)
witness('0123 045 067 089 146 157 247 256 348 359',[4]+[3]*9,10)
print('Both witnesses passed all 90 intersections and union/cardinality checks.')

for m in range(3,9):
    pairs=list(combinations(range(m),2)); pos={e:i for i,e in enumerate(pairs)}
    masks={k:tuple(sum(1<<pos[e] for e in combinations(s,2)) for s in combinations(range(m),k)) for k in range(3,m+1)}
    E=len(pairs)
    @lru_cache(None)
    def dfs(remaining, used):
        if not remaining: return True
        k,*rest=remaining
        return any(dfs(tuple(rest), used|mu) for mu in masks[k] if not (mu&used))
    @lru_cache(None)
    def feasible(a):
        if sum(comb(k,2) for k in a)>E: return False
        high=tuple(k for k in a if k>=3)
        if not high: return True
        return dfs(high[1:],masks[high[0]][0])
    def histograms(k,budget,prefix=()):
        if k==2:
            for n in range(budget+1): yield prefix+(2,)*n
        else:
            cost=comb(k,2)
            for n in range(budget//cost+1):
                yield from histograms(k-1,budget-n*cost,prefix+(k,)*n)
    seen=transfers=0
    for a in histograms(m,E):
        if not feasible(a): continue
        seen+=1
        for x,y in combinations(sorted(set(a),reverse=True),2):
            if x-y<2: continue
            b=list(a);b.remove(x);b.remove(y);b.extend((x-1,y+1))
            transfers+=1
            assert feasible(tuple(sorted(b,reverse=True))), (m,a,b)
    assert seen==[5,12,30,74,177,406][m-3]
    print(m,seen,transfers, 'no failed transfers')
