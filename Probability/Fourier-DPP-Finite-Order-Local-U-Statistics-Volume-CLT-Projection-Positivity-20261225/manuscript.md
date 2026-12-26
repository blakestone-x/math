# All finite-order local U-statistics of stationary Fourier determinantal processes: volume CLT without correlation decay and complete projection nondegeneracy

Release note: audit status and provenance updated from exact original SHA-256 d5036d1600f854e4ada621ce8dca67fb5087dd8a79afd38a7bac46aa1c09e3a2; mathematical argument unchanged. Two independent receipts accompany this proof.

**Additional prior:** Biscio–Lavancier arXiv:1507.06506 Proposition 4.2 already gives finite-order local functional CLT for Brillinger-mixing stationary DPPs with real symmetric kernels and regular windows conditional on limiting variance. Their Theorem 3.2 asserts the needed mixing under the broader L² kernel assumptions; a separately audited candidate counterexample shows that this mixing step cannot be used generally. Poinas–Delyon–Lavancier arXiv:1705.02276 Theorem 4.4 proves related local-score CLTs under spatial correlation decay and positive volume variance. We do not claim first general CLT or first all-order result over those overlapping classes; distinct scope is direct frequency spanning-tree proof without decay or absolute cumulant assumptions, arbitrary bounded Borel windows, complex/asymmetric spectra and higher-order projection positivity. See independent prior delta.

Reviewed mathematical research, 25 December 2026. Two independent internal mathematical audits passed. For stationary determinantal point processes on R^d with convolution kernel whose spectral occupation is any measurable function between zero and one of finite integral, we prove a volume-scaled Gaussian limit for every bounded, real, translation-invariant symmetric finite-range U-statistic, in arbitrary finite order, including arbitrary finite mixtures of orders and arbitrary bounded Borel growing observation windows. No rapid decay of the real-space kernel, integrability beyond its automatic L² property, spectral boundary regularity or mixing-rate assumption is imposed. For the projection subfamily (spectral occupation equal to an indicator of any positive finite-measure set), we additionally prove a complete strictly positive bulk variance classification: every nontrivial higher-order local kernel gives strictly positive variance per unit volume, with no cancellation between finitely many different orders, and the only smaller-order case is a multiple of the original point count and higher-order null kernels.

This extends the prior result of Frommer–Hanke [1, arXiv:2607.00587, Theorem 4.2] for positive bulk variance of nonzero even L¹∩L² **second-order** statistics of Fourier projection DPPs with a symmetric spectral set of unit measure. Their second-order variance theorem is credited fully, including its more general non-finite-range pair weights; we do not claim novelty there. Our new candidate scope is all higher finite orders, sums across orders, possibly asymmetric and arbitrary finite-measure spectral sets, and an unconditional volume CLT using a frequency-space spanning-tree estimate under no real-space decay hypothesis. The established nonlinear geometric-score CLTs of Błaszczyszyn–Yogeshwaran–Yukich [2] require fast decay and a variance lower bound; related classical DPP linear-statistic CLTs and connected-cumulant graph expansions (Soshnikov and Feng–Götze–Yao) are prior. We derive the relevant graph cancellation explicitly and do not claim first determinant cumulant expansion. The companion Ginibre result (SHA-256 7e6493777d2d68b31b5a2d22dace35dcbc85a83811a72dfbe70883730f957827) uses the same top-excitation mechanism but a different holomorphic derivative obstruction and pertains to a magnetic, non-convolution kernel. Both models are covered by separate proofs, not by incorrectly identifying the standard Ginibre kernel with a convolution projection.

This is an internally proposed mathematical theorem pending two independent fresh audits, direct source/priority screening where available, and external scrutiny. No machine formalization, external acceptance, all stabilizing-score CLT, or complete general nonprojection nondegeneracy assertion is made.

## 1. Model and statements

Use the unitary Fourier transform convention

    f̂(ξ)=(2π)^(−d/2)∫ e^(−i ξ·x) f(x) dx.

Let d≥1, and let ν:R^d→[0,1] be measurable with 0<∫ν<∞. Set

    K(x−y)=(2π)^(−d)∫ e^(i ξ·(x−y)) ν(ξ) dξ,
    λ=K(0)=(2π)^(−d)∫ν.

The convolution operator is a positive contraction locally of trace class (its local restriction factors through the Hilbert–Schmidt kernel (2π)^(−d/2)1_B(x)√ν(ξ)e^(i ξ·x) for every bounded B). Therefore its determinantal point process Π is well-defined, simple and stationary, with factorial densities

    ρ_m(x_1,…,x_m)=det(K(x_a−x_b))_(a,b=1)^m.

