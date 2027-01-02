# Wigner positivity of iid random states: elliptic universality, real-pair critical-window shift, and mana

January 2, 2027. Companion to the Haar-induced Wigner critical-window theorem and the iid elliptic stabilizer-magic threshold theorem.

## Abstract

For any fixed odd prime p and d=p^n tending to infinity, let W=ZZ* where the d-by-k entries of Z are iid copies of a fixed centrally symmetric complex random variable z with E|z|²=1 and E exp(c|z|²)<∞ for some c>0. Let rho=W/Tr W and use the standard Gross phase-point frame. All these laws, including discrete laws and real laws, have the same leading Wigner-positivity threshold k~4d log d. The critical window has two distinct universality classes. If tau=|Ez²|<1, putting k/d=4 log d−log log d−log(8 pi)+2x+o(1) gives a Poisson(e^−x) count of negative coordinates, an explicit compound-Poisson mana limit, and positivity probability exp(−e^−x), exactly as for Haar complex Wishart. If tau=1, conjugate phase-points agree identically, the critical center instead contains −log(32 pi), the count is twice Poisson(e^−x), and the scaled mana is twice the same compound-Poisson law. Exceptional real phase-points do not contribute at either critical scale. No absolute continuity or moment assumptions beyond the indicated fixed exponential-square law are required. The proof uses the monomial parity structure to obtain uniform quadratic-form exponential moments, low-dimensional tilted relative deviations, and exact covariance and conjugate-pair counting.

## 1. Setup and statements

Let Q=F_p^n, d=|Q| and chi a fixed nontrivial additive character of F_p. The standard phase-points indexed by u=(a,b) in Q×Q act on the computational basis by
\[
 A_{a,b}|r\rangle=\chi(2b\cdot(a-r))|2a-r\rangle .                         (1)
\]
Changing the overall sign convention for b has no effect on any result. Directly A_u=A_u*, A_u²=I, Tr A_u=1, Tr A_u A_v=d 1_{u=v}, sum A_u=d I. Also A_u^t=A_{\bar u}, where \bar u=(a,-b). A_u has exactly one diagonal entry, at a, equal to 1. All remaining coordinates are exchanged in (d−1)/2 disjoint unordered pairs.

The variable z has law invariant under z→−z, E|z|²=1 and fixed exponential-square moment. Multiplication of all entries by a deterministic phase leaves W unchanged, so take Ez²=tau in [0,1]. Write
\[
 \kappa=E|z|^4-2-\tau^2.
\]
Let S_u=Tr(A_u W), T=Tr W, Y_u=(S_u−k)/sqrt(kd), and q=sqrt(k/d). Thus negative coordinates are exactly Y_u<−q when T>0. If T=0 define rho=I/d; this event has probability exponentially small in dk, uniformly in k≥1. The normalized Wigner coordinate is w(u)=S_u/(dT) when T>0. Define N as the number of negative coordinates and M=log(sum |w(u)|), natural log. A negative coordinate has mark E_u=−S_u/d=q(−Y_u−q). Put V=sum max(E_u,0). Then M=log(1+2V/T) when T>0.

Theorem 1 (leading threshold). For each fixed epsilon>0, uniformly over integer sequences k≥1,
\[
\begin{array}{ll}
 k\le(1-\epsilon)4d\log d &: \Pr(N=0)\longrightarrow0,\\
 k\ge(1+\epsilon)4d\log d &: \Pr(N=0)\longrightarrow1.
\end{array}                                                            (2)
\]
The first range is empty if epsilon≥1.

Theorem 2 (critical window). Fix x real. If 0≤tau<1 and
\[
 k/d=4\log d-\log\log d-\log(8\pi)+2x+o(1),                             (3)
\]
then N converges in law to P~Poisson(e^−x), Pr(N=0)→exp(−e^−x), and
\[
 \frac{dk}{2}M\Longrightarrow \sum_{j=1}^{P} L_j,\qquad
 \frac{dk}{2} EM\longrightarrow e^{-x},                                 (4)
\]
with independent standard exponential L_j independent of P.

