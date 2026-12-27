# Exact failure of Gaussian mixture projection sufficiency with three components in every dimension at least three

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional.

## 1. Source and priority

Olivier Guéant, *Convex Order Beyond Dimension One: Projection Tests, Counterexamples and Gaussian Mixtures*, arXiv:2610.07404v1 (5 Oct 2026), https://arxiv.org/pdf/2610.07404. Direct concluding §4 printed pp26–27 states that the comparison with n≥3 centred Gaussian components remains open, and asks whether equivalence holds and how it depends on dimension d. His Theorem 4 establishes equivalence of the projected convex orders and full convex order for a centered Gaussian below a mixture of **two** centered Gaussians in every dimension (including singular covariances); explicitly credited. The present result shows a minimal-component counterexample in dimension three and extends it to every d≥3, n≥3. We do not settle d=2 for arbitrary three or more components.

Benjamin Jourdain and Gilles Pagès, *Convex comparison of Gaussian mixtures*, Journal of Multivariate Analysis 209 (2025), 105448, DOI 10.1016/j.jmva.2025.105448, arXiv:2410.07958, https://arxiv.org/pdf/2410.07958, Theorem1.1 and Remark1.8 directly provide the directional necessary inequality (1.7), its one-dimensional comparison equivalence and a stronger sufficient Gaussian block-coupling condition (1.5); their introduction p2 and discussion p8 explicitly say they had not found a witness separating the necessary and sufficient conditions for n≥3. This manuscript also supplies a strict separation between (1.7) and (1.5), since it already fails the actual unshifted convex comparison. The scalar equivalence itself is prior, reproduced in one line below.

Current specialized priority: Eren Ercan, *Translation-robust Gaussian convex order without Gaussian block realization*, Hexagon 2612.05368v1, dated 21 Dec 2026, https://hexagonmath.org/pdf/2612.05368v1, directly checked abstract and §1–3, distinguishes (B) Gaussian block coupling, (S) all mean-preserving translations, and (C) centered convex comparison. It proves (S) can hold without (B) for three equally weighted planar rank-one directions, and that centered comparison starts at sqrt3 in that particular example. This is important related prior but not a counterexample to centered projection sufficiency: in its explicit family the centered comparison actually holds at the projected threshold. Our construction differs in dimension, covariance and strict centered failure, and does not claim first example separating only the sufficient block condition. No claim about the all-translations problem when centered comparison holds.

Conventional exact searches for Guéant/Jourdain–Pagès multiple Gaussian components, projected convex order counterexamples, three and four components, and specialist indexed WRS/AIProofWatch/Hexagon queries found the above but no corresponding centered counterexample. Separate live default-branch repository searches 2610.07404, Guéant, Gueant returned zero before work. Priority remains provisional, subject to independent direct search. The earlier Pinelis–Guéant general non-Gaussian projection-order examples are unrelated to the special centered Gaussian mixture theorem and fully credited in the separate boundary-measure program.

## 2. Claim

**Theorem.** For every d≥3 and every n≥3, and even for every prescribed strictly positive mixture weight vector (p_1,...,p_n), there are positive definite covariance matrices Σ,A_1,...,A_n, with all A_i pairwise distinct if desired, such that the centered Gaussian N(0,Σ) is below the mixture ∑p_i N(0,A_i) in convex order after **every** one-dimensional linear projection, yet is not below it in multivariate convex order. The failure can be witnessed by a homogeneous even convex norm of the first three coordinates (a seminorm on the extended space; adding any sufficiently small positive multiple of a full norm gives a strict full-norm test if desired).

In the base case take d=n=3, P_i=1/3, and the source covariance exactly diag(1,1,3/2). Set vectors
\[
v_1=(1,1,1)^T,\quad v_2=(1,1,-1)^T,\quad
v_3=(1,-1,1)^T,\quad v_4=(-1,1,1)^T .
\]
Define a=1/(2√2), b=1/2 and singular starting mixture covariances
\[
 A_1=(a/P_1)^2 v_1v_1^T,\quad
 A_2=(a/P_2)^2 v_2v_2^T,\quad
 A_3=(b/P_3)^2(v_3v_3^T+v_4v_4^T).
\]
The same construction works for arbitrary positive three weights summing to one. Replacing each by A_i+10^{-6}I₃ gives explicit positive definite examples with strictly separated convex expectations. Three components is minimal among the failures because of Guéant's prior theorem for two. Dimension three is the smallest dimension established here, not claimed minimal.

## 3. All projected convex comparisons

