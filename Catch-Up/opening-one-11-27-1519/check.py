"""Supplementary exact finite checks; run with Python 3 and assertions enabled."""
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil


def guards():
    old, new = Q(9, 22), Q(11, 27)
    assert old-new == Q(1, 594) and new/old == Q(242, 243)
    assert Q(23, 48)-Q(43, 90) == Q(1, 720)
    for N in [*range(1, 1000), 560000, 10**6, 10**9]:
        r = ceil(new*N+Q(155, 27))
        assert (r <= N) == (N >= 10)
        x, b = r-1, N-r+1
        assert 0 <= 16*x-11*b-128 < 27
        if N in (9, 10, 560000, 10**6, 10**9):
            print('N', N, '1464', ceil(old*N+6), 'new', r)
    near = far = 0
    for b in [*range(1, 1001), 10000, 100000]:
        x, K = (11*b+143)//16, (b+1)//2
        assert 2*x > b+13 and 3*x >= 2*b+16 and 6*x >= 4*b+27
        assert x-2-(b-1)//2 > 1
        for s in range(b):
            t = x+s
            if t <= 2*x-3:
                a = (t-1)//2
                assert 2 <= a < t-a < x and 2*a > min(b+3, 2*s+6)
                near += 1
            else:
                A, B = t-2*x+5, min(x-1, t-2*K-5)
                assert A >= 3 and B >= max(2*A, A+b-s)
                assert (t-B-1)//2-1 > K and t-A <= 2*x-5
                assert 2*(K+2) > b+3
                assert 8*(t-9) >= 11*b+40
                p = B+1
                if p < x:
                    R = (b-1)//2+3-p
                    assert t-p <= 2*x-3-2*R
                far += 1
    print('terminal arithmetic, near and far:', near, far)


def chains(limit):
    # x=2b+10: only low counters up to b can possibly be used.
    # Enumerate every minimum-cost subset, not just singleton candidates.
    stats = [0]*6
    for b in range(1, limit+1):
        K = (b+1)//2
        costs = [[] for _ in range(b+1)]
        def build(start, total, pick):
            for d in range(start, b-total+1):
                costs[total+d].append(pick | {d})
                build(d+1, total+d, pick | {d})
        build(2, 0, frozenset())

        def walk(t, high, rows, gone):
            q = len(rows)
            stats[0] += 1
            stats[1] = max(stats[1], q)
            assert 45*q <= 11*b+21*K-26
            V = 0
            for M in range(1, 2*b+1):
                V += M not in gone
                assert 21*q+3*M <= 11*b+24*V-2
                stats[2] += 1
            if rows:
                # Check the intermediate counts at j=q, hence at every
                # possible last-large step of every longer chain as well.
                d = rows[-1][2]
                assert 2 <= d <= K and 6*q+d <= 3*b-1
                U = {u for u,w,c in rows}
                W = {w for u,w,c in rows}
                assert len(U | W) == 2*q and max(U) <= b-d
                high_cost = {w for u,w,c in rows if c > d}
                blocks = {w-d for w in high_cost}
                assert blocks <= W
                H = {w for w in high_cost if w <= b-d}
                assert 3*len(H) >= 6*q-2*b-2*d+3
                pos = {c:i for i,(_,_,c) in enumerate(rows)}
                L = set()
                for e in range(2, d):
                    if d+e not in pos:
                        continue
                    h, i = pos[e], pos[d+e]
                    assert h < i < q-1
                    assert rows[h][1] < rows[i][1]-d <= b-d
                    L.add(rows[h][1])
                    stats[3] += 1
                assert len(U | H | L) == q+len(H)+len(L) <= b-d
                stats[4] += bool(H and L)
                stats[5] += bool(blocks & L)
            for w in high:
                for D in range(2, w-t):
                    u = w-D
                    if u not in high:
                        continue
                    valid = [Y for Y in costs[D] if not (gone & Y)]
                    if valid:
                        assert valid == [{D}]
                        walk(u, {v for v in high if v > u and v != w},
                             rows+[(u,w,D)], gone | {D})
                        break
        walk(0, set(range(2,b+1)), [], {1})
    print('chains through b =', limit)
    print('nodes, max depth, depletion tests, e witnesses, both families, low/blocker overlaps:', stats)


@lru_cache(None)
def value(mask, deficit):
    if not mask:
        return -int(deficit > 0)
    best = -1
    bits = mask
    while bits:
        bit = bits & -bits
        bits -= bit
        pick = bit.bit_length()
        child = value(mask ^ bit, abs(deficit-pick))
        best = max(best, child if pick < deficit else -child)
        if best == 1:
            break
    return best


def games(limit):
    counts = [[0]*3, [0]*3]
    for N in range(1, limit+1):
        for r in range(1, N+1):
            if 27*r < 11*N+155:
                continue
            mask = ((1 << N)-1) ^ (1 << (r-1))
            for j, v in enumerate((value(mask,r), value(mask^1,r-1))):
                assert v >= 0
                counts[j][v+1] += 1
    print('minimax through N =', limit, '[after r, after 1 and r] [loss, draw, win]:', counts)


if __name__ == '__main__':
    guards()
    chains(25)
    games(17)
