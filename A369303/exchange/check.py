"""Short independent diagnostics. Decimal strings and literal ordered lists only."""
from itertools import permutations
from bisect import bisect_left
from engine import Grid, Phase, State, NotUnique, swap


def summary(words):
    z = lo = peak = interval = 0
    for u in words:
        z += u
        lo = min(lo, z)
        peak = max(peak, z)
        interval = max(interval, z-lo)
    return z, peak, z-lo, interval


def scores():
    count = 0
    for d, r, s in permutations(range(1, 10), 3):
        g = Grid(d, r, s, 3)
        for prefix in ('0', str(r), str(s), f'{r}{d}', f'{s}{d}', f'{r}{d}{s}{d}'):
            a, b, sn, no, rn = [], [], [], [], []
            for i in range(100):
                text = prefix+str(i).zfill(2)
                a.append(int(f'{r}{d}' in text))
                b.append(int(f'{s}{d}' in text and not a[-1]))
                sn.append(int(i % 10 == s))
                no.append(int(sn[-1] and not a[-1]))
                rn.append(int(i % 10 == r))
            h = f'{r}{d}' in prefix, f'{s}{d}' in prefix, int(prefix[-1])
            for k, (u, v) in enumerate(((a, b), (b, sn), (b, no), (a, rn))):
                assert g.stats(2, h, k) == summary(p-q for p, q in zip(u, v))
                count += 1
        g.stats.cache_clear()
        g.children.cache_clear()
    print('literal total / prefix / suffix / interval summaries', count)


def positions(d, r, s, stop):
    tapes = [[], [], []]
    pairs = [[], []]
    for i in range(stop):
        text = str(i)
        a = f'{r}{d}' in text
        b = f'{s}{d}' in text
        if a:
            pairs[0].append(i)
        if b:
            pairs[1].append(i)
        tapes[0 if a else 1 if b else 2].append(i)
    return tapes, pairs


def small_trials():
    tested = exchanges = contacts = singletons = barriers = ranks = 0
    for d, r, s in [(7, 8, 5), (9, 8, 7), (1, 8, 7), (6, 8, 5),
                    (7, 5, 8), (4, 1, 2), (2, 9, 1), (5, 7, 6)]:
        g, rev = Grid(d, r, s, 8), Grid(d, s, r, 8)
        tapes, pairs = positions(d, r, s, 100000)
        for pos in range(0, 20000, 113):
            indices = tuple(bisect_left(w, pos) for w in tapes)
            assert g.rank(pos) == indices
            for k, (w, i) in enumerate(zip(tapes, indices)):
                x, u, v = g.select(k, i)
                assert x == (w[i-1] if i else -1)
                assert (u, v) == tuple(sum(a % 10 == b for a in w[:i])
                                      for b in (r, s))
                ranks += 1
        for initial in (0, 1, 4, 9, 24, 49, 75, 123, 200):
            start = 10*s+d if not initial else 0
            initial = max(initial, bisect_left(pairs[0], start)+1)
            used = set(range(start)) | set(pairs[0][:initial])
            ix = [initial, 0]
            low = 0
            st = State(0, initial, 0, bisect_left(tapes[2], start), -2, -1)
            phase = Phase(g, st)
            states = [st]
            hit = pairs[0][initial-1]
            for _ in range(20000):
                p = st.x % 10
                if p in (r, s):
                    k = int(p == s)
                    while pairs[k][ix[k]] in used:
                        ix[k] += 1
                    y = pairs[k][ix[k]]
                    if p == s and y > hit:
                        event = 'exchange'
                        break
                    if p == r:
                        hit = y
                else:
                    while low in used:
                        low += 1
                    y = low
                    if f'{r}{d}' in str(y) or f'{s}{d}' in str(y):
                        event = 'contact'
                        break
                assert y not in used
                used.add(y)
                st = State(st.t+1, st.a+(p == r), st.b+(p == s),
                           st.c+(p not in (r, s)), st.y, y)
                states.append(st)
            else:
                event = None
            if event is not None:
                assert phase.step(st) == (event, y)
            assert used == set().union(*(set(w[:n]) for w, n in zip(tapes, st[1:4])))
            for u in states[::max(1, len(states)//10)]:
                a, b, c = g.cuts(u)
                if event is not None and max(b, c) <= a:
                    assert phase.barrier(u) <= st.b
                    barriers += 1
                if u.t >= 66:
                    try:
                        v = phase.recover(u.t)
                    except NotUnique:
                        continue
                    assert u == v
                    singletons += 1
            if event == 'exchange':
                v = swap(g, rev, st, y)
                cuts = rev.cuts(v)
                vals = {i for i in range(y+1)
                        if i <= cuts[0] and f'{s}{d}' in str(i)
                        or i <= cuts[1] and f'{r}{d}' in str(i)
                        or i <= cuts[2] and not (f'{s}{d}' in str(i) or f'{r}{d}' in str(i))}
                assert vals == used | {y}
                exchanges += 1
            elif event == 'contact':
                contacts += 1
            tested += 1
    print('rank and select comparisons', ranks)
    print('full occupied sets', tested, 'exchanges', exchanges, 'contacts', contacts)
    print('barriers', barriers, 'isolated endpoints', singletons)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    scores()
    small_trials()
