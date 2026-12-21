"""Check the moving-square clock by exact swept rectangles, not time samples.

Run: python3 check_clock.py

One time tick is 1/20. Space is multiplied by twice the denominator of H.
A straight translation at ANY progress in [0,1] stays in the coordinatewise
hull of the endpoint squares. Disjoint hull interiors suffice, even when the
two smooth steps are unrelated. Shared edges are safe for strictly inset masks
and cutoffs. A flagged hull overlap need not mean actual collision.

This finite audit is not an induction over depths. It checks the prescribed
clock, not the PDE, cutoff construction, power estimate or heat lower bound.
"""
from collections import defaultdict
from dataclasses import dataclass, replace
from fractions import Fraction


def require(ok, *details):
    if not ok:
        raise AssertionError(details)


@dataclass(frozen=True)
class Gate:
    start: int
    end: int
    x: int
    z: int
    half: int  # half side of the parent in scaled coordinates


@dataclass(frozen=True)
class Piece:
    owner: tuple  # network, size, tile, time slot modulo the period
    start: int
    end: int
    p: tuple
    q: tuple
    half: int
    gate: Gate = None  # only parked pieces can participate in a handoff

    def hull(self):
        (x, z), (y, w), r = self.p, self.q, self.half
        return min(x, y)-r, max(x, y)+r, min(z, w)-r, max(z, w)+r

    def image(self, dt, height=None):
        """Time shift, or vertical reflection with t mapped to dt - t."""
        g = self.gate
        if height is None:
            if g:
                g = replace(g, start=g.start+dt, end=g.end+dt)
            return replace(self, start=self.start+dt, end=self.end+dt, gate=g)
        if g:
            g = replace(g, start=dt-g.end, end=dt-g.start, z=height-g.z)
        new_side = {"lower": "upper", "upper": "lower", "root": "root"}
        return Piece((new_side[self.owner[0]], *self.owner[1:]),
                     dt-self.end, dt-self.start,
                     (self.q[0], height-self.q[1]), (self.p[0], height-self.p[1]),
                     self.half, g)


