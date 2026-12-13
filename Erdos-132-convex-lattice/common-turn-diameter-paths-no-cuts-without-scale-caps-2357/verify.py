"""Exact finite certificate for the small non-odd near-wrap collision bound.
All polynomials stored with coefficients of increasing powers; no imports
other than the Python standard library. Do not disable assertions."""
from itertools import combinations
from math import isqrt, gcd
assert __debug__


def trim(a):
    b = list(a)
    while b and not b[-1]:
        b.pop()
    return tuple(b)


def plus(*terms):
    y = [0]*max(map(len, terms))
    for a in terms:
        for j, x in enumerate(a):
            y[j] += x
    return trim(y)


def neg(a):
    return tuple(-x for x in a)


def times(*terms):
    y = (1,)
    for a in terms:
        if not a:
            return ()
        out = [0]*(len(y)+len(a)-1)
        for j, x in enumerate(y):
            for k, z in enumerate(a):
                out[j+k] += x*z
        y = trim(out)
    return y


def strip(a, b):
    # Remove every exact copy of a monic polynomial over Z.
    assert a and b[-1] == 1
    while len(a) >= len(b):
        q = [0]*(len(a)-len(b)+1)
        z = list(a)
        for j in reversed(range(len(q))):
            q[j] = z[j+len(b)-1]
            for k, x in enumerate(b):
                z[j+k] -= q[j]*x
        if trim(z):
            break
        a = trim(q)
    return a


def check(p, polys):
    # No leading degree drops. Pairwise coprime over F_p suffices.
    assert all(p % i for i in range(2, 1+isqrt(p)))
    assert all(a[-1] % p for a in polys)
    polys = [tuple(c % p for c in a) for a in polys]
    pairs = 0
    for a, b in combinations(polys, 2):
        while b:
            z = list(a)
            inv = pow(b[-1], -1, p)
            while len(z) >= len(b):
                r = z[-1]*inv % p
                j = len(z)-len(b)
                for k, x in enumerate(b):
                    z[j+k] = (z[j+k]-r*x) % p
                while z and not z[-1]:
                    z.pop()
            a, b = b, tuple(z)
        assert len(a) == 1
        pairs += 1
    return pairs


def norms(L):
    one, x, c, J = (1,), (0, 1), (1, 1), (-1, 0, 3, 1)
    S = [(), one]
    while len(S) < L:
        S.append(plus((2,), neg(times(c, S[-1])), neg(S[-2])))
    assert S[2] == (1, -1) and S[3] == (0, 0, 1)
    slots = {}
    for j in range(2, L):
        if j != 3:
            slots['A', j] = (S[j], ())
    for j in range(2, L-1):
        slots['M', j] = (times(x, x), plus(S[j], neg(one)))
    for j in range(1, L-2):
        slots['C', j] = (times(J, S[j]), neg(times(c, S[j])))
    assert len(slots)+1 == 3*L-8  # t excluded
    for key, other in combinations(slots, 2):
        u, a = key
        v, b = other
        if u == v or (a+b) % 2 == 0:
            continue
        if min(a, b) == 1:
            if max(a, b) != 2*((L-1)//2):
                continue
        elif not L-1 < a+b < L+6:
            continue
        A, B = (plus(r, neg(s)) for r, s in zip(slots[key], slots[other]))
        f = plus(times(A, A), neg(times(c, A, B)), neg(times(J, B, B)))
        assert f
        f = strip(strip(f, x), (-1, 1, 1))
        content = gcd(*f)
        assert content > 0
        f = tuple(v//content for v in f)
        assert gcd(*f) == 1 and f[-1]
        yield f


if __name__ == "__main__":
    p = 1000000007
    print("modulus", p)
    print("L norms min_degree max_degree coprime_pairs")
    for L in range(6, 14):
        P = list(norms(L))
        d = [len(f)-1 for f in P]
        print(L, len(P), min(d), max(d), check(p, P))
