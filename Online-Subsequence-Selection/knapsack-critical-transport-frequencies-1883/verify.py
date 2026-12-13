#!/usr/bin/env python3
"""Exact finite diagnostics, Python >=3.9, standard library only.
Not a proof of any infinite-dimensional or limiting assertion.
Translated level C=0. Run with python3 -IB verify.py.
"""
from fractions import Fraction as F
from collections import Counter
from itertools import product
from math import comb


def power(x, lo, hi, k):
    """Integral of (x+r^2)^k dr between radii lo and hi."""
    return sum(F(comb(k, j) * x**(k-j) * (hi**(2*j+1)-lo**(2*j+1)), 2*j+1)
               for j in range(k+1))


def arc_fixture(q, i, j, k):
    # x=-q^2, sqrt(cap-x) at successive tops is i,j,k. Translate C to zero.
    x = -q*q
    y, z, w = (x+r*r for r in (i, j, k))
    assert x <= y < 0 < z <= w
    eps = F(1, 8*k**3)
    bneg = -2*eps*power(x, 0, q, 1)
    bpos = 2*eps*power(x, q, k, 1)
    assert 0 <= bneg <= F(1, 2) and 0 <= bpos <= F(1, 2)
    waits = ((1-bneg)/(-y), (1-bpos)/z, F(0))
    moments = [F(0) for _ in range(5)]
    neg = pos = F(0)
    prev = F(0)
    arcs = jumps = 0
    for top, wait in zip((i, j, k), waits):
        split = sorted(r for r in {0, i, q, j, k} if r <= top)
        for sign, radii in ((1, split), (-1, split[::-1])):
            if sign < 0 and wait:
                assert prev >= 0
                jumps += int(prev > 0)
                prev = F(0)
                level = x+top*top
                for a in range(5):
                    moments[a] += wait*level**a
                neg += wait*max(-level, 0)
                pos += wait*max(level, 0)
            for r0, r1 in zip(radii, radii[1:]):
                lo, hi = sorted((r0, r1))
                n = sum(t >= hi for t in (i, j, k))
                # The closed-form arc has velocity 2*sign*n*r/eps.
                v0, v1 = 2*sign*n*r0/eps, 2*sign*n*r1/eps
                dt = eps*(hi-lo)/n
                assert v0 <= prev and v1-v0 == 2*n*n*dt/(eps*eps)
                assert (v0+v1)*dt/2 == r1*r1-r0*r0
                jumps += int(v0 < prev)
                prev = v1
                arcs += 1
                for a in range(5):
                    moments[a] += eps*power(x, lo, hi, a)/n
                area = eps*power(x, lo, hi, 1)/n
                if hi <= q:
                    neg -= area
                else:
                    assert lo >= q
                    pos += area
        assert prev == 0
    assert neg == pos == 1 and moments[1] == 0
    for a in range(5):
        assert moments[a] == (2*eps*power(x, 0, k, a)
                              + waits[0]*y**a + waits[1]*z**a)
    return arcs, jumps


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(1, n-k+2):
        for tail in compositions(n-a, k-1):
            yield (a,) + tail


def rank_fixtures():
    # Ordered atoms, smaller coordinate means more extreme (reflect upper side).
    # Exact trimmed, doubled source; remove up to half its mass at each atom.
    # Destination dominated by original law, formed by deleting from either end.
    count = ties = cells = 0
    for total in range(1, 11):
        for n in range(1, min(5, total)+1):
            for raw in compositions(total, n):
                orig = [F(v) for v in raw]
                cum = [min(2*sum(raw[:i]), total) for i in range(n+1)]
                trimmed = [F(b-a) for a, b in zip(cum, cum[1:])]
                for losses in product((0, 1, 2), repeat=sum(v > 0 for v in trimmed)):
                    rem = iter(losses)
                    source = [v*(1-F(next(rem),4)) if v else F(0) for v in trimmed]
                    for order in (range(n), range(n-1, -1, -1)):
                        target = orig.copy()
                        lose = total - sum(source)
                        for i in order:
                            take = min(lose, target[i])
                            target[i] -= take
                            lose -= take
                        assert not lose
                        # Rank intervals are rational quarters; enumerate micro-ranks
                        # independently, not by a transportation solver.
                        aa = [i for i,v in enumerate(source) for _ in range(int(4*v))]
                        bb = [i for i,v in enumerate(target) for _ in range(int(4*v))]
                        assert len(aa) == len(bb)
                        pairs = Counter(zip(aa,bb))
                        assert all(i <= j for i,j in pairs)
                        assert all(sum(pairs[j,i] for j in range(n)) == 4*target[i]
                                   for i in range(n))
                        ties += int(any(sum(pairs[i,j] > 0 for j in range(n)) > 1
                                        for i in range(n)))
                        cells += len(pairs)
                        count += 1
    return count, ties, cells


def connectors():
    # Unit-time pair and length-j correcting polynomial have total area zero.
    shape = [0,0,3,-2]
    chi = [0,0,30,-60,30]
    def end(poly):
        return sum(poly), sum(i*v for i,v in enumerate(poly))
    def area(poly):
        return sum(F(v,i+1) for i,v in enumerate(poly))
    assert end(shape)==(1,0) and end(chi)==(0,0)
    assert area(shape)*2 == area(chi) == 1
    # For p=3,...,11 check polynomial integration by parts for centered
    # two-step tests over complete and partial blocks.
    count = 0
    for p in range(3,12):
        for a in range(1,8):
            for b in range(1,8):
                for k in (1,2,5):
                    P = a+b
                    R = (k+1)*P
                    for r in (0,a,a+1,P):
                        T = R + k*P+r
                        signed = 0
                        for j in range(k+1):
                            lo = R+j*P
                            mid, hi = min(T,lo+a), min(T,lo+P)
                            signed += b*(mid**p-lo**p) - a*(hi**p-mid**p)
                        assert abs(signed) <= 4*p*P*T**(p-1)*max(a,b)
                        count += 1
    return count


def main():
    count = arcs = jumps = trough = repeats = both = 0
    for k in range(2,13):
        for q in range(1,k):
            for i in range(q):
                for j in range(q+1,k+1):
                    a,b = arc_fixture(q,i,j,k)
                    count += 1
                    arcs += a
                    jumps += b
                    trough += int(i == 0)
                    repeats += int(j == k)
                    both += int(i == 0 and j == k)
    print("three-cap tuples, moving arcs, downward jumps:", count,arcs,jumps)
    print("trough holds, repeated upper caps, simultaneous:",trough,repeats,both)
    print("mass, area, moments to order four and signed velocities: PASS")
    print("rank couplings, split-source couplings, nonzero cells:", *rank_fixtures())
    print("connector areas exact; weighted partial-prefix checks:",connectors())
    print("Finite rational diagnostics only; no certification of limit passages.")


if __name__ == "__main__":
    main()
