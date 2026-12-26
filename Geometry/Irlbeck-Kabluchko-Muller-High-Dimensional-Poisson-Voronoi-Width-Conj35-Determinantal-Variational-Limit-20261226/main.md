# An exact determinantal variational limit for the width of the high-dimensional Poisson–Voronoi cell

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `7eb8a631054219bea42e8000ba84e9aa26f9349266d44e04ce89cc50a8b8ea41`. No external review or settled priority. Source Proposition 3 k=0 provides origin-centered containment; the freely centered outradius alone is not invoked. The normalized intended Conjecture 35 is addressed, not the reciprocal displayed all-intensity factor.

Internally audited mathematical theorem, 26 December 2026. M. Irlbeck, Z. Kabluchko and T. Müller, *On the shape of the typical Poisson–Voronoi cell in high dimensions*, arXiv:2506.02607v1, Section 4 Conjecture 35, asks whether the rescaled width converges in probability to a constant. We prove existence, give a deterministic finite-configuration variational characterization of the limiting constant, and give a dimension-free explicit finite-truncation error bound. We do not evaluate its numerical value. Source Proposition 2 gives existing nonmatching bounds 2√5/(2+√5) and 3/2; retain full credit. The source's Theorem 1 already gives normalized outradius tending to 1 and inradius tending to 1/2. No priority claim beyond a preliminary literature gate. Internal repository exact source ID search found the unrelated volume fluctuation extension, not a width theorem. Ordinary searches for the authors and precise Conjecture 35 found the 2025 paper and 2026 dissertation description, not a proof of the width limit; no claim that this exhausts archives.

## 1. Model and deterministic answer

Write κ_d for the d-dimensional Euclidean unit-ball volume. Normalize the stationary Poisson process Z_d to intensity 1/κ_d; by Slivnyak the typical cell is the cell of the added origin,

 V_d = {v: ⟨v,z⟩≤||z||²/2 for all z∈Z_d}.

Define ordinary width w(K)=min_{u∈S^(d−1)}(h_K(u)+h_K(−u)), with support h_K. The normalizing intensity choice agrees with the source in its proof and avoids the reciprocal scale transcription in its displayed statement (the theorem here is for the intended normalized conjecture; the literal all-intensity denominator is not the physical rescaling): for general intensity λ, multiply the dimensional width by (λκ_d)^(1/d) to obtain the width in this normalized law.

For k≥1 let M be a real positive definite k×k Gram matrix satisfying

 det M_S ≥ 1 for every nonempty subset S⊂{1,…,k},                     (A)

where M_S is a principal submatrix. Choose vectors x_1,…,x_k in R^k with Gram M. Embed them in R^(k+1), put y_i=2x_i/||x_i||², and set

 C(M)=conv(B^(k+1), y_1,…,y_k),   W(M)=w(C(M)^°).

Here B is the closed unit ball and polar is with respect to the origin. The k=0 empty configuration has W=2. All choices of Gram representatives give the same W. Let c_K be the infimum of W(M) over 0≤k≤K with (A), and let c=inf_K c_K.

Theorem. In the above model w(V_d)→c in probability as d→∞. Moreover, for integer m≥1,

 c ≤ c_(2m) ≤ (1+2/√m)c.                                             (B)

The constant satisfies the source's bounds 2√5/(2+√5)≤c≤3/2. Consequently the variational characterization converges with a prescribed finite-dimensional error, though no closed form or numerical optimum is claimed. In the infimum one may additionally impose 1≤||x_i||≤2: (A) already implies the lower bound, and any point with ||x_i||≥2 has y_i inside B and can be deleted while preserving all subset constraints. With this restriction, c_K is a minimum of finitely many compact continuous optimization problems. The proof below shows that the necessary and sufficient tuple constraints (A), not only full-tuple determinant, are essential.

## 2. Ambient-space invariance and continuity

For a fixed tuple, embed its span E isometrically in a larger Euclidean space of dimension at least k+1. Let C=conv(B,y_i). Given a unit direction u, consider F=E+span(u), with dimension at most k+1. Orthogonal projection onto F maps C onto conv(B∩F,y_i), which is also C∩F: inclusion in C is immediate, and projection of each generator stays there. The radial value ρ_C(u)=sup{t≥0:tu∈C} is thus unchanged in F. For an origin-interior convex body, h_(C°)(u)=1/ρ_C(u) by polar duality. Consequently the width of C° is the same in every ambient dimension at least k+1: its directional width depends only on this at most (k+1)-dimensional subspace, and each such direction represented in R^(k+1) is also represented in the larger space.

