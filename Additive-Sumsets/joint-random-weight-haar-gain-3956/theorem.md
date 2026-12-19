# Joint six-or-more-mark Haar generator moments improve on the single-strip threshold

December 19, 2026. Independently internally audited; no external review or priority claim.

Let d>=4, n=d-1, r=d-2, and p0=n/r. For the ordered-uniform-weight and Haar-lattice limiting model of [batch 3880](../higher-mark-finite-haar-generator-mean-3880/theorem.md), 
\[
\Pr(G>N)\ll_d N^{-p_0-\delta_d}\log^{r+3}(2N),\qquad \delta_d=(2-p_0)/(2d+4).
\]
In particular all nonnegative moments below p0+delta_d are finite. This is an improvement over the joint p0 bound in 3912; it is not the sharp joint cutoff or a finite-degree claim.

## Robust one-strip coefficient
Write H for the positive endpoint's unscaled height. The chart from 3880 has anchor i with positive entry u_i>=H/(d+2), scale t, columns A_j=(s_j,s_j(w_j-w_i)/t), s_j=t/(t+|w_j-w_i|), and z_j=u_j/s_j. Every candidate satisfies |z_j|<=C_d H, has z_i=u_i, and forces the chart matrix to have some absolute column minor exceeding 1/5. Every A_j has first coordinate nonnegative, norm between 1/sqrt(2) and 1. Let Z be the common normalized column sum sum_{j positive} |z_j| A_j/H = sum_{j negative} |z_j| A_j/H. Then Z_1>=1/(d+2), ||Z||<=C_d.

For either support S, put delta_S=max_{a,b in S}|det(A_a,A_b)|. For any j in S, |det(A_j,Z)|<=C_d delta_S by the sum supported on S. When both supports have size >=3, if both delta_S are small, every A_j is within C_d max_S delta_S of the same line RZ, contradicting the robust column minor. Thus one support has a uniformly nontrivial triple outside-row exterior norm c_J (choose a maximizing pair plus any third row). If one support has size 2, let S be the other, of size d. Put b=Z_2/Z_1, bounded dimensionally. For all j in S, |A_{j,2}-b A_{j,1}|<=C_d delta_S. For delta_S below a fixed small constant the unit-size lower bound on columns forces A_{j,1}>=c_d, so |(w_j-w_i)/t-b|<=C_d delta_S. Hence span(w_j:j in S)<= C_d t delta_S <= C'_d delta_S. The same implication holds for larger delta_S by the trivial span<=1. In either case a triple in an original sign support can be chosen with c_J>=c_d S_d, where S_d is the minimum span of d of the d+2 weights (including endpoint marks). The choice can depend on the chart and sign split, not on lattice shape. Singleton signs remain bounded.

Use the single-strip Haar estimate in 3912 with these triples. Unfolding and its dyadic shell sum there bounds the conditional tail for one chart by C_d N^{-p0}log(2N)(1+1/S_d); this is the displayed Phi calculation in 3912 with c_J in place of tS, and uses log(e N^{p0} c_J/C) <= C_d log(2N) on the unsaturated branch as c_J is bounded above. Union across M<=C_d(1+log(1/eta)) chart counts at threshold N/M costs at most M^{p0+1}, where eta is the minimum adjacent gap. If N/M<1, the same claimed inequality is trivial after enlarging the constant. Thus the conditional tail bound is C_d N^{-p0}log(2N) K(W), where K=M^{p0+1}(1+1/S_d).

Ordered uniform gaps have constant density on the simplex of d+1 gaps. P(eta<x)=O_d(x). A span of d marks is at least an interval of d-1 consecutive gaps, and the sum of any d-1 designated gaps has a beta distribution with first parameter d-1. Union over possible intervals gives P(S_d<x)=O_d(x^{d-1}). Consequently K is square integrable: choose 1<q<(d-1)/2 for the S_d^{-2q} term in Hölder, and use all finite log moments for the other factor.

## Polynomial separated-window constants of the successive-strip estimate
For every chart, t>=eta/(d+2) and t<=2. The formula
|det(A_j,A_k)|=t |w_j-w_k|/[(t+|w_j-w_i|)(t+|w_k-w_i|)]>=c_d eta^2
holds for all distinct j,k. By complement Plücker and bounded column norms, 3947's outside-triple c_J and full exterior norm c_U of the selected coordinate rows are >=c_d eta^2. Greedy triple comparisons require no separation factor: in each remaining support subset choose two columns of maximal minor. Circuit vectors formed by this pivot pair and one other coordinate have, after Euclidean normalization, absolute entry >=1/sqrt(3) in their own nonpivot coordinate (both other entries are <=1 before normalization by Cramer and maximality). Their matrix of columns has least singular value >=1/sqrt(3), by projection to the distinct nonpivot rows. This basis therefore proves that the maximal normalized triple-circuit dot product is >= c_d times the projection norm onto the current supported space.

