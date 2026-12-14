"""Exact rational controls for the analytic proof of 2836."""
from fractions import Fraction as Q
from itertools import product

# Common original support-normal width and the D < 11/10 half-turn.
assert Q(31623,10000)**2 > 10 and Q(1732,1000)**2 < 3
assert Q(7,6)+Q(31623,10000) < Q(5,2)*Q(1732,1000)
assert 1-Q(213,500)**2/2 > Q(10,11)
assert Q(3,10)**2 < Q(1,11) and Q(7,5)**2 < 2
assert 4*Q(213,500)+(2+2*Q(7,5))*Q(3,10) > Q(22,7)
print("original support-normal width and two nonstar direction scale: exact")

# Small-span bounds and strict endpoint inequalities for the acute wings.
x=Q(1,6)
assert (x-x**3/6)**2 > Q(11,400)
assert 1-Q(11,400) > Q(49,50)**2
assert Q(11,200)/Q(99,25)==Q(1,72)
mmax=Q(51,500)
assert Q(72,710)<mmax
rmin=Q(499,500)
assert 1-mmax/72>rmin
Lmin=Q(112,125)
assert rmin-mmax==Lmin
thetaA=Q(29,84)
assert Q(22,7)/12+x/2==thetaA
thetaZ=Q(57,1000)
assert mmax/(2*Lmin)==Q(51,896)<thetaZ-thetaZ**3/6
theta=Q(403,1000)
assert thetaA+thetaZ<theta
assert theta-theta**3/6+theta**5/120 < Q(393,1000)
assert (1-thetaA**2/2)*(1-theta**2/2)/13 > Q(66,1000)
assert 2*Lmin>Q(327,500)
assert 1+Lmin**2-Q(327,500)*Lmin > Q(11,10)**2
print("central 60-degree exclusion and strict signed scalar margins: exact")

def independence(order):
    L=order-2
    return max(sum(b) for b in product((0,1),repeat=L)
               if not any(x*y for x,y in zip(b,b[1:])))

roster=[]
for a,b in ((4,4),(4,5),(5,5)):
    assert (a-2)//2+(b-2)//2==2
    max_u=independence(a)+independence(b)-2
    assert max_u==a+b-8
    roster.append((a,b,max_u))
# If u=2 and e=2, each charged mate is terminal in its own P5.
mates=list(product((0,1),(2,4)))
assert all(i!=j or abs(v-w)!=1 for z,(i,v) in enumerate(mates)
           for j,w in mates[z+1:])
assert roster==[(4,4,0),(4,5,1),(5,5,2)]
print("retained order rows 4/4, 4/5, 5/5: hidden caps 0, 1, 2; no adjacent two-charge P5 mates")
