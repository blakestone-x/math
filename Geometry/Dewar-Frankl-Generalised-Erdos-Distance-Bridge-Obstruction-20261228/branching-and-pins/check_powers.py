"""Finite diagnostics for rows-powers.md. Python 3.10+, standard library.

Uses exact rationals and split local models. These tests do not verify
asymptotic sieve estimates, degree reductions, or uniformity in the data.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import prod

if not __debug__:
    raise SystemExit("Enable assertions to run the checks.")


def val(x, p):
    if not x:
        return float("inf")
    a, b = abs(x.numerator), x.denominator
    out = 0
    while a % p == 0:
        out += 1
        a //= p
    while b % p == 0:
        out -= 1
        b //= p
    return out


def exponent(x, p):
    return max(0, -val(x, p))


def origins():
    # Include repeated shifts, nested balls and two overlapping supports.
    shifts = tuple(F(a, 5**h * 13**k) for h in range(5) for k in range(4)
                   for a in (1, 6)) + (F(1), F(0))
    weights = tuple((j*j % 7) + 1 for j in range(len(shifts)))
    mass = sum(weights)
    pairs = good = equal = 0
    for p in (5, 13):
        for j, u in enumerate(shifts):
            balls = []
            for k, v in enumerate(shifts):
                e = exponent(u-v, p)
                ball = {l for l, t in enumerate(shifts) if exponent(u-t, p) <= e}
                balls.append(ball)
                for l, t in enumerate(shifts):
                    pairs += 1
                    ok = e == max(exponent(u-t, p), exponent(v-t, p))
                    assert ok == (l in ball)
                    good += ok
                equal += (u != v and exponent(u, p) == exponent(v, p) > e)
            tiny = [s for s in balls if 7*sum(weights[l] for l in s) < mass]
            assert 7*sum(weights[l] for l in set().union(*tiny)) < mass
    assert equal and 0 < good < pairs
    print("origins triples", pairs, "accepted", good, "strict cancellations", equal)


def local_orders():
    # A split completion is Q_p x Q_p. Keep a common product p^m and
    # explicitly calculate the horizontal displacement (z+conj(z))/2.
    for p in (2, 5, 13):
        checked = equal_exp = mixed = nonzero = 0
        for m in range(-12, 13):
            rows = []
            for a in range(-7, 8):
                b = m-a
                if abs(b) > 7 or (min(a, b) < 0 and a > b):
                    continue
                for c in (1, -1, 1+p, 1+p**3):
                    z = (c * F(p)**a, F(p)**b/c)
                    assert z[0] * z[1] == F(p)**m
                    e = exponent(sum(z)/2, p)
                    if a != b and a < 0:
                        assert a == val(2, p)-e
                    rows.append((a, b, e, z))
            for (a, b, e, z), (aa, bb, ee, zz) in product(rows, repeat=2):
                checked += 1
                diff = min(0, aa)-min(0, a)
                assert aa-a == b-bb == diff+max(0, aa)-max(0, a)
                if e == ee:
                    equal_exp += 1
                    assert diff == 0
                if m < 0:
                    assert diff == aa-a
                    if (a == b) != (aa == bb):
                        mixed += 1
                        for j in (-3, 0, 7):
                            assert val(zz[1]-z[1]+j, p) == F(m, 2)
                # The two individual exponent choices, the conjugate
                # target difference (if negative), and zero suffice.
                cand = {0, val(2, p)-e, val(2, p)-ee,
                        min(0, val(zz[1]-z[1], p))}
                assert diff in {r-s for r, s in product(cand, repeat=2)}
                nonzero += diff != 0
        assert equal_exp and mixed and nonzero
        print("split", p, "comparisons", checked, "common exponents", equal_exp,
              "mixed negative", mixed, "nonzero codes", nonzero)


# Rational Gaussian arithmetic. A split prime p = A^2+B^2 has the preferred
# Gaussian divisor A+iB and its conjugate, in that order.
PI = {5: (2, 1), 13: (3, 2), 17: (4, 1)}


def mul(z, w):
    a, b = z
    c, d = w
    return (a*c-b*d, b*c+a*d)


def conj(z):
    return z[0], -z[1]


def minus(z, w):
    return z[0]-w[0], z[1]-w[1]


def norm(z):
    return z[0]**2+z[1]**2


def div(z, w):
    v = mul(z, conj(w))
    return F(v[0], norm(w)), F(v[1], norm(w))


def orders(z, p):
    a, b = z
    L = a.denominator*b.denominator
    a, b = int(a*L), int(b*L)
    assert a or b
    h = val(L, p)
    j = 0
    while True:
        c, d = mul((a, b), conj(PI[p]))
        if c % p or d % p:
            break
        j += 1
        a, b = c//p, d//p
    return j-h, val(norm(z), p)+h-j


def rotations():
    # Generate actual norm classes with denominators 5^4 and 13^3.
    # The exponents vary although the radius is fixed.
    row = []
    units = ((1, 0), (-1, 0), (0, 1), (0, -1))
    for r, s in product(range(5), range(4)):
        z = (F(1, 5**4 * 13**3), F(0))
        for p, t, h in ((5, r, 4), (13, s, 3)):
            for k in range(h):
                z = mul(z, PI[p] if k < t else conj(PI[p]))
            assert orders(z, p) == (t-h, -t)
        row.extend(mul(z, a) for a in units)
    assert len(set(row)) == len(row) and len({norm(z) for z in row}) == 1
    lists = defaultdict(set)
    checks = 0
    for i, j in product((0, 1), repeat=2):
        good = [z for z in row if orders(z, 5)[i] <= orders(z, 5)[1-i]
                and orders(z, 13)[j] <= orders(z, 13)[1-j]]
        for z, w in product(good, repeat=2):
            if z[1] == w[1]:
                continue
            u = div(w, z)
            assert norm(u) == 1 and mul(u, z) == w
            code = []
            for p, side in ((5, i), (13, j)):
                a, b = orders(z, p)[side], orders(w, p)[side]
                delta = min(0, b)-min(0, a)
                if exponent(z[0], p) == exponent(w[0], p):
                    assert delta == 0
                code.append(delta if side == 0 else -delta)
                assert orders(u, p) == (code[-1], -code[-1])
            lists[tuple(code)].add(u)
            checks += 1
    for rotations_at_code in lists.values():
        first = next(iter(rotations_at_code))
        assert all(div(v, first) in units for v in rotations_at_code)
    assert len(lists) > 1 and max(map(len, lists.values())) == 4
    print("Gaussian rotations", checks, "codes", len(lists), "max per code",
          max(map(len, lists.values())))


def sieve_factors():
    for p in PI:
        # z = (D+i*s)/(u-1), 1/(u-1)=-1/2+i*c. For c=p^(-h)
        # one has order h on both sides of u-1 (h positive).
        cases = [(F(p), F(1, p), 0), (F(p), F(1), 0)]
        for h in (1, 2):
            cases.extend((F(1, p**h), F(p**j), h) for j in (h, h+1))
        checks = 0
        bonus = 0
        modes = Counter()
        for c, s, h in cases:
            t = (F(-1, 2), c)
            v = div((1, 0), t)
            u = (1+v[0], v[1])
            assert norm(u) == 1 and orders(v, p) == (h, h)
            size = p**(h+1)
            upper = actual = F(0)
            odd = set()
            for j in range(size):
                D = F(j)+F(1, 2)
                z = mul((D, s), t)
                y = (2*j+F(1, 3), F(11))
                other = (y[0]+D, y[1]+s)
                x = div(minus(other, mul(u, y)), minus((1, 0), u))
                assert minus(y, x) == z
                assert x[0] == (y[0]+other[0])/2+c*s
                q = x[0].denominator
                while q % 2 == 0:
                    q //= 2
                odd.add(q)
                assert val(z[0], p) >= 0
                a, b = orders(z, p)
                assert (a < 0) == (b < 0)
                if a < 0:
                    # Average over the p possible padding residues
                    # for this single arm, using a representative index j.
                    keep = F(sum(j % p != r for r in range(p)), p)
                else:
                    keep = F(a < 1)
                if h:
                    if val(D, p) == 0:
                        assert a == b == -h
                    weight = 1-F(val(D, p) == 0, p)
                    modes["fractional"] += 1
                elif val(s, p) < 0:
                    weight = 1-F(1, p)
                    modes["padding"] += 1
                else:
                    weight = F(orders((D, s), p)[0] < 1)
                    modes["residue"] += 1
                assert 0 <= keep <= weight
                actual += keep
                upper += weight
                checks += 1
            assert len(odd) == 1
            assert upper / size == 1-F(1, p)+F(h > 0, p*p)
            bonus += actual < upper
        assert all(modes.values()) and len(modes) == 3 and bonus > 0
        print("reverse sieve", p, "checks", checks, "strict cases", bonus,
              "fractional mean", 1-F(p-1, p*p))


def weighted_crt():
    primes = (5, 13, 17, 29)
    n = prod(primes)
    count = upper = 0
    for x in range(n):
        # Two fractional tests and two ordinary forbidden residues.
        # Write all exclusion probabilities with denominator p.
        bad = [int(x % p != 0) if j % 2 == 0 else p*int(x % p == 1)
               for j, p in enumerate(primes)]
        keep = prod(p-b for p, b in zip(primes, bad))
        u = n-sum(n//p*b for p, b in zip(primes, bad))
        u += sum(n//(primes[i]*primes[j])*bad[i]*bad[j]
                 for i, j in combinations(range(4), 2))
        assert 0 <= keep <= u
        count += keep
        upper += u
    means = [F(p-1, p*p) if j % 2 == 0 else F(1, p)
             for j, p in enumerate(primes)]
    assert F(count, n*n) == prod(1-b for b in means)
    assert F(upper, n*n) == 1-sum(means)+sum(a*b for a, b in combinations(means, 2))
    print("weighted CRT period", n, "survival", F(count, n*n),
          "quadratic Bonferroni mean", F(upper, n*n))


if __name__ == "__main__":
    origins()
    local_orders()
    rotations()
    sieve_factors()
    weighted_crt()
    print("PASS")
