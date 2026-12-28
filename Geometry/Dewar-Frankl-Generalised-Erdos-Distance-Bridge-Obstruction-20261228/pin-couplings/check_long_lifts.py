"""Unequal depths, conditional entropy and agreement charges on finite examples."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import log, prod


def obs(x, side):
    a, b = x
    return (a + 2*b, 2*a - b)[side]


def classes(points, d):
    result = defaultdict(list)
    for a, b in points:
        result[a % d, b % d].append((a, b))
    return result


def divergence(points, d):
    return sum(len(g)*log(len(g)*d*d/len(points))
               for g in classes(points, d).values())/len(points)


def coincidence(points, q):
    # Both sides are primitive, with dependence mod 5.
    counts = [Counter(obs(x, h) % q for x in points) for h in (0, 1)]
    both = Counter((obs(x, 0) % q, obs(x, 1) % q) for x in points)
    return (sum(m*m for c in counts for m in c.values()) -
            sum(m*m for m in both.values()))


def stride(points, p):
    j = 1
    while 5 * coincidence(points, p**j) > 3 * len(points)**2:
        j += 1
    return j


def nested():
    points = [(a, b) for a, b in product(range(180), repeat=2)
              if (a + b*b) % 7 < 4 and (a - 3*b) % 11 < 9]
    strides = {p: stride(points, p) for p in (2, 3, 5)}
    assert len(set(strides.values())) > 1
    d = prod(p**j for p, j in strides.items())
    print("sites", len(points), "strides", sorted(strides.items()))
    for k in (1, 2):
        coarse = d**k
        fine = coarse*d
        diff = divergence(points, fine) - divergence(points, coarse)
        contributions = []
        for group in classes(points, coarse).values():
            counts = classes(group, fine)
            contributions.extend(len(c)*log(d*d*len(c)/len(group))
                                 for c in counts.values())
        assert diff >= -1e-11
        assert abs(sum(contributions)/len(points) - diff) < 1e-9
        print("coarse, fine, entropy increment", coarse, fine, f"{diff:.6f}")
    # Verify domination after cutting the fine likelihood ratio at 3.
    checked = 0
    d = prod(p**j for p, j in strides.items() if p < 5)
    del strides[5]
    for group in classes(points, d).values():
        kept = [x for g in classes(group, d*d).values()
                if len(g)*d*d <= 3*len(group) for x in g]
        assert kept
        for sides in product((0, 1), repeat=len(strides)):
            counts = Counter(tuple((obs(x, h)//p**j) % (p**j)
                                   for (p, j), h in zip(strides.items(), sides))
                             for x in kept)
            assert max(counts.values())*d <= 3*len(group)
            checked += 1
    print("one-side digit bounds", checked)


def agreements():
    primes = (5, 7, 11, 13)
    points = [(a, b) for a, b in product(range(40), repeat=2)
              if (a + 2*b) % 5 == 0 or (2*a-b) % 7 == 1 or a % 4 == 2]
    groups = classes(points, 3)
    tau = Fraction(1, 4)
    heavy = set()
    totals = Counter()
    for group in groups.values():
        for p in primes:
            hist = [Counter(obs(x, h) % p for x in group) for h in (0, 1)]
            for x in group:
                if any(hist[h][obs(x, h) % p] > tau*len(group) for h in (0, 1)):
                    heavy.add((p, x))
                    totals[p] += 1
    # Each target selects two primes. A singleton subclass fixes both symbols.
    charges = [0]*3
    for y in points:
        start = obs(y, 0) % len(primes)
        for p in (primes[start], primes[start-1]):
            for x in points:
                if any((obs(x, h)-obs(y, h)) % p == 0 for h in (0, 1)):
                    which = 0 if (p, x) not in heavy else 1 + ((p, y) in heavy)
                    charges[which] += 1
    n = len(points)
    caps = [4*tau*n*n, 2*tau*n*sum(totals.values()),
            sum(r*r for r in totals.values())]
    assert all(0 < a <= b for a, b in zip(charges, caps))
    print("agreement counts", charges, "upper bounds", list(map(str, caps)))


def expansion():
    checked = 0
    for p, j, k in [(2, 3, 2), (3, 2, 2), (5, 2, 1)]:
        d = p**(k*j)
        f = d*p**j
        for r in range(1, j):
            q = p**r
            u = p+1
            for x in range(15):
                for y in range(x+q, x+200, q):
                    z = x + u*((y-x)//q)
                    for a, b in product((-1, 0, 1), repeat=2):
                        lifted = x+a*f + u*((y-x+(b-a)*f)//q)
                        assert (lifted-z) % d == 0
                        checked += 1
                    # Removing the last required digit can change the output.
                    assert (u*(d*q//p)//q) % d != 0
    print("expanding-side lift comparisons", checked)


if __name__ == "__main__":
    nested()
    agreements()
    expansion()
