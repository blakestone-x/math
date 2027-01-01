"""Independent arithmetic controls. Python 3.9+, no GAP or Lean dependencies."""
from itertools import product
from math import factorial, prod
from collections import Counter

def sieve():
    # Compute factorial valuations directly. No use of the Lean divisor list.
    primes = [p for p in range(2, 19) if all(p % j for j in range(2, p))]
    vals = [sum(18 // p**a for a in range(1, 6)) - (p == 2) for p in primes]
    limit = factorial(18)//2
    assert prod(p**a for p, a in zip(primes, vals)) == limit
    raw = []
    orders = 0
    for powers in product(*(range(v+1) for v in vals)):
        orders += 1
        pp = [(p, a) for p, a in zip(primes, powers) if a]
        n = prod(p**a for p, a in pp)
        if n <= 4 or n % 4 == 2:
            continue
        lo = next(t for t in range(19) if factorial(t) % (2*n) == 0)
        if sum(powers)*lo > 56:
            continue
        options = [[t for t in range(lo, 57) if t%p == 1 and n%(t*p**a) == 0
                    and (a >= 3 or t*p**a != n)] for p,a in pp]
        for ts in product(*options):
            counts = {p**i:lo for p,a in pp for i in range(1,a+1)}
            for (p,a),t in zip(pp,ts):
                counts[p**a] = t
                counts[n//t] = max(t, counts.get(n//t,0))
            if sum(counts.values()) <= 56:
                raw.append((n,ts,sum(counts.values())))
    print('Divisors of 18!/2:', orders)
    print('Survivors before the two local arguments:', sorted(raw))
    assert sorted(raw) == [(60,(5,10,6),47),(168,(7,7,8),51)]
    assert 47-5+15 == 57 and 51+7 == 58
    print('Improved proper subgroup bounds: 57, 58')

def spectrum(limit):
    branch = Counter()
    # Recompute the two main counts in terms of the parameters, before subtraction.
    for k in range(4,limit+1):
        if k % 2:
            a = (k-3)//2
            total, good = 2*a+4,1
            label = 'odd'
        else:
            j = k+6
            d = j & -j
            r = j//d
            if r >= 5:
                a = (r+1)//2
                total, good = (4*a-2)*(d//2),6
                label = 'odd part at least 5'
            elif r == 3:
                assert k%3 == 0
                a = k//3+2
                assert a >= 4
                total, good = 3*a-1,5
                label = 'odd part 3'
            elif j >= 512:
                assert j%512 == 0
                total, good = (22*23+6)*(j//512),6
                label = '512 block'
            else:
                total, good = {10:(15,5),26:(49,23),58:(69,11),
                               122:(137,15),250:(265,15)}[k]
                label = 'finite exceptions'
        assert total-good == k, (k,total,good)
        branch[label] += 1
    print('Targets 4 through',limit,sorted(branch.items()))

if __name__ == '__main__':
    sieve()
    spectrum(1_000_000)
