"""Exact finite diagnostics for middle-avoidance.md. Standard library, Python 3.10+."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial, prod

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


PRIMES = (2, 3, 5, 7, 11)
R = tuple(range(len(PRIMES)))
TUPLES = tuple(combinations(R, 2))
MULTIPLIER = F(3, 2)  # finite version of the light cutoff L^tau
UNIFORM = list(product(*(range(p) for p in PRIMES)))


def restrict(x, indices):
    return tuple(x[i] for i in indices)


def modulus(indices):
    return prod(PRIMES[i] for i in indices)


def data(points, role):
    # Both inputs use genuinely two-dimensional observations, with J=1.
    counts = [Counter((x % p, y % p) for x, y in points) for p in PRIMES]
    out = []
    for x, y in points:
        if role == "t":
            values = tuple((x+(i+2)*y+i*i) % p for i, p in enumerate(PRIMES))
        else:
            values = tuple(((3*i+2)*x+y+2-i) % p for i, p in enumerate(PRIMES))
        light = tuple(counts[i][x % p, y % p]*p*p <= MULTIPLIER*len(points)
                      for i, p in enumerate(PRIMES))
        out.append((values, light))
    return out


def moments(tdata):
    # Integer tables use the same denominator for H_S and Z_S.
    mass = len(tdata)
    scale = mass*len(UNIFORM)
    tables = {}
    centers = {}
    z = {}
    for S in TUPLES:
        hist = Counter(restrict(v, S) for v, light in tdata if all(light[i] for i in S))
        centers[S] = sum(hist.values())*(len(UNIFORM)//modulus(S))
        tables[S] = [hist[restrict(s, S)]*len(UNIFORM) for s in UNIFORM]
        z[S] = [a-centers[S] for a in tables[S]]
        assert sum(z[S]) == 0
    # The observations of t really are dependent.
    singles = [sum(light[i] for _, light in tdata) for i in R]
    nonproduct = sum(centers[S]*mass*modulus(S) !=
                     len(UNIFORM)*prod(singles[i] for i in S) for S in TUPLES)
    assert nonproduct > 0
    print("t samples", mass, "light counts", singles, "dependent pairs", nonproduct)

    checked, largest = 0, F(0)
    for size in range(1, len(R)+1):
        for U in combinations(R, size):
            key = [restrict(s, U) for s in UNIFORM]
            fiber = len(UNIFORM)//modulus(U)
            total = Counter()
            bound = F(0)
            for S in TUPLES:
                hit = set(S).intersection(U)
                if not hit:
                    continue
                rest = set(S).difference(U)
                rhs = MULTIPLIER / (max(PRIMES[i] for i in hit)*modulus(rest))
                partial = Counter()
                for x, value, centered in zip(key, tables[S], z[S]):
                    partial[x] += value
                    total[x] += abs(centered)
                ratio = F(max(partial.values()), fiber*scale) / rhs
                assert ratio <= 1
                largest = max(largest, ratio)
                checked += len(partial)
                bound += rhs+F(centers[S], scale)
            assert max(total.values()) <= bound*fiber*scale
    print("conditional bounds", checked, "largest observed/bound", largest)

    isolated, active, fourth = 0, 0, 0
    for seq in combinations_with_replacement(TUPLES, 4):
        multiplicity = factorial(4)//prod(factorial(k) for k in Counter(seq).values())
        val = sum(a*b*c*d for a, b, c, d in zip(*(z[S] for S in seq)))
        if any(all(i == j or set(S).isdisjoint(T) for j, T in enumerate(seq))
               for i, S in enumerate(seq)):
            isolated += multiplicity
            assert val == 0
        else:
            # Each component has at least two vertices. A connected order
            # from each root needs at least two non-root additions in all.
            seen = set()
            todo = list(seq)
            roots = 0
            while todo:
                for S in todo:
                    if seen.intersection(S):
                        break
                else:
                    S = todo[0]
                    roots += 1
                seen.update(S)
                todo.remove(S)
            assert roots <= 2
            active += multiplicity
            fourth += multiplicity*val
    assert isolated+active == len(TUPLES)**4 and min(isolated, active) > 0
    assert fourth == sum(sum(col)**4 for col in zip(*z.values())) > 0
    print("ordered fourth moments isolated", isolated, "other", active,
          "centered moment", F(fourth, len(UNIFORM)*scale**4))


def signed(E, T, sdata, tdata):
    # Finite truncation at degree three, with a separate upper polynomial
    # of degree two on three free primes. Check both signs pointwise.
    hist = Counter()
    weighted_no_hit = weighted_signed = upper_loss = 0
    shared = other = actual = shared_weighted = other_weighted = 0
    uniform = truncation = next_term = F(0)
    for (u, v), (h, tlight) in zip(T, tdata):
        light = [i for i in R if tlight[i]]
        coeff = [sum((F(1, modulus(S)) for S in combinations(light, j)), F(0))
                 for j in range(len(R)+1)]
        avoid = prod(F(PRIMES[i]-1, PRIMES[i]) for i in light)
        lower = sum((-1)**j*coeff[j] for j in range(4))
        assert sum((-1)**j*c for j, c in enumerate(coeff)) == avoid
        assert 0 <= avoid-lower <= coeff[4]
        uniform += avoid
        truncation += lower
        next_term += coeff[4]
        for (x, y), (g, slight) in zip(E, sdata):
            hits = [i for i in R if g[i] == h[i]]
            k = sum(tlight[i] for i in hits)
            hist[k] += 1
            signed_sum = sum((-1)**j*comb(k, j) for j in range(4))
            assert 0 <= (k == 0)-signed_sum <= comb(k, 4)
            free = sum((x-u+a*(y-v)) % p == 0
                       for a, p in enumerate((13, 17, 19), start=2))
            w = int(free == 0)
            upper = 1-free+comb(free, 2)
            assert upper >= w
            assert w*(k == 0) >= upper*signed_sum-(upper-w)
            weighted_no_hit += w*(k == 0)
            weighted_signed += upper*signed_sum
            upper_loss += upper-w
            both = any(not slight[i] and not tlight[i] for i in R)
            remaining = sum(slight[i] and not tlight[i] for i in hits)
            assert w*(not hits) >= w*((k == 0)-both-remaining)
            actual += w*(not hits)
            shared += both
            shared_weighted += w*both
            other += remaining
            other_weighted += w*remaining
    other_bound = len(E)*MULTIPLIER*sum(
        F(sum(not light[i] for _, light in tdata), p)
        for i, p in enumerate(PRIMES))
    assert 0 < other <= other_bound and 0 < shared < len(E)*len(T)
    assert hist[5] > 0 and upper_loss > 0
    assert 0 < uniform-truncation <= next_term
    assert 0 < weighted_signed-upper_loss <= weighted_no_hit
    assert actual >= weighted_signed-upper_loss-shared_weighted-other_weighted
    print("uniform avoidance", uniform/len(T), "degree 3", truncation/len(T),
          "degree 4 term", next_term/len(T))
    print("ordered input pairs", len(E)*len(T), "light hits 0 to 5", [hist[k] for k in range(6)])
    print("upper times signed", weighted_signed, "upper loss", upper_loss,
          "sieved avoiding light hits", weighted_no_hit)
    print("shared heavy pairs", shared, "other hit sum", other, "bound", other_bound,
          "sieved avoiding all hits", actual)

    # e < 3 gives an exact sufficient choice for the asymptotic truncation.
    j0 = next(j for j in range(1, 100, 2)
              if 2*3**8*4**(j+1) < factorial(j+1))
    print("sufficient odd order", j0, "take b-A =", 4*j0+11)


if __name__ == "__main__":
    E = [(x, y) for x, y in product(range(28), repeat=2)
         if (x+2*y+x*y) % 7 < 3 or (x*x+y) % 13 < 2]
    T = [(x, y) for x, y in product(range(31), repeat=2)
         if ((x*x+y+2*x*y) % 11 < 3 and (x+3*y) % 7 < 5) or (x+2*y) % 13 == 4]
    sdata, tdata = data(E, "s"), data(T, "t")
    moments(tdata)
    signed(E, T, sdata, tdata)
