# Joint normal approximation for all deterministic matrix families of independent isotropic log-concave vectors: sharp balanced dimension window (conditional upper theorem, unconditional obstruction)

Internally audited conditional theorem and unconditional obstruction, 28 December 2026. This is a distinct multivariate extension of a recent scalar theorem, not a first resolution of Jiang–Lee–Vempala Conjecture 6. It deliberately inherits the named unverified quantitative input of that recent theorem. No claim that those inputs have been independently established here.

## 1. Source and precise dependency

Jiang, Lee and Vempala, arXiv:1909.13127, Conjecture 6, ask for a dimension-free quadratic Wasserstein approximation of the scalar inner product of independent isotropic log-concave vectors by its matching Gaussian. Tianle Liu, *Stein Kernels and Normal Approximation for Log-Concave Bilinear Forms*, arXiv:2608.27657v2, https://arxiv.org/html/2608.27657v2, Theorem 5.1 and Corollary 5.2 give precisely the scalar result and its rectangular matrix extension, subject explicitly to Theorems 1.2 and 2.5 of Brayden Letwin, arXiv:2607.24164v1, https://arxiv.org/abs/2607.24164. Liu's final remark after Theorem 5.1 explicitly excludes claims about multivariate approximation. The sharp scalar centered-exponential construction is already Liu §6.3, equations (6.5)–(6.6). We credit it completely and use it as a building block for a different joint obstruction. The current unversioned Letwin record displays only v1, dated 27 July 2026. We do not independently verify this preprint; all universal log-concave upper conclusions below retain precisely Liu's hypotheses. The joint lower obstruction, Gaussian necessity and deterministic examples do not depend on it.

The exact quantitative premises can be stated as follows. For each isotropic log-concave vector Z in any finite real dimension:
(Q) for each deterministic real symmetric A, Var(ZᵀAZ)≤8 tr(A²);
(K) there is a symmetric positive-semidefinite matrix Stein kernel τ(Z) with Eτ=I such that, simultaneously for all deterministic symmetric A,

E tr(AτAτ)≤2 tr(A²),    Var tr(Aτ)≤4 tr(A²).

These are the quadratic-form estimate (2.7) and the conclusion of Liu Corollary 4.3, (4.12)–(4.14), derived from Letwin's two quoted estimates. A matrix Stein kernel means E⟨Z,F(Z)⟩=E tr(τ(Z)ᵀ DF(Z)) with the equivalent coordinate convention E[Z_a h(Z)]=Σ_b E[τ_ab(Z)∂_b h(Z)].

The primary Stein-to-Wasserstein input is Ledoux–Nourdin–Peccati, *Stein's method, logarithmic Sobolev and transport inequalities*, arXiv:1403.5855, https://arxiv.org/html/1403.5855, §§2.1,3.1: W₂(ν,γ)≤(E||T−I||_F²)^1/2 for a square-integrable Stein kernel T and standard normal reference γ. The result for singular ν follows by applying it to exp(−t)S+√(1−exp(−2t))G and passing t↓0 (its Stein kernel is I+exp(−2t)E[T(S)−I|exp(−t)S+√(1−exp(−2t))G], by independence and ordinary Gaussian integration by parts).

Live repository search for exact source IDs 1909.13127 and 2608.27657 yielded no hits; the broad “log-concave bilinear” query returned unrelated archived indexes, not this problem. Indexed specific title/author and joint-bilinear Stein searches, including AI research registries and Diderot, did not locate the following joint estimate or balanced sharp dimension statement. This is priority screening, not a proof of absence. The scalar theorem and scalar obstruction are established prior claims subject to the stated exact premises, not claimed by this note.

## 2. Main joint theorem

Let X∈R^n and Y∈R^m be independent centered isotropic vectors. Let B₁,…,B_k∈R^{n×m} satisfy tr(B_iᵀB_j)=δ_ij. Define S∈R^k by S_i=XᵀB_iY and set

R_X=Σ_i B_iB_iᵀ,      R_Y=Σ_i B_iᵀB_i,
a=tr(R_X²),           b=tr(R_Y²).

Suppose X satisfies (Q) and Y satisfies (K), with the numerical constants specified above. Then S is centered isotropic and admits a symmetric positive-semidefinite matrix Stein kernel T with

E||T(S)−I||_F²≤16 b+4 a.

Consequently W₂²(L(S),N(0,I_k))≤16 b+4 a. Whenever X and Y are both isotropic log-concave and satisfy (Q),(K), swapping their roles gives

W₂²(L(S),N(0,I_k)) ≤ min{16b+4a,16a+4b,2k} ≤ min{10(a+b),2k}.     (1)

In fact the bound without 2k is on the square-integrable Stein discrepancy. The 2k bound follows separately by independent Gaussian coupling. The matrix family may have growing k,n,m; no fixed-k limiting argument or dimension-dependent implied constant is used.

