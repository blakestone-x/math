# Exact source-rank dichotomy for common-radial projected convex order

AI-assisted companion dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional.

## Source and theorem

Guéant arXiv:2610.07404v1, https://arxiv.org/pdf/2610.07404, Theorem4 and direct Remark12 printed p26 prove equivalence of projected and multivariate convex order for one centered Gaussian, or one linear image of a nontrivial integrable common radial random vector, below a mixture of two such images in arbitrary dimension, including positive semidefinite singular shape matrices. This positive two-component result is prior. Section4 printed p27 asks n≥3 and dimensional dependence. Our separate frozen planar Gaussian and common-radial counterexamples answer the negative dimensional branch (12,716 and 13,437 bytes respectively); this note sharpens it to classify *the prescribed source's rank*, including the special positive rank-one branch. No extra named solve count.

Fix an orthogonally invariant random vector Z∈R^d with E||Z||<∞, P(Z≠0)>0. Let Q be any prescribed positive semidefinite shape matrix and X=Q^(1/2)Z. Let Y be a finite mixture of L(A_i^(1/2)Z) with positive weights p_i summing to one and A_i positive semidefinite.

**Theorem.** For fixed Z,Q,n and every prescribed positive weight vector, the implication
all projected scalar convex orders X≼_proj Y ⇒ X≼_cx Y
holds for every possible choice of A_i if and only if rank Q≤1 or n≤2. In the negative branch rank Q≥2,n≥3 there are positive definite pairwise distinct counterexample component shapes even though the prescribed source may be singular. The rank-zero positive branch is Jensen, rank-one is proved here by an explicit martingale coupling, n≤2 positive branch is Guéant's prior result. Full rank negative branch is the preceding companion, while this proof also treats every intermediate singular rank.

The shape terminology avoids assuming finite covariances; only first moments are used. We do not assert priority for the positive rank-one result, which uses elementary support functions and radial symmetry and may be a familiar observation in convex order. The direct source Remark12 is exact, and precise source rank scope should be retained. No new general convex-body separation or martingale theorem claimed.

## 1. Scalar criterion

Write W=Z₁, the first coordinate. The marginal of any linear functional of Z is ||u||W in distribution, and W is symmetric integrable nontrivial (radiality and P(Z≠0)>0 imply E|W|>0). Every projected scalar order is therefore equivalent to

||Q^(1/2)u|| ≤ Σ_i p_i ||A_i^(1/2)u|| for every u∈R^d.   (1)

Necessity tests absolute value and cancels E|W|>0. Sufficiency uses convexity and evenness, hence monotonicity on the positive half-axis, of s↦E f(sW) for scalar convex f; Jensen over the mixture scales. Finite convex tests and extended expectations follow by affine lower bound and monotone approximation with finite maxima of affine minorants. Thus (1) is exact with no Gaussian assumption.

## 2. Rank one: an explicit centered radial martingale coupling

If Q has rank zero, X=0 and E Y=0, so X≼cxY by Jensen.

If rank Q=1, write Q=vv^T for a nonzero v∈R^d. Radiality gives law X=L(W v), since Q^(1/2)Z=v(v/||v||·Z). The left-hand side of (1) is |u·v|.

Consider the compact centrally symmetric convex set K=Σ_i p_i A_i^(1/2) B_d, Minkowski sum of linear images of the Euclidean closed unit ball, including singular matrices. Its support function is h_K(u)=Σ_i p_i ||A_i^(1/2)u||. By (1), |u·v|≤h_K(u), in particular u·v≤h_K(u) for all u. The supporting-halfspace characterization of a compact convex set implies v∈K. Hence there exist z_i with ||z_i||≤1 and

v=Σ_i p_i A_i^(1/2) z_i.   (2)

This uses no rank or invertibility of the individual A_i.

Construct an auxiliary random orthogonal matrix O_i, independent of Z, such that E[O_i e₁]=z_i. For z_i≠0 choose unit a_i=z_i/||z_i|| and an orthogonal U_i with U_i e₁=a_i; take O_i=U_i with probability (1+||z_i||)/2 and O_i=−U_i with the complementary probability. For z_i=0 use any fixed orthogonal U_i with equal signs. The same construction in d=1 uses O_i=±1. Orthogonal invariance implies O_i Z has law Z, since every realization is orthogonal and independent.

