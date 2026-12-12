"""Supplementary exact checks of critical.md. Python standard library."""
from math import comb, factorial as fac
from fractions import Fraction as F

for n in range(3, 33):
    N = n + 1
    h = F(1, N)
    # Integrate the squares directly, without recurrence or quadrature.
    c = [F((-1)**j*comb(N,j+1), fac(j)) for j in range(N)]
    for j in range(N):
        d = c[j+1] if j < n else 0
        assert (j+1)*(j+2)*d + (n-j)*c[j] == 0
    mu = [sum(a*b*fac(i+j+k+1) for i,a in enumerate(c)
              for j,b in enumerate(c))/N**(k+1) for k in range(5)]
    centered = [sum(comb(j,i)*(-2)**(j-i)*mu[i] for i in range(j+1))
                for j in range(5)]
    assert centered == [1, 0, 2, 4*h*h, 6+18*h*h]
    assert 32*mu[1]-32*mu[2]+10*mu[3]-mu[4] == 2-10*h*h >= 1
print("PASS direct factorial integration, Laguerre ODE and four moments n=3..32")

assert F(1,12)/64 == F(1,768) and F(1,4)/64 == F(1,256)
# Radii decrease linearly in v on [0,4].
for v in [0, 4]:
    delta = v - F(8,3)
    a = F(1,3)-delta/32
    assert F(1,4) <= a <= F(1,2)
    assert -3 + F(9,8)*v == F(9,8)*delta
assert F(1,4)*F(1,2)/F(3,2)**3 == F(1,27)
assert 27*4 < 9*16  # pi < 4
assert F(1,2)/(1-F(1,2))**2 == 2
assert F(9,8)/32 - F(16,2)/32**2 == F(7,256)
assert F(7,256)*F(1,3)**2 == F(7,2304)
assert 12**2 * 768 < 512**2
assert F(512,1024) == F(1,2)
assert F(7,256)*16**2/7 == 1
print("PASS checkpoint, Gaussian and exceptional-window constants")
