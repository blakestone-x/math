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


# A nonzero diagonal annihilator has support m and restricted dimension k.
small = [(m,k) for m in range(1,10) for k in range(1,7)
         if m-3 <= k and 2*k <= m and m+1 <= 2**k]
assert small == [(6,3)]
print("Remaining squarefree support pairs:", small)
# On any seven vertices of the Boolean 3-cube, x_i^2=x_i. Test all choices
# and show that all eight monomials have one relation, with a top term.
cube = list(product((0,1), repeat=3))
mono = sorted(cube, key=sum)
for points in combinations(cube, 7):
    M = [[x**i*y**j*z**k for i,j,k in mono] for x,y,z in points]
    assert rank(M) == rank([row[:-1] for row in M]) == 7
print("Seven-point squarefree tests:", len(cube))

# q>=11, nonzero fourth class, positive cubic jump and degree-four last jump.
exceptions = [(q,r,j,q-r-j) for q in range(11,14)
              for r in range(4) for j in range(1,4) if q-r-j <= 5]
assert exceptions == [(11,3,3,5)]
print("Before the horizontal-field contradiction:", exceptions)
profiles = [(q,r,p,q-r-p) for q in (9,10) for r in range(4)
            for p in (1,2) if 4 <= q-r-p <= 5]
assert profiles == [(9,2,2,5), (9,3,1,5), (9,3,2,4), (10,3,2,5)]
assert [v for v in profiles if v[-1] <= 4] == [(9,3,2,4)]
print("Necessary nonzero-class profiles:", profiles)


# Exact finite differences on a 5 by 5 grid, with cubic A+C=0 imposed.
rng = Random(2520)
sites = list(product(range(-2,3), repeat=2))
N = len(sites)
D1 = [[(x-u)**2+(y-v)**2 for u,v in sites] for x,y in sites]
D2 = [[e**2 for e in row] for row in D1]
D3 = [[e**3 for e in row] for row in D1]


def diff(i,j):
    return [(-1)**(i+j-x-y-4)*comb(i,x+2)*comb(j,y+2)
            if x+2<=i and y+2<=j else 0 for x,y in sites]


def lin(vs, coeff):
    return [sum(c*a for c,a in zip(coeff,row)) for row in zip(*vs)]


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def moment(w,i,j):
    return dot(w, [x**i*y**j for x,y in sites])


def testweights():
    # 3*diff(1,2) - diff(3,0) has C=6, A=-6.
    vs = [lin([diff(1,2),diff(3,0)],[3,-1]),diff(2,1),
          diff(0,3),diff(4,0),diff(1,3)]
    return lin(vs, [rng.randrange(-4,5) for _ in vs])


def centered(a):
    return [x-a[0] for x in a]


for trial in range(100):
    w = testweights()
    assert all(moment(w,i,j)==0 for i in range(3) for j in range(3-i))
    A,B,C,D = (moment(w,3-j,j) for j in range(4))
    assert A+C==0
    Z = B+D
    assert -dot(w,[dot(row,w) for row in D3]) == 32*C*C+36*Z*Z-48*Z*D+32*D*D
    assert centered([dot(row,w) for row in D2]) == centered([-4*y*Z for x,y in sites])
    v = [y*q for (x,y),q in zip(sites,w)]
    X,Y,T = (moment(v,2-j,j) for j in range(3))
    assert (X,Y,T)==(B,C,D)
    assert dot(v,[dot(row,v) for row in D2]) == 6*X**2+4*X*T+6*T**2+8*Y**2
    a,b,c,d = (rng.randrange(-4,5) for _ in range(4))
    f = [x*x-a*x-b*y for x,y in sites]
    g = [x*y-c*x-d*y for x,y in sites]
    lhs = dot(w,[y*y*p-q*q for (_,y),p,q in zip(sites,f,g)])
    assert lhs == 2*c*B + (2*d-a)*C - b*D
    for (x,y),p,q in zip(sites,f,g):
        assert (y-c)**2*p + a*(y-c)*(d*y+q)+b*y*(y-c)**2 == (d*y+q)**2
        assert (x-d)*(y-c)==q+c*d
        assert (x-d)**2-(a-2*d)*(x-d)==b*y+p+d*d+(a-2*d)*d
print("Exact grid moment and elimination trials:", trial+1)