If tau=1, replace (3) by
\[
 k/d=4\log d-\log\log d-\log(32\pi)+2x+o(1).                            (5)
\]
Then N converges to 2P, Pr(N=0)→exp(−e^−x), and the limits in (4) are instead 2 sum L_j and 2e^−x. The marked process of generic conjugate-pair representatives has the same Poisson intensity e^−x e^−y dy as the generic point process for tau<1. In both cases the d real phase-points b=0 have a negative-coordinate probability of tending to zero collectively.

The statements concern the standard fixed odd-prime Gross frame in the basis in which the entries are iid. They do not claim basis-independent universality for arbitrary involution frames, arbitrary nonsymmetric entry laws, heavy tails or a varying ellipticity tau approaching 1.

## 2. One-column moments and uniform cumulants

For a column X with iid entries, let
\[
 \xi_u=(X^*A_uX-1)/\sqrt d.
\]
For arbitrary Hermitian B,C direct independence and E z=0 give
\[
 {\rm Cov}(X^*BX,X^*CX)
 ={\rm Tr}(BC)+\tau^2{\rm Tr}(BC^t)+\kappa\sum_i B_{ii}C_{ii}.             (6)
\]
Indeed only index pairings in the expansion of the two products survive. Distinct index pairs contribute the usual cross contraction and the anomalous contraction Ez² E bar z²; when all four indices coincide, the correction from the three paired contractions to E|z|^4 is precisely kappa. The product-of-means contraction cancels on centering. Therefore
\[
 C_{uv}:=E\xi_u\xi_v=1_{u=v}+\tau^2 1_{u=\bar v}
                 +(\kappa/d)1_{a_u=a_v}.                               (7)
\]
A generic b≠0 has variance 1+kappa/d and a real b=0 has variance 1+tau²+kappa/d. If tau=1, E(Im z)^2=(1−tau)/2=0, so all entries are real almost surely after the deterministic phase rotation, and S_u=S_{\bar u} exactly.

Lemma 1. For every fixed r there are positive constants c_r,C_r depending only on r and the entry law, such that for every d and every ordered tuple of distinct phase-points,
\[
 E\exp(c_r |\boldsymbol\xi|)\le C_r.                                    (8)
\]
The log mgf K(v)=log E exp(v·boldsymbol xi) has an analytic branch on a fixed complex neighborhood of 0 and uniformly there, on a smaller neighborhood, 
\[
 K(v)=\tfrac12 v^t C v+O_r(|v|^3),\quad
 \nabla K(v)=Cv+O_r(|v|^2),\quad
 \nabla^2K(v)=C+O_r(|v|).                                                (9)
\]
Proof. By (1), X* A_u X is the sum of |X_a|² and independent pair terms 2 Re(phase bar X_i X_j), one for each unordered reflected pair. All pair terms have zero mean. The centered diagonal term and pair terms have uniformly bounded exponential absolute moments since 2|X_i X_j|≤|X_i|²+|X_j|². For each term B centered, the scalar log mgf is O(t²) uniformly for sufficiently small real t, by exponential Taylor remainder. Independence over the disjoint pairs gives E exp(t xi_u)≤exp(C t²) for |t|≤c independent of d. Thus E exp(c|xi_u|) bounded. Hölder proves (8) for each fixed r. It also provides a uniform bound for all fixed derivatives on a complex polydisk. Since the means are zero, or just by uniform first absolute exponential moment, the mgf differs from 1 by O_r(|v|) there; choose a smaller disk where this is at most 1/2. Its log is analytic and Cauchy estimates yield (9), with (7) for its Hessian. QED.

Since Y=(1/sqrt k) sum independent columns xi, the joint log mgf is
\[
 L(\lambda)=k K(\lambda/\sqrt k)=\tfrac12\lambda^t C\lambda
     +O_r(|\lambda|^3/\sqrt k),                                       (10)
\]
with gradient and Hessian remainders O_r(|lambda|²/sqrt k) and O_r(|lambda|/sqrt k). This holds on the corresponding expanding disk.

