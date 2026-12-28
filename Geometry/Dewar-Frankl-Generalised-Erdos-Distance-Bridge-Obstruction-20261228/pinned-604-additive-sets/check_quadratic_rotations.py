"""Finite arithmetic diagnostics for quadratic-rotations.md, Python 3.10+."""
from collections import Counter
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise RuntimeError("Enable assertions")


def factors(n):
    ans = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            n //= p
            ans[p] = ans.get(p, 0)+1
        p += 1
    if n > 1:
        ans[n] = 1
    return ans


def field(d):
    # K = Q(sqrt(-d)), d positive squarefree. O = Z[tau].
    t = int(d % 4 == 3)
    D = d if t else 4*d
    n = (D+t*t)//4

    def norm(a, b):
        return a*a+t*a*b+n*b*b

    def rotation(a, b):
        # w / conjugate(w) = w^2 / N(w)
        assert gcd(a, b) == 1
        h = norm(a, b)
        X, Y = a*a-n*b*b, 2*a*b+t*b*b
        g = gcd(X, Y, h)
        x, y, q = X//g, Y//g, h//g
        assert norm(x, y) == q*q and gcd(x, y, q) == 1
        assert D % g == 0 and (2*a+t*b) % g == 0
        assert all(e == 1 for e in factors(g).values())
        assert norm(q-x, -y)*g == q*D*b*b
        assert q*g == h and D*b*b <= 4*q*g
        if y:
            assert 4*q*q >= D
        return x, y, q, g

    return t, D, n, norm, rotation


def check():
    counts = Counter()
    for d in (1, 2, 3, 5, 6, 7, 10, 11, 13, 15, 19, 23, 30, 39,
              67, 163, 1009, 10007):
        assert max(factors(d).values(), default=0) <= 1
        t, D, n, norm, rotation = field(d)
        rows = {}
        counts["fields"] += 1
        if d == 5:
            # w=1+sqrt(-5) has g=2 and q=3. Norm 3 is not represented.
            assert rotation(1, 1) == (-2, 1, 3, 2)
            assert all(norm(a, b) != 3 for a, b in product(range(-2, 3), repeat=2))
            assert norm(0, 1) == 5 and t == 0
            counts["nonprincipal example"] += 1

        for a in range(-13, 14):
            for b in range(1, 11):
                if gcd(a, b) != 1:
                    continue
                x, y, q, g = rotation(a, b)
                orders = {}
                for p, r in factors(q).items():
                    # q*u vanishes on exactly one of the two sides.
                    root = (-x*pow(y, -1, p)) % p
                    assert (root*root-t*root+n) % p == 0
                    assert (2*root-t) % p
                    orders[p] = (root, r)
                    counts["split two"] += p == 2
                    counts["multiple power"] += r > 1
                counts["ramification cancelled"] += g > 1
                counts["rotations"] += 1
                assert (x, y, q) not in rows
                rows[x, y, q] = (orders, gcd(q-x, y))
        for ((x, y, q), (orders, m)), ((z, w, r), (other, h)) in combinations(rows.items(), 2):
            # Maximal common signed ideal and common congruence to one.
            f = gcd(m, h)
            common = 1
            for p, (root, e) in orders.items():
                s, k = other.get(p, (-1, 0))
                if s == root:
                    common *= p**min(e, k)
            assert gcd(f, q*r) == 1
            length = norm(r*x-q*z, r*y-q*w)
            assert length >= q*r*(f*common)**2
            assert length % (q*r*(f*common)**2) == 0
            counts["pair checks"] += 1
            counts["both constraints"] += f > 1 and common > 1
            counts["equality"] += length == q*r*(f*common)**2
    assert all(counts.values())
    print(dict(counts))


if __name__ == "__main__":
    check()
