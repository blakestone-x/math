"""Rational arithmetic for weighted packet kernels and certificate margins."""
from math import comb,factorial
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('Enable assertions')

length=10**9
ratio=Q(1,10**30) # upper bound for packet length / density
M,L,H=2*10**6,5*10**7,2*10**11
beta=2*10**8
assert 2*beta*ratio+Q('.01')<=Q('.02') and beta>2*L
assert Q('.02')/length<Q("1e-8")
assert Q(10001,9999)**26<Q('1.01')
# exp(t) <= 1/(1-t) for 0 <= t < 1.
W=Q(100,99)
assert Q('1.01')*W<2 and W**2*(4+2*3)<40
# Inverse temperature and logit derivatives on the clipped state space
t=Q('.3')
assert 4/(2*t**3)<75 and 3*16/(4*t**5)+166/(2*t**3)<8100
assert 4+75*4<=310 and 8+150+8100*4<=33000
assert 310*8<=2500 and (310**2+33000)*8<=1200000
assert (16*310+8*75)*8<=100000

def integral(j):
    return 4*sum(comb(j,k)*factorial(k)*2**k for k in range(j+1))
i,j,k=[integral(n) for n in (1,2,3)]
assert (i,j,k)==(12,52,316)
assert 8*40*300*i<M and 8*40*2500*j<L and 8*40*1200000*k<H
error=100*ratio*L*M+Q(8*(300+3*300)*i,4*length**2)
d_error=100*ratio*(2*L*L+H*M)+Q(8*(100000+3*2500)*j,4*length**2)
assert error<Q('1e-12') and d_error<Q('1e-10')
print('value error',error,'< 1e-12')
print('derivative error',d_error,'< 1e-10')

# Rounded-up original tail log entries, also valid for the product contact.
scale=Q('.000067')
assert Q('1.814e-6')+Q('1e-12')/scale<Q('1.9e-6')
assert Q('.992e-6')+Q('1e-12')/scale<Q('1.1e-6')
assert Q('.000310')+Q('1e-10')/scale<Q('.00032')
assert Q('1.033e-10')+Q('1e-12')<Q('1.1e-10')
print('field, derivative and current margins passed')
