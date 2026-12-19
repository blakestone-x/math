"""Formal coefficients of the nonlinear contact cost and its Fermi-only comparison. Requires SymPy."""
from functools import lru_cache
from math import factorial
import sympy as s

n=10  # highest power of y in the costs
h,P=s.symbols("h P")  # h=tanh(x/2), P=pi²

def mul(a,b,d=n-1):
    return [s.expand(sum(a[k]*b[j-k] for k in range(j+1))) for j in range(d)]
def inv(a):
    z=[s.S.One/a[0]]
    for j in range(1,len(a)):
        z.append(-s.expand(sum(z[j-k]*a[k] for k in range(1,j+1))/a[0]))
    return z

# Normalized integral of x^k w h^j, with w=-F' and integral x² w=pi²/3.
@lru_cache(None)
def W(k,j):
    assert k>=j+2
    if j==0:
        if k%2:return s.S.Zero
        return s.expand(6*(1-s.S(2)**(1-k))*factorial(k)*s.zeta(k)/s.pi**2).subs(s.pi**2,P)
    left=0 if j==1 else (j-1)*W(k,j-2)
    return s.expand((left+2*k*W(k-1,j-1))/(j+1))

# Lagrange inversion of sigma=(d+sinh(d)+h*(cosh(d)-1))/2.
g=[s.S.One]+[(h if j%2 else s.S.One)/(2*factorial(j+1)) for j in range(1,n-1)]
f=[(h if j%2 else s.S.One)/(2**j*factorial(j)) for j in range(n-1)]
G=inv(g)
A=mul(inv(f),inv(f))
Y=[s.S.Zero]
for k in range(1,n):
    A=mul(A,G)
    poly=s.Poly(A[k-1]/k,h)
    Y.append(s.expand(sum(coeff*W(k+1,j) for (j,),coeff in poly.terms())))

# Second Lagrange inversion of y=Y(t), with t=lambda/2.
G=inv(Y[1:])
A=[s.S.One]+[s.S.Zero]*(n-2)
J=[s.S.Zero]*(n+1)
for k in range(1,n):
    A=mul(A,G)
    J[k+1]=s.expand(2*A[k-1]/(k*(k+1)))

JF=[s.S.Zero]+[s.binomial(2*k,k)/s.S(2)**k-(k==0)*s.S.One for k in range(n)]
assert JF[2:4]==J[2:4]==[s.S.One,s.Rational(3,2)]
assert s.expand(JF[4]-J[4]-(7*P/15-1)/16)==0
print("P means pi². Normalize y=u/(pi²/3).")
for k in range(2,n+1):
    gap=s.factor(JF[k]-J[k])
    print(k,'J/(pi²/3)',s.factor(J[k]),'Fermi gap',gap,'~',gap.subs(P,s.pi**2).evalf(11))
