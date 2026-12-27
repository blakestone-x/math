"""Symbolic identities and finite tests supporting paper.tex. Python 3 with SymPy."""
from itertools import permutations, combinations
from fractions import Fraction as F
from random import Random

import sympy as S


def polygon():
    u, w, t = S.symbols("u w t", real=True, nonzero=True)
    z = (1+S.I*t)/(1-S.I*t)
    K = 1+(u-S.I*w)*(z-1)
    predicted = (z-1)*(z.conjugate()-1)*(u*(1-u)-w*w-w/t)
    assert S.cancel(1-K*K.conjugate()-predicted) == 0
    print("Directed chord deficit verified in the rational half-angle chart")


def errors():
    for j in range(1, 65):
        a = [F(0)]*(j+1)
        for i in range(1, j+1):
            a[i] += F(2**i-1, 2**i)
            a[i-1] -= F(2**i-2, 2**i)
        assert not any(a[:-1]) and a[-1] == 1-F(1, 2**j)
        assert F(2**j-1, 2**(2*j+10))+F(2**j-2, 2**(2*j+8)) <= F(1, 2**(j+7))
    print("64 exact coefficient telescopes and angular error bounds")
    for i in range(1251):
        t = F(i, 10000)
        assert (1-t)**2 + t/100 <= (1-t+t/100)**2
        assert 1-t+t/50 <= 1-F(9,10)*t
    print("1251 rational residual slack tests")


def paths():
    # Exhaust all simple directed cycles, compare the critical edge cost
    # with the existence of potentials obtained via shortest paths.
    rng = Random(5386501)
    tests = exact = 0
    for n in range(3, 8):
        pairs = list(combinations(range(n), 2))
        walks = []
        for k in range(3, n+1):
            for V in combinations(range(n), k):
                for seq in permutations(V[1:]):
                    C = V[:1]+seq+V[:1]
                    walks.append(tuple(zip(C, C[1:])))
        for _ in range(12):
            a, c = {}, {}
            for i, j in pairs:
                a[i, j] = rng.randrange(-20, 21)
                a[j, i] = -a[i, j]
                c[i, j] = c[j, i] = rng.randrange(1, 11)
            eps = max(F(abs(sum(a[e] for e in C)), sum(c[e] for e in C)) for C in walks)
            exact += int(eps == 0)
            for scale in [1, F(999,1000)]:
                length = {(i,j): a[i,j]+eps*scale*c[i,j] for i, j in a}
                d = [0]*n
                for i in range(n-1):
                    for (b,v), t in length.items():
                        d[v] = min(d[v], d[b]+t)
                feasible = all(abs(d[j]-d[i]-a[i,j]) <= eps*scale*c[i,j] for i,j in pairs)
                assert feasible == (scale == 1 or eps == 0)
            tests += 1
    print(tests, "complete graphs checked at the critical accuracy and at 99.9% of it,", exact, "exactly consistent")


if __name__ == "__main__":
    polygon()
    errors()
    paths()
