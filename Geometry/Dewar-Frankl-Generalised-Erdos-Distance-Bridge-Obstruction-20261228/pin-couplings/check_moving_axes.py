"""Exact finite diagnostics for moving-axes.md. Run with python3 -I."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def passed(x, y, orders, k):
    # Bit masks 1 and 2 mark active coordinates. Point separation on
    # the x,y arm is sufficient here. Omit constraints between y and z.
    a, b = orders
    if x == y == 0 and not (a == b == 0 or min(a, b) >= k):
        return False
    if x == y == 3 or (x == y == 1 and b < k):
        return a == 0
    if x == y == 2 and a < k:
        return b == 0
    return a == k if a >= k else b <= k


def agreement(x, y, orders, k):
    if x == y:
        return 0
    return min(k, max(t for i, t in enumerate(orders) if (x | y) & (1 << i)))


def changes(k):
    # Relax all constraints except those in passed. Same norm requires
    # the sum of orders to agree. Include free orders up to 3k.
    counts = Counter()
    for x, y, z in product(range(4), repeat=3):
        for a, b, c in product(range(3*k+1), repeat=3):
            d = a+b-c
            if not 0 <= d <= 3*k or a == c:
                continue
            if not passed(x, y, (a, b), k) or not passed(x, z, (c, d), k):
                continue
            r = abs(c-a)
            assert 1 <= r <= k
            main = x == 0 and {y, z} == {1, 2}
            if not main:
                assert r <= agreement(x, y, (a, b), k) + agreement(x, z, (c, d), k)
            counts[main, r] += 1
    assert all(counts[main, r] for main in (True, False) for r in range(1, k+1))
    print(f"Passed changes k={k}: q0={sum(c for (m,r),c in counts.items() if m)}, "
          f"q1={sum(c for (m,r),c in counts.items() if not m)}")


def obstruction():
    # x=0, y=2+i is a point symbol and z=2-i is on a vertical line.
    # Split roots +/-7 are taken modulo 25.
    assert (7*7+1) % 25 == 0
    values = [((2+7*j) % 25, (2-7*j) % 25) for j in (1, -1)]
    for a, b in values:
        assert a*b % 25 == 5
    assert (values[0][1] % 5, values[1][0] % 5) == (0, 0)
    orders = [tuple(int(t % 5 == 0) for t in ab) for ab in values]
    assert orders == [(0, 1), (1, 0)]
    assert not passed(0, 0, orders[0], 1)  # only point separation excludes it
    assert passed(0, 2, orders[1], 1)
    assert agreement(0, 0, orders[0], 1) == agreement(0, 2, orders[1], 1) == 0
    print(f"Without separation: split residues mod 25 {values}, orders {orders}, e sum 0")


def reference():
    trials = 0
    for x, y, z, w in product(range(4), repeat=4):
        def score(j):
            return 100*(j != 0)+(j == 3)-50*(j == 0 and w != 0)

        def deficit(j):
            return int(bool(x & ~j))

        def h_term(j):
            return int(bool(deficit(j) and j == 0 and w != 0))

        for j in (y, z):
            assert score(x)-score(j) <= 101*deficit(j)+50*h_term(j)
            if x != j and not deficit(j):
                assert score(j)-score(x) >= 1
        if x == 0 and {y, z} == {1, 2}:
            assert int(y != w)+int(z != w) >= 1+(w == 0)
            assert min(score(y), score(z))-score(x) >= 150-50*(w == 0)
        for t in range(8):
            # k=7, strip log p. Check the common-congruence inequality.
            shared = t*deficit(y)*deficit(z)
            for j, other in ((y, z), (z, y)):
                f = t*deficit(other)*(j != w)
                assert 7*h_term(j) <= 7*deficit(j)-shared+f
            trials += 1
    print(f"Local score and reference checks: {trials}")


def exponents():
    assert 152*F(1, 100000) < F(1, 500)
    assert F('1.51')+F(1, 250) <= F('1.52')
    assert F('.015')+F('.001')*F('1.52') < F('.02')
    assert F('.005')+F(1, 250) < F('.01')
    small = -1+F('1.5')/2+F('.032')
    one = (F('.5')-1/F('1.51'))/2+F('.032')
    den = F('1.51')
    assert -1+1/den < 0 and -1+F('.5')/den < 0
    assert F('1.5')-3/den+(1-1/den)/2 <= -F('.31')
    assert F('.062')+(1-1/den)/500 <= F('.063')
    both = (-F('.31')/2+F('.063'))/2
    assert max(small, one, both) <= -F('.04')
    print(f"Exponent coefficients for three cases: {small}, {one}, {both}")


def translated():
    p, ell, options = 5, 13, (17, 29)
    d = len(options)
    count, digits = {}, Counter()
    for a, b in product(range(p), range(2*d*(p//(2*d)))):
        j, direction = divmod(b % (2*d), 2)
        count[a+p*b] = ell**2*options[j]**2
        digits[a] += count[a+p*b]
        assert (a < ell**2 and a < options[j]**2 and direction in (0, 1))
    total = sum(count.values())
    assert all(c*p == total for c in digits.values())
    assert max(count.values())*p**2 <= 8*total
    print(f"Translated group: {total} completions, masses on fixed-coordinate values "
          f"{set(F(c,total) for c in digits.values()).pop()}")


if __name__ == "__main__":
    for power in range(1, 5):
        changes(power)
    obstruction()
    reference()
    exponents()
    translated()