An arbitrary family with positive-definite Frobenius Gram Γ_{ij}=tr(B_iᵀB_j) reduces by replacing B_i with Σ_j(Γ^{-1/2})_{ij}B_j. Thus (1) bounds transport in the covariance-normalized metric ||Γ^{-1/2}(s−g)||. For ordinary Euclidean transport multiply the upper bound by ||Γ||op. Singular Γ reduces to any orthonormal basis of the span of the B_i and its natural linear map; no inversion on a null space is required.

### Proof

Isotropy and independence give ES_i=0 and ES_i S_j=tr(B_iᵀB_j)=δ_ij. Write τ=τ(Y), and define a random symmetric PSD k×k matrix Q by Q_ij=XᵀB_i τ B_jᵀX. Positivity follows as cᵀQc=(Σ_i c_i B_iᵀX)ᵀτ(Σ_j c_j B_jᵀX)≥0. Conditional on X=x, apply the coordinate integration-by-parts identity for Y to a smooth scalar h on R^k:
E[S_i h(S)|X=x]=Σ_j E[Q_ij ∂_j h(S)|X=x].
To justify a possibly noncompact test y↦h((xᵀB_j y)_j), use radial cutoffs and take the limit for each fixed x. Bounded h and first derivatives together with the integrability of Y and τ suffice. After integrating over x the products on the left and right are integrable, by finite covariance and Eτ=I or E||τ||_F²≤2m with E|X|²<∞. This proves that T(S)=E[Q|S] is a Stein kernel. It remains symmetric PSD. Its square integrability also follows from the following variance calculation.

For each i,j put C_ij=(B_iτB_jᵀ+B_jτB_iᵀ)/2. Then Q_ij=XᵀC_ijX, and, conditionally on Y, (Q) gives Var_X(Q_ij|Y)≤8||C_ij||_F²≤8||B_iτB_jᵀ||_F². Summing over all ordered i,j and using the trace identity,

Σ_ij ||B_iτB_jᵀ||_F²
= Σ_ij tr(B_iᵀB_i τ B_jᵀB_j τ)
= tr(R_Y τ R_Y τ).

Hence the summed expected conditional variance is ≤16 tr(R_Y²)=16b by (K). For the conditional means E_X Q_ij=tr(A_ij τ), where A_ij=(B_jᵀB_i+B_iᵀB_j)/2. Using (K) again, their summed variance is at most

4Σ_ij ||A_ij||_F² ≤ 4Σ_ij ||B_jᵀB_i||_F² = 4 tr(R_X²)=4a.

Their expectations are δ_ij. Total variance and conditional Jensen therefore give E||T−I||_F²≤E||Q−I||_F²≤16b+4a. Apply the prior multivariate transport inequality. Interchanging X,Y gives the second kernel and second bound. This completes the proof.

The argument also works for non-log-concave laws having the displayed inputs, with arbitrary constants: if the (Q) constant is q, the two (K) constants are e and v, the first bound is q e b+v a. For two standard Gaussian factors q=2,e=1,v=0, so the argument unconditionally yields W₂²≤2 min(a,b). For one Gaussian factor, taking its deterministic τ=I yields the unconditional bound q tr(R_Y²) whenever the other has (Q) with constant q.

## 3. Fixed output dimension: exact universal CLT criterion

Assume (Q),(K) as above. For any sequence of Frobenius-orthonormal families with fixed k and varying input dimensions, convergence W₂(S,N(0,I_k))→0 for all choices of independent isotropic log-concave factors is equivalent to

max_{1≤i≤k} tr((B_iᵀB_i)²) → 0.       (2)

Precisely, sufficiency is conditional on (Q),(K), while necessity is unconditional, already for independent standard Gaussian inputs. Because tr(B_iᵀB_i)=1, the reciprocal of the quantity in (2) is precisely Liu's scalar spectral participation ratio.

For sufficiency, by the triangle inequality in Frobenius norm,

a^1/2 ≤ Σ_i ||B_iB_iᵀ||_F,      b^1/2 ≤ Σ_i ||B_iᵀB_i||_F.

The two right-hand sides coincide and tend to 0 by fixed k and (2). Apply (1).

For necessity let X,Y be independent standard Gaussians. Orthogonal invariance and singular-value decomposition give S_i distributed as Σ_j s_j G_jH_j with independent standard normal G_j,H_j and Σ_j s_j²=1. Its fourth moment is exactly 3+6Σ_j s_j⁴. The eighth moments are uniformly bounded: conditional on G_j the sum is Gaussian of variance V=Σ_j s_j²G_j²; E S_i⁸=105 E V⁴≤105Σ_j s_j² E G_j⁸=105² by Jensen. Thus convergence in law of the ith coordinate to a standard Gaussian implies convergence of its fourth moment by uniform integrability, and forces Σ_j s_j⁴→0. For fixed k, failure of (2) has a subsequence of a fixed index failing this condition. This proves the stated equivalence.

The necessary condition should not be extrapolated for growing k as a sufficient one: scalar diffuseness can coexist with joint failure, even under perfect balanced row and column energies, as follows.