The kernel is Hermitian even when ν is not symmetric; 0≤ρ_m≤λ^m by Gram/Hadamard, |K|≤λ, and ∫|K|²=(2π)^(−d)∫ν²≤λ by Plancherel. These are the only real-space estimates required. In the projection case ν=1_Ω for an arbitrary measurable Ω⊂R^d with 0<|Ω|<∞, so ∫|K|²=λ. Ω may be unbounded, disconnected, asymmetric or without interior.

For j≥1 let H_j:(R^d)^j→R be bounded, Borel, symmetric, and translation invariant, of finite range: there exists R_j<∞ such that H_j=0 if max_(2≤a≤j)|x_a−x_1|>R_j. Thus for j≥2 its relative kernel G_j(u_2,…,u_j)=H_j(0,u_2,…,u_j) vanishes outside a compact product of balls. H_1 is a constant. Let a finite score sum contain orders 1≤j≤k, with absent orders zero. For a bounded Borel V define

    Y_j(V)=Σ_(x_1∈Π∩V, x_2,…,x_j∈Π, all distinct) H_j(x_1,…,x_j),
    Z_j(V)=Σ_(x_1,…,x_j∈Π∩V, all distinct) H_j(x_1,…,x_j).

The anchored ordered version Y only requires its first point in V; the inside-window ordered version Z requires all. For j=1 both equal H_1 times the point count. Let Y(V), Z(V), or any mixture T(V) be the sum across j selecting either convention per order.

**Theorem A (bulk covariance for every occupation).** For every bounded Borel W of positive volume, L→∞, the limit

    L^(−d) Var[T(LW)] = v_ν(H_1,…,H_k)|W| + o(1)

exists and is finite, with nonnegative coefficient independent of W and choices of conventions. Normalized covariance for any pair of finite score sums is given by the polarization of v_ν, with the same convention independence. Both same- and different-order kernels may have either sign.

**Theorem B (complete projection nondegeneracy).** If ν=1_Ω as above, v_ν(H_1,…,H_k)>0 if and only if at least one G_j, j≥2, is nonzero as a Lebesgue-a.e. class. If all are a.e.-zero, only the first-order count remains, and v_ν=0. In particular every nontrivial finite-range interaction energy of an arbitrary positive finite order at least two, and every finite local linear combination not trivial in all higher orders, has strictly positive volume variance on every such Fourier projection DPP.

**Theorem C (unconditional volume CLT under arbitrary occupation).** In the full occupation setting of Theorem A, for every bounded Borel W of positive volume, the centered T(LW)/L^(d/2) (centering the statistic, not the window) converges in distribution to N(0,v_ν|W|). The zero-coefficient case means convergence to 0 in L². Joint convergence for any finite collection of score sums is Gaussian, with covariance obtained by polarization. In the projection case the limiting covariance matrix is positive definite exactly when the tuples of higher-order relative kernels in the collection are real-linearly independent modulo a.e. equality. The proof first establishes all moment convergence for smooth anchors; for nonsmooth windows we assert distribution convergence, not all-moment convergence.

The theorem does not claim a strict classification of v_ν for nonprojections, nor CLTs at smaller hyperuniform scales when v_ν=0. It concerns local U-statistics of **fixed** finite order and fixed finite range, not kernels whose range grows with L.

## 2. Absolute bulk covariance bound using only K∈L²

For two disjoint ordered tuples u=(0,u_2,…,u_j) and t+v=(t,t+v_2,…,t+v_l), consider

    D(u,v,t)=ρ_(j+l)(u,t+v)−ρ_j(u)ρ_l(v).

In the determinant permutation expansion the block-preserving terms are exactly the product determinant and cancel. Every remaining permutation has at least one entry from a first-block row to a second-block column and at least one from a second-block row to a first-block column: since a permutation is bijective, leaving one block forces entering it elsewhere. The two designated cross factors of each term have the form K(t+a) or K(−t+b) with fixed relative displacements; all other entries are bounded by λ in modulus. Since K is Hermitian, |K(−x)|=|K(x)|. Cauchy–Schwarz gives

    ∫ |K(t+a) K(−t+b)|dt ≤ ||K||²₂.

Therefore, uniformly in all relative tuples,

    ∫ |D(u,v,t)|dt ≤ (j+l)! λ^(j+l−2) ||K||²₂.               (1)

This simple estimate also holds when j=1 or l=1, and requires no positive block determinant, no real-valued kernel and no decay rate.

Now expand the product of two statistics as a finite sum over partial bijections identifying labels of the two ordered tuples (distinct within each tuple). For no shared labels, subtracting the product of expectations changes their joint density to D, since collision diagonals have Lebesgue measure zero. Anchor the first tuple at x, second at x+t and use the relative variables u,v as above. The kernels restrict u,v to bounded sets. Window constraints integrate over x to the volume of a finite intersection ∩_i(V−b_i), bounded by |V|. Thus (1) gives absolute integrable domination of the remaining variables after normalization.