W(M) is continuous for positive definite M: choose the continuous symmetric square root M^(1/2) as Gram representative (columns), then y_i continuous. If all points move by at most δ, their convex hull with B changes by Hausdorff distance at most δ. Since each body contains B, Hausdorff distance ≤δ yields mutual inclusions C⊂C'+δB⊂(1+δ)C' and vice versa. After polarity, the widths differ by ratios bounded by 1+δ, proving continuity. With 1≤||x_i||≤2, diagonal entries in [1,4] and positive semidefinite M, condition det M≥1 implies positive definite and all admissible matrices form a compact set. The halfspaces defining C° explicitly are B∩{v:⟨v,x_i⟩≤||x_i||²/2}. Thus every finite problem is a concrete Euclidean optimization.

## 3. Which fixed configurations can a high-dimensional Poisson cloud contain?

We establish two complementary facts. The intensity 1/κ_d makes the radial volume coordinate r^d have Lebesgue intensity: in ordinary polar coordinates the spatial intensity is d r^(d−1)dr times the uniform probability measure on S^(d−1).

For independent uniform directions u_1,…,u_j, their correlation Gram G=(⟨u_i,u_l⟩) has density on the positive definite correlation-matrix domain proportional to det(G)^((d−j−1)/2) with respect to the j(j−1)/2 off-diagonal entries. For every fixed j the normalizing factor has logarithm O_j(log d). The following direct derivation also gives the conditional version used below. For new direction u_l, its coordinates in a fixed orthonormal basis of the preceding (l−1)-dimensional span have density
 Γ(d/2)/[π^((l−1)/2)Γ((d−l+1)/2)] · (1−||v||²)^((d−l−1)/2)
on its unit ball. Inner products with previous directions are a nonsingular linear map of these coordinates with absolute determinant sqrt(det G_prev). The residual square is det G_current/det G_prev by Schur complement. Multiplying the factors for l=2,…,j telescopes the determinant powers to the formula above. Gamma ratios at fixed j grow at most polynomially in d by Stirling. Conditioning on a fixed ordered initial subtuple of size s whose Gram is positive definite, the conditional density of the remaining Gram entries is likewise the ratio of the full density and the s-tuple density, with main exponential rate (det G_full/det G_shared)^(d/2), and polynomial-in-d constants uniformly for matrices in any compact positive definite neighborhood. Order can be permuted to make any shared index set initial. For s=0,1 use determinant one of the empty or singleton correlation matrix and the trivial initial density.

### 3.1 First moment: every bounded tuple has asymptotically admissible determinants

For fixed K and 0<ε<1, with probability tending to one, every ordered tuple of distinct nuclei with at most K terms and each radius in [1/2,3] satisfies

 det M ≥ (1−ε)^2,                                                     (C)

where M is its actual Euclidean Gram. Apply the factorial moment identity for each tuple size j. Write M=D_r G D_r, where D_r=diag(r_1,…,r_j). The expected count violating (C) is the integral of
 d^j∏r_i^(d−1) · a_(d,j) det G^((d−j−1)/2)
over the bounded radial and correlation domain with ∏r_i sqrt(det G)<1−ε. This integrand equals d^j a_(d,j) [∏r_i sqrt(det G)]^(d−j−1)∏r_i^j, hence bounded by polynomial in d times (1−ε)^(d−j−1) uniformly on that domain. The integration domain has finite Euclidean measure, since radii bounded and off-diagonal correlations in [−1,1]. For j=1 same argument with G=(1) and no angular domain. Singular matrices have zero measure when d≥j. Sum finitely many j, then Markov. Each subtuple is also among those counted, so all principal determinants of every such bounded tuple satisfy (C) simultaneously. Also the nearest radius is ≥1−ε with high probability, since the probability of any nucleus inside B(0,1−ε) is at most (1−ε)^d.

### 3.2 Second moment: every strictly admissible prescribed finite tuple is realized

Let M be a fixed positive definite Gram matrix with det M_S>1 for all nonempty S. Let r_i=sqrt(M_ii)>0 and G=D_r^−1 M D_r^−1. For every fixed neighborhood of M, with probability tending to one there exist distinct nuclei x'_1,…,x'_k whose Gram belongs to that neighborhood.

