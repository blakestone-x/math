"""Exact finite identities; b is a rational stand-in for an exponential."""
from fractions import Fraction as F
from math import factorial as fac
from itertools import product

if not __debug__:
    raise RuntimeError("Use unoptimized Python")

def autocorrelation():
    count=0
    for d in range(1,70):
        wave=[1]*d+[-1]*d
        for j in range(-2*d,2*d+1):
            # Exact on these shifts, since both functions are constant on mesh cells.
            v=F(sum(x*wave[(i+j)%(2*d)] for i,x in enumerate(wave)),2*d)
            assert v==1-4*min(F(j,2*d)%1,(-F(j,2*d))%1)
            count+=1
    print("triangle correlation integrals",count)

def torus():
    count=0
    for m,d in product((1,2,3),(1,2,4)):
        n=2*m*d
        L=[(-1)**(i//d) for i in range(n)]
        for a in (-2,1,2): # scaled density 2+a*s*s
            A=[[2+a*x*y for x in L] for y in L]
            assert all(sum(u)==2*n for u in A)
            for i,j in product(range(n),repeat=2):
                C=sum(A[x][y]*A[(x+i)%n][(y+j)%n] for x,y in product(range(n),repeat=2))
                def corr(t):
                    return 1-4*min(F(t,2*d)%1,(-F(t,2*d))%1)
                assert C==n*n*(4+a*a*corr(i)*corr(j))
                count+=1
    print("toroidal product integrals",count)

def laplace():
    count=0
    for h,b in product((F(1,5),F(1,2),F(1),F(3),F(13,4)),
                       (F(1,11),F(2,7),F(1,2),F(5,6))):
        # h=1/(2c); C(c y)=1-2y/h on [0,h], then antisymmetric translates.
        # Substitute b for exp(-h) after symbolic integration, not before.
        def E(j): return h**j/fac(j)
        def J(j): return 1-b*sum(E(i) for i in range(j+1))
        L=[]
        for j in range(21):
            piece=J(j)-2*(j+1)*J(j+1)/h
            L.append((piece-b*sum(E(j-i)*L[i] for i in range(j)))/(1+b))
        # A(z)=sum L_j z^j = G(1-z,c)/(1-z)
        # Verify coefficients of (1-z)^2(1+b exp(hz))A(z).
        def den(j): return int(j==0)+b*E(j) if j>=0 else 0
        def rhs(j): return den(j)-den(j-1)-2/h*(int(j==0)-b*E(j))
        for j in range(len(L)):
            assert sum((den(j-i)-2*den(j-i-1)+den(j-i-2))*L[i] for i in range(j+1))==rhs(j)
            count+=1
        assert L[0]==1-2*(1-b)/(h*(1+b))
    print("half-period Laplace coefficient checks",count)

if __name__=='__main__':
    autocorrelation()
    torus()
    laplace()
