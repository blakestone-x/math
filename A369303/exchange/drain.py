"""When all remaining non-A entries up to an endpoint are on B."""
from engine import Phase, State, NotUnique, rebuild


def drain(g, st, x):
    phase = Phase(g, st)
    I, K = phase.I, phase.K
    assert st.x % 10 not in (g.r, g.s)
    end = g.select(2, st.c+1)[0]      # first unconsumed C
    assert x == g.select(1, st.b+1)[0] and x < end
    first, goal, frozen = g.rank(end)
    assert frozen == st.c and st.b < goal
    # Exclude any selector other than r taking an A before end.
    cut = g.cuts(st)[0]
    if first > st.a:
        assert g.first(3, cut+1, end, I-2) == g.width
    const = I + g.select(2, frozen)[1]

    def ones(k, n):
        return g.select(k, n)[1]

    def pending(a, b):
        return const + ones(0, a) + ones(1, b) - a

    lo, hi = st.a, g.rank(g.width)[0]
    assert pending(hi, goal) < 0
    while lo < hi:
        m = (lo+hi)//2
        if pending(m, goal) > 2:
            lo = m+1
        else:
            hi = m
    limit = lo+goal+frozen-K-1
    assert limit+K < min(g.rank(g.width))

    def at(T):
        l, r = st.a, st.a+T-st.t
        for j in range(T-64, T, 2):
            bmin = max(st.b, K+j-frozen-r)
            bmax = min(goal, K+j-frozen-l)
            assert bmin <= bmax
            l, r = (const+ones(0, l)+ones(1, bmin),
                    const+ones(0, r)+ones(1, bmax))
        if l != r:
            raise NotUnique
        return l, K+T-frozen-l, frozen

    u = st
    if limit > st.t+100:
        for t in range(limit, limit-24, -1):
            try:
                u = rebuild(g, at, t)
            except NotUnique:
                continue
            break
        else:
            raise NotUnique("drain")
        assert u.b < goal
    jumped = u.t-st.t
    while u.b < goal:
        when, a, b, c, p, q = u
        if p % 10 == g.r:
            a += 1
            y = g.select(0, a)[0]
        else:
            b += 1
            y = g.select(1, b)[0]
        u = State(when+1, a, b, c, q, y)
    assert u.y < end and first <= u.a
    assert pending(u.a, u.b) == (u.x % 10 == g.r)+(u.y % 10 == g.r)
    assert g.cuts(u)[0] >= u.y
    return u, end, jumped
