# Exact inverse-effective-rank criterion for joint Gaussian least-squares hard-edge universality with deterministic feature covariance

Companion to the two-sided fixed-replacement hard-edge law (Kim source arXiv:2612.47897v1 §3 Eq. (6), Appendix A.3), the earlier multiway joint Gram law, and the diverging-replacement decorrelation result. These earlier results concern standard isotropic Gaussian design; here deterministic nonsingular covariance can vary with d. We prove that the normalized coefficient-distance and estimation-error Gram laws are unchanged after harmonic inverse-covariance scaling, precisely under a diffuse inverse spectrum. We also show this spectral condition is necessary for the universal scaling even for one underparameterized fit. The scale and assumptions are for coefficient Euclidean norms, not prediction error in a test-feature covariance norm.

## 1. Statement

For every d let Σ_d be a deterministic positive definite real d×d matrix, put B_d=Σ_d^(−1), S_d=tr B_d and a_d=S_d/d. Assume
    η_d=tr(B_d²)/(tr B_d)² → 0.                            (1)
Equivalently ||B_d||_op/tr B_d→0, since the square of the latter ratio is ≤η_d≤the latter ratio. Uniformly bounded and bounded-away-from-zero covariance eigenvalues imply (1), but (1) is the precise condition used and allows some growing condition numbers or varying a_d. No assertion is made for arbitrary unbounded spectra without (1).

Fix integer D≥0 and a fixed number m≥2 of fits (or m=1 for the marginal statements). The feature rows are independent N(0,Σ_d) except for whichever rows are literally shared between fits. Each training set has n=d−D or n=d+D rows, with the same choice of side for all m. Responses are Xβ_d+ε, errors i.i.d. with mean zero and fixed variance σ²>0, independent of all design rows; common rows have common errors. For overparameterized fits assume deterministic ||β_d||=o(√S_d), while on the underparameterized side β_d is unrestricted. The fitted vector w_j is the minimum-Euclidean-norm least-squares solution in the original coefficient space.

Couple to the isotropic pure-noise fits θ_j^0 on the same shared/private data by writing X_j=G_jΣ_d^(1/2), and defining θ_j^0=G_j^† ε_j. Then for every fixed i,j∈[m],
    〈w_i−β_d,w_j−β_d〉/(σ² S_d)
      −〈θ_i^0,θ_j^0〉/(σ² d) → 0 in probability.           (2)
Consequently every finite joint Gram or squared-distance limit from the preceding isotropic companions remains exactly the same after replacing the normalizer σ²d by σ²tr Σ_d^(−1). In particular:
* both sides' fixed-r pair law L_{D,r} and its common marginal moment conclusions hold with that normalizer;
* the diverging replacement count r_d→∞ law and its joint norm/inner-product decorrelation hold even when r_d/d→0;
* the fixed-m multiway Gram laws and their distinct limiting rank for D≥1,m>D+r+1 remain exactly as in the preceding multiway result.

The transfer theorem (2) itself holds for any fixed finite sharing pattern (even if it varies with d); it does not assert a new isotropic limit for every pattern. The antecedent limit laws are the specific common-block/private-completion models proved previously. For either side, any corresponding joint mixed moment of absolute total power α<(D+1)/2 converges under E|ε|^(2b)<∞ for some α<b<(D+1)/2, whenever the corresponding isotropic law exists. Gaussian errors automatically allow this. With larger powers for the individual pair separation, divergence conclusions in the preceding laws also transfer by weak convergence and truncation.

Moreover for a single underparameterized fit with n=d+D, D≥0 and arbitrary deterministic β_d, the universal normalized squared error law
    ||w−β_d||²/(σ² S_d) ⇒ (χ²_{D+1})^(−1)                (3)
holds if and only if (1) holds. This necessity statement uses no assumptions on the boundedness of covariance eigenvalues. Thus a dominant inverse eigenvalue is a real obstruction to the proposed universal scaling, not just a proof limitation. We do not classify the complete alternative limit laws when (1) fails.

## 2. Spherical quadratic forms with arbitrary positive spectra

For a Haar-uniform unit vector u∈R^d, define L_d=d u^T B_d u/S_d. Orthogonal diagonalization reduces the calculation to spherical coordinate squares. The elementary identities
 E u_i²=1/d,   E u_i⁴=3/[d(d+2)],   E u_i²u_j²=1/[d(d+2)] (i≠j)
