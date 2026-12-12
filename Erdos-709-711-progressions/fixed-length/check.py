#!/usr/bin/env python3
"""Exact checks of projection entropies, shifted blocks and CRT examples."""

from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import factorial, gcd


def unit_log(t, n=24):
    """Enclose log(t) by 2 arctanh(z) for 1 <= t <= 2."""
    assert 1 <= t <= 2
    z = (t - 1) / (t + 1)
    lower = sum(2 * z**(2*i+1) / (2*i+1) for i in range(n))
    upper = lower + 2 * z**(2*n+1) / ((2*n+1) * (1-z*z))
    return lower, upper


def positive_log(t):
    assert t >= 1
    power = 0
    while t >= 2:
        t /= 2
        power += 1
    return tuple(a + power*b for a, b in zip(unit_log(t), unit_log(Q(2))))


def entropy(weights):
    size = sum(weights)
    bounds = [Q(0), Q(0)]
    for weight in weights:
        for i, value in enumerate(positive_log(Q(size, weight))):
            bounds[i] += weight * value / size
    return tuple(bounds)


def bracket(a, b, places=13):
    scale = 10**places
    def show(n):
        return f"{n//scale}.{n%scale:0{places}d}"
    return "[" + show(int(a*scale)) + ", " + show(int(b*scale)+1) + "]"


def check_entropy():
    pairs = [(0,1), (1,1), (1,0), (2,0), (2,-1), (3,-1), (3,-2)]
    assert len({x-y for x, y in pairs}) == len(pairs)
    a, b, d = 2496162, 281531402, 2242406979
    e = 10**10-2*(a+b+d)
    weights = [a,b,d,e,d,b,a]
    assert min(weights) > 0 and sum(weights) == 10**10
    H = entropy(weights)
    moments = []
    for projection in (lambda x,y:x, lambda x,y:y, lambda x,y:x+y):
        totals = Counter()
        for p, weight in zip(pairs, weights):
            totals[projection(*p)] += weight
        moments.append(entropy(list(totals.values())))
    hlo, hhi = map(max, zip(*moments))
    assert hhi * 10**8 < 56211708 * H[0]
    print("Lemm support, normalized integer weights", weights)
    print("Enclosure of h/H", bracket(hlo/H[1], hhi/H[0]))
    print("Exact rational test passed for h/H < 0.56211708.")


def check_shifts():
    cases = 0
    for M in range(1, 24):
        for d in range(1, M+1):
            for k in range(2, 8):
                for start in range(1, d+1):
                    bad = 0
                    for t in range(M):
                        r = (-(start+t)) % d
                        placed = all(j*M <= r+j*d < (j+1)*M for j in range(k))
                        assert placed == (r >= (k-1)*(M-d))
                        bad += int(not placed)
                        assert bad <= k*(M-d)
                        cases += 1
    print("Shift checks passed for", cases, "choices of M,d,k,start,t.")


def matching(rows):
    owners = {}
    def augment(i, seen):
        for x in sorted(rows[i]):
            if x in seen:
                continue
            seen.add(x)
            if x not in owners or augment(owners[x], seen):
                owners[x] = i
                return True
        return False
    return sum(augment(i, set()) for i in range(len(rows)))


def check_crt(pairs, c):
    k = int(c)
    Qstep = factorial(max(y for x, y in pairs))
    P = 10**5 * Qstep + 1
    moduli = [P+Qstep*y for x, y in pairs]
    M = max(moduli)
    length = int(c*M)
    if c > k:
        assert k * sum(M-d for d in moduli) <= length-k*M
    w, modulus = 0, 1
    for d, (x, y) in zip(moduli, pairs):
        assert gcd(modulus, d) == 1
        w += modulus*(((-Qstep*x-w)*pow(modulus, -1, d)) % d)
        modulus *= d
    w += 10 * modulus
    start = w - int((1+c-k)*P/2)
    assert start > 0
    rows = []
    for d, (x, y) in zip(moduli, pairs):
        actual = set(range(start+(-start)%d, start+length, d))
        assert actual == {w+j*P+Qstep*(x+j*y) for j in range(k)}
        rows.append(actual)
    m = len(pairs)
    union = len(set.union(*rows))
    expected = m
    for size in range(1, m+1):
        for subset in combinations(range(m), size):
            total = sum(len({pairs[i][0]+j*pairs[i][1] for i in subset})
                        for j in range(k))
            assert len(set.union(*(rows[i] for i in subset))) == total
            expected = min(expected, m-size+total)
    assert matching(rows) == expected
    return union, expected


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    check_entropy()
    check_shifts()
    for k in range(2, 7):
        pairs = [(10-3*i, 1+3*i+j) for i in range(3) for j in range(3)]
        results = {check_crt(pairs, Q(k)+extra)
                   for extra in (Q(0), Q(1,5), Q(1,2), Q(99,100))}
        assert len(results) == 1
        print("CRT block k =", k, " (union, matching) =", results.pop())
    print("Finite diagnostics passed. General statements require the proof.")
