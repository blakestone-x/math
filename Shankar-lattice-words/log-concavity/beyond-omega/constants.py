"""Exact rational checks for the scalar bounds in the proof."""
from fractions import Fraction as F
from math import factorial
if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


def invexp(x):
    return 1/sum(x**i/factorial(i) for i in range(90))


# Machin's identity. The next term bounds each alternating remainder.
def arctan(m):
    total=sum(F((-1)**i,m**(2*i+1)*(2*i+1)) for i in range(10))
    return total,total+F(1,21*m**21)


p,P=F(314159,100000),F(314160,100000)
a,A=arctan(5)
b,B=arctan(239)
assert p<16*a-4*B<16*A-4*b<P
assert F(7978,10000)**2<2/P<2/p<F(79789,100000)**2
assert 2*F(39894,100000)<F(79789,100000)
assert F(39894,100000)**2<1/(2*P)

# Complex fourth derivative and Gaussian integrals.
g=F(11,24)
assert -8+F(25,4)<0 and F(3,4)**-2==F(16,9)
I0=F(1310,1000)
assert I0**2>P/(4*g)
I1=1/(2*g)
I2=I0/(2*g)
I3=I1/g
tail=25*invexp(25*g)
assert 25*g>1
ca=(F(2,11)*I0+2*F(16,9)*I2/24)/p+(1/g+2/(25*p))*tail
da=I1/(3*p)
cs=(F(1,23)*I1+F(16,9)*I3/24)/p+(F(24,23)+1/(25*p))*tail
ds=I2/(6*p)
for desc,t,bound in [('absolute 1/v',ca,16),('absolute skew',da,12),
                     ('sign 1/v',cs,8),('sign skew',ds,8)]:
    assert t<F(bound,100)
    print(desc,'upper in millionths',1+int(t*10**6),'target',10000*bound)
for i in range(2,10):
    assert F(12,5)**2*(2*i-3)<2*i*(2*i-1)
for i in range(1,14):
    assert F(12,5)**2*(2*i-1)<2*i*(2*i+1)
print('Gaussian series coefficients and positive intermediate values pass.')

a=F(973,1000)
assert a*(1-a)*F(149,147)**2<F(28,1000)
assert F(1155,10000)**2>F(1,75)
assert F(207,206)<F(150,149)
assert 97*(430-97)>75*430
assert F(75,74)*F(4,3)<F(136,100)
assert (2*a+F(28,1000)*F(2,149))*F(150,149)+F(136,100)<F(380,100)
assert F(5,4)**2*9<75*(1-F(1,430))**2
assert F(6,100)>F(1155,10000)/2
assert 24*F(506,100)**3*invexp(F(977,1000)*F(494,100)**2)/8<F(1,10**6)
assert F(3,5)-2*F(977,1000)*F(494,100)<-8
assert F(2*141,2**141)<F(1,10**6)
assert 142*(430-142)>95*430
assert F(143,142)**3 * F(8,9)<1
assert (F(4,27)*142**3*F(8,9)**141)**2<F(3,100000)**2*95**3
assert -2*20+3+30<0 and -2*3+3<0
print('Taylor bound for normalization, coverage, endpoints, tails and correction pass.')
