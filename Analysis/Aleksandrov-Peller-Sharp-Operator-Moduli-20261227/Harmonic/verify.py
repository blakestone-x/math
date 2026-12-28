"""Exact finite tests of identities used in the harmonic-extension proofs.

Use only the Python standard library. The estimates at infinity are in the
manuscript. Truncated rational sums here are actual finite sums.
"""
from fractions import Fraction as Q
from itertools import product


def hilbert(n):
    # Evaluate on geometric samples of two otherwise arbitrary slopes.
    x = [Q(1, 2**i) for i in range(n)]
    g = [Q((7*i+4) % 13-6, 6)*a for i, a in enumerate(x)]
    h = [Q((3*i+1) % 11-5, 5)*a for i, a in enumerate(x)]
    d = [(b+c)/a for a, b, c in zip(x, g, h)]
    total = expected = Q()
    for i, j in product(range(n), repeat=2):
        if i == j:
            continue
        k = (g[i]-h[j])/(x[i]+x[j])
        total += k/(j-i)
        if i < j:
            transpose = (g[j]-h[i])/(x[i]+x[j])
            assert k-transpose == (x[i]*d[i]-x[j]*d[j])/(x[i]+x[j])
            assert abs(k-transpose-d[i]) <= 4*x[j]/x[i]
            expected += (d[i]-Q(x[j], x[i]+x[j])*(d[i]+d[j]))/(j-i)
    assert total == expected


def depth_test(m):
    # Test the common minimum coefficient and both angular corrections.
    def coefficient(i, x):
        return (i+2)*x*x-x**(i+1)
    def increment(k, x):
        return coefficient(k, x)-(coefficient(k-1, x) if k else 0)
    count = 0
    for i, j in product(range(m), repeat=2):
        if abs(i-j) <= 1:
            continue
        for a, b in product([Q(1), Q(3, 4), Q(5, 8)], repeat=2):
            t, r = a/2**i, b/2**j
            x, y = Q(-2, 3), Q(3, 5)
            A, B = coefficient(i, x), coefficient(j, y)
            K = sum(increment(k, x) for k in range(min(i, j)+1))
            assert K == coefficient(min(i, j), x)
            if i < j:
                rhs = (t-r)*K + r*(A-B)
            else:
                rhs = (t-r)*K + t*(A-K) + r*(K-B)
            assert rhs == t*A-r*B
            count += 1
    return count


def pairing(q):
    # The ideal alternating peak profile in Cayley coordinates.
    # The analytic approximation to this profile is a separate written step.
    s = [Q(1, 2**(k*k)) for k in range(3, 3+q)]
    x = [2*t/(1+t) for t in s]
    v = [(-1)**k*t for k, t in enumerate(x)]
    value = Q()
    lower = Q()
    for i, j in product(range(q), repeat=2):
        if i == j:
            continue
        D = Q((-1)**i-(-1)**j, 2*(j-i))
        B = Q(1, q)
        M = (v[i]-v[j])/(x[i]-x[j])
        J = D/(x[i]-x[j])
        Jstar = B/(x[j]-x[i])
        assert (x[i]-x[j])*J == D
        assert (v[i]-v[j])*J == D*M
        assert B*(v[i]-v[j])*J == D*(v[j]-v[i])*Jstar
        if (i-j) % 2:
            assert M*D >= Q(1, 3*abs(i-j))
            lower += Q(1, 3*q*abs(i-j))
        value += B*M*D
    assert value >= lower > 0


def rational(n):
    R = 10000
    t = [Q(1, R**j) for j in range(1, n+4)]
    d = [Q((-1)**j, j) for j in range(1, n+4)]

    def slope(z):
        return sum(a*b/(b+z) for a, b in zip(d, t))

    z = [b/100 for b in t[:n]]
    u = [slope(x) for x in z]
    for i, (x, v) in enumerate(zip(z, u)):
        assert abs(v-sum(d[:i+1])) <= Q(1, 25*(i+1))
        if i:
            assert abs(v-u[i-1]) >= Q(1, 3*i)
        for j in range(i):
            y = z[j]
            assert (x*v-y*u[j])/(x-y) == sum(
                a*b*b/((b+x)*(b+y)) for a, b in zip(d, t))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions.")
    hilbert(48)
    print("Hilbert pairing with two slope lists of length 48 passed")
    print("Separated depths and coefficients:", depth_test(24), "identities")
    for size in [2, 3, 8, 16, 24]:
        pairing(size)
    print("Both trace pairings and alternating signs passed through size 24")
    rational(48)
    print("51 rational poles, 48 samples, all pair factorizations and 47 jumps passed")