## 3. Moderate deviations for arbitrary fixed tuples

Call a tuple unpaired if it contains no two distinct conjugate points. Let σ_i²=1 for generic points and 1+tau² for real points. By (7), for every unpaired r-tuple C=diag(σ_i²)+O_r(1/d). The following relative estimate is the main tool:
\[
 \Pr(Y_{u_i}<-z_i,\ 1\le i\le r)
 =(1+o(1))\prod_{i=1}^r\Phi(-z_i/\sigma_i)                              (11)
\]
uniformly for k≥d/log d, 0≤z_i≤C_0 sqrt(log d), distinct unpaired tuples with r fixed. Here Phi is the standard normal cdf and constants depend on fixed r,C_0,entry law. In particular atoms at thresholds cause no problem.

Proof. Put lambda_i=−z_i/σ_i² and tilt each column by exp(lambda·xi/sqrt k−K(lambda/sqrt k)). Under this independent tilted-column law the mean of Y is
\[
 \nabla L(\lambda)=-z+O_r(|z|/d+|z|^2/\sqrt k)
\]
and its covariance is D+O_r(d^-1+|z|/sqrt k), D=diag(σ²). These covariance matrices are uniformly nondegenerate for large d. Equation (8) gives a uniform third absolute centered moment of one tilted column, since lambda/sqrt k=o(1), and uniformly bounded covariance inverses. Bentkus' fixed-dimensional convex-set Berry–Esseen inequality [B] gives a uniform O_r(k^-1/2) probability error over all rectangles for the centered normalized sum, after whitening. For U=Y+z, comparing the resulting Gaussian to N(0,D) adds
\[
 O_r((1+|z|)/d+(|z|+|z|^2)/\sqrt k)
\]
in total variation, by the elementary relative entropy formula and Pinsker inequality for nondegenerate fixed-dimensional Gaussians. This error, multiplied by any fixed power of log d, tends to zero.

The change of law for the desired event gives the prefactor
\[
 e^{L(\lambda)+\lambda\cdot z}
 =\exp(-\tfrac12\sum z_i^2/\sigma_i^2+o(1))
\]
times the tilted expectation of product exp(z_i U_i/σ_i²) 1_{U_i<0}. For z_i>0 each bounded weight is an integral mixture of rectangular indicators,
\[
 e^{c u}1_{u<0}=\int_0^\infty c e^{-ct}1_{-t\le u<0}\,dt,\quad c>0,
\]
and for z_i=0 it is a half-line indicator. Therefore the box error applies to the entire product weight. For N(0,D) the expectation factorizes, each factor equaling exp(z_i²/(2σ_i²))Phi(−z_i/σ_i) and bounded below by c/(1+z_i). The probability error is relative o(1), proving (11). Open or closed rectangle conventions are covered by convex-set BE, or by monotone limits of slightly shifted boundaries. 

Lemma 2 (small k). For unpaired fixed r-tuples and k<d/log d, Y converges uniformly in distribution in the orthants needed here to N(0,D). In particular if z_i=q=sqrt(k/d), the relative estimate (11) remains true.

Proof. Fix a real coefficient vector v. The scalar linear combination of the centered quadratic forms for one column is a sum of O_r(d) real variables, each depending on at most two independent entries, according to the reflected edges of r phase-points and their diagonal terms. Each entry belongs to at most r reflected edges or loops, so the terms have a dependency graph of degree bounded only by r (parallel terms may be retained as separate vertices). Across k columns take disjoint copies of this graph, with O_r(kd) vertices. All fixed moments of each term are bounded uniformly by the exponential moment of |z|². In any joint cumulant of a fixed order ℓ, disconnected ordered tuples of graph vertices give zero by independence (the usual logarithm of multivariate mgf characterization; finite moments suffice), and there are O_{r,ℓ}(kd) connected ordered tuples, repetitions allowed. Each corresponding cumulant is bounded by a constant depending only on r,ℓ,v and the law by its partition formula. Thus for the normalized scalar sum every cumulant of order ℓ≥3 is O((kd)^{1−ℓ/2})→0. The covariance is (7), converging uniformly to D for unpaired tuples. The first two cumulants and vanishing higher cumulants give convergence of all fixed moments to the Gaussian moments. Tightness and the Gaussian moment determinacy prove convergence in law. Cramér–Wold, and contradiction by a sequence of tuples if uniformity fails, give the joint claim. Since q→0, the moving orthant has limit probability 2^-r, proving the relative version. QED.

