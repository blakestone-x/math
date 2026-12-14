#!/usr/bin/env python3
"""Supplementary exact fixture and occupied-word checks for theorem 2730."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product


def double_angle(x):
    return (1 - x*x)/(1 + x*x), 2*x/(1 + x*x)


def add_angles(a, b):
    c, s = a
    e, f = b
    return c*e - s*f, s*e + c*f


def d2(x, y):
    return sum((u-v)**2 for u, v in zip(x, y))


def fixture():
    # Coordinates divided by the true D. Every subsequent squared length is rational.
    ca, sa = double_angle(F(3, 50))
    ct, st = add_angles((ca, sa), double_angle(F(2, 15)))
    xy = {
        'O': (F(0), F(0)), 'M': (F(0), F(1)),
        'A': (sa, ca), 'B': (-sa, ca),
        'L': (sa-st, ca-ct), 'R': (st-sa, ca-ct),
    }
    D2 = 1 / d2(xy['L'], xy['M'])
    edge = {''.join(sorted((u, v))): D2*d2(xy[u], xy[v])
            for u, v in combinations(xy, 2)}
    d_sq = edge['BL']
    assert edge['AR'] == d_sq
    assert {e for e, x in edge.items() if x == D2} == set('AO BO MO AL BR'.split())
    assert {e for e, x in edge.items() if x == 1} == set('LM MR'.split())
    assert {e for e, x in edge.items() if x == d_sq} == {'AR', 'BL'}
    assert all(x < d_sq or x in (d_sq, 1, D2) for x in edge.values())
    m_sq = min(edge.values())
    p, delta = D2-1, 1-d_sq
    assert 0 < 2*p/3 < delta < p
    assert D2 <= F(4, 3) and d_sq > F(2, 3)
    assert 4-D2-d_sq > 0 and (4-D2-d_sq)**2 > 4*D2*d_sq
    assert (delta+m_sq)**2 < 3*m_sq
    assert p <= m_sq or (p-m_sq)**2 < 3*m_sq
    levels = sorted(set(edge.values()) - {D2})
    assert len(levels) == 6 and all(v < 4*u for u, v in zip(levels, levels[1:]))
    assert 0 < ca < 1 and sa > 0  # M lies strictly between A and B on their short arc
    print('rational six-site fixture: five D, two original units, two owner d, four lows below d')
    print('both hidden-owner pairs genuine; strict low sum, low ratio, weak minimum and factor-two palette')


def word_checks():
    stats = Counter()
    for k in range(3, 9):
        for ba, bb in combinations(range(1, k), 2):
            others = tuple(j for j in range(1, k) if j not in (ba, bb))
            for longbits in product((0, 1), repeat=len(others)):
                for hidden in ('star', 'interior', 'terminal'):
                    types = ['P']*k
                    types[0] = 'S' if hidden == 'star' else 'P'
                    types[ba] = types[bb] = 'B'
                    for j, longflag in zip(others, longbits):
                        types[j] = 'P' if longflag else 'S'
                    if 'P' not in types:
                        continue  # separately dispatched star case
                    for mask in range(1 << k):
                        # Edge j connects components j and j+1. O terminus is edge k-1.
                        occ = [(mask >> j) & 1 for j in range(k)]
                        q = sum(occ)
                        deg = [occ[j-1]+occ[j] for j in range(k)]
                        O_occ, other_occ = occ[-1], occ[0]
                        if any(deg[j] != 2 and ty == 'P' for j, ty in enumerate(types)
                               if j != 0 or hidden != 'terminal'):
                            continue
                        if hidden == 'terminal' and not other_occ:
                            continue
                        bare_occ = sum(deg[b] > 0 for b in (ba, bb))
                        path_total = types.count('P')
                        star_inc = sum(d for d, s in zip(deg, types) if s == 'S')
                        assert q in (0, k) or path_total+bare_occ+star_inc >= q+1
                        for nu in sorted(set((q, max(0, q-1)))):
                            # Fewer nu only increases the available reserve.
                            reserve = path_total+bare_occ+star_inc-nu
                            bare_zero = any(not deg[b] for b in (ba, bb))
                            bare_double_nu = nu == q and any(deg[b] == 2 for b in (ba, bb))
                            if q == k and reserve == 0:
                                assert bare_double_nu
                                reserve += 2
                                stats['zero_all_occupied'] += 1
                            if hidden == 'star':
                                required = 1
                            elif hidden == 'interior':
                                reserve += 1   # shared actual M-unit support at the retained flanks
                                required = 1
                            else:
                                required = 2
                                reserve += O_occ
                                if reserve < required:
                                    assert not O_occ and other_occ and 0 < q < k
                                    assert bare_zero or bare_double_nu
                                    reserve += 1
                                    stats['terminal_block_refund'] += 1
                            assert reserve >= required, (k, types, occ, nu, hidden, reserve, required)
                            stats['checked'] += 1
    print('occupied words', stats['checked'],
          'all-occupied double-nu', stats['zero_all_occupied'],
          'terminal block refund', stats['terminal_block_refund'])
    print('outside scope: beta>=3, multiple defects, unrestricted n21')


if __name__ == '__main__':
    fixture()
    word_checks()
