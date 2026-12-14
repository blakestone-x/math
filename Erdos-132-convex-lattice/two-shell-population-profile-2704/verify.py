"""Finite consistency tests for the two-shell population formulas.
Python 3.9+ standard library; do not pass -O. They are not the proof.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations


def ceiling(a, b):
    return -(-a // b)


@lru_cache(None)
def profile(a, b):
    return min((h*(2*ceiling(a, h)+2*ceiling(b, h)-1), h)
               for h in range(1, a+1))


def shift(X, x, N):
    return frozenset((u+x) % N for u in X)


def diff(X, Y, N):
    return frozenset((x-y) % N for x in X for y in Y)


def stabilizer(X, N):
    return frozenset(i for i in range(N) if shift(X, i, N) == X)


def folded(X, N):
    return len({min(i, (-i) % N) for i in X})


def summary(A, B, N):
    AA = diff(A, A, N)
    BB = diff(B, B, N)
    AB = diff(A, B, N)
    Y = len(AA)+len(BB)+len(AB)
    S = folded(AA, N)+folded(BB, N)+folded(AB, N)-2
    return AA, BB, AB, Y, S


def exhaustive():
    counts = Counter()
    for N in range(1, 10):
        # Simultaneous rotation lets 0 belong to A, not necessarily to B.
        groups = {m: [frozenset(s) for s in combinations(range(N), m)]
                  for m in range(1, N+1)}
        for a in range(1, N+1):
            for b in range(1, a+1):
                F, _ = profile(a, b)
                for A in groups[a]:
                    if 0 not in A:
                        continue
                    for B in groups[b]:
                        AA, BB, AB, Y, S = summary(A, B, N)
                        counts['pairs'] += 1
                        assert Y >= F and S >= F//2 and Y <= 2*S+2
                        counts['Y_tight'] += int(Y == F)
                        counts['S_tight'] += int(S == F//2)
                        if 10*(Y-F) >= a:
                            continue
                        assert stabilizer(AA, N) == AA
                        assert BB <= AA
                        counts['small'] += 1
                        if 2*min(B) % N not in AA:
                            assert folded(AB, N) == len(AB)
                        H = len(AA)
                        J = stabilizer(BB, N)
                        h = len(J)
                        r = len({x % (N//h) for x in B})
                        W = 2*H+len(BB)-F
                        terms = [h*(2*ceiling(a, h)+2*ceiling(b, h)-1)-F,
                                 2*(H-h*ceiling(a, h)),
                                 2*h*(r-ceiling(b, h)),
                                 len(BB)-(2*r-1)*h]
                        assert min(terms) >= 0 and sum(terms) == W
                        assert 0 <= W <= 3*(Y-F)
                        if H > len(AB):
                            assert Y >= F+b
    print("cyclic configurations, orders 1..9:", sorted(counts.items()))


def partial_cases():
    # A mixed support need not be full for arbitrary grids.
    count = 0
    for N in range(3, 12):
        for a in range(N//2+1, N):
            A = frozenset(range(a))
            for b in range(1, min(N-a, a)+1):
                for tup in combinations(range(N), b):
                    B = frozenset(tup)
                    AA, BB, AB, Y, _ = summary(A, B, N)
                    if len(AB) == N:
                        continue
                    F, _ = profile(a, b)
                    h = len(stabilizer(AB, N))
                    assert len(AA) == N
                    assert len(AB) >= (ceiling(a, h)+ceiling(b, h)-1)*h
                    assert N >= len(AB)+h
                    assert N+len(AB) >= F
                    assert Y-F >= b and 2*N+len(BB)-F <= 3*(Y-F)
                    count += 1
    print("mixed-support holes, interval A, orders 3..11:", count)
    for a in range(11, 101):
        A, B = frozenset(range(a)), frozenset({0})
        AA, BB, AB, Y, _ = summary(A, B, a+1)
        F, _ = profile(a, 1)
        assert Y == F+1 and len(AA)-len(AB) == 1
        assert 2*len(AA)+len(BB)-F == 2
    print("one-hole near-minima at b=1, a=11..100: OK")


def constructions():
    counts = Counter()
    for a in range(1, 65):
        for b in range(1, a+1):
            F, _ = profile(a, b)
            for h in range(1, a+1):
                u, v = ceiling(a, h), ceiling(b, h)
                if h*(2*u+2*v-1) != F:
                    continue
                H = u*h
                # Arithmetic on Z/(2H); the common subgroup is the even residues.
                A = frozenset(2*i for i in range(a))
                z = int(H % 2 == 0)
                B = frozenset(2*(i//h + u*(i % h))+z for i in range(b))
                assert max(B) < 2*H and len(B) == b
                AA, BB, AB, Y, S = summary(A, B, 2*H)
                assert Y == F and S == F//2
                assert len(AA) == len(AB) == H and len(BB) == (2*v-1)*h
                counts['optimal_choices'] += 1
                counts['v>1'] += int(v > 1)
                counts['half_step'] += z
    print("constructive checks, all optimal h, a<=64:", sorted(counts.items()))


def arithmetic():
    checked = 0
    for a in range(1, 257):
        for b in range(1, a+1):
            t = a//b
            F, _ = profile(a, b)
            G = min(Fraction((2*t+1)*a, t), Fraction((2*t+3)*b))
            assert 2*a+b <= F <= 2*a+2*b-1
            assert 5*F <= 12*a+5*b
            assert 0 <= F-G <= min(2*t+1, 2*b)
            if t == 1:
                assert F == min(3*a, 5*b)
            if t >= 2:
                assert 5*(G-2*a) <= 7*b
            checked += 1
    print("population pairs, a<=256:", checked)
    N = 10**30
    M = 3*12**3
    assert M**4 <= 10**15
    assert 750*128*(Fraction(1+M**2, N) + Fraction(10**5, 10**10)) < 1
    assert Fraction(2, 25)+Fraction(12, 750)+Fraction(6, N) < Fraction(1, 10)
    assert (44+6)//4 == 12
    print("cutoff, stability margins, torsion rounding: OK")
    # Twice the cosine is -2 at pi, -1 at 2pi/3 and 1 at pi/3.
    def sq(r, s, twice_cos):
        return r*r+s*s-r*s*twice_cos
    assert sq(1, 1, -2) == sq(2, 2, 1) == 4
    assert sq(1, 1, -1) == sq(1, 2, 1) == 3
    print("ratio-two shared lengths: OK")


if __name__ == "__main__":
    assert __debug__
    arithmetic()
    constructions()
    exhaustive()
    partial_cases()
