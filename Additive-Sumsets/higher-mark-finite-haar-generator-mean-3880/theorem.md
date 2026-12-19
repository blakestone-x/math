# Finite mean and a positive extra moment for higher-mark Haar generator counts
December 19, 2026 UTC. Passed independent internal audit. Let d≥3 and let G(W,L) be the first-Betti count in the limiting model of batch 3835, with independent ordered uniform interior weights W and Haar unimodular lattice L in R^d. Then
\[
  \mathbb E G(W,L)^p < \infty\qquad(1\le p<1+1/(3d)).
\]
More precisely, every fixed ordered distinct W with minimum gap \(\eta\) has conditional p-moment at most \(C_{d,p}(1+\log(1/\eta))^p\). Together with batch 3875 this gives a genuine integrability distinction between four marks and five or more. This does not prove uniform boundedness or convergence of finite-degree means, the sharp moment threshold, or any moment above the indicated range.

## Model and decomposition by irregular weight scale

Write \(k=d+2\), \(W=(0,w_1,\ldots,w_d,1)\), and \(T_W v=(-(1-w)\cdot v,v_1,\ldots,v_d,-w\cdot v)\). In the generic case of batch 3835 a first-Betti fiber has exactly two points, of disjoint nonempty supports whose union is [k]; it has one contribution and is determined by their difference \(u=T_W v\) up to sign, since the points are exactly \(u^+\) and \(u^-\). All lifted coordinates of any nonzero lattice vector are nonzero almost surely for each fixed W. Choosing one sign deterministically is optional: all candidate counts can include both signs, which at worst double-counts. 

