#!/usr/bin/env python3
"""Check scalar margins; independently tabulate five-turn mark patterns."""
from itertools import product
from collections import Counter
from fractions import Fraction as F

def cos_lower(x):
    assert 0 <= x <= 1
    return 1-x**2/2+x**4/24-x**6/720

def margins():
    D = F('1.14')
    assert cos_lower(F('.352')) > (1+1/D)/2
    assert cos_lower(F('.728')) > (3-D**2)/(2*D)
    assert F('2.44')**2 < 6
    assert 2*F('2.44')*F('.352')+2*F('.728') > F(22,7)
    p, m = F('.30'), F('.16')
    assert D**2-1 < p < m*m+F('1.732')*m
    assert F('1.732')**2 < 3
    assert (D+3*m)**2 < 3 and 6*m < 1
    for r, s, improved in (('.70','.455','.89'),('.89','.39','.92')):
        r,s,improved = map(F,(r,s,improved))
        assert (1/(2*r)+p)**2 < 4*s*s*(1+p)
        assert s*s + improved*improved < 1
    a, r = F('.544'), F('.92')
    assert 2*a*r > 1 and F('.53')**2*(4-a*a) > 1
    assert 1-2*F('.39')*F('.53') > F('.58')
    assert F('.53')*(1+2*F('.39')) < 1
    assert 2*r*F('.58') > 1
    assert p/(2*r) < F('.164') and 4-F('.164')>F('3.83')
    assert F('3.83')*F('.68') > 4*2*p
    assert ((1-m*m)/D)**2 > F(2,3)
    print("scalar comparisons: pass")

def order_types():
    # Symbols 0..k-1 denote all weak order types of the five turns.
    # Selected positions need not include every occurrence of their value.
    count = Counter()
    for z in product(range(5), repeat=5):
        if set(z) != set(range(max(z)+1)):
            continue
        for S in product((False,True),repeat=5):
            j = sum(S)
            if j < 2 or len({v for v,b in zip(z,S) if b}) != 1:
                continue
            x = next(v for v,b in zip(z,S) if b)
            pairs = [tuple(sorted(t)) for t in zip(z,z[1:])]
            for M in product((False,True),repeat=4):
                # M marks those pairs at the minimum permitted F.
                k = 4-sum(M)
                if k>j-2:
                    continue
                if any(M[q] and not M[h] and
                       all(a<=b for a,b in zip(pairs[h],pairs[q]))
                       for h in range(4) for q in range(4)):
                    continue
                if any(M[q] and M[h] and pairs[h]!=pairs[q] and
                       all(a<=b for a,b in zip(pairs[h],pairs[q]))
                       for h in range(4) for q in range(4)):
                    continue
                for i in range(1,j-k):   # g>=1
                    if i==1 and any(not b and v>=x for v,b in zip(z,S)):
                        continue
                    if k==0 and j>=3:
                        assert z[0]==z[2]==z[4]==x and z[1]==z[3]
                        count['all marked']+=1
                        continue
                    labels=set()
                    for w,T,V in ((z,S,M),(z[::-1],S[::-1],M[::-1])):
                        for l in (0,1):
                            a,b,c,d = w[l:l+4]
                            if a!=x or c!=x or not T[l] or not T[l+2] or not V[l]:
                                continue
                            if a==b==c==d and all(T[l:l+4]):
                                labels.add('equal window')
                            if b<x and d==x and T[l+3]:
                                labels.add('test 1')
                            if b<x and d==b and i==1 and all(V[l:l+3]):
                                labels.add('test 2')
                    assert labels, (z,S,M,i)
                    count[sorted(labels)[0]]+=1
    print("five-turn order records:", sorted(count.items()))

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions.")
    margins()
    order_types()
