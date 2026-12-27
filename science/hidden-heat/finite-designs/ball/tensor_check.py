"""Exact polynomial Dirichlet solves, independent of the Green expansion.

For A=I+eta*ee', B=A+sH, solve the coefficient of s at orders eta and
eta^2 in the PDE. The value at zero at order eta^2 should be L_d.
The variables are t=|y|^2 and z. A rotationally symmetric vector field is
encoded as (y*f(t,z), g(t,z)). No third-party packages are required.
"""
from fractions import Fraction as Q
from collections import defaultdict

if not __debug__:
    raise RuntimeError("Enable assertions.")


def add(*pp):
    r = defaultdict(Q)
    for p in pp:
        for ij, c in p.items():
            r[ij] += c
    return {idx: val for idx, val in r.items() if val}


def mul(*pp):
    r = {(0, 0): Q(1)}
    for p in pp:
        if not isinstance(p, dict):
            p = {(0, 0): Q(p)}
        temp = defaultdict(Q)
        for (i, j), x in p.items():
            for (a, b), y in r.items():
                temp[i+a, j+b] += x*y
        r = {idx: val for idx, val in temp.items() if val}
    return r


def der(p, axis, n=1):
    for _ in range(n):
        p = {(i-1+axis, j-axis): v*(i, j)[axis] for (i, j), v in p.items()
             if (i, j)[axis]}
    return p


t = {(1, 0): Q(1)}
z = {(0, 1): Q(1)}
r2 = add(t, mul(z, z))
wall = add(mul(1), mul(-1, r2))
w0y = mul(-1, r2, z, z)
w0z = mul(r2, z, t)
w1y = mul(Q(1, 2), wall, z, z, t)
w1z = mul(z, w1y)
assert not add(mul(t, w0y), mul(z, w0z))
radial = add(mul(t, w1y), mul(z, w1z))
assert radial == mul(w1y, r2)


def div(f, g, d):
    return add(mul(d-1, f), mul(2, t, der(f, 0)), der(g, 1))


def minus_lap(p, d, eta=0):
    return mul(-1, div(mul(2, der(p, 0)), mul(1+eta, der(p, 1)), d))


def poisson(rhs, d, eta=0):
    # Solve with ansatz (1-r^2)*P. The output has even z degrees.
    assert all(j % 2 == 0 for i, j in rhs)
    order = max(i+j//2 for i, j in rhs)
    keys = [(i, 2*j) for i in range(order+1) for j in range(order-i+1)]
    basis = [mul(wall, {k: Q(1)}) for k in keys]
    cols = [minus_lap(b, d, eta) for b in basis]
    a = [[col.get(k, Q(0)) for col in cols]+[rhs.get(k, Q(0))] for k in keys]
    for i in range(len(keys)):
        j = next(j for j in range(i, len(keys)) if a[j][i])
        a[i], a[j] = a[j], a[i]
        a[i] = [v/a[i][i] for v in a[i]]
        for j in range(len(keys)):
            if i != j and a[j][i]:
                a[j] = [s-a[j][i]*u for s, u in zip(a[j], a[i])]
    p = add(*(mul(b, row[-1]) for b, row in zip(basis, a)))
    assert minus_lap(p, d, eta) == rhs
    return p


def solve(d):
    f1 = mul(Q(-4, d), div(mul(w0y, radial), mul(w0z, radial), d))
    f2 = add(mul(Q(-4, d), div(mul(w1y, radial), mul(w1z, radial), d)),
             mul(Q(-1, d), f1))
    u1 = poisson(f1, d)
    u2 = poisson(add(f2, der(u1, 1, 2)), d)
    assert not u1.get((0, 0), 0)
    m = Q(1)
    moments = [m]
    for i in range(4):
        m *= Q(2*i+1, d+2*i)
        moments.append(m)
    angular = moments[2]-2*moments[3]+moments[4]
    assert angular == Q(3*(d-1)*(d+1), d*(d+2)*(d+4)*(d+6))
    integral = Q(1,4)*(Q(1,12)-Q(1,16)-Q(2,d+12)+Q(2,d+14))
    assert integral == Q(1,192)-Q(1,(d+12)*(d+14))
    result = Q(4,d)*angular*integral
    assert u2[0, 0] == result > 0
    print(f'd={d:2d}  exact center coefficient of s*eta^2 = {result}')


if __name__ == '__main__':
    for d in [2, 3, 4, 5, 8, 19, 50]:
        solve(d)
    print('All polynomial Dirichlet checks passed.')
