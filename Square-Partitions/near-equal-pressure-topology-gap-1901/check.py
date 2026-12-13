"""Exact diagnostics of the local run algebra and inequalities, not a size cutoff."""
from fractions import Fraction as F
from itertools import product
from math import isqrt


def atan(q, m=20):
    assert m%2==0
    b=sum(F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(m))
    return b,b+F(1,(2*m+1)*q**(2*m+1))


# z = pi*sqrt(3)/6 via the two arctangents in Machin's identity
a,b=atan(5)
l,u=atan(239)
w=isqrt(3*10**50)
lower=(16*a-4*u)*w/(6*10**25)
upper=(16*b-4*l)*(w+1)/(6*10**25)
assert F(90689,10**5)<lower<upper<F(90691,10**5)


def ordered_runs(d,t):
    for seq in product(range(1,6),repeat=t):
        if sum(seq)==d:
            yield seq


# Each side gets the two signed height terms from its endpoints separately.
def run(x):
    def h(j,k):
        if k<0 or k>=len(x):
            return F(3,2)
        return F(1,2)+x[j]-2*x[k]
    return sum((F(1,2)-x[j])*(h(j,j-1)+h(j,j+1))/2 for j in range(len(x)))


def q3(x):
    return F(5,4)-x-x*x


def q4(x,y):
    return F(3,2)-x-y-(x-y)**2


def q5(x,y,t):
    return F(7,4)-x-x*x-y*(1-2*x)-t-(y-t)**2


assert run([0])==F(3,4) and run([0,0])==1
grid=[F(j,2) for j in range(-2,5)]
for x,y,t in product(grid,repeat=3):
    assert run([0,x,0])==q3(x)
    assert run([0,x,y,0])==q4(x,y)
    assert run([0,x,y,t,0])==q5(x,y,t)
    assert q3(x)-q4(x,y)==-F(1,4)+(y-x+F(1,2))**2-(x-F(1,2))**2
    # q5 <= 2 and 2Z + q3 - q5 >= 2Z - 3/4 for 0<=x<=1 and y>=0.
    rem=(y-t-F(1,2))**2+2*(1-x)*y
    assert 2-q5(x,y,t)==x+x*x+rem
    assert q3(x)-q5(x,y,t)==-F(3,4)+rem

types=[(d,t,r) for d in range(1,6) for t in range(1,min(d,6-d)+1)
       for r in ordered_runs(d,t)]
assert len(types)==12
assert {(d,t) for d,t,r in types if 6-d-2*t>0}=={(1,1),(2,1),(3,1)}
assert all(6-d-2*t<=-t for d,t,r in types if d+t==6)
print("ordered exterior patterns:",len(types)," / interpolation grid:",len(grid)**3)
# The displayed algebra compares degree <=2 polynomials; the exact 7-point
# grid in each coordinate suffices for identity, and includes negative inputs.
for z in lower,upper:
    c=z-F(1,2)                   # sqrt(3)*c
    small=F(3,2)+c               # sqrt(3)*small-area upper bound
    assert min(4*z+F(3,4),3*z+1,2*z+F(3,2),z+F(7,4))>small
    assert 2*z-c>F(1,4)
    assert 2*(2*z-c)>small        # scaled rhombus
    ceilings=[0,F(3,4),1,F(5,4),F(3,2),2]
    for d,t,r in types:
        bound=(6-d-t)*z+sum(ceilings[u] for u in r)
        if (d,t)!=(1,1):
            assert 4*z+F(3,4)-bound>=c
        if d>=2 and (d,t)!=(2,1):
            assert 3*z+1-bound>=c
        if d+t==6:
            assert bound<=F(9,4)
    assert 2*z+F(5,4)-max(z+F(7,4),F(2))>=c
    assert 2*z-F(3,4)>c
    means=[6*z,4*z+F(3,4),3*z+1,(9+12*z)/7]
    assert all(x-y>c for x,y in zip(means,means[1:]))
    for D in (0,3):
        assert abs(F(7,6)*(F(3,2)*D**2-means[-1]))>c
    assert 2*8*z>2*means[1] and 3*6*z>2*means[2]
print("both endpoint guards: small alternative, transitions, means, local ranks pass")

dirs=[(2,0),(1,1),(-1,1),(-2,0),(-1,-1),(1,-1)]
# Coordinates are (2X,2Y/sqrt(3)).  Consecutive sides of unit length
# generate a rhombus with omitted point dirs[1]. Test supporting determinants.
count=0
for b2,b5 in product(range(31),repeat=2):
    b3,b4=10-b2+b5,10+b2-b5
    if min(b3,b4)<0:
        continue
    X=Y=0
    for (u,v),k in zip(dirs,[10,10,b2,b3,b4,b5]):
        assert u*(10-Y)-v*(10-X)>=0
        X+=u*k
        Y+=v*k
    assert X==Y==0
    count+=1
print("closed equiangular hexagon samples including collapsed sides:",count)
