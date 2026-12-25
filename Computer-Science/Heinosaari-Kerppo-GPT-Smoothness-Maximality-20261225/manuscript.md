# Smooth state spaces have a unique maximal communication class; nonsmooth strictly convex ones have none

**Internally reviewed research result, December 25, 2026 (v2 status-only).** A negative answer to the explicit generalized-probabilistic-theory question in Heinosaari–Kerppo (Quantum, 2024), with an exact smoothness dichotomy in a broad class of convex state spaces. Their theorem for ordinary quantum states is established prior and not claimed anew. Two independent internal mathematical audits passed; no external or formal verification, and priority screening is provisional.

## 1. Exact source and scope

Teiko Heinosaari and Oskari Kerppo, *Maximal Elements of Quantum Communication*, Quantum 8, 1515 (2024), DOI 10.22331/q-2024-11-07-1515, arXiv:2311.16886v2, https://arxiv.org/pdf/2311.16886 , establish that in d-dimensional quantum theory the identity matrix I_d is the only ultraweakly maximal communication class (but not greatest when d≥2). At the end of their paper, §6 physical PDF page 14, they expressly ask whether classical and quantum theories are the only operational theories in which identity is the sole maximal element. They formulate the order on all finite row-stochastic communication matrices (Definition 1, physical PDF page 5) and maximality modulo equivalence (Definition 3, physical PDF page 7).

We answer this additional question negatively, and classify maximal classes for all smooth as well as all strictly convex state bodies in the no-restriction GPT model. A GPT here means a nonempty compact convex full-dimensional body K⊂R^m, m≥1, and all positive affine effects: a measurement is a finite list of affine f_j≥0 on K with Σf_j=1. Given arbitrary finitely many states x_i∈K, the communication matrix C_ij=f_j(x_i) is row stochastic. Denote the set of all such finite matrices by C(K). A≼B iff A=LBR for row-stochastic L,R of appropriate rectangular sizes. Equivalence means both comparisons; a class is maximal if every greater class equals it. This is the same no-shared-randomness single-measurement convention as the source. We do not impose tensor-composition axioms, restricted measurement sets, or common context-preserving simulation; none is needed in this single-system question.

For an affine image F(K), dimension and polytope property are relative to its affine hull. Say K has property (N) if **no affine image of K of dimension at least two is a polytope**. Smooth means every boundary point has exactly one supporting hyperplane. Strictly convex means the open segment between any two distinct points of K lies in the interior of K. We prove:

**Theorem 1.** Let K be any such state body of positive dimension.

1. If K is smooth, then it has property (N) and the identity I₂ is its unique maximal communication class.
2. More generally, if K has property (N), then smoothness is equivalent to existence of a maximal class. In the smooth case that unique class is I₂; in the nonsmooth case there is no maximal class.
3. Every strictly convex K has property (N). Consequently a strictly convex body has a maximal class if and only if it is smooth, and then I₂ is the unique one.

For m≥2 in the smooth case, the unique maximal I₂ is not greatest: there exist communication matrices of ordinary rank≥3, incomparable with I₂. For the interval m=1, I₂ is greatest as usual. For a singleton (dimension zero not included above), the unique and greatest class is I₁.

**Corollary 2 (answer to the source question).** For every m≥2 and 1<p<∞ with p≠2, take the unit ℓ_p ball in R^m with unrestricted affine effects. It is smooth and strictly convex, and its only maximal class is I₂. It is neither affinely a classical simplex nor a usual complex quantum state body. This supplies a continuum of nonclassical, nonquantum operational state spaces satisfying the proposed distinguishing property, disproving that property as a characterization of classical/quantum theory.

**Corollary 3 (ascending chains).** Under property (N), every communication matrix not dominated by I₂ belongs to an infinite strictly ascending chain of finite communication classes obtainable by augmenting preparations and keeping the same finite measurement. If K is nonsmooth and has (N), every class is below such an ascending chain (possibly after one step to a class dominating I₂).

These results concern existence and exact maximality, not maximal rank, signaling dimension with shared randomness, or the related but distinct problem of classifying all compatible pairs.

## 2. Two elementary facts about a fixed measurement image

Let F:K→R^s be the vector of affine measurement outcomes, with image T=F(K)⊂the probability simplex. This is a nonempty compact convex set. For a finite table C using that measurement, let P be the convex hull of its rows, so P⊆T.

