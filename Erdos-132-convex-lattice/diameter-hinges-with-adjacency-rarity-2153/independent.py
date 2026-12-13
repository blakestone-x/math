"""Independent diagnostics for the simultaneous accounts. Pure standard library."""
from fractions import Fraction as F
from itertools import product
from math import comb
# Uniform margins taken at rational outer bounds.
D=F(209,200); p=F(93,1000); m=F(52,1000); d=F(95,100)
R3=F(1732,1000)
assert R3**2<3 and F(14142,10000)**2<2
assert (8+2*F(14142,10000))**2*(D*D-1)>D*D*F(22,7)**2
assert D*D-1<p<1-d*d and 4*(D-1)**2<3*m*m
# m<=w implies sigma/m>root(3)/2; s+m>root(3)
assert R3-m>D and R3/2+(R3-m)/2>1
assert R3-m>F(1733,2000) and F(1733,1000)**2>3
assert d*d+(d-m)**2+d*(d-m)>D*D
assert 3*(d-m)**2>D*D and 4-D*D>D*D
# T: exceptional tilt and ordinary-turn test
y=F(896,1000)
assert y*y-y+p<0 and 8*p<1
assert (1+y)/(2*D)>F(7,8)
u=F(551,1000)
assert u-u**3/6>D/2
assert F(113,100)/(2*D)>F(54,100)
assert 1-(u+F(27,1000))**2/2>F(83,100)
assert 1+2*y*F(54,100)*F(83,100)>F(18,10)
assert (D+1)*(1+1/y)-F(18,10)<F(254,100)
assert (D+1)/(2*D)>F(97,100)
assert 2*97**2>137**2 and y*R3>F(155,100)
assert F(55,100)*F(97,100)+F(155,100)*F(137,100)>F(265,100)
assert F(7,4)>F(11,7)
# R: radial alternative x^2 > sigma/2; contradiction from angle.
assert 2*F(113,100)**2-(1+D)>F(1,2)
assert F(695,1000)**2/2>(1+D)**2*(D-1)
print('exact scale, contact and angle margins: PASS')
# An oriented lifted component has four possibilities of a y-end:
# L/R at the first/second row; an ordinary component uses symbol 0.
# Track each internal step and ordinary jump explicitly, including row
# exchange when crossing the end of the projective half-period.
pairs=0; shared=[0,0]; wrap=[0,0]
for h in range(4,10):
    from itertools import combinations
    for z in range(2,h+1):
        for pos in combinations(range(h),z):
            for i,j in combinations(pos,2):
                assert i!=j
                for a,b in product(range(4),repeat=2):
                    ei,ej = i-a//2,j-b//2
                    pairs+=1
                    if ei%h!=ej%h:
                        assert len({('H',i,1),('H',i,2),('H',j,1),('H',j,2),
                                    ('J',ei%h),('J',ej%h)})==6
                        assert F(7,4)>F(22,7)/2
                    else:
                        assert (i+1)%h==j or (j+1)%h==i
                        assert (a//2)+(b//2)==1
                        kind=(a+b+(ei-ej)//h)%2
                        shared[kind]+=1
                        if ei!=ej: wrap[kind]+=1
assert shared[0]==shared[1] and wrap[0]==wrap[1]>0
print('marked nonsaver pairs incl signs:',pairs,'shared rows:',shared,'wrap:',wrap)
# Check one-sided reservations where only a subset of hinges avoids
# using any adjacent panel allowance; shared jumps are counted once.
tests=0
for z in range(2,101):
    for ell in range(z-1):
        for r in range(z-1-ell):
            budget=z-ell-r-2
            for i0 in range(budget//2+1):
                i1=budget-2*i0
                # Tightest possible value at fixed i0, as i1 increases.
                inc=4*i0+2*i1
                if r==0: assert inc-2*z<=-4-2*ell
                assert inc-(z-r)-(i0+i1+z+1)<=-5-2*ell-r
                tests+=1
print('protected count and deletion boundary states:',tests)
