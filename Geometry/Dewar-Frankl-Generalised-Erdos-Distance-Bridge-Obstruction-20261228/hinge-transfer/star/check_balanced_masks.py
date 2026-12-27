"""Exact finite checks of balanced-masks.md §§1, 4 and 5 (no asymptotic claims)."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod


def subsets(items):
    items = sorted(items)
    return [frozenset(x) for k in range(len(items)+1) for x in combinations(items, k)]


def mod(x, m):
    return (x[0] % m, x[1] % m)


def crt(pair, m, other, n):
    return tuple(x + m*((y-x)*pow(m, -1, n) % n) for x, y in zip(pair, other))


def cross():
    # At 13 the vectors lie on the two split axes (5^2 = -1).
    hub = {crt((0, 0), 5, (a, s*5*a % 13), 13)
           for a in range(13) for s in (1, -1)}
    spokes = {crt(x, 5, (0, 0), 13) for x in product(range(5), repeat=2)}
    return sorted(hub | spokes)


def mixed():
    # Unequal fibers, including a prime power. Entries are coefficient pairs.
    return sorted({crt(crt((i, i*i), 25, (j, j+1), 13), 325, (k, k), 17)
                   for i, j, k in product(range(4), range(3), range(3))
                   if (i + 2*j + 3*k) % 5 in (0, 1, 2)})


def rotation(a, b):
    assert b > 0 and gcd(a, b) == 1
    g = 1 + (a % 2)*(b % 2)
    A, B, q = (a*a-b*b)//g, 2*a*b//g, (a*a+b*b)//g
    assert A*A+B*B == q*q and gcd(A, B, q) == 1
    return A, B, q


def lift_counts(S, Q, u):
    """Enumerate raw lifts mod Qq, keeping the second input and output labels."""
    A, B, q = u
    sites = set(S)
    raw = Counter()
    # x=X+Qh, y=Y+Qk. Only k-h mod q matters for integrality and z mod Q.
    # Each difference represents q^2 ordered pairs of free lifts.
    shifts = Counter(((A*r-B*s) % q, (B*r+A*s) % q)
                     for r, s in product(range(q), repeat=2))
    assert sum(shifts.values()) == q*q and set(shifts.values()) == {q}
    for X, Y in product(S, repeat=2):
        a, b = Y[0]-X[0], Y[1]-X[1]
        re, im = A*a-B*b, B*a+A*b
        for (r, s), multiplicity in shifts.items():
            z1, z2 = re+Q*r, im+Q*s
            if z1 % q or z2 % q:
                continue
            Z = ((X[0]+z1//q) % Q, (X[1]+z2//q) % Q)
            if Z in sites:
                raw[Y, Z] += multiplicity
    assert all(v % q == 0 for v in raw.values())
    # The probability for E,F is sum(count[Y,Z] over E,F) / (q |S|^2).
    return Counter({pair: v//q for pair, v in raw.items()})


def projected(S, E, F, m, u):
    """Numerator after dropping the constraint on forgotten coordinates of x."""
    A, B, q = u
    inv = pow(q, -1, m)
    full, e, f = (Counter(mod(x, m) for x in T) for T in (S, E, F))
    upper = 0
    for v, w in product(full, e):
        r, s = w[0]-v[0], w[1]-v[1]
        b = ((v[0]+inv*(A*r-B*s)) % m, (v[1]+inv*(B*r+A*s)) % m)
        upper += e[w]*f[b]
    ss = sum(v*v for v in full.values())
    weight_e, weight_f = (sum(g[w]*full[w] for w in g) for g in (e, f))
    assert upper**2 <= len(full)**2*sum(x*x for x in e.values())*sum(x*x for x in f.values())
    A_D = Fraction(len(full)*ss, len(S)**2)
    nu_product = Fraction(weight_e*weight_f, ss*ss)
    assert upper**2 <= len(S)**4*A_D**2*nu_product
    return upper, A_D, nu_product


def check_mask(S, powers, parameters):
    Q = prod(powers.values())
    primes = frozenset(powers)
    moduli = {D: prod(powers[p] for p in primes-D) for D in subsets(primes)}
    assert len(S) == len(set(S))
    events = {d: {x for x in S if all((x[0] + next(h for h in range(p)
              if (h*h+1) % p == 0)*x[1]) % p for p in d)} for d in subsets(primes)}
    tests = random_tests = singular_tests = 0
    t = Fraction(1, 2**5)  # A finite illustration of T^(-5).
    for a, b in parameters:
        u = rotation(a, b)
        A, B, q = u
        raw = lift_counts(S, Q, u)
        # Independent triple count. With alpha/beta in lowest Gaussian terms,
        # beta*(z-x) = alpha*(y-x) mod Q is the compatibility condition.
        if (a*b) % 2:
            ar, ai = (a+b)//2, (b-a)//2
            br, bi = (a-b)//2, (-b-a)//2
        else:
            ar, ai, br, bi = a, b, a, -b
        assert br*br+bi*bi == q
        triples = Counter()
        for (xr, xi), y, z in product(S, repeat=3):
            yr, yi = y[0]-xr, y[1]-xi
            zr, zi = z[0]-xr, z[1]-xi
            if ((br*zr-bi*zi-ar*yr+ai*yi) % Q == 0
                    and (br*zi+bi*zr-ar*yi-ai*yr) % Q == 0):
                triples[y, z] += 1
        assert triples == raw
        changed = frozenset(p for p in primes if q % p == 0)
        singular = frozenset(p for p in primes-changed if ((q-A)**2+B**2) % p == 0)
        assert singular == {p for p in primes if b % p == 0}
        # Test the projection bound for arbitrary endpoint restrictions.
        for E, F in product([set(S), set(), set(S[::2]), set(S[1::3]), *events.values()],
                            repeat=2):
            count = sum(c for (y, z), c in raw.items() if y in E and z in F)
            for D, m in moduli.items():
                if changed <= D and not D & singular:
                    assert count <= projected(S, E, F, m, u)[0]
                    tests += 1
        # The mask with two axes gives a genuine failure if a singular prime is forgotten.
        if Q == 65 and (a, b) == (1, 5):
            hub = {x for x in S if mod(x, 5) == (0, 0)}
            count = sum(c for (y, z), c in raw.items() if y in hub and z in hub)
            wrong, A_D, masses = projected(S, hub, hub, 1, u)
            assert singular == {5} and changed == {13}
            assert count > wrong and count**2 > len(S)**4*A_D**2*masses
            assert len(S)**4*A_D**2*masses == (len(S)*len(hub))**2
            print("Singular-prime control: actual numerator", count,
                  "invalid projection bound", wrong, "invalid A_D bound", len(S)*len(hub))
        # Enumerate all random enlargements, including trials spoilt by a singular prime.
        for base in subsets(changed):
            low = primes-base
            required = changed-base
            law = {base|R: t**len(R)*(1-t)**(len(low)-len(R)) for R in subsets(low)}
            valid = {D for D in law if changed <= D and not D & singular}
            success = sum(law[D] for D in valid)
            assert sum(law.values()) == 1
            assert success == t**len(required)*(1-t)**len(singular)
            assert success >= t**len(required)/2
            for d in subsets(required):
                E, F = events[d], events[required-d]
                count = sum(c for (y, z), c in raw.items() if y in E and z in F)
                rows = [projected(S, E, F, moduli[D], u) for D in valid]
                # Exact lower bound for the unrestricted expectation of sqrt(nu_E nu_F)
                # is success times the minimum on valid trials. Square both sides.
                max_A = max(row[1] for row in rows)
                min_mass = min(row[2] for row in rows)
                assert count**2 <= (2*len(S)**2*max_A*success/t**len(required))**2*min_mass
                random_tests += 1
                singular_tests += bool(singular)
    print("Mask", Q, "classes", len(S), "valid endpoint checks", tests,
          "random-enlargement checks", random_tests, "with singular primes", singular_tests)


def digits():
    total = changed = 0
    for p, k in [(5, 1), (5, 2), (13, 1)]:
        power = p**k
        residues = range(power*p)
        for unit in (1, 2, 3):
            labels = [(x*pow(unit, -1, power*p) % (power*p))//power for x in residues]
            assert Counter(labels) == {a: power for a in range(p)}
            for x in residues:
                def order(y):
                    return next(j for j in range(k+1) if (x-y) % p**(j+1)) - k
                # Unequal labels imply nonpositive order. Complementary endpoint
                # records are forced if these two orders differ.
                passing = [(order(y), y % power != 0) for y in residues if labels[y] != labels[x]]
                assert all(v <= 0 for v, _ in passing)
                hist = Counter(passing)
                for (v, ey), (w, ez) in product(hist, repeat=2):
                    pairs = hist[v, ey]*hist[w, ez]
                    total += pairs
                    if v != w:
                        assert ey or ez
                        changed += pairs
    print("Label triples", total, "different orders forcing an endpoint event", changed)


if __name__ == "__main__":
    check_mask(cross(), {5: 5, 13: 13}, [(1, 5), (2, 1), (3, 4), (1, 8)])
    check_mask(mixed(), {5: 25, 13: 13, 17: 17},
               [(1, 5), (1, 2), (2, 5), (1, 4), (3, 4), (1, 8), (2, 9), (5, 12)])
    digits()
