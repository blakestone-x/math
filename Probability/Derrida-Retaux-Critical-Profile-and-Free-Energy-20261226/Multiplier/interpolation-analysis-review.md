# Independent audit of the derivative obstruction from complex time

26 December 2026

I checked the 410-line version of interpolation.tex, SHA-256
9ad3b7f8a198edfe683e974862b5fca36d58cb68c0a78e2e00613729b1d3bfe8,
and the 163-line version of picard.tex, SHA-256
8b3ffacc61b407ef8ea80df2e6abe653d07c3aa35356d7ca6e2e3c143caa2285.
I checked the relevant dependencies in transit.tex, allorders.tex,
analytic.tex, conclusion.tex, outgoing.tex and derivatives.tex.
I found **no mathematical gap**. The conclusion on a positive
finite order-four limsup holds for each fixed model satisfying
the nonentire hypothesis at an interior transition. The complex
escape argument supplies the hypothesis for all the finitely
supported deductions claimed in the text. This is an internal
mathematical review. It does not establish bibliographic priority
or constitute formal verification.

## Main challenges

A fixed-order expansion of normalized energies would permit errors
much larger than the high-frequency signal at issue. Even a
holomorphic interpolation of each finite block with exponentially
accurate samples would leave the value at inverse generation zero
undetermined up to the error of convergence of the interpolants.
I checked in particular that comparing successive blocks improves
that error to exponential accuracy, that the weights are independent
of the differentiation variable, and that the resulting polynomial
sequence covers all sufficiently large indices required in the
final continuation argument.

## Flow construction, lines 32–132

The operator \(T-1\) raises parameter order by at least one. The
multiplicativity of the binomial expression for \(T^z\) is a
polynomial identity in \(z\) at each coefficient. Its derivative
at zero is a derivation. Each coefficient acts by a finite-order
differential operator by Taylor expansion, so its values on the
two coordinates determine its action on analytic functions. This
verifies the formal logarithm step.

Take nested polydisks with fixed positive margins. For
\(|\epsilon|\le c_0/(k+1)\) the first \(k+1\) iterates stay in
the larger disk by summing \(O(|\epsilon|)\) displacements.
At parameter degree \(k+1\) at most \(k+1\) powers of \(T-1\)
occur. The absolute coefficients of its \(j\)th power sum to
\(2^j\) in the expansion in iterates. Cauchy's estimate gives
the stated \((C_0(k+1))^{k+1}\) bound. For
\(1\le k\le c_1r\) and \(|\epsilon|\le2/r\) the corresponding
summands have majorant
\[
 \frac{2C_0^2}{r}(k+1)^2
      \big(2C_0(c_1+1/r)\big)^{k-1}.
\]
The correction to the first vector field is \(O(1/r)\) for
small \(c_1\). Its bounded analytic flow for complex time
\(\epsilon\) is obtained on a smaller polydisk by integrating
over the time segment. The flow's Taylor coefficients agree with
the map through at least degree \(\lfloor c_1 r\rfloor\).
Applying the maximum principle after division by the vanishing
power of \(\epsilon\) gives an exponentially small error at \(1/r\).
The field and map difference vanish on \(Y=0\), so division by
\(Y\) is bounded after a fixed further shrinkage.

The coefficient of \(\epsilon^j\) in either coordinate of the
map has weight equal to the coordinate's weight plus \(j\).
Composition preserves this property. Hence a term in the
logarithm divided by \(\epsilon\) at power \(k\) raises weight
by \(k+1\). In the two field components after division by \(Y\)
the weights are respectively \(k\) and \(k+1\). This verifies
\(A_r(0,0)=1\), \(B_r(0,0)=0\), and
\(\partial_X B_r(0,0)=2\alpha\) exactly. Restoring the time
factor in the exponential proves agreement of the low weighted
jets of the flow and map after evaluation at \(1/r\).

The quotient \(B_r/A_r\) is analytic. Its derivative in \(Y\)
is \(O(1/r)\) by Cauchy's estimate, so the integral equation for
\(H_r\) along segments is a contraction on a fixed neighborhood
of the leading solution after choosing the original polydisk
large enough. Since \(\partial_E H_r=1+O(1/r)\), inversion
is uniform in a tube around the real segment. The identity
\(V_r\cdot\nabla J_r=0\) extends across \(Y=0\). Consequently
\(J_r\circ M_{1/r}-J_r\) has both the exponential norm and
the vanishing weighted jet required at the incoming endpoint.

## Transit interpolation, lines 134–266

### Holomorphic endpoints and energy levels

