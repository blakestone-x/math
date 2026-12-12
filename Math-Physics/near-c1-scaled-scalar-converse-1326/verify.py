"""Exact finite checks for the modular measure converse. Requires SymPy."""
from math import factorial as fac, gcd
from functools import lru_cache
from fractions import Fraction as F
import sympy as s

y,z,e,j,a,b,d=s.symbols('y z E J a b d',positive=True)
pi=s.pi
terms=0
for m in range(1,11):
    assert s.expand(sum(s.binomial(m,k)*(y+s.I*z)**(m-k)*(y-s.I*z)**k
                        for k in range(m+1))-(2*y)**m)==0
    # Remove the 2/sqrt(E^2-J^2) prefactor from the two gamma integrals.
    for k in range(m+1):
        l=m-k
        coeff=((2*pi*a*b/d**2)**m/fac(m) * s.binomial(m,k)/2**m *
               pi**(m+1)*(e-j)**k*(e+j)**l /
               (s.gamma(k+s.S.Half)*s.gamma(l+s.S.Half)))
        want=((4*pi**2*a*b/d**2)**m*(e-j)**k*(e+j)**l/(fac(2*k)*fac(2*l)))
        assert s.cancel(coeff-want)==0
        terms+=1
print("PASS: kernel expansion to degree 10 and",terms,"gamma/product coefficients.")

@lru_cache(None)
def ram(q,r):
    return q*int(r%q==0)-sum(ram(h,r%h) for h in s.divisors(q) if h<q)
cases=0
for q in range(1,101):
    for r in range(-q,q+1):
        assert ram(q,r%q)==sum(h*s.mobius(q//h) for h in s.divisors(gcd(q,r)))
        cases+=1
# For n>=3, n^-3 <= integral from n-1 to n of x^-3.
assert 1+F(1,8)+F(1,8)<2
print("PASS:",cases,"Ramanujan identities including J=0; zeta(3) < 2.")

x,w=s.symbols("x w")
for n in range(1,41):
    assert s.expand((x-1)*sum(x**k for k in range(n))-(x**n-1))==0
for m in range(11):
    assert s.expand(((x+w)**(2*m)+(x-w)**(2*m))/2 -
                    sum(s.binomial(2*m,2*k)*x**(2*k)*w**(2*m-2*k)
                        for k in range(m+1)))==0
print("PASS: integer dilation via geometric sums; even-series product identity.")

L,v=s.symbols('L v',positive=True)
B=1+L
assert s.expand(2*B-((1-a)*2*B+a*L)-a*(2+L))==0
assert s.expand(2*a+4*(1-a)/2)==2
assert s.simplify((s.exp(4*pi*a*v)-1)+(s.exp(-4*pi*a*v)-1) -
                  2*(s.cosh(4*pi*a*v)-1).rewrite(s.exp))==0
for m in range(1,31):
    u=F(2*(1+m),m)
    assert 2+m*(2-u)==0
print("PASS: clipping, circle subtraction and equality examples including delta_4.")