By reflection of all coordinates other than the first, E[Z|W]=W e₁. Indeed the first coordinate is W and every other conditional mean is zero since the transformation fixing the first coordinate and reversing the others preserves the joint law with W. All conditional means exist by integrability. With independent mixture label I of weights p_i and independent matrices O_i, define

Y'=A_I^(1/2) O_I Z,  X'=Wv.

Then law Y' is precisely the original mixture, and law X' equals Q^(1/2)Z. Independence, the preceding conditional expectation, and (2) yield

E[Y'|W]=Σ_i p_i A_i^(1/2) E[O_i] E[Z|W]
       = W Σ_i p_i A_i^(1/2) z_i = Wv = X'.

Therefore E[Y'|X']=X' by the tower property, so the coupling is a martingale. Conditional Jensen proves every convex test inequality (including unbounded convex functions by affine lower bound), i.e. X≼cxY. Combining with necessity by linear composition gives actual equivalence at rank one for arbitrary n,d and arbitrary possibly singular component shapes. The random orthogonal construction does not claim a joint Gaussian block coupling even for Gaussian Z, because random orthogonal signs need not preserve joint Gaussianity.

## 3. Every prescribed rank at least two has a counterexample

Let r=rank Q≥2. First represent canonical source shape Q_r=diag(I_r,0_(d−r)). Apply the preceding common-radial planar construction to the first two coordinate marginal of Z. This marginal is radial, integrable, and nontrivial because conditional on nonzero radius the spherical angle has nonzero planar projection almost surely. It supplies three planar rank-one shape matrices with weighted projected norm support at least ||u_T||, and a finite convex piecewise-linear separating test f(x₁,x₂). Explicitly p₀ one group weight, t=p₀/2, θ=2atan t, a=tanθ, weighted scales t and 1/(2sinθ) at directions (1,0),(cosθ,±sinθ); test max(|y|,a|x|−c) with c>0 below a positive radius quantile. Angular single-crossing yields strict source expectation excess; see the exact 13,437-byte parent companion for proof. This is the same planar marginal for Q_r^(1/2)Z as for Z, because r≥2.

Extend the component shapes by identity on every remaining coordinate, without requiring independence of Z's coordinate blocks. Minkowski in R² gives weighted full projection norm at least ||u|| (as in the parent). The canonical singular source norm is ||Q_r^(1/2)u||≤||u||. Consequently every scalar comparison holds. The test f of the first two coordinates still strictly separates the actual mixture from the canonical source. Positive definite component perturbations by small scalar identity matrices increase projected norms and preserve the strict gap by Lipschitz continuity of f, operator-norm continuity of matrix square roots, and E||Z||<∞. Group any prescribed n≥3 weights into three groups and then choose individual small distinct perturbations avoiding finitely many pairwise coincidences, exactly as in the parent companion. Thus all A_i may be positive definite and distinct.

For any prescribed Q of rank r, there exists an invertible L with Q=LQ_r L^T: diagonalize Q, scale the positive coordinates by square roots of its positive eigenvalues and take arbitrary positive scales on the null coordinates. Under the common radial law, LQ_r^(1/2)Z has the same law as Q^(1/2)Z. To check also for singular factors, a singular value decomposition of the square matrix LQ_r^(1/2) gives M=(MM^T)^(1/2)O for some orthogonal O (extend the partial isometry on the kernel); radial invariance yields the law equality. Likewise each transported component has radial shape LA_iL^T, positive definite and distinct since L is invertible. Invertible linear transport preserves all projected scalar orders and the strict convex-test failure (compose f with L^−1). This proves failure for the given rank-r Q.

## 4. Exact range and caveats

For rank Q≤1 the projected comparison always implies the full one, and for n≤2 this is true by the prior source theorem regardless of rank. Outside their union explicit counterexamples exist for each given radial generator and each prescribed shape of rank≥2, each positive weight vector, and positive definite distinct components. This is a universal implication classification, not the claim that every such individual comparison fails. No all-translations multivariate property is asserted; no arbitrary dependent elliptical generators or nonradial extension. Direct specialized priority for rank-one observation remains to be checked, and the proof has not been independently audited. No public edits.