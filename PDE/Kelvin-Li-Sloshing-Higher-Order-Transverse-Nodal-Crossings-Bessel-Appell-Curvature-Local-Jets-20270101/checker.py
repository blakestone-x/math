"""Exact diagnostics for the log transform, using source semicircle integrals and independent rectangle formula. No numerical quadrature."""
from fractions import Fraction as F
from math import comb, factorial

def semicircle(a,b):
    assert (a+b)%2 == 1
    if b%2: return F(0)
    assert a%2 == 1
    h=(a-1)//2
    return 2*sum((F((-1)**i*comb(h,i),b+2*i+1) for i in range(h+1)), F(0))

def angular(m,ell):
    n=m+1
    result=[F(0)]*(n+1)
    for k in range(n//2+1):
        deg=n-2*k
        leg=F((-1)**k*factorial(2*n-2*k),2**n*factorial(k)*factorial(n-k)*factorial(deg))
        for j in range(deg+1):
            integral=semicircle(m-ell+deg-j,ell+j)
            for h in range(k+1):
                result[j+2*h] += leg*comb(deg,j)*comb(k,h)*integral/2
    return result

def rectangle(m,ell):
    out=[F(0)]*(m+2)
    a=m-ell
    for r in range(ell//2+1):
        out[ell-2*r] = F((-1)**r*comb(2*r,r),4**r)*comb(ell,2*r)*F(factorial(a)*factorial(2*r),factorial(a+2*r+1))
    return out

moments=coefficients=0
for m in range(16):
    for ell in range(m+1):
        x=angular(m,ell)
        y=rectangle(m,ell)
        assert x == y,(m,ell,x,y)
        moments+=1
        coefficients+=len(x)
print("PASS: %d monomial transforms; %d exact rational coefficients, m=0..15"%(moments,coefficients))

def catalan(k): return comb(2*k,k)//(k+1)
terms=0
for m in range(61):
    p=[F(0)]*(m+2)
    for k in range(m//2+1):
        p[m-2*k]=F((-1)**k*comb(m,2*k)*catalan(k),4**k)
    q=[F(0)]*(m+2)
    for ell,c in enumerate(p[:-1]):
        if c:
            for j,qj in enumerate(rectangle(m,ell)):
                q[j]+=c*qj
                terms+=1
    assert p==q,(m,p,q)
print("PASS: 61 canonical eigenpolynomials, m=0..60; %d exact coefficient accumulations"%terms)
count=terms=0
for m in range(41):
    for a in range(m+1):
        ell=m-a
        p=[F(0)]*(m+2)
        for k in range(ell//2+1):
            p[ell-2*k]=F((-1)**k*comb(ell,2*k)*factorial(a+1)*factorial(2*k),4**k*factorial(k)*factorial(a+k+1))
        q=[F(0)]*(m+2)
        for l,c in enumerate(p[:-1]):
            if c:
                for j,qj in enumerate(rectangle(m,l)):
                    q[j]+=c*qj
                    terms+=1
        assert [v/(a+1) for v in p]==q,(m,a,p,q)
        count+=1
print("PASS: %d full-spectrum eigenpolynomials m=0..40; %d exact coefficient accumulations"%(count,terms))
