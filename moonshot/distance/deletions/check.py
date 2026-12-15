"""Check deletion-operator identity on all small words using exact integer arithmetic."""
from collections import Counter
from functools import cache
from itertools import combinations, product
from math import comb

def g(block, successor):
    return int(block[0] == block[-1]) - int(block[0] == successor)

@cache
def deletions(x, t):
    return {''.join(x[i] for i in indices) for indices in combinations(range(len(x)), len(x)-t)}

def check(q, n):
    alphabet = '0123456789'[:q]
    counts = [Counter() for _ in range(n+1)]
    tests, terms = 0,0
    for letters in product(alphabet,repeat=n):
        x = ''.join(letters)
        for t in range(1,n+1):
            actual = deletions(x,t)
            counts[t].update(actual)
            remaining = Counter({y:t for y in actual})
            for i in range(n):
                for j in range(i+1,min(n,i+t)+1):
                    coeff = g(x[i:j], x[j:j+1] or '#')
                    if coeff:
                        for y in deletions(x[:i]+x[j:],t-(j-i)):
                            remaining[y] -= coeff
                            terms += 1
            if any(remaining.values()):
                raise AssertionError((x,t,remaining))
            tests += 1
    for t in range(1,n+1):
        d=sum(comb(n,j)*(q-1)**j for j in range(t+1))
        if len(counts[t]) != q**(n-t) or set(counts[t].values()) != {d}:
            raise AssertionError((q,n,t,counts[t]))
    print(f'q={q} n={n}: {tests} rows, {terms} nonzero terms, degree identities verified.')
    return (tests,terms)
if __name__=='__main__':
    checks = [check(q,n) for q,m in ((2,10),(3,7),(4,6)) for n in range(1,m+1)]
    print('Totals', tuple(map(sum,zip(*checks))))
