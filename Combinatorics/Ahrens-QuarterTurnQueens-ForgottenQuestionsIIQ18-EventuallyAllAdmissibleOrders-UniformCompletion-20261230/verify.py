"""Exact arithmetic checks; no probabilistic or asymptotic theorem is inferred."""
from collections import defaultdict
import json
from pathlib import Path
here=Path(__file__).resolve().parent
W=((43,34,43),(41,38,41),(36,48,36))
def interval(i,m):
    return 0 if 3*i<m+1 else 2 if 3*i>2*(m+1) else 1
def test_weights(m):
    # Multiply every weight by 48.
    rows=[0]*m; cols=[0]*m
    old=defaultdict(int); new=defaultdict(int)
    for i in range(1,m+1):
        for j in range(1,m+1):
            w=W[interval(i,m)][interval(j,m)]
            assert 34<=w<=48
            rows[i-1]+=w; cols[j-1]+=w
            old[j-i]+=w;old[i+j]+=w
            new[j-i]+=w;new[i+j-1]+=w
    assert all(abs(w-40*m)<=160 for w in rows+cols)
    assert all(3*w<118*m for w in old.values())
    for c in set(old)|set(new):
        assert abs(old[c]-new[c])<=9*48
        assert 3*new[c]<=118*m+3*9*48
def test_board(m,eta,pairs):
    # Use doubled centered coordinates, so odd/even boards remain integral.
    n=4*m+1-eta
    assert sorted(x for p in pairs for x in p)==list(range(1,2*m+1))
    queens={(0,0)} if eta==0 else set()
    labels=set()
    for a,b in pairs:
        assert a<b
        for x in (b-a,a+b-eta):
            assert x>0 and x not in labels
            labels.add(x)
        x,y=2*a-eta,2*b-eta
        queens.update(((x,y),(-y,x),(-x,-y),(y,-x)))
    assert len(queens)==n
    assert {x for x,y in queens}==set(range(1-n,n,2))
    assert {y for x,y in queens}==set(range(1-n,n,2))
    assert len({x+y for x,y in queens})==n
    assert len({x-y for x,y in queens})==n
    assert {(-y,x) for x,y in queens}==queens
for m in range(1,201):test_weights(m)
print('Exact old/shifted color and row/column weight checks: m=1..200.')
data=json.loads((here/'certificates.json').read_text())
assert set(data)=={f'{m},{eta}' for m in range(3,101) for eta in (0,1)}
for key,pairs in data.items():
    test_board(*map(int,key.split(',')),pairs)
print('Exact coordinate/orbit and diagonal certificate checks: 196 boards; every 4m and 4m+1, m=3..100.')
print('All checks passed. Finite certificates do not imply a universal finite threshold.')
