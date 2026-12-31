# Exact two-sided hard-edge law for resampling nearly interpolating Gaussian least squares

Primary source: Gilhan Kim, *Universal law of double descent from a single eigenvalue*, arXiv:2612.47897v1 (30 December 2026), §3 Eq. (6) and Appendix A.3. For squared loss, two estimators trained on partly shared datasets have normalized mean separation Δ/V determined in the proportional theory by replacement fraction s and replicon λ_R. The source explicitly credits Krogh–Sollich (1997) for the proportional ensemble relation and Koriyama–Patil–Du–Tan–Bellec for overlapping-subsample asymptotics. We derive the full distribution of the random separation in the critical fixed-integer-offset regime on **both sides** of interpolation. The two limiting laws are exactly equal. This also reveals a finite-offset shift in the mean critical response, not a contradiction of the proportional theory.

## 1. Setup and main theorem

Let d be the number of features, n training rows, r≥1 the number of private rows per dataset, and k=n−r the number of shared rows. For each d use independent Gaussian designs with entries N(0,1). Form a common design/response pair (X_C,y_C) with k rows and two independent fresh pairs (X_A,y_A),(X_B,y_B), each with r rows. The two training sets are C∪A and C∪B. Shared responses are literally the same in the two datasets. For an arbitrary deterministic true coefficient vector β_d, responses are y=Xβ_d+ε, with errors independent of all design matrices and i.i.d., mean zero, variance σ²∈(0,∞). Let w_1,w_2 be the ordinary minimum-Euclidean-norm least-squares fits on these datasets (OLS when n≥d), and put

  T_d=½ ||w_1−w_2||².

In the overparameterized case assume ||β_d||=o(√d); on the underparameterized side no bound on β_d is needed. Fix an integer D≥0 and fix r≥1 as d→∞. Consider either n=d−D or n=d+D. For both choices, with identical limiting law,

  T_d / (σ² d) ⇒ L_{D,r}
       := ξ^T (K_1+K_2) ξ / (2 H),

where h=D+r, G_1,G_2 are independent r×h standard Gaussian matrices,

  K_j = G_j^T (G_j G_j^T)^(−2) G_j,

ξ is an independent standard Gaussian vector in R^h, and H is an independent χ²_{D+r+1} random variable (all three objects independent except for the dependence of K_j on its defining G_j). This is a nondegenerate, non-concentrating limit, including at D=0.

An equivalent exact description of the same limiting numerator is

  ξ^T(K_1+K_2)ξ  = in distribution  ||Z_1−Z_2||²,

where Z_1,Z_2 are independent isotropic vectors in R^h, with independent uniform directions and radial norm-square distributions χ²_r/χ²_{D+1}; the chi-squares in each quotient and the two vectors are independent. This description follows by representing Z_j=G_j^† η_j with η_j independent standard Gaussian r-vectors. (For h=1 the direction is the uniform sign.)

If errors are Gaussian, every positive real moment of T_d/(σ²d) of order α<(D+1)/2 converges to the corresponding moment of L_{D,r}. More generally the moment convergence holds if some b satisfies α<b<(D+1)/2 and E|ε|^(2b)<∞, with the same bounded-signal assumption on the overparameterized side. Moments of L_{D,r} of order α≥(D+1)/2 are infinite, so the corresponding liminf of normalized moments is infinite on either side, including for non-Gaussian errors. No assertion is made that every such finite-d moment must already be infinite.

In particular for D>1 (and positive variance, with Gaussian errors or sufficiently many finite noise moments as above),

  E L_{D,r}= r / [(D−1)(D+r−1)].

For D=0,1 the limit has infinite mean but is finite almost surely. For D>3 one can also compute the second moment explicitly:

  A=r/(D−1), B=r(r+2)/[(D−1)(D−3)],
  E L_{D,r}²=[2B+2A²+4A²/h]/[4(h−1)(h−3)].

The finite fixed-offset regime differs from the proportional large-size regime of the source; the law here is for the unaveraged separation of two fits and not just its mean.

## 2. Elementary Gaussian matrix identities

We use classical Gaussian rotation invariance and the following standard chi-square consequences, with proofs included to specify exact degrees of freedom.

Let G be an m×p standard real Gaussian matrix with m≥p, W=G^T G. For any nonrandom v∈R^p,

  v^T W^(-1)v = in distribution ||v||² / χ²_{m−p+1}.

