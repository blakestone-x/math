"""Compute the inverse pole-height moments as exact polynomials.
Requires SymPy. Optional argument gives the highest power to print.
"""
from functools import lru_cache
import sys
import sympy as sp

if not __debug__:
    raise RuntimeError("Enable assertions.")

p=sp.symbols('p')  # 2/pi
r=sp.Rational


@lru_cache(None)
def integral(k):
    # Coefficients of integral_0^A cos^(2k)u du as a series in A.
    def coefficient(j):
        v=sum(sp.binomial(2*k,l)*(2*k-2*l)**(2*j) for l in range(2*k+1))
        return (-1)**j*v/(4**k*sp.factorial(2*j+1))
    return coefficient


def moments(order):
    # Ordinary polynomial lists are indexed by powers of q.
    def zero():
        return [sp.S.Zero]*(order+1)
    def prod(a,b):
        result=zero()
        for j,u in enumerate(a):
            if u:
                for k,v in enumerate(b[:order+1-j]):
                    if v:
                        result[j+k]+=u*v
        return [sp.expand(t) for t in result]
    # P[l][j] gives the coefficient of q^j in A^l.
    A=zero()
    P=[zero() for _ in range(order+1)]
    P[0][0]=sp.S.One
    P[1]=A
    for j in range(1,order+1,2):
        d=(j-1)//2
        x=p*(sp.factorial2(2*d)/sp.factorial2(2*d+1))**2
        for k in range(1,d+1):
            x-=sp.binomial(2*k,k)/4**k*sum(
                integral(k)(l)*P[2*l+1][j-2*k] for l in range(d-k+1))
        A[j]=sp.expand(x)
        for l in range(2,min(j+2,order)+1):
            for a in range(l,j+2):
                if a<=order:
                    P[l][a]=sp.expand(sum(P[l-1][a-b]*A[b] for b in range(1,a+1,2)))
    # B=q cos A and T=arcsin B.
    B=zero()
    for j in range(1,order+1,2):
        B[j]=sp.expand(sum((-1)**k*P[2*k][j-1]/sp.factorial(2*k)
                           for k in range((j+1)//2)))
    T=zero()
    y=B
    b2=prod(B,B)
    for k in range((order+1)//2):
        w=sp.binomial(2*k,k)/(4**k*(2*k+1))
        for j in range(1,order+1,2):
            T[j]+=w*y[j]
        y=prod(y,b2)
    m,a=zero(),zero()
    for j in range(1,order+1,2):
        z=(-1)**((j-1)//2)*r(j,2)
        m[j],a[j]=sp.expand(z*T[j]),sp.expand(z*A[j])
    for j in range(2,order+1,2):
        m[j]=sp.expand(sum((m[k]+a[k])*(m[j-k]-a[j-k]) for k in range(1,j,2)))
    return m,a


if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 12
    assert n>=5
    m,a=moments(n)
    assert m[1:6]==[r(1,2), (1-p*p)/4, 3*p*p/4-r(1,4),
                    2*p*p/3-r(1,4),r(3,16)-35*p*p/72+5*p**4/48]
    assert a[1:6:2]==[p/2,p/12,5*p**3/12-113*p/720]
    print("p=2/pi, ordinary inverse moments and signed odd moments")
    for k in range(1,n+1):
        print(f"{k:2}  {str(m[k]):60} {a[k]}" if k%2 else f"{k:2}  {m[k]}")
