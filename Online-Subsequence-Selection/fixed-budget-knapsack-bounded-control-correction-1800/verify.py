"""Finite exact diagnostics, not a proof of convergence or a Gaussian PDE solver."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb, factorial


def test_prices():
    # Exact continuous test laws in a relative-load coordinate v.
    # On each cell phi=1-1/T0 is linear with positive slope. Reward-weighted
    # mass per dv is a(1-phi), so scaled cost mass is a dv. The endpoints
    # v=-1 and 1/2 encode a finite local law plus possible no-offer mass.
    # We test the dual identities, not the asymptotic small-cost assumption.
    grid = [F(i, 8) for i in (-8, -3, -2, -1, 0, 1, 2, 3, 4)]
    choices = (F(1, 3), F(3, 4), F(5, 4))
    c = min(choices)
    mask_tests = errors = 0
    for left, middle, right in product(choices, repeat=3):
        slopes = [left, left, middle, right, middle, left, right, right]
        phi = [F(0)]
        for u, v, b in zip(grid, grid[1:], slopes):
            phi.append(phi[-1] + (v-u)*b)
        phi = [p-phi[4] for p in phi]
        assert max(phi) < 1 and phi[4] == 0
        widths = [v-u for u, v in zip(grid, grid[1:])]
        cell_mass = [(1-(p+q)/2)*width
                     for p, q, width in zip(phi, phi[1:], widths)]
        assert 0 < sum(cell_mass)*F(1, 4) < 1
        g = [F(0)]
        for width, m in zip(widths, cell_mass):
            g.append(g[-1]+width-m)
        g = [v-g[4] for v in g]
        assert min(g) == g[4] == 0
        base_net = sum(cell_mass[:4])-sum(widths[:4])
        # The full finite family of unions of these cells gives feasible
        # competitors jointly with the exact optimum when the cut is a knot.
        decisions = [(F(0), F(0))]
        for size, reward in zip(widths, cell_mass):
            decisions += [(s+size, r+reward) for s, r in decisions]
        assert len(decisions) == 256
        for root in (4, 9):
            L = root**2
            for j in range(1, 8):
                p = root*phi[j]
                z = root*grid[j]
                star = p*z-L*g[j]
                cut = (1 << j)-1
                assert 1/(1-p/root) == 1/(1-phi[j])
                # k E J + p sqrt L (1-EY/a) + G*(p)
                vals = [L*(base_net+s-r)+p*root*(1-s)+star
                        for s, r in decisions]
                assert min(vals) == vals[cut] == 0 and vals.count(0) == 1
                mask_tests += len(vals)
                for i in range(1, 8):
                    wrong = (1 << i)-1
                    q = root*phi[i]
                    assert vals[wrong] <= (q-p)**2/(2*c)
                    assert vals[wrong] == L*g[i]-p*root*grid[i]+star
                    errors += 1
    print("piecewise-price decisions:", mask_tests, "slope errors:", errors)


def test_ou():
    # P with rational contraction rho and standard invariant variance.
    def even_moment(j):
        if j % 2:
            return 0
        return factorial(j)//(2**(j//2)*factorial(j//2))

    def row(k, rho):
        return [comb(k, j)*rho**j*(1-rho*rho)**((k-j)//2)*even_moment(k-j)
                for j in range(k+1)]
    n = tests = 0
    for r, s in product((F(1, 7), F(3, 5), F(4, 5), F(1)), repeat=2):
        for k in range(13):
            left = row(k, r)
            inp = row(k, r*s)
            val = [sum(left[m]*row(m, s)[j] for m in range(j, k+1))
                   for j in range(k+1)]
            assert val == inp
            if k:
                assert [(j+1)*val[j+1] for j in range(k)] == [
                    k*r*s*x for x in row(k-1, r*s)]
            n += 1
        # For quadratic G the correction Hamiltonian is p^2/(2c).
        # A nonzero affine terminal profile tests the sign of its integral;
        # the theorem itself has zero terminal data.
        for c, alpha, z in product((F(1, 3), F(2)), (F(0), F(1, 7), F(-2)), range(-3, 4)):
            def S(rho, x):
                return rho*alpha*x+alpha**2*(1-rho**2)/(2*c)
            assert S(r*s, z) == S(s, r*z)+s*s*alpha**2*(1-r*r)/(2*c)
            p = s*alpha
            w = -p/c
            assert -p*w-c*w*w/2 == p*p/(2*c)
            tests += 1
    print("Gaussian semigroup and derivative rows:", n, "affine shifts:", tests)


def test_prefix():
    # A finite two-point analogue of the Gaussian recursion. We retain
    # exact contraction and displacement, replace the normal by +/-1
    # and use a rational stage weight in lieu of a logarithmic duration.
    rho, step, amp, delta = F(4, 5), F(2, 5), F(3, 5), F(1, 2)
    assert step == 2*(1-rho) and amp*amp+rho*rho == 1
    counts = [0, 0, 0, 0]
    for a, b in [(F(1, 2), F(3, 2)), (F(3, 2), F(1, 2)), (F(1), F(1))]:
        def slope(x):
            return x*(a if x < 0 else b)
        def G(x):
            return x*slope(x)/2
        def reward(i, x, w):
            u = (max(-1, min(1, x))+(-1)**i)*F(1, 2)
            v = (slope(x)+u)*w-G(x+w)+G(x)
            assert v <= 2-F(w*w, 8)
            return v
        @lru_cache(None)
        def dp(i, x):
            if i == 0:
                return F(0), 0
            def value(w):
                nxt = rho*x-step*w
                return delta*reward(i, x, w)+(dp(i-1, nxt-amp)[0]+dp(i-1, nxt+amp)[0])/2
            return max((value(w), w) for w in (-1, 0, 1))
        for i, x, y in product(range(1, 6), map(F, (-2, 0, 2)), (F(1, 3), F(-4, 5))):
            frontier = [(x, x, y, F(0), F(0), F(0), F(0), F(0))]
            val, other = dp(i, x)[0], dp(i, y)[0]
            for j in range(1, i+1):
                new = []
                for X, X0, Y, r, r2, en, displacement, wab in frontier:
                    w = dp(i-j+1, X)[1]
                    counts[0] += 1
                    counts[1] += w != 0
                    for noise in (-amp, amp):
                        u = rho*X-step*w+noise
                        zero = rho*X0+noise
                        alt = rho*Y-step*w+noise
                        assert u-alt == rho**j*(x-y)
                        disp = rho*displacement+step*w
                        assert zero-u == disp
                        new.append((u, zero, alt,
                                    r+delta*reward(i-j+1, X, w),
                                    r2+delta*reward(i-j+1, Y, w),
                                    en+delta*w*w, disp, wab+delta*abs(w)*rho**(j-1)))
                frontier = new
                p = F(1, len(frontier))
                cont, forced, shifted = [
                    p*sum(dp(i-j, z[k])[0] for z in frontier) for k in range(3)]
                r, r2, en, wab = [
                    p*sum(z[k] for z in frontier) for k in (3, 4, 5, 7)]
                assert val == r+cont and val >= forced
                assert en/8 <= 2*j*delta+cont-forced
                assert other >= r2+shifted
                assert val-other <= 4*abs(x-y)*wab+cont-shifted
                assert abs(r-r2) <= 4*abs(x-y)*wab
                counts[2] += 1
                counts[3] += len(frontier)
            dp.cache_clear()
    print("finite-noise control nodes:", counts[0], "nonzero:", counts[1],
          "prefix comparisons:", counts[2], "coupled states:", counts[3])


def test_barrier():
    # Divide the bracket without -gamma*C3 by (1+z^2)^gamma.
    n = 0
    for j, gamma, drift, sig in product(range(-180, 181),
                  (F(1, 4), F(1, 8), F(1, 20)), (-1, 0, 1), (F(1, 2), F(2))):
        z = F(j, 9)
        p = 1+z*z
        dp = 2*(1+gamma)*z
        dd = 2*(1+gamma)*(1+2*gamma*z*z/p)
        term = gamma*p+(drift-z/2)*dp+sig*dd/2
        assert term == -z*z+gamma+drift*dp+sig*(1+gamma)*(1+2*gamma*z*z/p)
        assert term <= 8-z*z/2
        n += 1
    print("normalized barrier tests:", n)


if __name__ == "__main__":
    test_prices()
    test_ou()
    test_prefix()
    test_barrier()
    print("PASS")

