# Joint hard-edge resampling laws distinguish the two sides of interpolation despite identical pair marginals

Primary source: Gilhan Kim, *Universal law of double descent from a single eigenvalue*, arXiv:2612.47897v1, 30 December 2026, Eq. (6) and Appendix A.3, https://arxiv.org/pdf/2612.47897v1. The source studies the normalized mean separation of paired fits in a proportional regime. The immediately preceding companion (physics lane, exact 21212B SHA2870acc9a6e8ed63717033f04d41d237bd010a25ebc9dc754de1460e6de5d1a8) derives the exact same two-sided fixed-replacement hard-edge limit for a pair of Gaussian minimum-norm least-squares fits. We extend the full law to every fixed number of fits sharing the same common sample and show a distinctly multivariate failure of the pairwise symmetry. The companion's forthcoming diverging-replacement-count result is separate and does not overlap this fixed-count ensemble.

## 1. Model and statement

Fix integers D≥1, r≥1 and m≥2. For each feature dimension d, take n=d−D (overparameterized) or n=d+D (underparameterized) training rows, k=n−r common rows C, and m independent disjoint private blocks A_1,...,A_m, each of r rows. Each fit w_j uses C∪A_j. All design entries are independent standard real Gaussians except for the literally shared common rows, and responses are Xβ_d+ε with fixed deterministic β_d and i.i.d. noise of mean zero and fixed variance σ²∈(0,∞), independent of designs. Common responses are the same in all datasets. In the overparameterized case assume ||β_d||=o(√d); in the underparameterized case no signal-size restriction is needed. Fits are minimum-Euclidean-norm least squares, including ordinary OLS when n>d.

Write p=m−1 and define the p×p positive semidefinite reference Gram matrix
  B_d(i,j)=〈w_{i+1}−w_1,w_{j+1}−w_1〉/(σ²d),   1≤i,j≤p.
It determines, and is determined by, the full m×m squared-distance matrix divided by σ²d, via elementary polarization. We describe the limiting law of all entries jointly.

### Overparameterized side
Put h=D+r. Let H∼χ²_{h+1}; independently take m independent isotropic vectors V_j∈R^h, each with independent uniform direction and squared norm distributed as χ²_r/χ²_{D+1}, with independent numerator and denominator. Write U=[V_2−V_1,...,V_m−V_1] as an h×p matrix. Then
  B_d ⇒ B_over=U^T U/H.                                    (1)
Its rank is exactly min(h,p) almost surely.

### Underparameterized side
Put Hdim=D+(m−1)r, and let G_1,...,G_m be independent r×Hdim standard Gaussian matrices. Stack them into G of mr rows. Let ξ∈R^Hdim be an independent standard Gaussian vector. For each j delete the rows belonging to G_j from G, writing the stacked remaining matrix G_{−j}. It has (m−1)r rows. Define
  c_j=(G_{−j}G_{−j}^T)^(-1) G_{−j} ξ
and let a_j∈R^{mr} be the embedding of c_j into its original private-row positions, inserting r zeros at the positions of G_j. Put A=[a_2−a_1,...,a_m−a_1], C=A^T A. All these fixed-size matrices are well defined almost surely.

Independently of the Gaussian blocks and ξ, let F be a (Hdim+p)×p standard Gaussian matrix and W_*=F^T F, positive definite almost surely. Then
  B_d ⇒ B_under=C^(1/2) W_*^(-1) C^(1/2).                  (2)
Its rank is exactly p almost surely for every D≥1,r≥1,m≥2.

Equations (1),(2) are constructive exact limit laws using only dimension parameters D,r,m, not d. Their individual pairwise squared-distance marginals are identical (the preceding two-fit theorem, since any pair has the same distribution as the original paired model). But if m>D+r+1, the joint laws are different: B_over has rank D+r<p, while B_under has full rank p almost surely. In particular for r=1,D=1, four fits already exhibit a distinction, despite equality of every pairwise separation law, including the infinite-moment case D=1. No claim is made that this rank criterion distinguishes the joint laws for smaller m, nor that the sides differ when D=0 (then the underlying model is literally the same).

We prove the laws for all finite-variance noise distributions as stated. By the preceding companion's marginal moment bound, joint mixed moments of the normalized Gram entries whose total absolute power is strictly less than (D+1)/2 converge whenever the errors have some higher finite moments E|ε|^(2b)<∞ with total absolute power <b<(D+1)/2. This includes all such powers for Gaussian errors. The joint rank distinction itself needs only weak convergence, not moment assumptions beyond variance.

## 2. A projected inverse-Wishart matrix fact

