"""Exact finite diagnostics for intermediate.md. Python 3.10+, assertions on."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt, prod


if not __debug__:
    raise RuntimeError("run with assertions enabled")


class Law:
    # Integer square roots of unnormalized probabilities. Coupling need
    # not be independent or uniform on its support.
    def __init__(self, p, roots):
        self.h = roots
        self.mass = sum(a*a for a in roots.values())
        self.width = []
        self.digit = []
        self.full = []
        for i in range(2):
            self.width.append(len({x[i] for x in roots}))
            f, g = Counter(), Counter()
            for x, a in roots.items():
                f[x[i] % p] += F(a*a, self.mass)
                g[x[i]] += F(a*a, self.mass)
            self.digit.append(f)
            self.full.append(g)
            assert sum(f.values()) == sum(g.values()) == 1
        self.cap = max(max(min(m, p)*max(f.values()), m*max(g.values()))
                       for m, f, g in zip(self.width, self.digit, self.full))


def laws(p, k):
    m = p**k
    size = p if k == 1 else 2*p
    return [
        Law(p, {(a, b): 1 for a, b in product(range(size), repeat=2)}),
        Law(p, {(a, (2*a+1) % m): 12 + a % 3 for a in range(size)}),
        Law(p, {(a, (3*a+b) % m): 7 + (a+2*b) % 4
                for a in range(size) for b in (0, 1)}),
        Law(p, {(a, a): 1 for a in range(p)}),
        Law(p, {(0, a): 1 for a in range(p)}),
        Law(p, {(a, 0): 1 for a in range(p)}),
        Law(p, {(a, (7*a+2) % m): 5 + (a//p) % 2 for a in range(m)}),
    ]


def unchanged():
    p = 5
    factor = F(p-1, p)

    def clip(u):
        return 1 if u == 1 else min(1, factor/(1-u))

    def test(pin, arm, side, s, t):
        if s == t:
            return 0
        return clip(arm.digit[side][s])*clip(pin.digit[side][t])

    rows = cases = tight = 0
    for k in (1, 2):
        m = p**k
        family = laws(p, k)[:4]
        for pin, u, v, side in product(family, family, family, (0, 1)):
            for x in list(pin.h)[:3]:
                s = x[side] % p
                for arm in (u, v):
                    row = sum(a*a*test(pin, arm, side, s, t[side] % p)
                              for t, a in arm.h.items())
                    assert row <= factor*arm.mass
                    rows += 1
                for mult in (1, 2, m-1, 1+p):
                    inv = pow(mult, -1, m)
                    sums = [0]*4
                    for y, a in u.h.items():
                        z = ((x[0]+mult*(y[0]-x[0])) % m,
                             (x[1]+inv*(y[1]-x[1])) % m)
                        if z not in v.h:
                            continue
                        b = v.h[z]
                        left = test(pin, u, side, s, y[side] % p)
                        right = test(pin, v, side, s, z[side] % p)
                        # When at least one test is free or constant it
                        # pays the single normalization before this sum.
                        for j, coeff in enumerate((1, left, right, left*right)):
                            sums[j] += a*b*coeff
                    for j, value in enumerate(sums):
                        bound = u.mass*v.mass*(factor**2 if j == 3 else 1)
                        assert value**2 <= bound
                        tight += j == 3 and value**2 == bound
                        cases += 1
    assert tight > 0
    print("clipped rows", rows, "unchanged tests", cases, "both active tight", tight)


def gap():
    # Use first-digit laws. An m-point pin support at full depth may
    # project to fewer than m residues. The cap here is C/m with C=2.
    c, steps, bottom = 2, 16, 8
    delta = F(1, 256*steps**2)
    assert 4*c <= bottom and steps >= 8*c
    assert 1 - 8*steps**2*delta > F(3, 4)
    count = 0
    p = 29
    for h in range(2, 5):
        for base in combinations(range(p), h):
            diff = {(a-b) % p for a in base for b in base}
            reached = {0}
            for _ in range(steps):
                reached = {(a+b) % p for a in reached for b in diff}
                if len(reached) == p:
                    break
            assert len(reached) >= min(p, 4*c*h)
            count += 1
    print("iterated difference sets", count, "finite gap parameter", delta)

    peak = F(0)
    checks = 0
    for p in (17, 29, 41):
        for m in (9, 11, p//2+1, p, 2*p):
            x = Counter(t % p for t in range(m))
            assert max(x.values())*m <= c*sum(x.values())
            for n in (4, 8, 9, p//2):
                if n >= m or 2*n >= p:
                    continue
                for length, mult in product((n, p), (2, 3, p-1)):
                    u = {a: 4+(a % 2) for a in range(length)}
                    v = {a: 5+(a % 3) for a in range(n)}
                    energy = sum(a*a for a in v.values())
                    corr = [sum(a*v.get((j+t) % p, 0) for j, a in v.items())
                            for t in range(p)]
                    assert sum(corr) == sum(v.values())**2 <= n*energy
                    affinity = sum(weight*a*v.get(((1-mult)*s+mult*t) % p, 0)
                                   for s, weight in x.items() for t, a in u.items())
                    square = F(affinity**2, m*m*sum(a*a for a in u.values())*energy)
                    assert square <= min((1-delta)**2, F(c*n, m))
                    peak = max(peak, square)
                    checks += 1
    # A nonuniform pin with one tiny extra atom can make ordinary
    # feasibility exceed 1-delta. The tilted affinity still has a gap.
    ordinary = F(8*10**6, 8*10**6+1)
    assert ordinary > 1-delta and ordinary**2/8 < (1-delta)**2
    print("projected gaps", checks, "largest squared affinity", peak)


def kneser():
    # In Z/(p^k) each subgroup is generated by a power of p. Compute
    # the stabilizer of each nonfull sumset and the two enlarged sizes.
    cases = steps = periodic = wide = 0

    def grow(p, k, base, unit):
        nonlocal cases, steps, periodic, wide
        m = p**k
        assert unit % p and len({a % p for a in base}) >= 2
        diff = {unit*(a-b) % m for a in base for b in base}
        reached = {0}
        sizes = []
        for _ in range(16):  # 8C with C=2
            total = {(a+b) % m for a in reached for b in diff}
            sizes.append(len(total))
            if len(total) == m:
                break
            stride = p
            while not all((a+stride) % m in total for a in total):
                stride *= p
            size = m//stride
            assert size > 0 and len(total) % size == 0
            left = len({a % stride for a in reached})*size
            right = len({a % stride for a in diff})*size
            assert len(total) >= left+right-size and right >= 2*size
            assert 2*(len(total)-len(reached)) >= len(diff) >= len(base)
            steps += 1
            periodic += size > 1
            reached = total
        assert sizes[-1] >= min(m, 8*len(base))
        cases += 1
        wide += len(base) > p
        return sizes

    for length in (2, 3):
        for base in combinations(range(25), length):
            if len({a % 5 for a in base}) > 1:
                grow(5, 2, base, 1)
    for p, k in ((5, 2), (5, 3), (13, 2), (17, 2)):
        m = p**k
        for unit in (1, 2, m-1):
            for base in (range(p+2), range(m//3),
                         [a for a in range(m) if a % p in (0, 1)]):
                grow(p, k, base, unit)

    # Pin uniform on seven complete residue classes mod 13 in Z/169.
    # E takes four of these classes, has mass 4/7 and |E|=52 > p.
    p, k = 13, 2
    pin = [a for a in range(p**k) if a % p < 7]
    good = [a for a in pin if a % p < 4]
    assert 2*len(good) >= len(pin) and F(p, 7) < 2
    example = grow(p, k, good, 3)
    assert example == [91, 169] and periodic and wide
    # Without two different low residues the growth claim can fail.
    subgroup = set(range(0, p**k, p))
    assert {(a-b) % (p**k) for a in subgroup for b in subgroup} == subgroup
    print("prime-power E sets", cases, "wider than p", wide,
          "proper growth steps", steps, "nontrivial stabilizers", periodic)
    print("Z/169 pin width", len(pin), "E size", len(good), "sumset sizes", example)


def deep_gap():
    # Identical uniform first digits give affinity one after reduction
    # mod p. A strict gap is visible on the whole coordinate mod p^k.
    delta = F(1, 256*16**2)
    checks = 0
    peak = F(0)
    for p, k in ((5, 3), (13, 2), (17, 2)):
        m = p**k
        for a, b in ((4*p, 3*p), (6*p, 2*p), (m, 4*p)):
            assert p < b < a <= m and 2*b < m

            def marginal(length):
                h = {i: 5+(i//p) % 2 for i in range(length)}
                mass = sum(w*w for w in h.values())
                assert length*max(h.values())**2 <= 2*mass
                first = Counter()
                for i, w in h.items():
                    first[i % p] += w*w
                assert len(first) == p and max(first.values())*p == mass
                return h, mass

            x, fx = marginal(a)
            y, fy = marginal(b)
            z, fz = marginal(b)
            for u in (2, 3, m-1, 2+p):
                value = sum(w*w*v*z.get(((1-u)*s+u*t) % m, 0)
                            for s, w in x.items() for t, v in y.items())
                square = F(value**2, fx**2*fy*fz)
                assert 0 < square <= min((1-delta)**2, F(2*b, a))
                peak = max(peak, square)
                checks += 1
    print("wide full-coordinate gaps", checks, "largest squared affinity", peak)


def projected_lifts():
    # Nonuniform, coupled endpoints with exact square-root marginals on
    # the first side. At k=2 several full symbols project to one digit.
    p = 17
    checks = strict = 0
    for k in (1, 2):
        m = p**k
        pin = Law(p, {(s, (3*s+1) % m): 1 for s in range(9*k)})

        def endpoint(length, offset):
            h = {}
            marginal = {}
            for a in range(length):
                marginal[a] = 5+(a % 2)
                for lift in range(k):
                    for b in (0, 1):
                        first = a+lift*p
                        second = (first+offset+b) % m
                        h[first, second] = marginal[a]*(2+lift+b)
            law = Law(p, h)
            mass = sum(w*w for w in marginal.values())
            assert law.digit[0] == {a: F(w*w, mass) for a, w in marginal.items()}
            return law, marginal, mass

        for n in (3, 4):
            u, f, fm = endpoint(9, 0)
            v, g, gm = endpoint(n, 0)
            width = pin.width[0]
            assert pin.cap <= 2 and width > 8 and v.width[0] < p/2
            for mult in (2, 3, -1, 2+p):
                inv = pow(mult, -1, m)
                full = projected = 0
                for x, a in pin.h.items():
                    def transform(t):
                        return (x[0]+mult*(t-x[0])) % m

                    for y, b in u.h.items():
                        z = transform(y[0]), (x[1]+inv*(y[1]-x[1])) % m
                        full += a*a*b*v.h.get(z, 0)
                    projected += a*a*sum(b*g.get(transform(t) % p, 0)
                                        for t, b in f.items())
                raw = F(full**2, pin.mass**2*u.mass*v.mass)
                upper = F(projected**2, pin.mass**2*fm*gm)
                assert raw <= upper <= min(F(2*v.width[0], width), F(16383, 16384)**2)
                strict += 0 < raw < upper
                checks += 1
    assert strict
    print("full-depth projection checks", checks, "strict with positive mass", strict)


def expanded(x, y, i, c, m, q):
    # Store only the r extra digits of y_i. The reciprocal map retains
    # the r extra digits of z_{1-i}. Thus this models Haar on each side.
    if (y[i]-x[i]) % q:
        return None
    j = 1-i
    z = [0, 0]
    z[i] = (x[i]+c*((y[i]-x[i])//q)) % m
    z[j] = (x[j]+q*pow(c, -1, m)*(y[j]-x[j])) % (m*q)
    return tuple(z)


def changed():
    pairs = cases = sharp = strict = 0
    p = 5
    for k, r in ((1, 1), (1, 2), (2, 1), (2, 2), (2, 3)):
        m, q = p**k, p**r
        family = laws(p, k)
        for i, c, x in product((0, 1), (1, 3), ((0, 0), (m+2, m*q-1))):
            j = 1-i
            forward = []
            # Enumerate lifts independently in both directions.
            for side in (i, j):
                counts = Counter()
                for a, b in product(range(m), repeat=2):
                    y = [a, b]
                    start = (x[side]-y[side]) % q
                    if start % gcd(m, q):
                        continue
                    for t in range(start//m, q, q//gcd(m, q)):
                        y[side] = (a, b)[side]+m*t
                        z = expanded(x, y, side, c, m, q)
                        assert z is not None
                        assert expanded(x, z, 1-side, c, m, q) == tuple(y)
                        counts[(a, b), (z[0] % m, z[1] % m)] += 1
                assert len(counts) == m*m and max(counts.values()) == 1
                forward.append(counts)
            assert forward[0] == Counter({(z, y): w for (y, z), w in forward[1].items()})
            pairs += len(forward[0])
            for u, v in product(family, repeat=2):
                left = right = tilt = 0
                for y, z in forward[0]:
                    a, b = u.h.get(y), v.h.get(z)
                    if a and b:
                        left += a*a
                        right += b*b
                        tilt += a*b
                # Each projected pair has mass 1/q in either lift.
                cost = F(tilt**2, u.mass*v.mass*q*q)
                ordinary = F(left, u.mass*q)
                reverse = F(right, v.mass*q)
                bound = max(u.full[i].values())*v.width[i]/q
                back = max(v.full[j].values())*u.width[j]/q
                assert ordinary <= bound <= u.cap*v.width[i]/(u.width[i]*q)
                assert reverse <= back <= v.cap*u.width[j]/(v.width[j]*q)
                assert cost <= ordinary*reverse <= bound*back
                sharp += cost == bound*back and cost > 0
                strict += 0 < cost < ordinary*reverse
                cases += 1
    assert sharp and strict
    print("bijective lift pairs", pairs, "changed tests", cases,
          "sharp", sharp, "strict Cauchy-Schwarz", strict)


def varying_pin():
    # Fix y, vary the pin lift. For each requested expanded output
    # there is exactly one pin through depth k+r on the expanding side.
    count = 0
    p = 5
    for k, r in ((1, 1), (1, 3), (2, 1), (2, 2), (2, 3)):
        m, q = p**k, p**r
        for c, y in product((1, 3), (0, 1, m+3, m*q-1)):
            fibers = {}
            for x in range(m*q):
                if (y-x) % q == 0:
                    z = (x+c*((y-x)//q)) % m
                    assert z not in fibers
                    fibers[z] = x
                    assert x == (q*z-c*y)*pow(q-c, -1, m*q) % (m*q)
            assert len(fibers) == m
            for law in laws(p, k):
                for side in (0, 1):
                    weights = Counter()
                    for x, a in law.h.items():
                        weights[x[side]] += F(a*a, law.mass*q)
                    for target in ({1}, set(range(p)), set(range(m))):
                        cost = sum(weights[fibers[z] % m] for z in target)
                        assert cost <= law.cap*len(target)/(law.width[side]*q)
                        count += 1
    print("fixed endpoint, varying pin", count)


def complete_paths():
    # Uniform complete labels, two levels. The endpoint probabilities
    # need not agree at the first level. The square roots telescope.
    widths = (1, 4, 2, 8, 7)
    labels = [(a, b) for a, w in enumerate(widths) for b in range(w)]
    p, q = 5, 13

    def law(y):
        m = widths[y[0]]
        return F(m, len(labels)), F(1, m)

    count = changed_mass = 0
    for x, y in product(labels, repeat=2):
        z = ((2*x[0]-y[0]) % p, (2*x[1]-y[1]) % q)
        if z not in labels:
            continue
        u, v = law(y), law(z)
        square = prod(a*b for a, b in zip(u, v))
        assert square == prod(u)**2 == prod(v)**2
        changed_mass += u[0] != v[0]
        count += 1
    assert changed_mass
    print("feasible complete paths", count, "unequal first masses", changed_mass)

    # Section 8. Differential survival changes early probabilities.
    kept = (1, 2, 0, 2, 7)
    survive = [w for w in labels if w[1] < kept[w[0]]]
    assert F(kept[-1], len(survive)) > F(widths[-1], len(labels))
    direct = tilted = 0
    for x, y in product(survive, repeat=2):
        z = ((2*x[0]-y[0]) % p, (2*x[1]-y[1]) % q)
        if z not in survive:
            continue
        f, g, h = map(law, (x, y, z))
        # Keep the masses of accepted atoms before normalizing.
        for t, probs in zip((x, y, z), (f, g, h)):
            assert F(kept[t[0]], widths[t[0]]) / kept[t[0]] == probs[1]
        direct += (prod(f)*prod(g))**2
        tilted += prod(a*a*b*c for a, b, c in zip(f, g, h))
    assert direct == tilted > 0
    print("accepted labels", len(survive), "squared path weights", direct)


def profiles():
    # Work with exponentials of all logarithmic quantities. Include
    # clipping at both ends and a sharp example for R <= 3D.
    moduli = (5**3, 17**2, 29**2, 73, 89)
    B = 8
    choices = [(B, B), (1, 3), (B+1, B), (20, 4), (41, 18), (60, 45)]
    raw = [tuple(choices[(a*j+b) % len(choices)] for j in range(len(moduli)))
           for a, b in product((1, 3), range(len(choices)))]
    raw += [((100, 110), (160, 140), (350, 451), (60, 20), (8, 8)),
            ((5, 5), (8, 8), (8, 8), (16, 16), (8, 8)),
            ((5, 5), (8, 8), (8, 8), (8, 8), (32, 8))]
    clipped = [tuple(tuple(max(F(B), min(F(modulus, 2), F(m))) for m in w)
                     for modulus, w in zip(moduli, label)) for label in raw]
    assert all(max(w) <= m for label in raw for m, w in zip(moduli, label))
    score = [prod(prod(a) for a in row) for row in clipped]
    labels = range(len(clipped))
    distance = {}
    tight = 0
    for x, y in product(labels, repeat=2):
        ratios = [tuple(m/n for m, n in zip(a, b))
                  for a, b in zip(clipped[x], clipped[y])]
        for j, row in enumerate(ratios):
            for i, ratio in enumerate(row):
                if ratio > 1:
                    m, n = raw[x][j][i], raw[y][j][i]
                    assert m > B and n < F(moduli[j], 2) and ratio <= F(m, n)
        deficit = prod(max(1, a, b) for a, b in ratios)
        dist = prod(max(a, b, 1/a, 1/b) for a, b in ratios)
        if score[x] >= score[y]:
            assert dist <= deficit**3
            tight += dist == deficit**3 > 1
        distance[x, y] = dist
    for x, y, w in product(labels, repeat=3):
        assert distance[x, y] <= distance[x, w]*distance[y, w]
    assert tight
    print("clipped profile pairs", len(distance), "tight R=3D with D>0", tight)


def power_sums():
    # Exact infinite geometric tails in the two-label estimate. The
    # first-digit cap suffices after summing over the change depth.
    count = 0
    for p, k in product((5, 13, 17), (1, 2, 3)):
        for width in (1, p-1, p, min(p+1, p**k), (p**k+1)//2, p**k):
            scale = min(1, F(width, p))
            total = sum(min(1, F(width, p**r)) for r in range(1, k+1))
            total += F(width, (p-1)*p**k)
            assert total <= (k+1)*scale
            digits = Counter(a % p for a in range(width))
            assert max(digits.values())*min(width, p) <= 2*width
            for digit in range(p):
                # Condition on one endpoint, then charge whichever
                # of the two coordinates is required to agree.
                mass = F(digits[digit], width)
                assert total*mass <= F(2*(k+1), p)
                assert ((1+scale)**2-1)*mass <= F(6, p)
                count += 1
    print("change-depth sums with first-digit caps", count)


def singular():
    # Enumerate primitive rotations and expand a multiplicative weight
    # on the singular primes into a sum over squarefree certificates.
    primes = (5, 13, 17, 29)
    factors = {5: F(11, 10), 13: F(7, 6), 17: F(32, 31), 29: F(2)}
    expansion = [(prod(t), prod(factors[p]-1 for p in t))
                 for j in range(len(primes)+1) for t in combinations(primes, j)]
    groups = Counter()
    limit = 5000
    for a in range(1, isqrt(limit)+1):
        for b in range(isqrt(limit-a*a)+1):
            q = a*a+b*b
            if q % 2 == 0 or gcd(a, b) != 1:
                continue
            s, t = a*a-b*b, -2*a*b
            for _ in range(4):
                if s != q:
                    d = 2*(q-s)
                    assert s*s+t*t == q*q and 0 < d <= 4*q
                    for p in primes:
                        if d % p == 0:
                            assert q % p and d % (p*p) == (q-s) % p == t % p == 0
                    groups[d] += 1
                s, t = -t, s
    multiple = 0
    for d in groups:
        active = [p for p in primes if d % p == 0]
        value = prod(factors[p] for p in active)
        assert value == sum(coeff for f, coeff in expansion if d % f == 0)
        multiple += groups[d]*(len(active) >= 2)
    assert multiple
    print("singular weight expansions", sum(groups.values()), "multiple primes", multiple)


if __name__ == "__main__":
    complete_paths()
    unchanged()
    gap()
    kneser()
    deep_gap()
    projected_lifts()
    changed()
    varying_pin()
    profiles()
    power_sums()
    singular()