Indeed rotate the columns to put v along the first coordinate. The first diagonal entry of W^(-1) is the reciprocal Schur complement, namely the inverse squared length of the first column projected onto the orthogonal complement of the span of the other p−1 columns. Conditional on those columns that projection is standard Gaussian in dimension m−p+1. The denominator is thus independent in law of the fixed direction. For a random v independent of W we may represent this conditional law by a chi-square independent of v and its defining randomness. The same claim holds if v=0 with the natural zero convention.

If X is an n×d Gaussian matrix with n≤d, independent of an arbitrary response noise vector ε, then

  ||X^† ε||² = ε^T(XX^T)^(-1) ε
        = in distribution ||ε||² / χ²_{d−n+1},

with independent denominator. This is the preceding identity after transposing X. If ε is standard Gaussian up to scale σ and independent of X, the numerator is σ²χ²_n. Moreover X^†ε in this case is rotationally invariant in R^d (by right-orthogonal invariance of X), so its direction is uniform and independent of the radial norm. These are standard inverse-Wishart distribution facts, not the novel assertion.

When n≥d, polar decomposition of Gaussian X is X=Q W^(1/2), with Q a Haar Stiefel n×d orthonormal frame independent of W. This follows from left rotational invariance: conditional on W the frame has the unique invariant probability on the Stiefel manifold, independent of W. Then X^†ε=W^(-1/2)Q^Tε. For Gaussian errors the squared length of Q^Tε is σ²χ²_d and independent of W. More generally the length is at most ||ε||, and the same inverse-chi-square denominator independent of Q,ε represents the squared fit-error norm. These facts also hold for square Gaussian matrices with the indicated degrees of freedom equal to one.

All ranks are full almost surely because the Gaussian matrices have densities and the appropriate nonzero minors are polynomials not identically zero.

## 3. Overparameterized side: shared rowspace and independent private null fits

First remove β_d, treating pure noise labels. For n=d−D, the k=d−D−r common rows leave a nullspace of dimension h=D+r. Choose an orthonormal basis of their rowspace S and its orthogonal complement S⊥ (a measurable choice is enough). The shared minimum-norm interpolator e_C=X_C^†ε_C lies in S, and by section 2,

  ||e_C||² = in distribution ||ε_C||² / H_C,
  H_C∼χ²_{d−k+1}=χ²_{D+r+1},

with denominator independent of ε_C. If k=0 this shared term is zero, but in the critical limit k→∞.

Any exact interpolator of the shared labels is e_C+z with z∈S⊥. For a private block write its design in this orthogonal decomposition as (A_j,G_j), where the r×h G_j and the r×k A_j are independent standard Gaussian blocks conditional on the shared design and errors. The private interpolation equation is

  G_j z = ε_j−A_j e_C.

Because r≤h, it is always solvable almost surely. The minimum-norm solution of all rows is e_C+z_j with z_j=G_j^†(ε_j−A_j e_C); orthogonality of e_C and z ensures that minimizing total norm is exactly minimizing z. Conditional on the shared information, A_j e_C has independent centered Gaussian coordinates of variance ||e_C||², independent of G_j and ε_j, and the two private completions are conditionally independent. Thus we can realize both z_j in distribution as

  z_j=G_j^†(ε_j+||e_C|| η_j),

with independent Gaussian η_j, independent G_j, independent fresh error vectors, and all independent of the shared scalar norm. The sign of the auxiliary Gaussian is immaterial. The two estimators have the same rowspace component e_C, so their squared separation is exactly ½||z_1−z_2||².

By the law of large numbers ||ε_C||²/(σ²d)→1 in probability, and the shared norm-square scaled by σ²d converges to H_C^(-1), independently of the auxiliary private variables in this representation. In particular ||e_C||→∞ in probability. For fixed r, the fresh independent error vectors divided by σ√d converge to zero in probability, and G_j^† is a fixed-dimensional almost surely finite random matrix. Hence

  T_d/(σ²d) ⇒ ||G_1^†η_1−G_2^†η_2||²/(2H_C).

The directions/radii of the two private terms follow from section 2; conditional on G_1,G_2 the difference is centered Gaussian of covariance K_1+K_2. Replacing it in norm-square by the quadratic form in an independent ξ proves the stated law.