## 4. Sharp balanced dimension threshold, even for individually near-maximal participation

Suppose n=m=N and the orthonormal family is perfectly balanced:

R_X=R_Y=(k/N)I_N.                 (3)

Then a=b=k²/N and the upper bound is W₂²≤20k²/N (under the exact named hypotheses). The rate cannot generally be improved even if every matrix B_i has participation ratio ≥N/2 (and exactly N along Hadamard orders). More generally, for every integer 1≤k≤N there is an orthonormal family with every B_i having participation ratio at least N/4 whose two aggregate matrices have Frobenius-square trace between k²/N and 2k²/N, and independent product centered-exponential log-concave factors for which

W₂²(L(S),N(0,I_k)) ≥ c k²/N                (4)

with a universal c>0. In particular, within the scale a+b=O(k²/N), the worst-case universal joint Gaussian approximation vanishes if and only if k=o(√N), conditional on the upper hypotheses and unconditionally necessary. This formulation concerns the worst case of orthonormal families and laws, not every individual family. Exact perfect balance and the lower bound are attained simultaneously whenever k divides N. No claim of necessity for every balanced family is made.

Proof: first N=kr. Partition input coordinates into k disjoint blocks of size r. Let D_a be diagonal with 1/√r on block a and 0 outside. These D_a form a Frobenius-orthonormal family, and Σ_a D_a²=I_N/r. For X_j=E_j−1 and Y_j=F_j−1, where all E_j,F_j are independent Exp(1), define Z_a=XᵀD_aY. The Z_a are independent, centered and variance one. They have moments E Z_a³=4/√r and E Z_a⁴=3+78/r, exactly Liu (6.5).

For any coupling of Z_a and standard G, Cauchy–Schwarz after factoring the difference of cubes gives

4/√r ≤ (E|Z_a−G|²)^1/2 (3[E Z_a⁴+√(E Z_a⁴ E G⁴)+E G⁴])^1/2.

The second factor is uniformly bounded (E Z_a⁴≤81). Thus marginal W₂²≥c/r, and any joint coupling of (Z_a)_a and standard k-dimensional Gaussian has total squared cost at least Σ_a c/r=ck/r. This lower bound is unconditional. Because coordinates of both marginal laws are independent, the product of optimal one-dimensional couplings also gives exactly the sum of their optimal marginal costs, although only the lower inequality is needed.

Now let U be any real orthogonal k×k matrix with max|U_ia|≤√(2/k); a real discrete cosine transform provides one for every k. Explicitly, for j=0,…,k−1 and a=0,…,k−1, take U_0a=1/√k and U_ja=√(2/k) cos(π j(a+1/2)/k) for j≥1. Orthogonality follows by summing cosines in the product-to-sum identity (geometric series yields zero sums for integer j between 1 and 2k−1). For k=1 the constant row alone is used. Put B_i=Σ_a U_ia D_a. Orthogonality of U preserves Frobenius orthonormality and Σ_i B_i²=Σ_a D_a²=I_N/r, so (3) holds exactly. Each B_i has singular squares U_ia²/r repeated r times per a. Hence tr((B_iᵀB_i)²)=Σ_a U_ia⁴/r≤2/(kr)=2/N and its spectral participation is at least N/2. For Hadamard matrices normalized by √k all entries have square 1/k and equality participation N follows. The output vector S=UZ, and orthogonal invariance of Gaussian law and Euclidean squared cost gives W₂²(S,γ_k)=W₂²(Z,γ_k)≥ck/r=ck²/N. This demonstrates a genuine joint obstruction despite every scalar coordinate having essentially maximal effective rank.

For arbitrary N≥k put r=floor(N/k)≥1 and use the same construction on the first kr coordinates, padding N−kr unused coordinates with zeros. Then kr≥N/2, the aggregate traces equal k/r∈[k²/N,2k²/N], each participation ≥kr/2≥N/4, and the lower bound ck/r≥ck²/N. Product exponential factors may be used on all N coordinates. This covers every output-size regime 1≤k≤N with the claimed balanced-energy order. For k>N an exactly isotropic orthonormal matrix family could exist in principle up to k=N², but is outside the matched-obstruction statement; the universal bound (1) still applies.

## 5. Scope and implications

The matrix-family estimate controls the summed error across all coordinates, rather than an average or a finite collection of scalar projections. In particular the worst regime in §4 is not detected by applying the scalar estimate coordinate-by-coordinate: every displayed scalar direction alone has effective rank of order N, yet the common rotated joint law has Wasserstein-square cost of order k²/N. The example does not assert that every linear combination in the span has participation of order N; undoing the output rotation yields the block directions.

The scalar Jiang–Lee–Vempala conjecture is Liu's prior conditional corollary; we neither settle its quantitative inputs nor imply an unconditional arbitrary-isotropic-log-concave joint estimate. No total variation or entropy theorem is claimed. This candidate supplies a finite, all-dimension deterministic matrix-family Stein calculation, the matching unconditional joint obstruction, and the exact fixed-output criterion under the named premises.
