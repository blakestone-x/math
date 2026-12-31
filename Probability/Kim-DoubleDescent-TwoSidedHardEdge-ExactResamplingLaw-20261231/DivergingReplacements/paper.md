# Complete critical decorrelation after any diverging number of training-row replacements

Companion to *Exact two-sided hard-edge law for resampling nearly interpolating Gaussian least squares*. Primary source Kim arXiv:2612.47897v1 (December 30 2026), §3 Eq. (6), describes the proportional mean response to replacement. At fixed distance from interpolation, our preceding companion found a nonconcentrating fixed-replacement-count law. Here the number of replaced rows may diverge at any rate, even with replacement fraction tending to zero, and we obtain complete decorrelation in the normalized random separation on both sides of interpolation. The result includes general centered independent finite-variance noise for Gaussian designs.

## 1. Statement

Use the preceding companion's Gaussian-design model and notation: feature dimension d, n=d±D with fixed integer D≥0, two datasets with k=n−r common rows and r=r_d private rows each, independent iid centered errors of variance σ²∈(0,∞), and T_d=½||w_1−w_2||² for the minimum-norm least-squares fits. Assume r→∞ and r≤n, with no restriction on its rate relative to d. The true coefficient vector β_d satisfies ||β_d||=o(√d) on the overparameterized side and is arbitrary on the underparameterized side. Then

  T_d/(σ²d) ⇒ ½(H_1^(-1)+H_2^(-1)),

where H_1,H_2 are independent χ²_{D+1} variables. This is the same limit as two independently trained fits at this critical distance. It holds even when r/d→0, in contrast to the nontrivial finite-r overlap law of the preceding companion.

More strongly the two squared pure-noise fit norms divided by σ²d converge jointly to H_1^(-1),H_2^(-1), and their inner product divided by σ²d tends to zero in probability. The same assertion holds for the estimation errors relative to β_d under the stated overparameterized signal bound, or for arbitrary β_d underparametrically. For Gaussian errors all positive moments of the normalized separation of order α<(D+1)/2 converge, and the corresponding limit moments at α≥(D+1)/2 are infinite. The same finite-moment convergence condition as in the preceding companion applies for other noise distributions: some b with α<b<(D+1)/2 and finite E|ε|^(2b). For D>1 the limiting mean is 1/(D−1), and the ratio of mean separation to single-fit variance tends to one under this moment condition (in particular for Gaussian errors).

We prove the joint decorrelation for pure noise first. The signal perturbations are handled at the end.

## 2. A common preliminary

For a common Gaussian block with k<d rows, let e_C=X_C^† ε_C be the minimum-norm shared interpolator and S its rowspace. As in the preceding companion,

  ||e_C||² = in distribution ||ε_C||² / χ²_{d−k+1},

with independent denominator. If k=0 define e_C=0, S={0}. On either side of interpolation, when r→∞ we have k<d for all large d and d−k=r+O(1). Because r→∞ and d→∞,

  r ||e_C||²/(σ²d) − k/d →0 in probability,
  ||e_C||²=O_p(d/r).

Indeed χ²_{d−k+1}/r→1 in probability. Also ||ε_C||²/(σ²d)−k/d→0: when k→∞ this follows from the iid law of large numbers times the bounded ratio k/d, and on subsequences with bounded k it follows from Markov's inequality. These give the first assertion by Slutsky; the second follows since k/d is bounded. As usual the statements also hold along arbitrary sequences without separately assuming k→∞, by the same subsequence argument.

We will use two further elementary facts. If conditional on some sigma-field a vector V is a centered isotropic or shifted Gaussian with independent coordinate variance s², squared norm ∥V∥² is its deterministic mean-norm-square plus s²χ²_dim and the corresponding centered Gaussian cross term. We will explicitly bound that cross term, rather than assume independence of Gaussian and non-Gaussian projected errors. Also if right-rotation invariance makes two independent private solution directions uniform in the same common nullspace of dimension t→∞, conditional on the common information and their norms, then the cosine of their angle tends to zero in probability: its conditional squared expectation is 1/t for nonzero vectors. Define the cosine to be zero if a vector vanishes. This observation applies equally when the radial norms depend on common information.

## 3. Overparameterized side

Here n=d−D, so h=d−k=r+D is the common nullspace dimension. For each private block, decompose its design into independent standard Gaussian blocks A_j on S and G_j on S⊥, with G_j size r×h. The exact pure-noise fit is

  w_j=e_C+z_j,    z_j=G_j^†(ε_j−A_j e_C) in S⊥,

