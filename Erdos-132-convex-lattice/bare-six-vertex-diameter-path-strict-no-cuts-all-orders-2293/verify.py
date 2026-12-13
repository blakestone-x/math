"""Independent of any distance-count census; supplemental finite checks."""
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions")


def guards():
    D = Q(12605, 10000)
    p = D*D-1
    r = Q(1732, 1000)  # lower bound for sqrt(3)
    phi = Q(1618, 1000)
    w = Q(292, 1000)
    assert 1 < r and r*r < 3
    assert 1 < phi and phi*phi < phi+1
    assert (1+2*D-D*D)**2 < 4*D*D*p
    assert p < w*w+r*w
    assert D+2*w*Q(708, 1000) < r and Q(708, 1000)**2 > Q(1, 2)
    # Three neighbors in a sector shorter than 60 degrees.
    assert (1-Q(707, 1000))**2+2-r < Q(1, 2)
    assert Q(707, 1000)**2 < Q(1, 2)
    assert 5*D < 7 and D*D < phi
    assert 3*D*D < (5-2*D*D)*phi**2
    # Offset comparison at consecutive seam junctions.
    assert 1+(D-1) < r and w < Q(1, 2)
    print("rational guards passed")


def subsets(items):
    for n in range(len(items)+1):
        for t in combinations(sorted(items), n):
            yield set(t)


def pair(a, b):
    return ''.join(sorted((a,b)))


path = 'ABCDEF'  # D labels the fourth vertex
order = 'ACEBDF'
diam = {path[j:j+2] for j in range(5)}
switches = {pair(path[j],path[j+3]) for j in range(3)}
legs = {'AE','BF'}
sides = {pair(x,order[j-1]) for j,x in enumerate(order)}
ordinary = {'AF','BE'}


def diagonals(p, q):
    if set(p) & set(q):
        return set()
    a,b,c,d = sorted(p+q, key=order.index)
    out = {pair(a,c),pair(b,d)}
    return set() if p in out else out


def price():
    assert not any(diagonals(x,y) for x,y in combinations(diam,2))
    other = {pair(x,y) for x,y in combinations(path,2)}-diam
    marks = {x for x in other if all(diagonals(x,y)<=diam for y in diam)}
    assert marks == switches|legs
    totals = Counter()
    largest = Counter()
    for M in subsets(marks):
        e = len(M)
        if not 2 <= e <= 4:
            continue
        for J in subsets(sides):
            j = len(J)
            s = len(J-ordinary)
            covered = set(''.join(J))
            for i in range(1,4):
                if e+j < 7+i:
                    continue
                for small in (False,True):
                    if small:
                        if i!=3:
                            continue
                        assert (e,j)==(4,6)
                    else:
                        if e==4 and s>=3:
                            continue
                        if s==4 or (switches<=M and s>=3):
                            if M not in (switches,legs):
                                continue
                    if not legs&M:
                        assert not small and switches==M and s>=3
                        assert J&{'AC','DF'}
                    else:
                        assert ordinary<=J
                    if ordinary<=J:
                        inactive = 1
                        key = 'small' if small else 'both'
                    else:
                        assert (e,j,i,s)==(3,5,1,4)
                        inactive = 4
                        key = 'X' if 'AF' in J else 'Y'
                    # A disjoint, noncrossing d-pair and diameter need
                    # sum of diagonals > 2 and > D+d. If just one is
                    # diametral, the other must therefore be marked.
                    live = set()
                    for p in other-M:
                        for q in diam:
                            diag = diagonals(p,q)
                            if not diag:
                                continue
                            if not diag&diam or not diag<=diam|M:
                                break
                        else:
                            live.add(p)
                    if 'CE' in live:
                        assert 'AE' in M and 'AF' in J
                        live.remove('CE')
                    if 'BD' in live:
                        assert 'BF' in M and 'AF' in J
                        live.remove('BD')
                    assert live<=marks-M
                    assert 6-len(covered)<=int(j==4)
                    cost = len(live)+12+i*(2+6-len(covered))+inactive
                    assert cost<=20
                    totals[key]+=1
                    largest[key]=max(largest[key],cost)
    print("abstract masks",sorted(totals.items()))
    print("maximum third counts",sorted(largest.items()))


guards()
price()