If there is at least one shared label, choose a shared vertex as reference; the other relative positions lie within a fixed sum of the two interaction ranges. Their bounded supports, bounded correlation density and bounded score weights give absolute integrable domination. Anchor constraints again produce finite-translate intersection volume. For V=LW, at any fixed choices of displacement vectors b_i,

    |∩_i (V−b_i)|/L^d → |W|,

by L¹ translation continuity of 1_W and a finite sum bound on symmetric differences. Dominated convergence proves the covariance coefficient for each pair of orders. Taking finite sums gives Theorem A and the polarization claim. It also shows that changing a relative kernel on a Lebesgue-null set does not matter: integrating absolute values via the factorial moment identity and bounded density gives a.s. zero difference in every bounded window.

### Smooth weighted anchors; estimates for approximation

For a bounded compactly supported real function f on R^d, define the smooth-or-measurable-anchor statistic

    S_L(f)=Σ_(j≤k) Σ_(x_1,…,x_j∈Π, distinct) f(x_1/L) H_j(x_1,…,x_j).

The pair covariance expansion just given applies to the same statistic with anchor weights f(x/L), g(x/L). Integrating over x now involves, at fixed offsets, products f((x+b)/L)g((x+c)/L), with absolute integral bounded by L^d ||f||₂||g||₂ by Cauchy–Schwarz. All other variables have exactly the bounds above. In particular for some C depending only on the kernels and ν,

    Var[S_L(f)−S_L(g)] ≤ C L^d ||f−g||₂².                   (2)

For any fixed offsets b,c, the anchor product divided by L^d converges to ∫fg by L² translation continuity. Consequently

    L^(−d)Cov(S_L(f),S_L(g)) → v_ν ∫ fg                      (3)

for the same fixed score sum. Cross-score sums have the polarized coefficients. These statements apply to any bounded compactly supported f,g.

Finally, changing the inside-window convention to the anchored one has centered variance o(L^d), even for arbitrary bounded measurable W. Indeed, for each j the difference is weighted by

    1_V(x_1)[1−∏_(a=2)^j 1_V(x_a)] H_j(x_1,…,x_j).

Expand its variance and all cross terms among differences with the same partial-bijection classification. For each fixed set of relative offsets, the two anchor/window factors, after integration and normalization L^(−d), tend to zero: the factor forcing some neighbor outside V is bounded in absolute value by a finite sum of products 1_W(y)·|1_W(y+b/L)−1_W(y)| after shifting the anchor y; each integral tends to zero by L¹ translation continuity. The other tuple's factor has modulus at most one. Uniform absolute domination is as in (1) and the shared-label bounds. Dominated convergence gives Var difference/L^d→0. For mixtures of orders, use the finite sum or Cauchy–Schwarz. Centered indicator-statistic limits thus need only be proved for anchored versions.

## 3. Frequency tree estimate for arbitrary-order connected cumulant diagrams

We prove for every fixed integer m≥2 and real f∈C_c^∞(R^d),

    |cum_m(S_L(f))| ≤ C_(m,f,H,ν) L^d,       L≥1.            (4)

All moments exist since for each L a bounded enlarged observation set contains every contributing tuple label, the scores are bounded kernel functions, and factorial moment densities satisfy the λ^m bound. We use the ordinary joint cumulant formula as a finite sum over partitions of factors, and the determinant expansion at each factorial density. No interchange of infinite moment expansions is involved.

### Exact diagram cancellation

It is enough to prove the same bound for a mixed cumulant of m individual orders j_1,…,j_m, by multilinearity and finite summation. Regard their ordered tuple labels as a disjoint formal set V₀={(i,a): 1≤i≤m, 1≤a≤j_i}. A product moment expansion partitions these labels into equality classes identifying coincidences of sampled points, never identifying two labels of the same tuple. Denote such a label partition by π. Each equality class is one distinct point variable, with no ordering multiplicity: every ordered tuple has fixed labels, and each realized tuple collection has exactly one such identification pattern.

For a block B of factors in the cumulant moment-partition, its expectation expands over π restricted to B, and the corresponding determinant density expands over a permutation of its equality classes. A term in the product of moments over all blocks of a factor partition τ is thus equivalently a global label partition π whose classes are each confined to a block of τ, and a global permutation σ of the point classes which preserves the blocks. Each such term has the same integral and determinant sign irrespective of which compatible τ produced it. Variables in separate block integrals can be treated as distinct integration coordinates on the full product; equality diagonals have Lebesgue measure zero, so this does not change the value.