as in the preceding companion. Conditional on the shared rows/labels, A_j e_C has law ||e_C|| η_j with η_j standard Gaussian r-vector independent of G_j and fresh ε_j; the two private completions are independent. Let δ_j=ε_j−A_j e_C.

We claim

  ||δ_j||²/(σ²d) →1 in probability.

Its pure-noise first term is ||ε_j||²/(σ²d)=r/d+o_p(1) by the law of large numbers since r→∞. The Gaussian term ||e_C||² χ²_r/(σ²d) equals k/d+o_p(1) by section 2 and concentration χ²_r/r→1. Conditional on e_C, ε_j, their cross term has variance 4||e_C||²||ε_j||²; after division by d² this is O_p((d/r)r/d²)=O_p(1/d). Conditional Chebyshev (first restrict the random bound to a high-probability bounded multiple of its order) proves the normalized cross term goes to zero in probability. Adding and using (r+k)/d=n/d→1 proves the claim.

Since G_j is independent of both private residual vectors and all shared scalar information, the inverse-Wishart identity in the preceding companion yields jointly

  ||z_j||² = in distribution ||δ_j||²/H_j,      H_j iid χ²_{h−r+1}=χ²_{D+1},

where the denominators can be chosen independent of the residuals and shared information. This follows by conditioning on the residual pair and applying the two independent Gaussian design quadratic-form laws. The preceding convergence implies the normalized squared null-component lengths converge jointly to independent H_j^(-1).

Right-orthogonal invariance of each private G_j in S⊥, and independence conditional on the common information, gives independent uniform directions of z_j conditional on their norms and the common information. In particular their angle cosine tends to zero since h=r+D→∞. Tightness of both normalized radii then gives 〈z_1,z_2〉/(σ²d)→0 in probability. Finally the shared component e_C is orthogonal to each z_j and ||e_C||²/d=O_p(1/r)→0. This proves the full joint claim, and the separation statement, on the overparameterized side. The argument does not require Gaussian labels.

## 4. Underparameterized side: exact reduction of many private rows to D residual constraints

Here n=d+D, so for large d the common nullspace dimension t=d−k=r−D→∞. First assume k≥1; the case k=0 is the same calculation with no common component, or follows directly from the iid full-fit inverse-Wishart law and right rotation invariance.

Choose the orthonormal rowspace basis X_C^T (X_C X_C^T)^(-1/2), and any orthonormal nullspace completion. In those coordinates the common design is [C,0], with C=(X_C X_C^T)^(1/2) positive definite. We write e=C^(-1)ε_C in this rowspace basis; its norm equals ||e_C||. Thus W_C=C^T C is Wishart_k(d,I).

The private design is [A,B] where A is r×k iid Gaussian and B is r×t iid Gaussian, independent of each other, conditionally on the common information, with the same law not depending on that information. Polar-decompose B=Q W_B^(1/2), and choose an orthonormal complement Z of its r×t Haar Stiefel frame Q of dimension D=r−t. Conditional on Q,Z, the projected matrices

  A_parallel=Q^T A,      A_perp=Z^T A

are independent standard Gaussian matrices of sizes t×k and D×k, since [Q Z] is orthogonal and A has independent Gaussian columns. This law does not depend on the frame. The private error projections ε_parallel=Q^Tε and ε_perp=Z^Tε need not be independent; we will not assume they are. W_B is Wishart_t(r,I), independent of the frame and all A/ε matrices and common information.

Writing the minimum-norm OLS solution in rowspace/nullspace coordinates (w_S,w_N), its objective is exactly

  ||C w_S−ε_C||²
  +||Q^T A w_S + W_B^(1/2) w_N−Q^Tε||²
  +||Z^T A w_S−Z^Tε||².

For fixed w_S the unique minimizing nullspace component is

  w_N=W_B^(-1/2)(ε_parallel−A_parallel w_S).

Therefore w_S is determined solely by the common observations and the D residual constraints (A_perp,ε_perp); the exact common-space solution is

  w_S=e+W_C^(-1)A_perp^T
                  (I_D+A_perp W_C^(-1)A_perp^T)^(-1)(ε_perp−A_perp e).

