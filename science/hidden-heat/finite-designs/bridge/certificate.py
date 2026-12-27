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

def low_corner(U,after):
    # Restrict to [0,1/16] x [16-1/16,16] using exact Bernstein subdivision.
    R=[[F(comb(i,j)*15**(i-j),16**i) if j<=i else F(0)
        for j in range(P+1)] for i in range(P+1)]
    A=[row[:P+1] for row in U[-P-1:][::-1]]
    if after:
        T=matrix_product(matrix_product(R,A),list(zip(*R)))
    else:
        # Restrict only vertically, using the fourth column in the mesh.
        A=[row[3*P:4*P+1] for row in U[-P-1:][::-1]]
        T=matrix_product(R,A)
    return min(map(min,T))/S

def check(x,y,U,W,after,h=None):
    assert all(isinstance(t,F) for t in x+y)
    assert x[:5]==[0,1,2,F(11,4),F(47,16)] and x[-1]==32 and {3,4}.issubset(x)
    assert y[0]==0 and y[-2:]==[15,16] and {1,10,13,14}.issubset(y)
    assert x==sorted(set(x)) and y==sorted(set(y))
    for A in (U,W):
        assert len(A)==P*(len(y)-1)+1
        for row in A:
            assert len(row)==P*(len(x)-1)+1
            assert all(type(z) is int for z in row)
    assert h or not any(U[0])
    assert not any(W[-1]) and all(row[0]==row[-1]==0 for row in W)
    mass=Eu=Eq=F(0)
    for j,a in enumerate(y[:-1]):
        b=y[j+1]
        dy=b-a
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            if c<3:
                k=200 if a<14 else 1
            elif c<4:
                k=200 if after and 10<=a<13 else 1
            else:
                k=6 if a<1 else 200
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
    if h:
        assert type(h) is int and h>=1
        Eq+=F(16*16*32,h)
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            R=U[0][P*i:P*i+P+1]
            T=W[0][P*i:P*i+P+1]
            Eu+=dx*h*sum(a*b*G[i][j] for i,a in enumerate(R) for j,b in enumerate(R))/(D*S*S)
            Eq+=F(sum(a*b*H[i][j] for i,a in enumerate(T) for j,b in enumerate(T)),h*D*S*S)/dx
    gap=Eu-2*mass+Eq
    if h:
        assert h==10 and 0<=gap<F(2,1000)**2
        assert max(map(max,U))*1000<(6037 if after else 5278)*S
        assert low_corner(U,True)>F(6034 if after else 5275,1000)
        if not after:assert 2*mass-Eu>F(42063,10000)*512
        else:assert Eq<F(41256,10000)*512
        print(("After" if after else "Before"),"rational energy certificate passed for h=10.")
        return gap,(2*mass-Eu)/512,Eq/512
    assert 0<=gap< (F(3,1000) if after else F(2,1000))**2, float(gap)
    if not after:
        assert max(map(max,U))*1000<3254*S
        assert low_corner(U,after)>F(3249,1000)
        assert 2*mass-Eu>F(25275,10000)*512
    else:
        assert max(map(max,U))*1000<3943*S
        assert low_corner(U,after)>F(3940,1000)
        assert Eq<F(22704,10000)*512
    print(("After" if after else "Before"),"rational energy certificate passed.")
    return gap,(2*mass-Eu)/512,Eq/512

def conclusion():
    # The PDE estimates yielding these formulas are proved in README.md.
    upper=F(3254,1000)+3*F(2,1000)+F(1,512)
    lower=F(3940,1000)-3*F(3,1000)
    assert lower/upper>F(241,200)
    assert (F(3943,1000)+3*F(3,1000)+F(1,512))/(F(3249,1000)-3*F(2,1000))<F(122,100)
    assert F(22704,25275)<F(9,10)
    print("Peak after >",lower,"and before <",upper)
    print("20.5% < peak increase < 22%, mean decrease > 10%.")
    correction=F(17,4)*F(2,1000)
    assert (F(6034,1000)-correction)/(F(5278,1000)+correction+F(1,512))>F(1139,1000)
    assert (F(6037,1000)+correction+F(1,512))/(F(5275,1000)-correction)<F(115,100)
    assert F(41256,42063)<F(981,1000)
    print("h=10: 13.9% < peak increase < 15%, mean decrease > 1.9%.")
