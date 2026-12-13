"""Exact finite checks for 1802. No asymptotic assertion is inferred."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import factorial
from bisect import bisect_right


def fit_error(grid, slopes):
    # Piecewise linear, constant-slope extensions on both sides.
    vals = [F(0)]
    for u, v, r in zip(grid, grid[1:], slopes):
        vals.append(vals[-1]+r*(v-u))

    def f(x):
        j = max(0, min(len(slopes)-1, bisect_right(grid, x)-1))
        return vals[j]+(x-grid[j])*slopes[j]

    @lru_cache(None)
    def cost(left, right):
        mid = (left+right)/2
        length = right-left
        knots = [left]+[k for k in grid if left < k < right]+[right]
        u = v = w = F(0)
        for a, b in zip(knots, knots[1:]):
            c = (a+b)/2
            y, z = f(a), f(b)
            q = (y+z)/2
            u += (b-a)*q
            v += (b-a)*((a-mid)*y+4*(c-mid)*q+(b-mid)*z)/6
            w += (b-a)*(y*y+4*q*q+z*z)/6
        residual = w-u*u/length-12*v*v/length**3
        assert residual >= 0
        return residual

    return cost


def tree_checks():
    hinge = fit_error(list(map(F, [-1, 0, 1])), (F(0), F(1)))
    for h in (F(1, 1000), F(1, 3), F(2), F(100)):
        assert hinge(-h, h)/h**3 == F(1, 24)

    total = nesting = moments = 0
    for slopes in product((1, 3), repeat=4):
        cost = fit_error([F(j, 4) for j in range(5)], slopes)
        D = 4
        tree = {}
        carleson = F(0)
        for depth in reversed(range(D+1)):
            length = F(1, 2**depth)
            for j in range(2**depth):
                a = j*length
                d = cost(a-length, a+2*length)/length**3
                children = tree.get((depth+1, 2*j), []) + tree.get((depth+1, 2*j+1), [])
                sums = [d+s for s in (children or [0])]
                tree[depth, j] = sums
                carleson = max(carleson, sum(sums)/len(sums))
                total += 1
                for y in (a, a+length/3, a+length):
                    for r in (F(1,2), F(3,4), F(1), F(2), F(3), F(4)):
                        h = r*length
                        beta2 = cost(y-h, y+h)/h**3
                        if r <= 1:
                            assert beta2 <= 8*d
                        else:
                            assert d <= 64*beta2
                        nesting += 1
        for sums in tree.values():
            assert sum(sums) <= len(sums)*carleson
            for k in range(1, 9):
                assert sum(x**k for x in sums) <= len(sums)*factorial(k)*carleson**k
                moments += 1
    print("hinge fits: 4; tree nodes:", total, "nested comparisons:", nesting,
          "moment checks:", moments)


def samples():
    # For a uniform size law m(t)=t^2/2, the normalized threshold
    # is sqrt(N/n). Assign by exact squaring on a grid of width 1/K.
    # For N<=n,m<=2N spacing is >= |n-m|/(6N).
    ntests = blocks = 0
    for N in (7, 16, 31, 65, 143, 257):
        for K in (2, 4, 8, 16, 32):
            if K > N:
                continue
            bins = [0]*K
            for n in range(N, 2*N):
                j = 0
                while j+1 < K and (j+1)**2*n <= K*K*N:
                    j += 1
                assert j*j*n <= K*K*N <= (j+1)**2*n
                assert n == N or K*K*N < (j+1)**2*n
                bins[j] += 1
                ntests += 1
            assert max(bins)*K <= 7*N
            blocks += 1
    print("exact uniform-law grid assignments:", ntests, "blocks:", blocks)


def staircase():
    rho = F(9, 8)
    c = (rho**2-1)/(2*(rho**3-1))
    def bounds(s):
        upper = c*s**3
        # Only [s_i, s_i+s_i^2] differs from the upper plateau.
        err = (1-1/rho)*(s**4/(rho**4-1)+s**5/(2*(rho**5-1)))
        return upper-err, upper
    assert rho**3 < F(3,2)
    steps = 0
    for j in range(32, 257):
        s = rho**(-j)
        assert s < rho-1
        low, high = bounds(s)
        l2, h2 = bounds(s/rho)
        assert 0 < l2 <= h2 < low <= high
        assert high/l2 < F(3, 2)
        assert F(11, 10)*high/l2 < F(33, 20)
        # The error divided by s^3 decreases towards smaller intervals;
        # the limiting ratio test is not a numerical quadrature.
        assert (h2-l2)*rho**3 < high-low
        steps += 1
    print("exact staircase moment ratio enclosures:", steps)


def tilt():
    # If c (b-v)^2 <= H <= C (b-v)^2 and sigma2 is the lower
    # variance bound, choose a common positive/negative tilt amplitude.
    trials = 0
    for c, C, sigma2 in product((F(1,5), F(1,2)), (F(1), F(5)), (F(1,7), F(3,2))):
        k = 4*C/sigma2
        for b, v in product(range(-12, 13), repeat=2):
            assert C*(b-v)**2-k*sigma2*v*v/2 <= 2*C*b*b
            assert c*(b-v)**2+k*sigma2*v*v/2 >= c*b*b/2
            trials += 1
    print("two-sided Gaussian tilt comparisons:", trials)


def tensor():
    n = 0
    intervals = [(i, j) for i in range(3) for j in range(i+1, 4)]
    for states in product((1, 11), repeat=9):
        rows = [states[3*i:3*i+3] for i in range(3)]
        cols = list(zip(*rows))
        def k1(vecs):
            return max(F(sum(v[a:b]), (b-a)*min(v[a:b]))
                       for v in vecs for a, b in intervals)
        upper = k1(rows)*k1(cols)
        for (a, b), (c, d) in product(intervals, repeat=2):
            vals = [rows[i][j] for i in range(a, b) for j in range(c, d)]
            assert sum(vals) <= upper*len(vals)*min(vals)
            n += 1
    print("finite rectangle tensorizations:", n)


if __name__ == "__main__":
    tree_checks()
    samples()
    staircase()
    tilt()
    tensor()
    print("PASS")

