# Exact flat-null degeneracy of the dispersion-ratio curvature test, and a robust distance-matrix alternative

Blake Stone — 31 December 2026

## 1. Scope

Wookyeong Song and Hans-Georg Müller, *Inference for Dispersion and Curvature of Random Objects*, Journal of the American Statistical Association 121(553) (2026), 729–740, DOI 10.1080/01621459.2025.2544377 (online 29 Oct 2025), and latest arXiv:2505.09844v2 (31 July 2025), derive a joint dispersion CLT and propose a studentized curvature-ratio test. Their Theorems 4 and 5 assert a standard normal limit under a flat null, based on (F0)–(F2), (M0), (M2), (S1), respectively (A0)–(A4) for the corresponding intrinsic metric.

We prove that the literal proposed statistic has an exactly zero estimated standard deviation and a deterministic nonzero numerator on every nonconstant sample in a convex Hilbert space, including an explicit compact full-support null satisfying all their assumptions. Thus the stated standard normal null conclusion fails. We do not dispute the joint CLT with its possibly singular covariance, nor the stated dispersion-variance inequalities in the curvature regimes in which they hold.

We also give a finite-matrix alternative for the distinct geometric null of global isometric Hilbert embeddability, equivalently global flatness in the exact triangle-comparison sense for complete geodesic spaces. It is based on the classical Schoenberg negative-type criterion, not a new embedding criterion. The statistic is computable by an eigenvalue and has deterministic zero size under exact null distances, pointwise exponential power against each fixed full-support alternative, and uniform additive-error stability with a known error tolerance. It does not identify local sectional curvature sign or test cancellation of a scalar population dispersion ratio.

## 2. The exact published sample statistic

