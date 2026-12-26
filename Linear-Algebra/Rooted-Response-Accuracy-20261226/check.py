"""Deterministic checks for Sections 2 and 5–8. Run with Python 3.11+.

The rational checks use Fraction and no random sampling. Floating point
arithmetic is used only in the explicit profile, limit and mesh comparisons.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement as multisets, product
from math import comb, isclose, isqrt, log, sqrt
from random import Random

from accuracy import grid, reciprocal, diameter, second_profile
from triple import gain


def allsets(s):
    return [a for j in range(len(s)+1) for a in combinations(s, j)]


def sampling():
    # Compare actual sampling and thinning, with unrelated variable loads,
    # to the bivariate falling-factorial formula of Lemma 2.1 at all orders.
    n = 7
    A, B = tuple(range(3)), tuple(range(3, n))
    universe = tuple(range(n))
    rng = Random(13173)
    count = 0
    for rep in range(4):
        V = [[Q(rng.randrange(-3, 4), 4) for _ in range(3)] for _ in universe]
        z = [Q(rng.randrange(6), 3) for _ in universe]
        H = [[sum(x*y for x, y in zip(V[i], V[j]))+(1+z[i])*(i == j)
              for j in universe] for i in universe]
        g = [Q(i, 65) for i in rng.sample([48, 36, 24, 7, 0, 0, 0], n)]
        theta = [Q(i, n-1) for i in rng.sample(universe, n)]
        f, M, thin = {}, {}, {}
        for S in allsets(universe):
            f[S] = gain(H, g, S, 0)
            M[S] = f[S] - sum(M[T] for T in allsets(S) if T != S)
            thin[S] = sum(f[T]*prod(theta[i] if i in T else 1-theta[i] for i in S)
                          for T in allsets(S))
        for r, s in product(range(len(A)+1), range(len(B)+1)):
            exact = sum(thin[a+b] for a in combinations(A, r)
                        for b in combinations(B, s))/Q(comb(len(A), r)*comb(len(B), s))
            pred = 0
            for S in M:
                i = len(set(A).intersection(S))
                j = len(S)-i
                pred += (M[S]*prod(theta[h] for h in S)
                         * Q(comb(r, i), comb(len(A), i))
                         * Q(comb(s, j), comb(len(B), j)))
            assert pred == exact
            count += 1
    print("Panel/retention identities, exact over all subsets =", count)


def prod(values):
    y = 1
    for x in values:
        y *= x
    return y


def grids():
    count = 0
    for k in range(2, 101):
        d = grid(k)
        assert d == max(Q(i*(k-i), k*(k+i)) for i in range(k+1))
        if k > 12:
            continue
        e = Q(k-1, 2*k)
        E, R = 0, 0
        for y in multisets([Q(j, 4) for j in range(5)], k):
            s, v = sum(y)/k, sum(x*x for x in y)/k
            E = max(E, abs((1-d)*v-s*s))
            if s:
                R = max(R, abs((1-e)*v/s-s))
            count += 1
        assert E == d and R == e
    print("Exact d_k scan through k=100, absolute/relative multisets through 12 =", count)


def laws():
    # Check the dual against a primal vertex enumeration. For two
    # probabilities with one active inequality, a vertex has <=3 atoms total.
    rng = Random(827)
    count = 0
    for n in range(2, 9):
        for _ in range(18):
            pts = [(Q(i), Q(rng.randrange(-12, 13), 7)) for i in range(n)]
            D = Q(rng.randrange(4*n), 4)
            val = max(abs(f-g) for x, f in pts for y, g in pts if abs(x-y) <= D)
            for x, f in pts:
                for (a, u), (b, v) in combinations(pts, 2):
                    for z in (x-D, x+D):
                        if a <= z <= b:
                            val = max(val, abs(f - ((z-a)*v+(b-z)*u)/(b-a)))
            assert diameter(pts, D) == val
            count += 1
    print("Exact primal/dual piecewise linear comparisons =", count)
    for D in (0, .3, .5, 1, 1.75, 3):
        pts = [(1+3*i/60, 1/(1+3*i/60)) for i in range(61)]
        assert isclose(diameter(pts, D), reciprocal(1, 4, D), abs_tol=1e-12)
    print("Reciprocal comparisons at six mesh-aligned optima passed")

def law_gain(k, n, xs, ys, mode, sign):
    # Two classes suffice for the sharp [1,4] inverse example. Column
    # three is decoupled, so its labels may be omitted in every test.
    m, q = isqrt(n*k), Q(k, n)
    e = (grid(k), Q(k-1, 2*k))[mode]
    delta = -Q(1, 2)
    D = 4 - 3*q - sign*(1-e)*q*delta/2
    # The first law has weights 5/6 at 1 and 1/6 at 4, the other is at 2.
    mu, nu, sq = (Q(3,2), Q(7,2), Q(5,4)) if sign == 1 else (2, 2, 0)
    s = sum((1/(D+z) for z in xs), Q(0))/(n-2*m)
    v = sum((1/(D+z) for z in ys), Q(0))/m
    result = s/(1+(mu-D-sq*v/(1+(nu-D)*v))*s)
    if n == 1024 and xs:
        # Direct rational solve after a diagonal congruence. Scale active
        # rows by sqrt(n-2m), secondary rows by sqrt(m)/sqrt(5/4).
        a, b = len(xs), len(ys)
        V = list(range(a+b))
        H = [[(mu-D if i < a and j < a else
               (nu-D)*Q(4,5) if min(i, j) >= a else int(sign == 1))
              for j in V] for i in V]
        for i, z in enumerate(xs+ys):
            H[i][i] += (D+z)*((n-2*m) if i < a else m*Q(4,5))
        assert gain(H, [Q(1)]*a+[Q(0)]*b, V, 0) == result
    return result


def matched():
    print("Exact finite inverse examples, k=4, full mean gap 1/2 and inverse gap 3/8")
    print("q             absolute / prediction    relative / prediction")
    k = 4
    count = 0
    records = []
    for r in (16, 128, 1024, 8192):
        n, q = k*r*r, Q(1, r*r)
        rates = []
        for mode in range(2):
            worst = 0
            for reading in multisets(range(7), k):
                # 0 is padding, 1..3 and 4..6 have respective loads 0,4,12.
                loads = [0, 4, 12]
                xs = [loads[i-1] for i in reading if 1 <= i <= 3]
                ys = [loads[i-4] for i in reading if i >= 4]
                u, v = [law_gain(k, n, xs, ys, mode, t) for t in (1, -1)]
                if max(u, v):
                    worst = max(worst, abs(u-v)/(max(u, v) if mode else 1))
                count += 1
            scale = (q*q*grid(k)/32, q*Q(k-1, 16*k))[mode]
            rates.append(worst/scale)
        print(f"{str(q):<14}{float(rates[0]):.9f}              {float(rates[1]):.9f}")
        records.append(rates)
    # Regression checks on this finite table only. The coarse example
    # falsifies a tentative 15/r envelope on relative deviation from 1.
    assert records[0][0]-1 > Q(15, 16)
    assert all(1 < y < x for col in zip(*records) for x, y in zip(col, col[1:]))
    assert max(records[-1])-1 < Q(1, 500)
    print("Two-group load multisets (both error conventions) =", count)


def star():
    # Evaluate actual compressed Schur complements with rational inputs.
    # Bound checks and convergence use floats. The growing dimensions
    # are never materialized. Each star has one hub, leaves exchangeable.
    print("First moment gap divided by (worst tested relative discrepancy / q)")
    print("R     pair 0,1    pair 0,4sqrt(2)    sweep sample   adaptive on 0,1 example")
    count = 0
    for R in (4, 8, 16, 32):
        k, n = R**2, R**8
        q, h = Q(k, n), Q(k-1, k)
        m, gamma = 4-Q(1, R), Q(1, 10*R)
        p = 1/(1+gamma**2)
        root = Q(1414213562373095, 10**15)
        t = Q(log(n/k)*4)
        l = Q(4/log(n/k))
        # The algorithm's threshold always selects the hub alone here.
        assert float(n*4*p/(m+q)) > float(q)**(-1/8)
        assert float(n*4*p*gamma**2/(m*(n-1))) < float(q)**(-1/16)
        policies = [
            (m/((m+1)*(2*m+1)), [(0, 0), (1, 1)]),
            (4*root*m/((m+4*root)*(2*m+4*root)), [(0, 0), (4*root, 4*root)]),
            (3-2*root, [(j, j) for j in (0, 1, m, m*root, 4*root, 8, 32)]),
            (m/((m+1)*(2*m+1)), [(0, 0), (t, l)])]
        answers = []
        for v, loads in policies:
            def gain_at(j, t0, l0, sign):
                d = m-sign*q*h*gamma**2*v
                xi = m*gamma+sign*gamma/2
                assert abs(d-m)+abs(xi) < 4-m
                u = Q(j, n-1)/(m+l0)
                return p*(gamma**2*u + (1-gamma*xi*u)**2/(d+t0-xi**2*u))
            worst = 0
            for t0, l0 in loads:
                for j in range(k):
                    x, y = (gain_at(j, t0, l0, s) for s in (1, -1))
                    worst = max(worst, abs(x-y)/max(x, y))
                    count += 1
            answers.append(float(2*p*gamma**2*(1-q*h*v)*q/worst))
        print(f"{R:>2}    {answers[0]:10.6f}    {answers[1]:10.6f}       {answers[2]:10.6f}      {answers[3]:10.6f}")
        for ans, pred in zip(answers, [45] + 2*[4*(3+2*sqrt(2))]):
            assert abs(ans/pred-1) < 1/R
        assert answers[3] < answers[0]
    print("Star counts and load pairs tested =", count)
    print("The finite sweep sample is not a verification over continuous loads.")


def threshold():
    for n, k in [(51, 2), (128, 4), (4096, 9)]:
        r = [1/8] + [1/(8*(n-1))]*(n-1)
        _, z = second_profile(r, 4, k)
        assert z[0] == 4*log(n/k) and z[1:] == [4/log(n/k)]*(n-1)
        _, z = second_profile([1/(4*n)]*n, 4, k)
        assert len(set(z)) == 1 and z[0] == 4/log(n/k)
    print("Adaptive splits, concentrated and uniform singleton reports passed")


def cubic():
    # Section 8. Compare exact block gains to a direct solve, including
    # an intermediate load which detects the first-order perturbation.
    print("Cubic example on [1,4]. Exact differences, scaled, shown in decimal")
    print("1/v     worst at 0,1 / v^3    full at 1/2 / v    first moment / v")
    for r in (100, 1000, 10000, 100000):
        v = Q(1, r)
        def values(x):
            H = [[Q(2), Q(1, 2)+5*x], [Q(1, 2)+5*x, 2+25*x]]
            assert all(1 < H[j][j]-abs(H[0][1]) and
                       H[j][j]+abs(H[0][1]) < 4 for j in (0, 1))
            g = [Q(1), x]
            u = 1+x*x
            read = {(S, t): gain(H, g, S, t)/u for S in ((0,), (1,), (0,1))
                    for t in (0, 1, Q(1, 2))}
            for t in (0, 1, Q(1, 2)):
                num = 2+25*x+t + x*x*(2+t) - 2*x*(Q(1, 2)+5*x)
                den = (2+t)*(2+25*x+t) - (Q(1, 2)+5*x)**2
                assert read[(0,1), t] == num/(u*den)
            moment = sum(g[i]*H[i][j]*g[j] for i, j in product(range(2), repeat=2))/u
            return read, moment
        f, a = values(v)
        h, b = values(-v)
        worst = max(abs(f[k]-h[k]) for k in f if k[1] in (0, 1))
        key = ((0, 1), Q(1, 2))
        gap = abs(f[key]-h[key])/v
        assert (a-b) == (2*v+50*v**3)/(1+v*v)
        assert worst == 480*v**3/((1+v*v)*((Q(15, 4)-25*v*v)**2-(45*v)**2))
        assert 34 < worst/v**3 < 35 and Q(1, 80) < gap < Q(1, 60)
        print(f"{r:6}  {float(worst/v**3):19.9f}  {float(gap):16.9f}  {float((a-b)/v):16.9f}")


if __name__ == "__main__":
    sampling()
    grids()
    laws()
    matched()
    threshold()
    star()
    cubic()
    print("PASS")