This follows by solving the smaller least-squares normal equation or the Woodbury identity. If D=0 the correction term is zero. In particular w_S is independent of A_parallel conditional on the common information, frame, A_perp and the full private error vector; it is independent of W_B jointly with all that information. The decomposition is exact even though the two projected private error vectors may be correlated.

## 5. The common-space correction is negligible in the critical scale

We show

  (r/d)||w_S−e||² →0 in probability,

for fixed D and r→∞. There is nothing to prove for D=0. For D≥1 use the following elementary inverse-Wishart trace second moment:

  E tr W_C^(-2)= k(d−1)/[(d−k)(d−k−1)(d−k−3)],

when d−k>3. To verify it, realize W_C=G^T G with G a d×k standard Gaussian. Partition its columns into the first column g and G_2. The first column of W_C^(-1) is (1,−b)^T/H with

  b=(G_2^TG_2)^(-1)G_2^T g,
  H=|| (I−P_{G_2})g||²∼χ²_{d−k+1}.

Conditional on G_2 the coefficient b and H are independent, and the conditional law of H is constant. Hence they are independent also unconditionally. Furthermore E||b||²=(k−1)/(d−k) by the ordinary inverse-Wishart first moment (from the scalar chi-square identity proved previously; for k=1 this term is zero). Thus E||W_C^(-1)e_1||²=[1+(k−1)/(d−k)]/[(d−k−1)(d−k−3)]. Sum over k equivalent coordinates to obtain the displayed trace. Since d−k=r−D and r→∞, it applies for all sufficiently large d.

It follows for fixed D that

  ||W_C^(-1) A_perp^T||_F² = O_p(k d/r³),

because its expectation conditional on W_C equals D tr W_C^(-2) and the displayed formula gives the order. Next,

  ||(I_D+A_perp W_C^(-1) A_perp^T)^(-1)||_op = O_p(r/d).

To see this, when r/d is bounded below the deterministic bound ≤1 suffices. On any subsequence with r/d→0 we have k≈d→∞, and A_perp A_perp^T/k→I_D in probability (fixed D). Write A_perp=(A_perp A_perp^T)^(1/2) O with O a D×k orthonormal row frame. Conditional on A_perp, (O W_C^(-1) O^T)^(-1) has Wishart_D(d−k+D,I)=Wishart_D(r,I) distribution. Indeed rotate O to the first D coordinate rows and use the block inverse/Schur complement of W_C: after projecting the first D columns of the d×k Gaussian factor orthogonally off the other k−D columns, the residual cross-product is Wishart_D(d−k+D,I). The conditional distribution is independent of A_perp. Since r→∞ and D is fixed, this matrix divided by r tends to I_D in probability. Taking inverses and multiplying gives (r/k) A_perp W_C^(-1) A_perp^T→I_D. This proves the asserted O_p(r/d) inverse bound on that subsequence. Together the two alternatives prove it for all sequences, by taking subsubsequences of the bounded ratio r/d if needed.

Finally ||ε_perp−A_perp e||² = O_p(d/r). In fact E||ε_perp||²=Dσ² by independence of the normalized frame from the iid private errors and its orthonormal columns. Conditional on the common coefficient, E||A_perp e||²=D||e||², which is O_p(d/r) by section 2. Conditional Markov gives the same probabilistic order for this squared norm; r/d≤1+o(1) absorbs the constant ε_perp contribution. Thus the exact correction identity from section 4 gives

  ||w_S−e||² ≤ ||W_C^(-1)A_perp^T||_F²
                    ||(I_D+A_perp W_C^(-1)A_perp^T)^(-1)||_op²
                    ||ε_perp−A_perp e||²
              = O_p((k d/r³)(r/d)²(d/r))
              = O_p(k/r²).

Multiply by r/d to get O_p(k/(dr))=o_p(1). This is valid for both private completions (a finite union of high-probability bounds). In view of the common-space estimate, it follows that

  r||w_S||²/(σ² d)−k/d→0,      ||w_S||²/d=O_p(1/r)=o_p(1).

Indeed ||√(r/d)e|| is tight, and the normalized perturbation norm tends to zero; the squared norms therefore differ by o_p(1) at that scale. No cancellation or Gaussian noise assumption is needed for this argument.

## 6. Underparameterized private null components and decorrelation

Let δ=ε_parallel−A_parallel w_S. Conditional on the common information, Q,Z,A_perp and all private errors, w_S is fixed and A_parallel w_S is centered Gaussian in dimension t with covariance ||w_S||²I_t, independent of that information. The bounds above show

  ||δ||²/(σ² d)→1.

