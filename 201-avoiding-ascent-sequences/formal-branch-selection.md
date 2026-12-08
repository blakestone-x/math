# Formal power-series branch selection, without complex analysis

This replaces the two local analytic arguments in [the all-length proof](full-proof.md), using [the exact quotient certificate](quotient-certificate.md). Together they give a formal-power-series proof of the same classical recurrence. This is not a Lean formalization.

## Local cancellation at the double root

Let \(h=x-1\) and work in \(\mathbb Q((z))[[h]]\). Since \(K(1,1)=0\) and \(K_y(1,1)=z\), the formal implicit-function recursion gives \(y(h)\) with constant term 1. From \(K(1+h,1)=t h^2\) we get \(y(h)-1=O(h^2)\). The other root in \(x\), by Vieta, is \(1+h^*(h)\) with \(h^*=-h+O(h^2)\): the sum of the roots at \(y=1\) is 2 and the leading coefficient of the quadratic there is \(t\ne 0\).

The generating functions may be composed with these local arguments. For any fixed \(h\)-degree \(k\), only the first \(k\) positive-degree coefficients of each argument can enter, using at most \(k\) factors of them. Their \(z\)-valuations are bounded below by a constant depending on \(k\) but not on the word length; the constant terms of the arguments are 1. Thus the length sum still converges \(z\)-adically at each \(h\)-degree. The cleared kernel equation remains valid under this substitution. Its rational boundary form and the exact rational certificates for the flip give \(D(1+h)=D(1+h^*)\) and \(J(1+h)=J(1+h^*)\) as Laurent series in \(h\).

The two pole coefficients cancel in \(R=J-aD\), where \(a=-c\). Write \(R=b+r_1h+O(h^2)\). Invariance gives \(r_1=-r_1\), hence \(r_1=0\). The same polynomial-coefficient cancellation and invariant argument in the manuscript now yields \(D(J-aD-b)=d\) without analyticity. In particular the Laurent series satisfy
\[
H^2=(J-b)^2-4ad,\qquad H=J-b-2aD.
\]
The manuscript's constant-term calculation for \(b\) gives \(b=O(z)\) by formal Laurent arithmetic as well.

## Two Hensel lifts

Set \(z=s^2\) and \(x=1+sv\). Around either \(v_0=1\) or \(v_0=-1\), regard \(v=v_0+\epsilon\) and use Laurent series in \(s\) with coefficients in \(\mathbb Q[[\epsilon]]\). The rational denominators have leading coefficients that are units here. The coefficient of each \(s\)-power in \(B(1+sv)\) is a polynomial in \(v\), and \(B(1+sv)=O(s^2)\). Direct substitution into the rational expressions yields
\[
U=-4s^3/v+O(s^4),\quad J/s=-4(v+1/v)+O(s),\quad D=s^{-3}/v+O(s^{-2}).
\]
For the middle expansion, the \(q=0\) contribution starts at \(s^3\), the \(q=c\) contribution starts at \(-4sv\), and the constant terms in the \(q=c/z\) contribution cancel, leaving \(-4s/v\). An exact replay of the leading coefficients is below. Since \(2a=-8s^4+O(s^6)\), the result is
\[
H/s=4(1/v-v)+O(s).
\]
At each of \(v=\pm1\), the constant-in-\(s\) expression vanishes and has derivative \(-8\). Lift both roots recursively to \(v_\pm(s)\in\mathbb Q[[s]]\): after achieving vanishing modulo \(s^k\), adding \(\lambda s^k\) to the root changes the coefficient of \(s^k\) by \(-8\lambda\). Substituting these lifts is well-defined because \(v_\pm(s)-v_0\in s\mathbb Q[[s]]\).

Set \(j_\pm=J(1+sv_\pm(s))\) after \(z=s^2\). They start with \(\mp8s\), so they are distinct and \(j_\pm-b\ne 0\). Differentiate the square identity with respect to \(v\) **before** substitution. Because \(H\) vanishes at both lifts, one obtains \(\partial_v J=0\) at both. The exact Möbius derivative \(\partial_v U=cts/(1-tx)^2\) is nonzero, so \(J'(U)=0\) there. The exact differential identity \(W J'^2=J^3+AJ^2+BJ+C\) places both \(j_\pm\) among the roots of the cubic. The third root is \(C_1=J(U(w))=-1+O(z)\) from the simple formal \(w\)-root in the manuscript and \(W(U(w))=0\). No discriminant is needed: the three roots have distinct expansions.

At both lifts, \((j_\pm-b)^2=4ad\). Subtraction and distinctness give \(j_++j_-=2b\). Vieta therefore gives \(2b=-A-C_1\) in \(\mathbb Q((s))\). Both sides come from \(\mathbb Q((z))\), and the substitution \(z=s^2\) is injective. This proves the branch identification over \(\mathbb Q((z))\); the algebraic-to-scalar certificate then applies unchanged.

## Replay the rational leading terms

```python
import sympy as S
z,x,u,s,v,h,y=S.symbols("z x u s v h y")
t=1-z
c=4*z*z/t
U=c/(1-t*x)
W=u*(u-c)**2+((t*t-z)*u+c*z)**2/t**2
base={z:s*s,x:1+s*v}
terms=[U]+[S.cancel(2*S.diff(W,u).subs(u,q)/(U-q)+4*W.subs(u,q)/(U-q)**2) for q in (0,c,c/z)]
leading=sum(S.series(S.cancel(term.subs(base,simultaneous=True))/s,s,0,1).removeO() for term in terms)
assert S.cancel(leading+4*(v+1/v))==0
f=-t*x*x/z+x/z**2+(t*t+t-1)/(z**2*t*(x-1))-1/(z*t*(x-1)**2)
d0=z*f+t/z
assert S.cancel(S.limit(s**3*d0.subs(base,simultaneous=True),s,0)-1/v)==0
print("J/s = -4(v+1/v), H/s = 4(1/v-v) mod s")
K=z*z*x*y*y+(1-t*x)*(t-z*x)*y-t*x*(1-t*x)
assert S.factor(K.subs(y,1)-t*(1-x)**2)==0
assert S.factor(S.diff(K,y).subs({x:1,y:1})-z)==0
A,B,C=S.Poly(K,x).all_coeffs()
assert S.cancel((-B/A).subs(y,1)-2)==0
print("Exact local flip prerequisites: K(x,1), K_y(1,1), x-root sum at y=1")
```