Define a partition θ of the m statistic factors by the connected components of the following graph. First connect two factors if they share a point class in π. Then connect any two factors having point classes that are linked by an edge of permutation σ (including all factors using a shared class). A factor partition τ is compatible with this diagram exactly when it is coarser than θ: the first restriction forces identified labels into the same block, and the second forces σ to preserve the blocks. Hence the total coefficient of this diagram in the cumulant is its sign times

    Σ_(τ coarser than θ) (−1)^(|τ|−1)(|τ|−1)!.

If θ has b blocks this sum is Σ_{r=1}^b S(b,r)(−1)^(r−1)(r−1)!, with Stirling numbers S. It equals 1 for b=1 and 0 for b≥2 (for example it is the nth cumulant of the constant random variable 1, from log e^t=t). Thus only diagrams with a connected factor graph survive. This proves the exact cancellation without using any approximation or decay. It is the standard connected-diagram principle applied here to both label identifications and determinant permutations.

### Relative clusters and Fourier representation

Fix a connected surviving (π,σ) diagram. Collapse factors connected by label identifications alone into c components, called clusters. Within each such cluster all its point classes lie within a bounded deterministic distance of a chosen representative x_a (a=1,…,c). Indeed the support of each finite-range kernel bounds distances within each tuple, and a path of at most m shared-point links yields a bound of order m times maximum range. In every contributing term, hence, for each cluster write its labels as x_a+u_i with the representative offset zero, using the other positions as relative offsets u, constrained to bounded sets. This change of coordinates has Jacobian one. The product of local score kernels depends only on u, by joint translation invariance of each tuple, and is bounded. The anchor cutoffs of all factors within cluster a combine to

    F_(a,L)(x)=∏_(factors i in cluster a) f((x+b_i)/L)

for certain fixed offsets b_i from u. Each cluster contains at least one factor. All these functions are smooth compactly supported. For fixed m,f their Fourier L¹ norms are uniformly bounded, independently of L and offsets: each shifted dilation has Fourier L¹ norm constant in scale and translation (for example (2π) unitary convention gives f_L̂(ξ)=L^d e^(i ξ·b) f̂(Lξ)); multiplying at most m such factors corresponds to convolution with fixed Fourier-normalization constants. Their Fourier supremum norms are O(L^d) uniformly as well: bound one factor in L¹ by L^d||f||₁ and all others in L∞ by ||f||∞, then use the Fourier L¹-to-L∞ inequality.

The permutation determinant term is a product of factors K(z_i−z_(σ(i))) over all point classes. Write each using its spectral integral with a separate frequency variable ξ_e for that directed permutation edge e. Edges internal to a cluster contribute phases depending only on relative offsets. Every crossing edge contributes a factor e^(i ξ_e·(x_a−x_b)), with remaining relative phase also of modulus one. Because ν∈L¹, each edge spectral variable has integrable weight (2π)^(−d)ν(ξ_e). For fixed L and bounded u, the anchor integration has finite absolute integral by compact supports, so this Fourier expansion and Fubini are legitimate even before estimating the final expression.

After integration over all c anchor variables x_a, the integrand contains (up to fixed powers of 2π) the product

    ∏_(a=1)^c F̂_(a,L)(p_a),

where p_a is the signed incidence sum of the crossing-edge frequencies at cluster a (the sign may reverse due to Fourier convention, which does not affect norms). The sum over a of p_a is zero. All other factors consist of bounded local kernel products and unit-modulus relative phases.

The underlying undirected graph of crossing permutation edges on these c clusters is connected: the original surviving factor graph is connected, and shared-label edges were exactly what was collapsed. If c=1 no such edges are needed. Choose any undirected spanning tree formed by c−1 of these directed crossing edges, with their given orientations. Freeze all other edge-frequency variables. Delete one cluster row (the root) from the vertex-edge incidence matrix of this tree; the square matrix of the remaining c−1 rows and c−1 columns is invertible with determinant ±1. This elementary fact follows, for example, by removing a nonroot leaf and expanding its row; for d frequency coordinates the absolute Jacobian is still one. Consequently the c−1 tree frequency variables map bijectively by an affine map of absolute Jacobian one to the c−1 nonroot momenta p_a, with the root momentum determined by their sum (and fixed edge frequencies). The fixed non-tree contributions just translate the map.

Since 0≤ν≤1, discard the ν factors on the c−1 tree edges and extend integration there to all R^{d(c−1)} when bounding the absolute integrand. Bound the root F̂ by its supremum norm O(L^d), then integrate the other c−1 factors by their uniform Fourier L¹ norms in the affine momentum coordinates. The resulting bound is O(L^d), independent of the relative offsets and frozen variables. All other edge frequencies are integrated against ν, with total mass ∫ν<∞ per variable; no boundedness of the support of ν is needed. This gives O(L^d) for the whole frequency integral. When c=1 the same argument simply uses a single Fourier supremum norm and ∫ν per edge. The bounded relative-variable integration has finite volume independent of L; multiplying by bounded score weights retains the O(L^d) estimate.

