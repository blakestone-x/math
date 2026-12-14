"""2851: parallel viable bisectors of quadratic ten-site records."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha1
from itertools import combinations
import json
from pathlib import Path
import sys


def grab(blob, expected):
    header = b'blob '+str(len(blob)).encode()+b'\0'
    assert sha1(header+blob).hexdigest()==expected
    return json.loads(blob)


def check(pattern, record):
    # The coefficients are in ascending powers and f is monic quadratic.
    I = range(10)
    edge = dict(zip(combinations(I,2), pattern, strict=True))
    f = tuple(map(F, record['f']))
    values = [tuple(map(F, a)) for a in record['lengths']]
    assert f[-1]==1 and len(f)==3 and len(values) in (5,6)
    assert set(pattern)==set(range(len(values)))
    assert values[0]==(1,0) and all(len(a)==2 for a in values)
    assert len(set(values))==len(values)
    zero = (F(0),F(0))

    def sub(a,b):
        return a[0]-b[0], a[1]-b[1]

    def add(a,b):
        return a[0]+b[0], a[1]+b[1]

    def mul(a,b):
        z = a[1]*b[1]
        return a[0]*b[0]-z*f[0], a[0]*b[1]+a[1]*b[0]-z*f[1]

    def d(i,j):
        return zero if i==j else values[edge[min(i,j),max(i,j)]]

    def dot2(a,b,i):
        return sub(add(d(a,b),d(a,i)),d(b,i))

    viable = {}
    for a,b in combinations(I,2):
        W = d(a,b)
        J = [dot2(a,b,i) for i in I]
        H = [sub(g,W) for g in J]
        u = next(i for i in I if mul((4,0),mul(W,d(a,i)))!=mul(J[i],J[i]))
        R = [sub(mul(add(W,W),dot2(a,u,i)),mul(J[i],J[u])) for i in I]
        assert max(Counter(R).values())<=4
        groups = {(R[i],mul(H[i],H[i])) for i in I}
        cost = min(sum(r!=z for r,h in groups) for z in set(R)|{None})
        if cost <= 10-len(values):
            assert cost>=4
            viable[a,b] = H,R

    parallel = 0
    for (a,b),(H,R) in viable.items():
        for c,d0 in viable:
            if R[c]==R[d0]:
                assert add(H[c],H[d0])==zero
                parallel += (a,b)!=(c,d0)
    return len(viable),parallel


def run(P,S):
    patterns = grab(P,'b49a49d183e5d6a8187af99674c472ea651765d8')['patterns']
    records = grab(S,'1846a0723a220a7f1db69ff42a62055ca57402cb')
    assert len(patterns)==len(records)==228
    count = 0
    total = 0
    parallel = 0
    print("pattern solution labels viable ordered-distinct-parallel")
    for i,(pat,group) in enumerate(zip(patterns,records)):
        for j,item in enumerate(group):
            if item['f'] and len(item['f'])==3:
                v,z = check(pat,item)
                print(i,j,len(item['lengths']),v,z)
                count += 1
                total += v
                parallel += z
    assert count==22
    print("quadratic records, pairs checked, viable, parallel",count,45*count,total,parallel)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    if len(sys.argv)==3:
        P,S = (Path(n).read_bytes() for n in sys.argv[1:])
    else:
        assert len(sys.argv)==1
        P,S = (s.encode() for s in json.load(sys.stdin))
    run(P,S)