The identity I₂ is always in C(K) for m≥1: choose a nonconstant affine g, take e=(g−min_Kg)/(max_Kg−min_Kg) and measurement (e,1−e) with states attaining max and min. Conversely any stochastic matrix whose row convex hull is a point or a segment is below I₂. Indeed choose its one or two segment endpoints as the two rows of a stochastic matrix R, repeating one row if necessary; every row is their convex combination, encoded by a stochastic matrix L, so C=LI₂R.

If T is a point or segment, this conclusion applies to any table using that particular measurement, regardless of the number of outcomes.

## 3. A nonpolytope measurement image gives strict improvements

The following is valid for any convex state body and does not assume smoothness or strict convexity.

**Lemma 4.** If the full image T of a fixed measurement is not a polytope, then no finite communication matrix using that measurement is maximal. More precisely, starting from any finite list of states it is possible to enlarge the list (leaving the measurement fixed) to obtain a strictly greater communication class; after the affine hull is full, just one new preparation outside the old row hull suffices.

Proof. Let A be the original r×s matrix and P its row hull. If aff P has dimension smaller than aff T, append finitely many states whose image points fill the remaining affine dimensions. The resulting B contains all old rows, so A≼B by selecting them with a stochastic L and taking postprocessing I_s. Its ordinary rank is strictly larger than A's: any nonempty list of vectors with coordinate sum one has ordinary row rank equal to one plus the affine dimension of its row hull. Left and right multiplication cannot increase ordinary rank. Hence B is not below A.

Otherwise aff P=H:=aff T. Since T is not a polytope, P, the convex hull of finitely many rows, cannot equal T. Choose a point of T outside P and a preparation realizing it; appending the row gives B with row hull P' strictly containing P. Both full dimensional relative to H, and the Euclidean Lebesgue volume in H strictly increases. For completeness, take an open relative ball inside P and the external point separated strictly from P by a hyperplane; the convex hull includes a nonempty open relative region on the other side. Thus vol_H(P')>vol_H(P)>0.

Suppose for contradiction B≼A, i.e. B=LAR. Since both have the same s outcomes, their postprocessing matrix R has size s×s, regardless of the different number of rows. Every row of B lies in P R, so P'⊆P R. Right multiplication by R maps H affinely onto H: its image contains aff P'=H and has dimension at most dim H; therefore they coincide. Its restriction to the parallel difference space V=H−H is a linear bijection V→V. For row vectors z, stochasticity gives

    ||zR||₁ ≤ Σ_j Σ_i |z_i| R_ij = ||z||₁.

Thus the unit ball of the restricted ℓ₁ norm on V is mapped into itself. The absolute determinant of the restriction (with any volume coordinates) is at most one by comparing volumes of this full-dimensional norm ball. Therefore vol_H(P R)≤vol_H(P). But P'⊆P R and vol_H(P')>vol_H(P), contradiction. This argument works even when P R includes points outside T: it lies in the same affine H, and only its volume is used. Hence every enlargement described above is a strict comparison in the full operational preorder, not merely in the restricted family of measurements.

Starting from the enlarged B, the finite row hull still cannot equal nonpolytope T; repeat. This proves Lemma 4 and the infinite chain statement whenever a measurement image is nonpolytope.

## 4. Why smooth or strictly convex state bodies have (N)

Let F be any affine map and set T=F(K), considered in its affine hull H. Its linear part surjects from R^m onto the parallel difference space of H.

If K is strictly convex, then distinct y,z∈T have distinct preimages x,w∈K. For 0<t<1, the point (1−t)x+tw lies in the interior of K. A surjective linear map onto H's difference space is open, so its image (1−t)y+tz lies in the relative interior of T. Hence T is strictly convex, and if dim T≥2 it cannot be a polytope, because a full-dimensional polytope in dimension≥2 has a nontrivial boundary face.

If K is smooth, take any boundary y∈T relative to H and any preimage x∈K. A supporting hyperplane to T at y is given by a nonconstant affine functional on H nonnegative on T and vanishing at y. Pulling back yields a nonconstant affine supporting functional for K at x (and ensures x is a boundary point). If there are two distinct supporting hyperplanes at y, their affine functions are not positive scalar multiples. Since the map is surjective onto H, their pullbacks likewise are not proportional, giving two distinct supporting hyperplanes at x. This contradicts smoothness. Thus T is smooth relative to H. A full-dimensional polytope of dimension≥2 is not smooth at its vertices, so again T cannot be a polytope.

