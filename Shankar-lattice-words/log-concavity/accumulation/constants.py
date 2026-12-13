"""Scalar inequalities in the analytic proof. Python 3.10 or later."""
from fractions import Fraction as F
from math import factorial
if not __debug__:
    raise RuntimeError('Keep assertions enabled.')


def invexp(x):
    return 1/sum(x**i/factorial(i) for i in range(90))


assert F(1155,10000)**2 > F(1,75)
assert F(31,32)**32*F(149,147) < F(9692,10000)**32
assert F(207,206)<F(150,149)
assert F(75,74)*F(4,3)<F(136,100)
assert F(19384,10000)*F(150,149)+F(136,100)<F(380,100)
assert F(5,4)**2*9 < F(75)*(1-F(1,430))**2
assert F(6,100) > F(1155,10000)/2
assert 24*F(506,100)**3*invexp(F(977,1000)*F(494,100)**2)/8 < F(1,10**6)
assert F(3,5)-2*F(977,1000)*F(494,100) < -8
assert F(2*141,2**141) < F(1,10**6)
assert 142*(430-142)>95*430
assert F(143,142)**3 * F(8,9) < 1
assert (F(4,27)*142**3*F(8,9)**141)**2 < F(3,100000)**2*95**3
assert -2*F(2,100000)+3*F(1,10**6)+F(3,100000) < 0
print('Mean-value bound, central coverage, endpoints, tails and correction pass.')

# Gaussian integral after w=2 sin(t/2). For u in [0,1],
# (1+u/6)^2(1-u/4)-1 = u(1/12-u/18-u^2/144) >= 0.
assert F(1,12)-F(1,18)-F(1,144)>0
assert 1/(2*F(314,100)) < F(3991,10000)**2
assert F(3991,10000)*(1+F(1,96))+4*invexp(F(8)) < F(405,1000)
print('Tilted point constant 0.405 passes.')


def integral(m,degree,g,c):
    result = F(0)
    for i in range(degree+1):
        j = m+2*i+1
        result += (-g)**i/factorial(i)*(F(2**j,j)-c*F(2**(j+2),j+2))
    return result


# t is a lower bound on root variance. Each original exponential
# is enclosed by its Taylor polynomials of orders 15 and 16.
for t,cut,C,D in [(4,F(3,2),305,24),(5,F(3,4),356,25),
                   (5,F(1),344,24),(5,F(5,4),329,22),(5,F(3,2),311,19)]:
    g=F(t*t,2*(t*t-1))
    e=g/(3*t)
    c=(cut+4*e)**2/12
    assert 4*c<1
    base=F(785 if t==4 else 789,1000)
    assert F(7,11)*(1-F(1,4*t*t))**2 > base**2
    i0=integral(0,15,g,c)
    i2=integral(2,16,g,c)
    assert i0>F(C,1000)*F(355,113)
    assert e*i2<F(D,1000)*i0
    print('Phase row',t*t,cut,C,D,'passes.')
