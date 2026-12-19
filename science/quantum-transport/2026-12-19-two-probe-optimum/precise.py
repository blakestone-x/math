"""Refine the optimal value by stationarity using the local contraction box."""
from pathlib import Path
import sys
if not __debug__: raise RuntimeError("Enable assertions")
sys.path.insert(0,str(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-local'))
from certify import data,root_box,value,box,pm,logistic,primitive,hull,Q,Q0

# Refine the direct heat independently of the original 84 bisections.
l,h=Q(1),Q(5,4)
for t,sign in ((l,1),(h,-1)):
    z=box(t)
    assert (sign*(-primitive(z)[0]-z*logistic(z))).l>0
for k in range(107):
    z=box((l+h)/2)
    derivative=-primitive(z)[0]-z*logistic(z)
    if derivative.l>0:
        l=(l+h)/2
    else:
        assert derivative.h<0
        h=(l+h)/2
x=hull(l,h)
A,B=primitive(x)
direct=-x*A
heat=2*direct+3*(x*A-B)
assert Q0.l<=heat.l<=heat.h<=Q0.h

# Recompute the center with the sharper heat interval in the multiplier term.
import certify
Y,_=data()
X,_=root_box(Y,'1e-19')
certify.Q0=heat
V,_,_=value(Y)
_,_,H=value(X)
# The gradient at the actual root vanishes. Use Taylor on the segment to Y.
q=pm('1e-19')
V+=q*q*sum(abs(x) for row in H for x in row)/2
print('Power in units of 1e-38',V.l,V.h)
gain=100*(V/direct-1)
print('Gain percentage in units of 1e-38',gain.l,gain.h)
V.bracket('.370380774061530942713074135615765','.370380774061530942713074135615766')
gain.bracket('17.080646249580038078026342055668','17.080646249580038078026342055669')
