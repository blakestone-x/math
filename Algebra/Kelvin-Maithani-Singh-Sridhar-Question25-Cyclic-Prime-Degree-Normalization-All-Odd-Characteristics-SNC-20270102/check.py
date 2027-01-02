#!/usr/bin/env python3
"""Exact symbolic consistency checks for the MSS cyclic normalization proof.
These checks are not a substitute for the all-p determinant argument."""
import sympy as s
x,y,z,w=s.symbols("x y z w")
count=0
for p in list(s.primerange(3,44)):
    P=x**p-x*y**(p-1)
    h=z*(x**(p-1)-y**(p-1))
    def zero(expr):
        return s.Poly(expr,x,y,z,w,modulus=p).is_zero
    assert zero(s.prod(x-a*y for a in range(p))-P); count+=1
    assert zero(x*h-z*P); count+=1
    # Clearing denominators in translated AS equation:
    assert zero(z**p*(x**p-P)-z**p*x*y**(p-1)); count+=1
    e=[max(j-1,0) for j in range(p)]
    assert all((j*(p-1))//p==e[j] for j in range(p))
    assert len({j*(p-1)%p for j in range(p)})==p
    assert sum(e)==(p-1)*(p-2)//2; count+=3
    # Translation and row normalization numerator identity (all j>=1).
    for j in range(1,p):
        for ell in range(j,p):
            # P**(ell-j)*(z/x)**(ell-j)=h**(ell-j)
            # without expanding massive powers, test base identity and exponent equality.
            assert e[ell]-e[j]==ell-j
            count+=1
    # At highest-minus-one, the y denominator exponent is exactly one.
    assert p-2-e[p-2]==1; count+=1
# Exact characteristic-three cube checks in k[x,y,z,w]/(w^3-P^2 y^2 w-z^3P^2).
p=3
P=x**3-x*y**2
F=w**3-P**2*y**2*w-z**3*P**2
def zmod(expr):
    # F is monic in w; remainder computed over Z[x,y,z] then reduce mod 3.
    rem=s.rem(expr,F,w)
    return s.Poly(rem,x,y,z,w,modulus=3).is_zero
V3=P*y**4*w**2+2*z**3*P*y**2*w+z**6*P
U3=x**3*P*y*w**2-x*z**3*P*y*w+z**6*x**2*y
assert zmod(w**6-P**3*V3); count+=1
# Clear denominator P^3 y^3 in u^3.
assert zmod((x*w**2-2*z*w*P+z**2*x**2*P)**3-P**3*y**3*U3); count+=1
# Explicit coaction top coefficient checks by clearing y and P.
T=s.symbols("T")
W=w+P*y*T
assert s.expand(s.expand(W**2).coeff(T,2)-P**2*y**2)==0; count+=1
assert s.expand(s.expand(x*W**2-2*z*P*W+z**2*x**2*P).coeff(T,2)-x*P**2*y**2)==0; count+=1
print(f"PASS: {count} exact symbolic and integer checks; primes 3 through 43, cubic cube and coaction identities.")

