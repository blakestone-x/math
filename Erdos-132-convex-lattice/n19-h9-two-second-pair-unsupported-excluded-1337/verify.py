"""Diagonal test for a single diameter path or cycle, no geometry imports."""
from itertools import combinations

V = range(9)
index = [0,2,4,6,8,1,3,5,7].index

def pair(a,b):
    return tuple(sorted((a,b)))

def allowed(edge, G):
    for e in G:
        if set(e) & set(edge):
            continue
        a,b,c,d = sorted(e+edge, key=index)
        diagonals = (pair(a,c),pair(b,d))
        if edge not in diagonals and not set(diagonals) <= G:
            return False
    return True

for cycle in (False, True):
    G = {pair(i,(i+1)%9) for i in range(8+cycle)}
    tests = set(combinations(V,2)) - G
    marks = {e for e in tests if allowed(e,G)}
    expect = {pair(i,(i+3)%9) for i in range(9 if cycle else 6)}
    if not cycle:
        expect |= {(0,8),(1,7)}
    assert marks == expect
    print('C9' if cycle else 'P9',len(tests),'tested, eligible:',*sorted(marks))
