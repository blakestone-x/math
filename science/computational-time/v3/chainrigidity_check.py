"""Finite formula checks for chainrigidity.md. Python 3.10+, standard library only.

The calculations are about exact order probabilities, not Monte Carlo samples.
"""
from math import exp,log,pi,sqrt,lgamma,comb,factorial
from fractions import Fraction as F
def log_C(j,D):
    d=D-1
    return lgamma(D*(j+1))+d/2*log(pi)+lgamma(D*j/2+1)-lgamma(D*j/2+1+d/2)
def lorentz(k,D):
    return lgamma(k+1)+k*log_C(1,D)-log_C(k,D)-(k-1)*log_C(0,D)
def orthant(k,D):
    return (1-D)*lgamma(k+1)
def product(k,D):
    # One additional ray times a (D-1)-dimensional Lorentz cone.
    return lorentz(k,D-1)-lgamma(k+1)
def square(k,D):
    # Central interval of the 3D cone over a square.
    assert D==3
    return k*log(1.5)+2*lgamma(2*k+1)-3*lgamma(k+1)-lgamma(3*k+1)
def convolution(k,r):
    fac=factorial
    return F(fac(2*k),fac(k)**4)*sum(comb(k,j)*r**(k-j)*(1-r)**(2*k+j)
            *F(fac(k+j),fac(2*k+j)*2**j) for j in range(k+1))
def prob(k,r):
    return factorial(k)*convolution(k,r)/convolution(1,r)**k
def endpoint(D):
    d=D-1
    return exp(D/2*log(D)-lgamma(D)-d/2*log(pi)+lgamma(1+d/2))
def scaled(logp,k,D):
    return exp(logp(2*k,D)-2*logp(k,D) + (D-1)*(k*log(4)-.5*log(pi*k)))
assert abs(exp(lorentz(2,4))-.1)<1e-12
assert abs(endpoint(4)-2/pi)<1e-12
for k in range(1,13):
    assert prob(k,F(0))==F(factorial(k)*3**k*comb(2*k,k)**2,2**k*factorial(3*k))
    assert abs(log(float(prob(k,F(0))))-square(k,3))<1e-12
assert prob(4,F(0))!=prob(4,F(1,2))
print('Square cone, P4 exact at center and halfway to a corner:',prob(4,F(0)),prob(4,F(1,2)))
print('model D scaled ratios at k=8, 128, 2048, 32768, predicted limit')
for model,D,limit in [(lorentz,d,endpoint(d)) for d in (2,3,4,5,8)] + [
                  (orthant,4,1.),(product,4,endpoint(3)),(square,3,sqrt(3)/2)]:
    vals=[scaled(model,k,D) for k in (8,128,2048,32768)]
    print(model.__name__, D,*[f'{x:.8f}' for x in vals+[limit]])
    assert abs(vals[-1]/limit-1)<0.00015
print('Chain checks passed. Large k values use floating point log-gamma arithmetic.')