follow by u=g/||g|| for independent standard Gaussians g, or by fourth-moment rotational invariance and ∑u_i²=1. Hence
 E L_d=1,
 Var L_d=(2d/(d+2))(η_d−1/d).                              (4)
Thus (1) gives L_d→1 in L². There are also uniform moments at every positive fixed order, independent of the spectrum: if λ_i>0 are the eigenvalues of B_d and p_i=λ_i/S_d, then
 L_d=∑_i p_i d u_i².
For an integer k≥1 Jensen's inequality yields E L_d^k≤∑p_i E(d u_i²)^k=E(d u_1²)^k. The last expectation equals d^k (2k−1)!!/[d(d+2)...(d+2k−2)]≤(2k−1)!!. The coordinate formula follows from the beta distribution of u_1², with d=1 trivially, and bounds all other positive real moments by comparison to an integer ceiling.

For a Haar orthonormal D-frame U with D fixed (D≥1), the same identity and polarization show
    U^T B_d U /a_d → I_D in probability in operator norm.   (5)
Indeed each unit column and each normalized sum or difference of two distinct columns is separately Haar-uniform on the sphere. Applying (4) to this finite list of directions gives all diagonal/off-diagonal entries of (5); in fixed dimension this implies norm convergence. We also have
    tr(U^T B_d² U)=O_p(tr B_d²/d),                         (6)
because its expectation is exactly D tr B_d²/d by rotational invariance and Markov's inequality. The conclusions (5),(6), in the form of eigenvalues and trace, are invariant under the choice of orthonormal basis of the Haar subspace. The frame may therefore be chosen by any measurable rule from that subspace.

A useful consequence of (4) is that any rotationally invariant (possibly zero) random d-vector v_d with ||v_d||²/d=O_p(1) satisfies
    v_d^T B_d v_d/S_d − ||v_d||²/d →0 in probability.       (7)
Conditional on its nonzero norm its direction is Haar, by uniqueness of rotation-invariant probability on the sphere; this conditional law is independent of the norm. Apply (4) and tightness, with both sides zero if the vector is zero. No independence between different vectors is required. For a fixed finite jointly rotationally invariant collection v_1,...,v_m with tight scaled lengths, apply (7) also to the sums/differences of pairs and polarize:
    v_i^T B_d v_j/S_d − v_i^T v_j/d →0.                   (8)
All entries hold jointly by a finite union bound.

## 3. The whitened pure-noise solutions

Write θ=Σ_d^(1/2)w for the whitened parameter. Then the design becomes standard Gaussian, and the residual objectives are exactly those of G in θ variables. For pure-noise labels, the ordinary Euclidean minimum-norm whitened fit is θ^0=G^†ε. The actual coefficient minimum norm corresponds to the weighted norm θ^T B_d θ.

On the underparameterized side G has full column rank, so minimization of residuals has a unique optimum θ^0. The pure-noise coefficient solution is exactly w^0=Σ_d^(−1/2) θ^0, and (8) immediately applies. Indeed the ensemble of isotropic pure-noise fits θ_j^0 is jointly rotationally invariant under the same rotation on every feature row, since the sharing pattern and error distribution are unchanged and the pseudoinverse transforms equivariantly. Its individual squared norms divided by σ²d are tight, by the one-fit inverse-chi-square identity of the preceding companion (under full column rank, project the response onto the Haar column frame, then use the independent inverse Wishart). The same tightness on the over side follows exactly from ||G^† ε||²= in law ||ε||²/χ²_{D+1}. These inverse-Wishart identities are classical and require only finite variance for tightness here.

On the overparameterized side with D>0, every interpolating whitened vector has the form θ^0+Uz, z∈R^D, with U an orthonormal basis of the nullspace of G. The weighted minimizer exists uniquely and equals
 θ^*=θ^0−U(U^T B_d U)^(-1)U^T B_d θ^0.
Thus actual coefficient pure-noise fit is w^0=Σ_d^(−1/2)θ^*. For D=0 the correction vanishes because the design is square and invertible. For fixed D>0 we now show the correction in coefficient space is negligible:
    ||Σ_d^(−1/2)(θ^*−θ^0)||²/S_d →0 in probability.         (9)

Its squared norm is
    E_d= (θ^0)^T B_d U(U^T B_d U)^(-1)U^T B_d θ^0 .