There are only finitely many connected diagrams for fixed orders j_1,…,j_m. Summing the estimates proves (4). Importantly, this is a frequency-space tree estimate, not a claim that arbitrary connected real-space absolute kernel diagrams are integrable when K∉L¹.

## 4. Gaussian convergence

For smooth f, center S_L(f) and divide by L^(d/2). Its variance converges to v_ν∫f² by (3). For every cumulant of order m≥3, (4) gives the bound O(L^{d(1−m/2)})→0. Its mean is zero. The moment-cumulant relation then gives convergence of every fixed integer moment to that of the centered Gaussian with the limiting variance (including all higher absolute moments needed for tightness via even moments). The Gaussian is moment-determinate, so this implies distribution convergence by the method of moments; if variance coefficient is zero, L² convergence suffices directly.

To pass to a bounded Borel W, take real f_n∈C_c^∞ with ||f_n−1_W||₂→0. The centered anchor-statistic difference normalized by L^(d/2) has variance bounded uniformly in L by C||f_n−1_W||₂² by (2). Therefore its effect on the characteristic function at any fixed argument is bounded by the square root of this quantity times the absolute argument. For each n the smooth result gives a Gaussian limit of variance v_ν∫f_n², tending to v_ν|W|. Let first L→∞ and then n→∞ in the characteristic-function comparison to obtain the claimed limit for anchored indicator statistics. Section 2 shows that centered differences to any inside-window mixture are negligible in L²; this transfers the distribution limit. Finite vectors follow by Cramér–Wold using arbitrary real combinations, which are again finite sums of the same class. This proves Theorem C apart from its projection matrix nullspace, established next. No fast-decay theorem is used in this step.

## 5. Projection case: top-order finite-rank excitation inequality

Now let ν=1_Ω with Ω merely measurable of positive finite volume. On Hspace=L²(R^d) let P_Ω be the orthogonal projection onto the functions with Fourier transforms supported in Ω, and Q=I−P_Ω. Its kernel is the convolution K above. Choose an orthonormal basis {φ_n} of this range. Each has a continuous representative since its Fourier transform lies in L²(Ω)⊂L¹(Ω); Bessel's inequality applied to the Fourier evaluation vector (2π)^(−d/2)e^(−iξ·x)1_Ω(ξ) gives Σ_{n≤N}|φ_n(x)|²≤λ and, by Parseval, the finite projection kernels Σ_{n≤N}φ_n(x)overline(φ_n(y)) converge pointwise to K(x−y). Their factorial densities thus converge pointwise and are bounded by λ^m uniformly in N.

For a bounded symmetric real multiplier w_j on (R^d)^j of bounded support, define its unordered j-tuple statistic T_(w_j) and multiplication operator M_(w_j) on the antisymmetric j-particle space. Let P^(k)=P_Ω^(⊗k) and Q^(k)=Q^(⊗k), restricted to the antisymmetric k-particle space. The top-order excitation inequality is

    Var[Σ_(j≤k) T_(w_j)(Π)] ≥ ||Q^(k) M_(w_k) P^(k)||_HS².  (5)

We reproduce the required finite-rank proof (as in the preceding Ginibre all-order companion). On the finite projection onto φ_1,…,φ_N the N-particle ordered density is the squared magnitude of the normalized Slater determinant Ψ_N. For each k-subset I of the occupied modes and a k-subset A of an orthonormal basis of the true complement QHspace, form the target normalized Slater determinant replacing precisely those k occupied modes by the k complement vectors. Targets are mutually orthonormal and orthogonal to Ψ_N. The matrix element of the sum of k-body multipliers against this target is, up to sign, the two-k-wedge matrix element ⟨q_A^∧, M_(w_k) φ_I^∧⟩. To see the coefficient exactly, by simultaneous permutation and antisymmetry each coordinate-subset multiplier has the same matrix element on the first k positions. Their number is binom(N,k). Laplace expansion of each normalized determinant separating the first k coordinates gives normalized k-wedge times spectator (N−k)-wedge with coefficient binom(N,k)^(−1/2). Orthogonality of spectator wedges leaves precisely the common set of retained occupied vectors, so a single term survives and the two coefficients cancel the binomial factor. For every multiplier of order j<k, there would need to be N−j>N−k identical spectator modes, impossible because only N−k occupied vectors are common and the remaining target vectors are orthogonal to all occupied modes. Thus every lower-order matrix element to these targets is zero.

