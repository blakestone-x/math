"""Pure integer Catch-Up symbolic verifier. Run with assertions enabled."""
from pathlib import Path
from itertools import combinations
from functools import lru_cache
import json
assert __debug__
DATA=json.loads((Path(__file__).parent/'certificates.json').read_text())
assert [tuple(row[:3]) for row in DATA]==[(0,1,1),(1,3,3),(2,7,5),(3,9,6),(4,11,10),(5,13,12)]
def verify(row):
    t,H,K,data=row
    it=iter(data)
    def tree(a,B,L):
        aa,b,C=next(it)
        assert a==aa and b in B and len(C)==len(set(C)) and set(C)<=L
        assert b==a+sum(C)
        children=[tree(c,B-{b,c},L-set(C)) for c in sorted(B) if c<b]
        return (1+sum(x for x,y in children),max(1,sum(y for x,y in children)))
    nodes,leaves=tree(t+1,set(range(H+1))-{t},set(range(2,K+1)))
    assert next(it,None) is None and nodes==len(data)
    print(f't={t}: N >= {H+K+1}; {nodes} nodes, {leaves} leaves')
for row in DATA: verify(row)

# Concrete N=25 bridge for t=5; no reliance on high/low disjointness.
@lru_cache(None)
def blocks(S,d):
    if not d: return ((),)
    return tuple((v,)+B for v in sorted(S,reverse=True) if v<=d
                 for B in blocks(frozenset(x for x in S if x<v),d-v))
@lru_cache(None)
def prove(S,d):
    for B in blocks(S,d):
        R=S.difference(B)
        assert sum(B)==d and len(B)==len(set(B)) and set(B)<=S
        if all(prove(R-{w},w) for w in sorted(R) if w>max(B)):
            return True
    return False
assert prove(frozenset(range(2,26))-{20},19)
print('N=25, t=5: concrete exact-block tree passed.')
