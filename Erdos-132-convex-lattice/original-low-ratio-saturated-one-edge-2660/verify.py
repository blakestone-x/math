from fractions import Fraction as Q

D0=Q(13,12)
d0=Q(11,12)
p0=D0**2-1
assert Q(407,288)**2<2 and Q(407,288)>4/D0**2-2
assert D0**2<2*d0**2
assert d0**2>Q(3,4)
assert (1+p0)**2<3
assert Q(17,10)**2<3 and 2*(Q(3,2)-D0)==Q(5,6)
assert (1+Q(3,10))/2==Q(13,20)<Q(5,6)
print("Exact four-component scale, support endpoint and weighted single bounds.")

# Independently rationalize the adjacent-pivot low-sine square bounds.
assert D0<Q(6,5)
assert Q(5,6)>Q(9,10)**2
assert Q(34,100)>(Q(81,100)+Q(17,100)**2)*Q(1,5)
assert Q(117,100)**2-Q(81,100)<1
assert Q(6,5)*Q(117,100)-2*Q(9,10)*Q(4,5)<0
assert Q(6,5)**2-2<0
assert (Q(6,5)/2)**2+Q(4,5)**2==1
print("Exact adjacent-pivot endpoint margins; no round-to-nearest tests.")
