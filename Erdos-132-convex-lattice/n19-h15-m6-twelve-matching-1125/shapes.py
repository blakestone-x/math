"""Derive matching types from gaps without using the diameter generator."""
from collections import Counter
from itertools import combinations_with_replacement
import json
from pathlib import Path

def canon(U):
    return min(tuple(sorted(tuple(sorted(((a+s*x)%15,(a+s*y)%15))) for x,y in U))
               for a in range(15) for s in (-1,1))
D={}
for places in combinations_with_replacement(range(12),3):
    gaps=Counter(places)
    A=[0]
    for i in range(11): A.append(A[-1]+1+gaps[i])
    C=canon(list(zip(A[:6],A[6:])))
    kind=tuple(sorted(gaps.values(),reverse=True))
    assert D.setdefault(C,kind)==kind
assert Counter(D.values())=={(3,):1,(2,1):6,(1,1,1):12}
rows=json.loads(Path('masks.json').read_text())
assert len(rows)==len(D) and {canon(r['U']) for r in rows}==set(D)
print('PASS: one concentrated gap, six two-gap types, twelve three-gap types')
