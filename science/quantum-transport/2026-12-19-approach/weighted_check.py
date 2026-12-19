"""Independent diagnostics for weighted-three.md. Requires mpmath.

The cut checks are exact. Optimization and finite-interval checks are
high precision numerical diagnostics, not enclosures or a proof.
"""
from fractions import Fraction as F
from itertools import product
from mpmath import mp

mp.dps = 125
v = mp.findroot(lambda x: x * mp.tanh(x / 2) - 3, 3)
w = lambda x: 1 / (4 * mp.cosh(x / 2) ** 2)
L0 = 3 * v / 2                        # T_H=2, T_C=1
G0 = w(v) * L0 ** 2 / 2


def data(counts):
    # R, A, 0, 1, 2 in order
    r, a, *n = counts
    c = [[min(u, j) for j in n] for u in (r, a)]
    N = [x + y for x, y in zip(*c)]
    M = sum(c[1])
    nu = F(N[1], N[2])
    bar = (c[1][1] - nu * c[1][2]) / M
    D = [j for j in range(3) if N[j] > n[j]]
    assert D == [j for j in range(3) if n[j] < r+a]
    theta = [0, 1, -nu]
    d = min(abs(theta[j]-bar) for j in D)
    assert -nu < bar < 1
    assert (bar == 0) == (c[0][1]*c[1][2] == c[1][1]*c[0][2])
    k = 9 if not d else 8
    if k == 9:
        p = F(c[1][1], N[1])
        assert p == F(c[1][2], N[2]) and 0 in D
        V = p*(1-p)*N[1]*(1+nu)
        assert V == sum(theta[j]**2 * ((1-p)**2*c[1][j] + p**2*c[0][j])
                        for j in (1, 2))
        assert V*sum(1/F(c[i][j]) for i in (0, 1) for j in (1, 2)) == (1+nu)**2
    else:
        V = None
        assert d > 0
    return c, M, N, k, nu, bar, d, V


