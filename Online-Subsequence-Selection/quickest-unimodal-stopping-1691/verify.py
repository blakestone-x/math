"""Finite exact diagnostics, not an asymptotic proof.  Run: python3 verify.py."""
from fractions import Fraction as F
from itertools import permutations, combinations
from functools import lru_cache


def words():
    """Check each permutation of up to eight distinct accepted values."""
    count = peaks = strict_peaks = 0
    for n in range(1, 9):
        for w in permutations(range(1, n+1)):
            turns = 0
            x = 0
            for a in w:
                y = n+1-a if turns % 2 else a
                if y < x:
                    x = n+1-y
                    turns += 1
                else:
                    x = y
            signs = [True] + [b > a for a, b in zip(w, w[1:])]
            assert turns == sum(b != a for a, b in zip(signs, signs[1:]))
            # Peak definition, independent of the orientation process.
            peak = w.index(n)
            unimodal = tuple(sorted(w[:peak])) == w[:peak] and (
                tuple(sorted(w[peak:], reverse=True)) == w[peak:])
            assert (turns <= 1) == unimodal
            assert (turns == 1 and signs[1]) == (unimodal and 0 < peak < n-1)
            count += 1
            peaks += unimodal
            strict_peaks += unimodal and 0 < peak < n-1
    print("accepted-value permutations:", count, "unimodal:", peaks,
          "interior peak:", strict_peaks)


def root(costs, g):
    """Solve sum positive drops = g by sorted prefixes; None means infinite."""
    costs = sorted(c for c in costs if c is not None)
    s = F(g)
    for k, c in enumerate(costs, 1):
        s += c
        v = s/k
        if k == len(costs) or v <= costs[k]:
            assert c < v
            assert sum(max(0, v-z) for z in costs) == g
            return v
    assert not costs
    return None


def lattice(g):
    """Offers 1..g with strict comparisons; lengths in units 1/(g+1).
    A finite analogue, not an assertion of the continuous constants here.
    """
    scale = g+1

    @lru_cache(None)
    def relaxed(j, d):
        if not j:
            return F(0)
        return root([relaxed(j-1, d-k) for k in range(1, d)], g)

    @lru_cache(None)
    def actual(j, r, x):
        if not j:
            return F(0)
        return root([actual(j-1, a, b) for a, b in children(r, x).values()], g)

    def children(r, x):
        return {y: (r, y) if y > x else (r-1, scale-y)
                for y in range(1, g+1) if y > x or (r and y < x)}

    states = subsets = actions = 0
    for j in range(1, 8):
        for r in range(4):
            for x in range(scale+1):
                d = (r+1)*scale-x
                v, a = actual(j, r, x), relaxed(j, d)
                assert (a is None) == (d <= j)
                if v is None:
                    continue
                assert a is not None and a <= v
                # All offered admissible y inject into a subset of 1..d-1.
                pairs = {}
                for y, (rp, xp) in children(r, x).items():
                    dp = (rp+1)*scale-xp
                    k = (y if y > x else 2*scale-y) - x
                    assert 0 < k < d and k not in pairs and d-k == dp
                    pairs[k] = actual(j-1, rp, xp)
                    actions += 1
                legal = [k for k, c in pairs.items() if c is not None]
                drop = {k: a-z for k in range(1, d)
                        if (z := relaxed(j-1, d-k)) is not None}
                assert all(k in drop for k in legal)
                mask = {k for k, z in drop.items() if z > 0}
                assert sum(drop[k] for k in mask) == g
                h = sum((drop[k] for k in mask.intersection(pairs)), F(0))
                assert h <= g
                # Independent full action-set enumeration of Bellman means.
                # Check the analogues of (10), (14), including missed offers.
                best = None
                for size in range(len(legal)+1):
                    for s in combinations(legal, size):
                        taken = sum((drop[k] for k in s), F(0))
                        assert h >= taken
                        assert g-taken == sum(abs(drop[k]) for k in mask.symmetric_difference(s))
                        if s:
                            candidate = (g+sum(pairs[k] for k in s))/size
                            best = candidate if best is None else min(best, candidate)
                        subsets += 1
                assert best == v
                states += 1
    return states, subsets, actions


# Monotone continuous roots. log(v/b) is enclosed by the atanh series and
# a geometric upper bound for the tail. Integer scale, outward rounding.
S = 1 << 45
P = 1 << 110


def log_bounds(v, b):
    assert v > b > 0
    p, q = v-b, v+b
    a, e = p*p, q*q
    lo, k = 0, 1
    while k < 400:
        lo += (2*P*p)//(k*q)
        k += 2
        p, q = p*a, q*e
        # Tail <= 2 (p/q) / (k(1-a/e)).
        if 2*P*p*e <= k*q*(e-a):
            return lo, lo+(k-1)//2+1
    raise AssertionError("log tail did not converge")


def continuous_root(b, j):
    """For preceding value b/S enclose the next root in [l/S,h/S]."""
    def sign(v):
        lo, hi = log_bounds(v, b)
        s = (v-b-S)*P
        if s > b*hi:
            return 1
        assert s < b*lo
        return -1
    l, h = b, b+(2*j+5)*S
    assert sign(h) == 1
    while h-l > 1:
        m = (h+l)//2
        if sign(m) > 0:
            h = m
        else:
            l = m
    return l, h


def monotone():
    lo = hi = S
    for j in range(2, 513):
        # Next root is increasing in the preceding value.
        a, b = continuous_root(lo, j)[0], continuous_root(hi, j)[1]
        assert a > hi and (b-a)*10**6 < S
        t_lo, t_hi = 1-F(hi, a), 1-F(lo, b)
        assert F(1, j) <= t_lo <= t_hi <= F(3, j)
        # The exact full-band second moment at L=1, from (5), equals
        # 2*c_j - (c_j-c_{j-1})**2. Check the coefficient in (19).
        second_lo = (2*F(a, S)-F(b-lo, S)**2)/j
        second_hi = (2*F(b, S)-F(a-hi, S)**2)/j
        assert F(1, 2) <= second_lo <= second_hi <= F(3, 2)
        if j >= 128:
            assert F(65, 100) <= second_lo <= second_hi <= F(69, 100)
        # Integral of -log(1-u) over the ideal band = 1/c_j by (5).
        l, h = log_bounds(j, j-1)
        drift = [F(S, b)-t_hi*F(h, P), F(S, a)-t_lo*F(l, P)]
        assert max(map(abs, drift))*j**3 <= 4*j.bit_length()
        # Conditional fourth Q multiplier on a monotone stage.
        for ratio in (F(a, hi), F(b, lo)):
            mult = F(j-1, j)**4 * ratio*(1+ratio+ratio**2)/3
            assert abs(mult-1)*j**2 <= 10*j.bit_length()
        if j in (2, 16, 128, 512):
            print("j =", j, "  c_j * 10^6 in", (a*10**6//S, -(-b*10**6//S)),
                  "  full second moment / j * 10^6 in",
                  (int(10**6*second_lo), -((-10**6*second_hi)//1)))
        lo, hi = a, b
    print("continuous monotone roots, j=2..512: enclosed by rational bounds")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    words()
    rows = [lattice(g) for g in range(2, 9)]
    print("strict lattice g=2..8, j=1..7, r=0..3; finite states, action subsets, transitions:",
          tuple(map(sum, zip(*rows))))
    monotone()
    print("Finite diagnostics passed (not a proof of limits).")