Given such a difference, let \(H=\sum u^+=\sum u^-\), and let \(i\) maximize the positive coordinate \(u_i\). Let \(j_0\) maximize the magnitude of a negative coordinate. Set
\[
 F=\max_{u_\ell>0>u_m}\min(|u_\ell|,|u_m|)|W_\ell-W_m|.
\]
The two largest sign coordinates each have magnitude ≥H/k; thus \(F/H\ge\eta/k\), and \(F/H\le1\). Assign \(t\) a dyadic power with \(F/H\le t<2F/H\) (including equality at a dyadic endpoint). There are at most \(C_d(1+\log(1/\eta))\) pairs \((i,t)\). For a filled chart fix \(i,t,W\), and put
\[
 s_r=\frac{t}{t+|W_r-W_i|},\qquad z_r=u_r/s_r .
\]
The normalized kernel \(K'\subset\mathbb R^k\) has the two equations \(Az=0\), where column \(A_r=(s_r,s_r(W_r-W_i)/t)^T\). All columns have bounded norm. 

For negative \(r\), \(|u_r||W_r-W_i|\le kF\), since \(u_i\ge H/k\) and \(|u_r|\le H\). For positive \(r\), compare to \(j_0\) instead and use \(|W_i-W_{j_0}|\le kF/H\); this gives \(|u_r||W_r-W_i|\le 2kF\). Therefore \(|z_r|\le(1+2k)H\) for all \(r\). In a pair attaining \(F\), some \(j\) satisfies \(|W_j-W_i|\ge\frac12|W_\ell-W_m|\ge F/(2H)\), and \(|u_j||W_j-W_i|\ge F/2\). Consequently \(|z_i|=u_i\ge H/k\), \(|z_j|\ge F/(2t)>H/4\), and
\[
 |\det(A_i,A_j)|=\frac{|W_j-W_i|}{t+|W_j-W_i|}>1/5 .
\]
In particular \(K'\) has dimension \(d\), and the two pivot coordinates have magnitude at least \(c_d\|z\|\). On a filled chart, **every coordinate form on \(K'\) has norm bounded below by \(c_d>0\)**. To prove this delete a designated coordinate column \(A_r\). If it is not a pivot the old minor remains. If \(r=i\), take determinants of \(\sum z_\ell A_\ell=0\) against \(A_j\), divide by \(z_i\), and use \(|z_\ell/z_i|\le C_d\) to find another minor at least \(c_d\). Deleting \(j\) is symmetric. Using this remaining two-column minor, solve \(Ay=0\) with \(y_r=1\) and only two other potentially nonzero entries; the solution norm is \(O_d(1)\). This shows the claimed norm lower bound. One real witness \(u\) satisfying chart conditions suffices for all these bounds on the fixed matrix; charts without any real witness contribute no generator. The pivots themselves may depend on the individual difference.

The invertible map \(D_s^{-1}T_W:\mathbb R^d\to K'\), with \(D_s=\operatorname{diag}(s_r)\), becomes covolume-preserving after multiplication by a positive scalar depending only on the chart. Under an orthonormal coordinate identification of \(K'\), its image lattice is Haar unimodular (choose the orientation of the identification accordingly). This positive linear coordinate scaling carries the original nonnegative orthant fiber and all supports exactly to the normalized ones in the new kernel. All ratio and pivot size assertions are unchanged under the common scalar. In what follows, \(v\in K'\) denotes the **scaled difference vector itself**, not its original active projection. For each chart count only those generators whose difference has a sign that is eligible for the chart. We may freely apply intrinsic Haar rotations to the normalized lattice for estimating the expectation, testing chart membership on each rotated candidate anew. No dependence of the chart on the sampled lattice is introduced.

## Directional estimate on each normalized chart

Let \(R\le\lambda_d<2R\) be a dyadic shell, \(R\ge1\), and put \(Q=\lambda_{d-1}\). Lattices with \(\lambda_d<1\) are covered separately below. Choose independent vectors \(b_r\) at the successive minima. For an eligible vector \(v\), \(v^+\) and \(v^-\) are the candidate points; their midpoint has entries \(|v_r|/2\). Add a large margin \(C_d R\) to every coordinate other than its two robust pivots, adjusting the pivots to keep the perturbation in \(K'\). Matrix entries and the two-column inverse are uniformly bounded, so this costs \(O_d(R)\). Rounding to a point of the original fiber costs at most \(\frac12\sum_r\|b_r\|=O_d(R)\). If \(\|v\|\) exceeds \(C_dR\), the two pivot margins, already at least \(c_d\|v\|\), likewise survive, giving a strictly positive point. Thus eligible generators have \(\|v\|\le C_dR\), uniformly over all charts.

Let \(V\) be the span of \(b_1,\ldots,b_{d-1}\) and \(\nu\) a unit normal in \(K'\). For each triple \(J\) of coordinate indices, fix any unit vector \(a_J\in K'\) supported on \(J\), which exists by two linear equations in three variables. Assume \(|\nu\cdot a_J|\ge\delta\) for all triples, with \(0<\delta\le2\), and suppose \(m=\min_r|v_r|>C_d\sqrt{Q\|v\|/\delta}\). Then \(v\) cannot generate. Indeed choose the endpoint whose support contains a triple \(J\) (at least one support has ≥3 entries since \(k\ge5\)). Perturb it toward the other candidate by a fraction \(c=2dQ/m\). Since \(\|v\|\ge m\) and \(\delta\le2\), our large-constant inequality guarantees \(c\le1/4\) and \(m\gg_d Q\). This perturbation creates margin at least \(2dQ\) in all formerly zero coordinates. Subtract a multiple of \(a_J\) so that the perturbation belongs to \(V\); the change has norm at most \(c\|v\|/\delta<m/4\) by increasing \(C_d\). It does not affect any formerly zero coordinate. Rounding the resulting displacement in the span of \(b_1,\ldots,b_{d-1}\) to a lattice displacement costs at most \((d-1)Q/2\). Hence all coordinates of the new point are strictly positive. This contradiction does not require any angular separation within the triple, nor any control on arrangement of positive and negative pivot signs.

For fixed lattice and vectors, rotate intrinsically by Haar on \(\mathrm{SO}(K')\). By the bounded one-coordinate sphere density for \(d\ge3\), rotation gives probability \(O_d(\delta)\) that some triple normal condition fails. For any fixed nonzero \(v\), the probability some coordinate has absolute value \(\ll_d \sqrt{Q\|v\|/\delta}\) is \(O_d(\min(1,\sqrt{Q/(\delta\|v\|)}))\), by the uniform norm bound below for the coordinate forms on \(K'\). Use a union bound; no independence between the rotating normal and candidate direction is assumed.

The rotation-invariant lattice count is
\[
 \#(L\cap B_S)\ll_d\prod_{r=1}^d(1+S/\lambda_r).
\]
For completeness the chosen \(b_r\) generate a sublattice of index at most \(\prod\lambda_r\ll_d1\) by Minkowski's second theorem. Within each of its finitely many cosets, apply Cramer's rule to \(b_r\): each coefficient ranges over a translated integer interval of length \(O_d(S/\lambda_r)\). The determinant has absolute value at least one and the cofactor bound is the product of the other minima. Consequently the candidate count is \(O_d(R^d)\), and the count up to \(S\) is \(O_d(R S^{d-1})\) whenever \(Q\le S\le C_dR\).

For \(Q\le R\) choose \(\delta=(Q/R)^{1/3}\) and \(B=Q/\delta\); then \(Q\le B\le R\). The normal cost is at most \(O_d(R^d \delta)\). The vectors of length ≤B number at most \(O_d(R B^{d-1})\). In successive dyadic annuli of upper radius \(S\ge B\), the coordinate cost is at most \(O_d(R S^{d-1}\sqrt{B/S})\). Summing up to \(C_dR\) costs \(O_d(R^d\sqrt{B/R})=O_d(R^d\delta)\); this also bounds the below-B count. When \(Q>R\), the crude count suffices for the same claimed estimate. The conditional rotation average of the chart count is thus
\[
 O_d\bigl(R^{d-1/3}Q^{1/3}\bigr).
\]

## Haar and weight integration

By transference, \(\lambda_1(L^*)\ll_d R^{-1}\) and \(\lambda_2(L^*)\ll_d Q^{-1}\) in the shell. Haar duality and Siegel's mean bounds shell mass by \(O_d(R^{-d})\). With \(Q\ge a\ge1\), count two ordered independent dual points in balls of radii \(O_d(R^{-1})\), \(O_d(a^{-1})\). The independent-pair term of Rogers' mean-value formula (valid for \(2<d\)) gives the expected independent count as the product of ball volumes, yielding shell mass \(O_d(R^{-d}a^{-d})\). It follows that \(\mathbb E[\mathbf1_{\rm shell}Q^{1/3}]\ll_d R^{-d}\). Haar rotation invariance proves \(\mathbb E[G_{\rm chart}\mathbf1_{\rm shell}]\ll_d R^{-1/3}\). The deterministic \(O_d(R^d)\) bound on each chart count then gives p-moment shell contribution \(O_{d,p}(R^{d(p-1)-1/3})\), summable in the indicated range. The bounded part \(\lambda_d<1\) is harmless: product of minima is bounded below, giving a dimensionally uniform positive lower bound on the shortest minimum, and the midpoint proof with \(R=1\) and packing bound the count uniformly.

The number of charts is \(M(W)\ll_d1+\log(1/\eta)\). If a generator qualifies in two signs/chart choices, count it in both; no unique assignment is required. In all cases \(G\le\sum_{\rm charts}G_{\rm chart}\) when each chart count includes every eligible generator. Convexity bounds \(G^p\le M(W)^{p-1}\sum G_{\rm chart}^p\). Uniform chart moments yield the asserted conditional bound. For ordered independent uniforms, \(\mathbb P(\eta<\epsilon)=O_d(\epsilon)\) by a union bound over endpoint and pair differences of the unordered original uniforms. Hence the logarithmic power is integrable, proving the full Haar assertion.

Sources: [Rogers, Mean values over the space of lattices, Acta Math. 94 (1955), 249–287](https://doi.org/10.1007/BF02392493), linearly independent term for rank two; [Banaszczyk, New bounds in some transference theorems in the geometry of numbers](https://doi.org/10.1007/BF01445125), dimension-dependent bounds suffice; [batch 3835](https://github.com/blakestone-x/math/blob/052062301b6fd934dc27daae7108d47e85b72724/Additive-Sumsets/fixed-degree-monomial-curve-betti-law-3835/review.md), fiber model. A primary-literature search and conditional lattice-avoidance literature yielded no directly matching moment result; no priority claim. The full weight rescaling, fiber positivity argument and integrated cusp bounds passed a separate cold audit. This is not external peer review.
## Endpoint tail sharpening
The per-chart estimate also gives the endpoint tail \(\mathbb P(G_{\rm chart}\ge N)\ll_d N^{-1-1/(3d)}\) for \(N\ge1\): the lattice point cap \(G_{\rm chart}\ll_d R^d\) excludes all shells \(R<c_d N^{1/d}\), and Markov on the remaining shells bounds the probability by \(N^{-1}\sum_{R\ge c_d N^{1/d}}O_d(R^{-1/3})\). The bounded shell is covered by enlarging the constant. For fixed \(W\), put \(M=\max(1,M(W))\) and use a union bound on the chart events \(G_{\rm chart}\ge N/M\). This gives
\[
\mathbb P(G(W,L)\ge N\mid W)\ll_d M^{2+1/(3d)}N^{-1-1/(3d)}.
\]
This also holds when \(N/M<1\) by the trivial bound. Since the displayed power of \(M\) is integrable over ordered uniform weights, the unconditional bound \(\mathbb P(G\ge N)\ll_d N^{-1-1/(3d)}\) follows. The moment at the upper-bound endpoint itself is not asserted finite. This sharper tail falls strictly above exponent one but does not match the exponent \(d-1\) in the cusp lower bound.

## Reproduction

`node check-chart.cjs` checks the robust chart minors exactly, including after removal of each designated column. It replays 10,353 lifted rational directions across dimensions 3 through 9 and 82,740 deleted-column checks. The exact finite replay supplements the analytic proof; it does not test the Haar averages.
