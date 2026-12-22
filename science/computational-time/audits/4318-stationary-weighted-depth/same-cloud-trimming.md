# Same-cloud comparison of the one-generation selection loss

Consider the two [4311](https://github.com/blakestone-x/math/blob/3085eff215298e0b3bb1b9ef9a64874cdce4bff5/science/computational-time/audits/4311-finite-height-boundary-barrier/theorem.md) laws, with offspring displacements \(\pm\log2\). Fix \(N\ge1\) parents with arbitrary positive additive masses \(w_1,\ldots,w_N\) measured in a common frame, and retain the \(N\) largest child masses. Let \(U_i\) and \(T_i\) be all-child and retained additive mass under law \(i\).

**Theorem.** The two vectors of incoming parental mass multipliers \(Y_v\) have the same law. Conditional on any realization of that vector, for every nondecreasing concave \(\varphi:(0,\infty)\to\mathbb R\),
\[
 \mathbb E_A[\varphi(T_A)\mid (Y_v)]
 \ge \mathbb E_B[\varphi(T_B)\mid (Y_v)].
\]
For \(\varphi=\log\), the inequality is strict after averaging over \((Y_v)\), for every fixed finite positive starting cloud. In particular the one-step logarithmic trim loss satisfies
\[
 \mathbb E_A[\log(U_A/T_A)\mid w]<
 \mathbb E_B[\log(U_B/T_B)\mid w].
\]
These compare the same starting cloud, not two different stationary cloud laws.

**Proof.** For either model each \(Y_v\) is independently \(1/2\) with probability \(6/7\) and \(4\) with probability \(1/7\). The \(Y_v=1/2\) case gives a single child of mass \(w_v/2\). Given \(Y_v=4\), the bright-child count \(b\) has law \(A:\,(1,2)\) with probabilities \((1/4,3/4)\), and \(B:\,(0,2)\) with probabilities \((1/8,7/8)\). There are \(8-4b\) dark children. This follows directly from the families \((2,0,3),(1,4,1),(0,1,24)\) over 28 and \((2,0,7),(0,8,1),(0,1,48)\) over 56, writing (bright count, dark count, probability numerator).

Freeze all other families and consider the contribution of this parent's \(b\) as it ranges over \(0,1,2\). The sum of the \(N\) largest child masses is the integral over \(t\ge0\) of the number of those retained masses exceeding \(t\), i.e.
\[
 T(b)=\int_0^\infty
 \min\{N,c(t)+b\mathbf 1_{\{t<2w_v\}}+(8-4b)\mathbf 1_{\{t<w_v/2\}}\}\,dt,
\]
where \(c(t)\) counts other-parent children exceeding \(t\). This identity follows by integrating the indicator of the height of each retained mass. The integrand is the minimum of a constant and an affine function of \(b\), hence concave on \([0,2]\). The integral is finite and positive there since the parent has a positive contribution already on \(0\le t<w_v/2\) for every \(b\) in the interval. Consequently \(\varphi(T(b))\) is concave by monotonicity and concavity of \(\varphi\). The expectation difference when replacing this parent from B to A for fixed other families is
\[
    \frac{2\varphi(T(1))-\varphi(T(0))-\varphi(T(2))}{8}\ge0.
\]
Conditional on the common multiplier vector, all families are independent across parents; sequentially replacing their conditional distributions and averaging proves the comparison.

For strictness when \(\varphi=\log\), choose a parent of maximum mass \(w_*\). With probability \((1/7)(6/7)^{N-1}>0\) it has multiplier \(4\) and all others have \(1/2\), so other-parent masses are fixed and at most \(w_*/2\). Let \(S_m\) be the sum of the \(m\) largest of those \(N-1\) positive masses, with \(S_0=0\). Then
\[
 T(0)=\tfrac{w_*}{2}\min(N,8)+S_{N-\min(N,8)},\qquad
 T(2)=2w_*\min(N,2)+S_{N-\min(N,2)}.
\]
If \(N\le7\) the displayed first terms have strictly positive difference \(T(2)-T(0)\) before adding the nonnegative difference in \(S\). If \(N\ge8\) the two first terms agree but the \(S\) subscripts differ by \(6\), so positivity of the other masses again gives \(T(2)>T(0)\). By strict concavity of log at the two different endpoints, the midpoint inequality for \(\log T(b)\) is then strict. Finally \(U_i=\sum_v w_vY_v\) is fixed conditional on \((Y_v)\), proving trim loss inequality after subtracting \(\log T\) and averaging.

**Scope.** This is a one-generation partial order for retained mass under one common cloud. It is not an order on the count profile, front path, or stationary speed, and does not negate the observed conditional rise reversal at seven particles. The conditional Jensen loss of total unselected mass is identical under both laws at the same cloud; this calculation shows their conditional logarithmic trim losses are nevertheless strictly different. No quantitative stationary rate or external priority claim.