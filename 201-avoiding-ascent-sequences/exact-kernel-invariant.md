# A202062: an exact-algebra route through the kernel invariant

This is a companion to [the existing classical proof](full-proof.md), not a replacement counting proof or a complete Lean proof. The exact rational identities below replay using [the exact-arithmetic script](verify_kernel_invariant.py) (`python3 verify_kernel_invariant.py`, with SymPy). The Lean files give separately verified infrastructure for the root substitutions and local critical-point reasoning.

## Rational invariant and its critical-value polynomial

Use \(t=1-z\), \(c=4z^2/t\), \(U=c/(1-tx)\), and write
\[
W(U)=U^3+a_2U^2+a_4U+a_6
     =U(U-c)^2+\frac{((t^2-z)U+cz)^2}{t^2}.
\]
For \(q\in\{0,c,c/z\}\) set
\[
J(U)=U+\sum_q\left(\frac{2W'(q)}{U-q}+\frac{4W(q)}{(U-q)^2}\right),
\quad
T=\sum_q2W'(q),\quad S=\sum_q(2qW'(q)+4W(q)).
\]
Write \(J(x)\) for \(J(U(x))\). The script checks two finite identities:

1. Reduce the numerator and denominator of \(J(x)\) modulo the quadratic \(K(x,y)\) in \(\mathbb Q(z,y)[x]\). Their linear remainders are proportional (the determinant of their constant and linear coefficients is zero, with nonzero denominator remainder). Hence \(J(x)\) has the same value at either admissible \(x\)-root with \(y\) fixed. This step needs neither the elliptic group law nor an order-seven orbit argument.
2. Clearing denominators gives exactly
\[
W(U)\left(\frac{dJ}{dU}\right)^2
 = W_*(J),\qquad
W_*(v)=v^3+a_2v^2+(a_4-5T)v+(a_6-4a_2T-7S).
\]
Thus a finite critical value obtained by setting \(dJ/dU=0\) is a root of this monic cubic. The values of \(J\) at roots of \(W\) with \(J\) finite and regular are also roots of this cubic. Its three roots, counted with multiplicity, have sum \(-a_2\). No identification of a quotient elliptic curve is needed for this implication.

## Local replacement for Rouché

Continue to use \(a=-c\), the manuscript's counting invariant \(D(x)\), and its scalar quantities \(b,d\). **Assume the manuscript's exact quadratic identity**
\[
Q^2=(J-b)^2-4ad,\qquad Q=J-b-2aD.
\]
At this point the earlier estimates \(b=O(z)\), \(d=-4/z+O(1)\) still enter.

Put \(z=r^2,\ x=1+rh\), and divide \(J,b,Q\) by \(r\), denoting the new series by hats. The script checks that the rational expressions \(J/r\) and \(aD/r\) are regular at \(r=0\) over \(\mathbb Q(h)\), with leading terms \(-4(h+h^{-1})\) and \(-4/h\), respectively. The latter check keeps the counting series \(B(x)\) as an indeterminate because its coefficient vanishes at \(r=0\). At \(h=\pm1\) the denominators used for these rescalings are nonzero at \(r=0\). Consequently
\[
\widehat Q(0,h)=-4(h-h^{-1}),\quad
\partial_h\widehat Q(0,\pm1)=-8,\quad
h^2\partial_h\widehat J(0,h)=4-4h^2.
\]
The zeros \(h=\pm1\) of the last expression are simple. Formal lifting gives two critical arguments \(h_\pm(r)\), with constants \(\pm1\), where \(\partial_h\widehat J=0\). Differentiate the scaled square identity with respect to \(h\):
\[
2\widehat Q\,\partial_h\widehat Q
   =2(\widehat J-\widehat b)\,\partial_h\widehat J.
\]
At either lifted argument the right side vanishes and \(\partial_h\widehat Q\) has constant coefficient \(-8\), so \(\widehat Q=0\) there. Thus the two critical values \(C_\pm=J(1+rh_\pm)\) satisfy \((C_\pm-b)^2=4ad\). Their leading terms are \(\mp8r\), so they are distinct and sum to \(2b\). This replaces the Rouché step by formal differentiation and the simple-root implicit equation.

The exceptional regular value \(C_1=J(w/(tz))\) from the manuscript has constant coefficient \(-1\), and comes from a root of \(W\). Therefore \(C_1,C_+,C_-\) are three distinct roots of \(W_*\). It follows immediately that \(2b=-a_2-C_1\), the branch-selection identity used by the rest of the existing proof. This route leaves the existing exact scalar certificate unchanged.

## Verification boundary

The SymPy script checks the finite rational identities and leading terms in the first two sections. It does not prove the counting quadratic identity, automatically validate every substituted series, or formalize the final equality with the scalar transform in Lean. The companion Lean modules prove the genuine counting equation under locally finite power-series substitution, existence and uniqueness of the two kernel roots, the denominator-free counting boundary on those roots, and the abstract two-critical-point lifting and differentiated-square implication. The main remaining Lean task is to formalize the rational \(J\) data and normalization of the quadratic boundary identity from the counting series, then connect the actual rescaled \(J,Q\) to the abstract local lemmas and the earlier scalar characterization.