Bessel's inequality applied to the centered summed multiplication statistic times Ψ_N gives a variance lower bound by Σ_{I⊂[N], |I|=k} Σ_{A, |A|=k}|⟨q_A^∧, M_(w_k) φ_I^∧⟩|². For fixed bounded support multipliers the finite projection variances converge to the infinite DPP variance by the pointwise factorial density convergence and uniform λ^m bound (only up to 2k labels in bounded sets). The right side increases to the squared Hilbert–Schmidt norm in (5) by the complete wedge bases. This proves (5) and finiteness of the norm. This elementary finite Slater matrix element rule is prior; its use as a highest-order noncancellable contribution is the same strategy as in the Ginibre companion.

For the anchored order-j score use w_j=(j−1)!Σ_a 1_V(x_a)H_j(x_1,…,x_j); for the inside-window score use w_j=j!∏_a1_V(x_a)H_j. Counting unordered tuples reproduces exactly Y_j or Z_j, and these multipliers are bounded with bounded support for bounded V and finite-range kernels. Thus (5) applies to every mixed observation sum, with its highest order.

## 6. Nonvanishing of a highest-order excitation via relative Fourier analyticity

Fix k≥2 and a nonzero relative kernel G_k. Choose k disjoint measurable bounded subsets E_i of Ω of positive measure, which exist since Ω has positive finite Lebesgue measure and its intersection with some bounded ball has positive measure. Let φ_i be orthonormal band-limited functions whose unitary Fourier transforms are the normalized indicators 1_(E_i)/√|E_i|, and put Ψ=φ_1∧⋯∧φ_k. This is a unit vector in the occupied k-wedge range. Since each φ_i has bounded frequency support and integrable Fourier transform, it is real analytic in x (it extends to an entire function of complexified coordinates by integration against a compact-supported density). The normalized determinant Ψ is then a real-analytic function of the kd real coordinates, not identically zero since its L² norm equals 1. Its zero set has Lebesgue measure zero: a nontrivial real-analytic function on connected Euclidean space has a null zero set (apply the statement to either nonzero real or imaginary part; it follows inductively by slicing, or by the finite-order derivative characterization of zeros). Thus multiplying by nonzero H_k cannot vanish a.e., as H_k has a positive-measure set of nonzero relative configurations times all anchors.

We claim

    a_H := ||Q^(k)(H_k Ψ)||₂>0.                              (6)

Indeed assume it vanishes. Then F=H_kΨ, antisymmetric and in L², has Fourier transform vanishing almost everywhere on (Ω^c)^k, since Q^(⊗k) in full frequency space multiplies by ∏_a1_(Ω^c)(ξ_a).

Change position coordinates to x=x_1 and u_i=x_i−x_1, i=2,…,k, so that F becomes Ψ(x,x+u_2,…,x+u_k)G_k(u). This is L² under a unit-Jacobian map and supported in a fixed compact set of relative variables u. Apply the unitary partial Fourier transform in x, denoting the result by F̃(p,u). For almost every p it belongs to L² in u and has the same compact relative support, hence belongs to L¹ in u. Its ordinary Fourier transform in u is then a continuous real-analytic function of q=(q_2,…,q_k) (indeed entire), since u is compactly supported. It coincides almost everywhere with the original full tensor Fourier transform at

    ξ_1=p−Σ_(i=2)^k q_i,   ξ_i=q_i (i≥2).

This is the dual coordinate transformation obtained by writing Σ ξ_a·x_a = (Σξ_a)·x + Σ_(i≥2)ξ_i·u_i, also unit Jacobian. All L² equalities hold by Fourier unitarity; the partial transform preserves support in u, as can be seen by multiplication by its support indicator commuting with the x transform.

For almost every such p, the entire relative Fourier function therefore vanishes almost everywhere on the set

    B_p={q: q_i∉Ω for every i≥2, and p−Σ_(i≥2)q_i∉Ω}.

This set has positive (d(k−1))-dimensional Lebesgue measure for every p, even if Ω is unbounded or has complicated boundary. To prove this, take independent q_i uniformly in a large cube C of volume |C|>k|Ω|. For each i, the probability q_i∈Ω is at most |Ω|/|C|. The sum of the k−1 independent uniforms has a density bounded by 1/|C|, since convolution with any probability density cannot increase the supremum norm (also valid for k−1=1). Hence the probability p−Σq_i∈Ω is at most |Ω|/|C|. By the union bound the probability all k momenta lie outside Ω is at least 1−k|Ω|/|C|>0. This is exactly positivity of Lebesgue measure of B_p intersected with C^(k−1).

