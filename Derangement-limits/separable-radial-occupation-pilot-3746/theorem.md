# Radial monotonicity and a certified large-radius separable occupation pilot

**Theorem.** The negative-root hit probability \(h_-(x)\) in the critical separable Schröder model is symmetric and nonincreasing in \(|x|\). This yields a stronger block-compressed comparison than applying independently worst-case transition intervals to every block. Its finite numerical instance certifies
\[
 h_-(32768)\in[3279,144892]/2^{26},\qquad
 U(32768)=c\sqrt{32768}h_-(32768)/c_G\in(0.0059,0.264).
\]
It uses 488 radial intervals in \(|x|<524288\) (which has 1,048,575 signed integer states). The upper bound improves the uniform leaf-count envelope there by about 22%; the interval is still much too wide to calibrate the cubic exterior error of [3738](https://github.com/blakestone-x/math/blob/9141d7800b9883d9d6d75891740557df3fa6b714/Derangement-limits/separable-cubic-relative-tail-matching-3738/theorem.md), and gives no numerical \(C_{\rm sep}\).

## 1. Rearrange the exceptional jump atom

Use \(h=h_-\), \(\psi(z)=\sum_{k\ge2}s^{k-1}(1-(1-z)^k)\), \(b=p_0(\delta_0+\nu)\), so \(h=b+\nu*\psi(h)\) by [3720](https://github.com/blakestone-x/math/blob/83fcf20cccfb515ae86f90e87f55a7eaab3709e7/Derangement-limits/separable-spatial-occupation-certificate-3720/theorem.md). Write \(\nu=\mu-\eta\delta_0\), where \(\eta=\nu(1)-\nu(0)>0\) and \(\mu\) is the symmetric unimodal finite measure of [3740](https://github.com/blakestone-x/math/blob/2b03c16f72d867b767b831e6fc017edb6bdddad5/Derangement-limits/separable-certified-block-solver-3740/theorem.md). Then
\[
 Q(h)=b+\mu*\psi(h),\qquad Q(z)=z+\eta\psi(z).
\]
The additive source \(b\) is radial nonincreasing: \(\nu(j)\) decreases for \(j\ge1\), and \(1+\nu(0)>\nu(1)\). Convolution with \(\mu\) preserves radial nonincrease of a bounded nonnegative sequence, by layer cake over symmetric intervals and the shifted-interval mass monotonicity of 3740. The scalar inverse of strictly increasing \(Q\) preserves the same order. Iterate the rearranged map from zero; every iterate is at most the true \(h\) by positivity and monotonicity, hence its inputs lie in the inverse domain \([0,Q(1)]\). The limit is radial nonincreasing and solves the original equation by dominated convergence. The tree probability \(h\) is the least nonnegative original fixed point: the original iterates from zero are precisely the two-level root-sign recursion for hits in finite depth, increasing to unrestricted hits. More explicitly the sign recursions are \(h_-=p_0\delta_0+\nu*h_+\), \(h_+=p_0\delta_0+\psi(h_-)\), where the negative-node disjoint-child argument still applies when restricting leaf depth. Composition gives the original iteration. Therefore the two fixed points agree, proving radial monotonicity.

## 2. Cumulative rather than entrywise block sums

Choose a radial partition into consecutive intervals \(I_j=[a_j,b_j]\) of \([0,M-1]\). For any nonnegative radial nonincreasing step function \(f\), with \(f_j\) on \(I_j\) and \(f_{\rm out}\) beyond it,
\[
 (\mu*f)(x)=(1+\eta)f_{\rm out}
     +\sum_j (f_j-f_{j+1})\mu\{ |x+J|\le b_j\},\qquad f_{j+1}=f_{\rm out}\text{ at last }j .
\]
Here the event-mass notation uses the finite measure \(\mu\), not a normalized probability. Its cumulative masses require only (one or two) tails of the actual probability \(\nu\) and the atom adjustment \(\eta\mathbf1_{x\le b_j}\). This is exact summation by parts, with nonnegative coefficients. It avoids treating independently optimized interval entries as an overlarge mass. It also avoids conditioning on a particular unknown cut within the source block. For a given block, evaluate the entire lower convolution at the farther endpoint and the upper one at the nearer endpoint. This brackets the true \(Q(h)\) because it is radial nonincreasing. The lower exterior value is zero; the upper is the smaller of the leaf-count bound \(1/(2\sqrt{M-1})\) and the last interior upper bracket, by radial monotonicity. Rounding \(\psi\) down/up pointwise on the step functions preserves radial order, so their differences are nonnegative without needing to assume a bound on the difference of two true \(\psi\) values. Monotonize every new lower/upper bracket using the radial order if needed. Initial lower 0 and radial upper leaf bound (clipped at one, assigning one at 0 and 1) are valid.

## 3. Explicit large-index masses used in the pilot

Let \(a=\rho^2,\ c_0=\sqrt{1-a}\sqrt2/(2\pi)\), \(T(m)=\Pr(J\ge m)\), \(n=m-1\). By the positive moment kernel of 3720/3740 the weight of the beta integrals for each tail or atom is the common factor
\[
 W(u)=\frac{\sqrt{u-a}}{\sqrt{1-a}}\frac{1}{\sqrt2(1-F_0(u))},\qquad a\le u\le1,
\]
extended by zero below \(a\). It satisfies \(W\le1\) and \(W\ge1-\alpha(1-u)-\beta\sqrt{1-u}\) throughout \([0,1]\), with \(\alpha=1/(1-a)\), \(\beta=(1+\rho)/(2\sqrt2)\). Indeed use \(\sqrt{1-z}\ge1-z\) for \(z=(1-u)/(1-a)\), and \(A(1)-A(u)\le2(F_0(1)-F_0(u))\le(1+\rho)\sqrt{1-u}/2\) for \(A=1/(1-F_0)\). Both lower factors can be multiplied on \([a,1]\); their product is at least the sum of deficits subtracted from one. For \(u<a\) the written lower bound is nonpositive. Consequently \(T(m)\) is between \(c_0[B(n,1/2)-\alpha B(n,3/2)-\beta/n]\) and \(c_0 B(n,1/2)\), while \(\nu(m)\) is between \(c_0[B(n,3/2)-\alpha B(n,5/2)-\beta/(n(n+1))]\) and \(c_0 B(n,3/2)\), for \(m\ge2\).

Use \(\sqrt{n-1/2}\le\Gamma(n+1/2)/\Gamma(n)\le\sqrt n\), by twice applying log-convexity of \(\Gamma\), and its recurrence to bound all three beta integrals. The explicit rational constants used are
\(.3930<c_0\sqrt\pi<.3931,\ \alpha<1.04,\ c_0\beta<.093\).
The checker verifies them by squared integer inequalities using an outward integer square root of two and a Machin arctangent interval for \(\pi\). Low-index values up to 384 are instead taken from the exact Schröder coefficient convolution with \(B=1024\) and a uniform per-entry tail \(1/(8B^2)\), just as 3720. Low-index one-sided tails use symmetry and total mass one. Any finite positive interval mass is bracketed by intersecting the difference of outward one-sided tails with the interval-width times the corresponding endpoint atom bounds, using the known monotonicity. Use reflection and the exact zero mass when an interval straddles zero. No numerical special-function libraries are used.

## 4. Reproducible finite computation

Run the companion dependency-free JS checker. All proof-critical kernel constants, coefficient values, directed mass endpoints above, and evaluations of the rational \(\psi\) are exact BigInt integer bounds. The final dyadic fixed-point iteration uses scale \(2^{26}\). It evaluates lower/upper positive cumulative sums in nonnegative exact integer arithmetic and verifies safe-integer bounds; all such values are integral, and dividing by the power-of-two scale uses exact binary arithmetic before flooring and ceiling corrections. For the lower inverse, fix \(\eta\) at its certified upper endpoint, and for the upper inverse fix it at its lower endpoint. This is safe because \(Q^{-1}(r)\) is nonincreasing in \(\eta\) for \(r\ge0\) in the common inverse range. At either fixed endpoint use the scalar bracket \(a\le Q^{-1}(r)\le b\) and updates \(a_{\rm new}=r-\eta\psi_{\rm upper}(b)\), \(b_{\rm new}=r-\eta\psi_{\rm lower}(a)\), rounded in their respective directions and clipped to \([0,1]\). Six scalar rounds suffice for these enclosures, with no approximate convergence assumption. For a right-hand value beyond \(Q(1)\) the upper inverse is clipped at one. Each of the 1250 outer iterations is inductively valid, and the printed bracket is an enclosure regardless of whether iterating longer would improve it.

The macroscopic solve grid \(|x|<524288\) is wide, but this combined interval is not the \(O((\log R)^{-4})\) absolute precision in \(U(R)\) needed for the 3738 one-local-calibration error when converted by its inverse cubic. A well-resolved large-radius occupation value and instantiated exterior constants are both still necessary for certified \(C_{\rm sep}\). No historical priority or external peer-review claim.