Let X be an M×d standard Gaussian matrix with M≥d, and W=X^T X. If E is any independent random d×p orthonormal frame (p≤d), then E^T W^(-1) E has in distribution the inverse of a p-dimensional Wishart matrix with M−d+p degrees of freedom, independently of the random frame and all variables defining it that are independent of W.

For proof, condition on E and use right orthogonal invariance to move its columns to the first p coordinate vectors. Partition X=[X_1 X_2] into p and d−p independent standard Gaussian columns. The top p×p block of W^(-1) is the inverse Schur complement
 [X_1^T(I−P_2)X_1]^(-1),
where P_2 is the orthogonal projection onto the column space of X_2, or zero when d=p. Conditional on X_2, the projection I−P_2 has rank M−d+p and the projected Gaussian columns in an orthonormal basis of this range form a standard (M−d+p)×p matrix. This law does not depend on the conditioning data. This is the usual Schur-complement Wishart identity, not a new distributional theorem. For an independent d×p matrix Q of arbitrary rank, write Q=E(Q^TQ)^(1/2) using its polar partial isometry extended measurably to an orthonormal p-frame; possible since d≥p. The same calculation gives the conditional law
 Q^T W^(-1)Q = in distribution (Q^TQ)^(1/2) W_*^(-1)(Q^TQ)^(1/2),
with independent W_* of the indicated degrees of freedom. The rank-deficient case is included, so no invertibility of Q^TQ is assumed to prove convergence.

## 3. Overparameterized joint law

We reproduce the shared-rowspace argument from the two-fit companion, with m private completions. For pure noise labels, the common Gaussian design X_C has rowspace S of dimension k=d−D−r and complementary space S^⊥ of dimension h=D+r. Let e_C=X_C^† ε_C, where † denotes the Moore–Penrose pseudoinverse. The scalar inverse-Wishart identity (Section 2 with p=1 applied to the transposed design) gives
 ||e_C||² = in distribution ||ε_C||²/H_d,
 H_d∼χ²_{h+1} independent of ε_C.
Conditional on the common data, use an orthonormal basis of S and S^⊥. Each private design decomposes into independent standard Gaussian blocks (X_j^S,G_j), with G_j of size r×h. The minimum-norm full interpolator has the common S component e_C, and complementary component
 z_j=G_j^†(ε_j−X_j^S e_C).
Indeed all full exact interpolators must have the displayed common S component; G_j has full row rank, and the perpendicular minimum is its pseudoinverse solution. Conditional on the shared data, the residual term −X_j^S e_C is centered Gaussian with covariance ||e_C||²I_r, independent of G_j, private ε_j and all other private blocks. We can realize the joint law as
 z_j=G_j^†(ε_j+||e_C||η_j)
with η_j independent standard r-vectors, Gaussian matrices and private errors, independent of the common scalar norm.

By the ordinary law of large numbers, ||ε_C||²/(σ²d)→1 in probability; the common denominator has fixed positive chi-square law. Thus ||e_C||/(σ√d)⇒H^(−1/2). Since m,r are fixed, each ε_j/(σ√d)→0 in probability and the finite matrices G_j^† are almost surely finite. In their common perpendicular coordinate basis, jointly
 (z_1,...,z_m)/(σ√d) ⇒ (V_1,...,V_m)/√H,
with V_j=G_j^†η_j independent and independent of H. These vectors are isotropic by right orthogonal invariance, and their squared radial norm is η_j^T(G_j G_j^T)^(-1)η_j, which has law χ²_r/χ²_{h−r+1}=χ²_r/χ²_{D+1}. They have independent uniform direction conditional on norm. Every difference of fits is just the perpendicular difference; Gram entries are independent of the chosen orthonormal coordinates. This proves (1).

For a deterministic signal β_d, add the projection of β_d onto each full training rowspace. Every difference of projections has norm at most 2||β_d||=o(√d), so the tight normalized noise differences have the same limiting Gram entries by Cauchy–Schwarz. Each isotropic V_j has an absolutely continuous law on R^h, as its radial norm has a density on (0,∞) and its direction is uniform (also h=1 by a uniform sign). Joint independent samples from densities are in affine general position almost surely: successively condition on earlier points and note that any proper affine subspace has zero Lebesgue measure. Their p reference differences therefore span dimension min(h,p), proving the over rank assertion.

## 4. Underparameterized joint law

