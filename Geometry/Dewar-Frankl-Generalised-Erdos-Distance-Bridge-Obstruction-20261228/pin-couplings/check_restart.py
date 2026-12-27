"""Finite checks for restart.md and the chain example in balanced.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import product


def check_chain():
    largest = 0
    for length in range(1, 17):
        words = [s for s in product(range(2), repeat=length)
                 if all(a*b == 0 for a, b in zip(s, s[1:]))]
        for i in range(length):
            left = Counter(w[:i] for w in words)
            right = Counter(w[:i+1] for w in words)
            weights = [F(cnt, left[t[:-1]]) for t, cnt in right.items()]
            assert min(weights) >= F(1, 3)
            assert max(weights) <= 1
            largest = max(largest, max(weights)/min(weights))
            if i:
                assert len({w[i-1:i+1] for w in words}) == 3
    print("No adjacent ones, lengths 1 through 16, largest observed ratio", largest)


def check_changes():
    # t=0,1,2. Orders at or above 3 truncated to 3.
    def order(d):
        return sum(d % (5**j) == 0 for j in range(1, 4))

    checks = 0
    exceptions = 0
    for t in range(3):
        for x in range(125):
            def passes(y):
                return min(order(x), order(y)) < t or order(y-x) == t
            buckets = Counter((order(y-x), order(y) < t)
                              for y in range(125) if passes(y))
            for (a, b), (c, d) in product(buckets, repeat=2):
                count = buckets[a, b]*buckets[c, d]
                checks += count
                if a != c:
                    assert b or d
                    exceptions += count
    assert exceptions
    print("Passing triples modulo 125", checks, "order changes", exceptions)


def check_suffix():
    # Families of uneven sizes in split coordinates at 5, 13, and 17.
    # The changed prime is 5.  The component at 13 is forgotten when
    # checking goodness at a longer suffix. The test at 17 survives.
    fibers = {(i, j): {(t, (t*t + i + j) % 5) for t in range(1+(i+2*j) % 5)}
              for i, j in product(range(4), repeat=2)}
    size = sum(map(len, fibers.values()))
    lam = Counter()
    for v, vals in fibers.items():
        for e in vals:
            lam[v, e] = (3*v[0]+v[1]+e[0]) % 7
    n = sum(lam.values())
    marginal = Counter()
    for (v, e), mass in lam.items():
        marginal[v[1]] += mass
    nu = Counter()
    for v in fibers:
        nu[v[1]] += len(fibers[v])
    worst, tested = F(0), 0
    # At 5 take u=(1/5,5). Enumerate all extra lift digits in
    # the expanding coordinate, the other lift digits are irrelevant.
    counts = {}
    for v, w in product(fibers, repeat=2):
        for y in fibers[w]:
            actual = Counter()
            for x in fibers[v]:
                for a, b in product(range(5), repeat=2):
                    d = y[0]+5*b-x[0]-5*a
                    if d % 5 == 0:
                        actual[(x[0]+d//5) % 5, x[1]] += 1
            # Jacobian of the inverse map. Recover x=(y_0,z_1).
            for z in product(range(5), repeat=2):
                assert actual[z] == 5*int((y[0], z[1]) in fibers[v])
            counts[v, w, y] = actual
    for u, t in product(range(1, 13), range(1, 17)):
        for loss in (2, 4, 8):
            exact = switched = independent = on_points = 0
            for v, w in product(fibers, repeat=2):
                if v[1] == w[1]:
                    continue
                if loss*marginal[v[1]]*size < n*nu[v[1]]:
                    continue
                h = ((v[0]+u*(w[0]-v[0])) % 13, (v[1]+t*(w[1]-v[1])) % 17)
                hset = fibers.get(h, set())
                for y in fibers[w]:
                    if y[0] == 0 or loss*lam[w, y]*size < n:
                        continue
                    exact += sum(counts[v, w, y][z] for z in hset)
                    switched += 5*len(hset)
                    independent += len(fibers[v])
                    on_points += sum(lam[v, x] for x in fibers[v])*lam[w, y]
            assert exact <= switched <= 25*independent
            assert F(independent, size**2) <= F(loss**2*on_points, n**2)
            if switched:
                worst = max(worst, F(exact, switched))
            tested += 1
    print("Local Jacobian cells", len(counts)*25)
    print("Suffix inequalities", tested, "largest actual / relaxed", worst)



def full_projections():
    # All p^2 local labels, with a constraint only between adjacent colors.
    primes = (61, 53, 41, 37, 29, 17, 13, 5)
    ways = {}
    ways[len(primes)] = (1, 1)
    for i in reversed(range(len(primes))):
        zero = (primes[i]**2+1)//2
        one = zero-1
        a, b = ways[i+1]
        ways[i] = (zero*a+one*b, zero*a)
    for i, p in enumerate(primes):
        a, b = ways[i+1]
        free, forced = ways[i]
        probs = [F(a, free), F(b, free), F(a, forced)]
        assert min(probs) >= F(1, 2*p*p)
        assert max(probs) <= F(2, p*p)
        assert free > forced > 0
    print("Full-projection chain", len(primes), "levels", ways[0][0], "labels")


if __name__ == "__main__":
    check_chain()
    check_changes()
    check_suffix()
    full_projections()