## 4. Leading threshold

For the upper side choose a single phase-point of variance σ_u², with σ_u²=1+O(1/d) or 1+tau²+O(1/d). Chernoff using lambda=−q/σ_u² and (10) is valid even for arbitrarily large k: lambda/sqrt k=−1/(σ_u² sqrt d) lies in the fixed analytic disk. It gives
\[
 \Pr(Y_u<-q)\le \exp\left[-\frac{k}{2d\sigma_u^2}
                                  +O(k/d^{3/2})\right].                (12)
\]
The error is a uniformly vanishing relative fraction of k/d. There are d²−d generic points with σ²=1+O(1/d), and d real points with σ²≤2+O(1/d). For k≥(1+epsilon)4d log d both union bounds tend to zero. 

For the lower side take a deterministic set U containing one representative of each generic conjugate pair, of size (d²−d)/2. Every fixed tuple drawn from U is unpaired and generic. Lemmas 1–2 imply for r=1,2 the relative tail estimates uniformly in all k≤(1−epsilon)4d log d, by splitting at d/log d. Thus the count on U has expectation asymptotic to |U|Phi(−q), which tends to infinity by the Gaussian lower tail bound, and variance divided by its squared expectation tends to zero. Chebyshev implies it is nonzero with probability tending to one. This proves Theorem 1.

## 5. Critical windows and conjugate collisions

For tau<1 let U be all d²−d generic points; for tau=1 take just one representative per pair. Write m=|U|. At the corresponding critical scale (3) or (5), elementary Mills asymptotics give
\[
 m\Phi(-q)\longrightarrow \Lambda=e^{-x}.                              (13)
\]
Indeed exp(−q²/2)=d^-2 sqrt(log d) sqrt(C) e^-x (1+o(1)) and q~2sqrt(log d), with C=8pi or 32pi. The factor m/d²=1 or 1/2 produces (13).

For any bounded nonnegative marks y_i and distinct unpaired generic tuple, (11) applies at z_i=q+y_i/q. Hence
\[
 \Pr(E_{u_i}>y_i\ \forall i)
 =(1+o(1))\Phi(-q)^r\exp(-\sum_i y_i),                                 (14)
\]
uniformly in labels and marks from a fixed compact set. This uses the elementary Gaussian tail ratio at q→∞.

If tau<1 some tuples contain full conjugate pairs. Suppose exactly ℓ disjoint pairs occur among the r distinct generic labels. Their number is O_r(d^{2(r−ℓ)}): choose one label per pair or singleton, then fill the finitely many positions. Equation (7) gives C equal to independent singleton blocks 1 and pair blocks [[1,tau²],[tau²,1]], up to O_r(1/d). Choose lambda_i=−q for singleton positions and −q/(1+tau²) for paired positions. By (10), for marks y_i≥0,
\[
 \Pr(E_{u_i}>y_i\ \forall i)
 \le \exp\left[-\tfrac12 q^2\left(r-2\ell+\frac{2\ell}{1+\tau^2}\right)
              -\sum_i\frac{y_i}{c_i}+o(1)\right],                     (15)
\]
where c_i=1 for singletons and c_i=1+tau² for paired positions. The o(1) is uniform over labels and over all y_i because the tilt is fixed at q. Multiplying the bound by the number of tuples gives
\[
 O_r((\log d)^{r/2} d^{\,2\ell-4\ell/(1+\tau^2)})
                    \exp(-\sum_i y_i/c_i).                           (16)
\]
For every fixed tau<1 and ℓ≥1 this vanishes, uniformly in y_i≥0, and its mark integral also vanishes (including fixed polynomial weights). For tau=1 the chosen U contains no distinct pair by definition.

