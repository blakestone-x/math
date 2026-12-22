# A broad signed/PSD obstruction for trees with mixed spherical branches

Dec22. Companion to the signed spider and spherical classifications. Under the BCNS signed kernel comparison (arXiv:2305.16542v2 §8), we show many positive symmetric trees whose branches are individually spherical nevertheless cannot dominate ANY path. The construction uses a finite PSD operator and makes the entire tree density exactly zero while every path density is positive.

## Theorem

Let G be a tree with a designated vertex r and branches at r. Suppose each branch, rooted at its vertex adjacent to r, is a finite spherically symmetric rooted tree with all internal branching arities odd and at least three (leaf branch types are allowed). Branch multiplicities at r arbitrary. Let the set of distinct rooted branch types be B, rooted isomorphism types. Then G has a bounded symmetric real kernel U with PSD integral operator such that t(G,U)=0 and t(P_m,U)>0 for every m≥1, provided either
* |B|≥3, or
* |B|=2 and the two types are not related by taking the unique child type once or twice (in either direction).

In particular every uniform ℓ-subdivision of such a G, ℓ any positive integer, fails to dominate every path even under the restricted universal comparison over PSD signed kernels. Indeed use the constructed operator's PSD ℓth root, with positive fractional spectral moments. This theorem covers any multiplicities and, in particular, positive trees (center branches paired) which are not detected by general positivity obstruction. It does not classify the remaining two-type ancestor-near cases.

## 1. Finite rooted type tree and message equations

