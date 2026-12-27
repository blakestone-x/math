"""Exact finite checks for the Whitney manuscript. Run with python3 -B."""
from fractions import Fraction as F
from math import factorial, prod
from random import Random


def envelope_check():
    # U is the minimum of three penalized polynomials, with a very large
    # common quartic. All terms are sampled at x=i/64. We take step
    # lengths 1/64, 2/64. The grid shrinks after each application.
    offsets = (-1, 0, 1)
    steps = (1, 2)
    sites = range(-112, 113)
    lam = 32
    k = 128
    x = {i: F(i, 64) for i in sites}

    def ref(a, i):
        y = x[i]
        return 10**9 * (1 + y + 3*y**2 - 8*y**4) + a*y + a*a*y*y/4

    def weight(a, i):
        return 2 * (1 + (x[i]-a)**2)

    def t(v):
        return lam * F(v, 64)**2

    def avg(y, i, v):
        return (y[i-v]+y[i+v])/2

    def gap(y, i, v):
        return avg(y, i, v)-y[i]

    def inside(s, z=2):
        return range(s.start+z, s.stop-z)

    p = {a: {i: ref(a, i) for i in sites} for a in offsets}
    w = {a: {i: weight(a, i) for i in sites} for a in offsets}
    stop = {i: min(p[a][i]+2*w[a][i] for a in offsets) for i in sites}
    h = {v: {i: min(-gap(p[a], i, v)+6*F(v, 64)**2*w[a][i]
                   for a in offsets) for i in inside(sites)} for v in steps}
    tests = changes = 0
    for a in offsets:
        u = {i: stop[i]-p[a][i] for i in sites}
        for v in steps:
            j = {i: h[v][i]+gap(p[a], i, v) for i in inside(sites)}
            for i in inside(sites):
                assert avg(w[a], i, v) <= (1+t(v)/4)*w[a][i]
                assert abs(u[i]) <= k*w[a][i]
                assert abs(j[i]) <= k*t(v)*w[a][i]
                for z in steps:
                    assert gap(u, i, z) <= k*F(z, 64)**2*w[a][i]
                    if i in inside(sites, 4):
                        assert gap(j, i, z) <= k*t(v)*F(z, 64)**2*w[a][i]
                tests += 1
    f = stop.copy()
    for _ in range(20):
        sites = inside(sites)
        new = {}
        for i in sites:
            candidates = {v: t(v)*stop[i]+(1-t(v))*(avg(f, i, v)+h[v][i])
                          for v in steps}
            new[i] = min(stop[i], *candidates.values())
            assert new[i] <= f[i]
            changes += int(new[i] != f[i])
            for a in offsets:
                for v in steps:
                    assert candidates[v]-p[a][i] == (
                        t(v)*(stop[i]-p[a][i])+(1-t(v))*(
                            avg(f, i, v)-avg(p[a], i, v)
                            +h[v][i]+gap(p[a], i, v)))
                    tests += 1
                assert abs(new[i]-p[a][i]) <= 4*k*w[a][i]
        for a in offsets:
            for z in steps:
                for i in inside(sites):
                    assert gap(new, i, z)-gap(p[a], i, z) <= (
                        4*k*F(z, 64)**2*w[a][i])
                    tests += 1
        f = new
    assert changes > 0
    print("Envelope, shift, cancellation and invariant cases", tests)
    print("Strict decreases in 20 iterations", changes)


def tail_check():
    rng = Random(591)
    tests = 0
    for d in (3, 15, 64, 256):
        for _ in range(100):
            # Fixed unit-scale test on tails, possibly starting above one.
            x = [F(rng.randrange(-20, 21), 32) for _ in range(d)]
            v = [F(rng.randrange(-20, 21), 20*d) for _ in range(d)]
            a = b = c = 0
            values = [(a, b, c)]
            for i in reversed(range(1, d)):
                a += x[i]**2
                b += x[i]*v[i]
                c += v[i]**2
                if a <= 1:
                    values.append((a, b, c))
            for row in zip(*values):
                assert sum(abs(y-z) for y, z in zip(row[1:], row)) <= 1
                tests += 1
    print("Tail variation inequalities", tests)


def kernel_check():
    count = 0
    for m in range(2, 41):
        nodes = [F(m+i, 2*m) for i in range(m+1)]
        weights = [prod(y/(y-x) for y in nodes if y != x) for x in nodes]
        for j in range(m+1):
            assert sum(w*x**j for w, x in zip(weights, nodes)) == (j == 0)
            count += 1
        assert sum(map(abs, weights)) <= F((4*m)**m, factorial(m))
    print("Signed kernel moment identities", count)


if __name__ == "__main__":
    envelope_check()
    tail_check()
    kernel_check()