Equations (13)–(16) prove all joint factorial moments of the negative marked count on U converge to those of the Poisson point process on [0,∞) of intensity Λ e^-y dy. To be explicit, for finitely many disjoint intervals [a,b) in the positive mark axis, inclusion–exclusion in (14) gives the correct products of intensity integrals for each mixed factorial moment. Tuples with pairs are bounded by (16); endpoint equalities can either be handled with closed/strict variants of (11), or directly by differences of tails and the same relative limit. Factorial moments characterize the independent Poisson vector: bounded first moments give tightness, bounded higher moments give uniform integrability for each fixed moment, and Poisson moments determine the limit by their exponential generating function. In particular the total negative generic count on U converges to P. For the sum of positive marks on U use a mesh of width delta on [0,L] and approximate by the finite interval counts. The error is ≤delta times the count, a tight family; marks >L occur with probability ≤their expected count, tending to Λ e^-L by (14). Let delta→0 and L→∞. The sum converges to sum_{j=1}^P L_j with the stated independent Exp(1) marks.

For real phase-points (b=0), write σ²=1+tau². The unpaired scalar estimate (11) gives at either critical center
\[
 d \Pr(Y_u<-q)=(1+o(1))d\Phi(-q/\sigma).
\]
For sigma²<2 this tends to zero by the power d^{1−2/σ²}; for sigma²=2, Mills gives O((log d)^−1/4), also tending to zero. The union bound removes all real points with probability tending to one. For tau=1 exact equality S_u=S_bar u doubles the generic count and every positive mark, so the count and positivity limits are as in Theorem 2.

## 6. Mark moments, normalization, and mana expectation

Let V_G be the sum of positive marks on U and V_R the sum over real points. We prove
\[
 E V_G\to\Lambda,\quad E V_G^2=O(1),\quad
 E V_R\to0,\quad E V_R^2\to0.                                          (17)
\]
For unpaired generic tuples of order r=1,2 and marks ≤log d, the relative estimate (11) and (13) bound
\[
 m^r\Pr(E_{u_i}>y_i\ \forall i)\le C_r e^{-\sum y_i}.
\]
Here q+y_i/q=O(sqrt log d), and the Gaussian tail ratio is ≤exp(−y_i) by direct change of variable in the normal tail integral. Outside the box max y_i≤log d, the fixed tilt as in (15), all c_i=1, gives instead C_r(log d)^{r/2} exp(−sum y_i). Its integral with any fixed polynomial weight outside that box tends to zero. For conjugate-pair tuples, (16) controls the full mark integral without cutoff. Integrating scalar survival functions for first and second moments and the order-two joint survival for cross terms proves the first two assertions in (17); dominated convergence on bounded mark sets gives E V_G→Λ, and the exponentially integrable bounds control the rest.

For real tuples (all distinct, hence unpaired), use σ²=1+tau². For r=1,2 and marks ≤log d, (11) gives
\[
 d^r\Pr(E_{u_i}>y_i\ \forall i)
 \le C_r [d\Phi(-q/\sigma)]^r e^{-\sum y_i/\sigma^2}.
\]
This coefficient tends to zero as just proved. On the complementary region fixed tilt λ_i=−q/σ² gives bound C_r [d exp(−q²/(2σ²))]^r exp(−sum y_i/σ²); the bracket grows at most as a fixed power of log d since σ²≤2 and both window centers have −log log d. Its integrals outside max y_i≤log d are negligible even with polynomial weights. The second two assertions in (17) follow. Cauchy–Schwarz controls cross moments between V_R and V_G. Consequently V=V_G+V_R for tau<1, V=2 V_G+V_R for tau=1, has the claimed limiting compound law, mean and uniformly bounded second moment.