For a centered Gaussian projection of standard deviation σ compared with centered Gaussian scale mixture ∑p_iN(0,s_i²), the necessary and sufficient scalar condition is σ≤∑p_i s_i. Necessity tests absolute value. For sufficiency, let Z be standard scalar Gaussian. For any convex function f, the map t↦E f(tZ), t≥0, is convex (pointwise convexity in t then expectation), even and hence nondecreasing. Jensen over the random scale and monotonicity give Ef(σZ)≤Ef((∑p_i s_i)Z)≤∑p_i Ef(s_iZ). One can first apply finite convex Lipschitz functions and extend by increasing approximation with maxima of affine minorants and subtracting one affine lower bound; no integrability issue beyond the usual convex-order definition. This is also immediate from Jourdain–Pagès' prior scalar comparison condition.

For u=(u_1,u_2,u_3), use rotated coordinates
\[
 p=(u_1+u_2)/\sqrt2,\qquad q=(u_1-u_2)/\sqrt2,\qquad r=u_3.
\]
Here p,q are scalar coordinates, not the mixture weights P_i. The source projection standard deviation is √(p²+q²+(3/2)r²). The weighted sum of mixture standard deviations for the above A_i is exactly
\[
 a\big(|\sqrt2 p+r|+|\sqrt2 p-r|\big)
 +b\sqrt{(\sqrt2 q+r)^2+(-\sqrt2 q+r)^2}
 = \max(|p|,|r|/\sqrt2)+\sqrt{q^2+r^2/2}.          \tag{1}
\]
Compare its square with p²+q²+3r²/2. Write P=|p|, R=|r|/√2, Q=√(q²+R²). If P≥R then
\[
 (P+Q)^2-(p^2+q^2+3r^2/2)=2PQ-2R^2\ge0
\]
since Q≥R. If P≤R then
\[
 (R+Q)^2-(p^2+q^2+3r^2/2)
 =2RQ-P^2-R^2\ge R^2-P^2\ge0 .
\]
Thus (1) dominates the source projection scale for every vector u, including zero and equality cases. By the prior scalar equivalence, every linear projection is ordered in convex order. The inequalities remain valid if each component covariance is increased by any positive semidefinite matrix, in particular by εI₃.

The key geometry is an ellipsoid contained in the Minkowski sum of two weighted diagonal-line segments and one weighted ellipse in R³, following the support inequality (1). The actual Gaussian convex ordering is nevertheless stronger.

## 4. Exact convex test separating the laws

Let c_0=√(2/π)=E|Z| and use f(x)=||x||_∞. For a vector v_i with ±1 coordinates, ||Zv_i||∞=|Z|. For two independent standard Gaussians Z,W,
\[
 Z v_3+W v_4=(Z-W,-Z+W,Z+W)
\]
has infinity norm max(|Z−W|,|Z+W|)=|Z|+|W|. Consequently the expected norm under the starting mixture is
\[
 \mathbb E f(Y)=c_0(2a+2b)=c_0(1+1/\sqrt2).       \tag{2}
\]
This calculation is independent of the mixture weights because weighted covariance square-root scales were fixed.

We compute the source norm exactly, using independent Gaussian coordinates with individual standard deviations σ_i>0. Let M=max_i|σ_i Z_i| for three independent standard Gaussians. Their half-normal CDFs and densities at x≥0 are F_i(x)=erf(x/(√2 σ_i)) and f_i(x)=c_0 σ_i^{-1}e^{-x²/(2σ_i²)}. Thus
\[
 \mathbb E M=\sum_i\int_0^\infty x f_i(x)\prod_{j\ne i}F_j(x)\,dx .
\]
Integrate by parts using x f_i(x)=−c_0 σ_i (d/dx)e^{-x²/(2σ_i²)}. The endpoints vanish (at zero the two other CDFs are zero, at infinity Gaussian decay). Pairing contributions i,j and j,i, with k the remaining index, yields coefficient c_0²(σ_i/σ_j+σ_j/σ_i) times
\[
  \int_0^\infty e^{-u^2(\sigma_i^{-2}+\sigma_j^{-2})/2}
  \operatorname{erf}(u/(\sqrt2\sigma_k))\,du
 =\frac{\sqrt{2/\pi}}{\sqrt{\sigma_i^{-2}+\sigma_j^{-2}}}
   \arctan\frac{1}{\sigma_k\sqrt{\sigma_i^{-2}+\sigma_j^{-2}}}.
\]
To verify this integral, differentiate \(\int_0^\infty e^{-h u^2}\operatorname{erf}(z u)\,du\) in z≥0 under dominated convergence; the derivative is \(1/[\sqrt\pi(h+z^2)]\), and the integral vanishes at z=0. Thus the integral formula is exact. Simplifying coefficient gives
\[
 \frac{\mathbb E M}{c_0}
 =\frac2\pi\sum_{i<j}\sqrt{\sigma_i^2+\sigma_j^2}
  \arctan\frac{\sigma_i\sigma_j}{\sigma_k\sqrt{\sigma_i^2+\sigma_j^2}}.    \tag{3}
\]
At σ_1=σ_2=1, σ_3=√(3/2), the sum in (3) is
\[
 \sqrt2\,\arctan(1/\sqrt3)
 +2\sqrt{5/2}\,\arctan\sqrt{3/5}.
\]
Hence the ratio is
\[
 R_X:=\frac{\mathbb E\|X\|_\infty}{c_0}
 =\frac{\sqrt2}{3}+\frac{2\sqrt{10}}{\pi}\arctan\sqrt{3/5}.               \tag{4}
\]
We give elementary rigorous rational margins, not numerical estimates. Since \(\arctan z>z-z^3/3\) for z>0 (integrate 1/(1+t²)>1−t²), (4) is larger than
\[
 \frac{\sqrt2}{3} +\frac{8\sqrt6}{5\pi}.
\]
Subtract the ratio in (2). Using π<22/7, √6>61/25, and √2<10/7 (all elementary), the resulting difference obeys
\[
 R_X-(1+\sqrt2/2)
 > \frac{28\sqrt6}{55}-1-\frac{\sqrt2}{6}
 >\frac{1708}{1375}-\frac{26}{21}
 =\frac{118}{28875}>\frac{3}{1000}.               \tag{5}
\]
Thus f is a strict convex-order separating test for the singular three-component mixture.

