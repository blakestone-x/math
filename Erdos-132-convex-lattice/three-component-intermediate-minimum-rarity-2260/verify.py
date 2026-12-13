"""Rational margins and finite bookkeeping checks only."""
from fractions import Fraction as Q
from itertools import product
D=Q(1155,1000)
z=D-1
r=Q(1732,1000)
assert 3*D**2>4 and r**2<3<Q(1733,1000)**2
assert r-z>max(D,4*z)
# sqrt(1-m^2/4) >= 1-m^2/4 > 1-(1-sqrt(3)/2)m.
assert z/4<1-Q(1733,2000)
assert 2*(1-z)**2>D**2
assert (D+2*z)**2< Q(20,9)
assert 2*(1-z*z)>1
assert Q(8,100)-Q(8,100)**3/6>z/2
assert Q(25,100)-Q(25,100)**3/6>z # asin(m)<.25<pi/12
assert Q(3,2)*r/2>Q(8,100) # derivative bound
print("rational scalar checks: pass")
# For t cycle steps each state is zero, ordinary, or marked.
# The sole nominal failure of the coarse length test is separated
# in the proof by forbidden geometry.
cases=0
for t in range(1,11):
    for states in product(range(3),repeat=t):
        for j in range(5):
            if t==1 and j<states[0]:continue
            failed=sum(states)>3*t+j-3
            assert failed==(t==2 and j==0 and states==(2,2))
            cases+=1
print("bounded face tests:",cases)
# Each support list has N disjoint linked pairs. A path break
# may be inside an end pair, or between successive pairs.
# Count only breaks between successive pairs; they pay one each.
cases=0
for N in range(1,13):
    for choices in product(range(3),repeat=N-1):
        # 0 means no break, otherwise 1 or 2 intervening breaks.
        C=1+sum(choices)
        marks=choices.count(0)
        assert N<=C+marks
        cases+=1
print("linked interval accounts:",cases)
