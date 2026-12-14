"""2859: exact dyadic ratio polynomials for the ten-site classification."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha1
from itertools import combinations
import json
from pathlib import Path
import sys


def get(blob, expected):
    header = b'blob '+str(len(blob)).encode()+b'\0'
    assert sha1(header+blob).hexdigest()==expected
    return json.loads(blob)


def power_matrix(v, f):
    # Row i = coefficients of T^i * v modulo the monic polynomial f.
    n = len(v)
    assert len(f)==n+1 and f[-1]==1
    rows = []
    for _ in range(n):
        rows.append(v)
        v = [a-v[-1]*b for a,b in zip([F(0)]+v[:-1],f[:-1],strict=True)]
    return rows


def mul(A,B):
    return [[sum(x*y for x,y in zip(r,c)) for c in zip(*B)] for r in A]


def inverse(A):
    n = len(A)
    I = [[F(i==j) for j in range(n)] for i in range(n)]
    M = [x+y for x,y in zip(A,I)]
    for j in range(n):
        k = next(k for k in range(j,n) if M[k][j])
        M[j],M[k] = M[k],M[j]
        M[j] = [x/M[j][j] for x in M[j]]
        for i in range(n):
            if i!=j:
                M[i] = [x-M[i][j]*y for x,y in zip(M[i],M[j])]
    B = [r[n:] for r in M]
    assert mul(A,B)==I
    return B


def characteristic(A):
    # Monic first; Newton identities for power sums from traces.
    M = A
    c = [F(1)]
    powers = []
    for i in range(1,len(A)+1):
        powers.append(sum(r[j] for j,r in enumerate(M)))
        c.append(-sum(a*b for a,b in zip(reversed(c),powers))/i)
        M = mul(M,A)
    return c


def witness(pat, item):
    if item['f']:
        f = list(map(F,item['f']))
        A = [power_matrix(list(map(F,v)),f) for v in item['lengths']]
    else:
        A = [[[F(a)]] for a in item['lengths']]
    assert len(pat)==45 and set(pat)==set(range(len(A)))
    edges = dict(zip(combinations(range(10),2),pat,strict=True))
    for j,B in enumerate(A):
        X = inverse(B)
        polys = [characteristic(mul(X,Y)) for Y in A]
        if any(u.denominator%2==0 for p in polys for u in p):
            continue
        units = {i for i,p in enumerate(polys) if p[-1].numerator%2}
        if len(units)<4:
            continue
        for tri in combinations(range(10),3):
            if all(edges[e] in units for e in combinations(tri,2)):
                return len(B),j,units,tri,polys
    raise AssertionError("missing certificate")


def digits(a):
    return ''.join(map(str,a))


def run(P,S):
    data = get(P,'b49a49d183e5d6a8187af99674c472ea651765d8')['patterns']
    records = get(S,'1846a0723a220a7f1db69ff42a62055ca57402cb')
    assert len(data)==len(records)==228 and all(records)
    deg = Counter()
    sizes = Counter()
    print("pattern record baseline units triangle char-polynomials-high-first")
    for i,(pat,group) in enumerate(zip(data,records)):
        for j,item in enumerate(group):
            n,b,U,T,polys = witness(pat,item)
            deg[n] += 1
            sizes[len(U)] += 1
            print(i,j,b,digits(sorted(U)),digits(T),
                  *[','.join(map(str,p)) for p in polys])
    print("degrees",sorted(deg.items()),"unit counts",sorted(sizes.items()))
    print("patterns records weighted",len(data),sum(deg.values()),
          sum(a*b for a,b in deg.items()))
    assert sum(deg.values())==229 and sum(a*b for a,b in deg.items())==282


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    if len(sys.argv)==3:
        P,S = (Path(s).read_bytes() for s in sys.argv[1:])
    else:
        assert len(sys.argv)==1
        P,S = (s.encode() for s in json.load(sys.stdin))
    run(P,S)