def packet(s, j, n, R, H, unit):
    """One full lower packet before periodic wrapping, or a root crossing."""
    owner = ("root" if s == R else "lower", s, j, n)
    half = unit*s//2
    p = ((16*j+8)*s*unit, 16*s*unit)
    begin, finish = (20*n+9)*s, (20*n+11)*s
    # Every parent departs after a .35--.40 handoff in its own time units.
    a, b = (2, 6) if s == 1 else (7, 8)
    load, ready = (20*n+a)*s, (20*n+b)*s
    src = None if s == 1 else Gate(load, ready, *p, half)
    if s == R:
        q = (p[0], H-p[1])
        unload, empty = 20*R-ready, 20*R-load
        dst = None if s == 1 else Gate(unload, empty, *q, half)
    else:
        cx, cz = (32*(j//2)+16)*s*unit, 32*s*unit
        q = (cx+(half if j % 2 else -half), cz+(half if n % 2 else -half))
        k = (n+1)//2  # slots 2k-1 and 2k, including the next period's k=0
        unload, empty = (40*k+14)*s, (40*k+16)*s
        dst = Gate(unload, empty, cx, cz, 2*half)
        # Last arrival, handoff, parent travel, next first departure.
        chain = [(40*k+i)*s for i in (11, 14, 16, 18, 22, 29)]
        require(finish <= chain[0] and chain[1:3] == [unload, empty], owner)
        require(all(t < u for t, u in zip(chain, chain[1:])), chain)
    require(load < ready < begin < finish < unload < empty, owner)
    require(empty - load < 20*R, owner, "packet persists for a full period")
    return [Piece(owner, load, begin, p, p, half, src),
            Piece(owner, begin, finish, p, q, half),
            Piece(owner, finish, empty, q, q, half, dst)]


def check_gate(g, pieces):
    """The five reservations must tile and overlap only during the ramp."""
    r = g.half//2
    expected = {(g.x, g.z, 2*r)}
    expected.update((g.x+dx, g.z+dz, r) for dx in (-r, r) for dz in (-r, r))
    require(len(pieces) == 5 and {(*p.p, p.half) for p in pieces} == expected,
            "incomplete or incorrectly tiled gate", g, pieces)
    for p in pieces:
        require(p.p == p.q and p.start <= g.start < g.end <= p.end,
                "motion during handoff", g, p)


def overlap(p, q):
    """Handle a pair with intersecting closed times and overlapping interiors."""
    lo, hi = max(p.start, q.start), min(p.end, q.end)
    if p.owner == q.owner:
        require(lo == hi and p.end == q.start and p.q == q.p,
                "discontinuous or duplicated packet", p, q)
        return 0
    g = p.gate
    require(g is not None and g == q.gate and lo == g.start and hi == g.end
            and p.p == p.q and q.p == q.q and {p.half, q.half} == {g.half, g.half//2},
            "unapproved overlap", p, q)
    return 1


def sweep(pieces):
    active, pairs, transfers = [], 0, 0
    for q in sorted(pieces, key=lambda p: p.start):
        x0, x1, z0, z1 = q.hull()
        active = [a for a in active if a[0].end >= q.start]
        pairs += len(active)
        for p, left, right, bottom, top in active:
            if x0 < right and x1 > left and z0 < top and z1 > bottom:
                transfers += overlap(p, q)
        active.append((q, x0, x1, z0, z1))
    return pairs, transfers


def verify(depth, m, aspect):
    R = 2**depth
    period = 20*R
    require(0 < 3*aspect <= m, "inadmissible aspect")
    height = Fraction(16*m*R, 1)/aspect
    unit = 2*height.denominator
    W, H = unit*16*m*R, 2*height.numerator
    pieces, gates = [], defaultdict(list)
    expected_gates = 0
    for i in range(depth+1):
        s = 2**i
        count = R//s
        if s > 1:
            expected_gates += 2*m*count**2  # both halves of the network
        for j in range(m*count):
            for n in range(count):
                path = packet(s, j, n, R, H, unit)
                mirror = [p.image(period, H) for p in reversed(path)]
                if s == R:
                    require(mirror == path, "root fails reflection", path)
                else:
                    path += mirror
                for p in path:
                    # Enumerate all period shifts intersecting [0, period].
                    for k in range(-(p.end//period), (period-p.start)//period+1):
                        q = p.image(k*period)
                        x0, x1, z0, z1 = q.hull()
                        require(0 < x0 < x1 < W and 0 < z0 < z1 < H,
                                "wall or horizontal seam", q)
                        pieces.append(q)
                        g = q.gate
                        if g and g.start <= period and g.end >= 0:
                            require(0 < g.start < g.end < period, "wrapped ramp", g)
                            gates[g].append(q)
    # Include shifted pieces at both endpoints. The entire active reservation,
    # including its future or past gate, must agree after one period.
    starts = [p.image(period) for p in pieces if p.start <= 0 <= p.end]
    ends = [p for p in pieces if p.start <= period <= p.end]
    require(len(starts) == len(ends) and set(starts) == set(ends), "period mismatch")
    require(len(starts) == sum(m*(R//2**i)*2 for i in range(depth)),
            "missing parked row at wrap", depth, len(starts))
    require({p.image(period, H) for p in pieces} == set(pieces),
            "mirrored reservations across the wrap")
    require(len(gates) == expected_gates, "gate count", len(gates), expected_gates)
    for g, participants in gates.items():
        check_gate(g, participants)
    # Independent local check in child ticks. Adjacent moves cannot overlap,
    # even when their swept rectangles intersect near the station.
    travel = defaultdict(set)
    for p in pieces:
        if p.p != p.q:
            s = p.owner[1]
            travel[s].add((p.start, p.end))
    for i in range(depth+1):
        s = 2**i
        require(travel[s] == {((20*n+9)*s, (20*n+11)*s)
                              for n in range(R//s)}, "travel phases", s)
        if s < R:
            for a, b in travel[s]:
                c, d = (a//(40*s)*40+18)*s, (a//(40*s)*40+22)*s
                require((c, d) in travel[2*s] and (b < c or d < a),
                        "adjacent scales moving together", s, a, b, c, d)
    pairs, transfers = sweep(pieces)
    require(transfers == 4*expected_gates, "handoff overlaps", transfers)
    print(f"PASS N={depth} m={m} L={aspect} pieces={len(pieces)} "
          f"concurrent_pairs={pairs} gates={len(gates)} wrap={len(starts)}")


def negative_controls():
    moving = Piece(("lower", 1, 0, 0), 0, 10, (0, 0), (10, 0), 1)
    parked = Piece(("lower", 1, 1, 0), 3, 7, (5, 0), (5, 0), 1)
    # Endpoints alone would miss this potential mid-flight collision.
    for bad in (parked, replace(parked, owner=moving.owner)):
        try:
            sweep([moving, bad])
        except AssertionError:
            continue
        raise AssertionError("negative control accepted")
    print("PASS collision and duplicate-owner controls rejected")


if __name__ == "__main__":
    negative_controls()
    for depth, m, ratio in [(0, 3, "1"), (1, 3, "1"), (2, 1, "1/3"),
                            (3, 2, "5/8"), (3, 7, "2"), (4, 3, "1"),
                            (5, 1, "2/7")]:
        verify(depth, m, Fraction(ratio))
