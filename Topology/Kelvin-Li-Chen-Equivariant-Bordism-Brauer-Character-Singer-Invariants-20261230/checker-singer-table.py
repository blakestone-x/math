from fractions import Fraction
from math import prod, factorial, isqrt

def f(j,k):
    return prod(2**k-2**i for i in range(j+1))//factorial(j+1)

def a(j,k):
    return sum((-1)**(k-j-1-s)*Fraction(prod(2**k-2**(j+i) for i in range(1,s+1)),factorial(s))
               for s in range(k-j))

def prime(n):
    return n>1 and all(n%d for d in range(2,isqrt(n)+1))
def order2(d):
    r=2%d
    n=1
    while r!=1:
        r=2*r%d
        n+=1
    return n

expect_D=[1,6,116,6537,1135804,644292963]
expect_E=[1,2,17,437,36639,10226873]
expect_E0=[0,0,5,213,23199,7560377]
for k in range(1,7):
    D=k*a(-1,k)+f(0,k)*a(0,k)+sum(Fraction(f(j,k),j+2)*a(j,k) for j in range(1,k))
    M=2**k-1
    inv=Fraction(1) if k==1 else Fraction(D-(-1)**k*k,M)+(-1)**k*sum(
        (Fraction(d-1,d) for d in range(3,k+2,2)
        if prime(d) and k%(d-1)==0 and order2(d)==d-1),Fraction(0))
    inv0=inv-Fraction(k*f(k-1,k),M)
    assert D==expect_D[k-1] and inv==expect_E[k-1] and inv0==expect_E0[k-1]
    assert D.denominator==inv.denominator==inv0.denominator==1
    print(k,int(D),int(inv),int(inv0))

