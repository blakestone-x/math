"""Finite tests of the list and iteration identities in sparse-iteration.md.

Requires Python 3.10+ and the sibling check_sparse_pins.py. These checks
exercise identities in Gaussian grids and a finite model of group deletion.
They have no bearing on the sizes of the implicit asymptotic constants.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import lcm, prod

from check_sparse_pins import norm, quotient, turn


FACTORS = [(2,1),(3,2),(4,1),(5,2)]
PRIMES = [norm(z) for z in FACTORS]
UNITS = [(1,0,1),(-1,0,1),(0,1,1),(0,-1,1)]


def strip(z):
    orders = []
    for x,y in FACTORS:
        for prime in [(x,y),(x,-y)]:
            j = 0
            while True:
                s,t = quotient(z,prime)
                if s.denominator != 1 or t.denominator != 1:
                    break
                z = (int(s),int(t))
                j += 1
            orders.append(j)
    return tuple(orders),min(turn(z,u) for u in UNITS)


def list_bounds():
    # Freeze the last prime and all factors outside the table.
    # On the remaining primes the signed change determines the quotient
    # up to a Gaussian unit and records its exact denominator norm.
    groups = defaultdict(list)
    for z in product(range(-35,36), repeat=2):
        if norm(z):
            orders,tag = strip(z)
            groups[(norm(z),tag,orders[-2:])].append((z,orders[:-2]))
    coded = defaultdict(set)
    pairs = composite = 0
    for group in groups.values():
        for (d,s),(e,t) in product(group, repeat=2):
            ratio = quotient(e,d)
            k = tuple(t[j]-s[j] for j in range(0,len(s),2))
            assert all(t[j+1]-s[j+1]==-k[j//2] for j in range(0,len(s),2))
            D = prod(p**abs(a) for p,a in zip(PRIMES,k))
            assert lcm(*(q.denominator for q in ratio)) == D
            coded[k].add(ratio)
            pairs += 1
            composite += sum(a!=0 for a in k)>=2
    assert composite > 0 and max(map(len,coded.values())) == 4
    print("Gaussian group pairs",pairs,"multi-prime changes",composite,
          "signed vectors",len(coded),"max ratios per vector",max(map(len,coded.values())))

    # A finite version of the two-sided geometric series in (8).
    box = range(-3,4)
    total = sum(Q(1,prod(p**abs(a) for p,a in zip(PRIMES,k))) for k in product(box,repeat=4))
    assert total == prod(1+2*sum(Q(1,p**a) for a in range(1,4)) for p in PRIMES)
    print("signed series terms",len(box)**4,"product identity",True)


def deletion():
    # Each frozen group contributes an abstract two-rotation family per base.
    # Several bases share a family. A pair occurs on every base carrying it
    # and may occur elsewhere. Use the exact occurrence sets for this model.
    heights = [1,1,1,2,4,6,8,16]
    frozen = []
    for i,j in combinations(range(len(heights)),2):
        count = 17-max(heights[i],heights[j])
        frozen.extend([frozenset((i,j))]*count)
    frozen.extend([frozenset((0,1,2))]*5)
    pairs = list(combinations(range(len(heights)),2))
    occurrences = {p:{x for x,family in enumerate(frozen) if set(p)<=family} for p in pairs}
    live = set(range(len(frozen)))
    history = [len(live)]
    for h in (16,8,4,2):
        cutoff = 17-h//2
        eligible = {i for i,v in enumerate(heights) if v<=h}
        assert all(frozen[x] <= eligible for x in live)
        rare = [p for p in pairs if set(p)<=eligible and len(occurrences[p])<cutoff]
        old = set(live)
        for p in rare:
            live.difference_update(occurrences[p])
        assert len(old-live) <= len(rare)*(cutoff-1)
        assert all(max(heights[i] for i in frozen[x])<=h//2 for x in live)
        history.append(len(live))
    assert history[0]>history[1]>history[2]>history[3]>history[4]
    print("model base counts",history)


if __name__ == "__main__":
    list_bounds()
    deletion()
    print("PASS")
