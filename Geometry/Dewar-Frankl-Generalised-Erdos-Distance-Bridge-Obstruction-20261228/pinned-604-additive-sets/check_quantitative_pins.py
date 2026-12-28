"""Finite tests for quantitative-pins.md. Python 3.10+, standard library.

Use every subset of a 4-by-3 lattice for the optimization. Floating-point
tests check logarithmic estimates with slack. Variance identities and the
additive overlap model below use exact rational arithmetic.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import expm1, isclose, log


def subsets(points, low=1):
    for k in range(low, len(points)+1):
        yield from combinations(points, k)


def distance(x, y):
    return sum((a-b)**2 for a, b in zip(x, y))


def counts(points):
    rows = Counter((x, distance(x, y)) for x, y in permutations(points, 2))
    return {(x, y): rows[x, distance(x, y)] for x, y in permutations(points, 2)}


def close(x, y):
    assert isclose(x, y, rel_tol=1e-9, abs_tol=1e-12), (x, y)


def optimizer():
    grid = tuple(product(range(4), range(3)))
    L = log(2*len(grid))
    km = {s: counts(s) for s in subsets(grid, 2)}
    print(f"optimization over {len(km)} subsets of a 4 by 3 grid")
    for a, sigma in [(0.95, .05), (1.40, .2), (1.72, 2.)]:
        b = a/(4*L)

        def w(m, k):
            return max(0., expm1(sigma*(min(log(k), a)-a/4-b*log(m))))

        def density(s):
            return sum(w(len(s), k) for k in km[s].values())/len(km[s])

        sites = max(km, key=density)
        m, d = len(sites), density(sites)
        assert d > 0 and m > 2
        weight = {e: w(m, k) for e, k in km[sites].items()}
        total = m*(m-1)*d
        close(sum(weight.values()), total)


        for y in sites:
            sub = tuple(x for x in sites if x != y)
            change = sum(weight[e] for e in km[sub])-density(sub)*len(km[sub])
            incoming = {x: weight[x, y] for x in sub}
            outgoing = sum(weight[y, x] for x in sub)
            assert change <= sigma*(m-1+sum(incoming.values())) + 1e-10
            assert (outgoing+sum(incoming.values())+change)/total >= 2/m-1e-10

            # Recover the entire incoming distribution by integrating layers.
            levels = sorted(set(incoming.values()) | {0})
            recovered = Counter()
            for lo, hi in zip(levels, levels[1:]):
                layer = [x for x, wxy in incoming.items() if wxy >= hi]
                mass = (hi-lo)*len(layer)/total
                for x in layer:
                    recovered[x] += mass/len(layer)
            for x, value in incoming.items():
                close(recovered[x], value/total)

        # Check (4) and (4a) with the exact cost 1+1/d, since these
        # finite examples need not have d >= 1.
        for cell in subsets(sites, 2):
            s = len(cell)
            factor = 1+sigma*b*log(m/s)
            cost = q = 0.
            masses = Counter()
            for edge, ks in km[cell].items():
                k = km[sites][edge]
                qxy = weight[edge]/total
                assert (factor*weight[edge]
                        <= w(s, ks)+sigma*(1+weight[edge])*log(k/ks)+1e-12)
                cost += (1+weight[edge])*log(k/ks)/total
                q += qxy
                masses[F(ks, k)] += qxy
            pi = s*(s-1)/(m*(m-1))
            assert factor*q <= pi+sigma*cost+1e-10
            for u in masses:
                good = sum(v for p, v in masses.items() if p >= u)
                assert good <= (1+1/d)*float(u)**(-sigma)*pi+1e-10
        print(f"sigma={sigma:g}, m={m}, {2**m-m-1} cell bounds, all incoming layers")


def thinning():
    # A selected target set stays in the cell. Average over every
    # outcome of independent inclusion of the remaining vertices.
    sites = tuple(product(range(3), repeat=2))
    original = counts(sites)
    trials = 0
    for width in (1, 2, 3):
        theta = F(width, 8)
        targets = set(sites[:width])
        others = tuple(x for x in sites if x not in targets)
        good = Counter()
        epairs = mass = F(0)
        for sub in subsets(others, 0):
            prob = theta**len(sub)*(1-theta)**(len(others)-len(sub))
            cell = tuple(targets)+sub
            epairs += prob*len(cell)*(len(cell)-1)
            mass += prob
            for (x, y), size in counts(cell).items():
                if y in targets and size >= theta*original[x, y]/2:
                    good[x, y] += prob

        assert mass == 1
        assert epairs <= 8*theta**2*len(sites)*(len(sites)-1)
        for x, y in original:
            if y in targets:
                assert good[x, y] >= theta/8
                trials += 1
    # Verify nestedness of the source sets H_y for every initial
    # threshold arising in these cells and every one-site enlargement.
    cells = {s: counts(s) for s in subsets(sites)}
    tests = 0
    for small, ks in cells.items():
        for v in sites:
            if v not in small:
                larger = tuple(x for x in sites if x in small or x == v)
                for e in ks:
                    assert F(ks[e], original[e]) <= F(cells[larger][e], original[e])
                    tests += 1
    print(f"thinning, {trials} selected incidences, {tests} nested fractions")



def signed_law():
    # Exhaust every possible pair of cardinalities and overlap.
    tested = 0
    for m in range(2, 22):
        for k in range(2, m+1):
            for s in range(m+1):

                for b in range(max(0, k+s-m), min(k, s)+1):
                    t, p = F(s, m), F(b, k)
                    pb = F(b*(b-1), k*(k-1))
                    mix = p*(F(k, m)*F(b-1, k-1)+F(s-b, m))
                    pi = F(s*(s-1), m*(m-1))
                    rhs = (p-t)**2+(F(2*k, m)-1)*p*(1-p)/(k-1)-t*(1-t)/(m-1)
                    assert pb-2*mix+pi == rhs
                    assert mix <= t*p
                    if b >= 2:
                        assert pb >= p**2/2
                    if s < 2:
                        assert pb == mix == pi == 0
                    tested += 1
    print(f"signed variance and singleton exclusions, {tested} feasible sizes")


def overlaps():
    # All triples with weight equal to the sum of their vertex labels.
    # A pair i,j receives overlap c+(m-3)(i+j), an additive kernel.
    sites = tuple(range(8))
    m = len(sites)
    cells = list(combinations(sites, 3))
    pairs = list(permutations(sites, 2))
    potential = {x: (m-3)*x for x in sites}
    alpha = F(1, m)
    A = sum(potential.values())*alpha
    W2 = sum(sites)+2*A
    for x, y in pairs:
        assert sum(sum(s) for s in cells if x in s and y in s) == (
            sum(sites)+potential[x]+potential[y])
    q = {(x, y): F((x+1)**2*(y+2)) for x, y in pairs}
    mass = sum(q.values())
    q = {e: t/mass for e, t in q.items()}
    marg = {x: sum(q[x, y]+q[y, x] for y in sites if y != x) for x in sites}
    xi = 1-min(marg.values())/(2*alpha)
    excess = {x: marg[x]-2*(1-xi)*alpha for x in sites}

    assert sum(excess.values()) == 2*xi
    lhs = sum(sum(s)*sum(q[e] for e in permutations(s, 2)) for s in cells)
    rhs = W2-2*xi*A+sum(excess[x]*potential[x] for x in sites)
    assert lhs == rhs
    cross = sum(sum(s)*len(s)*alpha*sum(excess[x] for x in s) for s in cells)
    assert cross <= 2*sum(excess[x]*(W2+potential[x]) for x in sites)
    print(f"additive overlap identity (6) on {len(cells)} cells, excess bound (9a)")


def mobius():
    # B1=0, B2=2. One finite and one escaping second source.
    for escaping in (False, True):
        previous = None
        for j in range(2, 16):
            a = F(1, 2**j)
            b = F(1, 3) if not escaping else F(2**j)
            def phi(z):
                return b+(2-b)*(-a)/(z-a)
            assert phi(0) == 2
            values = [phi(z) for z in (-3, -1, 1, 3)]
            errors = [abs(1/u) if escaping else abs(u-b) for u in values]
            if previous is not None:
                assert max(errors) < previous
            previous = max(errors)
        assert previous < F(1, 10000)
    print("finite and escaping source coordinates, 14 scales each")


if __name__ == "__main__":
    optimizer()
    thinning()
    signed_law()
    overlaps()
    mobius()