Stack the common and all private rows into a union design X of M=k+mr=d+D+(m−1)r=d+Hdim rows. All rows are independent standard Gaussians. Its polar decomposition X=Q W^(1/2) has Q an M×d Haar Stiefel frame independent of W=X^TX, by rotational invariance. Complete Q to a Haar orthogonal matrix [Q Z] with an independent uniform complement frame Z of size M×Hdim; then (Q,Z) is independent of W. Let ε be the entire union noise vector and put ξ_d=Z^Tε, u_d=Q^Tε.

To get fit j from the union, delete J_j consisting of all private rows other than A_j; it has (m−1)r rows. For row submatrices Q_J,Z_J, ordinary full-column-rank least squares on the retained rows gives
 w_j−β_d=W^(-1/2)(u_d−Q_{J_j}^T c_{d,j}),
 c_{d,j}=(Z_{J_j}Z_{J_j}^T)^(-1) Z_{J_j} ξ_d.               (3)
To verify, the retained normal equations in polar coordinates have matrix I−Q_J^T Q_J and right side Q^Tε−Q_J^T ε_J. Substitute ε_J=Q_J u_d+Z_Jξ_d and use
 (I−Q_J^TQ_J)^(-1)Q_J^T=Q_J^T(I−Q_JQ_J^T)^(-1),
 I−Q_JQ_J^T=Z_JZ_J^T.
The first inverses exist from almost-sure full column rank of each retained n×d design, and the last positive-definite matrix follows from the same singular-value identity. Thus (3) is exact and simultaneously holds for all fits j, regardless of β_d. In their differences u_d and β_d cancel.

Embed each c_{d,j} on its original row positions in R^M, with zeros on common and retained private rows, writing the resulting vector a_{d,j}^full. Let A_d^full=[a_{d,2}^full−a_{d,1}^full,...,a_{d,m}^full−a_{d,1}^full] and L_d=Q^T A_d^full. Ignoring a common sign for all difference columns, (3) now gives the exact formula
 B_d=(1/(σ²d)) L_d^T W^(-1)L_d.
The matrix L_d depends only on (Q,Z,ε), independent of W. For sufficiently large d≥p=m−1, apply Section 2:
 B_d = in distribution C_d^(1/2) W_*^(-1) C_d^(1/2),
 C_d=L_d^TL_d/(σ²d),
 W_* a p-dimensional Wishart with M−d+p=Hdim+p degrees of freedom, independent of C_d.          (4)

It remains to identify the limit of C_d. Let a_{d,j} denote the same private-row embedded vector without the common zero coordinates, and A_d its differences. Since QQ^T=I−ZZ^T,
 L_d^TL_d = A_d^T A_d− (Z^T A_d^full)^T (Z^T A_d^full).     (5)
Every Z^T a_{d,j}^full equals Z_{J_j}^T c_{d,j}, the orthogonal projection of ξ_d onto the row space of Z_{J_j}. Hence the Euclidean norm of each such projection is ≤||ξ_d||, and each difference column in the second term of (5) has norm ≤2||ξ_d||. With fixed p the operator norm of that Gram term is at most 4p||ξ_d||². We will show ξ_d=O_p(1), so this term divided by σ²d vanishes.

Generate the Haar frame Z via a standard M×Hdim Gaussian Y:
 Z=Y(Y^T Y)^(-1/2).
It is independent of ε. The ordinary LLN gives M^(-1)Y^TY→I in probability. For every fixed private row block of size r, its Y submatrix has independent standard entries; all m such blocks are independent. To jointly identify ξ_d=(M^(-1)Y^TY)^(-1/2)Y^Tε/√M, the finite mr private rows contribute o_p(1), as their total second moment is mr Hdim σ²/M. On the common rows, conditional on the errors, the Gaussian sum Y_C^T ε_C/√M has law N(0,(||ε_C||²/M)I), independent of the finite private Y blocks. Since ||ε_C||²/M→σ² in probability, the joint limit is a standard Hdim-dimensional Gaussian ξ times σ, independent of all private matrices. Continuous mapping with the normalization yields
 (√M Z_{A_1},...,√M Z_{A_m}, ξ_d/σ)
       ⇒ (G_1,...,G_m,ξ),
with independent standard Gaussian objects. This uses no Gaussianity of errors. In particular ξ_d is tight.

Because every stacked deleted matrix G_{−j} has full row rank almost surely, the map to (G_{−j}G_{−j}^T)^(-1)G_{−j}ξ is continuous there. From the definition of c_{d,j} in (3), jointly c_{d,j}/(σ√M)⇒c_j for all j. Inserting zero rows is a fixed linear map, so A_d^T A_d/(σ²M)⇒C. Equation (5), tightness of ξ_d and M/d→1 show C_d⇒C. The positive semidefinite square root is continuous on all finite PSD matrices, even those of nonfull rank. The fixed-law independent inverse Wishart in (4) therefore gives (2) by continuous mapping. This proves the full joint weak convergence.