Let R=||θ^0||. Conditional on the nullspace and R>0, θ^0/R is uniform on the sphere of its orthogonal complement of dimension n=d−D. For completeness, right orthogonal invariance of the Gaussian design under rotations preserving the nullspace induces exactly this conditional invariant sphere law. Alternatively, use the Gaussian polar decomposition of G^T into a Haar d×n column frame independent of its Gram matrix and ε; conditional on its column space and the radial factor, its internal frame rotates uniformly. This argument holds for arbitrary independent error law; if R=0 the coefficient is zero. The conditional second-moment matrix is R²(I−UU^T)/(d−D). Since the matrix whose quadratic form defines E_d is positive semidefinite,
    E[E_d | nullspace,R]
      ≤ R²/(d−D) tr(U^T B_d² U)/λ_min(U^T B_d U).          (10)
Here the right side depends only on the subspace, not on the choice of its basis. The nullspace is a Haar D-subspace. By (5),(6),
 tr(U^T B_d² U)/λ_min(U^T B_d U)
      = O_p((tr B_d²/d)/a_d)
      = O_p(tr B_d²/S_d).
Also R²/(d−D)=O_p(1) by the earlier one-fit tightness and d/(d−D)→1. Divide (10) by S_d to obtain O_p(η_d)=o_p(1) for the conditional expectation. To infer (9), for any δ>0 restrict to the event this conditional expectation is ≤δ, whose probability tends to one, and apply conditional Markov to the nonnegative E_d/S_d; then let δ↓0. This step does not require an inverse-covariance lower spectral bound or an unconditional inverse-compression moment estimate. Thus the weighted minimization correction is o_p(√S_d) in original coefficient norm, uniformly for each one of the finitely many fits by the identical marginal estimates.

Combine (8), which gives tightness of the transformed Euclidean whitened fits after scaling by √S_d, with (9). Cauchy–Schwarz now transfers all their scaled Gram entries to the actual coefficient fits w_j^0. For example the difference of an inner product is bounded by the correction norm times the comparison-vector norm plus the correction-product terms. Divide by S_d; each term vanishes in probability by tightness and (9). This proves (2) for pure noise on either side.

For deterministic signal in the original coefficient coordinates, each minimum-norm fit equals its pure-noise fit plus P_row(X)β_d in the overdetermined-feature interpolation case n<d, because X^†X is the orthogonal projector onto the rowspace of X in ordinary original coordinates. Its estimation error relative to β_d is therefore w_j^0−(I−P_row(X))β_d; the perturbation has Euclidean norm ≤||β_d||=o(√S_d). Under n≥d the signal is exactly recovered in the no-noise term, because X has full column rank. In either case the assumptions transfer the Gram convergence (2) to estimation errors. The squared distances between fits equal the distances between their estimation errors relative to the same β_d. This completes the weak-law transfer.

## 4. Uniform integrability and inherited moment thresholds

For a single pure-noise Euclidean whitened fit θ^0, rotational invariance gives a uniform direction independent of its squared norm, on nonzero outcomes. Thus its original-coordinate comparison norm squared divided by σ² S_d has law
   (||θ^0||²/(σ²d)) L_d
with independent L_d of Section 2. For overparameterized actual weighted-minimum fits this weighted norm cannot exceed the comparison norm, since θ^0 is one feasible interpolator; the exact inequality is θ^{*T} B_d θ^*≤θ^{0T} B_d θ^0. Underparameterized comparison is equality.

The classical finite-dimensional one-fit norms are either exactly ||ε||² divided by an independent χ²_{D+1}, or are bounded in distribution by that expression using the Haar projection of ε onto the column frame. For b<(D+1)/2 and E|ε|^(2b)<∞, the one-fit normalized squared norms therefore have uniformly bounded b moments, using Jensen for the sample average and the independent negative chi-square moments. Section 2 provides the same bounded moments for L_d regardless of the spectrum. The deterministic signal perturbation is bounded after normalization; elementary inequalities for positive powers of sums now give bounded b moments for all individual actual normalized squared error norms. By Cauchy–Schwarz all entries of the finite scaled Gram and squared-distance matrices have bounded b moments (the maximum over finitely many such entries has as well). Hence every continuous mixed product of absolute powers of entries of total α<b is uniformly integrable. Combine (2) with the corresponding known isotropic weak laws to get moment convergence. The same reasoning covers signed mixed products when the chosen powers define a continuous real function. Weak convergence and truncating a nonnegative power imply inherited infinite limit moment conclusions. No use of moments beyond second is needed for (2) itself.