The ball size for an initial displacement in the complex
variation estimates is a fixed constant times \(r^{-2}\).
After \(r\) steps the \(x,h\) variations from this displacement
are \(O(r^{-1}),O(r^{-2})\). The rescaled endpoints therefore
remain bounded on fixed disks. The leading real terms in the
backward trajectory are unchanged for complex \(f\) close to
the positive real interval by the trial points in analytic.tex.
The row-sum bounds for the inverse map consequently hold there.
The outgoing level set is holomorphic since the ordinary mean
partial derivative of the energy is strictly positive at the
real reference points. On the incoming side even \(s_0=d\)
is harmless because \(p_c>0\) puts the first transform evaluation
strictly inside the domain.

The derivative in \(\eta\) of \(Y-\alpha X^2\) equals the
derivative in \(p\) of \(h-\alpha x^2\), and the same relation
holds with \(\xi\) and the unscaled outgoing displacement.
The outgoing replacement of \(J_r\) by \(Y-\alpha X^2\) costs
\(O(1/r)\) in the derivative by uniform analytic bounds.
Terms of weight at least three in the original polynomial
invariant cost \(O(1/r)\) by the first jet estimates. The
limiting derivative is the strictly positive one obtained in
allorders.tex. Bounded holomorphic families and uniqueness
from their real values give locally uniform convergence on a
smaller neighborhood of the real \(f\) values.

For the incoming derivative, continue the critical calculation
to \(j\ge r\) on \(|\eta|\le c_2(r/j)^2\). The weighted order
six and exponential bound on a fixed small polydisk give the
defect bound \(O(e^{-cr}(r/j)^6)\) by Cauchy's estimates on
the coefficients. When \(j/r\) is bounded use the uniform
exponential bound on the tube. Another Cauchy estimate gives
\(O(e^{-cr}(r/j)^4)\) for its derivative at zero. Both bounds
sum with cost \(O(r)\), absorbed by decreasing \(c\). At fixed
\(r\) the derivative of the terms of weight at least three is
\(O_r(1/j)\) since the first unscaled variations have orders
\(j,1\). Thus the limiting derivative really is \(e\), and
the two exponentially accurate incoming estimates follow.

### Contour and comparison with actual samples

Subtracting \(E_-(0)\) makes \(E(z)\) vanish exactly to second
order, with coefficient \(C^2 E_-'(0)>0\). The equation for
\(\xi\) is uniformly invertible in a small complex disk by the
positive limiting derivative on the compact real interval,
Cauchy bounds and the smallness of \(E_+(0,f)\). The roots of
\(H_r(X,E(z))\) inside the central circle are
\[
      X_\pm^{\rm root}=\pm i C z\sqrt{E_-'(0)/\alpha}+O(z^2).
\]
The scaled equation \(H_r(zv,E(z))/z^2=0\) has two separated
simple roots at zero parameter, with uniform neighborhoods by
the coefficient bounds and strict positivity of \(e,\alpha\).
Comparison with \(\alpha X^2\) on the circle excludes additional
roots. The factor \(A_r\) has no zero in the domain.

The sign of the residue agrees with traversal of the original
real segment from left to right and of the closing upper
semicircle from right to left. Adding \(2\pi i\) times the
upper residue to the deformed integral gives the positive
coefficient \(\pi/(C\sqrt{\alpha E_-'(0)})\) of \(1/z\).
After that term is subtracted, the residue contribution is
bounded uniformly by analytic division, as are the integral
on the fixed arc and the two outer integrals. This justifies
the holomorphic \(O(r)\) bound for \(T_r\) on fixed disks.
A bound on a disk shrinking with \(r\) would have been
inadequate for the subsequent extrapolation.

For the actual samples the matching argument in allorders.tex
gives unscaled terminal displacement \(O(n^{-2})\), hence
scaled displacement \(O((r/n)^2)\). On the specified compact
positive interval of \(z\) the middle segment contains \(O(r)\)
steps. Monotonicity bounds \(X\) by its endpoint values, and
the decrease followed by increase bounds \(Y\) by its endpoint
maximum. The tube induction is then valid since the one-step
displacement is \(O(1/r)\) and the summed defects keep the
level close to \(E(z)\). The exact level and actual state at
the same \(X\) differ in \(Y\) by \(O(e^{-cr})\) by boundedness
of \(\partial_E H_r\). With \(z\) bounded away from zero the
speed \(H_r A_r\) is bounded away from zero on the real path.
The resulting error in the time for one step is \(O(e^{-cr})\).
The final endpoint is controlled by the inverse of \(E_+\).
The factors \(O(r)\) from summation and conversion of time
units are harmless after decreasing the exponent. Finally
\(rd_r/z=B+O(e^{-cr})\) there. This proves the comparison
with \(n-B\).
