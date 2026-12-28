"""Finite checks for density-sections.md, Python 3.10+, stdlib only.

All comparisons are exact. Tests involving a logarithm use rational bounds
or an explicitly indicated change to base two. These are not proofs of the
uniform estimate, the stability constant or the asymptotic pinned theorem.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod
from random import Random

stats = Counter()
rng = Random(638909)


def floor_log(n, p):
    """Largest integer k with p**k <= n, for positive fractions."""
    assert n > 0
    k = 0
    while n < 1:
        n *= p
        k -= 1
    while n >= p:
        n /= F(p)
        k += 1
    return k


def distance_at_least(n, p, ratio):
    """Is dist(log n, log p times Z) >= log ratio?"""
    q = n / F(p)**floor_log(n, p)
    return ratio <= q <= F(p, ratio)


def test_local_inequality():
    # A law on p**precision classes has class masses proportional to
    # cubes, making the cube of the three-pair integral rational.
    for p, precision in [(5, 1), (5, 2), (13, 1), (17, 1), (29, 1)]:
        m = p**precision
        choices = [[1]*m, [1]+[0]*(m-1),
                   [int(i % p == 0) for i in range(m)],
                   [int(i < 3) for i in range(m)],
                   [9 if i == 0 else 1 for i in range(m)]]
        for _ in range(5):
            choices.append([rng.randrange(8) for _ in range(m)])
        weights = [sum(x**3 for x in w) for w in choices]
        off = []
        for w, S in zip(choices, weights):
            # log(2) < 1. This test counts even more defective mass than
            # the stability statement, which uses threshold 1.
            off.append(sum((F(x**3, S) for x in w if x and
                            distance_at_least(F(m*x**3, S), p, 2)), F(0)))
        triples = [(i, i, i) for i in range(len(choices))]
        triples += [tuple(rng.randrange(len(choices)) for _ in range(3))
                    for _ in range(40)]
        for u in (F(-1), F(p), F(1,p), F(1+p), F(1+p**2), F(1,p**2)):
            def order(z):
                q = 0
                while z.numerator % p == 0:
                    z /= p
                    q += 1
                while z.denominator % p == 0:
                    z *= p
                    q -= 1
                return q
            a, b = order(u), order(1-u)
            # For prescribed x,y mod m, enumerate the free difference
            # digits in z=x+u(y-x) up to the precision of z.
            den = u.denominator
            hist = Counter()
            for x, y in product(range(m), repeat=2):
                for e in range(den):
                    num = den*x + u.numerator*(y-x+e*m)
                    if num % den == 0:
                        hist[x, y, (num//den) % m] += 1
            stats["free_digit_lifts"] += m*m*den
            for I in triples:
                A, B, C = [choices[i] for i in I]
                raw = sum(v*(A[x]*B[y]*C[z])**2
                          for (x,y,z),v in hist.items())
                J3 = F(p)**(-a-b)*F(raw, den)**3 / prod(weights[i] for i in I)**2
                defect = sum(off[i] for i in I)
                assert 0 <= J3 <= 1
                # A separate finite linear defect test at fixed 10^-5.
                assert J3 <= (1-defect/100000)**3
                stats["weighted_local_integrals"] += 1
                stats["positive_stability_defects"] += bool(defect)
                stats["equality_cases"] += J3 == 1


def overlaps(density, low, high):
    # Pieces of the decreasing rearrangement are listed by rank r.
    for x,y,g in density:
        a, b = max(x,low), min(y,high)
        if a < b:
            yield a,b,g


def mass(pieces):
    return sum(((b-a)*g for a,b,g in pieces), F(0))


def off_rank(density, p, ratio):
    # r in [ratio/p^(j+1), 1/(ratio*p^j)] for j >= 0.
    if ratio**2 > p:
        return F(0)
    total, power = F(0), F(1)
    cutoff = density[0][1]
    while F(1)/(power*ratio) > cutoff:
        total += mass(overlaps(density, ratio/(power*p), 1/(power*ratio)))
        power *= p
    # All remaining intervals have constant density, so sum exactly.
    return total + density[0][2]*(1/F(ratio)-F(ratio,p))/power/(1-F(1,p))


def rank_bins(density, p, w, ratio):
    # w=p**theta is a sampled integer. Use the fixed-shift upper
    # estimate preceding the averaging step of the rank argument.
    assert p**49 <= w**100 <= p**51
    defect, boundary, total = F(0), F(0), F(0)
    upper = F(p,w)
    cutoff = density[0][1]
    while True:
        low = upper/p
        parts = list(overlaps(density, low, upper))
        q = mass(parts)
        # For d(h) use log(2) instead of 1 as above.
        dd = sum(((b-a)*g for a,b,g in parts if g and
                  distance_at_least(g/q, p, 2)), F(0))
        bb = mass(overlaps(density, low, min(upper,low/(1-F(2,ratio)))))
        multiplier = 1/(1-F(1,p)) if upper <= cutoff else 1
        total += q*multiplier
        defect += dd*multiplier
        boundary += bb*multiplier
        if upper <= cutoff:
            break
        upper = low
    assert total == 1
    # For log h within log(2) of an integer multiple of log p, the
    # upper-rank tail costs at most 4/ratio in one bin and the lower-
    # rank tail lies in the indicated boundary piece.
    assert off_rank(density,p,ratio) <= defect + F(4,ratio)+boundary
    stats["shifted_rank_laws"] += 1
    stats["nonzero_shifted_defects"] += bool(defect)
    return boundary


def test_ranks():
    for p in [101, 401, 1201, 4001, 12289]:
        offsets = [w for w in range(1, 300) if p**49 <= w**100 <= p**51]
        assert offsets
        for trial in range(8):
            cuts = sorted({F(1,p**3),F(1,p),F(1,2),F(1),
                           F(rng.randrange(1,p),p**2)})
            levels = sorted((rng.randrange(1,p)**2 for _ in cuts),reverse=True)
            if trial == 0:
                levels = [1]*len(cuts)
            if trial == 1:
                levels = [1]+[0]*(len(cuts)-1)
            density = list(zip([F(0)]+cuts[:-1],cuts,levels))
            unit = mass(density)
            density = [(x,y,g/unit) for x,y,g in density]
            assert mass(density) == 1
            for m in range(56):
                # Base-two form of (8): neighbor interval length 2^(-m-2).
                q = mass(overlaps(density,F(1,2**(m+2)),F(1,2**(m+1))))
                for x,y,g in overlaps(density,F(1,2**(m+1)),F(1,2**m)):
                    assert g <= 2**(m+2)*q
                    stats["neighbor_interval_checks"] += 1
            for ratio in (4, 8, 16, 32, 64):
                if ratio**2 >= p:
                    continue
                for w in offsets:
                    rank_bins(density,p,w,ratio)


def signature_options(p):
    for shift in (-2,-1,0,1,2):
        if shift == 0:
            for h in (0,1):
                yield (0,0),(h,h)
        else:
            yield (shift,-shift), (min(shift,0),min(-shift,0))


def test_history_recovery():
    # Two split primes. Choose one unchanged generic edge, one per
    # nonzero signed vector and the exchanged coefficient for each.
    ps = (13,13,17,17)
    edges = []
    for xx,yy in product(signature_options(13),signature_options(17)):
        a,b = xx[0]+yy[0], xx[1]+yy[1]
        if any(a):
            # Make a deterministic choice for any partial singularities.
            if not any(xx[0]) and xx[1][0] != abs(yy[0][0]) % 2:
                continue
            if not any(yy[0]) and yy[1][0] != abs(xx[0][0]) % 2:
                continue
            edges.extend([(a,b),(b,a)])
        elif not any(b):
            edges.append((a,b))
    assert len(edges)==49
    for i,j in [(0,1),(0,2),(1,2)]:
        def col(a,b):
            return [tuple(x-y for x,y in zip(a,b)),b,a][i+j-1]
        assert len({col(a,b) for a,b in edges})==len(edges)
    # Include sequences in which just one side has been removed.
    for num in range(1,5):
        for matching in (True,False):
            for trial in range(4):
                err = [(0,0) if matching else (rng.randrange(-2,4),rng.randrange(-2,4))
                       for _ in range(num)]
                seen = {}
                for idx,(a,b) in enumerate(edges):
                    for base in product((20,21),repeat=num):
                        A,B,C=[],[],[]
                        for j in range(num):
                            ax = a[j] if matching else floor_log(F(ps[j])**a[j],2)
                            bx = b[j] if matching else floor_log(F(ps[j])**b[j],2)
                            C.append(base[j])
                            B.append(C[-1]-ax-err[j][0])
                            A.append(C[-1]-bx-err[j][1])
                        histories=tuple(map(tuple,[A,B,C]))
                        for i,j,v in [(0,1,tuple(x-y for x,y in zip(a,b))),
                                      (0,2,b),(1,2,a)]:
                            key=(i,j,histories[i],histories[j],v[num:])
                            assert seen.setdefault(key,(idx,histories))==(idx,histories)
                            stats["history_pair_recoveries"] += 1


def test_mismatch():
    # Synthetic widths L in base two. Coordinates a,b are signed
    # multiples of L. s_i and theta*L are rational. Exercise both
    # kinds of intermediate-range argument and the small-range gate.
    for L in (50,100,250):
        for _ in range(4000):
            s = [F(rng.randrange(200*L),100) for _ in range(3)]
            h = F(L*rng.randrange(490,511),1000)
            bins = [(x-h)//L for x in s]
            # s is already shifted by integer multiples of L, so
            # the set of mismatches depends only on these bins.
            if len(set(bins))==1:
                continue
            z=sorted(s)
            n=z[-1]//1-z[0]//1
            d=[min(x%L,(-x)%L) for x in z]
            if 100*n<34*L:
                assert min(d)>=F(49,100)*L-n-4
                stats["small_mismatches"] += 1
            elif n<L:
                if (z[0]+F(L,2))//L==(z[2]+F(L,2))//L:
                    assert max(d[0],d[2])>=F(49,100)*L
                    stats["same_center_mismatches"] += 1
                else:
                    assert d[0]+d[2]>=L-n-4
                    t=max(0,L-n-5)
                    j=min(t,d[0]//1)
                    assert d[0]>=j and d[2]>=t-j
                    stats["different_center_mismatches"] += 1
            else:
                stats["large_mismatches"] += 1


if __name__=='__main__':
    assert __debug__
    test_local_inequality()
    test_ranks()
    test_history_recovery()
    test_mismatch()
    for key in ("equality_cases","positive_stability_defects",
                "same_center_mismatches","different_center_mismatches",
                "small_mismatches","large_mismatches"):
        assert stats[key] > 0
    for key,value in sorted(stats.items()):
        print(key,value)
    print("All finite density and rank checks passed.")
