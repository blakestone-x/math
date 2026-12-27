"""Exact base-two checks for restarting the tests in growing-blocks.md §4."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import prod

# Three split primes at precision one and one inert coordinate mod 3.
# A nonzero signed vector uses an inert multiplier congruent to 1 mod 3
# with ord(1-u)=1, for example (1+3i)/(1-3i). Only real inert digits
# are occupied in this example. A zero change at a split prime uses -1.
P = (13,17,5)
ACTIONS = list(product((-1,0,1),repeat=3))
PAIRS = [(0,1),(0,2),(1,2)]


def remove(x,j):
    return x[:j]+(None,)+x[j+1:]


@lru_cache(None)
def counts(S,j):
    return Counter(remove(x,j) for x in S)


@lru_cache(None)
def step(S,x,j):
    p=P[j//2]
    rows=counts(S,j)
    y=remove(x,j)
    m=(p//rows[y]).bit_length()-1
    child=frozenset(t for t,d in rows.items() if (p//d).bit_length()-1==m)
    return child,y,m


def pair_data(u,j):
    a=u[j//2]*(1 if j%2==0 else -1)
    return a,min(0,a)


def success(u,X,remaining):
    x,y,z=X
    if z[-1] != (y[-1] if any(u) else (2*x[-1]-y[-1])%3):
        return False
    for j in remaining:
        a,_=pair_data(u,j)
        if a<0 and y[j]!=x[j]:
            return False
        if a>=0 and z[j]!=(x[j] if a else (2*x[j]-y[j])%P[j//2]):
            return False
    return True


def good(u,sets,X,j):
    # The common factor p^-2 cancels in the range test.
    p=P[j//2]
    a,b=pair_data(u,j)
    x,y,z=(counts(S,j)[remove(t,j)] for S,t in zip(sets,X))
    data=(x*y,F(p)**a*x*z,F(p)**b*y*z)
    passed=max(data)**2 < p*min(data)**2
    if passed:
        # All three independent pair ratios round to their expected powers.
        for num,den,exponent in [(x,z,b),(y,z,a),(y,x,a-b)]:
            target=F(p)**(2*exponent)
            assert target/p < F(num,den)**2 < target*p
    return passed


def one_error(u,j,M):
    p=P[j//2]
    a,b=pair_data(u,j)
    x,y,z=M
    # a and b are in {-1,0,1} before weighting by log_2 p.
    floors={-1:-p.bit_length(),0:0,1:p.bit_length()-1}
    e,g=z-y-floors[a],z-x-floors[b]
    bottom,middle,top=sorted((0,-e,-g))
    R,U=top-bottom,middle-bottom
    data=(F(1,2**(x+y)),F(p)**a/2**(x+z),F(p)**b/2**(y+z))
    assert min(data)**3*2**(R+U) <= 8*prod(data)
    return (e,g),R


def force_restarts(mask,stats):
    # The side at 5 initially fails. Retesting it after dropping 13 alone
    # still fails. After both 13 and 17 are removed it passes.
    u=(1,1,1)
    X=((0,0,0,0,0,0,1),(1,0,1,0,1,0,0),(0,0,0,0,0,1,0))
    assert set(X)<=mask
    for order in [(0,2),(2,0)]:
        sets=(mask,)*3
        points=X
        remaining=set(range(6))
        for first in order:
            assert success(u,points,remaining)
            assert not good(u,sets,points,4)
            assert not good(u,sets,points,first)
            for j in (first,first^1):
                parts=[step(S,x,j) for S,x in zip(sets,points)]
                sets,points,M=zip(*parts)
                _,R=one_error(u,j,M)
                if j==first:
                    assert 2**(2*(R+4))>=P[j//2]
                remaining.remove(j)
            stats['forced_failed_removals']+=1
        assert success(u,points,remaining)
        assert all(good(u,sets,points,j) for j in remaining)
        stats['restarted_successes']+=1


def residual(mask,order):
    # Distinct (history, tail) pairs. Multiple original points may
    # project to the same tail. Its current mask is fixed by history.
    atoms=set()
    children={}
    for x in mask:
        S=mask
        history=()
        for j in order:
            S,x,m=step(S,x,j)
            history+=(m,)
        assert children.setdefault(history,S)==S
        atoms.add((history,x))
    assert len(atoms)==sum(map(len,children.values()))
    mass=sum(F(len(S),2**sum(h)) for h,S in children.items())
    removed_size=prod(P[j//2] for j in order)
    assert mass*removed_size <= 2**len(order)*len(mask)
    return atoms,children,mass


def verify_order(masks,firsts,stats):
    order=tuple(j for first in firsts for j in (first,first^1))
    remaining=sorted(set(range(6))-set(order))
    atoms,children,masses=zip(*(residual(S,order) for S in masks))
    seen={}
    multiplicity=Counter()
    totals=Counter()
    candidates=defaultdict(set)
    # Allow all histories, even if they never arose from an actual
    # failure. This checks injectivity after discarding the old tests.
    for entries in product(*atoms):
        history,X=zip(*entries)
        sets=tuple(children[i][h] for i,h in enumerate(history))
        for u in ACTIONS:
            if not success(u,X,remaining) or not all(good(u,sets,X,j) for j in remaining):
                continue
            errors=tuple(one_error(u,j,M)[0] for j,M in zip(order,zip(*history)))
            candidates[errors].add((u,history))
            q=prod(P[j//2] for j in remaining if pair_data(u,j)[0]<0)
            T=9 if any(u) else 1
            for i,j in PAIRS:
                key=(errors,i,j,entries[i],entries[j])
                # At fixed finite precision the point omitted by the
                # projection can have multiple residues. The associated
                # lifted input sets are disjoint and their volume is
                # bounded by the mass of this finite pair.
                assert seen.setdefault(key,(u,history))==(u,history)
                scale=T if (i,j)==(1,2) else q
                multiplicity[key]+=1
                assert multiplicity[key]<=scale
                totals[errors,i,j]+=F(1,scale*2**(sum(history[i])+sum(history[j])))
                stats['projection_checks']+=1
            stats['good_residual_triples']+=1
            stats['nonzero_change_after_two']+=(len(firsts)==2 and q>1)
    if not order and masks[0]==masks[1]==masks[2]:
        for (errors,i,j,x,y),(u,history) in seen.items():
            if (i,j)==(0,1) and any(u):
                assert (errors,0,1,y,x) not in seen
                stats['initial_reversal_checks']+=1
    for (errors,i,j),mass in totals.items():
        assert mass<=masses[i]*masses[j]
        stats['fixed_error_mass_bounds']+=1
        stats['groups_with_multiple_terms']+=len(candidates[errors])>1
    stats['orders']+=1
    stats['history_branches']+=sum(len(family)>1 for family in children)


def main():
    stats=Counter()
    # A cross with earlier coordinates correlated with its
    # first arm, plus additional fibers of several different sizes.
    S={(0,0,0,0,0,0,1)}
    S.update((i,0,i,0,i,0,0) for i in range(1,4))
    S.update((0,0,0,0,0,i,0) for i in range(1,4))
    S.update((j,1,4,2,4,2,0) for j in range(5))
    S.update((1,2,j,2,4,3,0) for j in range(4))
    S=frozenset(S)
    force_restarts(S,stats)
    # Also verify nonempty changed signatures at the initial test.
    simple=frozenset((0,0,0,0,*x[4:]) for x in S if x[1]==0)
    verify_order((simple,)*3,(),stats)
    for masks in [(S,S,S),(S,frozenset(x for x in S if x[1]!=1),
                              frozenset(x for x in S if x[5]!=3))]:
        for firsts in [(),(0,),(1,),(2,),(4,),(0,2),(2,0),(1,3),(3,1),
                       (0,4),(5,2),(0,2,4),(3,5,1)]:
            verify_order(masks,firsts,stats)
    assert all(stats[k] for k in ('groups_with_multiple_terms',
                                  'nonzero_change_after_two','history_branches','initial_reversal_checks'))
    for k,v in sorted(stats.items()):
        print(k,v)
    print('All exact removal checks passed.')


if __name__=='__main__':
    assert __debug__
    main()
