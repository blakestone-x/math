#!/usr/bin/env python3
"""Exact supplementary reserve and role diagnostics for 2742, not geometric enumeration."""
from collections import Counter
from itertools import product


def words():
    stats = Counter()
    for k in range(3, 8):
        for typ in product('BPR', repeat=k):
            bare = typ.count('B')
            stars = typ.count('P')
            long = typ.count('R')
            if bare < 2 or not long:
                continue
            t = 2*bare + 3*stars + 5*long
            for mask in range(1 << k):
                occupied = [(mask >> j) & 1 for j in range(k)]
                q = sum(occupied)
                v = k-q
                degree = [occupied[j-1]+occupied[j] for j in range(k)]
                bare_occ = sum(ty=='B' and deg>0 for ty,deg in zip(typ,degree))
                stars_occ = sum(deg for ty,deg in zip(typ,degree) if ty=='P')
                bare_vv = sum(ty=='B' and deg==0 for ty,deg in zip(typ,degree))
                assert bare_vv == bare-bare_occ
                c,e,L = 2*q,3,0
                pop = t+c+e+v
                for nu in sorted({q,max(0,q-1)}):
                    base = t+e-(2*k-stars)-L+c-q+nu+2*v+bare_vv
                    high = pop-base
                    low = pop-(base+2*q-stars_occ)
                    assert high == long+bare_occ+2*q-nu+L and high >= long+q
                    assert low == long+bare_occ+stars_occ-nu+L
                    stats['words'] += 1
                    if 0<q<k:
                        assert long+bare_occ+stars_occ >= q+1
                        untouched = sum(ty=='R' and deg==0 for ty,deg in zip(typ,degree))
                        assert long+bare_occ+stars_occ >= q+1+untouched
                        if low==1 and any(ty=='R' and deg==1 for ty,deg in zip(typ,degree)):
                            assert nu==q
                            assert sum(occupied[j] and not occupied[j-1] for j in range(k))==1
                            assert bare_vv or any(ty=='B' and deg==2 for ty,deg in zip(typ,degree))
                            stats['endpoint_refund'] += 1
                    if q==k and nu==q-1 and low==1:
                        for failed in range(k):
                            ends = {failed,(failed+1)%k}
                            unaffected_bares = [j for j in range(k) if typ[j]=='B' and j not in ends]
                            assert unaffected_bares or (bare==2 and all(typ[j]=='B' for j in ends))
                            stats['damaged_arm'] += 1
    print('reserve words',stats['words'],'one-block endpoint refunds',stats['endpoint_refund'],
          'all-occupied damaged-arm gates',stats['damaged_arm'])


def transfers():
    # Exact per-defect high-sum/low-sum cap, independent of how many other bare blocks exist.
    for empty_incident_bares in range(3):
        assert (3+empty_incident_bares)-2-empty_incident_bares+1 == 2
    for affected in range(3):
        assert 1+affected-int(affected==2) <= 2  # one leg; unselected-shore refund
    assert 1+1+1==3 and 1+1==2 # high/low sole missing arm, before reserve
    assert 2+1-1==2 and 2+2-1==3 # high-sum terminal/interior hidden caps
    # A margin-one obstruction to the *same* endpoint proof with only one bare block.
    # Cycle: true longer path, sole bare, three-vertex star. Only first jump occupied and ν.
    typ='RBP'
    occ=[1,0,0]
    degree=[occ[j-1]+occ[j] for j in range(3)]
    assert degree==[1,1,0]
    assert sum(ty=='R' or (ty=='B' and deg>0) for ty,deg in zip(typ,degree)) \
        +sum(deg for ty,deg in zip(typ,degree) if ty=='P')-1 == 1
    assert not any(ty=='B' and deg!=1 for ty,deg in zip(typ,degree))
    print('local integer expenses and original one-bare payment obstruction checked')
    print('no assertion on geometric realizability of a finite word')


if __name__=='__main__':
    words()
    transfers()
