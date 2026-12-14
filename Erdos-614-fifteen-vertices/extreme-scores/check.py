"""Exact certificates and separate diagnostics. Python 3.10+, no packages."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb
from random import Random

half, third = Q(1, 2), Q(1, 3)
c, R = Q(47, 200), Q(3, 10)


def v(p):
    return (half-p)**2


def U(p):
    return (Q(9, 4)-2*p)*(third-p)**2


def polynomial(fn, degree, lo, hi):
    # Interpolate (1+w)^degree fn((lo+hi*w)/(1+w)) over Q in monomials.
    ans = [Q(0)]*(degree+1)
    basis = [Q(1)]
    vals = [(1+w)**degree * fn((lo+hi*w)/(1+w)) for w in range(degree+1)]
    for k in range(degree+1):
        for j, z in enumerate(basis):
            ans[j] += z*vals[0]
        vals = [y-x for x, y in zip(vals, vals[1:])]
        # Next Newton polynomial binom(w,k+1).
        basis = [(x-k*y)/(k+1) for x, y in zip([0]+basis, basis+[0])]
    assert all(x > 0 for x in ans)
    return len(ans)


def low_range():
    def cube(x):
        return (Q(27, 32)*x*(1-x)**2-(half-U(x))**3)/(1-3*x)**2

    # cube() has a removable double root in its denominator at 1/3.
    # All interpolation nodes are strictly below that endpoint.
    def mass(b):
        return (v(b)-U(b))*(1-3*b)**2/12-U(b)/96

    def gap(b, z):
        return (v(b)-U(b))*(b-z)+U(b)*v(z)-v(b)*U(z)

    n = polynomial(cube, 7, Q(1, 16), third)
    for k in (0, 1):
        n += polynomial(lambda b: mass(b)+b*(gap(b, 0)+2*k*gap(b, b/2))/2,
                        6, Q(1, 11), Q(1, 4))
    n += polynomial(lambda b: mass(b)/(1-3*b)**2, 3, Q(1, 4), third)
    print('polynomial certificates: 4, positive coefficients:', n)


def trapezoid(fn, end, K):
    # Twice the integral over [0,end].
    return end/K * (fn(Q(0))+fn(end)+2*sum(fn(end*j/K) for j in range(1, K)))


def mesh(A, K, D, T):
    """Grid spacing 1/A and 1/D, panels K and T respectively."""
    first = []
    for j in range(2*A, 23*A//10):
        a, b = Q(j, A), Q(j+1, A)
        def neg(p):
            return -1+3/(2*b)+a*a*p*(1-p)**2/2

        def G(p):
            return third-p+neg(p)

        def H(p):
            return v(p)+neg(p)

        M = min(neg(c), (a-2)**2/(2*a))
        W = min(H(c), (a-2)**2/(2*a)+v(1/a))
        L = max(0, b*b/4-Q(7, 6))
        assert M >= L*R*R/8
        GC, HC = G(c), H(c)
        assert min(H(R/2), HC) >= W
        e = trapezoid(lambda p: min(G(p), GC), R/2, K)-R*R/3+(1-R)*M-L*R*R/8
        f = trapezoid(lambda p: min(H(p), HC), R/2, K)+(1-R)*W-Q(1, 96)
        assert min(e, f) > Q(1, 5000)
        first.append((e, f, a))

    second = []
    for j in range(23*D//10, 6*D):
        a, b = Q(j, D), Q(j+1, D)
        cap = v(1/a)+(a-2)**2/(2*a)

        def lower(p):
            x, y = a*p, a*(1-p)
            F = x*y*y-1 if x <= 1 else a*(x*y-1)
            return min(v(p)-1+(4+F)/(2*b), cap)

        val = trapezoid(lower, half, T)-Q(1, 96)
        assert val > Q(1, 5000)
        second.append((val, a))
    print('mesh', A, K, D, T, 'intervals', len(first), len(second),
          'trapezoid samples', 2*len(first)*(K+1)+len(second)*(T+1))
    for name, results in [('marked', [(e, a) for e, f, a in first]),
                          ('variance', [(f, a) for e, f, a in first]),
                          ('uncut', second)]:
        margin, left = min(results)
        print(name, 'minimum lower margin', margin, 'at left endpoint', left)


def oriented_checks():
    # Enumerate every partial orientation. For fixed A,B the cheapest tournament
    # completion orients missing cross edges A -> C -> B and A -> B.
    total = free = trials = 0
    for n in range(1, 6):
        pairs = list(combinations(range(n), 2))
        options = []
        for types in product((0, 1, 2), repeat=n):  # A, C, B
            a, b = types.count(0), types.count(2)
            r = a+b
            base = 2*(n*n-r*(n-r))+3*r + 6*(comb(a, 2)+comb(b, 2))
            cost = [(i, j, int(types[j] == 0)+int(types[i] == 2))
                    for i in range(n) for j in range(n) if types[i] > types[j]]
            options.append((base, cost))
        for signs in product((-1, 0, 1), repeat=len(pairs)):
            total += 1
            adj = [0]*n
            for (i, j), s in zip(pairs, signs):
                if s:
                    if s < 0:
                        i, j = j, i
                    adj[i] |= 1 << j
            if any((adj[i] >> j & 1) and (adj[i] & adj[j])
                   for i in range(n) for j in range(n)):
                continue
            free += 1
            e = len(pairs)-signs.count(0)
            for base, cost in options:
                trials += 1
                assert 6*e <= base+6*sum(k for i, j, k in cost if adj[i] >> j & 1)
    print('orientations', total, 'without transitive triples', free, 'markings', trials)


def sampling_checks():
    # Exact enumeration of both sampling steps, using repeated arrow weights.
    rng = Random(19614)
    tests = outcomes = 0
    for n in (3, 4, 5):
        pairs = list(combinations(range(n), 2))
        for _ in range(12):
            edges = [(i, j) if rng.randrange(2) else (j, i) for i, j in pairs]
            w = [rng.randrange(4) for _ in edges]  # units 1/3
            P = rng.randrange(1, 5)                # vertex probability P/5
            types = [rng.randrange(3) for _ in range(n)]
            marks = sum(q != 1 for q in types)
            charge = [int(types[i] == 2)+int(types[j] == 0) for i, j in edges]
            triples = [(u, v, k) for u, (i, j) in enumerate(edges)
                       for v, (ii, z) in enumerate(edges) if ii == i and z != j
                       for k, (jj, zz) in enumerate(edges) if (jj, zz) == (j, z)]
            means = [0]*5
            for mask in range(1 << n):
                ids = [q for q, (i, j) in enumerate(edges) if mask >> i & mask >> j & 1]
                size = mask.bit_count()
                r = sum(t != 1 and (mask >> j & 1) for j, t in enumerate(types))
                prob = P**size*(5-P)**(n-size)*3**(len(edges)-len(ids))
                for bits in range(1 << len(ids)):
                    outcomes += 1
                    wt = prob
                    kept = set()
                    for h, q in enumerate(ids):
                        if bits >> h & 1:
                            kept.add(q)
                            wt *= w[q]
                        else:
                            wt *= 3-w[q]
                    tt = [(u, v, k) for u, v, k in triples if {u, v, k} <= kept]
                    # Delete one edge per triple. No independence needed afterwards.
                    remain = kept-{u for u, v, k in tt}
                    assert not any({u, v, k} <= remain for u, v, k in triples)
                    data = [len(kept), len(tt), size**2, r*(size-r),
                            sum(charge[q] for q in ids)]
                    for j, y in enumerate(data):
                        means[j] += wt*y
            p = Q(P, 5)
            e, z, sq, cross, fees = [Q(x, 5**n*3**len(edges)) for x in means]
            assert e == p*p*sum(w)/3
            assert z == p**3*sum(w[i]*w[j]*w[k] for i, j, k in triples)/27
            assert sq == p*p*n*n+p*(1-p)*n
            assert cross == p*p*marks*(n-marks) and fees == p*p*sum(charge)
            assert e-z <= (sq-cross)/3+fees+p*marks/2
            tests += 1
    print('weighted examples', tests, 'joint outcomes', outcomes)
    # Without arrow deletion a complete tournament of order 5 and no
    # marks already violates e <= n^2/3.
    assert comb(5, 2) > Q(25, 3)
    print('complete tournament without deletion: negative control passed')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    low_range()
    mesh(2000, 60, 200, 64)
    mesh(2530, 73, 270, 83)
    oriented_checks()
    sampling_checks()
    assert 12*(2-Q(2, 3)) == 16
    print('failure coefficient', 16)
