# Removal of sigma-finiteness: invariant carriers and block conditional expectations

This delta uses only Sections 1, 3 and the scalar ridge construction in Section 4 of measure.md. It replaces the full-support construction by a direct local carrier argument, yielding a classification on every measure space without requiring a global measurable union of uncountably many supports.

## Theorem

Let (Ω,Σ,μ) be any measure space, K=R or C, P a nonzero bounded scalar idempotent on L²(μ;K), Y a nonzero K-Banach space. The algebraic amplification is defined on finite sums of scalar L² functions times vectors, as in measure.md. It is contractive iff P is orthogonal and either Y is Hilbert, or its range admits the following direct-sum decomposition:
S = ⊕_{α∈A} S_α,   S_α={1_{D_α} v_α t:t∈ L²(D_α, B_α, μ_α;K)}.
Here v_α∈L²(μ;K) nonzero; D_α={v_α≠0} are measurable, pairwise essentially disjoint (μ(D_α∩D_β)=0 if α≠β); μ_α=|v_α|² μ restricted to D_α is nonzero finite; B_α is a sigma-subalgebra of Σ|D_α including the μ_α-null sets. All ratios t are on D_α, and the displayed functions extend by zero outside. The direct sum is the Hilbert direct sum inside L²(μ) of pairwise orthogonal subspaces with disjoint supports in the measure-algebra sense, with each vector having at most countably many nonzero components. No measurability of the uncountable union of the D_α is presumed. Equivalently, P is the orthogonal sum of the weighted conditional expectations onto these blocks, and zero on their joint orthogonal complement.

For sigma-finite μ the family can be replaced by one weighted conditional expectation (measure.md Theorem), or directly combine its at most countably many carriers after normalization. This is the classification for all scalar L² projections amplifying to one arbitrary non-Hilbert space; not a classification of arbitrary operator-valued projections. Classical Douglas/Ando weighted representation for p≠2 and Dinculeanu–Rao1972 related general measure-space projection work explicitly credited, no claim of first weighted representation or exact priority over that inaccessible article.

## 1. Local support invariance

Orthogonality necessary and Hilbert sufficiency are unchanged (scalar copy argument). Assume Y non-Hilbert and P_Y contractive. Select a finite-dimensional non-Hilbert coefficient subspace, smooth its homogeneous norm-squared functional by compact rotations as measure.md §3, define J, and fix nonaffine scalar ridge g(z)=overline{J(x+zy)(h)} on K with derivative ℓ=∂^m g∈L¹(R^d) nonzero and all derivative orders≥1 bounded, exactly as measure.md §4. These steps do not use sigma-finiteness. All integrals in derivative invariance are products of L² functions or dominated by C(|X||V|+|V|²), so integrable for arbitrary μ. The compact-group averaging may interchange by restricting the vector function X to its measurable support, which is sigma-finite by square-integrability (union {|X|≥1/n} of finite-measure sets). Thus the Fubini/Tonelli argument applies for arbitrary μ. The derivative conclusion overline{J(X)(h)}∈S for every X∈range P_E remains valid.

Take arbitrary v,u∈S with v≠0, put D={v≠0} and t=u/v on D. For all a,b∈K the vector function
X=v(x+a y)+b u y
belongs to range P_E. By homogeneity and derivative invariance its scalar function overline{J(X)(h)} belongs to S and equals
v g(a+b t)    on D,
b u overline{J(y)(h)}    outside D.
Indeed outside D it is derivative at b u y, and conjugate homogeneity yields the latter expression. Consequently for any q∈S^⊥, with the scalar Hilbert pairing, push the finite signed/complex measure overline q v dμ|D through t to obtain ν on K. Its total variation is finite by Cauchy–Schwarz of q,v, and its first absolute moment finite since ∫_D |t q v|=∫_D |q u|<∞. Orthogonality gives
∫ g(a+b z)dν(z) = −b overline{J(y)(h)} ∫_{Ω\D} overline q u dμ.   (1)
The right side depends on b,q,u,v but is independent of a.

As in measure.md, differentiate in a with the fixed order-m multi-index yielding ℓ, justified by globally bounded derivatives of orders≥1 and finite ν, and Fourier transform in a via absolute integral ||ℓ||₁||ν||. We have
hat ℓ(ξ) hat ν(−M_b^T ξ)=0 for every ξ∈R^d, b∈K.
Choose ξ0≠0 with hat ℓ(ξ0)≠0 and let b range over K (all scaling/rotations in d=1/2). This forces hat ν≡0, so ν=0 by uniqueness. Thus for every bounded Borel ψ:K→K,
∫_D overline q v ψ(u/v) dμ=0.
The function 1_D v ψ(u/v) belongs to L² (bounded ψ), and q∈S^⊥ arbitrary, so
1_D v ψ(u/v)∈S for all bounded Borel ψ and all u∈S.   (2)

Take ψ_N(z)=z 1_{|z|≤N}. Then 1_D v ψ_N(u/v) tends in L² to 1_D u by dominated convergence under |u|². Closedness gives
1_D u∈S   for every u∈S and every D={v≠0}, 0≠v∈S.   (3)
This is the essential local support-invariance step; it removes the global support assumption. In particular multiplication by 1_D is an orthogonal scalar band projection preserving S, and its restrictions to S are orthogonal projections.