A nontrivial real-analytic function in q cannot vanish almost everywhere on a positive-measure set. Therefore the relative Fourier function is identically zero for almost every p. It follows by Fourier uniqueness/unitarity twice that F=0 a.e. in all position coordinates. But Ψ is real-analytic nontrivial and has a null zero set, so H_k must vanish a.e., which is equivalent by Fubini and translation invariance to G_k vanishing a.e. This contradicts its choice. We have proved (6). Crucially, neither Ω having interior nor boundedness of Ω itself was required; the finite measure and compact relative support are the decisive features here.

## 7. A continuum of translates forces positive bulk density

Let T_t be the ordinary unitary translation f(x)↦ f(x−t), which commutes with the Fourier projections P_Ω and Q. Let Ψ_t=T_t^(⊗k)Ψ. We show that these unit vectors form a uniformly Bessel family for Lebesgue integration over t. In the full k-particle frequency coordinates write p=Σξ_a and q_i=ξ_i for i≥2, and set

    m_Ψ(p)=∫ |Ψ̂(p−Σ q_i,q_2,…,q_k)|² dq.

The Fourier transform of Ψ is the normalized antisymmetric determinant of the individual Fourier functions, each bounded and supported in the fixed bounded union E of the E_i. Therefore Ψ̂ is uniformly bounded, supported on E^k, and m_Ψ is uniformly bounded by its squared supremum times |E|^(k−1). Write C_Ψ=||m_Ψ||∞<∞.

For any u in the full k-particle Hilbert space, define g_u(p)=∫ overline(û(p−Σq_i,q)) Ψ̂(p−Σq_i,q) dq. Cauchy–Schwarz gives

    |g_u(p)|² ≤ m_Ψ(p) ∫ |û(p−Σq_i,q)|² dq,

hence ||g_u||²₂≤C_Ψ||u||²₂. It is also L¹ by Cauchy–Schwarz over all frequency variables. The inner product ⟨u,Ψ_t⟩ is exactly ∫e^(−it·p)g_u(p)dp by the translation multiplier. Plancherel in p yields

    ∫_(R^d) |⟨u,Ψ_t⟩|² dt ≤ (2π)^d C_Ψ ||u||²₂.

Denote this constant by B_Ψ. Expanding in an orthonormal output basis then gives, for every Hilbert–Schmidt operator B on the antisymmetric k-particle space,

    ∫ ||B Ψ_t||² dt ≤ B_Ψ ||B||_HS².                         (7)

This follows from Tonelli and the preceding bound on B* of each basis vector. All translated states are in the antisymmetric occupied range, and translations commute with its projections.

Take V equal to a disk/ball of radius L in R^d and let w_k be either of the two window multipliers of Section 5 for the highest nontrivial relative kernel. For |t|≤L/2, translate w_k back to the coordinate variables of Ψ. On max_i |x_i|≤L/2, its value at (x_1+t,…,x_k+t) is exactly k!H_k(x_1,…,x_k): all translated points lie in V. Elsewhere its difference from this is bounded by k!||H_k||∞. Thus

    ||Q^(k) M_(w_k) Ψ_t||₂
       ≥ k! a_H − k!||H_k||∞ 
                       ||Ψ 1{max_i |x_i|>L/2}||₂.

Uniformly over these t the right side is eventually at least k!a_H/2>0 by Ψ∈L² and (6). Apply (7) to B=Q^(k)M_(w_k)P^(k), Hilbert–Schmidt by (5), and note P^(k)Ψ_t=Ψ_t. Integrating over |t|≤L/2 and applying (5), including all lower-order score terms, yields

    Var[Σ_(j≤k)T_(w_j)(Π)] ≥ B_Ψ^(−1)(k!a_H/2)² |B_(L/2)|.

After dividing by |B_L| and using the common finite coefficient of Theorem A, we obtain the explicit-in-principle positive bound

    v_ν(H_1,…,H_k) ≥ 2^(−d) B_Ψ^(−1)(k!a_H/2)² > 0.       (8)

This proves positive bulk variance for every mixed finite-order score with highest nontrivial order k≥2, on every observation shape by Theorem A. Higher-order relative kernels that vanish a.e. contribute zero a.s. in each bounded window, as shown in Section 2, so no precision about their representatives is needed.

If all orders ≥2 vanish a.e., only the first-order counting term remains. For the projection kernel its count variance is

    Var Π(V)=λ|V|−∫ |K(u)|² |V∩(V−u)|du.

Normalize by |V| along V=LW; the intersection ratio tends to one, dominated by one, and ∫|K|²=λ. The limit is zero. This proves the full converse and Theorem B. Polarization and applying it to all real linear combinations gives the matrix-nullspace claim of Theorem C. Nonprojection occupations were not considered in this strict-positivity argument; their Gaussian limits of Section 4 remain valid whether degenerate or not.

