"""Replay 1726 and verify chart coverage without assuming maximal occupancy."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import runpy
import sys

sibling = Path(__file__).resolve().parent.parent / 'n19-h9-five-endpoints-twenty-five-masks-1726'
old = runpy.run_path(str((Path(sys.argv[1]) if len(sys.argv)>1 else sibling) / 'masks.py'))
rows, pairs, label = (old[k] for k in ('rows','pairs','label'))

def select(G,M,J):
    if label(G)=='051537':
        assert label(M)=='04162526273638474858'
        return 'kite'
    assert J <= {(0,1),(1,2),(5,6)}
    if label(G)=='05151626':
        if (5,8) not in M:
            def reflect(X):
                return {tuple(sorted((2-i)%9 for i in z)) for z in X}
            assert reflect(G)==G and (5,8) in reflect(M)
            return select(G,reflect(M),reflect(J))+'R'
        assert {(0,4),(0,6),(4,8),(5,8)} <= M
        assert M<= {(0,4),(0,6),(2,5),(2,7),(3,6),(3,7),
                    (3,8),(4,7),(4,8),(5,8)}
        if (2,5) not in M:
            assert len(J)==3
            return 'path0'
        assert len(J)>=2
        if (0,1) not in J:return 'path5'
        if (1,2) not in J:return 'path6'
        if (5,6) in J:return 'path5'
        assert {(2,7),(3,6),(3,7)}<=M and M&{(3,8),(4,7)}
        return 'path7'
    assert label(G)=='051526'
    assert M<= {(0,4),(1,6),(2,5),(2,7),(3,6),(3,7),
                (3,8),(4,7),(4,8),(5,8)}
    assert J & {(1,2),(5,6)}
    assert not (M & pairs({0,1,2,5,6}))-{(1,6),(2,5)}
    if (1,6) not in M or (2,5) not in M:
        assert {(1,2),(5,6)}<=J and {(2,7),(3,6),(3,7)}<=M
        assert M & {(1,6),(2,5)}
        return 'wing0' if (1,6) in M else 'wing1'
    if {(2,7),(3,6),(3,7)}<=M:
        return 'wing5' if (5,6) in J else 'wing6'
    assert {(1,2),(5,6)}<=J and {(0,4),(4,8),(5,8)}<=M
    return 'wing4'

count=Counter()
for G,M,L,S,K,N in rows():
    if len(S)+len(M)<11:continue
    modes=Counter()
    for size in range(len(S)+1):
        for slots in combinations(sorted(S),size):
            J=set(slots)
            if not ((J<=K and size+len(M)>=10) or size+len(M)>=11):continue
            assert size+len(M)<=12
            if label(G)=='051537':assert size+len(M)<=11
            modes[select(G,M,J)]+=1
    assert modes
    print(label(G),label(M),sorted(modes.items()))
    count.update(modes)
print('total', sum(count.values()),sorted(count.items()))