## 5. Full rank on the underparameterized side

We prove C is positive definite almost surely whenever D≥1. The entries of A are rational functions in the Gaussian coordinates of G and ξ with denominators products of the determinants det(G_{−j}G_{−j}^T). Those denominators are nonzero almost surely. Thus it suffices to give one real deterministic choice of the input coordinates for which all denominators are nonzero and the p columns of A are independent. At least one p×p minor then has a nonzero polynomial numerator, whose zero set under a joint Gaussian density has probability zero.

Separate the Hdim=D+(m−1)r columns into r disjoint channels. The first channel has dimension m. Each other channel has dimension m−1. This uses m+(r−1)(m−1)=(m−1)r+1 columns, leaving D−1 unused columns, permitted because D≥1. In each private r-row block G_j take one row from each channel, supported only on that channel. In the first channel choose its row as e_j∈R^m. In every other channel choose its m rows, across j, as e_1,...,e_{m−1},−∑_{i=1}^{m−1}e_i∈R^{m−1}. Every set of m−1 of these m rows is linearly independent. In the first channel any m−1 of the e_j are also independent. Thus every G_{−j} has all (m−1)r rows linearly independent by the disjoint coordinate channels, including when m=2 or r=1.

Choose ξ equal to the all-ones vector on the first channel and zero on every other channel and unused column. For each deletion −j, the first-channel rows are orthonormal and have inner product one with ξ; thus c_j equals one on every first-channel retained row and zero on all other channels. After embedding as a_j in the mr private coordinate slots, it is one on all first-channel positions except the j-th, which is zero, and zero on all other positions. Consequently the p differences a_j−a_1 (j≥2) are e_1−e_j in the first-channel row coordinates and are linearly independent. This exact witness proves that A generically has full column rank p. It follows C=A^TA is positive definite almost surely. The independent W_* inverse is positive definite too, so B_under has rank p almost surely. Equations (1),(2) now give the claimed difference in laws for m>D+r+1. Although finite-d over Gram rank could exceed h if a large signal is present, the limiting Gram is exactly (1) by the o(√d) signal assumption; the rank distinction is of limiting distributions only.

Every fixed pair of the m estimators sees the same common k rows and two disjoint private r rows as in the preceding companion, so its marginal hard-edge law is the common two-sided law. Hence the joint distinction cannot be detected by examining any single pair. There is no claim of independence between distances.

For the optional moment statement, each B_d(i,i) is the squared distance from w_1 to w_{i+1} normalized by σ²d. The preceding two-fit companion bounds its b-th moment uniformly under the stated finite-moment assumption. Cauchy–Schwarz gives |B_d(i,j)|≤(B_d(i,i)+B_d(j,j))/2, so the maximum over this finite set has uniformly bounded b-th moment. Every continuous product of absolute powers (or signed powers when defined continuously) of entries of total power α<b is uniformly integrable and converges in expectation by the joint weak law. No higher-moment claim is needed for the rank distinction.

## 6. Source and novelty scope

The primary actual Kim Eq. (6) gives Δ/V=s/[λ_R+s(1−λ_R)] in the proportional squared-loss treatment, with Krogh–Sollich (1997) and Koriyama–Patil–Du–Tan–Bellec cited in Appendix A.3. The latter, arXiv:2409.15252, actual paper introduction and risk setup, assumes n/p→δ and each subsample fraction k_m/n→c_m in fixed proportional asymptotics; its estimator risks and overlap equations do not give this finite-offset limiting Gram distribution. We do not assert a contradiction of its proportional results, or a general result for regularization. Gaussian polar/Schur complement Wishart identities, linear algebra and the LLN are classical, and the two-fit companion is explicitly credited. The new result is the simultaneous fixed-size random matrix law and the full-rank witness proving an interpolation-side distinction invisible to all pair marginals.

Own exact source search found zero before the coordinated two-fit publication, and targeted joint hard-edge resampling query found no own matching packet. Raw WRS 14,045 and AIRR 5,021 entries exact source/title and hard-edge resampling/bagging/overlapping least-squares patterns had no hits. Current/historical targeted queries for multiway overlapping Gaussian least-squares joint hard-edge Gram law, multivariate bagging at interpolation and fixed-row resampling found the primary proportional source and generic random-matrix/least-squares results, not this exact law or rank distinction. No claim of first hard-edge risk theorem, non-Gaussian design universality, arbitrary shared/private overlap geometry, growing m or r, or D=0 discrepancy. No external outreach or upload.