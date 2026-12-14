from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, permutations, product

D0 = Q(11, 10)
assert (D0 * 15)**2 > Q(19, 2)**2 * 3
assert Q(16,75) > D0**2-1
assert Q(17,5)**2 - 4*Q(17,5)+2 < 0
assert 4*Q(17,5)/D0 > 12
assert D0**2 < Q(4,3)
print("scale and forward-path difference: verified")

EDGES = ((0,1),(4,1),(2,1),(2,3),(5,6),(7,8))
VISIBLE = (0,2,5,7,1,3,6,8)
COMP = (0,0,0,0,0,1,1,2,2)
MATES = tuple(tuple(R for R in VISIBLE if any({R,A} == set(e) for e in EDGES)) for A in range(9))
assert MATES == ((1,),(0,2),(1,3),(2,),(1,),(6,),(5,),(8,),(7,))
DOUBLES = tuple(((5,7),(6,8),a,b) for a in ((2,5),(3,6)) for b in ((7,1),(8,0)))
adjacent = tuple(zip(VISIBLE,VISIBLE[1:]+VISIBLE[:1]))
assert all(pair in adjacent for D in DOUBLES for pair in D)

before, after = Counter(), Counter()
for supports in product(*MATES):
    arc_orders = [tuple(permutations(A for A in range(9) if supports[A]==R)) for R in VISIBLE]
    for arc_order in product(*arc_orders):
        for doubles in DOUBLES:
            cyclic = tuple(A for arc,side in zip(arc_order,adjacent)
                           for A in arc + ((None,) if side in doubles else ()))
            assert len(cyclic)==13
            for start in range(13):
                word = cyclic[start:]+cyclic[:start]
                for s in range(2,7):
                    pos = {A:(int(k>=s),k if k<s else k-s)
                           for k,A in enumerate(word) if A is not None}
                    assert len(pos)==9
                    if any(pos[A][0]==pos[B][0] and abs(pos[A][1]-pos[B][1])<8 for A,B in EDGES):
                        continue
                    before[s]+=1
                    oriented = [tuple(sorted((A,B),key=pos.get)) for A,B in EDGES]
                    if any(COMP[A]!=COMP[C] and pos[A][0]==pos[C][0] and pos[B][0]==pos[E][0]
                           and abs(pos[A][1]-pos[C][1])+abs(pos[B][1]-pos[E][1])<5
                           for (A,B),(C,E) in combinations(oriented,2)):
                        continue
                    after[s]+=1
assert [before[s] for s in range(2,7)]==[24,48,82,216,528]
assert not after
for s in range(2,7):
    print("path sizes",s,13-s,"after same-path gap",before[s],"after cross-component gap",after[s])