Consequently either strict convexity or smoothness implies property (N). Under (N), any fixed measurement has image a point, a segment, or a nonpolytope. By §2 and Lemma 4, every maximal matrix is dominated by I₂. Since I₂ itself belongs to C(K), maximality then forces equivalence with I₂. It remains to determine exactly when I₂ is maximal.

## 5. I₂ is maximal precisely when K is smooth

We actually establish this assertion for every compact state body of positive dimension with no-restriction effects, without property (N).

### Smooth implies maximal

Suppose I₂≼C with C in C(K), using states x_i and measurement (f_j). Take stochastic matrices L of size 2×r and R of size s×2 with I₂=LCR. The two rows of L select mixture preparations x=Σ_i L_1i x_i, y=Σ_i L_2i x_i, which lie in K. The first column of R determines the affine effect

    e(z)=Σ_j R_j1 f_j(z),

with 0≤e≤1, and I₂ means e(x)=1, e(y)=0. The effects e and 1−e are nonconstant, each vanishing at a boundary point, y and x respectively.

For any outcome j with R_j1>0, the equality e(y)=0 forces f_j(y)=0, since each term is nonnegative. For any R_j2=1−R_j1>0 in the two-column row, equality (1−e)(x)=0 forces f_j(x)=0. Every j is in at least one of these cases; an outcome with both coefficients positive falls in both. If f_j is identically zero, disregard it. Otherwise f_j is a nonzero affine nonnegative supporting function vanishing at the relevant boundary point. It cannot be a constant positive function because it vanishes, so its zero hyperplane is truly supporting. Uniqueness of the supporting hyperplane at that point implies:

* when R_j1>0, f_j = c_j e for some c_j>0;
* when R_j2>0, f_j = c_j(1−e) for some c_j>0.

A nonzero f_j cannot have both forms, because x,y have opposite e values. Therefore any outcome assigned to both columns must in fact be identically zero. Every coordinate function f_j is thus in the affine span of 1,e. The whole measurement image is a segment, or directly each output vector is e(z)F(x)+(1−e(z))F(y). This shows C≼I₂ by §2, and hence C is equivalent to I₂. I₂ is maximal.

No uniqueness of the maximizing/minimizing state of e was used, so smooth K need not be strictly convex for this argument.

### Nonsmooth implies not maximal

If K is not smooth, choose a boundary point x with two distinct supporting hyperplanes. Let their nonzero affine supporting functions be g₁,g₂≥0 on K, both vanish at x. They have nonproportional nonzero linear parts: proportional gradients would, by vanishing at x and both being nonnegative on K, make their hyperplanes identical. Let

    M=max_{z∈K} [g₁(z)+g₂(z)] >0,

and choose y attaining this maximum by compactness. Consider the three-effect measurement

    f₁=g₁/M, f₂=g₂/M, f₃=1−(g₁+g₂)/M.

It is valid: all effects nonnegative on K and sum to one. At x its probabilities are (0,0,1); at y they are (a,1−a,0) for some a∈[0,1]. Thus by coarsegraining outcomes 1 and 2 into one outcome, and choosing these rows, the two states can be perfectly distinguished: I₂≼C for every table C which includes x and y (up to freely allowed row/column labeling).

The two independent linear parts ensure image dimension exactly two in the probability plane. Choose finitely many additional states so the full two-dimensional affine hull is spanned by rows of C, keeping x,y. Then rank(C)=3, while rank(I₂)=2. Thus C is not below I₂. This proves that I₂ is not maximal. This construction requires neither strict convexity nor uniqueness of y. It is impossible in m=1, where both endpoints have a unique supporting hyperplane, as expected.

We conclude I₂ maximal iff K smooth, for every state body under unrestricted effects.

## 6. Deducing the full statements

Combining §4 and §5, if K has (N), every maximal class would be I₂ and exists exactly when K smooth. For arbitrary smooth K, §4 grants (N); thus I₂ is unique maximal. For arbitrary strictly convex K, §4 also grants (N), so this yields the full smooth/nonsmooth dichotomy in Theorem 1. No general classification of nonsmooth non-strict bodies with higher-dimensional polytopic projections is asserted.

