"""Exact auxiliary checks for the selected-center unit-inner theorem.

Integers and rational enclosures only. The tests check inequalities and
population implications, not feasibility of arbitrary point positions.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def atan_bounds(d):
    terms = [F((-1)**i, (2*i+1)*d**(2*i+1)) for i in range(14)]
    return sum(terms), sum(terms[:-1])

# Machin's identity 4 atan(1/5) - atan(1/239) = pi/4.
p, q = atan_bounds(5)
x, y = atan_bounds(239)
pl, pu = 16*p - 4*y, 16*q - 4*x
assert F(333,106) < pl < pu < F(355,113)

def lo(z):
    assert 0 <= z <= F(11,7)
    return z-z**3/6+z**5/120-z**7/5040

def hi(z):
    return z-z**3/6+z**5/120

def sl(d):
    return lo(pl*d/180)

def su(d):
    return hi(pu*d/180)

u = F(159,100)
l3, h3 = F(1732,1000), F(1733,1000)
assert l3*l3 < 3 < h3*h3
assert sl(49) > F(3,4) and lo(F(73,100)) > F(2,3)
assert pl/3 > 1 # derivative: (1/2)/sqrt(1-(3/4)^2)<1
assert 4*pu < 13 and pu*9/180 < F(1,6)
assert 4*F(98,180)*pu < 8 and 6*u*F(73,100) < 7
assert 3*sl(20)>1 and 4*sl(18)>1
assert 2*u*su(18)<1 and 2*sl(54)>u
assert 2*h3*su(15)<1 and 2*h3*su(F(180,11))<1
assert 2*l3*sl(20)>1 and 4*su(F(27,2))<1
assert 6*sl(10)>1
assert 2-(2-l3)*3*h3>0 and 2+h3<F(15,4)
assert 1/u<F(63,100) and F(63,100)**2 < 1-1/u**2
vv = F(19,10)
assert 2*sl(72)>vv
assert 1<2*sl(36)<2*su(36)<F(118,100)<vv-1/vv
assert F(142,100)**2>2 and vv**2+1-vv*F(142,100)>F(118,100)**2
print("Rational trigonometric and sector guards: PASS")

def pairs(X):
    return list(combinations(X,2))
def steps(i,j,H):
    return min((i-j)%H,(j-i)%H)
def hexedges(B,s):
    return sum(steps(i,j,6)==s for i,j in pairs(B))

nh = 0
for b in (4,5,6):
    for B in combinations(range(6),b):
        assert hexedges(B,3)>0
        if b>=5:
            assert hexedges(B,1)+hexedges(B,2) == {5:8,6:12}[b]
        gaps = [(j-i)%6 for i,j in zip(B,B[1:]+B[:1])]
        assert max(gaps)<=7-b
        nh += 1

# Finite checks at the far-angle test. A uses a subset of the six
# positions 0,2,...,10, in half-step units. It suffices to check C
# directions at all boundaries and in each open angular interval.
nd = 0
for a in (5,6):
    for A in combinations(range(0,12,2),a):
        for u in range(12):
            assert max(steps(i,u,12) for i in A)>=4
            nd+=1
print("Hexagon populations:", nh, "far-angle boundary/interior cases:", nd)

# Every gap in the five-inner-site case is 60 plus a nonnegative
# offset, the offsets summing to 60. The zero pattern determines all
# angle sums equal to 120 or 180. bit 1 = strictly positive offset.
no = 0
for P in product((0,1), repeat=5):
    s = sum(P)
    if not s: continue
    W = [P[j-1]+P[j] for j in range(5)]
    if all(z in (0,s) for z in W): assert s==1
    if s in W: assert 0 in W
    if s==2: assert W.count(0)<=2
    no += 1
print("Offset support patterns:", no)

N = 0
for a,b,c in product(range(1,13),range(1,7),range(1,11)):
    if a+b+c<18: continue
    N+=1
    assert not (a+b<=9 and c<=8)
    if a+b<=11 and b<=5:
        assert c>=7 and 2*b<c+5 and a<c+5
    if b<=4: assert c+5>comb(b,2) and 4*b<a+c+5
    if b<=3:
        assert F(a+c,2)+2+2*b<a+c+2
        assert F(c,2)+2>b and F(a,2)+3>b
    if a<=10: assert not (b==6 and c==1)
    if b>=5 and a<=6: assert c>=6 and a<c+5 and c+5>b
    if b>=4 and a<=6 and 2*c+2*b+7<=4*a+comb(b,2):
        assert 6*a>=43-comb(b,2)
        assert b>=5 and 5<=a<=b+1 and c>=5
    if b==5 and a<=6: assert F(c,2)+2>4
    if b==6:
        assert 3*(a+c+8)>a+c-1+12+6+5*b
        if a<=6 and 2*(a+c+8)<=c-1+3*a+6+12:
            assert a==6 and c>=6
print("Retained integer populations for 1 < v <= 2:", N)
print("All population and pooling implications: PASS")
