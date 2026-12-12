"""Rational Gaussian and Bernstein checks; elementary log brackets."""
from fractions import Fraction as F
from math import comb, factorial

piL,piH=F(314,100),F(22,7)
def exp_partial(x,n):
    return sum(x**j/factorial(j) for j in range(n+1))
def exp_upper(x,n):
    assert 0<x<n+2
    return exp_partial(x,n)+x**(n+1)/factorial(n+1)/(1-x/(n+2))
assert exp_upper(F(69,100),8)<2<exp_partial(F(7,10),8)
assert exp_partial(F(232,100),12)>10
assert 64*F(7,10)/2**16<F(1,1000)
assert 128*F(7,10)/2**10<F(1,10)
assert 256*F(69,100)>88
assert 1-F(1,176)>F(99,100)
assert 1-F(141,400)>F(64,100)
assert F(64,100)*F(99,100)/2-F(2,10)-F(1,10)>F(1,1000)
assert 64*24<40**2
assert 100*F(156,100)**2/(piL*100)<F(78,100)
K,N,Q=10000,100,2
assert 1/(F(100)*K*Q**2*N)<F(1,100)
assert 4*piH*F(1,100)/K**2<F(1,100)  # 2a/X via a<=s/(100K), s<1
x=F(112,100)
assert F(141,100)*piH/4<x
assert 1-x+x*x/4-x**3/36>0 and x/2<1
print("PASS: Gaussian damping, tails, sign and dimension bounds")

a,b=F(260,100),F(714,100)
assert a<=F(42,10)**2*F(59,100)/4
assert b>=F(45,10)**2*F(141,100)/4
assert b<9**2
c=[(-1)**j*(1+F(1,2*4**j))/factorial(j)**2 for j in range(9)]
p=[sum(c[i]*comb(i,k)*a**(i-k)*(b-a)**k for i in range(k,9))
   for k in range(9)]
beta=[sum(p[k]*F(comb(j,k),comb(8,k)) for k in range(j+1))
      for j in range(9)]
bound=[102,241,306,323,307,271,205,165,125]
for v,n in zip(beta,bound):
    assert v<=-F(n,1000)<-F(1,10)
# Recover all monomial coefficients from the Bernstein polynomial.
for k in range(9):
    assert p[k]==sum(beta[j]*comb(8,j)*comb(8-j,k-j)*(-1)**(k-j)
                     for j in range(k+1))
print("PASS: Bernstein upper bounds x1000",[-n for n in bound])
assert F(K+2,1)/(F(4,10)*K)**2<F(1,1000)
assert -F(1,10)+F(16,10)*F(1,1000)<-F(98,1000)
print("PASS: full normalized derivative below -0.098")