## 5. Necessity of the precise inverse-spectrum condition for one under-fit

Suppose the single underparameterized fit has n=d+D. Its pure-noise whitened squared norm divided by σ²d converges to H^(−1) with H∼χ²_{D+1}, even for non-Gaussian iid finite-variance errors. One proof uses the Gaussian polar representation G=QW^(1/2) with independent Haar column frame and Wishart W. The squared norm has law ||Q^Tε||²/H, where H can be independent of (Q,ε); ||Q^Tε||²=||ε||²−||Z^Tε||² where Z is the Haar D-frame complement. The LLN gives ||ε||²/(σ²d)→1 and E||Z^Tε||²=Dσ², so the second term is negligible. D=0 is included. Underparameterized β_d cancels exactly. The original Euclidean coefficient squared error normalized by σ² S_d is in distribution
    R_d L_d,  R_d=||θ^0||²/(σ²d),
with independent L_d from Section 2, since θ^0 is rotationally invariant; this retains the correct law even if R_d=0.

If (1) fails, along a subsequence η_d has a positive lower bound. By (4), Var L_d stays bounded below by a positive constant. All fixed positive moments of L_d are uniformly bounded, so it is tight; pass to a further subsequence with L_d⇒L≥0. The uniform fourth-moment bound gives uniform integrability of the first two powers, so EL=1 and Var L>0. It follows that L is nonconstant. By independence and R_d⇒H^(−1), the normalized original error along this subsequence converges in law to the product H^(−1)L with independent factors. For any 0<α<min(1,(D+1)/2), strict concavity of x^α on [0,∞) gives EL^α<1, while E H^(−α) is finite and strictly positive. Hence
    E[(H^(−1)L)^α]=E H^(−α) EL^α < E H^(−α).
These two distributions differ, regardless of whether L has an atom at zero. This contradicts the universal target law (3). Conversely (1) gives (3) by (4), or by the transfer theorem and the isotropic marginal. This proves exact necessity and sufficiency for that marginal universality without asserting a general classification of the alternative spectra.

## Sources and scoped priority

Kim arXiv:2612.47897v1 actual Eq. (6) and Appendix A.3 treat a proportional mean response; actual §7 Eq. (10) discusses correlated features and effective dimension N_e from regularized Hessian/replicon, not the present fixed-offset coefficient Gram law. The cited Krogh–Sollich (1997) and Koriyama–Patil–Du–Tan–Bellec arXiv:2409.15252 are proportional ensemble antecedents (the latter explicitly fixed limiting aspect and subsample ratios in its introduction and model). Classical correlated Wishart hard-edge eigenvalue results already use an inverse population spectral moment as scale: Hachem–Hardy–Najim arXiv:1409.7548v2, Ann. Probab. 44 (2016), Theorem 5 and Eq. (23), use 4/N times the sum of reciprocal population eigenvalues for the complex smallest nonzero eigenvalue at fixed rectangular offset. That is an important antecedent, but concerns eigenvalue distribution and bounded-inverse population assumptions, not the real shared-row regression coefficient process or weighted minimum-norm correction. No novelty claim is made for harmonic inverse-covariance scaling in general, the spherical quadratic-form identities, or the Gaussian polar and Schur complement laws. The contribution is the exact joint coefficient transfer under condition (1), including the overparameterized minimum-Euclidean-norm correction and the necessary-and-sufficient criterion for one under-fit's universal limit.

Targeted current/historical queries for anisotropic Gaussian hard-edge interpolation resampling, joint coefficient Gram overlap with inverse-covariance effective rank, and fixed-offset correlated feature regression law returned general hard-edge spectral and proportional regression work, not the present transfer/necessity theorem. Earlier own isotropic source and multiway/growing companions are dependencies explicitly credited; no separate claim for changed covariance. Raw WRS/AIRR source/title and hard-edge regression/resampling terms were checked during the coordinated Kim investigation and gave no exact matching record. The source's correlated-feature multiple-descent conclusions in other regimes, arbitrary non-Gaussian designs, growing number of fits, growing D, arbitrary spectrum outside (1), and ridge regularization remain outside this theorem. No external outreach or upload.