For explicit positive definite components, add εI₃ to each starting A_i with ε=10^{-6}, holding the source law fixed. Couple the modified mixture Y^ε=Y+√ε G, G independent standard three-dimensional Gaussian. Then triangle inequality and E||G||∞≤∑E|G_i|=3c_0 give
\[
 \mathbb E\|Y^\epsilon\|_\infty
 \le\mathbb E\|Y\|_\infty + 3\sqrt\epsilon\,c_0
 = \mathbb E\|Y\|_\infty + 0.003c_0.
\]
This is strictly less than E||X||∞ by (5). All component matrices are positive definite, and the projected comparison persists by Section 3. The norm test remains strict even though the component laws now have smooth positive densities everywhere. There are no hidden degenerate covariances in the final theorem.

## 5. Arbitrary dimensions, counts and weights

For d>3 append an independent centered standard (d−3)-dimensional Gaussian to X and independently to each mixture component. Every projection becomes the sum of its original three-coordinate projection and independent centered Gaussian noise of the same law in both cases, so scalar convex order is preserved: for any convex scalar f, its expectation over the independent noise is convex in its translated first argument, and then use the three-dimensional comparison. The convex seminorm of the first three coordinates still separates expectations strictly. If a full norm is desired, add a positive multiple of the Euclidean norm of the extra coordinates; their independent standard Gaussian marginal laws agree, so the expectation gap is unchanged. All covariances are still positive definite. The source covariance is a direct sum of diag(1,1,3/2) and I_{d−3}; a single invertible whitening linear transformation can replace it by I_d, preserving both comparison success in projections and failure in full, since linear tests and convex tests compose with that transformation.

Given any n≥3 strictly positive weights p_i, partition their labels into any three nonempty groups, with combined weights P_1,P_2,P_3. Use the base formulas with these combined weights, and assign each component in group j the associated covariance (and independent extra-dimensional Gaussian block if needed). Repeating identical components in a group leaves the mixture law exactly unchanged and realizes the prescribed weights. If exactly n distinct covariance matrices are desired, independently perturb the three-dimensional component covariances by different positive scalar noises ε_i I₃ with 0<ε_i≤10^{-6}, rather than the common noise. Distinctness within a group is immediate; between groups the underlying rank-one spans are distinct, and the rank-two matrix cannot differ from a rank-one matrix by scalar identity (both groups have a common null direction only if rank-one span lies inside rank-two span; in all cases scalar difference cannot hold: trace-free parts of rank-one and this particular rank-two matrix have different eigenspace multiplicities or eigenvalue sign pattern; alternatively choose perturbations generically avoiding the finitely many possible collisions). All such small perturbations preserve directional inequality since individual standard deviations only increase, and the expected infinity norm increases by at most \(\sum_i p_i 3\sqrt{\epsilon_i} c_0≤0.003c_0\), still strictly below the source. Hence the theorem is valid with precisely n distinct nonsingular components for any positive weight vector, including every equal-weight n.

In particular (1.7) of Jourdain–Pagès does not imply centered convex order or the sufficient Gaussian block condition (1.5) in any dimension d≥3 once n≥3, and Guéant's two-component equivalence cannot extend to arbitrary multiplicity. This is stronger than merely finding a necessary/sufficient block-condition gap. We do not decide d=2 for arbitrary covariance matrices and n≥3, and no result re Ercan's all-translations condition versus (B) is claimed. In dimension1 projection and full convex order coincide trivially.

## 6. Adversarial review targets

Direct check of source open §4 and prior Jourdain–Pagès (1.7); prior Ercan is a different comparison and should be cited. Verify all-direction max/square-root inequality (1), exact weighted covariance scales and merger's norm identity, Gaussian triple maximum integration coefficient (3), rational margin and noise stability, arbitrary weights and dimension extension. No computational certification is required for the exact counterexample. No public edits.
