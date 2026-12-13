"""A369303, one exceptional request in a constant-leading interval.

Only Python 3.10+ is needed. Time is measured in new outputs. Virtual
continuation has two infinite tapes, the rd matches (1) and misses (0).
Do not use the continuation outside the true interval. split() truncates it.
"""
from functools import lru_cache, cache
from typing import NamedTuple


class State(NamedTuple):
    t: int
    m: int                  # matches consumed
    c: int                  # initial pending r's plus ordinary steals
    a: int                  # penultimate output
    b: int                  # most recent output


class Summary(NamedTuple):
    z: int                  # matches minus numbers ending with r
    peak: int               # maximum prefix including the empty prefix
    gate: int               # max nonnegative incoming deficit for a reset, else -1


def join(u, v):
    g = u.gate
    if v.gate >= 0 and u.z + v.gate >= u.peak:
        g = max(g, u.z + v.gate)
    return Summary(u.z + v.z, max(u.peak, u.z + v.peak), g)


def advance(x, summary):
    return max(x, summary.peak) - summary.z


class Decimal:
    """s=2 for a hit in the current prefix, s=1 for last digit r, else 0."""

    def __init__(self, d, r):
        assert 1 <= d <= 9 and 1 <= r <= 9 and d != r
        self.d, self.r = d, r
        self.word = str(r) + str(d)
        self.goto = [[2 if s == 2 or (s == 1 and a == d) else int(a == r)
                      for a in range(10)] for s in range(3)]

    def flag(self, x):
        return 2 if self.word in str(x) else int(x % 10 == self.r)

    @cache
    def block(self, k, s):
        """Summarize 10^k positions. Count every prefix even after a hit."""
        assert k >= 1
        w = Summary(0, 0, -1)
        for a, u in enumerate(self.goto[s]):
            if k == 1:
                z = (u == 2) - (a == self.r)
                term = Summary(z, max(0, z), -1)
            else:
                term = self.block(k - 1, u)
            w = join(w, term)
        return w._replace(gate=4) if k == 1 and s == 2 else w

    @cache
    def visits(self, k, s, x):
        """Number of unpruned tens in an aligned block with no reset."""
        w = self.block(k, s)
        assert x > w.gate
        if x > w.peak + 1:
            return 0
        if k == 1:
            return 1
        total = 0
        for u in self.goto[s]:
            total += self.visits(k - 1, u, x)
            x = advance(x, self.block(k - 1, u))
        return total

    @cache
    def sizes(self, k, s, tape):
        """Length and number of r's on a tape in a node with k free digits."""
        assert k >= 1
        length = 10**k
        count = self.block(k, s).z + length // 10
        # Appending r never completes rd. Only the preceding prefix can hit.
        ones = int(s == 2) if k == 1 else self.sizes(k - 1, s, 1)[0]
        return (count, ones) if tape else (length - count, length // 10 - ones)

    def counts(self, limit):
        """For 0 <= x < limit, return number of hits and of hits ending r."""
        digits = str(limit)
        s = m = h = 0
        for j, b in enumerate(digits):
            k = len(digits) - j - 1
            for a in range(int(b)):
                u = self.goto[s][a]
                n, l = self.sizes(k, u, 1) if k else (u == 2, u == 2 and a == self.r)
                m += n
                h += l
            s = self.goto[s][int(b)]
        return m, h

    @lru_cache(maxsize=50000)
    def select(self, tape, i):
        """Absolute one-based rank i on [0,infinity). Return value and ones through it."""
        assert i >= 1
        k = len(str(i))
        while self.sizes(k, 0, tape)[0] < i:
            k += 1
        ans = s = ones = 0
        for j in range(k - 1, -1, -1):
            for a, u in enumerate(self.goto[s]):
                if j:
                    n, l = self.sizes(j, u, tape)
                else:
                    n = int((u == 2) == bool(tape))
                    l = n * (a == self.r)
                if i <= n:
                    s = u
                    ans = 10 * ans + a
                    break
                i -= n
                ones += l
            else:
                raise AssertionError('rank failure')
        assert i == 1
        return ans, ones + (ans % 10 == self.r)


class Run:
    """Clean start immediately before x0. All types but r are universal."""

    def __init__(self, dec, x0, a, b):
        self.dec, self.x0 = dec, x0
        assert x0 >= 1
        self.r = dec.r
        self.initial = State(0, 0, (a % 10 == self.r) + (b % 10 == self.r), a, b)
        m, h = dec.counts(x0)
        self.base = (x0 - m, m)
        self.ends = ((x0 + 9 - self.r) // 10 - h, h)

    def tape(self, which, i):
        assert i >= 1
        return self.dec.select(which, i + self.base[which])[0]

    def ones(self, which, i):
        if not i:
            return 0
        return self.dec.select(which, i + self.base[which])[1] - self.ends[which]

    def hits(self, t):
        return self.dec.counts(self.x0 + t)[0] - self.base[1]

    def score(self, t):
        return self.hits(t) - (self.x0 + t + 9 - self.r) // 10 + sum(self.ends)

    def step(self, st):
        t, m, c, a, b = st
        req = a % 10 == self.r
        yes = self.tape(1, m + 1)
        if req or yes < (no := self.tape(0, t - m + 1)):
            return State(t + 1, m + 1, c + (not req), b, yes)
        return State(t + 1, m, c, b, no)

    def blocks(self, length):
        """Aligned decomposition of [x0, x0+length), with incoming deficits."""
        pos, end, x = self.x0, self.x0 + length, self.initial.c
        while pos < end:
            k, w = 0, 1
            while pos % (10*w) == 0 and pos + 10*w <= end:
                k += 1
                w *= 10
            s = self.dec.flag(pos // w)
            yield pos, k, s, x
            if k:
                x = advance(x, self.dec.block(k, s))
            else:
                x = max(0, x - (s == 2) + (pos % 10 == self.r))
            pos += w

    def children(self, node):
        pos, k, s, x = node
        assert k > 1
        for u in self.dec.goto[s]:
            yield pos, k - 1, u, x
            x = advance(x, self.dec.block(k - 1, u))
            pos += 10**(k - 1)

    def reset(self, length):
        """Locate the last forced reset. Keep only the blocks following it."""
        tail = list(self.blocks(length))
        while tail:
            j = next((i for i in reversed(range(len(tail)))
                      if tail[i][1] and tail[i][3] <= self.dec.block(*tail[i][1:3]).gate), -1)
            if j < 0:
                break
            node = tail[j]
            pos, k, s, x = node
            tail = tail[j+1:]
            if k > 1:
                tail[:0] = self.children(node)
                continue
            assert s == 2 and x <= 4
            t = pos + 10 - self.x0
            c = self.score(t) + int(self.r in (8, 9))
            return State(t, self.hits(t), c, pos + 8, pos + 9), tail
        return self.initial, tail

    def inspect(self, node):
        """Yield the positions of the unpruned tens and partial leaves."""
        pos, k, s, x = node
        if k == 0:
            yield pos, 1
            return
        w = self.dec.block(k, s)
        assert x > w.gate
        if x > w.peak + 1:
            return
        if k == 1:
            yield pos, 10
            return
        for child in self.children(node):
            yield from self.inspect(child)

    def m_at(self, end, c):
        """Recover a match count from the previous 24 steps without a steal."""
        t = end - 24
        assert t >= 0
        def F(m):
            return m - self.ones(1, m) - self.ones(0, t-m)
        lo, hi = 0, t
        while lo < hi:
            mid = (lo + hi) // 2
            if F(mid) < c - 2:
                lo = mid + 1
            else:
                hi = mid
        m = lo
        assert 0 <= c - F(m) <= 2
        for _ in range(12):
            m, t = m + c - F(m), t + 2
        return m

    def safe(self, st, end):
        assert st.t <= end
        if end - st.t < 26:
            while st.t < end:
                c = st.c
                st = self.step(st)
                assert st.c == c
                self.literal += 1
            return st
        self.jumps += 1
        c = st.c
        l, m, n = [self.m_at(j, c) for j in (end-2, end-1, end)]
        assert m-l in (0, 1) and n-m in (0, 1)
        a = self.tape(m-l, m if m>l else end-1-m)
        b = self.tape(n-m, n if n>m else end-n)
        return State(end, n, c, a, b)

    def at(self, length):
        """Exact virtual state after length outputs."""
        assert length >= 0
        self.jumps = self.literal = self.tens = 0
        st, tail = self.reset(length)
        self.last_reset = st.t
        for node in tail:
            for pos, w in self.inspect(node):
                st = self.safe(st, pos - self.x0)
                self.tens += w == 10
                for _ in range(w):
                    st = self.step(st)
                    self.literal += 1
        st = self.safe(st, length)
        assert st.m >= self.hits(length)
        assert (st.c - st.m + self.ones(1, st.m) + self.ones(0, st.t - st.m)
                == (st.a % 10 == self.r) + (st.b % 10 == self.r))
        return st

    def split(self, length):
        """Longest initial run using only [x0,x0+length)."""
        cap = self.hits(length)
        lo, hi = 0, length
        while lo < hi:
            mid = (lo + hi + 1) // 2
            if self.at(mid).m <= cap:
                lo = mid
            else:
                hi = mid - 1
        st = self.at(lo)
        assert st.m == cap
        if lo < length:
            assert st.a % 10 == self.r and self.step(st).b >= self.x0 + length
        return st

    def cuts(self, st):
        """Last used on each tape. The unused values are the two remaining tails."""
        return tuple(self.tape(w, n) if n else self.x0 - 1
                     for w, n in enumerate((st.t - st.m, st.m)))
