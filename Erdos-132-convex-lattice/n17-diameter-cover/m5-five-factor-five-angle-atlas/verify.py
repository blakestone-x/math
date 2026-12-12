#!/usr/bin/env python3
"""Exact atlas for five points with five shorter distances on R/Z."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product
from math import gcd, lcm
from hashlib import sha256
from json import dumps

K = 5

def normal_row(v):
    d = gcd(*v)
    if not d:
        return tuple(v)
    if next(x for x in v if x) < 0:
        d = -d
    return tuple(x // d for x in v)

def pivot(v):
    return next((i for i,a in enumerate(v[:-1]) if a),None)

def add(B, a):
    a = normal_row(a)
    for b in B:
        k = pivot(b)
        if a[k]:
            a = normal_row([b[k] * x - a[k] * y for x,y in zip(a,b)])
    k = pivot(a)
    if k is None:
        return None if a[-1] else B
    N = [normal_row([a[k] * x - b[k] * y for x,y in zip(b,a)])
         if b[k] else b for b in B]
    return tuple(sorted([*N,a],key=pivot))

LOW = (1,0,0,0,0,0)
HALF = (0,0,0,0,2,1)
WALLS = [LOW] + [tuple(int(i==j)-int(i==j-1) for i in range(K)) + (0,)
                 for j in range(1,K)] + [HALF]

@lru_cache(maxsize=None)
def vertices(B):
    ans = set()
    for C in combinations(WALLS,K-len(B)):
        A = B
        for f in C:
            A = add(A,f)
            if A is None:
                break
        if A is None or len(A) != K:
            continue
        v = tuple(Q(a[-1],a[j]) for j,a in enumerate(A))
        if 0 <= v[0] <= v[-1] <= Q(1,2) and all(a<=b for a,b in zip(v,v[1:])):
            ans.add(v)
    return ans

@lru_cache(maxsize=None)
def feasible(B, interior):
    V = vertices(B)
    if not any(a[0] > 0 for a in V):
        return False
    if any(not any(a[j] < a[j+1] for a in V) for j in range(K-1)):
        return False
    return not interior or any(2*a[-1] < 1 for a in V)

DIRECT = [(0,) + tuple(int(j==i) for j in range(K)) for i in range(K)]
SLOT = DIRECT + [(1,) + tuple(-u for u in v[1:]) for v in DIRECT[::-1]]

def atlas(interior):
    ans = set()
    base = () if interior else (HALF,)
    # At half circumference the two central slots coincide. Retain the left only.
    allowed = [j for j in range(2*K) if interior or j!=K]
    for C in combinations(allowed,4):
        mask = sum(1<<m for m in {min(i,2*K-1-i) for i in C})
        states = {(base,mask)}
        for u,v in combinations(C,2):
            gap = tuple(x-y for x,y in zip(SLOT[v],SLOT[u]))
            new = set()
            for B,M in states:
                for s,j in product((1,-1),range(K)):
                    a = tuple(gap[i+1]-s*int(i==j) for i in range(K))
                    a += (int(s==-1)-gap[0],)
                    R = add(B,a)
                    if R is not None and feasible(R,interior):
                        new.add((R,M|(1<<j)))
            states = new
        ans.update((C,B) for B,M in states if M==(1<<K)-1)
    return ans

def affpoint(C,B):
    cols = {pivot(r):r for r in B}
    free = sorted(set(range(K))-set(cols))
    assert len(free)==1
    t = free[0]
    def term(j):
        if j==t:
            return (Q(0),Q(1))
        row = cols[j]
        return (Q(row[-1],row[j]),Q(-row[t],row[j]))
    A = [term(j) for j in range(K)]
    P = A+[(1-u,-v) for u,v in A[::-1]]
    return ((Q(0),Q(0)),)+tuple(P[j] for j in C)

def canonline(P):
    # P uses (constant,slope); the returned order is (primitive slope,constant).
    den = lcm(*(b.denominator for a,b in P))
    d = gcd(*((b*den).numerator for a,b in P))
    assert d>0
    G = tuple((a,int(b*den/d)) for a,b in P)
    ans = set()
    for a,b in G:
        for s,u in product((1,-1),repeat=2):
            X = tuple((u*(n-b),(s*(m-a))%1) for m,n in G)
            if min(n for n,m in X)!=0:
                continue
            for e,c in X:
                if e:
                    for j in range(abs(e)):
                        t = (j-c)/e
                        ans.add(tuple(sorted((n,(m+n*t)%1) for n,m in X)))
    return min(ans)

PATTERNS = (
 ((0,0),(1,0),(2,0),(3,0),(5,0)),
 ((0,0),(1,0),(3,0),(4,0),(5,0)),
 ((0,0),(2,0),(3,0),(4,0),(6,0)),
 ((0,0),(0,Q(1,2)),(1,0),(1,Q(1,2)),(2,0)),
 ((0,0),(0,Q(1,2)),(1,0),(2,0),(2,Q(1,2))),
 ((-1,0),(0,0),(0,Q(1,3)),(0,Q(2,3)),(1,0)),
)
NORMALS = {canonline(tuple((Q(a),Q(m)) for m,a in P)):j
           for j,P in enumerate(PATTERNS,1)}
assert len(NORMALS)==6

def signed_difference(A,B):
    m = A[0]-B[0]
    a = (A[1]-B[1])%1
    return min((m,a),(-m,(-a)%1))

def whole_orders(P):
    V = sorted({signed_difference(A,B) for A,B in combinations(P,2)})
    assert len(V)==5
    constraints = V + [(a+s*b,(p+s*q)%1)
                        for (a,p),(b,q) in combinations(V,2) for s in (1,-1)]
    bad = set()
    for m,c in constraints:
        if m:
            bad.update(Q(j-c,m)%1 for j in range(abs(m)))
        else:
            assert c%1!=0
    orders = sorted({u.denominator for u in bad})
    assert bad == {Q(j,h) for h in orders for j in range(h) if gcd(j,h)==1}
    return orders,len(bad)

def fixed(C,B):
    A = tuple(Q(r[-1],r[j]) for j,r in enumerate(B))
    t = A + tuple(1-a for a in A[::-1])
    P = (Q(0),) + tuple(t[j] for j in C)
    return A,min(tuple(sorted((s*(a-b))%1 for a in P)) for s in (1,-1) for b in P)

def contains(T,P):
    # All normalized target sets contain zero. Align each possible family anchor.
    G = set(T)
    for m,a in P:
        for u in (1,-1):
            Y = [(n-m,(u*(b-a))%1) for n,b in P]
            e,c = next((n,b) for n,b in Y if n)
            for z in G:
                for j in range(abs(e)):
                    t = Q(z-c+j,e)%1
                    if {(n*t+b)%1 for n,b in Y}==G:
                        return True
    return False

def code(T):
    h = lcm(*(u.denominator for u in T))
    return h,''.join('0123456789AB'[int(a*h)] for a in T)

def main():
    residue = []
    for interior in (True,False):
        cells = atlas(interior)
        ranks = Counter(len(B) for C,B in cells)
        assert ranks==({4:445,5:70} if interior else {4:45,5:95})
        h = sha256(dumps(sorted(cells),separators=(',',':')).encode()).hexdigest()
        assert h==('dbec1bddc9dd31e1b5bcde04aeec4c5397a1d76e7f3bec629b1dda20760db13e'
                   if interior else
                   '629d277c7976c2b2ebae934e7110a084758e7299841120870028186cab4a4b20')
        print('interior' if interior else 'right-angle boundary',len(cells),
              sorted(ranks.items()),h)
        L = {B for C,B in cells if len(B)==4}
        assert len(L)==(41 if interior else 3)
        line = Counter(NORMALS[canonline(affpoint(C,B))]
                       for C,B in cells if len(B)==4)
        assert line==({1:160,2:160,3:90,6:35} if interior else {4:30,5:15})
        print('line systems',len(L),'family cells',sorted(line.items()))
        fixed_rows = [fixed(C,B) for C,B in cells if len(B)==5]
        spectra = Counter(tuple(map(str,A)) for A,_ in fixed_rows)
        expected = {
          ('1/12','1/6','1/4','1/3','5/12'):10,
          ('1/11','2/11','3/11','4/11','5/11'):60,
        } if interior else {
          ('1/12','1/6','1/4','1/3','1/2'):5,
          ('1/12','1/4','1/3','5/12','1/2'):5,
          ('1/10','1/5','3/10','2/5','1/2'):80,
          ('1/6','1/4','1/3','5/12','1/2'):5,
        }
        assert spectra==expected
        print('fixed spectra',sorted(spectra.items()))
        fixed_shapes = sorted({T for _,T in fixed_rows},key=code)
        assert len(fixed_shapes)==(7 if interior else 11)
        for T in fixed_shapes:
            support = [j for j,P in enumerate(PATTERNS,1) if contains(T,P)]
            print('fixed mask',*code(T),'families',support)
            if not support:
                residue.append(code(T))
    assert sorted(residue)==[
       (10,'01236'),(10,'01246'),(10,'01247'),(10,'01357'),
       (11,'01236'),(11,'01246'),(11,'01247'),(11,'01248'),
       (11,'01358'),(11,'01367'),(12,'01249')]
    print('isolated masks',sorted(residue))
    for j,P in enumerate(PATTERNS,1):
        H,N=whole_orders(P)
        assert H==(
          list(range(1,10)),list(range(1,10)),list(range(1,11)),
          [1,2,3,4,6,8],[1,2,3,4,6,8],[1,2,3,6,9]
        )[j-1]
        print('family',j,'forbidden orders',H,'residues',N)
if __name__=='__main__':
    main()
