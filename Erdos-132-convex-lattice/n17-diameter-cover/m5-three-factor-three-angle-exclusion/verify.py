
import sympy as S
from itertools import combinations
from fractions import Fraction as Q

x,y,z=S.symbols("x y z")
vals=(0,x,y,z)
def table(W,q):
    def d(i,j):return vals[min(abs(i-j),q-abs(i-j))]
    M=S.Matrix([[d(0,a)+d(0,b)-d(a,b) for b in W[1:]] for a in W[1:]])
    polys=[S.expand(M.extract(J,J).det().subs(x,1)) for J in combinations(range(4),3)]
    return S.groebner(polys,y,z,domain=S.QQ)

b6=table([0,1,2,3,4],6)
assert b6.contains(z*(z-1)**2*(z-4))
assert list(b6)==[
    y**2-2*y*z**2+4*y*z-2*y+z**3-z**2-z+1,
    y*z**3-2*y*z**2+y*z-3*z**3+6*z**2-3*z,
    z**4-6*z**3+9*z**2-4*z]
print("P6 midpoint shapes normalized at the step-one square:",[(1,1,0),(1,0,1),(1,3,4)])

u=S.symbols("u")
Phi=sum(u**j for j in range(7))
def norm(a):return S.rem(S.expand(a),Phi,u,domain=S.QQ)
pow=[norm(u**j) for j in range(7)]
def cj(a):return norm(a.subs(u,pow[6]))
tau=norm(sum(pow[j] for j in [1,2,4])-sum(pow[j] for j in [3,5,6]))
assert norm(tau**2)==-7 and cj(tau)==-tau
def chol(k,r):return 2-pow[(k*r)%7]-pow[(-k*r)%7]
trials=[((0,1,2,3,4),S.Rational(1,2),S.Integer(2)),
        ((0,1,2,3,5),S.Rational(1,2),S.Rational(1,4)),
        ((0,1,2,4,5),S.Integer(4),S.Integer(2))]
tot=0
for W,yr,zr in trials:
    B=table(W,7)
    zpol=B.polys[-1].as_expr()
    assert zpol.free_symbols=={z} and S.degree(zpol,z)==4
    ypol=B.polys[0].as_expr(); assert S.degree(ypol,y)==1
    assert ypol.coeff(y) in (1,2)
    spectra=[(yr,zr)]
    for r in (1,2,3):
        f=S.invert(chol(1,r),Phi,u)
        spectra.append((norm(chol(2,r)*f),norm(chol(3,r)*f)))
    assert len({v for w,v in spectra})==4
    # Horner substitution with reduction so we never build giant powers.
    for a,b in spectra:
        h=0
        for t in S.Poly(zpol,z).all_coeffs(): h=norm(h*b+t)
        assert h==0,(W,a,b,zpol)
        h=0
        for t in S.Poly(ypol,z).all_coeffs(): h=norm(h*b+t.subs(y,a))
        assert h==0,(W,a,b,ypol)
    print("P7 template / rational anomalous midpoint ratio:",W,(1,yr,zr))

    def d(i,j):
        return (0,1,yr,zr)[min(abs(i-j),7-abs(i-j))]
    # Translate midpoint 0 to 0, midpoint 1 to 1.  All real components
    # follow from the distance to this ordered pair.
    real={i:(d(0,i)+1-d(1,i))/2 for i in W}
    v=next(i for i in W if d(0,i)-real[i]**2>0)
    D=d(0,v)-real[v]**2
    fac=S.sqrt(D/7);assert fac.is_Rational
    imag={i:((d(0,i)+d(0,v)-d(i,v))/2-real[i]*real[v])/D for i in W}
    for sign in (1,-1):
        M={i:norm(real[i]+sign*imag[i]*fac*tau) for i in W}
        assert all(norm((M[i]-M[j])*cj(M[i]-M[j]))==d(i,j) for i,j in combinations(W,2))
        I={k:[] for k in (1,2,3)}
        for i,j in combinations(W,2):
            k=min(j-i,7-(j-i))
            I[k].append(norm((M[i]-M[j])**2*(pow[(-i)%7]+pow[(-j)%7])))
        Df=[norm(zp-Y[0]) for Y in I.values() for zp in Y[1:]]
        assert any(norm(a*cj(b)-cj(a)*b)!=0 for a,b in combinations(Df,2)),(W,sign)
        tot+=1
print("both orientations of anomalous P7 midpoint roots rejected by energy:",tot)

# The general exact identity separating the smallest cross-ring lengths
# for the aligned, regular P7 midpoint family.
c,w=S.symbols("c w");KK=1+2*c;A=4*(1-c*c)
E=c*(KK-w)-1+(A-1)*w;R=4*w-(KK-w)**2
D=2*(c+1)*(w-1)*((8*c**3-4*c**2-8*c+5)*w-1)
assert S.expand(E**2-(1-c*c)*R-D)==0
print("aligned P7 smallest cross-ring separation identity: verified")
