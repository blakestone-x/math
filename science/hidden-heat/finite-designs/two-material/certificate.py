"""Rational verification for the two rectangular conductors. Use ordinary Python 3.10+."""
from fractions import Fraction as F
from math import comb, lcm
if not __debug__:
    raise RuntimeError("Assertions must be enabled")

P = 6
S = 10**10

def gram(p,i,j):
    if min(i,j)<0 or max(i,j)>p:
        return F(0)
    return F(comb(p,i)*comb(p,j),(2*p+1)*comb(2*p,i+j))

def stiffness(p,i,j):
    return p*p*(gram(p-1,i,j)+gram(p-1,i-1,j-1)
                -gram(p-1,i-1,j)-gram(p-1,i,j-1))

def tables():
    n=range(P+1)
    G,H=([[f(P,i,j) for j in n] for i in n] for f in (gram,stiffness))
    D=lcm(*(v.denominator for A in [G,H] for row in A for v in row))
    return D,*([ [int(v*D) for v in row] for row in A] for A in (G,H))

D,G,H=tables()

def matrix_product(A,B):
    C=list(zip(*B))
    return [[sum(a*b for a,b in zip(row,col)) for col in C] for row in A]

def energy(Z,dx,dy):
    def quadratic(A,B):
        T=matrix_product(matrix_product(A,Z),B)
        return sum(t*z for row1,row2 in zip(T,Z) for t,z in zip(row1,row2))
    return (quadratic(G,H)*dy/dx+quadratic(H,G)*dx/dy)/(D*S)**2

def low_corner(U):
    # Restrict to [0,1/16] x [16-1/16,16] using exact Bernstein subdivision.
    R=[[F(comb(i,j)*15**(i-j),16**i) if j<=i else F(0)
        for j in range(P+1)] for i in range(P+1)]
    A=[row[:P+1] for row in U[-P-1:][::-1]]
    T=matrix_product(matrix_product(R,A),list(zip(*R)))
    return min(map(min,T))/S

def check(x,y,U,W,after):
    assert all(isinstance(t,F) for t in x+y)
    assert x[:2]==[0,1] and x[-2:]==[31,32] and {4,6}.issubset(x)
    assert y[0]==0 and y[-2:]==[15,16] and {1,8,12}.issubset(y)
    assert x==sorted(set(x)) and y==sorted(set(y))
    for A in (U,W):
        assert len(A)==P*(len(y)-1)+1
        for row in A:
            assert len(row)==P*(len(x)-1)+1
            assert all(type(z) is int for z in row)
    assert not any(U[0])
    assert not any(W[-1]) and all(row[0]==row[-1]==0 for row in W)
    mass=Eu=Eq=F(0)
    for j,a in enumerate(y[:-1]):
        b=y[j+1]
        dy=b-a
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            if c<4:
                k=20 if a<12 else 1
            elif c<6:
                k=20 if after and 8<=a<12 else 1
            else:
                k=1 if a<1 else 20
            def block(A):
                return [row[P*i:P*i+P+1] for row in A[P*j:P*j+P+1]]
            C=block(U)
            T=block(W)
            mass+=dx*dy*sum(map(sum,C))/(S*(P+1)**2)
            Eu+=k*energy(C,dx,dy)
            # q=(W_y, y-16-W_x). Integrate the affine term and cross product.
            linear=dy*sum((row[-1]-row[0])*(a-16+dy*(l+1)/(P+2))
                          for l,row in enumerate(T))/(S*(P+1))
            constant=dx*((b-16)**3-(a-16)**3)/3
            Eq+=(energy(T,dx,dy)-2*linear+constant)/k
    gap=Eu-2*mass+Eq
    assert 0<=gap<F(6,1000)**2
    if not after:
        assert max(map(max,U))*1000<19913*S
        assert 2*mass-Eu>F(15672,1000)*512
    else:
        assert low_corner(U)>F(21023,1000)
        assert Eq<F(14968,1000)*512
    print(("After" if after else "Before"),"rational energy certificate passed.")
    return gap,(2*mass-Eu)/512,Eq/512

def conclusion():
    upper=F(19913,1000)+3*F(6,1000)+F(1,512)
    lower=F(21023,1000)-3*F(6,1000)
    assert lower/upper>F(10537,10000)
    assert F(14968,15672)<F(956,1000)
    print("Peak after >",lower,"and before <",upper)
    print("Peak increase > 5.37%, mean decrease > 4.4%.")