def entropy_check():
    # Two laws with identical first three moments and disjoint supports.
    mu = {F(-1, 2): F(1, 2), F(1, 2): F(1, 2)}
    nu = {-1: F(1, 8), 0: F(3, 4), 1: F(1, 8)}
    moments = lambda law: [sum(p*x**k for x, p in law.items()) for k in range(5)]
    a, b = moments(mu), moments(nu)
    assert a[:4] == b[:4] and a[4] != b[4]
    assert min(abs(x-y) for x in mu for y in nu) == F(1, 2)
    print("Moment orders 0 to 3 agree, fourth moments", a[4], b[4])
    # Check the quadratic minimum estimate with -16u^2.
    for i in range(301):
        for j in range(101):
            assert 2*i*i-16*j*i >= i*i-64*j*j
    print("30401 exact cutoff quadratic inequalities")
    # For h=m-l the h-th power of the regularized scale is a supremum
    # of weighted entropy values. Check the two dyadic comparisons,
    # including lacunary jumps and all m,l through m=8.
    rng = Random(258301)
    n = 80
    for trial in range(48):
        width = [F(1)]
        for i in range(n):
            width.append(width[-1]*rng.choice([1, 1, 2, 3, 2**20]))
        modulus = [F(1)]
        for i in range(n):
            modulus.append(modulus[-1]*rng.choice([F(1), F(3, 4), F(1, 2)]))
        for h in range(1, 9):
            z = [x**h for x in width]
            cap = [m*x for m, x in zip(modulus, z)]
            for i in range(n-1, -1, -1):
                z[i] = max(z[i], z[i+1]/2)
                cap[i] = max(cap[i], cap[i+1])
                assert z[i] <= z[i+1] <= 2*z[i]
                assert modulus[i]*z[i] <= cap[i]
    print(48*n*8, "dyadic entropy and modulus comparisons")


if __name__ == "__main__":
    entropy_check()


def exponent_check():
    # Exponents as vectors in (log N, log log N).
    for j in range(1, 257):
        a = F(j, 256)
        D = 4+6*a+a*a
        goal = (a/2 + a*(2+a)/D, 2*a*(1+a)/D)
        for i, R in enumerate((2/D, -a/D)):
            A = a*R
            Sigma = (1+A)/2
            Lambda = (F(1, 2) if i == 0 else F(0)) - R
            assert A+a*Sigma == (2+a)*Lambda-A == goal[i]
        assert a*2/D <= F(1, 2)-2/D
    assert goal == (F(17, 22), F(4, 11))
    # Exact arithmetic in Q[sqrt(217)] for the compact exponent.
    def mul(x, y):
        return x[0]*y[0]+217*x[1]*y[1], x[1]*y[0]+x[0]*y[1]
    b = (F(11,32), F(1,32))
    p, q = mul(b, b)
    assert 16*p-11*b[0]-F(3,2) == 16*q-11*b[1] == 0
    # With a=(2b-1)/3 check b=3/2-a(5/2+3/(4b)).
    a = ((2*b[0]-1)/3, 2*b[1]/3)
    assert mul(b, (F(3,2)-b[0], -b[1])) == mul(a, (5*b[0]/2+F(3,4), 5*b[1]/2))
    print("256 finite scale balances and two exact compact exponent identities")


if __name__ == "__main__":
    exponent_check()

def higher_exponents():
    count = 0
    for n in range(65, 1025):
        p = F(n, 32)
        for q in [p, p + 1]:
            D = p*(q-2) + 2*(p+q-2)
            assert D >= 4*(q-1)
            b = p*(q-2)/D
            goal = ((p-2)/2+b, (p-2)*(1-b)/2)
            for i, R in enumerate((2/D, -(p-2)/D)):
                A = (q-2)*R
                Sigma = (1+A)/2
                Lambda = (F(1, 2) if i == 0 else F(0)) - R
                assert A+(p-2)*Sigma == p*Lambda-A == goal[i]
            count += 1
    print(count, "higher order finite and compact scale balances")
    # Monotonicity permits exact rational brackets around the two-net exponent.
    for m in range(3, 129):
        def gap(b):
            beta = F(m-2, 2) + b
            a = 2*b/m
            extra = F(m, m-2) - m/(2*beta)
            coeff = 1 + F(m, m-2) - extra/(m-1)
            assert coeff == 1 + F(m, m-1) + m/(2*beta*(m-1))
            return beta - (F(m, 2) - a*coeff)
        lo, hi = F(0), F(m*(m-1), m*m+3*m-2)
        assert gap(lo) < 0 < gap(hi)
        for _ in range(50):
            mid = (lo+hi)/2
            if gap(mid) > 0:
                hi = mid
            else:
                lo = mid
        assert gap(lo) <= 0 < gap(hi)
        if m == 3:
            poly = lambda b: 16*b**2-11*b-F(3, 2)
            assert poly(lo+F(1, 2)) <= 0 < poly(hi+F(1, 2))
    print("126 strict two-net improvements with rational brackets")


if __name__ == "__main__":
    higher_exponents()