## 2. Local weighted representation on any carrier

Fix v∈S nonzero and D={v≠0}. Let S_D={s∈S:s=0 a.e. outside D}, a closed subspace. By (3), restrictions of every s∈S to D belong S_D. Multiplication by v is an isometry from L²(D,μ_v) onto scalar L² functions supported on D, with inverse division on D. So
T_D={s/v:s∈S_D}
is a closed linear subspace of L²(μ_v), containing 1. Equation (2), applied to u=s∈S_D, implies ψ(t)∈T_D for every t∈T_D and bounded Borel ψ. As in measure.md, the class B_D={B∈Σ|D:1_B∈T_D} contains D and all null sets and is closed under complement, intersections (indicator of value 2 of sum), and countable unions by L² convergence of finite unions since μ_v finite. Hence sigma-algebra. All t∈T_D have Borel inverse images in B_D, and simple B_D-measurable functions belong T_D; density yields T_D=L²(D,B_D,μ_v).

## 3. Maximal disjoint carriers exhaust S

Use Zorn on the set of pairwise essentially disjoint subfamilies of nonzero elements of S, where disjointness refers to measurable supports D={v≠0}. Choose representatives of each equivalence class in S once; support disjointness is independent of representatives modulo null sets. A chain under inclusion has its union as upper bound because any two members occur together at some stage, hence remain essentially disjoint. Obtain maximal family (v_α) with supports D_α. For any u∈S and finite set F of indices, the D_α are mutually disjoint up to finitely many null intersections, and hence
Σ_{α∈F} ||1_{D_α}u||₂²≤||u||₂².
It follows only countably many α have positive norm restrictions: for each integer n, the set with norm²≥1/n is finite, and their union includes all positive ones. For these active indices the series Σ 1_{D_α}u converges in L² by orthogonality and the preceding uniform bound; each term belongs S by (3), so the limit belongs S by closedness. Its restriction to D_β equals 1_{D_β}u for any β, including inactive β: multiplication by 1_{D_β} is continuous and kills summands with α≠β by pairwise essential disjointness. Thus residual w=u−Σ 1_{D_α}u∈S vanishes on every D_β. If w≠0, its measurable support would be essentially disjoint from each D_β, contradicting maximality by adjoining w. Therefore residual zero. This proves S is exactly the Hilbert sum of S_{D_α}, since each S_{D_α}⊂S and the preceding series exhausts every u∈S.

For each α the local representation identifies S_{D_α}=v_α L²(μ_α,B_α). Orthogonal projection to this block is 1_{D_α}v_α E_{μ_α}[ f/v_α | B_α ] with ratio on D_α. Orthogonal projection onto the direct sum is the orthogonal sum of these block projections (for each input at most countably active, by Bessel or the disjoint-support mass estimate). This yields the asserted scalar formula without ever taking an uncountable union of the carriers.

## 4. Universal amplification and sigma-finite specialization

Conversely, suppose P has such a block decomposition. For any Bochner L² vector function X, its restriction 1_{D_α} X/v_α is in L²(μ_α;Y). Weighting by v_α is isometric, and Bochner conditional expectation is contractive by the finite-measure simple-function Jensen proof in measure.md. Thus the projected vector on each carrier satisfies
||v_α E[X/v_α|B_α]||_{L²(μ;Y)}² ≤ ||1_{D_α} X||².
By the finite disjoint-support sum bound applied to ||X||_Y², only countably many carrier inputs have positive norm; the projected outputs have at most those countably many active supports. Their norm-squared sum is bounded by ||X||², so the series converges in Bochner L² by pairwise disjoint supports. The operator agrees with the algebraic scalar amplification on finite sums of scalar L² functions times vectors, by linearity of conditional expectation and scalar block formula. Thus its amplified norm is one as soon as P nonzero and Y nonzero. This proves the necessary-and-sufficient dichotomy for arbitrary μ.

If μ is sigma-finite, a pairwise essentially disjoint family of positive-measure supports is at most countable: cover Ω by countably many finite-measure sets; each support has positive intersection measure with some cover member, and for that member the number with intersection measure≥1/n is finite, by finite disjointness. Enumerate nonempty carriers, choose constants c_α>0 such that Σ c_α²||v_α||₂²<∞ (finite family trivial), and let v=Σ c_α v_α∈S. Its support is the measurable union of carriers modulo null sets (representatives can be made exactly disjoint by removing earlier supports). Thus v itself gives the single-weight representation by Section 2; no random-combination construction needed. Conversely a single weight is already such a direct sum.

For arbitrary index-set counting measure this theorem reduces to the previously proved disjoint rank-one block classification: on each finite-weight supported carrier the sigma-algebra yields a countable partition into equivalence classes of atoms (distinguishable by its measurable sets), so L²(μ_α,B_α) has disjoint indicator basis. One can use the earlier discrete proof directly; no new discrete priority claim.
