"""Exact finite certificates for two exceptional requests, Python 3.10+.

The two pairs are r d and s d. Type r has the leading cutoff. On each
phase, tapes A,B,C are 'hits r', 'hits s but not r', 'neither'. Coordinates
are offsets from E. Ranks use positions strictly below a limit and select
uses one-based indices. All extremal scores allow the empty interval.
"""
from functools import cache, lru_cache
from typing import NamedTuple


def add(*vectors):
    return tuple(map(sum, zip(*vectors)))


def join(left, right):
    a, p, s, h = left
    b, q, t, j = right
    return a+b, max(p, a+q), max(t, s+b), max(h, j, s+q)


def leaf(z):
    return (z,) + (max(0, z),)*3


class Grid:
    def __init__(self, d, r, s, n=14):
        assert len({d, r, s}) == 3 and min(d, r, s) >= 1 and max(d, r, s) <= 9
        self.d, self.r, self.s, self.n = d, r, s, n
        self.init = (False, False, 0)
        self.width = 10**n

    @cache
    def children(self, h):
        a, b, p = h
        return tuple((a or (p == self.r and i == self.d),
                      b or (p == self.s and i == self.d), i) for i in range(10))

    @cache
    def block(self, j, h):
        # For each tape, return length, count ending r, count ending s.
        if not j:
            a, b, p = h
            k = 0 if a else 1 if b else 2
            return tuple((1, int(p == self.r), int(p == self.s))
                         if i == k else (0, 0, 0) for i in range(3))
        pieces = [self.block(j-1, u) for u in self.children(h)]
        return tuple(add(*v) for v in zip(*pieces))

    @cache
    def stats(self, j, h, k):
        # P = A-B, Q = B-ends_s, R = B-ends_s_outside_A, D = A-ends_r.
        if not j:
            a, b, p = h
            beta = int(b and not a)
            if k == 3:
                return leaf(a - int(p == self.r))
            if k == 0:
                return leaf(a - beta)
            return leaf(beta - int(p == self.s and (k == 1 or not a)))
        z = leaf(0)
        for u in self.children(h):
            z = join(z, self.stats(j-1, u, k))
        return z

    def first(self, k, left, right, level):
        """Least x in [left,right) with global prefix score through x-1 >= level."""
        def search(j, h, x, g):
            w = 10**j
            if x+w <= left or x >= right or self.stats(j, h, k)[1] < g:
                return None
            if not j:
                return x if g <= 0 else None
            for v in self.children(h):
                y = search(j-1, v, x, g)
                if y is not None:
                    return y
                g -= self.stats(j-1, v, k)[0]
                x += w//10
            return None
        z = search(self.n, self.init, 0, level)
        return z if z is not None else self.width

    @lru_cache(maxsize=20000)
    def rank(self, x):
        """Lengths of A, B, C cut to [0,x)."""
        if x == self.width:
            return tuple(z[0] for z in self.block(self.n, self.init))
        assert 0 <= x < self.width
        h = self.init
        ranks = [0, 0, 0]
        for j, c in enumerate(str(x).zfill(self.n)):
            for v in self.children(h)[:int(c)]:
                w = self.block(self.n-j-1, v)
                for i in range(3):
                    ranks[i] += w[i][0]
            h = self.children(h)[int(c)]
        return tuple(ranks)

    @lru_cache(maxsize=30000)
    def select(self, k, i):
        """Position and counts ending r,s through tape rank i."""
        if i == 0:
            return -1, 0, 0
        assert i > 0
        h = self.init
        pos = u = v = 0
        for j in reversed(range(self.n)):
            for a, q in enumerate(self.children(h)):
                length, x, y = self.block(j, q)[k]
                if i <= length:
                    pos = 10*pos + a
                    h = q
                    break
                i -= length
                u += x
                v += y
            else:
                raise AssertionError("outside grid")
        return pos, u+(pos % 10 == self.r), v+(pos % 10 == self.s)

    def totals(self, counts):
        return add(*(self.select(i, l)[1:] for i, l in enumerate(counts)))

    def cuts(self, st):
        return tuple(self.select(i, l)[0] for i, l in enumerate(st[1:4]))

    def available(self, x, k):
        txt = str(x)
        a = f'{self.r}{self.d}' in txt
        b = f'{self.s}{self.d}' in txt
        return k == (0 if a else 1 if b else 2)


class State(NamedTuple):
    t: int
    a: int
    b: int
    c: int
    x: int                 # previous two offsets
    y: int


class NotUnique(Exception):
    """Fail closed if the interval iteration did not isolate a count."""


def rebuild(g, at, t):
    u, v, w = [at(T) for T in (t-2, t-1, t)]
    def out(p, q):
        diff = tuple(y-x for x, y in zip(p, q))
        assert sorted(diff) == [0, 0, 1]
        k = diff.index(1)
        return g.select(k, q[k])[0]
    return State(t, *w, out(u, v), out(v, w))


