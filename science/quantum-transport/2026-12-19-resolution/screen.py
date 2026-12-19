"""Rational sample bounds for samples.md. Reuses the calibration checks."""
from fractions import Fraction as F
from calibrate import root, density, f, ideal, Box

if not __debug__:
    raise RuntimeError('Enable assertions')


def twice_atanh(t):
    # Positive series, remainder bounded geometrically.
    assert 0<t<1
    q = sum(2*t**(2*j+1)/(2*j+1) for j in range(40))
    return Box(q,q+2*t**81/(81*(1-t*t)))


log20 = 4*twice_atanh(F(1,3))+twice_atanh(F(1,9))
log20.inside('2.99573227','2.99573228')
v = ideal
k = density(f(v))/2


def sign(t):
    C,H = f(v-t),f(v-t/2)
    return C-H+t*(density(C)-density(H)/2)-2*k*t


t = root('5.77575510', sign, F('1e-8'))
t.inside('5.77575508','5.77575512')
dB = (f(v-t)-f(v-t/2))/(t*k)-1
dB.inside('3.927713','3.927714')
Bstar = t*t*dB
Bstar.inside('131.02595','131.02596')
print('PASS unique thermal shift t_B in (5.77575508,5.77575512)')
print('PASS excess d_B in (3.927713,3.927714), B_* in (131.02595,131.02596)')

B = F('.30')
s = F('.15')
U = 2*v
leading = Bstar*log20/(s*s*U*U)
leading.inside('414.5273','414.5275')
print('PASS asymptotic sample count times delta^2 in (414.5273,414.5275)')
lam = U/999
x = B*lam
x.inside('0','0.002')
eps = F('.002')
assert (x/(1-x)).hi < eps
pmin = lam*lam*s*s*(1-eps)/Bstar
palt = lam*lam*s*s*(1+eps)/Bstar
eta = (1+eps)/dB
# The chosen rare mass gives the required fraction of the variance.
# The central two-point law has enough range to compensate the mean.
assert (t/lam).lo>B
assert palt.hi<eta.lo<eta.hi<1
mean = palt*t/(lam*(1-palt))
radius2 = s*s*(1-eta)/(1-palt)
assert (mean*mean).hi < radius2.lo and radius2.hi < B*B
assert 0<pmin.lo<palt.hi<1
assert (log20/pmin).hi<415000000
assert (log20*(1-palt)/palt).lo>412000000
print('PASS delta=0.001 requires more than 412000000 and at most 415000000 samples')
