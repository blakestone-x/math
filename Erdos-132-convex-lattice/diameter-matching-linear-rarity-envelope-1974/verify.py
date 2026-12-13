"""Finite stress tests; not assumptions or exhaustive geometric searches."""
from fractions import Fraction as F
from itertools import combinations, product

# Core case: no simultaneous step. Enumerate the binary half-words and
# reject nonproper cells. The first column index must equal the number
# of X steps because a half-period ends at (first column, first row+a).
def check(word):
    a = len(word)
    i, j = 0, word.count('X')
    E = set()
    for step in word:
        if not i < j < i+a:
            return (0, 0, 0)
        E.add(tuple(sorted((i % a, j % a))))
        i += step == 'X'
        j += step == 'Y'
    assert len(E) == a
    for (x, y), (p, q) in combinations(E, 2):
        assert len({x,y,p,q}) < 4 or (x < p < y) != (x < q < y)
    fans = [[] for _ in range(a)]
    for x,y in E:
        fans[x].append(y)
        fans[y].append(x)
    for x,L in enumerate(fans):
        assert L
        L.sort(key=lambda z: (z-x)%a)
    deleted = {v for L in fans for v in L[1:-1]}
    kept = set(range(a)) - deleted
    assert all(len(fans[v]) == 1 for v in deleted)
    tests = 0
    for T in kept:
        surviving = [v for v in fans[T] if v in kept]
        assert surviving == [fans[T][0], fans[T][-1]] and len(set(surviving)) == 2
        order = [(T+j)%a for j in range(1,a)]
        for V in surviving:
            arcs = [order[:order.index(V)],order[order.index(V)+1:]]
            for H in arcs:
                if set(H).isdisjoint(fans[T]):
                    H.append(T)
            assert sum(map(len,arcs)) == a - 1
            assert set(arcs[0]).isdisjoint(arcs[1])
            for H in arcs:
                assert H and all(x not in H or y not in H for x,y in E)
                assert sum(x in H and (x+1)%a not in H for x in range(a)) == 1
            tests += 1
    return (1, len(deleted), tests)

counts = [0,0,0]
for a in range(3,14):
    for w in product('XY',repeat=a):
        for j,t in enumerate(check(w)): counts[j] += t
print('cyclic words, deletions, directed core tests:',*counts)

# Verify debit eligibility on all type assignments of a complete graph.
# L=low inactive, H=high inactive, O=active or supported.
pins = 0
for types in product('LHO',repeat=8):
    for x,y in combinations(range(8),2):
        a,b = types[x],types[y]
        if a == b and a in 'LO':
            continue
        pin = y if a == 'O' or b == 'L' else x
        assert types[pin] in 'LH' and types[x+y-pin] in 'HO'
        pins += 1
print('eligible pin debits:',pins)
for h in range(3,200):
    for i in range(h):
        a = 2*h-1-i
        for j in range(1,50):
            assert 6*h*j+3*a+(3*j+5)*i <= 9*h*j+16*(h//2)

assert F(17*6,119)==1-F(32,224)
assert 24+F(17,2)*F(19,20)>31
assert F(224*6,119)>11
assert F(9*119,6*224)+F(16,85)==F(5359,5440)<1
for cutoff,target in [(88,1024),(128,512),(544,256)]:
    bound=min(F(cutoff-85,32*cutoff), F(cutoff-68,224*cutoff))
    assert bound>=F(1,target)
    print('ratio',cutoff,'coefficient',bound)
print('PASS')
