"""Exact symbolic verification of the fourth-order equal-weight race coefficient.
Run with Python 3 + SymPy (tested 1.14.0). No floating point.
"""
import sympy as sp
R=sp.Rational
n,a,S,C0,bU,bV,BU,BV,cU,cV,A3U,A3V,B2U,B2V,CU,CV,dU,dV=sp.symbols(
    'n a S C0 bU bV BU BV cU cV A3U A3V B2U B2V CU CV dU dV')
N2=n*(n-1)/2; N3=n*(n-1)*(n-2)/6; N4=n*(n-1)*(n-2)*(n-3)/24
AU=bU+S; AV=bV+S
A2U=C0+BU-(a-n+1)*bU-cU
A2V=C0+BV-(a-n+1)*bV-cV

def mul(A,B,N=6):
    return [sp.expand(sum((A[i]*B[k-i] for i in range(k+1)
                  if i<len(A) and k-i<len(B)),sp.S(0))) for k in range(N)]
def add(A,B,N=6):
    return [sp.expand((A[k] if k<len(A) else 0)+(B[k] if k<len(B) else 0)) for k in range(N)]
def scale(A,b): return [sp.expand(b*x) for x in A]
def powr(A,i,N=6):
    Z=[sp.S(1)]
    for _ in range(i): Z=mul(Z,A,N)
    return Z
def shift(A,k): return [0]*k+A
def inv(A):
    A=list(map(sp.sympify,A))
    Z=[1/A[0]]
    for k in range(1,len(A)):Z.append(sp.expand(-sum(A[i]*Z[k-i] for i in range(1,k+1))/A[0]))
    return Z

def Hpoly(AA,B,C,D,X):
    # H(1+x)=1+u[a(u)+b(u)x+c(u)x^2+d(u)x^3+...]
    return add([1,a,AA[0],AA[1],AA[2]],
           shift(add(add(mul(B,X),mul(C,powr(X,2))),mul(D,powr(X,3))),1))
def Hprime(B,C,D,X):
    return shift(add(add(B,scale(mul(C,X),2)),scale(mul(D,powr(X,2)),3)),1)
AVV=[AV,A2V,A3V]; AUU=[AU,A2U,A3U]
BVv=[bV,BV,B2V]; BUu=[bU,BU,B2U]; CVv=[cV,CV]; CUu=[cU,CU]

# Root x of x H_V(1+x)=u(1+x)^n, through degree 5.
X=[0,1,0,0,0,0]
for k in range(2,6):
    HV=Hpoly(AVV,BVv,CVv,[dV],X)
    rhs=shift(add(add(add([1],scale(X,n)),scale(powr(X,2),N2)),
                  add(scale(powr(X,3),N3),scale(powr(X,4),N4))),1)
    X[k]=sp.expand(rhs[k]-mul(X,HV)[k])
Y=add(add(X,scale(powr(X,2),-1)),
      add(powr(X,3),add(scale(powr(X,4),-1),powr(X,5))))
Lam=add(add(add([1],scale(X,n)),scale(powr(X,2),N2)),
        add(scale(powr(X,3),N3),scale(powr(X,4),N4)))
HU=Hpoly(AUU,BUu,CUu,[dU],scale(Y,-1))
T=mul(mul(Y[1:],Lam),HU)[:5]
HV=Hpoly(AVV,BVv,CVv,[dV],X)[:5]
Hp=Hprime(BVv,CVv,[dV],X)[:5]
D=add(add([1],scale(Y,-n)),mul(mul(X,Hp),inv(HV)))[:5]
P=mul(mul(add([2],scale(Y,-1))[:5],inv(add([1],T,N=5)),N=5),inv(D),N=5)
s2=lambda z:z*(z+1)*(2*z+1)/6
assert sp.expand(P[0]-1)==0 and P[1]==0 and P[2]==0
assert sp.expand(P[3]+2*cV+bV-s2(n-1))==0

