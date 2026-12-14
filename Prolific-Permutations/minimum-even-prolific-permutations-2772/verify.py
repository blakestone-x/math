"""Finite diagnostics for the analytic square-to-torus proof. Python 3.10+, assertions on."""
from itertools import permutations
from math import factorial

if not __debug__:
    raise RuntimeError("run without -O")


def direct(t):
    # All ordinary plots by positions, no corner, symmetry, or periodic filter.
    n = 2*t*t - 1
    cap = (1 << (n+1))-2
    ok = [[sum(1 << y for y in range(1, n+1) if abs(x-y)+d >= 2*t)
           for x in range(n+1)] for d in range(1, 2*t)]

    def extend(word, used):
        free = cap ^ used
        if not free:
            yield word
            return
        for i, x in enumerate(word[-1:1-2*t:-1]):
            free &= ok[i][x]
            if not free:
                return
        while free:
            bit = free & -free
            free -= bit
            yield from extend(word + (bit.bit_length()-1,), used | bit)

    return set(extend((), 0))


def strips(t):
    N = 2*t*t
    for tail in permutations(range(1, t)):
        pi = (0,) + tail
        for sign in (1, -1):
            yield tuple(sign*(i+2*t*pi[i % t]) % N for i in range(1, N))


def torus(plot, r):
    a = (0,) + plot
    N = len(a)
    assert sorted(a) == list(range(N))
    for i, p in enumerate(a):
        for delta in range(1, r):
            dy = abs(a[(i+delta) % N]-p)
            if min(dy, N-dy)+delta < r:
                return False
    return True


def reverse_axes(plot):
    inv = [None]*len(plot)
    for i, y in enumerate(plot, 1):
        inv[y-1] = i
    return tuple(inv)


def mask(a, b):
    # Unit microintervals in [a,b], in scaled coordinates.
    return ((1 << (b-a))-1) << a


def corners(plot, t):
    N = len(plot)+1
    out = set()
    for sx in (1, -1):
        for sy in (1, -1):
            pts = {(sx*i % N, sy*j % N) for i, j in enumerate(plot, 1)}
            assert min(x+y for x, y in pts) == 2*t
            inside = {(x,y) for x,y in pts if max(x,y) < 2*t}
            if (t,t) in pts:
                assert inside == {(t,t)}
                out.add(0)
            else:
                a, = [x-t for x,y in inside if x > t and y < t]
                assert 0 < a < t
                assert inside == {(t+a,t-a), (a,2*t-a)}
                out.add(a)
    return out


def sections(plot, t, scale=4):
    # Exact vertical slices at all quarter-steps, including integer contacts.
    N = len(plot)+1
    W, T = N*scale, t*scale
    full = mask(0, W)
    central = mask(T, W-T)
    low = [mask(0, h) for h in range(T+1)]
    high = [mask(W-h, W) for h in range(T+1)]
    for x in range(W+1):
        holes = full
        lo, hi, length = 0, 0, 0
        events = [0, 0]
        for i in range(max(1, (x-T)//scale), min(N, (x+T)//scale+1)):
            h = T-abs(x-i*scale)
            if h <= 0:
                continue
            a, b = plot[i-1]*scale-h, plot[i-1]*scale+h
            if x % scale == 0:
                events[0] += int(a <= 0) + int(b > W)
                events[1] += int(a < 0) + int(b >= W)
            lo += max(0, -a)
            hi += max(0, b-W)
            covered = mask(max(0,a), min(W,b))
            assert holes & covered == covered
            holes ^= covered
            length += 2*h
        s = min(x, W-x)
        if x % scale == 0:
            assert events == [int(s >= T)]*2
        if s >= T:
            assert length == W and not (lo and hi)
            assert holes == low[hi] | high[lo]
            # Test the cumulative equality literally at every quarter-depth.
            for u in range(T+1):
                assert (holes & (low[u] | high[u])).bit_count() == min(u, lo+hi)
        else:
            assert lo == hi == 0
            assert holes & ~central == low[T-s] | high[T-s]
            assert (holes & central).bit_count() == 2*sum(
                max(0, b*scale-s) for b in range(1,t))
    return W+1


def main():
    total = 0
    for t in range(2, 8):
        family = set(strips(t))
        assert len(family) == 2*factorial(t-1)
        assert all(torus(p, 2*t) for p in family)
        total += len(family)
        if t <= 4:
            assert direct(t) == family
            print("linear exhaustive: t =", t, "count =", len(family))
    print("strip families t = 2..7: toric and distinct =", total)
    samples, lines = 0, 0
    for t in range(2, 7):
        corner_types = set()
        for p in strips(t):
            samples += 1
            corner_types.update(corners(p,t))
            lines += sections(p,t)
            lines += sections(reverse_axes(p),t)
        assert corner_types == set(range(t))
    print("boundary: t = 2..6 all corner splits; plots =", samples, "slices =", lines)
    longer = (1,4,7,2,5,8,3,6)
    assert min(j-i+abs(longer[i]-longer[j]) for j in range(8)
               for i in range(j)) == 4
    assert not torus(longer,4)
    print("longer control: n = 8, ordinary breadth 4, origin fails; PASS")


if __name__ == "__main__":
    main()