class Phase:
    """Continuation until an exchange or an ordinary choice of either match."""
    def __init__(self, g, st):
        self.g, self.st = g, st
        t, a, b, c, x, y = st
        u, v = g.totals((a, b, c))
        self.I = a + (x % 10 == g.r) + (y % 10 == g.r) - u
        self.J = b + (x % 10 == g.s) + (y % 10 == g.s) - v
        self.k = self.I - self.J
        self.K = a+b+c-t
        self.literal = self.jumps = 0

    def barrier(self, st):
        g = self.g
        A, B, C = g.cuts(st)
        assert A >= B and A >= C
        p = g.first(0, A+1, g.width, self.k-5)
        q = g.first(1, A+1, g.width, self.J-2)
        r = g.first(2, max(B, C)+1, A+1, self.J+g.select(0, st.a)[2]-2)
        return g.rank(min(p, q, r))[1]

    def target(self, b):
        """A strict lower bound on the time when rank b is reached."""
        g = self.g
        a = b+self.k+5
        needed = b-self.J-g.select(0, a)[2]-g.select(1, b)[2]
        lo, hi = 0, g.rank(g.width)[2]
        while lo < hi:
            mid = (lo+hi)//2
            if g.select(2, mid)[2] >= needed:
                hi = mid
            else:
                lo = mid+1
        return 2*b+self.k-5+lo-self.K-1

    def recover(self, t):
        g = self.g
        assert t >= self.st.t + 66
        def at(T):
            a, b, c = self.st[1:4]
            a, b = (a, a+T-self.st.t), (b, b+T-self.st.t)
            for j in range(T-64, T, 2):
                low = max(c, self.K+j-a[1]-b[1])
                high = self.K+j-a[0]-b[0]
                assert low <= high
                mins = g.totals((a[0], b[0], low))
                maxs = g.totals((a[1], b[1], high))
                a = self.I+mins[0], self.I+maxs[0]
                b = self.J+mins[1], self.J+maxs[1]
            if a[0] != a[1] or b[0] != b[1]:
                raise NotUnique
            return a[0], b[0], self.K+T-a[0]-b[0]
        return rebuild(g, at, t)

    def step(self, st):
        g = self.g
        t, a, b, c, x, y = st
        A = g.select(0, a+1)[0]
        B = g.select(1, b+1)[0]
        C = g.select(2, c+1)[0]
        if x % 10 == g.r:
            z = A
            a += 1
        elif x % 10 == g.s:
            cut = g.select(0, a)[0]
            if B > cut:
                # All smaller s matches were used. Include shared candidates.
                z = cut+1
                while z < B and f'{g.s}{g.d}' not in str(z):
                    z += 1
                assert z > cut and f'{g.s}{g.d}' in str(z)
                return 'exchange', z
            z = B
            b += 1
        else:
            if C > min(A, B):
                return 'contact', min(A, B)
            z = C
            c += 1
        return None, State(t+1, a, b, c, y, z)

    def go(self):
        st = self.st
        g = self.g
        for _ in range(50):
            b = self.barrier(st)
            if b > st.b:
                t = self.target(b)
                if t > st.t+90:
                    # Enough entries on each disjoint tape for every step.
                    assert t+self.K < min(g.rank(g.width))
                    for w in range(24):
                        try:
                            st = self.recover(t-w)
                        except NotUnique:
                            continue
                        break
                    else:
                        raise NotUnique("no nearby certified endpoint")
                    self.jumps += 1
                    assert st.b < b
            for _ in range(10000):
                typ, z = self.step(st)
                self.literal += 1
                if typ:
                    return st, typ, z
                st = z
                if st.b > b+10:
                    break
        raise RuntimeError("inspection budget exceeded")


def swap(g, rev, st, x):
    """Apply one exchange, rebuilding prefixes with the other priority."""
    a, _, _ = g.cuts(st)
    assert a < x and rev.r == g.s and rev.s == g.r
    aa = rev.rank(x+1)[0]
    bb = rev.rank(a+1)[1]
    assert aa+bb == st.a+st.b+1
    return State(st.t+1, aa, bb, st.c, st.y, x)


def dense(g, rev, st):
    """Replay short common runs, counting every change in cutoff order."""
    a, _, c = g.cuts(st)
    assert c <= a
    if g.rank(a+1)[1] != st.b:
        return g, rev, st, 0, 0
    w = 1
    while all(f'{d}{g.d}' in str((a+1)//w) for d in (g.r, g.s)):
        w *= 10
    w //= 10
    if not w:
        return g, rev, st, 0, 0
    end = ((a+1)//w+1)*w-1
    if end <= a+1:
        return g, rev, st, 0, 0
    pos, last, flips = a, g.r, 0
    t, _, _, count, x, y = st
    while pos < end:
        p = x % 10
        if p in (g.r, g.s):
            pos += 1
            flips += p != last
            last = p
            z = pos
        else:
            count += 1
            c += 1
            for _ in range(100):
                if g.available(c, 2):
                    break
                c += 1
            else:
                c = g.select(2, count)[0]
            assert c <= a
            z = c
        x, y = y, z
        t += 1
    assert g.select(2, count)[0] == c
    if last == g.s:
        g, rev = rev, g
    aa, bb, _ = g.rank(end+1)
    assert aa+bb+count == st.a+st.b+st.c+t-st.t
    return g, rev, State(t, aa, bb, count, x, y), flips, t-st.t