# Separate mixed profile data in outer quadratic coefficient.
Uset={bU,BU,cU,A3U,B2U,CU,dU}; Vset={bV,BV,cV,A3V,B2V,CV,dV}
terms=sp.Add.make_args(P[4])
mixed=sum(t for t in terms if t.free_symbols&Uset and t.free_symbols&Vset)
Uonly=sum(t for t in terms if t.free_symbols&Uset and not t.free_symbols&Vset)
Vonly=sum(t for t in terms if t.free_symbols&Vset and not t.free_symbols&Uset)
assert sp.expand(mixed+bU*bV)==0
U_expected=(-2*A3U+2*B2U-2*BU*a+2*BU*n-2*BU-2*CU-2*S*bU+
    2*a*a*bU-4*a*bU*n+4*a*bU+4*a*cU+3*bU*n*n-5*bU*n+2*bU-4*cU*n+4*cU+2*dU)/4
V_expected=-(-2*A3V+2*B2V-2*BV*a+2*BV*n+2*BV+6*CV-2*S*bV+
    2*a*a*bV-4*a*bV*n-8*a*bV-20*a*cV-8*bV*bV+7*bV*n*n+3*bV*n-2*bV+20*cV*n+10*dV)/4
assert sp.expand(Uonly-U_expected)==0 and sp.expand(Vonly-V_expected)==0

# Antisymmetrize additive contributions, including inner terms.
b,B,c,A3,B2,C,d=sp.symbols('b B c A3 B2 C d')
U=Uonly.subs(dict(zip([bU,BU,cU,A3U,B2U,CU,dU],[b,B,c,A3,B2,C,d])))
V=Vonly.subs(dict(zip([bV,BV,cV,A3V,B2V,CV,dV],[b,B,c,A3,B2,C,d])))
x=sp.symbols('x')
def summ(poly):
    P=sp.Poly(sp.expand(poly),x)
    return sp.expand(sum(P.nth(i)*z for i,z in enumerate([a,b,2*c+b,6*d+6*c+b])))
Ui=summ(s2(n-x-1))
Vi=-2*a*(2*c+b)-2*b*b+2*summ(s2(n+x-1))+2*C+B
g=sp.expand((V+Vi-U-Ui)/2)
g_expected=A3/2+B*(a-n+1)/2-B2/2+C/2+S*b/2-a*a*b/2+a*b*n-a*b/2+b*n*n/4-3*b*n/4+b/2-c*n+2*c+3*d/2
assert not (sp.expand(g-g_expected).free_symbols & {b,B,c,A3,B2,C,d})

# Substitute exact differentiated reciprocal for a single border j,w.
j,w,L,A,H,K,Jw,J,chi=sp.symbols('j w L A H K Jw J chi')
alpha=-1/L; beta=(a-n+R(1,2)+H/(2*L*L))/L
g0=L*j-A*w; g1=w*K-j*H; g2=w*Jw+j*J
h2=g0*g0+g1; h3=g0**3+3*g0*g1+g2
bj=n-j; cj=bj*(bj-1)/2; dj=bj*(bj-1)*(bj-2)/6
A2=beta*g0+alpha*alpha*h2/2
Bj=alpha*bj*g0
C0per=sp.Poly(sp.expand(A2-Bj+(a-n+1)*bj+cj),j)
assert C0per.degree()<=0
A3j=chi*g0+alpha*beta*h2+alpha**3*h3/6
B2j=bj*(beta*g0+alpha*alpha*h2/2)
Cj=alpha*cj*g0
G=sp.Poly(sp.expand(g_expected.subs({b:bj,B:Bj,c:cj,d:dj,A3:A3j,B2:B2j,C:Cj}, simultaneous=True)),j)
kappa=L*chi/2+H*H/(4*L**4)+H*(a-n+R(1,2))/(2*L*L)-J/(12*L**3)-S/2+a*a/2-2*a*n+a/2+3*(n*n-n)/4
assert G.degree()==3
assert sp.expand(G.nth(3)+R(1,3))==0
assert sp.expand(G.nth(2)-(a+1)/2)==0
assert sp.expand(G.nth(1)-kappa)==0

# Top-only specialization.
b,bp,Ht,kap=sp.symbols('b bp Ht kap')
f=lambda z:-z**3/3+(Ht+1)*z**2/2+kap*z
score=Ht*(f(bp)-f(b))+Ht**2*(bp-b)**2/2
target=Ht*(bp-b)*(kap+Ht*bp+(b+bp)/2-(b*b+b*bp+bp*bp)/3)
assert sp.expand(score-target)==0
print("PASS exact fourth-order coefficient, cancellation, and top-only specialization")