Since T is the sum of dk iid copies of |z|², T/(dk)→1 in probability. In contrast to Haar, no independence between T and rho is needed. A fixed scalar negative exponential tilt gives Pr(T<dk/2)≤exp(−c dk): the log mgf for −|z|² has derivative −1 at zero, so for small s>0 E exp(−s|z|²) exp(s/2)<1. On T≥dk/2,
\[
 0\le (dk/2)\log(1+2V/T)\le (dk/T)V\le 2V.
\]
The log expression differs from V by o(1) in probability because V is tight, T/(dk)→1 and dk→∞. The bounded second moment (17) ensures uniform integrability on this good event. On the bad event, the deterministic Wigner bound for any state is M≤(1/2)log d: orthogonal phase-points give sum w(u)^2=Tr(rho²)/d, and Cauchy–Schwarz gives sum |w(u)|≤sqrt(d Tr rho²)≤sqrt d. Its scaled expectation on the bad event vanishes exponentially. If T=0 the defined maximally mixed state has M=0, consistent. These facts complete (4) and its real analogue.

## 7. Scope and sources

[B] V. Bentkus, *A Lyapunov-type bound in R^d*, Theory of Probability and its Applications 49 (2005), 311–323, DOI 10.1137/S0040585X97981123. Only its classical independent fixed-dimensional convex-set Berry–Esseen estimate is used. The elementary moment/cumulant dependency graph argument above is provided explicitly and does not rely on a high-dimensional Gaussian approximation.

David Gross, *Hudson's theorem for finite-dimensional quantum systems*, J. Math. Phys. 47 (2006), 122107; arXiv:quant-ph/0602001. Standard discrete odd-dimensional phase-point frame, with explicit formula (1) here.

Christopher David White and Justin H. Wilson, *Mana in Haar-random states*, arXiv:2011.13937. Their one-coordinate Haar calculations and mean mana analysis are exact antecedents. The present theorem concerns a different fixed-law iid random matrix ensemble and joint extremes; it does not claim first Haar random mana formula.

The companion Haar generic involution-frame Poisson theorem and the iid elliptic stabilizer-magic geometry theorem provide motivation. This manuscript proves the standard-frame iid result independently: in particular the covariance correction, conjugate-pair exclusion, and critical shift are not consequences merely of the Haar theorem. The direct Haar parent is White–Wilson–Gross, immutable commit 1c651ce8a266c60903431087c903e254dae79d7a, Mathematical-Physics/WhiteWilson-Gross-WignerPositivity-HaarInducedStates-ExactThresholdPoissonCriticalWindow-CompoundPoissonMana-20270102/proof.md. The iid elliptic qubit stabilizer-magic geometry companion is Liu–Liu, immutable commit c15fc97cba9763cbdc487eabec3f9cfa1da38e14, Mathematical-Physics/LiuLiu-StabilizerMagicUniversality-EllipticComplexRealSymmetryClasses-ExactLeadingThreshold-ConstructiveNonGaussianMixtures-20270102/paper.md.

No claim is made that Wigner positivity implies stabilizer membership, or that this criterion alone decides any distillation task. For non-Gaussian odd-prime ensembles, the simultaneous stabilizer threshold is not established by this manuscript (the prior iid stabilizer universality theorem is qubit-specific). The asymptotic real-versus-complex critical distinction is for fixed tau, not a transition law under varying ellipticity.


## Verification and priority receipt

Three independent cold mathematical reconstructions (director, prior-art reviewer and discovery reviewer) passed this complete 21,003-byte mathematical manuscript. The primary Gross, White–Wilson and Bentkus sources had been directly checked for the Haar parent and relevant formulas are separately derived here. Fresh 09:50 UTC January 2, 2027 WRS (14,045 records) and AIRR (5,369 records) full-record broad Wigner positivity/negativity/mana/random/induced/elliptic aliases found no matching real-iid or elliptic threshold or critical window. Current focused searches found only unrelated Wishart spectral/PPT results and the credited Haar one-coordinate prior. The director's broad canonical own repository check before the Haar parent publication returned no matching aliases. The direct Haar and qubit elliptic parent pins above are distinct. No exhaustive priority or external peer-review claim is made.
