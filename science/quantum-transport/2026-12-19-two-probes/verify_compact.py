"""Exact box cover for the four-line inequality in compact.md. Python 3.11+."""

from collections import Counter
from itertools import product

# Physical endpoint coordinates have denominator SCALE.
# Bound numerators use denominator UNIT = 2 * SCALE^2 unless specified.
SCALE = 2**16
UNIT = 2 * SCALE**2
PANELS = 16


def ceil_div(x, y):
    return (x + y - 1) // y


def cap_upper(d_lo, d_hi, h_lo, h_hi, n_lo, k_lo, k_hi, f_lo):
    """Upper bound on |D F - K|^3/(D H)^2. F = H - n.

    D uses denominator SCALE. H, F, n use 2*SCALE. K uses UNIT.
    """
    high = d_hi * h_hi
    low = d_lo * h_lo
    if low <= 0 or f_lo <= 0 or n_lo < 0 or k_lo < 0:
        raise ArithmeticError("Invalid bound on a cap parameter")
    positive = max(0, high - d_hi * n_lo - k_lo)
    reversed_order = max(0, k_hi - d_lo * f_lo)
    return max(ceil_div(positive**3, high**2), ceil_div(reversed_order**3, low**2))


def overlap_lower(signs, bounds, slope_max, weights):
    """Lower bound on the overlap times UNIT, using panel chords on [0,1]."""
    sig_a, sig_b, sig_s, sig_r = signs
    a0, a1, b0, b1, _, s1, _, r1 = bounds
    s_max, r_max = slope_max
    ca, cb = weights  # twice the physical weights
    amin, amax = (a0, a1) if sig_a > 0 else (-a1, -a0)
    bmin, bmax = (b0, b1) if sig_b > 0 else (-b1, -b0)

    def reward(first, second):
        # None means only the trivial zero lower bound is available.
        return first * second if first >= 0 and second >= 0 else None

    total = 0
    previous = None
    for k in range(PANELS + 1):
        # First factors have denominator PANELS*SCALE, second twice that.
        t = k * SCALE
        f = 2 * (PANELS * SCALE - t)
        x = amax * PANELS + s_max * k
        y = bmax * PANELS + r_max * k
        dx = ca * (amin * PANELS + sig_s * s1 * k - s1 * PANELS)
        dy = cb * (bmin * PANELS + sig_r * r1 * k - r1 * PANELS)
        endpoint = (t * f, reward(t - x - y, f + dx + dy),
                    reward(t - x, f + dx), reward(t - y, f + dy))
        if previous is not None:
            use = tuple(p is not None and q is not None for p, q in zip(previous, endpoint))
            for side in (previous, endpoint):
                g, w, u, v = (x if on else 0 for x, on in zip(side, use))
                total += min(g + w, u + v)
        previous = endpoint
    return 3 * total // PANELS**3


def certify(signs, bounds):
    """Return a certification method for this closed box, or None to subdivide."""
    sig_a, sig_b, sig_s, sig_r = signs
    a0, a1, b0, b1, s0, s1, r0, r1 = bounds
    if s0 + r0 > SCALE // 4 or b0 > a1:
        return "outside"
    if a1 + b1 + s1 + r1 <= SCALE // 128:
        return "origin"
    # Tighten by |s|+|r| <= 1/4 and |b| <= |a|.
    s1, r1 = min(s1, SCALE // 4 - r0), min(r1, SCALE // 4 - s0)
    b1, a0 = min(b1, a1), max(a0, b0)
    ca, cb = 2 - sig_a, 2 - sig_b
    slo, shi = (s0, s1) if sig_s > 0 else (-s1, -s0)
    rlo, rhi = (r0, r1) if sig_r > 0 else (-r1, -r0)
    na, nb = (1 - sig_s) * ca * s0, (1 - sig_r) * cb * r0
    d0, d1 = SCALE - shi - rhi, SCALE - slo - rlo
    h0 = 2 * SCALE - ca * shi - cb * rhi
    h1 = 2 * SCALE - ca * slo - cb * rlo
    k0 = (a0 + b0) * SCALE
    k1 = (a1 + b1) * SCALE
    if sig_a != sig_b:
        k0 = (SCALE - 2 * rhi) * a0 + (SCALE - 2 * shi) * b0
        k1 = (SCALE - 2 * rlo) * a1 + (SCALE - 2 * slo) * b1
    ac = cap_upper(SCALE - shi, SCALE - slo, 2*SCALE - ca*shi, 2*SCALE - ca*slo,
                   na, a0 * SCALE, a1 * SCALE, 2*SCALE - ca*s1)
    hb = cap_upper(SCALE - rhi, SCALE - rlo, 2*SCALE - cb*rhi, 2*SCALE - cb*rlo,
                   nb, b0 * SCALE, b1 * SCALE, 2*SCALE - cb*r1)
    ab = cap_upper(d0, d1, h0, h1, na + nb, k0, k1, 2*SCALE - ca*s1 - cb*r1)
    if ab > UNIT:
        return None
    contacts = ca * s1**2 + cb * r1**2
    excess = contacts + ac + hb + 2 * ab - 2 * UNIT
    if excess <= 0:
        return "caps"
    # First lower bound for overlap uses the integrated linear part.
    m, s = a1 + b1, s1 + r1
    linear = (3*m + ((2+ca) if sig_s > 0 else 5*ca-2) * s1
              + ((2+cb) if sig_r > 0 else 5*cb-2) * r1)
    if excess <= 2 * UNIT - linear * SCALE - 18 * (m + s)**2:
        return "linear"
    tightened = a0, a1, b0, b1, s0, s1, r0, r1
    if excess <= overlap_lower(signs, tightened, (shi, rhi), (ca, cb)):
        return "chords"
    return None


def run():
    counts = Counter()
    for signs in product((-1, 1), repeat=4):
        stack = [(0, SCALE, 0, SCALE, 0, SCALE//4, 0, SCALE//4)]
        while stack:
            box = stack.pop()
            case = certify(signs, box)
            if case:
                counts[case] += 1
                continue
            i = max((0, 2, 4, 6), key=lambda j: (box[j+1] - box[j]) * (1 if j < 4 else 2))
            mid = (box[i] + box[i+1]) // 2
            if not box[i] < mid < box[i+1]:
                raise ArithmeticError(f"Unresolved box {signs} {box}")
            stack.append(box[:i+1] + (mid,) + box[i+2:])
            stack.append(box[:i] + (mid,) + box[i+1:])
    print(f"PASS {sum(counts.values())} leaves across 16 orthants")
    for case, count in sorted(counts.items()):
        print(case, count)


if __name__ == "__main__":
    run()