Let W be the direct sum of the two supported relation spaces for the fixed removal sequence, and U the span of the selected coordinate Riesz rows. The selected row map restricted to W has inverse norm <=C_d eta^-2: in each support the two unselected coordinates are solved by its complementary 2-column minor and all other coordinates are prescribed. The row map on the full space has norm <=1 and factors through P_U. Thus the least singular value of P_U|_W and of its adjoint P_W|_U is >=c_d eta^2. Both spaces have dimension r=d-2 and intersection of dimension at least d-4, so at most two singular values of P_W|_U are <1. The d-row Gaussian change of variables from 3947 has determinant |det(P_W|_U)| >= c_d eta^4 by block triangular form in U + Uperp coordinates. Its operator norm is dimensionally bounded. The product Gaussian majorant of 3947 therefore costs prefactor C_d eta^-4, with no eta change to its Gaussian exponents.

Keeping the Plücker constants in 3947, the angular factor in the deterministic strip-volume bound is at most eta^{-a} times the same random product in that proof, where a=2+2r^2/n: factor eta^-2 from c_U^-1 and factor eta^{-2r/n} for each of r stretched strips. Terms from unstretched padding also obey the enlarged bound. The p0 weak-tail estimate then costs eta^{-4-a p0}, including the Gaussian prefactor. If eta^a t<1 for an angular tail threshold t>=1, the power bound with eta coefficient already exceeds a dimensionally positive constant, so it still holds. The conditional shape tail is unchanged. The dyadic unfolding of 3947 now gives
P(G>N|W)<=C_d eta^{-(4+2p0+2r)} M^3 N^{-2}log^r(2N).
Here M^3 is chart union at threshold N/M; one can bound its logarithmic term by log(2N). The exponent 4+2p0+2r=2d+2p0 is at most 2d+3.

## Weighted bad-gap estimate and combination
Improve on plain Cauchy-Schwarz by proving
\[
F(x)=\mathbb E[(1+S_d^{-1})\mathbf 1_{\eta<x}]\ll_d x.
\]
Here S_d is the minimum sum of d-1 consecutive gaps, so bound S_d^{-1} by the sum of reciprocals over the finitely many such intervals I; also union over the gap g_i<x. Given g_i=a<x<=1/2, the other gaps are uniformly distributed on a simplex scaled by 1-a>=1/2. The interval sum is bounded below by the sum over I with i omitted, retaining at least d-2>=2 of the remaining d gaps. Its inverse mean is uniformly bounded by the beta law for the normalized sum (first parameter at least 2). The marginal density of g_i is uniformly bounded. Integrating a over [0,x] proves F(x)<<x. On successive bands 2^{-j-1}x<=eta<2^{-j}x, the chart count M is O_d(1+log(1/x)+j). Using the weighted bound F(2^{-j}x) to sum these bands proves
\[
\mathbb E[K(W)\mathbf 1_{\eta<x}]\ll_d x\log^{p_0+1}(2/x).
\]

Split at eta=N^-beta for beta=(2-p0)/(2d+4). On the good event the separated-window bound is O_d(N^{-2+(2d+3)beta}log^{r+3}(2N)), as M=O_d(log(2N)). On the bad event the robust one-strip bound and the weighted estimate prove O_d(N^{-p0-beta}log^{p0+2}(2N)). These exponents coincide, and p0+2<=r+3. This result is an analytic extension of internal batches 3880, 3912 and 3947, not a claim of priority or external review.
## Scope and verification

The proof uses the [primitive-vector unfolding and single-strip estimate](../higher-mark-haar-hyperplane-and-two-ended-cusps-3912/theorem.md) and the [fixed-weight successive-strips result](../all-angle-haar-moments-below-two-3947/theorem.md). An independent internal audit checked the column-minor and normalized-circuit bounds, the Gaussian determinant loss, the singular-angle estimate, and the conditional beta inverse-mean calculation. This is a limiting joint Haar statement, not a uniform power for finite-degree arithmetic samples or a sharp joint critical exponent.

For six marks specifically, [batch 3929](../six-mark-sharp-joint-haar-moments-3929/theorem.md) already gives the stronger full joint moment cutoff of two. The appeal of the argument here is its common quantitative gain for all dimensions d ≥ 4, particularly for dimensions beyond the six-mark theorem.
