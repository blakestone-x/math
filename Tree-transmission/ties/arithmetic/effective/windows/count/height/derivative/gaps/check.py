"""Exact bounds and identities. No floating point comparisons or matrix of size N."""
from fractions import Fraction as Rat
from itertools import product
from math import comb

import sympy as sy

x, y, t, X, Y, d, e, h = sy.symbols("x y t X Y d e h")
A, B, a, b, c, z = sy.symbols("A B a b c z")
K, J, N = sy.symbols("K J N")
r, s = sy.sqrt(2), sy.sqrt(3)
R, S = sy.symbols("R S")
shifts = [(i, j, k) for i,j in product((0,1),repeat=2) for k in range(-18-i,3+i)]
f = (2*x**3-y**3-4*x+3*y
     + t*(3*h+14+4*x+12*y-64*x*x+48*x*y)
     + 3*t*t*(18*d-7*h-42+(18*e+8*h+144)*x-(9*d+12*h+132)*y)
     + 18*t**3*(h*h+6*h-27*e))
g = A*(x*x-2)+B*(y*y-3)+3*t*(a+b*x+c*y)+9*t*t*z
D = sy.expand(f.diff(x)*g.diff(y)-f.diff(y)*g.diff(x))
aff = {x:J/K,y:N/K,t:1/(3*K)}
F0 = sy.expand((3*K)**3*f.subs(aff))
G0 = sy.expand((3*K)**2*g.subs(aff))


def identities():
    assert sy.expand(G0-9*(A*(J*J-2*K*K)+B*(N*N-3*K*K)+a*K+b*J+c*N+z))==0
    assert all(v.is_Integer for p in (F0,G0) for v in sy.Poly(p).coeffs())
    assert sy.expand(D.subs({x:r,y:s,t:0})-4*(4*s*B+3*r*A))==0
    dK = F0.diff(J)*G0.diff(N)-F0.diff(N)*G0.diff(J)
    assert sy.expand(-dK/(3*K**2)+81*K*D.subs(aff))==0
    print("Integral affine polynomials and tangent formula verified.")

    alpha=(16*r-12*s-5)/3
    assert sy.expand(alpha/(2*r)+sy.Rational(1,2)-(38-5*r-12*r*s)/12)==0
    for i in (-1,1):
        assert sy.expand((alpha+i)/(2*s)+sy.Rational(1,2)
                         -(-27*1-5*s+16*r*s+3*i*s)/18)==0
    unit=Rat(2,2**44)
    assert unit*(2**28+2**26+80)<Rat(1,4096)
    assert unit*16<Rat(1,2048)
    assert (2**26+1)*2+12<2**28
    assert (2**28+20)*(1+Rat(1,2**100))+2**80*Rat(7,2**128)+2<2**30
    assert 1+Rat(16*(2**44+1),2**64)<16
    assert Rat(16*(2**44+1),2**256)<Rat(1,2**200)
    print("Three cutoff shifts, recursive error and fixed-point margins verified.")


