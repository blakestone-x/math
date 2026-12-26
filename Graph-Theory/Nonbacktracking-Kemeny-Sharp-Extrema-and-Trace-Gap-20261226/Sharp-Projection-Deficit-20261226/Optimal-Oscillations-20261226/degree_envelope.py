"""Exact finite certificate for the 45-leaf degree envelope.

Python 3.10+ standard library. Run with assertions enabled.
For each real x between 45 and 90, the 45 active masses are 1, ..., 1,
1+r, 2, ..., 2 where r is the fractional part on the current unit cell.
The scaled cost of each Huffman plan is quadratic in r. All pruning uses
strict inequalities on closed intervals. The dyadic witnesses do not
replace these interval checks.
"""

from fractions import Fraction as Q
from itertools import combinations
from math import isqrt, lcm, log2


M = 45
L = 6*lcm(*range(3, M+1))
PROFILES = {
    8: [8],
    9: [7, 8, 9],
    10: [6, 7, 8, 9, 10],
    11: [6, 9, 10, 11],
    12: [5, 10, 11, 12],
    13: [6, 11, 12, 13],
    14: [12, 13, 14],
    15: [13],
}


def degrees(n, low=1):
    """Positive partitions of n give degree excesses d-2."""
    if n == 0:
        yield ()
    for i in range(low, n+1):
        for part in degrees(n-i, i):
            yield (i+2,)+part


def plans():
    """Nondecreasing Huffman merge sizes imply a first-in first-out queue."""
    penalty = [0, 0, 0]+[(d-2)*(d-3)*(L//(6*d)) for d in range(3, M+1)]
    for ds in degrees(M-2):
        start = 0
        merges = []
        for d in ds[:-1]:
            merges.append((start, start+d-1))
            start += d-1
        assert M+len(merges)-start == ds[-1]
        yield ds, sum(penalty[d] for d in ds), merges


def integer_point(s, programs):
    """Return costs multiplied by L*s^2 at integral x=s."""
    weights = [1]*(2*M-s)+[2]*(s-M)
    edges = 2*L*sum(w*(s-w) for w in weights)
    out = []
    for ds, a, merges in programs:
        q = weights.copy()
        total = 0
        for i, j in merges:
            w = sum(q[i:j])
            q.append(w)
            total += w*(s-w)
        out.append(a*s*s+edges+2*L*total)
    return out


def positive(a, b, c):
    """Is a*t^2+b*t+c positive on the closed interval [0,1]?"""
    if c <= 0 or a+b+c <= 0:
        return False
    return not (a > 0 and 0 < -b < 2*a and 4*a*c <= b*b)


def surviving(programs, left, right):
    """Each scaled cost is a*r^2+b*r+c with r=x-s.

    The leading coefficient is the scaled degree charge. Every edge has
    one side with constant mass, hence contributes only an affine term.
    """
    def coeff(i):
        a = programs[i][1]
        c = left[i]
        return a, right[i]-a-c, c

    # Compare each plan with one midpoint winner on the entire unit cell.
    p = min(range(len(left)), key=lambda i: 2*(left[i]+right[i])-programs[i][1])
    A, B, C = coeff(p)
    out = {}
    for i, (ds, _, _) in enumerate(programs):
        a, b, c = coeff(i)
        if not positive(a-A, b-B, c-C):
            out[ds] = a, b, c
    return out


def refine(candidates, n=512):
    """Repeat the domination test on r=(j+t)/n, t in [0,1]."""
    witness = {}
    live = set()
    for j in range(n):
        local = {d: (a, 2*j*a+b*n, j*j*a+j*n*b+c*n*n)
                 for d, (a, b, c) in candidates.items()}
        d = min(local, key=lambda k: local[k][0]+2*local[k][1]+4*local[k][2])
        A, B, C = local[d]
        for ds, (a, b, c) in local.items():
            if not positive(a-A, b-B, c-C):
                live.add(ds)
        # A strict dyadic witness proves actual occurrence.
        for t in (0, 1):
            low = min(a*t+b*t+c for a, b, c in local.values())
            opts = [d for d, (a, b, c) in local.items() if a*t+b*t+c == low]
            if len(opts) == 1:
                witness.setdefault(opts[0], Q(j+t, n))
    return live, witness


def no_dyadic_roots(a, b, c):
    """Rule out a zero of the difference polynomial on dyadic r."""
    if a == 0 and b == 0:
        return c != 0
    if a == 0:
        roots = [Q(-c, b)]
    else:
        D = b*b-4*a*c
        if D < 0 or isqrt(D)**2 != D:
            return True
        roots = [Q(-b+sign*isqrt(D), 2*a) for sign in (-1, 1)]
    return all(r < 0 or r > 1 or (r.denominator & (r.denominator-1))
               for r in roots)


def profile(a, b):
    return (3,)*(M-2*a-b)+(4,)*a+(b,)


def label(ds):
    return f"4^{ds.count(4)},{ds[-1]}"


def main():
    assert __debug__
    programs = list(plans())
    assert len(programs) == 63261
    print("Degree plans:", len(programs))
    left = integer_point(M, programs)
    possible, witnesses = set(), {}
    dyadic_phases = {64: Q(64337, 8448), 88: Q(6289, 726)}
    for s in range(M, 2*M):
        right = integer_point(s+1, programs)
        candidates = surviving(programs, left, right)
        live, wit = refine(candidates)
        for i, j in combinations(live, 2):
            assert no_dyadic_roots(*(x-y for x, y in zip(candidates[i], candidates[j])))
        extra = profile(9, 13)
        if extra in live:
            assert s == 87
            # This plan is the arithmetic mean of two others on this cell.
            hi, lo = profile(12, 13), profile(6, 13)
            assert {hi, lo} <= live
            assert all(a+b == 2*c for a, b, c in
                       zip(candidates[hi], candidates[lo], candidates[extra]))
            live.remove(extra)
        assert live and live == set(wit)
        possible.update(live)
        witnesses.update({ds: s+r for ds, r in wit.items()})
        print(s, " ".join(label(ds) for ds in sorted(live)))
        if s in dyadic_phases:
            # Constant after subtracting 2h + 2/K. Here U(s)=0.
            mass2 = 2*M-s+4*(s-M)
            const = Q(min(left), L*s*s)+4-Q(4*M, s)-Q(2*mass2, s*s)
            assert const == dyadic_phases[s]
            print("  constant", const, "residual", f"{const-2*log2(s):.12f}")
        left = right
    assert possible == {profile(a,b) for b, aa in PROFILES.items() for a in aa}
    assert len(possible) == 25
    assert dyadic_phases[88]-dyadic_phases[64] > 1 and 88**2 < 2*64**2
    print("Distinct degree profiles:", len(possible))
    print("A dyadic witness for each profile")
    for ds in sorted(possible, key=lambda d: (d[-1], d.count(4))):
        print(label(ds), witnesses[ds])


if __name__ == "__main__":
    main()