Use the notation of the source. For i.i.d. random objects \(X,X'\) in a metric space \(M\), define
\[
 V_M=\tfrac12 E d(X,X')^2,\qquad
 V_F=\inf_{z\in M}E d(z,X)^2 .
\]
For a sample \(x_1,\ldots,x_n\), \(n\ge2\), the source Eqs. (4) and (5) are
\[
 \hat\mu=\arg\min_z {1\over n}\sum_i d(z,x_i)^2,\quad
 \hat V_F={1\over n}\sum_i d(\hat\mu,x_i)^2,\quad
 \hat V_M={1\over n(n-1)}\sum_{i<j}d(x_i,x_j)^2.              \tag{1}
\]
The source Eqs. (8),(9) set \(\rho=V_F/V_M-1\) and \(\hat\rho=\hat V_F/\hat V_M-1\). Its covariance estimator (6) is exactly the sample covariance matrix with divisor n of the bivariate rows
\[
 R_i={1\over n-1}\sum_{j\ne i}d(x_i,x_j)^2,\qquad
 A_i=d(\hat\mu,x_i)^2.
\]
Indeed the sample means are \(\bar R=2\hat V_M\) and \(\bar A=\hat V_F\); subtracting their squares/products gives the three displayed entries of (6). The source Eqs. (10),(11) are
\[
 \hat\sigma^2=\hat a^\top\hat\Sigma\hat a,\qquad
 \hat a=\left(-{\hat V_F\over\hat V_M^2},\,{1\over\hat V_M}\right)^\top,\qquad
 T_n={\sqrt{n}\,\hat\rho\over\hat\sigma}.                     \tag{2}
\]
We checked these formulas directly in the current v2 PDF, pp.5–14, and in the indexed published journal full text Eqs.(4),(5),(6) and journal PDF p.734 (§4.1 Theorem 4), p.735 (§4.2 Theorem 5). Page-number PDF links are in §6.

Theorem 1 is a joint CLT with the stated covariance, whose individual variances are assumed to be meaningful through (M2). Theorem 4 then asserts standard normality after studentizing the contrast, including the flat case. Nondegeneracy of an individual variance is not nondegeneracy of this contrast.

## 3. Exact singularity in flat spaces

Proposition 1. Let M be any convex subset of a real Hilbert space, with the Hilbert distance, and let a sample in M be nonconstant. Then, for the exact estimators (1)–(2),
\[
 \hat\rho=-{1\over n},\qquad
 \hat\sigma^2=0.
\]
In particular \(T_n\) is undefined on every such sample, not a finite real-valued standard-normal-asymptotic statistic.

Proof. The arithmetic sample mean \(\bar x\) belongs to M by convexity and uniquely minimizes the empirical mean squared distance by expanding the squared norm. Consequently \(A_i=\|x_i-\bar x\|^2\) and the pairwise sum identity is
\[
 \sum_{i<j}\|x_i-x_j\|^2=n\sum_i\|x_i-\bar x\|^2.
\]
It follows that
\[
 \hat V_M={n\over n-1}\hat V_F>0,\qquad \hat\rho=-1/n.        \tag{3}
\]
For each i the same expansion, using \(\sum_j(x_j-\bar x)=0\), gives
\[
 R_i={n\over n-1}(A_i+\hat V_F),\qquad
 R_i-\bar R={n\over n-1}(A_i-\bar A).                        \tag{4}
\]
The estimated covariance is therefore rank at most one, and if \(v=n^{-1}\sum_i(A_i-\bar A)^2\), \(b=n/(n-1)\), it is precisely
\[
 \hat\Sigma=v\begin{pmatrix}b^2&b\\ b&1\end{pmatrix}.
\]
Because \(\hat V_M=b\hat V_F\), the vector in (2) is orthogonal to \((b,1)\). Thus (2) gives zero estimated variance identically. This includes the case \(v=0\). The numerator of \(T_n\) is \(-1/\sqrt n\ne0\), so no convention for a ratio of two vanishing quantities is relevant. If one instead interprets it as negative infinity the purported normal limit still fails. If one adjusts the finite-sample bias by replacing \(\hat V_M\) with the corresponding V-statistic, the ratio is identically zero; that does not make a nondegenerate Gaussian contrast. \(\square\)

The same cancellation occurs at the population level. For finite-second-moment X with expectation m in M,
\[
 E[\|X-X'\|^2\mid X]=\|X-m\|^2+V_F,\qquad V_M=V_F.
\]
Thus the two influence functions of the source joint CLT coincide after centering. Even when the variance of \(\|X-m\|^2\) is strictly positive, \(\Sigma\) is rank one, and the delta-method asymptotic variance \(a^\top\Sigma a=0\). The delta method itself gives a degenerate first-order limit, not studentized standard normality.

Proposition 2 (literal hypothesis counterexample). Let \(M=[0,1]\) with its ordinary distance and \(X\) uniformly distributed. It satisfies every assumption in the published Theorem 4, as well as the exact-metric assumptions of Theorem 5 (use A=[0,1] inside the ambient interval [-1,2], so its intrinsic distance is still ordinary). Nevertheless \(T_n\) is undefined with probability one for each \(n\ge2\).

Indeed M is complete, geodesic, globally flat and totally bounded (F0). Its Fréchet objective is \((z-1/2)^2+1/12\); the unique minimizer has strictly positive objective separation outside every nonempty ε-complement, establishing (F1). In (F2), any ball of radius δ in M is an interval of length at most 2δ, so a cover by balls of radius δε/2 has at most \(2+\lceil4/\epsilon\rceil\) elements. Thus
\[
 \delta\int_0^1 [1+\log(2+\lceil4/\epsilon\rceil)]^{1/2}d\epsilon
 \longrightarrow0
\]
by integrability of the displayed function, uniformly in ball center. The law has full support (S1). The metric moment (M0) is \(E|X-X'|^2=1/6\), and every higher moment is finite (including M1/M3, although not needed for Theorem 4). The remaining condition (M2) is visibly true:
\[
 E[(X-X')^2\mid X]=(X-\tfrac12)^2+\tfrac1{12},\quad
 \operatorname{Var}(E[(X-X')^2\mid X])=\tfrac1{80}-\tfrac1{144}=\tfrac1{180}>0.
\]
The two population variances equal \(1/12\), so the actual null \(\rho=0\) holds. The corresponding intrinsic conditions (A0)–(A4) are exactly full support on A, total boundedness, the same objective separation, the same covering integral, and the same positive conditional second-moment variance. This remains valid if intrinsic distances are supplied exactly, as in the statement before distance-estimation analysis. Samples are nonconstant with probability one by continuity of the uniform law. Proposition 1 applies.

The published Theorems 4/5 do not impose positivity of the delta contrast variance; their (M2)/(A4) impose the individual metric influence-function variance instead. The distinction is explicit in the source equations. If the unstudentized joint CLT and consistency of \(\hat\Sigma\) hold, a correct standard-normal delta-method conclusion is obtained on the restricted class where \(\sigma^2=a^\top\Sigma a>0\), by Slutsky's theorem. It cannot restore the advertised flat null because \(\sigma^2=0\) there, and Proposition 1 is exact. We make no assertion about higher-order limits in arbitrary degenerate nonflat cases. Also the full two-dimensional confidence ellipse Eq. (7) uses an inverse covariance; that inverse does not exist in these nonconstant flat samples.

## 4. Alternative: an exact matrix certificate of global nonflatness

The following is a direct application of classical Schoenberg theory with a statistical robustness statement. It requires no empirical Fréchet mean optimization.

For a finite sample in a metric space, let \(D_n=(d(x_i,x_j)^2)_{i,j=1}^n\), \(H_n=I_n-n^{-1}{\bf1}{\bf1}^{\top}\), and set
\[
 \Delta_n={1\over n}\max(0,\lambda_{\max}(H_n D_n H_n)).
                                                                  \tag{5}
\]
Equivalently it detects whether the classical double-centered Gram matrix \(-H_nD_nH_n/2\) has a negative eigenvalue. This is a standard classical multidimensional-scaling criterion.

We recall the Schoenberg criterion with a short proof for clarity. A metric space embeds isometrically into a real Hilbert space if and only if
\[
 \sum_{i,j}a_i a_j d(y_i,y_j)^2\le0
 \quad\text{whenever } \sum_i a_i=0                           \tag{6}
\]
for every finite list and real coefficients. The necessity follows by expanding squared Hilbert distances: the left side is \(-2\|\sum_i a_i y_i\|^2\). Conversely fix a basepoint o and on the real vector space of finite formal signed sums \(\sum a_i\delta_{y_i}\) with zero total coefficient put the bilinear form \(-\tfrac12\sum a_i b_j d(y_i,z_j)^2\). Condition (6) gives positive semidefiniteness. Quotient by the radical (Cauchy–Schwarz identifies zero-norm vectors) and complete to a real Hilbert space. Sending y to the class of \(\delta_y-\delta_o\) preserves distance exactly. This is the squared-distance negative-type formulation of Schoenberg's 1938 embedding theorem.

If the original space is complete and geodesic, any isometric Hilbert embedding has closed convex image: completeness gives closedness, and the image of a geodesic between x and y must be their straight segment by equality in the Hilbert triangle inequality. Hence this is a global flatness null. It is also precisely the globally flat comparison-triangle property (the exact Euclidean comparison, not merely a locally flat manifold). For completeness, global equality of Euclidean triangle comparison gives, for every midpoint m of x,y and all z,
\[
 d(m,z)^2=\tfrac12[d(x,z)^2+d(y,z)^2]-\tfrac14 d(x,y)^2.       \tag{7}
\]
From (7) construct recursively, for any dyadic probability weights p_i on a finite list y_i (represent them by equal repeated atoms and recursively take midpoints), a point b with
\[
 d(b,z)^2=\sum_i p_i d(y_i,z)^2-C_p\quad\text{for every }z.
\]
This induction starts with one point and uses (7) when combining two equal-size blocks; the new constant is half the sum of the previous constants plus a quarter of the squared distance between the two block points. At z=b the identity gives \(C_p=\sum_i p_i d(y_i,b)^2\); averaging the identity over z=y_j gives \(\sum_{i,j}p_i p_j d(y_i,y_j)^2=2C_p\). For two dyadic probability vectors p,q with points b_p,b_q, averaging the identities in both blocks gives
\(\sum_{i,j}p_i q_j d(y_i,y_j)^2=C_p+C_q+d(b_p,b_q)^2\). The signed coefficients p−q therefore satisfy (6). Approximate arbitrary probability weights by dyadic weights in the finite simplex and take limits. Every nonzero real coefficient vector of zero sum is a positive scalar multiple of a difference of probabilities, proving (6). In the other direction a convex Hilbert subset plainly has global exact Euclidean comparison. Thus the null in (5) is the natural globally flat geodesic class. Flat tori with their intrinsic geodesic metrics, for example, are locally flat but not globally flat in this sense.

Theorem 3 (finite-sample and robust pointwise consistency). Let \(X_i\) be i.i.d. random objects from any full-support probability on a metric space M. If M admits an isometric Hilbert embedding, then \(\Delta_n=0\) for all n and all samples. If M does not, there are constants \(\delta_*>0,c_*>0,C_*<\infty\) depending only on the space and distribution such that
\[
           P(\Delta_n\ge\delta_*)\ge1-C_*e^{-c_*n}.           \tag{8}
\]
No compactness, dimension, smoothness or moment assumption is needed for the exact-distance statement.

Suppose instead the observed symmetric squared-distance matrix \(\widetilde D_n\) satisfies
\[
     \max_{i,j}|(\widetilde D_n)_{ij}-(D_n)_{ij}|\le\varepsilon_n .
\]
Then its statistic \(\widetilde\Delta_n\) satisfies
\[
             |\widetilde\Delta_n-\Delta_n|\le\varepsilon_n.   \tag{9}
\]
In particular, if a known nonnegative bound \(\varepsilon_n\to0\) holds, rejecting when \(\widetilde\Delta_n>\varepsilon_n\) gives zero false positives under the exact global-flat null and eventual power tending to one for every fixed nonembeddable alternative, exponentially as in (8) for all sufficiently large n. If the uniform error bound holds with probability \(1-\eta_n\), the same statements hold with false-positive bound \(\eta_n\) and an additional \(\eta_n\) in the failure probability, without any independence condition on the errors. For exact distances threshold zero is sufficient. A level-α test (in the sense of size at most α) already follows from zero false positives; randomization on nonrejection can give exact size if desired, but is not needed.

Proof. Condition (6) implies the finite centered quadratic form is nonpositive for every Hilbert-compatible sample, hence (5) is zero deterministically.

If condition (6) fails, choose a finite witness \(y_1,\ldots,y_m\) with coefficients \(a_j\), zero sum, normalized \(\sum |a_j|=1\), and \(\sum a_i a_j d(y_i,y_j)^2=\eta>0\). Combine repeated points and delete zero coefficients to make the points distinct. By continuity of the squared distances, choose mutually disjoint open balls \(U_j\) around y_j sufficiently small that for every \(z\in U_i,z'\in U_j\), including i=j,
\[
      |d(z,z')^2-d(y_i,y_j)^2|<\eta/2.
\]
Full support gives \(p_j=P(U_j)>0\). Let \(m_j\) be the sample counts in U_j. By the binomial Chernoff estimate and a union bound, the event \(m_j\ge np_j/2\) for every j has probability at least \(1-\sum_j\exp(-np_j/8)\).

On this event, for each observation in U_j assign weight \(b_i=a_j/m_j\), all other observations weight zero. Then \(\sum_i b_i=0\), \(\sum_i |b_i|=1\), and by grouping all pairs into the neighborhoods
\[
 b^\top D_n b\ge\eta-\tfrac12\eta\sum_{i,l}|b_i b_l|=\eta/2.
\]
Moreover \(\|b\|_2^2=\sum_j a_j^2/m_j\le (2/n)\sum_j a_j^2/p_j\). Since \(H_n b=b\), the Rayleigh quotient gives
\[
 \Delta_n\ge\frac{\eta}{4\sum_j a_j^2/p_j}=\delta_*>0.
\]
This proves (8), e.g. \(C_*=m,c_*=\min p_j/8\); by Borel–Cantelli also eventual almost-sure detection. The proof explicitly uses observations repeated across each witness neighborhood to keep the signal after dividing the eigenvalue by n. It is not a generic convergence claim for a fixed-size submatrix eigenvalue divided by n.

For (9), the symmetric error matrix has Frobenius norm at most \(n\varepsilon_n\), hence spectral norm at most \(n\varepsilon_n\), and multiplication by H on both sides does not increase spectral norm. The maximum eigenvalue varies by at most this norm (Rayleigh quotient), and clipping at zero is 1-Lipschitz. Division by n proves (9). All statistical conclusions follow from (8)–(9). \(\square\)

Practical scope: for estimated intrinsic distances on a bounded metric space, a uniform distance error \(\gamma_n=o(1)\) gives a squared error at most \(2\operatorname{diam}(M)\gamma_n+\gamma_n^2\), so any verified uniform consistency theorem with a usable bound supplies the tolerance. We do not prove uniform consistency for arbitrary nearest-neighbor graph estimators, which the source separately leaves as a research direction. In the absence of a known tolerance, no numerical finite-sample false-positive guarantee is asserted. A small positive \(\Delta_n\) can be a numerical artifact; the theorem describes exact distances or quantified error.

## 5. Consequences and limits

This alternative statistic detects failure of the whole distance geometry to be Hilbert-convex (global flatness for complete geodesic spaces). For unrestricted metric spaces it is different from testing the scalar population equality \(V_F=V_M\). In the complete CAT(0) class with a separable full-support probability of finite second moment, however, Lytchak's recent exact rigidity result (arXiv:2611.13159v1, Proposition 1.4 and Eq. (1.5)) establishes the converse: equality \(V_F=V_M\) forces the closed convex hull of the support, here the whole space, to embed as a closed convex subset of Hilbert space. Thus in that important class the matrix test is also a pointwise consistent test of the precise dispersion-equality null. This is a corollary of Lytchak, not a new variance-equality theorem. It makes no claim of a local-curvature sign test or uniform power over alternatives approaching the null; the witness probabilities and gap in (8) necessarily depend on the alternative.

At a product of mixed positive and negative curvature geometries, a single dispersion ratio may not encode all metric geometry. At the exact Hilbert null it has no first-order sampling noise at all. The problem with the proposed studentization is therefore not fixed by larger samples, by checking the nonzero U-statistic variance, or by using a less biased variance estimator. The centered Gram criterion is one rigorous, classical-geometry-based replacement when the scientific question is global metric flatness.

## 6. Primary references and attribution

- Song–Müller, JASA 121(553) (2026), 729–740, DOI https://doi.org/10.1080/01621459.2025.2544377, online 29 October 2025, latest arXiv:2505.09844v2, https://arxiv.org/pdf/2505.09844v2 . Published full-text endpoint https://www.tandfonline.com/doi/full/10.1080/01621459.2025.2544377 (indexed exact (4)–(6), (M2)); direct published PDF p.734 (§4.1 Eq. (11), Theorem 4) https://www.tandfonline.com/doi/pdf/10.1080/01621459.2025.2544377#page=6 ; p.735 (§4.2 (A4), Theorem 5) https://www.tandfonline.com/doi/pdf/10.1080/01621459.2025.2544377#page=7 . The latest preprint and indexed published equations and statements agree. Credit the general joint dispersion CLT and the curvature-motivated population ratio to this source, not to this note.
- I. J. Schoenberg, *Metric spaces and positive definite functions*, Trans. Amer. Math. Soc. 44 (1938), 522–536, DOI 10.1090/S0002-9947-1938-1501980-0, https://pages.stat.wisc.edu/~wahba/stat860public/pdf1/schoenberg.1938.pdf . The Hilbert embedding/negative-type criterion and centered Gram test are classical. The proof is included to make the proposed statistical correction transparent, with its exact finite-sample and additive-error guarantees.
- Alexander Lytchak, *Euclidean filling inequalities in CAT(0) spaces*, arXiv:2611.13159v1, https://arxiv.org/html/2611.13159v1 , Proposition 1.4, Eq. (1.5) and §13.1, exact integrated variance equality theorem for complete CAT(0) spaces, credited above.
- The source-specific correction and current/historical priority checks found no matching report; classical embedding and CAT(0) rigidity antecedents are expressly credited.
