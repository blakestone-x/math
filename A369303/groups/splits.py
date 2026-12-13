"""First genuine splits after checkpoint 13's clean markers."""
from queues import Decimal, Run


MARKERS = [1969492939597989, 1611412131517181, 2622421232527282,
           3633431323537383, 4644541424347484, 5655451525357585,
           6766461626365686, 7677471727375787]


def drain(run, width, st):
    """Find the first time both initial tapes are exhausted.

    After the first split, while the ordinary tape still has old values,
    every non-8 request takes one of them. Only 8 can go forward.
    """
    target = width - st.m
    lo, hi = st.t, width + 10**11
    assert hi - run.at(hi).m >= target
    while lo < hi:
        mid = (lo + hi) // 2
        if mid - run.at(mid).m < target:
            lo = mid + 1
        else:
            hi = mid
    v = run.at(lo)
    assert v.t - v.m == target and v.b == run.x0 + width - 1
    return v


def main():
    total = 0
    for q, f in enumerate(MARKERS, 1):
        d = q - 1 or 9
        B = q * 10**31
        x0 = B - 10**28 + (f+1)*10**12
        end = (x0 // 10**14 + 1)*10**14
        width = end - x0
        def missing(x):
            p = str(x // 10**14)
            assert int(p[0]) == d
            return [i for i in range(1,10) if f'{i}{d}' not in p]
        assert missing(x0) == [8]
        assert missing(end) == ([7,8] if q <= 6 else [5,8])
        run = Run(Decimal(d, 8), x0, x0-2, x0-1)
        st = run.split(width)
        lo, hi = run.cuts(st)
        assert run.tape(1,st.m+1) == end + 80 + d
        assert st.t < width and st.a % 10 == 8
        print(f'q {q} d {d} width {width} steps {st.t} remaining {width-st.t}')
        print(f'  match count {st.m} steals {st.c-run.initial.c} cuts from start {lo-x0} {hi-x0}')
        print(f'  last two from start {st.a-x0} {st.b-x0} next request {10*(st.a%10)+d}')
        print(f'  endpoint reset {run.last_reset} inspected tens {run.tens} jumps {run.jumps} literal {run.literal}')
        v = drain(run, width, st)
        lo, hi = run.cuts(v)
        assert (v.a, v.b) == (end-2, end-1)
        assert lo == end-1 and end <= hi < end + 10**14
        assert v.c == st.c
        assert run.hits(hi+1-x0) - st.m == v.t-width
        print(f'  drained time {v.t} used beyond end {v.t-width} match cut from end {hi-end}')
        print(f'  last two from end {v.a-end} {v.b-end} missing pairs {missing(end)}')
        print(f'  drain reset {run.last_reset} inspected tens {run.tens} jumps {run.jumps} literal {run.literal}')
        total += v.t
    print('total greedy outputs through drains', total)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    main()
