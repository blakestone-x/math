"""Finite exact normalization checks for asymptotic.md. SymPy 1.14.0."""
from math import factorial, comb

import sympy as S

x, v, t = S.symbols("x v t")
E, inv = [1], [1/(x-1)]  # inv[k] = sum r**k x**(-r), r >= 1.
for k in range(1, 13):
    E.append(S.expand(k*x*E[-1] + x*(1-x)*S.diff(E[-1],x)))
    inv.append(S.cancel(-x*S.diff(inv[-1],x)))
    assert S.cancel(E[-1] - (x-1)**(k+1)*inv[-1]) == 0

for n in range(1, 13):
    prod = S.Integer(1)
    F = prod
    for j in range(1,n):
        prod *= 1-S.Rational(j,n)
        F += prod*v**j/(factorial(j)*factorial(j+1))
    assert S.expand(n*F - S.assoc_laguerre(n-1,1,-v/n)) == 0
    a = [0]+[S.Rational(comb(n-1,k-1),factorial(k))*t**(n-k) for k in range(1,n+1)]
    assert S.cancel(sum(a[k]*x**k for k in range(1,n+1))
                    - t**(n-1)*x*F.subs(v,n*x/t)) == 0
    rhs = sum(F.coeff(v,k-1)*(n*(x-1))**(k-1)*t**(n-k)
              *S.cancel((x-1)**2*inv[k]) for k in range(1,n+1))
    assert S.cancel(sum(a[k]*E[k] for k in range(1,n+1))
                    - rhs) == 0
print("PASS inversion, F normalization and Laguerre input for n=1..12")

p, u, s, rho = S.symbols("p u s rho",positive=True)
saddle = p**2 - s*u**2*(1-rho*p)
assert S.cancel(p*s*(p/s-u**2*(1/p-rho))-saddle) == 0
assert S.cancel((p/s).subs(s,p**2/(u**2*(1-rho*p))) - u**2*(1/p-rho)) == 0
assert S.diff(u**2*(1/p-rho),p) == -u**2/p**2
for r in range(1,65):
    b = (S.sqrt(r+1)+S.sqrt(r))/2
    assert S.expand(2*(S.sqrt(r+1)-S.sqrt(r))*b-1) == 0
print("PASS exponential saddle identity and first 64 vertical crossings")
