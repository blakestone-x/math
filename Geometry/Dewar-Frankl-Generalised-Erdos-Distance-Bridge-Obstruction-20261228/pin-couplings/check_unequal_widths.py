"""Exact finite diagnostics for unequal-widths.md. Python 3.10+."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import ceil, isqrt

if not __debug__:
    raise RuntimeError("run with assertions enabled")


def difference(x, y):
    return max(abs(a-b) for a, b in zip(x, y))


def charges(x, y, w):
    r = difference(x, w)+difference(y, w)
    return tuple(min(r, max(a, b)) for a, b in zip(x, y))


def pruning():
    # Profiles in log base 2, with zero at the floor B. On a side
    # carrying a positive charge c, the larger width is >= B*2^c.
    # Check the local exponential moment even with arbitrary dependence
    # of the two agreement indicators. For fixed marginal bounds their
    # simultaneous occurrence is worst at the smaller marginal bound.
    tested = none = one = two = 0
    for depth in (1, 2, 4):
        beta = F(1, 4*depth)
        eps = F(1, 6*12**6)  # λ^6 / 6 at λ = 1/12
        cap = 8  # Includes the possible density increase by the kernel.
        bottom = 64*depth
        profiles = list(product((0, 1, 8, 16, 96), repeat=2))
        for x, y, w in product(profiles, profiles, profiles[::4]):
            r = difference(x, w)+difference(y, w)
            costs = charges(x, y, w)
            if not r:
                continue
            assert all(abs(a-b) <= c <= r for a, b, c in zip(x, y, costs))
            # Round up both the probabilities and 2^(beta*c). The
            # lower bound 1+eps*beta*r/2 uses log(2)>1/2.
            probabilities = [F(cap, 2**((bottom+c)//depth)) if c else F(0)
                             for c in costs]
            growth = [2**ceil(c*beta) for c in costs]
            overlap = min(probabilities)
            moment = 1 + sum(q*(g-1) for q, g in zip(probabilities, growth))
            moment += overlap*(growth[0]-1)*(growth[1]-1)
            assert moment <= 1 + eps*beta*r/2
            tested += 1
            none += not any(costs)
            one += sum(c > 0 for c in costs) == 1
            two += all(costs)
    assert none + one + two == tested and none and one and two
    # Agreement on the fixed coordinate is certain on two lines with
    # the same origin. Charging the full profile difference would fail.
    assert charges((0, 32), (0, 96), (0, 64)) == (0, 64)
    print("agreement profiles", tested, "zero", none, "single", one, "double", two)


def extraction():
    # Check the local exponential tilt after x,y are fixed. Here P is
    # log_2 p in a dyadic model for the scalar inequality.
    # λ=1/12. Strip the common floor B from the lift estimate.
    cases = branches = positive = 0
    for P in (144, 720, 1440, 4320, 8640):
        p = 2**P
        for J in (0, 1, P//4, P//2, P, 2*P, 4*P, 8*P):
            # r_p(j,w) <= 4P on this grid. Max over eligible sides
            # occurs at the largest width, but also try smaller ones.
            for t in range(1+J//20736):
                assert 20736*t <= J <= 8*P
                # Gain from the output-width ratio has already been
                # charged. Before the tilt this side costs <= 2^t/p^r.
                last = 1 + (2*J)//(143*P//144)
                extra = F(0)
                for r in range(1, last+1):
                    c = min(143*r*P//144, 2*J)
                    assert c >= F(143, 144)*min(J, r*P)
                    assert c <= r*P
                    cost = F(2**t*(2**c-1), p**r)
                    extra += cost
                    if r == last:
                        assert c == 2*J
                        extra += cost/(p-1)  # all higher powers
                    branches += c < 2*J
                # 2^c-1 <= 2J*2^c, and t <= P/2592.
                assert extra <= F(4*J, 2**(P//288))
                positive += t > 0 and extra > 0
                cases += 1
    assert branches and positive
    print("tilted denominator sums", cases, "positive side profiles", positive,
          "uncapped powers", branches)


def equality_cases():
    # Zero-error limits of the two-label inequalities. y has the
    # higher order on side 0, z on side 1. Q is r*log p in common
    # units. Zero agreement charges and equality in both bounds
    # force each positive gain to be Q.
    profiles = list(product((0, 1, 2, 4), repeat=2))
    counts = Counter()
    slack = 0
    for w, x, y, z in product(profiles, repeat=4):
        rx, ry, rz = (difference(v, w) for v in (x, y, z))
        jy, jz = rx+ry, rx+rz
        fixed_y = max(x[0], y[0])
        fixed_z = max(x[1], z[1])
        if min(jy, fixed_y) or min(jz, fixed_z):
            continue
        for q in (1, 2, 3, 4):
            gy = min(q, max(0, y[1]-x[1]))
            gz = min(q, max(0, z[0]-x[0]))
            cy = min(q, 2*jy) if not fixed_y else 0
            cz = min(q, 2*jz) if not fixed_z else 0
            assert gy <= cy and gz <= cz
            if gy+gz < cy+cz:
                slack += 1
                continue
            assert gy in (0, q) and gz in (0, q)
            if gy and gz:
                assert x == (0, 0) and y[0] == z[1] == 0
                assert min(y[1], z[0]) >= q
                assert sum(2*r >= q for r in (rx, ry, rz)) >= 2
                counts["h"] += 1
            elif gy:
                assert x == z == w and ry >= q
                counts["a"] += 1
            elif gz:
                assert x == y == w and rz >= q
                counts["b"] += 1
            else:
                assert x == y == z == w
                counts["neutral"] += 1
    assert counts["a"] == counts["b"] and len(counts) == 4 and slack
    print("local equality cases", sorted(counts.items()), "strict", slack)


def half_bound():
    # Signs give the two colors. Absolute values are square roots of
    # v_y(p), in units chosen above the large-change threshold. The
    # available budget D_y can exceed the sum of the weights.
    arms = [(0, 0, 0, 0), (9, 0, 0, 0), (-9, 0, 0, 0),
            (6, -2, 1, 0), (-5, 3, 0, -1), (2, 0, -5, 6),
            (0, -4, -3, 2), (7, 6, 5, -7), (-3, 5, -6, 2)]
    roots = [isqrt(max(0, sum(t*t for t in a)-1))+1 if any(a) else 0
             for a in arms]
    assert all(d*d >= sum(t*t for t in a) for a, d in zip(arms, roots))
    pairs = {}
    for i, a in enumerate(arms):
        for j, b in enumerate(arms):
            h = sum(-u*v for u, v in zip(a, b) if u*v < 0)
            pairs[i, j] = F(h, roots[i]*roots[j]) if h else F(0)
    worst = F(0)
    least = F(1)
    tests = 0
    for weights in product((0, 1), repeat=len(arms)):
        if not sum(weights):
            continue
        raw = [w*(1+i%3) for i, w in enumerate(weights)]
        masses = [F(w, sum(raw)) for w in raw]
        # Include an equally weighted extremizer.
        if sum(weights) == 2 and weights[1] and weights[2]:
            masses[1] = masses[2] = F(1, 2)
        avg = F(0)
        good = F(0)
        for (i, j), value in pairs.items():
            prob = masses[i]*masses[j]
            avg += prob*value
            if value <= F(3, 4):
                good += prob
        grouped = F(0)
        bound = F(0)
        for values in zip(*arms):
            pos = neg = squares = F(0)
            for a, mass, d in zip(values, masses, roots):
                if a:
                    squares += mass*F(a*a, d*d)
                    if a > 0:
                        pos += mass*a/d
                    else:
                        neg -= mass*a/d
            assert 4*pos*neg <= (pos+neg)**2 <= squares
            grouped += 2*pos*neg
            bound += squares/2
        assert avg == grouped <= bound <= F(1, 2)
        assert good >= F(1, 3)
        worst = max(worst, avg)
        least = min(least, good)
        tests += 1
    assert worst == F(1, 2)
    print("weighted groups", tests, "largest normalized mean", worst,
          "least mass through 3/4", least)


class Form(tuple):
    """Linear coefficients followed by the constant term."""

    def __add__(self, other):
        if isinstance(other, Form):
            return Form(x+y for x, y in zip(self, other))
        return Form((*self[:-1], self[-1]+other))

    __radd__ = __add__

    def __neg__(self):
        return Form(-x for x in self)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, coeff):
        return Form(coeff*x for x in self)

    __rmul__ = __mul__


def variables(n):
    return [Form(F(j == i) for j in range(n+1)) for i in range(n)]


def contradiction(forms):
    """Produce and verify a Farkas certificate for forms <= 0, x >= 0."""
    n, m = len(forms[0])-1, len(forms)
    basic = list(range(n, n+m))
    rows = [[*f[:-1], *(F(i == k) for k in range(m)), -f[-1]]
            for i, f in enumerate(forms)]
    # Zero-objective dual simplex. Use the least variable in each tie.
    while True:
        bad = [i for i in range(m) if rows[i][-1] < 0]
        if not bad:
            point = [F(0)]*(n+m)
            for i, k in enumerate(basic):
                point[k] = rows[i][-1]
            raise AssertionError(("feasible", point[:n]))
        leave = min(bad, key=basic.__getitem__)
        row = rows[leave]
        enter = next((j for j, c in enumerate(row[:-1]) if c < 0), None)
        if enter is None:
            # The coefficients of the original slack columns give the
            # nonnegative multipliers. Recheck against the original forms.
            coeffs = row[n:-1]
            assert min(coeffs) >= 0
            witness = sum(c*f for c, f in zip(coeffs, forms) if c)
            assert min(witness[:-1]) >= 0 and witness[-1] > 0
            return sum(bool(c) for c in coeffs)
        pivot = [c/row[enter] for c in row]
        for i, orig in enumerate(rows):
            if orig[enter]:
                rows[i] = [a-orig[enter]*b for a, b in zip(orig, pivot)]
        rows[leave] = pivot
        basic[leave] = enter


def saturation():
    # Use the h-only inequalities with D_y+D_z normalized to one.
    # Relax h <= .75*sqrt(D_y D_z) by the arithmetic mean. In each
    # branch additionally allow 1/1000 error on the list lower bounds.
    (dy, dz, h, q, ty, tz, bx, by, bz, fx, fy, fz) = variables(12)
    e = F(1, 1000)
    common = [dy+dz-1, 1-dy-dz, h-F(3, 8)-e,
              ty-dy, tz-dz, 2*ty-q-e, 2*tz-q-e,
              h-q-e, h-by-bz-e, 2*h-bx-by-bz-e, ty-fx-fy-e, tz-fx-fz-e]
    alternatives = (
        (h-bx-fx, h-q),
        (h-dz+tz-by-fy, h-dz+tz-q),
        (h-dy+ty-bz-fz, h-dy+ty-q),
    )
    certificates = []
    for selected in product(*alternatives):
        forms = common + [-F(1, 100)-bound for bound in selected]
        certificates.append(contradiction(forms))
    print("infeasible h-only branches", len(certificates),
          "certificate sizes", min(certificates), "through", max(certificates))


def mixed_saturation():
    # Normalize D_y+D_z=1. Relax the limit constraints (12), (15)
    # and (17) by e, including |a-b|<=e. q stands for P_0, which can
    # be relaxed to any upper bound on h+a+b, 2T_y and 2T_z.
    dy, dz, h, a, b, q, ty, tz, bx, by, bz, fx, fy, fz = variables(14)
    e = F(1, 1000)
    common = [dy+dz-1, 1-dy-dz, h-F(3, 8)-e, a-b-e, b-a-e,
              h+a-dy-e, h+b-dz-e, ty-dy, tz-dz, 2*ty-q-e, 2*tz-q-e,
              h+a+b-q-e, h+a+b-by-bz-e, 2*h-bx-by-bz-e,
              ty-fx-fy-e, tz-fx-fz-e]
    # Each exponent is the maximum of two linear forms. Take one
    # branch from each of (16),(19), allowing G_y, G_z an error e.
    # Their maximum in the first line of (19) is <= h+a+2e.
    alternatives = (
        (-a, b-a-ty),
        (-b, a-b-tz),
        (h+a+2*e-bx-fx, h+a+2*e-q),
        (h+b+e-dz+tz-by-fy, h+b+e-dz+tz-q),
        (h+a+e-dy+ty-bz-fz, h+a+e-dy+ty-q),
    )
    certificates = []
    for selected in product(*alternatives):
        forms = common + [-F(1, 100)-bound for bound in selected]
        certificates.append(contradiction(forms))
    print("infeasible mixed branches", len(certificates),
          "certificate sizes", min(certificates), "through", max(certificates))


if __name__ == "__main__":
    pruning()
    extraction()
    equality_cases()
    half_bound()
    saturation()
    mixed_saturation()
