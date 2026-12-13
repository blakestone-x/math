"""Independent scalar and local corner checks for 2064 v2."""
from fractions import Fraction as F
from itertools import product

def q(i):
    return F(i,1000)

D,p,d=map(q,(1084,172,909))
rl,rh=map(q,(1732,1733))
assert rl**2<3<rh**2
# Repeated B.
assert q(120)*(rl-q(120))>p and rl-1>p
assert q(621)*(rl-q(120))>1
assert (1-q(120)**2/2)/D>q(850)
assert q(120)/(2*d)<q(70)
assert q(1003)**2*(1-q(70)**2)>1 and q(1003)/(2*d)<q(560)
assert 1/(2*rl)<q(560)*q(621)
lo = (1/(D+1)+F(1,2))/rh - q(560)*q(621)
assert lo>q(217)
assert D**2*3<4
assert q(300)-q(1850)**2*p > -q(290)
# Square of final upper comparison minus square of left side,
# after clearing positive denominators; constant term zero.
aa,bb,cc=map(q,(210,290,150))
coeffs=(6*aa-bb-6*cc,3*aa**2-2*aa*bb-3*cc**2,-aa*aa*bb)
assert coeffs[1]<0 and coeffs[2]<0
lower=sum(t*p**j for j,t in enumerate(coeffs))
assert lower>q(59)
assert q(210)<q(200)*rl
print("repeated B: angular surplus >",lo,"times p; last square margin >",lower,"times p")
# Seam comparison, recomputed using independent slightly looser
# rational high/low endpoints for the quadratic denominator.
A,u,v=map(q,(962,866,694))
b=q(540)
assert A**2<1-b*b/4 and u**2<F(3,4)
assert v**2 < 1-b*b/4-F(4,9)
ell=b/(A+u)
B=A-ell*b/2
assert ell<q(300) and B>q(881)
assert 1+ell**2-2*B+p<0
assert B**2-(1+ell**2)*p>(1/q(610)-B)**2
# denominator A+u and A+v are both <=2. For a positive
# correction, take independent sign corners in the two cases.
for loB,hiB in zip((0,q(260),q(330),q(400)),(q(260),q(330),q(400),q(540))):
    k=max(q(663),1-(p+2*hiB*hiB)/(2*A*A))
    z=min(1/(2+k),p/(2*loB) if loB else 1)
    C=max(q(610)*q(680)*hiB**2*(1-k),
          q(1220)*z*max(0,q(1760)*z-loB/2))
    assert C < k/(1+k)-(1-k)
    z=min(F(1,2),p/(2*loB) if loB else 1)
    C0=max(q(610)*q(1100)*hiB**2*(1-k),
           q(1220)*q(1100)*z*z)
    assert C0<2*k-1
    print("b",loB,hiB,"both strict")
# EE rows in the repaired account, counting only guaranteed free
# participants. 0/1 effective exemptions are possible with one
# incoming unit, none with two. Repetitions cannot be receipts.
for u,r,k in product((1,2),range(4),(0,1)):
    if k>2-u: continue
    for shared in ((0,1) if r==2 else (0,)):
        repeats=2 if r==3 else shared
        forced=k if r==2 and not shared else 0
        free=u+max(repeats,forced)
        assert r+k+u<=2+free
print("EE receipt rows pass")
