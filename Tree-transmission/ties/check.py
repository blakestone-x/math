"""Two exact tests. Run with Python 3.10+ and assertions enabled."""
from math import gcd, isqrt

POWER = 2048  # all n <= 2^(2*POWER), with an extra dyadic block in x


def cut(y4, e):
    """Twice the nearest member of Z+e/2 to sqrt(y4)/2. Round ties up."""
    return e + 2*((isqrt(y4)+1-e)//2)


def difference(n, x):
    """Score of the tripod minus that of the two central leaves."""
    e = n % 2
    assert x % 2 == e and e <= x <= n-4
    p = cut(4*n-3-e, e)
    left = cut(4*n-8+(x-1)**2, e)
    right = cut(4*n-8+(x+1)**2, e)
    u = (left+right)//2
    d = (right-left)//2
    assert d in (0, 1)
    # x,p,u denote twice the manuscript's k,p,u.
    value = (24*n*n+(12*x-12*x*x+48+48*u-96*p)*n+4*x**3-12*x*x
             +(24*d-16)*x-72*e+12*u*x*x-4*u**3-(80+12*d)*u
             +8*p**3+(64+24*e)*p)
    assert value % 48 == 0
    return value//24


def positive(a, b):
    """Whether a + b sqrt(2) is positive."""
    if b > 0:
        return a >= 0 or 2*b*b > a*a
    return a > 0 and a*a > 2*b*b


def above(n, x):
    """Whether x^2 + alpha*x + 2*beta > 2*n, using two squarings."""
    a = 9*(x*x-2*n)-15*x+228
    b, c, d = 48*x-8, 36*x+24, 96
    return (positive(a, b) and
            positive(a*a+2*b*b-3*c*c-6*d*d, 2*a*b-6*c*d))


def crossing(n):
    """Return I, number J of strict wins before the fork, and D at I."""
    assert n >= 1024
    x = isqrt(2*n)+1
    x += (n-x) % 2
    if not above(n, x):
        x += 2
    i = x//2
    value = difference(n, x)
    return i, i+int(value > 0), value


def test_crossing():
    for n in range(1024, 100001):
        i, j, value = crossing(n)
        x = 2*i+n%2
        assert not above(n, x-2) and above(n, x)
        assert difference(n, x-2) > 0 and difference(n, x+2) < 0
        assert j == i+(value > 0)
    print("Exact crossing and both neighbors checked at orders 1024..100000.")


def small():
    count = 0
    ties = []
    for n in range(5, 1024):
        for x in range(n%2, n-3, 2):
            count += 1
            if difference(n, x) == 0:
                ties.append((n, x))
    assert ties == [(27, 9), (86, 14)]
    print(f"Orders 5..1023, {count} tripod comparisons, ties (n,x) = {ties}")


def convergents(a, b):
    p, q, r, s = 0, 1, 1, 0
    while b:
        u, v = divmod(a, b)
        a, b = b, v
        p, q, r, s = r, s, p+u*r, q+u*s
        yield r, s


def sieve():
    bits = 2*POWER+40
    w = 1 << bits
    s, t, u = [isqrt(i*w*w) for i in (2, 3, 6)]
    A = (-5*w-12*t+16*s)//3
    B = (228*w-8*s-24*t-96*u)//9
    for n, x, low, score in [(1030, 46, 919, -192), (1373, 53, 552, 48)]:
        residual = A*x+B-(2*n-x*x)*w
        assert low*w < 1000*(residual-16*(x+1))
        assert 1000*(residual+16*(x+1)) < (low+1)*w
        assert difference(n, x) == score
    approximants = convergents(A, w)
    r, v = next(approximants)
    total = retained = corrections = ties = 0
    print("Dyadic blocks from x = 32. Counts below are cumulative.")
    print("last_exponent candidates retained strict_corrections ties")
    for h in range(5, POWER+1):
        m = 1 << h
        while v <= m:
            p, q = r, v
            r, v = next(approximants)
        assert 1 <= q <= m and gcd(p, q) == 1
        assert abs(A*q-p*w)*m <= w and 16*q*(2*m+1) < w
        # j = p*x - q*z. W*j + q*B lies strictly between
        # -3*W and 3*W + 80*q*W/m. Include both endpoints.
        lo = -3 - (q*B//w)
        hi = 3 + ((80*q*(w//m)-q*B)//w)
        inv = pow(p, -1, q)
        first = (inv*lo-m) % q
        for j in range(lo, hi+1):
            for x in range(m+first, 2*m, q):
                total += 1
                z = (p*x-j)//q
                if z % 4 != x % 2:
                    continue
                res = A*x+B-z*w
                err = 16*(x+1)
                if res < -err or (res-err)*x > 80*w:
                    continue
                n = (z+x*x)//2
                if n < 1024:
                    continue
                assert n%2 == x%2 and x <= n-4
                retained += 1
                value = difference(n, x)
                corrections += value > 0
                ties += value == 0
            first = (first+inv) % q
        if h % 256 == 0 or h == POWER:
            print(h, total, retained, corrections, ties, flush=True)
    assert ties == 0
    print(f"No further equality through n = 2^{2*POWER}.")


if __name__ == "__main__":
    assert __debug__
    small()
    test_crossing()
    sieve()
