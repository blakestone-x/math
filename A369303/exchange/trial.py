"""Replay checkpoint 14's restarts. Offsets are relative to E."""
from engine import Grid, Phase, State, dense, swap

# These are (K, initial cutoff) from ../groups/splits.txt.
STARTS = [(388599514, 4989589803), (620095980, 7960958151),
          (595784767, 7740708211), (571628724, 7383767553),
          (559684162, 7209064084), (556941207, 7178742855),
          (556699505, 7175795861), (556697791, 7175768875)]


def run(q, trace=False):
    d = q-1 or 9
    s = 7 if q <= 6 else 5
    g, rev = Grid(d, 8, s), Grid(d, s, 8)
    k, cut = STARTS[q-1]
    st = State(0, k, 0, 0, -2, -1)
    assert g.cuts(st) == (cut, -1, -1)
    jumps = literal = flips = merged = direct = 0
    while True:
        z = Phase(g, st)
        st, typ, x = z.go()
        jumps += z.jumps
        literal += z.literal
        if typ == 'contact':
            assert q == 8
            print('q 8 explicit exchanges', direct, 'inside common runs', flips-direct,
                  'total', flips)
            print('  jumps', jumps, 'individual choices through contact', literal,
                  'inside common runs', merged)
            print('  before first contact', st, 'priority', g.r, 'cuts', g.cuts(st))
            print('  contact step', st.t+1, 'request', 10*(st.x % 10)+d,
                  'offset', x)
            return g, st, x
        old_leading = g.cuts(st)[0]
        st = swap(g, rev, st, x)
        g, rev = rev, g
        if not direct:
            assert g.r == s and f'8{d}' in str(x)
            print('q', q, 'exchange', st.t, 'priority', g.r,
                  'old leading', old_leading, 'last two', *st[-2:], 'tape cuts', *g.cuts(st))
            if q < 8:
                assert max(g.cuts(st)) < 10**13
                return st.t
        direct += 1
        flips += 1
        old = st.t
        g, rev, st, switches, length = dense(g, rev, st)
        if trace:
            print('  event', direct, old, x, 'shared steps', length, 'flips', switches)
        flips += switches
        merged += length
        literal += length
        assert st.a+st.b+st.c == st.t+k


def continue_eighth(g, st, x):
    from drain import drain
    from common import common
    rev = Grid(g.d, g.s, g.r)
    k = STARTS[7][0]
    batches = jumps = literal = 0
    while True:
        u, end, jumped = drain(g, st, x)
        batches += 1
        jumps += jumped > 0
        literal += u.t-st.t-jumped
        assert sum(u[1:4]) == k+u.t
        extra = u.a - g.rank(end)[0]
        assert extra == k+u.t-end
        print('batch', batches, 'leader', g.r, 'start', st.t+1, 'end', u.t,
              'full below', end, 'extra', extra, 'high', g.cuts(u)[0],
              'last two', *u[-2:])
        if end == 88*10**11:
            assert max(g.cuts(u)) < 10**13
            print('  after last batch', u, 'cuts', g.cuts(u))
            print('  starting at first contact, jumps', jumps, 'individual choices', literal)
            return u
        st = u
        while True:
            phase = Phase(g, st)
            st, typ, x = phase.go()
            jumps += phase.jumps
            literal += phase.literal
            if typ == 'contact':
                literal -= 1   # the first output of the next batch
                break
            st = swap(g, rev, st, x)
            g, rev, st, advance, length = common(rev, g, st)
            jumps += advance > 0
            literal += length
            assert sum(st[1:4]) == k+st.t


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    total = sum(run(q) for q in range(1, 8))
    g, st, x = run(8)
    u = continue_eighth(g, st, x)
    print('sum of additional outputs', total+u.t)
