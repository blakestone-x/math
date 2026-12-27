# Exact cotangent attainment in every feasible pair of Gaussian base and lifted dimensions

Internally audited companion to the [exact cotangent ceiling](../Exact-Cotangent-Dimensional-Optimum/Proof.md) and [rank-one Gaussian counterexample](../Proof.md). Same source program, not a separately counted conjecture. Preserves previous exact frozen ceiling and extends attainment from scalar to all feasible dimensions. No claim of a prescribed arbitrary base matrix or nonasymptotic mixing acceleration.

**Theorem.** A stable real n-dimensional OU diffusion with nonsingular invariant Gaussian law can be a strong second-order lift by linear projection to an m-dimensional nondegenerate Gaussian reversible OU base, with m≥1, only if n≥2m. Conversely for every n≥2m≥2 there is such a lift of rank-one noise attaining the exact universal bound

    gap(Lhat)/sqrt(2 gap(L)) = cot(π/(2n)).

Hence the maximum ratio at each admissible pair (n,m) is exactly c_n=cot(π/(2n)), not merely over unspecified m. The base may be whitened standard Gaussian with its positive definite constant diffusion matrix induced by the construction. If desired scale time to make its spectral gap 1/2, but for m>1 no claim that this matrix becomes isotropic or matches an arbitrary prescribed base generator. The exact scalar case does have the fixed base of parent.

## Proof: necessity and construction of projection

After whitening invariant and projected Gaussian laws, let A be stable lifted drift, B=−A, with noise Q=B+B^T≥0. Projection U has orthonormal rows, W=range U^T dimension m. First second-order lift identity on linear f,k implies U B U^T=0. Thus B W⊂W^⊥ and invertibility B gives m≤n−m. Also QW=0 from quadratic PSD and U(B+B^T)U^T=0. This necessary dimension condition already holds for the first (non-strong) second-order identities under linear OU projection.

For existence take the extremal Cayley drift of parent, B=g(I−S)(I+S)^−1, with g>0 and S forward shift. It has all eigenvalues g>0 and is real accretive (not asserted symmetric positive definite). Q=B+B^T has rank one, positive, and the normalized invariant law γ_n. The parent provides a unit e∈ker Q with ||B e||=g/c_n, c_n=cot(π/(2n)); explicit e is normalized (I+S)y for y_j=sin(πj/n), y_n=0. Indeed unscaled ratio tan(π/(2n)). On E=ker Q, dim(n−1), define alternating bilinear form ω(x,y)=x^T B y. It is alternating since B+B^T vanishes on E. We seek W⊂E containing e, dim m, with ω|W=0.

Recall elementary finite-dimensional alternating-form geometry: the radical R={x∈E:ω(x,E)=0} has codimension equal to even rank 2r, and the quotient E/R is nondegenerate symplectic of dimension2r. Every line in a symplectic vector space is isotropic and can be extended to a Lagrangian of dimension r: if nonzero, choose partner y pairing to1, split off their nondegenerate 2-space, and recurse on its symplectic orthogonal complement selecting one vector per pair. If the original class is zero, any Lagrangian works. Taking inverse image of such a Lagrangian containing the class of e gives an isotropic subspace of E of dimension dim R+r=dim E−r≥ceil((n−1)/2)=floor(n/2), containing e. Thus for every allowed m choose an m-dimensional W inside it containing e, then let U rows be any real Euclidean orthonormal basis of W. This is constructive via ordinary bases and symplectic Gram–Schmidt (no topological existence assumptions). It satisfies Q U^T=0 and U B U^T=0.

Now M=U A A^T U^T is symmetric positive definite because A invertible and U^T isometric. Its minimum eigenvalue equals δ²=min_{||a||=1}||A^T U^T a||². On W we have B^T w=−Bw. Previous exact ceiling proof gives ||Bw||≥(g/c_n)||w|| on ker Q; equality for e∈W. Hence λ_min(M)=g²/c_n². The corresponding base is reversible OU on R^m with invariant γ_m and generator L=(1/2)(M:∇²−(M x)·∇), gap(L)=λ_min(M)/2. Lifted gap g by parent Gaussian chaos identity. This yields exact (1). All physical coordinates are Gaussian; no changes in drift/noise except choice of projection and optional common time scaling.

## Strong lift definition, multivariate domain equality

Let Z~γ_n, x=UZ and v=U A Z. They are jointly centered Gaussian with Cov(x)=I_m, Cov(v)=M, and Cov(v,x)=U A U^T=0, hence independent. Because Q U^T=0, lifted backward generator on smooth f(x) is exactly v·∇f(x); no position second derivative. Then inner product with g(x) vanishes and

    (1/2) E[Lhat(f∘U)Lhat(k∘U)] = (1/2)∫ ∇f^T M ∇k dγ_m,

the precise Dirichlet form of L. We verify strong domain as well, not only formal identities.

Orthogonally diagonalize M within base coordinates with eigenvalues μ_i>0, preserving U's orthonormality. Expand f in multivariate normalized Hermite basis h_α(x)=∏_i h_(α_i)(x_i) with multi-index α∈N_0^m. Under isometric lift f(Uz), each h_α belongs to homogeneous ambient chaos of order |α|. As in parent, ambient OU semigroup reduces every Gaussian chaos via Wick exponential generating functions; projections commute with the closed generator, and finite-degree polynomials in its domain. Exact derivative

    Lhat(h_α∘U)=Σ_{i:α_i>0} √α_i h_(α−e_i)(UZ) v_i

is in ambient chaos |α|, because each v_i linear in independent Gaussian complementary coordinates. For arbitrary α,β, use independence of v from UZ and E v_i v_j=μ_i δ_ij. Then inner product of these derivatives equals δ_{αβ} Σ_i μ_i α_i. Thus for finite Hermite sums the squared lifted generator norm is Σ_α |f_α|² Σ_i μ_i α_i. If f∘U in closed generator domain, each projected chaos component has this exact derivative and summing orthogonal squared norms implies finiteness. Conversely if this sum finite, ordinary total-degree partial sums converge in graph norm, so closedness gives f∘U in domain. This is exactly the form domain of L by its own Hermite eigenvalue expansion −L h_α=(1/2)Σ_i μ_i α_i h_α. Hence equality of full domains as required by Eberle–Lörler Definition1(ii), Eq9. The form identities extend to entire domain by graph/form continuity.

This proves sharp attainment at every allowed (n,m). E itself may contain many maximal isotropic spaces; no uniqueness of higher-dimensional projection asserted. Scalar projection line rigidity remains earlier companion. The asymptotic rate alone is optimized, not prefactor, fixed delay, or actual relaxation.

## Source/prior scope

Primary Eberle–Lörler arXiv2402.05041v3 p5 Definition1 and p15 Remark12(ii), Theorem11 nonasymptotic delay bound distinct. Earlier exact n2 and n3 Gaussian lifts credited to Eberle–Lörler Example14 and Brigati–Lörler–Wang arXiv2412.10890 Example4.2; no claim new general Gaussian lift concept or symplectic isotropic extension. Previous companion's exact upper uses real Schur and classical skew-radius norm (Grzesik–Král’–Lovász–Volec 2008.06577 latest Lemma12, Deng–Li–Shader–So 2018 Theorem2.3); all classical pieces credited there. Distinct point here is attaining same exact optimal ratio for each nontrivial base dimension through a maximal isotropic subspace of one extremal rank-one drift, with genuine strong domains. Current source and exact-title prior search as previous manuscript; no matching all-(n,m) classification located, provisional. Two independent internal mathematical/source audits passed.