For a nonzero true coefficient β_d, the minimum-norm fit is P_row(X)β_d plus the corresponding pure-noise fit, with P_row(X) an orthogonal projection. The difference of the two signal terms has norm ≤2||β_d||=o(√d). Adding this perturbation to the already tight normalized pure-noise difference has no effect on the limit. This includes bounded true signals, and does not require the signal to be random.

### Exact finite-sample overparameterized law and response

When the labels are pure Gaussian noise and β=0, the fresh Gaussian errors combine exactly with −A_j e_C to have variance σ²+||e_C||². Thus for every d≥n≥r≥1 with k=n−r,

  T_d = in distribution (σ²+S) ||Z_1−Z_2||²/2,
  S=σ² χ²_k/χ²_{d−k+1},

with the independent convention χ²_0=0 and Z_j independent h=d−k dimensional isotropic vectors having norm-square χ²_r/χ²_{d−n+1}. The denominator degrees and numerator degrees are exactly as written; all these independent random choices can be used to sample the entire separation without solving a d-dimensional problem.

If d>n+1, the mean separation of the two noisy fits (the source's Δ) and variance V=E||w−Ew||² can also be computed including a general fixed β and centered independent noise of variance σ², without Gaussian errors. For one fit,

  V=V_noise+V_signal,
  V_noise=σ² n/(d−n−1),
  V_signal=(n/d)(1−n/d)||β||².

For the covariance of two fits, condition on the common rows and labels. Let P_C be projection on their rowspace and e_C the common pure-noise interpolator. Let q=r/(d−k). The conditional expectation of each fit equals

  q β+(1−q) P_Cβ+e_C.

To verify it, its shared rowspace component is P_Cβ+e_C. On the perpendicular space the private residual design is independent isotropic Gaussian; its conditional mean minimum-norm fit of the true perpendicular signal equals q times that signal by the mean of a uniform rank-r orthogonal projector. The remaining residuals consist of centered noise independent of that private perpendicular design (including the term −A_j e_C), so their conditional contribution has zero mean. The common conditional expectation is thus the displayed vector. Given the common rows and labels the fits are independent, so the covariance pairing of their centered weights is the squared fluctuation of this conditional expectation about Ew=(n/d)β. The noise part contributes E||e_C||²=σ² k/(d−k−1), and the signal part contributes (1−q)²(k/d)(1−k/d)||β||², with cross term zero by centered errors conditional on X_C. Since Δ=V minus this covariance,

  Δ=V_noise × [ r(d−1)/(n(d−k−1)) ] + V_signal × [ rd/(n(d−k)) ].

The mean signal/variance terms are obtained from the rank-n random projection identity, and Gaussian inversion as in section 2; all expectations exist under d>n+1.

In the proportional regime this yields the source Eq. (6) for both components (with the known proportional ensemble credit). At fixed D=d−n≥2 and fixed r the finite denominator shift cannot be discarded: Δ/V for pure noise is asymptotically r/(D+r−1), not the extrapolation r/(D+r) of the proportional replicon λ_R=D/d. This explicitly identifies the noncommuting critical and proportional limits.

## 4. Underparameterized side: polar decomposition and exact deletion identity

Now let n=d+D, including square n=d when D=0. Stack all k common rows and both private blocks into a union design X with M=n+r=d+D+r rows. Let D_A and D_B denote the r distinct rows of the two private blocks (row-set notation avoids confusion with the offset D). A dataset is obtained by deleting D_B or D_A from this union. Write the polar decomposition

  X=Q W^(1/2),

where Q is an M×d Haar Stiefel frame independent of the Wishart W. Choose an orthonormal complement Z of size M×h, h=M−d=D+r, so [Q Z] is Haar orthogonal and independent of W. This can be arranged by independently choosing a uniform orthonormal frame in the complement of Q. Write ε for the full union error vector and ξ_d=Z^T ε, z_d=Q^T ε. The full-sample OLS residual is Z ξ_d.

For any deleted row set J of size r, write Q_J,Z_J for the corresponding row submatrices. The retained rows' Gram factor is I−Q_J^T Q_J. It is positive definite since the retained n×d design has column rank d. Using the normal equations for the retained rows gives

  w_{−J}−β=W^(−1/2){ z_d−(I−Q_J^T Q_J)^(-1) Q_J^T Z_J ξ_d }.

Indeed the right side of the retained normal equation in polar coordinates is Q^T ε−Q_J^T ε_J, and ε_J=Q_J z_d+Z_J ξ_d. The matrix identity (I−Q_J^T Q_J)^(-1)Q_J^T=Q_J^T(I−Q_J Q_J^T)^(-1), and orthonormality [Q Z][Q Z]^T=I_M, give I−Q_J Q_J^T=Z_J Z_J^T. The latter is positive definite by the preceding invertibility (or Haar full row rank since r≤h). Hence

  w_{−J}−β=W^(−1/2)(z_d−Q_J^T c_J),
  c_J=(Z_J Z_J^T)^(-1) Z_J ξ_d.

The true β cancels identically in the difference, even if it varies or grows with d. Set q_d=Q_{D_B}^T c_{D_B}−Q_{D_A}^T c_{D_A}; its sign relative to w_1−w_2 is irrelevant. The common full-sample term z_d also cancels, so

  T_d=½ q_d^T W^(-1)q_d
      = in distribution ||q_d||²/(2 H_d),

where H_d∼χ²_{M−d+1}=χ²_{D+r+1} is independent of all of Q,Z,ε. This follows from the independent inverse-Wishart scalar identity. In addition, because D_A and D_B are disjoint row sets, orthonormality gives the exact identity

  ||q_d||² = ||c_{D_A}||²+||c_{D_B}||²
              −|| Z_{D_A}^T c_{D_A}− Z_{D_B}^T c_{D_B} ||².

Each vector Z_J^T c_J is the orthogonal projection of ξ_d onto the rowspace of Z_J, so the final squared difference is at most 4||ξ_d||². These identities are exact finite-sample formulas, and avoid a leave-one-out approximation based on a proportional-aspect Hessian.

## 5. Critical Haar block limit, including non-Gaussian error laws

Since h=D+r is fixed, a Haar Stiefel frame Z can be generated as Y(Y^T Y)^(-1/2) with an M×h iid standard Gaussian Y independent of ε. Then M^(-1)Y^T Y→I_h in probability, by the ordinary law of large numbers entrywise. The row blocks Y_{D_A},Y_{D_B} are independent r×h standard Gaussian matrices for every d. Therefore

  (√M Z_{D_A}, √M Z_{D_B}) ⇒ (G_1,G_2).

We also need their joint limit with ξ_d. Compute

  ξ_d=(M^(-1)Y^TY)^(-1/2) (Y^T ε/√M).

The contribution to Y^Tε/√M from the finitely many 2r deleted rows tends to zero in probability, e.g. its second moment is 2rh σ²/M. On the remaining common rows, conditional on their errors, the Gaussian sum in R^h has law N(0, (||ε_C||²/M) I_h), independent of the Gaussian row blocks Y_{D_A},Y_{D_B}. Since ||ε_C||²/M→σ² in probability, this conditional Gaussian law converges to N(0,σ²I_h) and its joint distribution with the independent finite row blocks converges to their product. This argument uses only the finite second noise moment, not a noise Gaussianity assumption. Slutsky's theorem for the normalization matrix gives

  (√M Z_{D_A}, √M Z_{D_B}, ξ_d/σ)
       ⇒ (G_1,G_2,ξ),

with all limiting Gaussian objects independent. In particular ||ξ_d|| is tight.

Now c_J/√M = [(√M Z_J)(√M Z_J)^T]^(-1)(√M Z_J) ξ_d. By the full row rank of G_1,G_2, continuous mapping yields

  (c_{D_A}/(σ√M), c_{D_B}/(σ√M))
       ⇒ ((G_1G_1^T)^(-1)G_1 ξ, (G_2G_2^T)^(-1)G_2 ξ).

The last squared term in the exact q_d identity divided by Mσ² tends to zero by tightness of ξ_d. As M/d→1, division by the independent H_d then establishes

  T_d/(σ² d) ⇒
    [||(G_1G_1^T)^(-1)G_1 ξ||²+||(G_2G_2^T)^(-1)G_2 ξ||²] / (2H).

The numerator is exactly ξ^T(K_1+K_2)ξ with the matrices in the statement. This equals the overparameterized numerator in conditional distribution, proving **two-sided symmetry of the complete critical law**, including the square interpolation threshold. No assumption that the two fits' prediction errors are independent was made; the same private-overlap Gaussian matrices enter the limit.

## 6. Moment convergence, thresholds, and non-self-averaging

For either side, the fit's pure-noise error norm has the finite-dimensional distributional bounds of section 2. In the overparameterized case its squared norm is in distribution ||ε||²/χ²_{D+1}; in the underparameterized case it is bounded in distribution by the same expression, because ||Q^Tε||²≤||ε||² and the independent inverse-chi-square denominator has exactly D+1 degrees of freedom. After scaling by σ²d the numerator ||ε||²/(σ²d) has uniformly bounded b-th moment whenever E|ε|^(2b)<∞. For b≥1 use convexity to bound the moment of the sample average by the average of the moments, and for b<1 Jensen and finite mean suffice. The denominator has finite negative b-th moment exactly for b<(D+1)/2. A deterministic signal on the overparameterized side contributes at most 2||β_d|| to the fit difference, negligible after √d normalization and bounded uniformly with respect to the same moments; the underparameterized signal cancels exactly. Since the squared difference is bounded by twice the sum of the individual squared pure-noise errors plus twice the squared signal difference, this gives uniform b-th moments for the normalized separation. For α<b, this proves uniform integrability of the α powers and hence their moment convergence.

To see sharp divergence in the limit, use the common overparameterized representation Z_1−Z_2 with independent isotropic Z_j. The moments E||Z_1||^(2α) are infinite iff α≥(D+1)/2 by the ratio of chi-squares, and for each fixed positive threshold C, P(||Z_2||≤C)>0. On that event and ||Z_1||>2C, the difference norm is at least ||Z_1||/2. Thus its squared norm has the same divergence threshold; the extra independent denominator H does not remove divergence (restrict H to any bounded positive range). Below threshold both factors have finite moments because H has D+r+1≥D+2 degrees. Weak convergence and truncation then imply infinite liminf of normalized α moments at or above threshold. This argument proves asymptotic moment divergence, not finite-sample divergence of every underdetermined deletion expression.

The law is nondegenerate: H has a continuous strictly positive nonconstant distribution independent of the nonzero numerator, which is finite almost surely. For D>1, let Z be a private vector. E||Z||²=A=r/(D−1), independent centered directions imply E||Z_1−Z_2||²=2A, and E H^(-1)=1/(D+r−1). This proves the mean formula. For D>3 the radial fourth moment is B=r(r+2)/[(D−1)(D−3)], with E〈Z_1,Z_2〉²=A²/h by isotropy. Odd-inner-product cross terms vanish by sign symmetry; expanding the square of the norm-square gives 2B+2A²+4A²/h. Multiplication by E H^(−2)=1/[(h−1)(h−3)] and the factor 1/4 proves the second-moment formula.

For Gaussian labels, both over and under marginal variance V of the fits satisfies V/(σ²d)→1/(D−1) when D>1 (under OLS gives exactly σ²d/(D−1); over gives σ²n/(D−1) plus bounded-order signal contribution when ||β_d||²=o(d)). Thus with fixed r the expected separation ratio Δ/V tends to r/(D+r−1) from either side. This differs from mechanically inserting λ_R=D/d and s=r/n into proportional Eq. (6), which yields r/(D+r). The proportional source does not assert a uniform finite-offset asymptotic, and its cited ensemble formula is an antecedent. For D≤1 mean variances can be infinite and ratios of means are not an appropriate critical description, but the unaveraged random law remains well defined.

## Scope and attribution

The primary source's proportional resampling relation and the classical inverse-Wishart/rotational identities are not new. Known proportional overlapping-estimator asymptotics include Koriyama–Patil–Du–Tan–Bellec arXiv:2409.15252, explicitly assuming fixed limiting aspect ratios; classical ridgeless risk calculations include Hastie–Montanari–Rosset–Tibshirani. The contribution here is the exact fixed-row-replacement, fixed-distance-from-interpolation fluctuation law, its equality on both sides, its finite-offset mean shift, and universality over finite-variance noise for Gaussian designs. No arbitrary feature covariance, non-Gaussian feature design, convex-loss universality, ridge scaling, growing replacement count, or generalization to deep networks is asserted.