## 8. Prior comparison, significance, and limits

[1] F. Frommer, M. Hanke, (Non-)Hyperuniformity of Second Order Statistics of Point Processes, https://arxiv.org/pdf/2607.00587 , July 2026 (v1). Direct §2.1 assumes a symmetric spectral set E of unit measure (in their 2π Fourier convention); Theorem 4.2 proves positive asymptotic volume variance for every nonzero even L¹∩L² pair potential in that Fourier projection model. Their Lemma 6.2 gives an exact spectral formula. These pair results are prior and include weights not covered by our finite-range theorem. The current distinct projection contribution is all orders ≥3, mixed orders, arbitrary possibly asymmetric spectral sets, and a different general analytic proof which also applies to those previously covered finite-range pairs. Their source does not assert the general nonlinear DPP Gaussian limit proved here; intro notes second-order CLTs for Gibbs processes through other work. No first pair variance positivity claimed.

[2] B. Błaszczyszyn, D. Yogeshwaran, J. E. Yukich, Limit theory for geometric statistics of point processes having fast decay of correlations, https://arxiv.org/pdf/1606.03988 , Annals of Probability 2019. Their Theorems 1.11–1.14, 2.4–2.5 give geometric-score variance limits and conditional CLTs assuming the prescribed fast correlation decay and moment/variance conditions. They apply to rapidly decaying determinant kernels, including Ginibre. Our theorem concerns finite-order local U-statistics, not arbitrary stabilizing scores, but removes all real-space rapid-decay requirements for stationary convolution Fourier occupations, by a spanning-tree estimate on spectral integrals. It verifies positivity independently for the full projection subfamily.

[3] A. Soshnikov, Gaussian limit for determinantal random point fields, Annals of Probability 30 (2002), linear-count and linear-statistic CLTs for broad DPP classes; classical cumulant/determinant cycle methods. These are prior for linear statistics. We assert the nonlinear finite-order local U-statistic volume result, not first DPP CLT.

[4] R. Feng, F. Götze, D. Yao, Determinantal point processes on spheres: multivariate linear statistics, https://arxiv.org/abs/2301.09216 , graphical cumulant representation for DPP U-statistics and Wiener-chaos limits on spheres. R. Feng–D. Yao, U-statistics of infinite Ginibre ensemble and Wiener chaos, 2022 preprint listed by authors; primary slides https://www.maths.usyd.edu.au/u/renjief/U_statistics_and_Wiener_chaos.pdf slides 36–37 discuss fixed smooth macroscopic pair tests with intensity n/π and mixed Wiener-chaos limits. The connected diagram representation for U-statistics is established prior; our cancellation calculation is included for completeness, and the contribution is the finite-range spatial cluster/frequency-space spanning-tree estimate. Full Feng–Yao preprint availability and priority remain unconfirmed; its stated scaling in the slides is different from our stationary fixed-density, fixed local range, expanding-window limit.

[5] The companion Ginibre all-order theorem, exact frozen SHA-256 7e6493777d2d68b31b5a2d22dace35dcbc85a83811a72dfbe70883730f957827, uses a top-order Slater double/multiple excitation with a weighted Fock holomorphic derivative obstruction. Here the different convolution Fourier model requires relative variable Fourier analyticity and only finite spectral measure. The underlying finite Slater matrix-element identity and classical Fourier/analytic uniqueness are prior mathematical tools, not claimed as new.

Conventional indexed searches on 25 December 2026 for all-order local U-statistics Gaussian limits of algebraically correlated Fourier DPPs, Fermi sphere finite-range local score variance nondegeneracy, and spectral projection nonlinear fluctuations identified the exact Frommer–Hanke second-order result and the cited fast-decay or linear-statistic frameworks, but no exact general all-order arbitrary-occupation local CLT or all-order projection noncancellation result. The earlier direct WRS metadata screen for Ginibre scope/related source IDs was negative per director; the independent direct WRS 12,635-version full-text gate found no exact matching result; priority remains provisional. No definitive priority over unpublished work is claimed.

The distinction between global number hyperuniformity and ordinary local geometric fluctuations under a filled spectral projection is now complete within the finite-order bounded finite-range U-statistic algebra. The theorem includes arbitrarily irregular spectral sets of positive finite volume, Fermi balls in every dimension and the sine process, as well as nonprojection stationary occupations for the CLT statement. It does not assert CLTs for nonlocal pair potentials covered by the prior Frommer–Hanke L¹∩L² variance theorem, infinite-order statistics, singular spectral measures, Bragg diffraction models, or general non-convolution kernels. These limitations are essential to the proved estimates.