def local_data(poly):
    # Return expansion in X=x-r,Y=y-s,t and the four radical coordinates.
    ans={}
    for (i,j,l,m,n),coef in sy.Poly(poly.subs({x:R+X,y:S+Y}),X,Y,t,R,S).terms():
        ix=(i,j,l,m%2+2*(n%2))
        ans[ix]=ans.get(ix,0)+coef*2**(m//2)*3**(n//2)
    return [(key,coef) for key,coef in ans.items() if coef!=0]


def estimates(poly,subs):
    cn=rem=gradient=0
    for (i,j,l,k),p in poly:
        v=int(p.xreplace(subs))
        # Worst basis multiplier is rs. Use 1,r,s,rs <= 1,2,2,3 at the embedding.
        cn+=Rat(v*(1,2,3,6)[k],64**l)**2
        total=i+j+l
        assert total>=1
        if total>=2:
            h0=Rat(abs(v)*(1,2,2,3)[k]*16**(i+j),64**(total-2))
            rem+=h0
            gradient+=h0*Rat(i+j,16)
    return cn,rem,gradient


def analytic():
    for name,pol,letters,tests,cap in (
        ("f",f,(d,e,h),shifts,20),
        ("g/H",g,(A,B,a,b,c,z),product((-1,1),repeat=6),8)):
        data=local_data(pol)
        vals=[estimates(data,dict(zip(letters,row))) for row in tests]
        M,T,U=map(max,zip(*vals))
        print(name,"cases",len(vals),"norm^2, remainder, gradient",M,T,U)
        assert M<cap**2 and T<2**20 and U<2**20
    assert 20+Rat(162,64**3)<21 and 21**2<2**9
    assert 16*(Rat(2**20,2**30)+Rat(162*48,2**60))<Rat(1,16)
    assert Rat(32,256)+Rat(96,256**2)<Rat(1,2)
    assert 2**30>64*48 and 162*2**31<2**39
    print("Uniform disc, scaled column norm and derivative cost verified.")


def quintic():
    # Maximum coefficient sums for t^j in f, on |x|,|y| <= 2.
    def caps(poly):
        upper=[]
        for row in shifts:
            terms=sy.Poly(poly.xreplace(dict(zip((d,e,h),row))),x,y).terms()
            upper.append((sum(abs(C)*2**(i+j) for (i,j),C in terms),
                          sum(abs(C)*(i+j)*2**(i+j)//2 for (i,j),C in terms)))
        return tuple(map(max,zip(*upper)))
    P=[caps(f.coeff(t,j)) for j in range(1,4)]
    print("Quintic coefficient sums (value, gradient)",P)
    assert sum(v for v,_ in P)+162<2**15 and sum(v for _,v in P)<2**15
    assert 24**4<2**20 and 24*6<=2**8
    z=Rat(1,2**20)
    assert 2**8*(16*z*z+Rat(2**15,2**56))<z
    assert 2**8*(32*z+Rat(2**15,2**56))<1
    assert 2**20*2**56<2**80
    assert 2*sy.factorial(37)*4**37<2**230
    assert 30*80+230+240*120<32000
    assert 30//3+240*4==970
    print("Quintic scale, octic determinant, powers 30 and 970 verified.")


def dim(m):
    return 3*m*(m+1)//2+1


def wt(m):
    return sum(dim(i) for i in range(m))


def bounds(m,l,degree,hexp,uexp):
    q=m*degree-(7 if degree==6 else 3)-4*l
    assert l>m and q>=1 and degree in (5,6)
    omitted=6*m-3-4*l-q
    assert omitted==(4 if degree==6 else m)
    assert all(4*(l-1-i)>3*(m-2-i) for i in range(m-1))
    nf=4*comb(l+1,3)
    ng=2*l*(l-1)-dim(m-2)
    W=4*comb(l+2,4)-4*comb(l+1,4)-4*comb(l,3)+wt(m-2)-wt(m)+omitted*m
    n=nf+ng+dim(m)-omitted
    assert n==4*comb(l+2,3)+q
    p=comb(q,2)
    gain=(l-m)*q-p
    I=sum(comb(m-j+2,3) for j in range(3))
    J1=sum(j*comb(m-j+2,2) for j in range(3))
    assert Rat(5,2)**3<2**4 and 3**5<2**8
    cost=(Rat(9,2)*nf+3*ng+6*W+Rat(4,3)*I+Rat(8,5)*J1+
          q*((n*8*(l+4)**2).bit_length()+6*l)+(39+q.bit_length())*p)
    ucost=Rat(W+l*q,3)+Rat(p,2)
    print("degree,m,l,q,omitted =",degree,m,l,q,omitted)
    print("    N,nf,ng,W,p,gain =",n,nf,ng,W,p,gain)
    print("    H,U,binary cost =",ng+p,ucost,cost)
    assert gain>0 and cost<78000*gain and ng+p<=hexp*gain and ucost<=uexp*gain


def implications():
    T=25000000
    gamma=Rat(68969,2241)
    bounds(700,986,6,gamma,Rat(32,5))
    bounds(250,301,5,69,19)
    assert 78000+gamma*809787<T
    assert (78000+gamma*809788)>=T
    assert Rat(78000,T)+gamma/31+Rat(32,5*34000)<1
    assert Rat(32000,T)+Rat(30,31)+Rat(970,34000)<1
    assert Rat(78000,T)+Rat(69,140)+Rat(19,38)<1
    assert 2616814349+2614765526==5231579875
    assert 275167181+275141644==550308825
    print("Census totals, height threshold 809787, both gap implications verified.")


if __name__=="__main__":
    assert __debug__
    identities()
    analytic()
    quintic()
    implications()
