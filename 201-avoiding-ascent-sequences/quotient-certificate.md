# An exact-arithmetic replacement for the elliptic quotient argument

This supplement to [the all-length recurrence proof](full-proof.md) certifies the two identities that Section 2 originally derived using elliptic-curve translations. The counting proof, local pole cancellation and Rouché step remain unchanged. This is a classical proof simplification, not a Lean proof.

Use \(K,W,J,U,c,t\) as in the manuscript. In this note \(J\) denotes the rational function of \(U\) unless its argument is explicitly \(x\).

1. **Kernel invariance.** Write \(J(x)=N(x)/M(x)\) in \(\mathbb Q(z)(x)\). Reduce both polynomials modulo \(K\), considered as a quadratic in \(x\) over \(\mathbb Q(z,y)\), obtaining \(n_0+n_1x\) and \(m_0+m_1x\). The exact identities are \(n_1m_0=n_0m_1\) and \((m_0,m_1)\ne(0,0)\). It follows that \(J(x)\) depends only on \(y\) on the two root branches. For the needed formal branches one can simply cross-multiply the paired evaluations: the poles \(x=0,1,1/t\) cannot be roots at indeterminate \(y\), since \(K(0,y)=ty\), \(K(1,y)=z(y-1)(zy+t)\), and \(K(1/t,y)=z^2y^2/t\).

2. **Branch-value polynomial.** Exact rational arithmetic gives
   \[
   W(U)J'(U)^2=J(U)^3+A\,J(U)^2+B\,J(U)+C,\qquad
   A=-2c+(t^2-z)^2/t^2.
   \]
   The checker below computes \(B,C\) from the polynomial part at infinity, checks the identity before using it, and verifies that the discriminant is \(-256z(z^3+5z^2-8z+1)^7/(z-1)^{11}\). In particular the cubic is squarefree for sufficiently small positive \(z\).

3. **Use in the proof.** The pole table and Rouché step of the manuscript give the two distinct critical values \(\eta_+,\eta_-\) of \(J(x)\), both tending to zero. At a finite nonpole \(x\) in the Rouché disk, \(U'(x)\ne0\), so the differential identity makes each \(\eta_\pm\) a root of the displayed cubic. For the simple formal \(w\)-root from Section 3, \(U=c/(1-w/z)\to-1\) and \(W(U)=-16z^6P(w)/(t^4(z-w)^3)=0\). None of the poles \(0,c,c/z\) in the \(U\)-coordinate are near \(-1\) for small \(z\). Thus \(C_1=J(U)\to-1\) is a third cubic root. Vieta gives \(2b=\eta_++\eta_-=-A-C_1\), as in the manuscript. There is no need to classify any other critical points or construct the quotient isogeny.

For a formalization, this reduces the quotient calculation to finite polynomial equalities. The remaining structural tasks are to connect the reviewed `Fin n → Fin (n+1)` cardinality to the generating tree, formalize the coefficientwise invariant lemma, and prove branch selection (either the analytic disk argument or an independently justified formal local-root argument). The [reviewed target](https://lefttosolve.com/p/arxiv-2109.09928) is not proved here.

To replay, save this Python block and run it with SymPy. It is a second checker, independent of the scalar recurrence checker.


```python
import sympy as S
from sympy.polys.fields import field
from sympy import QQ
F,z,u=field("z,u",QQ)
t=1-z;c=4*z*z/t
W=u**3-2*c*u**2+c*c*u+((t*t-z)*u+c*z)**2/t**2
a=-2*c+(t*t-z)**2/t**2
W1=W.diff(u)
U=S.Symbol("u"); Z=S.Symbol("z")
def ev(f,q): return F.from_expr(f.as_expr().subs(U,q.as_expr()))
J=u+sum(2*ev(W1,q)/(u-q)+4*ev(W,q)/(u-q)**2 for q in [F.zero,c,c/z])
D=W*J.diff(u)**2-J**3-a*J**2
# Polynomial part at infinity in u, over Q(z); solve for last two coefficients.
U=S.Symbol("u"); Z=S.Symbol("z")
Dpoly=S.div(*[S.Poly(p.as_expr(),U,domain=QQ.frac_field(Z)) for p in [D.numer,D.denom]])[0]
bb=F.from_expr(Dpoly.nth(1));cc=F.from_expr(Dpoly.nth(0))
assert D==bb*J+cc
print('Exact differential identity W J\'² = J³ + A J² + B J + C')
print('B =', bb.as_expr().factor())
print('C =', cc.as_expr().factor())
print('discriminant =',S.factor(S.discriminant(U**3+a.as_expr()*U**2+bb.as_expr()*U+cc.as_expr(),U)))
from sympy.polys.rings import ring
from sympy import ZZ
x,y=S.symbols("x y")
Jx=S.cancel(J.as_expr().subs(U, (4*Z**2/(1-Z))/(1-(1-Z)*x)))
# Reduce numerator and denominator with the same leading-coefficient power.
t=1-Z
K=S.Poly(Z**2*x*y**2+(1-t*x)*(t-Z*x)*y-t*x*(1-t*x),x)
N,M=(S.Poly(p,x) for p in S.fraction(Jx))
R,z,y=ring("z,y",ZZ)
def conv(p): return R.from_expr(p)
a,b,d=map(conv,K.all_coeffs())
n=max(N.degree(),M.degree())
H=[(R.one,R.zero),(R.zero,a)]
for k in range(2,n+1):
    H.append(tuple(-b*q-a*d*p for p,q in zip(H[-2],H[-1])))
def red(P):
    return tuple(sum(conv(P.nth(k))*a**(n-k)*H[k][j] for k in range(n+1)) for j in [0,1])
n0,n1=red(N)
m0,m1=red(M)
assert not(m0==m1==0) and n1*m0==n0*m1
print('Exact invariance under exchange of x-roots.')
```
