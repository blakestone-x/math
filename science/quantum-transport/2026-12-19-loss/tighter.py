"""Direct elastic upper bound at the smaller heat cap of the adverse example.

Run in a release folder alongside 2026-12-19-matched-heat.
Alternatively pass the path to that folder as the first argument.
"""
from pathlib import Path
from fractions import Fraction as F
from math import factorial
import sys
source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-matched-heat'
sys.path.insert(0,str(source))
from heat_intervals import positive

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

# For v<=1 the unconstrained direct power increases throughout this range.
f,L,_=positive(F(1))
assert f.hi<L.lo and L.hi<F('.31327')

# At v>=1 set the heat price to 1/60. The unconstrained upper endpoint
# x=58v for this linear objective loses at most 4*price*exp(-30*v)
# on replacing the finite-window integral by the infinite-window integral.
price=F(1,60)
factor=1-2*price
assert sum(F(30**j,factorial(j)) for j in range(61))>10**13
tail=4*price/10**13
def slope(v):
    f,L,_=positive(v)
    return (1+price)*L-factor*v*f

lo,hi=F(1),F(2)
assert slope(lo).lo>0>slope(hi).hi
for _ in range(50):
    m=(lo+hi)/2
    t=slope(m)
    if t.lo>0:
        lo=m
    else:
        assert t.hi<0
        hi=m
_,L,_=positive(lo)
_,_,D=positive(hi)
cap=F('1.474')
upper=factor*hi*L.hi-3*price*D.lo+price*cap+tail
print('maximizing bias for dual bound',float(lo),float(hi))
print('power upper at heat cap 1.474',float(upper))
assert upper<F('.31593')<F('.3161')

# At maximal electrical costs the same witness also loses the smaller-cap
# comparison against an explicit direct step at v=1.203.
v=F('1.203')
_,L,D=positive(v)
p=v*L
q=2*p+3*D
costly=F('.999')*F('.3163')-F('.0001')
assert costly<F('.31589')<p.lo
assert q.hi<F('1.473')
print('with costs upper',float(costly),'direct P Q',float(p.lo),float(q.hi))