For details, ||ε_parallel||²=||ε||²−||ε_perp||², and ||ε||²/(σ²d)=r/d+o_p(1) by the iid law of large numbers; ||ε_perp||²/d→0 by its fixed expected norm. The Gaussian norm-square divided by σ²d is ||w_S||² χ²_t/(σ²d)=(r||w_S||²/(σ²d))(χ²_t/r)→k/d in the moving-target sense, since t/r→1. The conditional cross term variance is 4||w_S||²||ε_parallel||²=O_p((d/r)r)=O_p(d), so the normalized cross term tends to zero by conditional Chebyshev. Add and use (r+k)/d→1.

As W_B is independent of δ, the scalar inverse-Wishart identity gives

  ||w_N||² = δ^T W_B^(-1)δ = in distribution ||δ||²/H,
  H∼χ²_{r−t+1}=χ²_{D+1}.

For the two independent private completions, both W_B matrices are independent of all the data determining the two residuals (and independent of one another) conditional on the common information, so their chi-square denominators can jointly be represented as iid independent of the residual pair. Consequently the squared normalized nullspace norms converge jointly to independent H_j^(-1).

The private completions are independent conditional on the common rows and labels. Conditional on that common information, the law of each (w_S,w_N) is invariant when the null coordinates w_N are rotated by any orthogonal transformation of S⊥, leaving w_S unchanged. To see this directly, right-multiply the private B by an orthogonal t×t matrix O. Its Gaussian law is unchanged, the projection on its column space and hence the residual least-squares problem for w_S are unchanged, and its fitted null coefficient transforms to O^T w_N. The noise distribution need not be Gaussian because it is independent of the design. Thus the null directions are independently uniform conditional on the common information and their lengths. Their cosine tends to zero because t→∞, and tightness of their normalized radii proves that their inner product divided by σ²d tends to zero in probability. The two rowspace components each have squared norm o_p(d) by section 5 and contribute negligibly to both the normalized radii and their inner product, using Cauchy–Schwarz. This proves the joint claim underparametrically, including square interpolation D=0.

If k=0 on a subsequence then S={0}, w_S absent, B is the full r×d private design, and the same inverse-Wishart and direction argument proves the result directly because the two datasets are independent. This covers every admissible sequence.

## 7. Signals and moments

On the overparameterized side the estimation error relative to β_d differs from the pure-noise minimum-norm fit by −(I−P_row(X))β_d, norm ≤||β_d||=o(√d). On the underparameterized side the signal cancels exactly from each estimation error. Tightness of the scaled pure-noise norms therefore transfers the joint limit and vanishing normalized inner product to the actual estimation errors. The separation of the estimates themselves equals the separation of their errors relative to the common β_d.

The same marginal moment bounds as in the preceding fixed-r companion apply, irrespective of r: each pure-noise fit norm-square is either exactly in distribution ||ε||²/H with H∼χ²_{D+1} independent, or is represented by a random projection of ε of squared length at most ||ε||² divided by that independent denominator. Sample-size ratio n/d→1 and the stated finite E|ε|^(2b) bound give uniform b-moments of their normalized squares; signal perturbations are bounded after normalization. Uniform integrability proves the moment claim. If α≥(D+1)/2, the sum of two independent positive inverse-chi-square variables has infinite α-moment, so weak convergence and truncation imply divergence of the liminf. In particular E[(H_1^(-1)+H_2^(-1))/2]=1/(D−1) for D>1. The single-fit variance satisfies V/(σ²d)→1/(D−1) under the same first-moment hypotheses, as in the preceding companion, yielding the normalized mean ratio one.

## Scope

The source and its proportional ensemble antecedents concern mean separation or overlapping-estimator limits with fixed aspect ratios. Our statement concerns a fixed integer distance from interpolation and arbitrary diverging replacement count (including r=o(d)), for Gaussian designs and any iid centered finite-variance errors. It supplies the complete random separation and joint asymptotically independent critical norms, rather than a deterministic risk approximation. In particular replacing a vanishing fraction of rows can still fully decorrelate the critical fits when the number replaced diverges. The inverse-Wishart identities, polar decomposition and orthogonal Gaussian projections are classical; the preceding companion gives the distinct fixed-r law. No non-Gaussian design universality, ridge regularization or other convex loss is claimed.