Proof. Independently color the Poisson cloud with k equiprobable colors; the marked processes are independent Poisson processes each intensity 1/(k κ_d). Count ordered tuples with point i of color i, radii in small fixed intervals around r_i, and off-diagonal correlation Gram in a small open box around G, restricted to the original neighborhood. Choose all intervals and the box so their closures lie in a positive definite neighborhood and so all principal determinants remain >1. The following rate estimates are made arbitrarily accurate by shrinking the box and intervals; constants may depend on the fixed neighborhood and k but not d.

Let b_i=log r_i and g_S=(1/2)log det G_S. The exponential rate of the first moment is Σ_i b_i+g_[k], with an arbitrarily small additive error: radial shell intensities have logarithmic rate arbitrarily close to log r_i, and the independent-direction Gram-density integral on the fixed positive-measure box has rate close to (1/2)log det G. In particular E X≥exp(d(Σb_i+g_[k]−η)) for all large d, for any prescribed η>0 after choosing the box sufficiently small. Thus E X grows exponentially.

In the second moment, a pair of tuples can have shared points only in identical color roles. The contribution of disjoint pairs equals (E X)^2 exactly by the Poisson factorial-moment formula. For a nonempty shared index set S, integrate the common points first and the two sets of remaining points independently, subject to the two tuple constraints. The radial rate is 2Σ_i b_i−Σ_(i∈S)b_i, since shared points are counted once. The common Gram rate is at most g_S+η, and each conditional extension has rate at most g_[k]−g_S+η, uniformly over admissible common directions, by the conditional determinant-density formula above. Integrating their allowed Gram entries over bounded domains only changes subexponential factors. Thus the shared contribution is bounded above by exp(d(2Σ b_i−Σ_S b_i+2g_[k]−g_S+η')) with η' as small as desired by choosing a sufficiently small neighborhood (and taking d large). If S=[k], there are no remaining directions and the same formula is the first-moment rate. If S singleton, its common Gram density is one. The estimates do not demand any constraint between unshared points of the two tuples; conditional independence is exactly what allows the product. These bounds also include the fixed coloring powers, which contribute only constants.

Divide by (E X)^2. The exponential rate of the shared term is at most −(Σ_S b_i+g_S)+arbitrarily small error = −(1/2)log det M_S+error. All finitely many such exponents are negative, so choose the error smaller than their minimum absolute value. Therefore Var(X)/(E X)^2→0 and P(X=0)→0 by Chebyshev. Forget the colors to obtain the desired occurrence. The argument also shows why requiring only the determinant of the full Gram would not suffice: a rare shared subtuple can dominate the second moment and itself be absent.

Every weakly admissible M in (A) can be approximated by strictly admissible tuples: scale all x_i by 1+t, multiplying det M_S by (1+t)^(2|S|)>1. By Section 2, W of these scaled tuples converges to W(M). The construction is allowed to realize some radii >2; their polar tips simply lie in the unit ball.

## 4. Polar geometry and dimension-free finite selection

The source Section 3.5 gives the polar identity P_d=V_d°=conv{2z/||z||²:z∈Z_d}, almost surely, with origin interior. We may use closed convex hull; points of Z_d are locally finite and their inverted points accumulate only at the origin, so after adding origin the generating set is compact. The source's Proposition 3 with k=0 (all vertex norms) gives the origin-centered containment V_d⊂(1+δ)B, valid with high probability for every fixed δ>0, gives (1+δ)^−1 B⊂P_d. All inverted points have radius ≤2/(1−δ) with high probability by the preceding nearest-radius observation, and hence so does P_d. Restrict δ<1/4 to obtain the fixed bound 3.

Elementary approximation lemma. Let C_*=closed conv(S) where S is contained in RB, and suppose we are additionally permitted to include the entire unit ball B in a replacement convex hull. For any p∈C_* and integer m, there exist at most m points from S∪{0} such that their average p_m differs from p by at most R/√m (or by an arbitrarily small extra error if the convex hull is not already closed). Indeed approximate p by a finite convex combination and sample m iid vectors with those weights. The expected squared distance of the average to the barycenter is ≤R²/m, which proves existence. The zero vector can always be omitted as a named tip because B already contains it. The same is true of any selected vector inside B. Apply independently to the endpoints ρ_(C_*)(u)u and −ρ_(C_*)(−u)u of a fixed radial pair. Let C' be conv(B, all remaining selected points), containing at most 2m selected tips. Then both endpoints belong to C'+(R/√m)B, i.e. to (1+R/√m)C', up to arbitrarily small extra error. Hence in that direction

 h_(C'°)(u)+h_(C'°)(−u) ≤ (1+R/√m)[h_(C_*°)(u)+h_(C_*°)(−u)].

In our applications compactness guarantees an exact convex-combination representation, so no extra error is needed: compact generating sets in finite dimension have compact convex hull by Carathéodory. A continuum of ball generators in C(M) is also compact. In a weakly admissible tuple each y_i has norm≤2. Take C_*=C(M) and u a minimizing width direction, then select at most 2m tips as above. Their original Gram is a principal submatrix, still admissible. Thus c_(2m)≤(1+2/√m)W(M). Infimizing over every M gives (B). This is an explicit theoretical truncation certificate, not an algorithmic complexity or exact finite numerical optimization certification.

## 5. Convergence of width

Upper bound. Fix ε>0, choose a finite admissible tuple M with W(M)<c+ε. If empty, use just B; otherwise replace its vectors by a sufficiently small common radial inflation to make every principal determinant strict while keeping W<c+2ε. By Section 3.2 and continuity, with high probability there is a Poisson tuple with Gram so close to that strict target that its W<c+3ε. Denote its polar-tip hull with B by C'. On the event (1+δ)^−1 B⊂P_d, we have (1+δ)^−1 C'⊂P_d: the scaled ball is inside, and each selected tip lies in P_d, whose convexity and containing origin allow inward scaling. Polar inclusion implies V_d⊂(1+δ)C'°. Consequently w(V_d)≤(1+δ)W(C')<(1+δ)(c+3ε) with probability tending to one. Let ε,δ shrink as fixed error tolerances.

Lower bound. Fix m and choose a minimizing direction of V_d (its compactness and support continuity ensure existence). On the event P_d⊂3B, use Section 4 to select ≤2m inverted points (discard those in B) defining C', such that W(C')≤(1+3/√m)w(V_d). These selected tips outside B correspond to original nuclei of radius <2. With probability tending to one all radii are ≥1−δ for every fixed δ, hence in [1/2,3]. Section 3.1 simultaneously bounds all principal determinants of their Gram below by (1−δ)^2, because m fixed. We claim that for fixed m, on these events W(C')≥c_(2m)−o_δ(1), where o_δ(1)→0 deterministically. Indeed, otherwise take a sequence δ↓0 of violating tuples; pass to a fixed tuple size k≤2m, and a convergent subsequence of its Gram matrices (diagonals bounded by 4 and entries bounded by Cauchy–Schwarz). The limit is PSD, its principal determinants ≥1, so positive definite, diagonal ≥1 and ≤4. By Section 2, W continuous there and limit W≥c_(2m), contradiction. Empty tuples have W=2. Therefore liminf in probability w(V_d)≥c_(2m)/(1+3/√m)≥c/(1+3/√m). Choose m arbitrarily large to obtain the lower bound c. Together with upper bound this proves convergence in probability.

The source's Proposition 2 now bounds c as asserted. Its prior upper bound also follows immediately from the feasible single vector of radius one: B∩{v_1≤1/2} has width at most 3/2 along e_1. Positivity follows even from all C(M)⊂2B, but the sharper existing lower bound is credited.

## 6. Scope and prior

Conjecture 35 explicitly asks existence of a constant, not its closed-form evaluation. This theorem gives existence and a convergent deterministic optimization characterization. The selected tuple count depends only on error tolerance, not on dimension; the method uses finite-sample convex approximation (elementary Maurey argument), the standard polar identity, Poisson factorial moments, and standard spherical coordinate densities. These tools are prior; their determinant-subset occurrence criterion and application to the minimum width are the proposed new steps. It does not claim a value of c, prove a rate in dimension d, or change existing inradius/diameter/mean-width results. The intensity convention is fixed through normalization in the source's proof, λκ_d=1. A natural next stage is to optimize or certify sharply the finite determinant-constrained problem. No external peer review, Lean verification or first-publication priority asserted.