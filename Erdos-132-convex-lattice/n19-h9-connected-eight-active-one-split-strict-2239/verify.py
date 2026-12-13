"""Disjoint incidence routes and rational guards for the one-split proof."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import factorial


def subsets(base):
    for r in range(len(base)+1):
        yield from map(frozenset, combinations(base, r))


def routes():
    """Coarse necessary masks. A hinge index labels the actual candidate."""
    pivots = set(range(2, 7))
    for S in subsets(sorted(pivots)):
        s = len(S)
        for O in subsets(('61', '72')):
            o = len(O)
            # None is unsupported T, 'single' supported once, else the
            # particular occupied ordinary transition occupied by T.
            for T in (None, 'single', *sorted(O)):
                h = 0 if T is None else 1 if T == 'single' else 2
                j0 = s+o-(h == 2)
                if not 4 <= j0 <= 5:
                    continue
                for t0 in range(3):
                    i = t0+(h == 0)
                    if i < 1:
                        continue
                    for M in subsets(('17', '26', 2, 3, 4, 5)):
                        eA, e = len(M), len(M)+h
                        if not 5 <= e <= 7 or (e == 7 and not t0):
                            continue
                        if e+10-t0+j0 < 20:
                            continue
                        assert s >= 9-eA+i-o and s >= 2
                        for split in range(2, 7):
                            if {2, 3, 4, 5} <= S or {3, 4, 5, 6} <= S:
                                yield 'A: four consecutive'
                                continue
                            assert s <= 4 and eA+o >= 6
                            if o == 2:
                                assert S & {2, 3, 5, 6}
                                if M & {'17', '26'}:
                                    yield 'B: ordinary test'
                                    continue
                                assert M == {2, 3, 4, 5} and s == 4
                                if 4 not in S:
                                    assert {2, 3, 5, 6} == S
                                    yield 'C: two terminal tests'
                                else:
                                    assert {2, 3, 4} <= S or {4, 5, 6} <= S
                                    yield 'D: triple and central split'
                                continue
                            assert s in (3, 4)
                            if s == 4:
                                assert eA >= 5 and len(M & {2, 3, 4, 5}) >= 3
                                assert pivots-S in ({3}, {4}, {5})
                                if 4 in S:
                                    yield 'E: four selected, asymmetric'
                                else:
                                    yield 'F: four selected, symmetric'
                                continue
                            assert o == i == 1 and eA == 6
                            if split == 4:
                                yield 'G: three selected, central'
                            elif split in (3, 5):
                                yield 'H: three selected, next to terminal'
                            else:
                                yield 'I: three selected, terminal'


counts = Counter(routes())
assert len(counts) == 9
for name in sorted(counts):
    print(name, counts[name])
print("Total masks:", sum(counts.values()))


# Last polynomial identity, degree at most five in p.
for p in range(6):
    R = 2 + 3*p - p*p
    J = (1+p)*(3-p)
    assert R**2 - p*J*(2*R+p*(1+2*p)) == 4*(2*p**4-4*p**3-6*p*p+1)


def tay(x, n):
    assert 0 <= x <= 1
    return sum((-1)**(k//2)*x**k/factorial(k)
               for k in range(n % 2, n+1, 2))


def sinlo(x):
    return tay(Q(x), 7)


def sinhi(x):
    return tay(Q(x), 9)


d = Q('1.174')
m = Q('.1962')
assert d**2-1 < Q('.38') and d*(d-1) < Q('.25')
assert 3*d/(4*(d-1)) > Q('2.24')**2 and d+1 < Q('2.24')
assert m*(d+1) < Q('.5') and 16*m*m < Q('.62')
assert (1+2*Q('.82'))**2 < 7
assert Q('.38')/Q('.82') < Q('.464') < 2*sinlo('.24')
assert tay((Q('3.14160')/3+Q('.48'))/2, 6) > Q('.72')
assert 2*Q('.82')*Q('.72') > 1


def sym(d):
    return d*d*(4-d*d)*(d*d-1)


lo, hi = Q('1.13'), Q('1.14')
assert sym(lo) < 1 < sym(hi)
assert sinhi('.6') < lo/2 and sinlo('.133') > (hi*hi-1)/(2*hi)
assert Q('.6')-3*Q('.133') == Q('.201') and 2*sinlo('.1005') > Q('.20') > m


def quartic(p):
    return 2*p**4 - 4*p**3 - 6*p**2 + 1


lo, hi = Q('.372'), Q('.373')
D = Q('1.172')
assert quartic(lo) > 0 > quartic(hi)
assert 1+hi < D**2 and sinlo('.6262') > D/2
assert sinhi('.159') < lo/(2*D)
assert D*(Q('.6262')-3*Q('.159')) < Q('.175')
assert Q('.969')**2 > Q(15, 16)
assert Q('.175')*(Q('.175')+2*Q('.969')) < lo
print("Polynomial identity and rational guards passed.")
