"""Integer and rational checks for the palette-primitivity proof."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, isqrt

def parts(N, cap):
    if N == 0:
        yield ()
    for i in range(1,min(cap,N)+1):
        for tail in parts(N-i,i):
            yield (i,)+tail

for n in (19,20):
    demand=n+1
    assert (1 if n==19 else 2) + 9*demand>comb(n,2)
    maxima = {}
    six = {}
    count=0
    for p in parts(n,n-1):
        t = p[0]
        if t==1:
            continue
        count+=1
        if t>=10:
            assert t>2*2**2
            if n-t==1: assert n-2>9
            continue
        inside=sum(comb(x,2) for x in p)
        maxima[t]=max(maxima.get(t,0),inside)
        if t<=5:
            assert inside<=2*n
        if t==6:
            k=p.count(6)
            six[k]=max(six.get(k,0),inside)
            assert inside-2*k<2*demand
        if t in (6,7,8):
            assert inside<3*demand
        if t==9:
            assert inside<4*demand
    print(n, "proper profiles",count,"within maxima t=2..9", [maxima[t] for t in range(2,10)])
    print(n, "within maxima by #6-parts", [six[i] for i in (1,2,3)])

# Triangular-lattice realizations.
A=[(0,0),(-3,1),(-2,3),(-1,2),(-1,0),(-3,2),(-1,1),(-2,2),(-2,1)]
B=[(0,0),(-2,1),(-2,-1),(0,-2),(-1,-2),(0,-1),(-2,0),(-1,0),(-1,-1)]
def side(p,q):
    x,y=p[0]-q[0],p[1]-q[1]
    return x*x+x*y+y*y
a,b=[Counter(side(p,q) for p,q in combinations(T,2)) for T in (A,B)]
assert a=={1:15,3:9,4:6,7:6} and b=={1:16,3:9,4:7,7:4}
assert all(side(p,q)==7 for p,q in combinations(A[:3],2))
print("lattice counts in squared order 1,3,4,7",*[tuple(z[u] for u in (1,3,4,7)) for z in (a,b)])

# Three equilateral triangles. (a,b) denotes a+b sqrt(3).
def mul(u,v):
    a,b=u; c,d=v
    return a*c+3*b*d,a*d+b*c
def radial(u,v,same):
    return tuple(x+y+(-2 if same else 1)*z for x,y,z in zip(mul(u,u),mul(v,v),mul(u,v)))
C=list(product(((1,0),(1,-1),(-2,1)),range(3)))
c=Counter(radial(u,v,i==j) for (u,i),(v,j) in combinations(C,2))
assert c=={(3,0):6,(12,-6):6,(21,-12):6,(6,-3):18}
assert all(radial(u,v,i==j)==(3,0) for (u,i),(v,j) in combinations(C[:3],2))
assert len({tuple(sorted(z.values())) for z in (a,b,c,Counter({i:9 for i in range(4)}))})==4
print("radial counts",sorted(c.items()))

# Check the absence of three tested-radius rays by exact Gram determinants.
x=[F(i,8) for i in (7,5,4,1)]
assert all(2*t*t-1 not in x for t in x)
def square(q):
    return isqrt(q.numerator)**2==q.numerator and isqrt(q.denominator)**2==q.denominator
assert all(not square((1-s*s)*(1-t*t)) for s,t in combinations(x,2))
for palette in (x,[F(5,6),F(1,2),F(1,3)]):
    for u,v,w in product(palette,repeat=3):
        assert 1-u*u-v*v-w*w+2*u*v*w!=0
print("three-ray Gram masks excluded",4**3,3**3)
