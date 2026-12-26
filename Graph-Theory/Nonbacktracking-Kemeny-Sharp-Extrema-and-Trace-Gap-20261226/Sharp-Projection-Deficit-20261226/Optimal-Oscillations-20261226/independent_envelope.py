"""Independent exact envelope and extremum check. Run python3 independent_envelope.py."""
from bisect import insort
from fractions import Fraction as F
from functools import cache
from math import gcd, isqrt, lcm

if not __debug__:
    raise RuntimeError("Assertions required")

L = 6*lcm(*range(3, 46))
A = [0 if d < 3 else L//(6*d)*(d-2)*(d-3) for d in range(46)]


def plans(s):
    # Entries are twice the masses at the midpoint. Odd iff variable.
    q = [2]*(89-s) + [3] + [4]*(s-45)

    def fixed(y):
        return (2*s+1-y if y & 1 else y)//2

    initial = list(map(fixed, q))
    out = []

    def visit(q, low, prefix, a, b, e):
        # a*x^2+b*x+e counts all penalties so far and every edge produced.
        # First close the tree, then explore all possible nonfinal merges.
        m = len(q)
        z = a+A[m]
        out.append((z, 2*z*s+b, z*s*s+b*s+e, prefix+(m,)))  # in r=x-s
        y = sum(q[:low-1])
        for d in range(low, m//2+2):
            if d > low:
                y += q[d-2]
            rest = q[d-1:]
            insort(rest, y)
            u = fixed(y)
            visit(rest, d, prefix+(d,), a+A[d], b+2*L*u, e-2*L*u*u)

    visit(q, 3, (), 0, 2*L*sum(initial), -2*L*sum(i*i for i in initial))
    assert len(out) == 63261
    return out


def dominated(p, q):
    # Bernstein coefficients of p-q on [0,1] are c, c+b/2, a+b+c.
    a, b, c = p[0]-q[0], p[1]-q[1], p[2]-q[2]
    return c > 0 and 2*c+b >= 0 and a+b+c > 0


def profile(p):
    plan = p[3]
    n = plan.count(4)
    assert tuple(d for d in plan if d > 3) == (4,)*n+(plan[-1],)
    return n, plan[-1]


def half(p, i):
    # 4 p((i+t)/2)
    a, b, c, plan = p
    return a, 2*(a*i+b), a*i*i+2*b*i+4*c, plan


def certify(P, s, l=0, h=1):
    # Current r=(l+t)/h. Try the two endpoint winners as comparators.
    left = min(P, key=lambda p: p[2])
    right = min(P, key=lambda p: p[0]+p[1]+p[2])
    P = [p for p in P if not dominated(p, left) and not dominated(p, right)]
    if len(P) == 1:
        return [(F(s*h+l, h), F(s*h+l+1, h), profile(left), profile(right), None)]
    extra = [p for p in P if p != left and p != right]
    if left != right and all(all(2*p[i] == left[i]+right[i] for i in range(3))
                             for p in extra):
        a, b, c = [left[i]-right[i] for i in range(3)]
        assert a and c < 0 < a+b+c
        disc = b*b-4*a*c
        assert isqrt(disc)**2 < disc  # one crossing, irrational
        third = None
        if extra:
            assert len(extra) == 1
            third = profile(extra[0])
            # Convert the difference back to the full unit coordinate r.
            B, C = h*(b-2*a*l), a*l*l-b*l+c
            A0 = a*h*h
            assert (A0, B, C) == tuple(gcd(A0, B, C)*i for i in (1, 78, -15))
            assert s == 87 and (profile(left), third, profile(right)) == (
                (12, 13), (9, 13), (6, 13))
        return [(F(s*h+l, h), F(s*h+l+1, h), profile(left), profile(right), third)]
    assert h < 64
    return [v for i in (0, 1)
            for v in certify([half(p, i) for p in P], s, 2*l+i, 2*h)]


# ln(y) = sum t^k/k with t=1-1/y. Bound the tail geometrically.
def ln(y):
    assert 1 <= y <= 2
    t = 1-F(1, y)
    v = sum(t**k/k for k in range(1, 97))
    return v, v+t**97/(97*(1-t))


dl, dh = ln(F(2))


@cache
def log2(x):
    a, b = ln(max(F(64, x), F(x, 64)))
    if x >= 64:
        return 6+a/dh, 6+b/dl
    return 6-b/dl, 6-a/dh


def Q(p, r):
    a, b, c, _ = p
    return F((a*r+b)*r+c, L)


def S(s, r):
    return 89-s+(1+r)**2+4*(s-45)


Cmin, C0 = F(-37039, 8448), F('-4.2534')


def endpoint(p, s, r, C, bound):
    x = s+r
    return x*x*(4-2*log2(x)[bound]-C)-180*x+Q(p, r)-2*S(s, r)


def check_cell(s):
    P = plans(s)
    parts = certify(P, s)
    keys = {k for w in parts for k in w[2:] if k is not None}
    W = {profile(p): p for p in P if (p[3].count(4), p[3][-1]) in keys
         and all(d in (3, 4) for d in p[3][:-1])}
    assert W.keys() == keys
    # Enough to test the plans that can win somewhere in this unit cell.
    assert all(0 <= p[0] < 3*L for p in W.values())
    for r in (0, 1):
        lo = min(endpoint(p, s, r, Cmin, 1) for p in W.values())
        assert lo == 0 if s+r == 64 else lo > 0
        if s+r in (64, 88):
            val = min(endpoint(p, s, r, 0, 0) for p in W.values())
            x = s+r
            exact = min(4-F(180,x)+(Q(p,r)-2*S(s,r))/(x*x) for p in W.values())
            assert exact == {64: F(64337,8448), 88: F(6289,726)}[x]
            assert val == x*x*(exact-2*log2(x)[0])
    if s != 87:
        assert any(max(endpoint(p, s, r, C0, 0) for r in (0, 1)) < -6
                   for p in W.values())
    else:
        check_peak(W)
    # Derivatives of Q-2S at the two ends, for the active plans.
    left = W[parts[0][2]]
    right = W[parts[-1][3]]
    return parts, F(left[1], L)-4, F(2*right[0]+right[1], L)-8


def check_peak(W):
    m = 10**30
    x = 48+16*F(isqrt(6*m*m), m)
    y = x+F(16, m)
    u = sum((2**j*x-round(2**j*x))**2 / 4**j for j in range(32))
    ul, uh = u-2*(y-x), u+2*(y-x)+F(1, 4**33)  # U <= b <= 1/4
    for key in ((12, 13), (6, 13)):
        p = W[key]
        a, b = p[:2]
        assert a > 0 and b > 0
        # Monotone bounds on each term of 4 + (Q-2(S+U))/x^2 - 180/x - 2log2 x.
        low = Q(p, x-87)-2*(S(87, y-87)+uh)
        high = Q(p, y-87)-2*(S(87, x-87)+ul)
        assert low > 0
        ulog, vlog = log2(x)[0], log2(y)[1]
        cl = 4+low/y**2-180/x-2*vlog
        ch = 4+high/x**2-180/y-2*ulog
        assert C0 < F('-4.25329358709949') < cl < ch < F('-4.25329358709948')
        # G' = 2x*(4-C) -4x log2(x) -2x/ln2 -180 + Q' - 4(1+r)
        gl = 2*x*(4-ch)-4*y*vlog-2*y/dl-180+F(2*a*(x-87)+b,L)-4*(y-86)
        gh = 2*y*(4-cl)-4*x*ulog-2*x/dh-180+F(2*a*(y-87)+b,L)-4*(x-86)
        assert gl > 4 if key == (12, 13) else gh < -4


def main():
    cells = [check_cell(s) for s in range(45, 90)]
    parts = [v for runs, _, _ in cells for v in runs]
    for prev, curr in zip(cells, cells[1:]):
        assert curr[1]-prev[2] > 0  # s^2 (P'(s+) - P'(s-))
    assert 90+cells[0][1]-cells[-1][2]/2 == 20  # identified endpoints
    assert parts[0][0] == 45 and parts[-1][1] == 90
    assert parts[0][2] == parts[-1][3]
    for v, w in zip(parts, parts[1:]):
        assert v[1] == w[0] and v[3] == w[2]
    assert len(parts) == 65
    assert sum(v[2] != v[3] for v in parts) == 29
    assert [v[4] for v in parts if v[4]] == [(9, 13)]
    witnesses = {}
    for l, u, p, q, _ in parts:
        witnesses.setdefault(p, l)
        if u < 90:
            witnesses.setdefault(q, u)
    assert len(witnesses) == 25 and (9, 13) not in witnesses
    print("63261 plans per cell, 45 cells, 65 certified subintervals")
    print("29 irrational switches including one triple at 48+16 sqrt(6)")
    print("44 positive interior integer jumps; 45^2 times the seam jump = 20")
    print("25 strict winners, with dyadic witnesses")
    for (n, d), w in sorted(witnesses.items(), key=lambda item: item[0][::-1]):
        print(f"4^{n},{d}  {w}")
    print("Additional tied winner at the triple only: 4^9,13")
    print("P(64) = -37039/8448")
    print("-4.25329358709949 < P(48+16 sqrt(6)) < -4.25329358709948")


if __name__ == '__main__':
    main()
