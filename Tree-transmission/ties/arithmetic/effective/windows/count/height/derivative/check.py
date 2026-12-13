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

    # The nine-coordinate product. The denominators 2,3,8,2 divide 24.
    P,U=J-r*K,N-s*K
    lam=sy.Symbol("lam")
    L=4*P-3*U-lam
    v=(A*K,A*J+b/2,A*N+2*b/3,B*K,B*J+3*c/8,B*N+c/2,A,B,a)
    w=sy.symbols("w:9")
    def strip(j):
        return 4*(w[j+1]-r*w[j])-3*(w[j+2]-s*w[j])-lam*w[6+j//3]
    forms=sy.Matrix([w[0],w[3],strip(0),strip(3),
                     2*r*(w[1]-r*w[0])+2*s*(w[5]-s*w[3])+w[8],
                     w[1]-r*w[0],w[6],w[7],w[8]])
    det=sy.factor(forms.jacobian(w).det())
    assert det!=0
    vals=forms.subs(dict(zip(w,v)))
    assert sy.expand(vals[2]-A*L)==sy.expand(vals[3]-B*L)==0
    assert sy.expand(K*vals[4]+A*P**2+B*U**2+b*P+c*U+z-G0/9)==0
    print("Nine forms determinant",det,"and three small form identities verified.")

    alpha=(16*r-12*s-5)/3
    assert sy.expand(alpha/(2*r)+sy.Rational(1,2)-(38-5*r-12*r*s)/12)==0
    for i in (-1,1):
        assert sy.expand((alpha+i)/(2*s)+sy.Rational(1,2)
                         -(-27*1-5*s+16*r*s+3*i*s)/18)==0
    assert 2*(2**22)+13<2**24
    assert Rat(2**24+2**22+64,2**40)+Rat(1,2**58)<Rat(1,4096)
    assert 2**24+16+2**5<2**30
    print("Three cutoff shifts and fixed-point error margins verified.")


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
    assert 16*Rat(1,2**28)*2**20<=Rat(1,16)
    assert Rat(32,256)+Rat(96,256**2)<Rat(1,2)
    assert 2**28>64*48 and 162*2**29<2**37
    print("Disc, Jacobian perturbation and derivative cost verified.")


def dim(m):
    return 3*m*(m+1)//2+1


def wt(m):
    return sum(dim(i) for i in range(m))


def bound(m,l,q,C,expo):
    # l is the length of each jet at infinity.
    assert l>m and q>=1 and 4*l+q==6*m-7
    assert all(4*(l-1-i)>3*(m-2-i) for i in range(m-1))
    nf=4*comb(l+1,3)
    ng=2*l*(l-1)-dim(m-2)
    W=4*comb(l+2,4)-4*comb(l+1,4)-4*comb(l,3)+wt(m-2)-wt(m)+4*m
    n=nf+ng+dim(m)-4
    assert n==4*comb(l+2,3)+q
    p=comb(q,2)
    gain=(l-m)*q-p
    I=sum(comb(m-j+2,3) for j in range(3))
    J1=sum(j*comb(m-j+2,2) for j in range(3))
    assert 20**3<2**13 and Rat(5,2)**3<2**4 and 3**5<2**8
    cost=(Rat(13,3)*nf+3*ng+6*W+Rat(4,3)*I+Rat(8,5)*J1+
          q*((n*8*(l+4)**2).bit_length()+6*l)+(37+q.bit_length())*p)
    print("m,l,q =",m,l,q,"N,nf,ng,W,p,gain =",n,nf,ng,W,p,gain)
    print("    exponent",Rat(ng+p,gain),"binary cost",cost/gain)
    assert cost<C*gain and ng+p<=expo*gain


def constants():
    for params in ((16,21,5,2300,Rat(178,5)),(101,141,35,11200,Rat(1567,50)),
                   (250,351,89,27000,31),(1000,1409,357,107000,Rat(123,4))):
        bound(*params)
    assert 11200+Rat(1567,50)*18787<600000
    assert Rat(11200,600000)+Rat(1567,50*32)<1
    assert 1500+30*19949<600000 and Rat(1500,600000)+Rat(30,31)<1
    u=sy.Symbol("u")
    exp=(3-3*u/2+5*u**2/8)/(u/2-3*u*u/4)
    q0=(36-2*sy.sqrt(246))/13
    assert sy.simplify(exp.subs(u,q0)-15-sy.sqrt(246))==0
    assert sy.simplify(exp.diff(u).subs(u,q0))==0
    print("Census implications 18787 / 32 and 19949 / 31. Limiting exponent verified.")


if __name__=="__main__":
    assert __debug__
    identities()
    analytic()
    constants()
