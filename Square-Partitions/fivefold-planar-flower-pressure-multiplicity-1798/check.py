"""Exact angular-moment checks for fivefold pressure overlap. Python 3 + SymPy."""
import sympy as s

def zero(f):
    e=s.cancel(f)
    assert e == 0, e

# Differentiate B(w,0,X,Y); the derivative is
# (X+Y - (1-w(X+Y))*(X/(1-wX)+Y/(1-wY))/2) / sqrt(1-t).
X,Y,w=s.symbols("X Y w")
t=2*w*(X+Y)/3+w**2*(X-Y)**2/3
inv=s.expand(sum(s.binomial(2*j,j)*t**j/4**j for j in range(6)))
m=[inv.coeff(w,i) for i in range(6)]
a0=X+Y
d=[a0/2]+[(a0*(X**j+Y**j)-X**(j+1)-Y**(j+1))/2 for j in range(1,6)]
Ck=[None]+[s.expand(sum(d[j]*m[k-1-j] for j in range(k))/k) for k in range(1,7)]
for k in range(1,7):
    print("C%d =" % k,s.factor(Ck[k]))
Nk=[None]+[s.expand(-X**2*s.diff(Ck[j],X)-Y**2*s.diff(Ck[j],Y)
                   +(X-Y)**2*m[j-1]) for j in range(1,6)]

# Construction and first correction.
star=(2,-2,-1,1,-1,1)
ring=list(zip(star,star[1:]+star[:1]))
def cyc(f):
    return sum(f.subs({X:u,Y:v}) for u,v in ring)
assert [cyc(f) for f in Ck[1:]]==[0,0,0,0,0,-s.Rational(7,3)]
assert [cyc(f) for f in Nk[1:]]==[18,0,36,0,142]
J=s.zeros(6)
for k in range(5):
    for j,(u,v) in enumerate(ring):
        for z,l in ((X,j),(Y,(j+1)%6)):
            J[k,l]+=s.diff(Ck[k+1],z).subs({X:u,Y:v})
J[5,0],J[5,1]=1,-1
assert J.det()==s.Rational(320,3)
S=s.Symbol("S")
P,Q,R=6-7*S/10,-11+7*S/15,-4+7*S/30
corr=s.Matrix([P,P,Q,R,R,Q])
assert s.simplify(J*corr-s.Matrix([-18,0,-36,0,-142+7*S/3,0]))==s.zeros(6,1)
print("star moments, correction and Jacobian",J, "det =",J.det())

# Symmetric ternary reduction. C denotes an inner product, not Ck.
A,B,C,U,V,W,T,r=s.symbols("A B C U V W T r")
G4=72*A*r**2+4*C**2-24*T*r+120*V*r+63*r**4
G5=(192*A*C*r+33*A*U-61*A*W-6*C*T+540*C*r**3+468*U*r**2+45*W*r**2)
G6=(-4*A**3+7020*A**2*r**2+540*A*C**2-810*A*T*r+10530*A*V*r+29160*A*r**4
    +11340*C**2*r**2+4500*C*U*r-3240*T*V-2430*T*r**3+168*U**2+1440*U*W
    +58320*V*r**3+19683*r**6)
G7=A*V**2-2*C*U*V+B*U**2-A**2*(A*B-C**2)/6
a,b,d,e=s.symbols("a b d e")
I=(a,b,-a-b)
K=(d,e,-d-e)
def mom(i,j):
    return s.expand(sum(x**i*y**j for x,y in zip(I,K)))
repl={A:mom(2,0),B:mom(0,2),C:mom(1,1),U:mom(3,0),
      V:mom(2,1),W:mom(1,2),T:mom(0,3)}
for eq in [A*W-2*C*V+B*U,A*T-2*C*W+B*V,G7]:
    zero(eq.subs(repl))
vec=[I[j%3]+(-1)**j*(r+K[j%3]) for j in range(6)]
def calc(k):
    return s.expand(sum(Ck[k].subs({X:vec[j],Y:vec[(j+1)%6]}) for j in range(6)))
base=s.expand((B-A/3-3*r*r).subs(repl))
zero(calc(2)-base)
zero(calc(3)+4*(3*C*r+U-3*W).subs(repl)/9)
for k,g,mul in [(4,G4,36),(5,G5,81),(6,G6,2187)]:
    zero(s.rem(s.expand(mul*calc(k)+g.subs(repl)),base,r))
print("zero-sum triples: (6)-(8) pass")

# r=0 gives C=W=U=0, T=-V/3, V^2=A^3/18.
zero(s.expand(G6.subs({C:0,W:0,U:0,r:0,T:-V/3})).subs(V**2,A**3/18)-56*A**3)

# r=1, A>0. Rational substitutions before passing to q=C^2.
B0=A/3+3
W0=(2*C*V+3*B0*C)/(A+3*B0)
U0=3*W0-3*C
T0=(2*C*W0-B0*V)/A
def sub9(g):
    return s.cancel(g.subs({W:W0,U:U0,T:T0,B:B0,r:1}))
Z=32*A*A+162*A+81-12*C*C
num=144*A**3+8*A*A*C*C+774*A*A-12*A*C*C+567*A-432*C*C
zero(A*(2*A+9)*sub9(G4)-8*Z*V-num)
def sub10(g):
    return s.cancel(sub9(g).subs(V,-num/(8*Z)))
q=s.Symbol("q")
def even(f):
    f=s.Poly(s.cancel(f),A,C,domain=s.QQ)
    assert all(j%2==0 for (i,j),coef in f.terms())
    return sum(coef*A**i*q**(j//2) for (i,j),coef in f.terms())
f5=even(4*Z*sub10(G5)/C)
f6=even(8*Z**2*sub10(G6))
f7=even(-576*Z**2*sub10(G7)/A**2)
zero(f5-(48*q**2+(-160*A**2-10224*A+35424)*q+
         11456*A**3-43128*A**2+270540*A+184437))
print("two-variable reduction (9)-(11) pass")

def check_gcd(f,g,want):
    p=s.Poly(f,A,domain=s.QQ)
    q0=s.Poly(g,A,domain=s.QQ)
    while not q0.is_zero:
        p,q0=q0,p.rem(q0)
    assert p.monic()==s.Poly(want,A,domain=s.QQ).monic()
    print("gcd up to scale:",s.factor(want))

check_gcd(f6.subs(q,0),f7.subs(q,0),(2*A+9)**2)
aa,bb,cc=s.Poly(f5,q).all_coeffs()
assert aa==48
def reduce_q(f):
    mu,nu=s.Poly(s.rem(f,f5,q),q).all_coeffs()
    return mu,nu,s.expand(cc*mu**2-bb*mu*nu+aa*nu**2)
m6,n6,R6=reduce_q(f6)
m7,n7,R7=reduce_q(f7)
H=16*A**3+93*A**2-783*A-486
check_gcd(R6,R7,H**2)
check_gcd(m6,H,1)
zero(s.rem(s.expand(m6*(32*A**2+162*A+81)+12*n6),H,A))
print("divisibility in (12) pass")