List all rooted descendant types occurring in the branches, denoted by V, closed under taking their child subtrees. It contains a unique leaf type 0. Every nonleaf type τ has a unique child type c(τ) and an odd arity d_τ≥3; its rooted isomorphism type is uniquely determined by (c(τ),d_τ). Parent-to-child edges on V form a tree when oriented toward 0, since each nonleaf has one unique child of smaller size. The depth of a type is its graph distance to 0 (# homogeneous branching levels).

For an integral operator A and constant e=1, the rooted branch-edge messages are u_0=Ae, and u_τ=A(u_{c(τ)}^{d_τ}) for τ≠0. Tree integration gives t(G,U)=E∏_{τ∈B} u_τ^{m_τ}, where m_τ positive multiplicities at r. We construct all u_τ on a finite probability space with pointwise support intersections only along parent-child and grandparent-grandchild pairs; moreover no atom supports more than two distinct functions. The PSD operator will realize the entire recursion exactly.

## 2. A selective shared-region moment gadget

Fix any lower type a and a higher type b with either c(b)=a (adjacent relation) or c(c(b))=a (distance two). Each such pair will receive its own disjoint shared region R_(a,b). Let E_a consist of exponent1 and all d_τ for nonleaf τ with c(τ)=a. These exponents are distinct (d_τ≥3 and different parents of a have distinct arities). Distinguish target exponent k=d_b in adjacent case, or k=d_{c(b)} in distance-two case.

Choose |E_a| distinct positive numbers x_l such that the evaluation matrix of monomials x^e, e∈E_a, invertible (generalized Vandermonde, or inductively choose evaluation points using linear independence of distinct monomials on (0,∞)). Solve exactly for real coefficients c_l satisfying Σ_l c_l x_l^e=1 if e=k and 0 for every other exponent e∈E_a. The exponent1 equation is zero. At least one coefficient nonzero. With S=Σ |c_l|, on a region of chosen probability mass m>0 put two sign-reflected atoms for each nonzero c_l, probabilities m|c_l|/(2S) each. On first atom set f_a=x_l, f_b=sgn(c_l); on reflected atom set f_a=−x_l, f_b=−sgn(c_l). All other functions vanish in region. Since exponents odd,
[
E f_a^e f_b=egin{cases}m/S&e=k,\0&e
e kend{cases}
quad(ein E_a),
qquad
E f_a f_b^q=0quad	ext{for every positive odd }q.
]
Each individual mean on region is zero. Thus selective forward moments and universally zero reverse odd moments are exact. Define σ_b>0 to be its target forward moment for adjacent region, γ_b>0 for distance-two region (if depth≥2). The adjacent region masses will be fixed positive, and distance-two masses arbitrarily small positive; target moments scale linearly with masses. Values x_l and signs fixed independent of mass.

## 3. Private regions and function scales

Every type τ has also a unique disjoint private region D_τ, positive fixed mass. On it f_τ takes enough distinct positive magnitudes to make the powers (f_τ^{d_sigma})_{c(sigma)=τ} linearly independent there, again by generalized Vandermonde; every other function zero. We can include sign-reflected values with chosen positive probability weights. For depth≥2 types give exactly symmetric signs for mean zero; for depth1 give a tiny positive mean μ_τ by slight imbalance of signs; for leaf type0 give fixed positive mean μ_0. These choices do not destroy the required linear independence (positive magnitude atoms retained). Add one blank atom of remaining positive mass with all functions zero. Choose all private/adjacent masses small fixed, all distance-two masses much smaller as needed below. There are finitely many regions, so total mass<1. Every f bounded; for any needed exponent q define η_(τ,q)=E |f_τ|^q. These are positive and bounded above uniformly even as distance-two masses and depth1 means made small: all function values fixed magnitudes and probability mass ≤1. Adjacent σ_b fixed positive.

As every shared region involves only a pair, at each atom at most two functions nonzero. Means of f_τ are μ_0, μ_τ>0 for depth1, zero for depth≥2 (shared region means all zero).

Define scales bottom-up: s_0=1. For τ depth1 set
s_τ=η_(0,d_τ+1)/μ_τ.
For τ depth≥2 put b=c(τ), a=c(b), and set
[
s_	au=rac{eta_{b,d_	au+1}s_b^{d_	au+1}}{gamma_	au s_a^{d_b}}.
]
All positive finite (possibly large). Define u_τ=s_τ f_τ. The first scaling ensures E u_τ=E u_0^{d_τ+1} at depth1; the second ensures the grandparent forward identity
[
E u_a^{d_b}u_	au=E u_b^{d_	au+1}.
]

## 4. Operator interpolation and SPD

On finite real L² of these positive-measure atoms, prescribe map L on input span with basis v_0=e=1 and v_τ=u_{c(τ)}^{d_τ} (τ≠0), sending v_τ→u_τ (including v0→u0). Inputs linearly independent: blank atom isolates e; each private region D_a isolates exactly the powers belonging to parents of a, which were chosen independent there; scales nonzero.

Compute symmetric operator form Q_(τ,σ)=⟨v_τ,u_σ⟩. Its only nonzero off-diagonals are between a type and its child, i.e. along edges of the rooted type tree:
- Q_00=μ0;
- diagonal Q_(τ,τ)=σ_τ s_{cτ}^{dτ} s_τ>0 for τ≠0, by selective adjacent forward moment;
- for τ depth1, Q_(0,τ)=Q_(τ,0)=η_(0,dτ+1);
- for τ depth≥2 and b=cτ, Q_(b,τ)=Q_(τ,b)=η_(b,dτ+1) s_b^{dτ+1};
- every other off-diagonal zero.

Explicit verification: if one type is leaf 0, symmetry is E u_τ=⟨u_0,u_{cτ}^{dτ}⟩; for depth1 equals its scaled mean equation, for depths2,3 uses zero reverse moment of the adjacent/distance-two shared region, and for greater depth disjoint supports. For nonleaf τ,σ write a=cτ. The inner product ⟨u_a^{dτ},u_σ⟩ is zero unless a,σ coincide or related by parent-child or grandparent. If a=σ this is child edge moment, whose reverse entry is the scaled grandparent forward equation (or depth1 mean). If σ is parent of a, τ and σ are siblings; selective adjacent forward moment nonzero only when τ=σ, giving diagonal. If σ is grandparent-ancestor upward from a (c(cσ)=a), selective distance-two forward moment nonzero only when τ=cσ, giving the parent edge already described. If instead a is parent or grandparent upward from σ, this is a reverse odd moment, zero. All remaining supports disjoint. These checks establish every Q entry and its symmetry exactly, including repeated arities at different children or varying branch heights.

Let D_τ=Q_(τ,τ). The squared normalized edge entries are, if τ depth1,
[
Q_{0,	au}^2/(D_0D_	au)=eta_{0,d_	au+1}mu_	au/(mu_0sigma_	au).
]
If τ depth≥2, with b=cτ, a=cb,
[
Q_{b,	au}^2/(D_bD_	au)
=eta_{b,d_	au+1}gamma_	au/(sigma_bsigma_	au),
]
since D_b D_τ=σ_b σ_τ s_a^{d_b}s_b^{dτ+1}s_τ and scaling cancels. Let Δ be maximum degree of the finite type tree (if no edges, theorem hypotheses do not occur). Choose all distance-two region masses tiny enough that latter ratios ≤1/(4Δ²); possible since σ fixed and η uniformly bounded. Choose all depth1 means tiny enough that first ratios ≤1/(4Δ²), independent of other choices. After positive diagonal congruence by D_τ^-1/2, Q has diagonal1 and at most Δ off-diagonal entries per row, each ≤1/(2Δ). Hence strictly positive definite by diagonal dominance (or symmetric Gershgorin). Thus B=P_V L positive definite self-adjoint on the input subspace V, where here V denotes its linear span. With C=P_(V⊥)L, extend to full finite Hilbert space by
A=[[B,C*],[C,C B^{-1} C*]],
a symmetric PSD matrix by Schur complement, and equals L on V. This uses no independence assumption beyond private-support check above.

Map finite weighted L² to Euclidean by square-root atom masses. Every atom positive mass, so A corresponds to bounded symmetric step kernel U with entries Euclidean matrix/(sqrt(prob_i prob_j)); integral operator PSD and all message equations exact.

## 5. Zero density and uniform subdivisions

Every u_τ has the support of f_τ. By design each atom lies in exactly one private/shared/blank region, hence supports at most two types. For at least three distinct root branch types, their pointwise product is identically zero. If exactly two root branch types not related by one/two child steps, they have no shared region, so again exactly zero. Multiplicities positive do not change this. Thus t(G,U)=0.

Meanwhile ⟨e,Ae⟩=μ0>0 and A PSD, so spectral measure at e has positive first moment and therefore every positive real spectral moment positive (finite spectrum). For ℓ≥1, replace A by its PSD ℓth root A^(1/ℓ) and use its finite step kernel. Subdividing each source edge of G into ℓ edges gives density equal to t(G,U)=0 by kernel composition, while every path density is a positive fractional moment ⟨e,A^(m/ℓ)e⟩. Thus fails all comparisons, as claimed.

## Scope and prior gate

Generalizes the previous zero-product argument for three distinct spider lengths to arbitrary distinct homogeneous branching-depth types (here all internal arities odd≥3). Unlike the spider case, pair overlaps forced exactly along child/grandchild type relations; two non-near types also killed. PSD construction is stronger than arbitrary signed interpolation. Remaining root branch sets of one type (uniform spherical case classified) or exactly two child/grandchild-related types not classified. Unary internal arity1 not included because exponent1 reverse-zero condition would collide with desired forward target. Primary BCNS signed relation and positive-tree classification Cor19, standard moment interpolation and Schur complement, prior sibling spherical theorem credited. Targeted Dec22 search found no matching mixed-spherical signed-kernel obstruction, novelty provisional. Independent internal cold audit passed.