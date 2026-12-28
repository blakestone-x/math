"""Finite checks for block-matching.md. Python 3.10+ standard library.

All algebra is exact. Only the binary Gaussian quadrature uses floats.
"""

from fractions import Fraction as Q
from itertools import product
from math import exp, fsum, log, log1p, pi, sqrt, tanh


def sub(a, b):
    return tuple(u-v for u, v in zip(a, b))


def mul(a, t):
    return tuple(t*u for u in a)


def dot(a, b):
    return sum(u*v for u, v in zip(a, b))


def norm2(a):
    return dot(a, a)


def unit(i, n):
    return tuple(int(i == j) for j in range(n))


def project(rows, v):
    orthogonal = []
    for row in rows:
        for u in orthogonal:
            row = sub(row, mul(u, Q(dot(row, u), norm2(u))))
        if norm2(row):
            orthogonal.append(row)
    w = v
    for u in orthogonal:
        w = sub(w, mul(u, Q(dot(w, u), norm2(u))))
    return sub(v, w)


def leverage(U, V, k):
    return norm2(project(U+V, unit(k, 4)))


def diff(U, V, k):
    e = unit(k, 4)
    return sub(project(U, e), project(V, e))


def projection_checks():
    e = [unit(i, 4) for i in range(4)]
    U = e[:2]
    examples = [([], []), ([], e[:1]), (e[:1], [(2, 3, 4, 5)]),
                (U, U), (U, [e[0], (0, 4, 3, 0)]),
                (U, [(1, 0, 2, 3), (0, 1, -3, 2)])]
    for A, B in examples:
        D = [diff(A, B, k) for k in range(4)]
        mass = sum(map(norm2, D))
        if mass:
            # All nonzero singular values coincide in these examples.
            gram = [[dot(u, v) for v in D] for u in D]
            first = next(k for k in range(4) if gram[k][k])
            lam = norm2(gram[first])/gram[first][first]
            assert all(dot(gram[i], gram[j]) == lam*gram[i][j]
                       for i, j in product(range(4), repeat=2))
        for k in range(4):
            first = norm2(project(A, e[k]))
            second = 4*norm2(D[k])/mass if mass else 0
            assert leverage(A, B, k) <= first + second
    print("Equal nonzero singular values, plane/line cases", len(examples))
    for h in (1, 100, 10000):
        V = [(h, 0, 1, 0), e[3]]
        D = [diff(U, V, k) for k in range(4)]
        ratio = norm2(D[2])/sum(map(norm2, D))
        assert ratio == Q(1, 2*(h*h+2))
        assert leverage(U, V, 2) == 1 and not norm2(project(U, e[2]))
        print("  epsilon", Q(1, h), "e3 projection squared 1, difference term", ratio)


def chart_checks():
    # L selects the first two coordinates. U,V are graphs with inverses
    # F_U(t)=(t,0), F_V(t)=(t,D(t)). The singular values of D are 1,h^-1.
    # Use rational representatives before normalizing the input directions.
    U = [unit(i, 4) for i in range(2)]
    count = 0
    for h in (1, 4, 17, 100):
        def difference(a, b):
            return 0, 0, Q(3*a+4*b, 5*h), Q(3*b-4*a, 5)

        V = [sub(u, difference(*u[:2])) for u in U]
        m = 16*h
        points = [difference(a, b) for j in range(-m, m+1)
                  for a, b in ((j, m), (m, j))]
        assert all(norm2(p) for p in points)
        for p in product(range(-3, 4), repeat=2):
            q = (0, 0, *p)
            if not norm2(q):
                continue
            assert project(U+V, q) == q
            assert any(4*dot(q, v)**2 >= norm2(q)*norm2(v) for v in points)
            count += 1
    print("Common projection and directional net, exact probes", count)


def cube_checks():
    for d in range(1, 9):
        total = 0
        seen = set()
        for x in product(range(2), repeat=d):
            for i in range(d):
                if x[i]:
                    continue
                y = x[:i]+(1,)+x[i+1:]
                assert (x, i) not in seen and (y, i) not in seen
                seen.update([(x, i), (y, i)])
                assert project([x, y], unit(i, d)) == unit(i, d)
                total += 1
        assert total == d*2**(d-1)
    print("Hypercube through dimension", d, "last s", 2**d, "last sum", total)


def gaussian(t):
    # X is uniform on {-1,1}. By symmetry use the conditional law X=1.
    # Simpson integration of the information and the posterior variance.
    n = 4000
    step = 20/n
    info, variance = [], []
    for i in range(n+1):
        g = i*step-10
        a = t+sqrt(t)*g
        coeff = 1 if i in (0, n) else 4 if i % 2 else 2
        weight = coeff*exp(-g*g/2)*step/(3*sqrt(2*pi))
        info.append(weight*(log(2)-log1p(exp(-2*a))))
        variance.append(weight*(1-tanh(a)**2))
    return fsum(info), fsum(variance)


def information_check():
    ts = [2.0**j for j in range(-10, 6)]
    data = [gaussian(t) for t in ts]
    for i in range(1, len(ts)):
        J, V = data[i]
        old_J, old_V = data[i-1]
        assert 0 <= V <= old_V
        assert ts[i]*V <= 4*(J-old_J)+1e-10
    total = fsum(t*v for t, (_, v) in zip(ts, data))
    assert total <= 4*log(2)
    for t in (0.25, 1.0, 4.0):
        d = 0.00001
        slope = (gaussian(t+d)[0]-gaussian(t-d)[0])/(2*d)
        assert abs(slope-gaussian(t)[1]/2) < 1e-8
    print("Binary Gaussian quadrature, truncated sum %.8f, upper bound %.8f"
          % (total, 4*log(2)))


def turn(a):
    return -a[1], a[0]


def reflect(v, n):
    return sub(v, mul(n, Q(2*dot(n, v), norm2(n))))


def affine_velocity(x):
    # A translation, an infinitesimal rotation and a uniform dilation.
    return 4+2*x[0]-3*x[1], -5+3*x[0]+2*x[1]


def paired_checks():
    count = 0
    for n in ((1, 0), (2, 3), (-5, 4)):
        tangent = turn(n)
        for mid in ((0, 0), (3, -7)):
            y, z = sub(mid, n), sub(mid, mul(n, -1))
            v_y, v_z = affine_velocity(y), affine_velocity(z)
            residual = sub(v_z, reflect(v_y, n))
            for large in (2, 100, 10**8):
                pins = [sub(mid, mul(tangent, u)) for u in (large, large+1)]
                rows, rhs = [], []
                for x in pins:
                    assert norm2(sub(x, y)) == norm2(sub(x, z))
                    assert reflect(sub(x, y), n) == sub(x, z)
                    rows.append(sub(x, z))
                    rhs.append(dot(sub(y, z), affine_velocity(x)))
                    assert dot(rows[-1], residual) == rhs[-1]
                (a, b), (c, d) = rows
                det = a*d-b*c
                assert det
                f, g = rhs
                assert (Q(d*f-b*g, det), Q(a*g-c*f, det)) == residual
                count += 1
    print("Paired reflection identities", count, "largest tangential parameter", large+1)


if __name__ == "__main__":
    projection_checks()
    chart_checks()
    cube_checks()
    information_check()
    paired_checks()