In m≥2 there exists a three-outcome measurement with two independent linear parts. For example choose independent linear coordinates u,v; since K compact, scale them by a sufficiently small positive λ so the affine functions 1/3+λu, 1/3+λv, 1/3−λ(u+v) are all nonnegative on K. Their sum is one and the image is two-dimensional. Choosing three states with affinely independent images gives a rank-three table, not below I₂. When I₂ maximal, it cannot be below that table either, so they are incomparable. They also have no common upper class in C(K): any such upper class must equal I₂ by its maximality, impossible. This demonstrates that the unique maximal identity need not be greatest, paralleling the already-published phenomenon in quantum theory.

For any table not dominated by I₂ under (N), its implementing measurement cannot have dimension≤1 image. Hence its image is nonpolytope and Lemma 4 gives the infinite strict chain with a fixed measurement. If K is nonsmooth, §5 builds a table C' strictly above I₂; any table below I₂ is below C'. All other tables already have the infinite chain. This proves Corollary 3.

For Corollary 2, the ℓ_p ball for 1<p<∞ is strictly convex by strict convexity of |t|^p and smooth by differentiability of Σ|x_i|^p at every nonzero boundary point with nonzero gradient. It is not a finite-dimensional classical simplex, being nonpolytope. It is not affinely equivalent to a complex quantum state body Q_d for d≥3 since Q_d is not strictly convex: two distinct orthogonal pure states admit an open segment of mixtures of rank at most two lying on its boundary. Q_1 has dimension zero. Q_2 is the Euclidean Bloch ball of dimension three; in that dimension a centered ℓ_p ball for p≠2 is not affinely equivalent to an ellipsoid. Indeed an affine equivalence of two centrally symmetric bodies maps center to center (uniqueness of center for a bounded body), so would imply an inner-product norm; the parallelogram law fails for e₁,e₂ in ℓ_p when 2·2^(2/p)≠4. Other dimensions already differ from Q_2. The same nonellipsoidal examples exclude real or quaternion two-level Hilbert state balls if such variants are contemplated. This concerns GPT state-space inequivalence only; no claim about existence of an interacting many-system completion with additional axioms is needed.

## 7. Priority and limitations

The direct original source arXiv:2311.16886v2 explicitly states the generalized-theory question after its theorem on usual quantum theory. We distinguish that theorem, Theorem 1 of the published paper on unique I_d maximal quantum class, as prior, not a result of our paper. The argument above instead uses ordinary rank and relative volume of an evolving row hull to handle any nonpolytope measurement range without assumptions about optimal effects or irreducible POVMs. Classical stochastic maps' ℓ₁ contraction and the geometry of projections of smooth or strictly convex bodies are standard; our scope is their consequence for the specific operational maximality question.

Related original source [Heinosaari–Kerppo–Leppäjärvi, arXiv:2003.05264] established the preorder and rank monotonicity (prior). The 2024 Heinosaari–Kerppo–Leppäjärvi–Plávala unbounded nonnegative-rank result (arXiv:2308.07727) is another distinct established result, not claimed here. No rank separation, exact noisy dimension, or maximal ordinary quantum theorem is asserted as new in this note. Our exact class is unrestricted finite-dimensional single-system GPTs.

Direct WRS catalogue of 12,447 works: exact 2311.16886 returned zero, “maximal quantum communication strictly convex” returned zero. Conventional indexed exact title/author and phrases “ultraweak matrix majorization strictly convex GPT”, “maximal elements communication strictly convex quantum probabilistic theories” and “only maximal element identity operational theories state space smooth” found the original 2024 paper and generic GPT literature, without a matching smoothness classification. Novelty remains provisional, not a comprehensive priority guarantee; no external review or formalization is claimed. 

## 8. Exact review provenance

Mathematical source v1: 18,151 UTF-8 bytes, SHA256 17ac2fa2c4c9fdfa5b8acb70a91df066e2ffae2cf431373585403d750b76c49f. The present reviewed v2 changes the status and this provenance only, not the mathematical statement or proof. Independent mathematical PASS receipts: `Heinosaari-Kerppo-GPT-Smoothness-Maximality-Independent-Recovery4-Cold-Audit-20261225.md` (5,867 bytes, SHA256 c928f603892bed7fc9589d62fed1027441759ebdfa89c61a29691e2def70c59d) and `Heinosaari-Kerppo-GPT-Smoothness-Maximality-Director-Independent-Cold-Audit-20261225.md` (1,925 bytes). No external acceptance or machine-formal verification. The authors’ published 2024 maximal-quantum theorem is exact prior, while the explicit concluding GPT question is the target here; novelty of the latter classification remains provisional.