def enumerate_cuts():
    kcount = {8: 0, 9: 0}
    seen = 0
    for h, c, *p in product(range(1, 5), repeat=5):
        n = [h, c]+p
        opt = sum(sum(t >= l for t in n)**2 // 4 for l in range(1, max(n)+1))
        exponents = []
        for r, z in [(h, c), (c, h)]:
            for i, a in enumerate(p):
                S = [r, a, z]+p[:i]+p[i+1:]
                if sum(min(x, y) for x in S[:2] for y in S[2:]) == opt:
                    seen += 1
                    c1, M, N, k, nu, bar, d, V = data(S)
                    _, _, _, k2, nu2, bar2, d2, V2 = data(S[:3]+S[3:][::-1])
                    assert k == k2 and nu*nu2 == 1 and bar2 == -bar/nu
                    assert d2*nu == d and (k != 9 or V2*nu**2 == V)
                    exponents.append(k)
        l, L = sorted((h,c))
        a, b, upper = sorted(p)
        fast = ((L < b and a < b) or (L > b and upper > b)
                or (a <= l < b <= L) or (b <= l and L >= l+b))
        assert fast == (min(exponents) == 8)
        kcount[min(exponents)] += 1
    print('exact cut checks', seen, 'best k counts', kcount)


def minimum(N, coeff):
    # High precision damped Newton with analytic gradient and Hessian.
    def eval_cost(f, Y):
        cost = gf = gy = a = b = c = mp.mpf(0)
        for u, coef in zip((N[1]+Y, Y-N[2], Y), coeff):
            t = f/(2*u)
            H, Hp = 2*mp.cosh(v/2+t), 2*mp.sinh(v/2+t)
            q = coef*u*u/mp.sqrt(abs(f))
            cost += q*H
            gf += q/f*(-H/2+t*Hp)
            gy += q/u*(2*H-t*Hp)
            a += q/f**2*((mp.mpf('0.75')+t*t)*H-t*Hp)
            b += q/(f*u)*(-(1+t*t)*H+mp.mpf('1.5')*t*Hp)
            c += q/u**2*((2+t*t)*H-2*t*Hp)
        return cost, gf, gy, a, b, c

    def solve(sgn, lo, hi):
        y = mp.mpf(lo+1 if hi == mp.inf else hi-1 if lo == -mp.inf else (lo+hi)/2)
        f = sgn*min(abs(y+N[1]), abs(y-N[2]), abs(y))
        for _ in range(150):
            obj, gf, gy, a, b, c = eval_cost(f, y)
            det = a*c-b*b
            assert det > 0 and a > 0
            if abs(gf)+abs(gy) < mp.mpf('1e-26'):
                return obj, f, y
            df, dy = (b*gy-c*gf)/det, (b*gf-a*gy)/det
            for j in range(100):
                t = mp.mpf(2)**(-j)
                if (sgn*(f+t*df) > 0 and lo < y+t*dy < hi and
                    eval_cost(f+t*df, y+t*dy)[0] <= obj+t*(gf*df+gy*dy)/4):
                    f, y = f+t*df, y+t*dy
                    break
            else:
                raise ValueError('line search')
        raise ValueError('iteration limit')
    walls = [-mp.inf, -N[1], 0, N[2], mp.inf]
    return min(solve(s, l, r) for s in (-1, 1) for l, r in zip(walls, walls[1:]))


def solution(counts, m):
    c, M, N, k, nu, bar, d, V = data(counts)
    num = lambda r: mp.mpf(r.numerator) / r.denominator
    nu, bar, d = map(num, (nu, bar, d))
    h0 = 1 if m == 1 else 2
    A0 = 2*M*mp.sqrt(mp.mpf(M)/min(counts[:2]))
    iedges = [(2,3), (2,4), (3,4)]
    coeff = [mp.sqrt(b/min(counts[i],counts[j]))
             for (i, j), b in zip(iedges, (mp.mpf(1), nu, 1+nu))]
    val, f, Y0 = minimum(N, coeff)
    A1 = 2*mp.sqrt(h0*L0*w(v))*val
    if k == 8:
        best = 2*mp.sqrt(A0*A1)/d**mp.mpf('0.25')
        x, y = best/(2*A0), best/(2*A1)
    else:
        A2 = 3*M*M/(4*num(V))
        best = 9*(A2*(A0*A1)**4/4**8)**(mp.mpf(1)/9)
        x, y = 4*best/(9*A0), 4*best/(9*A1)
    return best, k, (c, M, N, nu, bar, h0, iedges, f/h0, Y0, x*x, L0*y*y)


nodes, weights = mp.gauss_quadrature(5, 'legendre')
quad = [((x+1)/2, y/2) for x, y in zip(nodes, weights)]


def replay(counts, m, k, pars, t):
    c, M, N, nu, bar, h0, iedges, F0, Y0, alpha, B = pars
    # Vanishing strict margins for these diagnostics.
    alpha *= 1+4*t if k == 8 else 1
    L = L0*(1+4*t)
    lam = [0, -B*(N[1]+Y0)/F0, -B*nu*(N[2]-Y0)/F0]
    gamma = mp.mpf('1.5') if k == 8 else 1
    delta = t**k
    rho = (0, 1, -1)
    U0 = m*B*(1+nu)/M if k == 8 else -m*M*L/(alpha*B*(1+nu))
    W0 = -1 if k == 8 else -U0

    def evaluate(U, W, Y, G, get_intervals=False):
        Z = m*B*bar*t**4+U*t**(4+gamma) if k == 8 else -L*t**5/alpha
        a = [0, -alpha*t**4*Z, 0, B*t**4, -B*nu*t**4]
        b = [3-h0, 3-h0+alpha*t**4]+[h0+x*t**4 for x in lam]
        loads = [[c[i][j]+t**gamma*rho[j]*r for j in range(3)]
                  for i, r in enumerate([W, (1 if k == 8 else U)])]
        R = [x+y for x, y in zip(*loads)]
        edges = [(2+j, i, loads[i][j]) for i in (0, 1) for j in range(3)]
        edges += [(1, 0, M), (2, 3, R[1]+Y), (2, 4, R[2]-Y), (3, 4, Y)]
        energy = [0]*5
        intervals = []
        S = 0
        for i, j, Q in edges:
            cap = min(counts[i], counts[j])
            center = (a[i]-a[j])/(b[j]-b[i])
            X = v+a[i]+b[i]*center
            D = abs(b[j]-b[i])
            sign = m*mp.sign(Q*(b[j]-b[i]))
            ell = k if (i >= 2 and j < 2) else k-2
            unit = t**ell
            pref = cap*D*unit**2/(G*delta**2)
            # Evaluate Fermi difference using a hyperbolic identity.
            def density(r):
                d = D*unit*r/2
                return (mp.sinh(d)/d)/(4*mp.cosh((X+b[i]*sign*unit*r)/2)
                                        *mp.cosh((X+b[j]*sign*unit*r)/2))
            width = mp.sqrt(2*abs(Q)/(w(X)*pref))
            for _ in range(3):
                mass = pref*width**2*sum(x*y*density(x*width) for x, y in quad)
                width -= (mass-abs(Q))/(pref*width*density(width))
            ee = unit*pref*width**3*sum(x*x*y*density(x*width) for x, y in quad)
            H = center*Q+mp.sign(Q)*sign*ee
            energy[i] += H
            energy[j] -= H
            S += D*ee
            intervals.append((i, j, *sorted((center, center+sign*unit*width))))
        if get_intervals:
            return a, b, intervals
        return (-energy[1]/t**(4+gamma),
                (lam[1]*energy[3]+lam[2]*energy[4])/t**gamma,
                energy[3], (1-delta)*S/delta-sum(N)*v)

    controls = mp.findroot(evaluate, (U0, W0, Y0, G0), tol=mp.mpf('1e-67'))
    a, b, intervals = evaluate(*controls, get_intervals=True)
    # Check actual aggregate mode use on every interval cell.
    endpoints = sorted(x for _, _, l, r in intervals for x in (l, r))
    for l, r in zip(endpoints, endpoints[1:]):
        occ = [0]*5
        for i, j, low, high in intervals:
            if low < (l+r)/2 < high:
                cap = min(counts[i], counts[j])
                occ[i] += cap
                occ[j] += cap
        assert all(x <= n for x, n in zip(occ, counts))

    # Independent replay using exact antiderivatives on each physical interval.
    with mp.workdps(210):
        def primitive(i, z):
            u = -mp.exp(-(v+a[i]+b[i]*z))
            q = -mp.log1p(-u)/b[i]
            return q, z*q+mp.polylog(2,u)/b[i]**2
        J, Z = [0]*5, [0]*5
        for i,j,l,r in intervals:
            parts = [primitive(i,r), primitive(i,l), primitive(j,r), primitive(j,l)]
            for vec, (u1,u2,u3,u4) in zip((J,Z), zip(*parts)):
                amt = min(counts[i], counts[j])*(u1-u2-u3+u4)
                vec[i] += amt
                vec[j] -= amt
        hot = 2 if m == 1 else 0
        assert max(abs(J[i]) for i in (1,3,4)) < mp.mpf('1e-32')*delta**2
        assert max(abs(Z[i]) for i in (1,3,4)) < mp.mpf('1e-24')*delta**3
        assert abs(Z[hot]/(v*J[hot]+Z[hot])/delta-1) < mp.mpf('1e-24')
        return (sum(N)-J[hot]/(G0*delta**2))/t**2


if __name__ == '__main__':
    enumerate_cuts()
    for counts in [(1,1,1,1,1), (1,1,2,1,1), (1,2,1,2,1), (2,2,2,2,1)]:
        for m in (1,-1):
            best, k, pars = solution(counts, m)
            flipped, k2, _ = solution(counts[:3]+counts[3:][::-1], m)
            assert k == k2 and abs(flipped-best) < mp.mpf('1e-40')
            if counts == (1,1,1,1,1) and m == 1:
                assert abs(best-mp.mpf('38.55653937526')) < mp.mpf('1e-11')
            obs = [replay(counts,m,k,pars,mp.mpf(2)**(-j)) for j in (8,14)]
            assert abs(obs[1]/best-1) < mp.mpf('0.002')
            print('R,A,0,1,2', counts, 'm', m, 'k', k, 'target', mp.nstr(best,13),
                  'loss/t^2 at t=2^-8,2^-14', *(mp.nstr(x,13) for x in obs))
