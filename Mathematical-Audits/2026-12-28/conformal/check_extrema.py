"""Exact tests for extrema.md using the standard library. Run without -O."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement as multisets
from math import comb


def scaled(x, indices, target):
    """Reduce the specified entries proportionally to the given total."""
    total = sum(x[i] for i in indices)
    assert 0 <= target <= total
    return tuple(Q(v*target, total) if i in indices and total else v
                 for i, v in enumerate(x))


def through(states, d, jumps=False):
    """Return H. Interpolate successive state vectors linearly or by jumps."""
    N = len(states[0])
    assert min(states[0]) >= 0 and states[-1] == (0,)*N
    assert all(len(row) == N for row in states)
    for left, right in zip(states, states[1:]):
        assert all(x >= y for x,y in zip(left,right))
        if jumps:
            assert sum(x != y for x,y in zip(left,right)) <= 1
    result = Q(0)
    for i in range(N):
        prev = None
        for state in states:
            others = sum(state)-state[i]
            if others <= d:
                if jumps or prev is None:
                    result += state[i]
                else:
                    before = sum(prev)-prev[i]
                    u = Q(before-d, before-others)
                    assert 0 < u <= 1
                    result += (1-u)*prev[i] + u*state[i]
                break
            prev = state
        else:
            raise AssertionError("no crossing")
    return result


def endpoints(x, d):
    S = sum(x)
    fixed = {i for i,v in enumerate(x) if S-v <= d}
    F = sum(x[i] for i in fixed)
    return max(F, min(S,d)), min(S,d+max(x)), fixed, F


def construct(x, d, eps):
    bottom, top, fixed, F = endpoints(x,d)
    zero = (0,)*len(x)
    indices = set(range(len(x)))
    j = x.index(max(x))
    y = scaled(x, indices-{j}, min(sum(x)-x[j], d))
    z = scaled(y, {j}, 0)
    assert through([x,y,z,zero],d) == top
    free = indices-fixed
    if not free or F >= d:
        path = [x,scaled(x,free,0),zero]
    else:
        j = max(free, key=x.__getitem__)
        q = d-F
        others = free-{j}
        delta = min(eps, Q(sum(x[i] for i in others)-q,2))
        assert delta > 0
        y = scaled(x,others,q+delta)
        z = scaled(y,{j},0)
        path = [x,y,z,scaled(z,others,0),zero]
    assert bottom <= through(path,d) <= bottom + eps


def conditional():
    B = 3
    count = 0
    for N in range(2,6):
        for x in multisets(range(B+1),N):
            for twice_d in range(2*(N-1)*B):
                for eps in (Q(1,8), Q(1,1000)):
                    construct(x, Q(twice_d,2), eps)
                    count += 1
    print(count, 'fixed-start pairs of constructions')


def examples():
    # All checks are on active coordinates only. Inactive ones vanish.
    count = 0
    for N in range(2,10):
        for quarter_d in range(4*(N-1)):
            d = Q(quarter_d,4)
            m = int(d)+1
            delta = d-(m-1)
            for k in range(1,N+1):
                one, zero = (1,)*k, (0,)*k
                beta = d/m + Q(1,100*m)
                fade = [(0,)*j+(beta,)*(k-j) for j in range(k+1)]
                expected = k if k <= m else m*beta
                assert through([one]+fade,d) == expected
                steps = [(0,)*j+(1,)*(k-j) for j in range(k+1)]
                assert through(steps,d,jumps=True) == min(k,m)
                assert through(steps,d) == min(k,m)
                if k <= m+1:
                    split = [(delta,)*j+(1,)*(k-j) for j in range(k+1)]
                    tail = [(0,)*j+(delta,)*(k-j) for j in range(1,k+1)]
                    for jumping in (True,False):
                        assert through(split+tail,d,jumping) == min(k,d+1)
                count += 1
    # At d=0.9 and p=1/2, the smooth linear paths beat the binary ranks.
    mean = sum(comb(3,k)*through([(1,)*k,(0,)*k],Q(9,10))
               for k in range(1,4))/8
    assert mean == Q(39,32) > Q(7,8)
    print(count, 'active-count cases and one strict rank comparison')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O so assertions are enabled.')
    conditional()
    examples()
    print('PASS')
