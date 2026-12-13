"""A common run in which both pairs are guaranteed and ordinary choices lag."""
from engine import Phase, State, NotUnique, dense, rebuild


def common(g, rev, st):
    a, _, c = g.cuts(st)
    assert c <= a
    if g.rank(a+1)[1] != st.b:
        return g, rev, st, 0, 0
    w = 1
    while all(f'{d}{g.d}' in str((a+1)//w) for d in (g.r, g.s)):
        w *= 10
    w //= 10
    end = ((a+1)//w+1)*w-1 if w else a
    if end-a <= 100000:
        g, rev, v, _, literal = dense(g, rev, st)
        return g, rev, v, 0, literal

    phase = Phase(g, st)
    goal = st.a+end-a
    assert g.rank(end+1)[0] == goal
    upper = g.rank(a+1)[2]
    def hits(k, h):
        return sum(g.select(k, h)[1:])

    const = phase.I+phase.J-st.b+hits(1, st.b)
    needed = goal-const-hits(0, goal)
    assert hits(2, upper) > needed+2
    lo, hi = st.c, upper
    while lo < hi:
        mid = (lo+hi)//2
        if hits(2, mid) >= needed:
            hi = mid
        else:
            lo = mid+1
    limit = goal+st.b+lo-phase.K-1
    assert limit > st.t+100

    def at(T):
        l, r = st.a, goal
        for j in range(T-64, T, 2):
            low = max(st.c, phase.K+j-r-st.b)
            high = min(upper, phase.K+j-l-st.b)
            assert low <= high
            l, r = (max(st.a, const+hits(0, l)+hits(2, low)),
                    min(goal, const+hits(0, r)+hits(2, high)))
        if l != r:
            raise NotUnique
        return l, st.b, phase.K+T-st.b-l

    for t in range(limit, limit-24, -1):
        try:
            cur = rebuild(g, at, t)
        except NotUnique:
            continue
        break
    else:
        raise NotUnique("common run")
    assert cur.a < goal
    while cur.a < goal:
        when, i, b, c, x, y = cur
        if x % 10 in (g.r, g.s):
            last = x % 10
            i += 1
            z = g.select(0, i)[0]
        else:
            c += 1
            z = g.select(2, c)[0]
            assert z <= a
        cur = State(when+1, i, b, c, y, z)
    assert cur.y == end
    if last == g.s:
        g, rev = rev, g
        aa, bb, _ = g.rank(end+1)
        cur = cur._replace(a=aa, b=bb)
    print('common block', a+1, end, 'outputs', cur.t-st.t, 'jump', t-st.t)
    return g, rev, cur, t-st.t, cur.t-t
