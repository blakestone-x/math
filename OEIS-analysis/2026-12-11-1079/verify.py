#!/usr/bin/env python3
"""Exact checks for the convergent large-color expansion of A242249."""
from fractions import Fraction
from math import comb
import sympy as s
k,u,a,v=s.symbols('k u a v')
N=20
A=[s.Integer(0),s.Integer(1)]
for n in range(2,N+1):
    A.append(s.expand(k*sum(sum(d*A[d] for d in s.divisors(j))*A[n-j] for j in range(1,n))/(n-1)))
for n in range(1,N+1):
    p=s.Poly(k*A[n],k)
    assert p.degree()==n and all(c>=0 for c in p.all_coeffs())
    assert p.eval(1)<=s.catalan(n-1)
# Independent Euler-product construction, no divisor recurrence.
for colors in range(1,9):
    aa=[0]*(N+1); aa[1]=1
    for n in range(2,N+1):
        f=[0]*n;f[0]=1
        for j in range(1,n):
            b=colors*aa[j]
            g=[0]*n
            for r in range((n-1)//j+1):
                c=comb(b+r-1,r) if b else int(r==0)
                for h in range(n-r*j):g[h+r*j]+=f[h]*c
            f=g
        aa[n]=f[n-1]
    assert aa==[int(p.subs(k,colors)) for p in A]
print('PASS: 160 coefficient checks against independent Euler products; positivity and Catalan bounds through n=20')
M=3
H=s.Integer(0)
for n in range(1,M+1):
    for j in range(2,M//n+2):
        term=s.Poly(s.expand(k*A[n]).subs(k,1/u)*u**(j*n)*v**(j*n)/j,u)
        H+=sum(c*u**p[0] for p,c in term.terms() if p[0]<=M)
H=s.expand(H)
expected=u*v**2/2+u**2*(v**4/2+v**3/3)+u**3*(3*v**6/4+v**4/4)
assert s.expand(H-expected)==0
c=s.symbols('c1:4'); S=sum(c[i-1]*u**i for i in range(1,M+1))
rhs=s.series(H.subs(v,a*s.exp(-S)),u,0,M+1).removeO().expand()
sol={}
for i in range(1,M+1):sol[c[i-1]]=s.solve((rhs-S).coeff(u,i).subs(sol),c[i-1])[0]
assert all(s.expand(sol[x]-y)==0 for x,y in {c[0]:a**2/2,c[1]:a**3/3,c[2]:a**4/4-5*a**5/6}.items())
S=S.subs(sol)
D=s.expand(s.series(s.exp(S),u,0,4).removeO()/a/u)
expectedD=1/(a*u)+a/2+(a**2/3+a**3/8)*u+(a**3/4-2*a**4/3+a**5/48)*u**2
assert s.expand(D-expectedD)==0
print('PASS: exact symbolic truncated implicit equation and displayed Laurent coefficients')
B=s.series((v*s.diff(H,v)).subs(v,a*s.exp(-S)),u,0,3).removeO().expand()
W=s.series(s.sqrt(1+B),u,0,3).removeO().expand()
assert s.expand(W-(1+a**2*u/2+(a**3/2+3*a**4/8)*u**2))==0
print('PASS: exact amplitude corrections through u^2')
print('S =',S)
print('d =',D,'+ O(u^3), a=exp(-1)')
# Numerical illustrations, not the proof or a rigorous error bound.
import mpmath as mp
mp.mp.dps=50
for colors,quoted in [(10,'27.3718979186642404090999595'),(100,'272.0126359583480733207362718'),(200,'543.8405620978790523837823296')]:
    aa=1/mp.e
    approx=mp.e*colors+aa/2+(aa**2/3+aa**3/8)/colors+(aa**3/4-2*aa**4/3+aa**5/48)/colors**2
    print('OEIS comparison k=%s residual=%s (illustration only)'%(colors,mp.nstr(mp.mpf(quoted)-approx,20)))
