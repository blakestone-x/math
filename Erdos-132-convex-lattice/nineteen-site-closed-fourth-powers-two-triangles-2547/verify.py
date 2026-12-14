"""Auxiliary exact checks; Python >=3.9, no dependencies besides the standard library."""
from itertools import product, combinations
from fractions import Fraction as F
from math import comb
from random import Random


def rank(A):
    M = [list(map(F, row)) for row in A]
    h = 0
    for j in range(len(M[0])):
        p = next((i for i in range(h, len(M)) if M[i][j]), None)
        if p is None:
            continue
        M[p], M[h] = M[h], M[p]
        u = M[h][j]
        M[h] = [a/u for a in M[h]]
        for i in range(h+1, len(M)):
            c = M[i][j]
            M[i] = [a-c*b for a,b in zip(M[i], M[h])]
        h += 1
    return h


# Saturation forces three nonzero compression ranks exactly.
ranks = [(i,j,k) for i in range(1,3) for j in range(1,5)
         for k in range(1,5) if i+j+k >= 10]
assert ranks == [(2,4,4)]
assert [(a,b,c) for a,b,c in product((0,1),repeat=3)
        if 0 < 2*a+4*b+4*c <= 4] == [(0,0,1),(0,1,0),(1,0,0)]
print("Saturated compressed ranks:", ranks)

# All regular edge subsets on each part, permitting both names on
# labeled triples. This tests a relaxation of vertex transitivity.
def graphs(V):
    V = sorted(V)
    edges = list(combinations(V,2))
    for q in range(1,len(edges)+1):
        for G in combinations(edges,q):
            D = {sum(i in e for e in G) for i in V}
            if len(D) == 1 and min(D) > 0:
                yield next(iter(D)),G


vs = set(range(6))
cnt = 0
asym = 0
for n in range(1,6):
    for A in combinations(sorted(vs),n):
        B = vs-set(A)
        for a,X in graphs(A):
            for b,Y in graphs(B):
                if a != b:
                    continue
                if len(A) != len(B):  # no color-switching symmetry
                    assert n in (2,4) and a == b == 1
                    asym += 1
                    continue
                assert n == 3 and a == b == 2 and len(X)==len(Y)==3
                cnt += 1
assert cnt == 20 and asym == 90
covers = [T for k in range(4) for T in combinations(range(3),k)
          if all(set(e)&set(T) for e in combinations(range(3),2))]
assert min(map(len,covers)) == 2
print("Equal-part regular disjoint marked graphs:",cnt,"minimum triangle cover:",min(map(len,covers)))

# Rank of the centered conic spaces, and the double-product contradiction.
for m in range(1,4):
    assert comb(20,2)-comb(18,2)-comb(20-m,2)+comb(18-m,2) == 2*m
assert [comb(j+2,2)-comb(j,2) for j in (2,3,4)] == [5,7,9]
assert 9-7 < (7-5)*2
# Test an ordinary parabola and a hyperbola at 19 rational points.
for i in (1,2):
    P = [(F(x), F(x*x) if i==1 else F(1,x)) for x in range(1,20)]
    poly = lambda m:[[x**a*y**b for a in range(m+1)
                      for b in range(m-a+1)] for x,y in P]
    assert [rank(poly(m)) for m in (2,3,4)] == [5,7,9]
    assert rank([r+[x*(x*x+y*y),y*(x*x+y*y)]
                 for r,(x,y) in zip(poly(2),P)])==7
print("Conic dimensions: 5,7,9; circular cubics add 2")

# Rational tensor tests for the map used at a putative bicolored vertex.
rng = Random(2547)
def invertible(n):
    while True:
        M = [[rng.randint(-3,3) for j in range(n)] for i in range(n)]
        if rank(M)==n:
            return M


def dot(v,w):
    return sum(x*y for x,y in zip(v,w))


def tt(v,w):
    return [x*y for x in v for y in w]


T = list(product(range(-2,3),repeat=2))
tests = 0
for _ in range(24):
    A,B = invertible(4),invertible(4)
    # Matrix (3) with the two tensor maps stacked.
    Z = [[*r,0,0,0,0] for r in A]+[[0,0,0,0,*r] for r in B]
    assert rank(Z)==8
    for u,v in product(T,repeat=2):
        assert all(dot(w,tt(u,v))==0 for w in A) == (not any(u) or not any(v))
        tests += 1
print("Full-pair tensor tests:", tests)

# A four-dimensional subspace of three coordinate planes meets
# every pair in dimension >=2. No selection of one whole plane from
# each pair avoids forcing two distinct planes.
choices = list(product((0,1),(0,2),(1,2)))
assert all(len(set(a))>=2 for a in choices)
print("Intersection choices:", len(choices))
print("PASS: exact auxiliary checks.")
