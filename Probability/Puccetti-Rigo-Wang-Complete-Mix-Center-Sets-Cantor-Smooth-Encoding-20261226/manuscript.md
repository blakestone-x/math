# Exact center-set encoding for complete mixability: finite products, Cantor sets and smooth two-center distributions

**Verification update (26 December 2026):** two independent internal mathematical audits passed. Original audited source SHA256 `bba96e23fd61ed8f96a83cc054cfce60d1110e67d828691f2192ac3ccb7f3933`; editorial status/credit only, proof unchanged. External validation and comprehensive priority provisional.

**Additional prior credit:** Komisarski–Labuschagne J. Theor. Probab. 37 (2024) 2121–2129, DOI10.1007/s10959-023-01277-2 proves any bounded Borel B can be included among attainable sample-mean laws for a common marginal. The distinction here is exact center sets with no additional centers, and countable-product/smoothing mechanisms.

26 Dec 2026. Candidate structural answer to the center-set question of Puccetti–Rigo–Bin Wang–Ruodu Wang, *Centers of probability measures without the mean*, arXiv:1704.02660v2 https://arxiv.org/pdf/1704.02660, §3 pp6–9 after Proposition 3.1: a completely mixable distribution's center set is compact; if its extrema a<b, which points of [a,b] occur? Source Proposition 3.2 gives finite center sets for all discrete laws, Examples 2.6 and 3.6 give a specific integer law with exactly two 3-centers, and Theorem 4.2 gives a full interval for Cauchy. These are explicit prior inputs. We give an exact general countable-product encoding theorem, hence arbitrary binary finite products and a nonatomic zero-dimensional law with exact uncountable Cantor set of centers; also a separate smooth-lattice-noise theorem preserving the entire center set, yielding a C∞ density with exactly two centers. This does not assert that every compact subset of R is realizable. Current exact GitHub source ID returned no matches; conventional title, author, Cantor/center-set/compact/disconnected mixability, aiXiv queries returned the source and related work, not this exact construction. Comprehensive priority remains provisional. No external validation.

## 1. Definitions

For a probability law η on R and fixed n≥2, define the **sum-center set**
\[
\mathcal C_n(\eta)=\{C:\exists X_1,\dots,X_n\sim\eta,\quad X_1+\dots+X_n=C\ \text{a.s.}\}.
\]
The source's n-center convention divides this set by n. We use sum-centers throughout to simplify additive encoding. Empty set allowed for distributions not n-completely mixable. For integer-valued laws every sum-center is integer. The source's compactness proposition implies finite sum-center set for every integer law (and its stronger discrete result for arbitrary countable support).

## 2. Countable exact product encoding

**Theorem 1.** Given an arbitrary sequence η_1,η_2,… of probability laws supported on Z (no moment assumptions), there exist strictly positive real coefficients λ_j summable and an a.s. absolutely convergent independent-digit series
\[
X=\sum_{j\ge1}\lambda_j D_j,\qquad D_j\sim\eta_j \ \text{independent},
\]
with law η, such that simultaneously for every finite n≥2,
\[
\boxed{\mathcal C_n(\eta)=
 \left\{\sum_{j\ge1}\lambda_j C_j:C_j\in\mathcal C_n(\eta_j)\text{ for every }j\right\}.}
\tag{1}
\]
The right side is empty if any component center set is empty. All displayed center series then converge absolutely. If all η_j are the same nondegenerate law, η is nonatomic. Coefficients may be chosen λ_{j+1}<λ_j/4 and so small that η has a carrier of Hausdorff dimension zero. A finite version uses any positive Q-linearly independent λ_1,…,λ_m, with no convergence issue, and the same exact formula.

### Step 1: deterministic summable growth and coefficient separation

Choose increasing integers M_i→∞, M_i≥2, so
\[
\max_{1\le j\le i}\eta_j(\{|x|>M_i\})\le 2^{-i}/i^2 .
\]
This is possible for each i because only finitely many probability laws need to satisfy its bound. Let
\[
G=\bigcup_{A=1}^{\infty}\bigcup_{N=1}^{\infty}
\bigcap_{i\ge N}\{s\in\mathbb Z^{\mathbb N}:\max_{j\le i}|s_j|\le A M_i\}.
\]
G is a Borel additive subgroup of the countable product (each finite-coordinate constraint clopen, countable operations), containing all finitely supported sequences. By union bound and Borel–Cantelli, the independent digit sequence belongs to G with probability one, already with eventual A=1. Indeed the probability of violation of max-prefix bound at i is at most 2^-i/i, summable. Independence is not needed for this support conclusion.

Choose λ_1>0 small (say ≤1/M_1) and inductively choose λ_{i+1}>0 Q-linearly independent of λ_1,…,λ_i. This is possible in any positive interval since their rational span is countable. Once λ_1,…,λ_i are fixed and independent, set
\[
\Delta_i=\min\left\{\left|\sum_{j=1}^i\lambda_j z_j\right|:
 z\in\mathbb Z^i,\ 0<\max_j|z_j|\le i M_i\right\}>0.
\]
Finite set and rational independence ensure positivity. Require at each new index i+1 the following finite collection of strict upper bounds:
\[
\lambda_{i+1}<\lambda_i/4,\quad
\lambda_{i+1}M_{i+1}
\le [\,2 M_{i+1}+1\,]^{-(i+1)^2},
\quad
\lambda_{i+1}M_{i+1}
\le 2^{-(i+1)}\min_{1\le j\le i}\frac{\Delta_j}{4j}.
\tag{2}
\]
The positive right sides allow the choice. Thus ∑ λ_j M_j<∞ and for every i,
\[
\sum_{j>i}\lambda_j M_j
\le \frac{\Delta_i}{4i}\sum_{j>i}2^{-j}
\le\frac{\Delta_i}{4i}.
\tag{3}
\]
These bounds separate each bounded integer prefix from its possible much smaller tail.

### Step 2: a Borel additive injective encoding

For every s∈G, the series Φ(s)=∑ λ_j s_j is absolutely convergent because |s_j|≤A M_j for all late j. Its partial sums are continuous on the product, hence Φ is Borel on G and additive. We claim it is injective. Suppose s,t∈G and Φ(s)=Φ(t). Put z=s−t∈G, so for all sufficiently large i one has max_{j≤i}|z_j|≤A M_i with A fixed, and also |z_j|≤A M_j for all late j. For i≥A and large, a nonzero prefix would have absolute λ-weighted sum ≥Δ_i by definition. But the zero total series requires the prefix equal the negative tail, bounded by A∑_{j>i}λ_j M_j≤AΔ_i/(4i)≤Δ_i/4. This contradiction forces the entire length-i prefix of z to be zero, for every sufficiently large i. Thus s=t.

As a Borel subset of a Polish product, G is a standard Borel space. The Lusin–Souslin theorem for injective Borel maps implies Φ(G) is Borel and its inverse Ψ:Φ(G)→G Borel. Alternatively the same separation constructs inverse coordinate values by countable cylinder tests, but the standard theorem suffices. This inverse is essential: arbitrary couplings of real marginal η may be decoded jointly, not just the independent construction. It also applies to sums of any finite number of digit sequences since G is a subgroup.

### Step 3: prove the exact center set

Let D=(D_1,D_2,…) have independent component marginals η_j; D∈G almost surely and X=Φ(D) is well defined. Suppose X_1,…,X_n each have law η and sum C a.s. Each X_i belongs to Φ(G) almost surely. Decode Borel sequences S_i=Ψ(X_i); each S_i has the exact law of D by inverse uniqueness, so in particular S_{ij}∼η_j. The sequence S_1+⋯+S_n belongs to G almost surely and has Φ-value C by additivity and absolute convergence. There is at most one such sequence by injectivity; since event of probability one nonempty, it equals a fixed sequence (C_j)∈G almost surely. Thus every coordinate j gives an n-complete mix of η_j with sum-center C_j, and C=∑ λ_j C_j.

Conversely assume a sum-center C_j exists for every component and choose any realizing n-tuple for each j. Take those tuples independently over j on the countable product probability space. For each i, its sequence of j-th coordinates then has exactly the independent marginal law of D; hence belongs to G almost surely, and its encoded value has law η. The sequence sum across i has deterministic j-th coordinate C_j, lies in G almost surely, and encodes ∑ λ_j C_j by absolute convergence. Thus every such series yields an n-complete mix of η. In particular all the center series on the right converge, without assuming finite mean. Formula (1) holds simultaneously for all n because coefficient construction and G are independent of n.

If all η_j are the same nondegenerate integer law ρ, let p*=sup_x ρ{x}<1 (any discrete probability with at least two positive atoms has maximum <1). Each point of G has independent product probability at most (p*)^m for its first m digits, hence zero. Since Φ injective, η atomless.

To see the optional zero-dimensional carrier, fix A,N and consider the subset G_{A,N} with the displayed growth constraint for all i≥N. At i≥N, its prefix has ≤(2 A M_i+1)^i possibilities. Each possible prefix maps into one closed interval of length ≤2A∑_{j>i}λ_j M_j by the tail bound. The second constraint in (2), monotonicity M_j≥M_i and summation of geometric powers give
\[
\sum_{j>i}\lambda_jM_j\le C(2M_i+1)^{-(i+1)^2}
\]
for large i. For every fixed s>0, total s-cost of this finite cover is at most
\[
(2 A M_i+1)^i(2AC)^s(2M_i+1)^{-s(i+1)^2}\to0,
\]
since log(2 A M_i+1)≤log A+log(2M_i+1) and M_i≥2. Diameters tend0. Hence dim_H Φ(G_{A,N})=0 (or empty) and the countable union Φ(G) has dimension zero. This is a Borel full-measure carrier, so η is singular.

The finite version omits growth constraints and uses injectivity of a finite rationally independent linear combination on Z^m; the proof is identical. In that case η is discrete.

## 3. Exact Cantor center set and arbitrary binary finite products

Use precisely the source law ρ of Examples 2.6 and 3.6. Let Z≥0 be geometric with P(Z=k)=2^{-(k+1)}, and independently B Bernoulli(1/2). The two triples
\[
(2^Z,2^Z,-2^{Z+1})
\quad\text{and}\quad
(B\,2^{Z+1}+1-B,(1-B)2^{Z+1}+B,-2^{Z+1})
\]
sum to 0 and 1 respectively and have the same coordinate marginals ν,ν,γ. Random uniform permutation of each triple makes all three marginals ρ=(2ν+γ)/3. Source Example 3.6 proves these are the only possible 3-sum-centers, i.e. C_3(ρ)={0,1}; we explicitly use that exact prior, not a new proof of it.

Take η_j=ρ for every j in Theorem1. Formula (1) gives
\[
\mathcal C_3(\eta)=
\left\{\sum_{j\ge1}\lambda_j\varepsilon_j:\varepsilon_j\in\{0,1\}\right\}.
\tag{4}
\]
All λ_j positive and λ_{j+1}<λ_j/4. The map from {0,1}^N to this set is continuous (uniform convergence) and injective, since summing the tail geometric bound gives ∑_{j>i}λ_j<λ_i/3, so the first differing bit cannot be cancelled. It is a homeomorphism onto compact image by compactness/Hausdorffness. This is an uncountable perfect totally disconnected Cantor set of exact sum-centers, no additional points. It has Lebesgue measure zero and Hausdorff dimension zero: for the 2^i prefixes, each center interval length ≤∑_{j>i}λ_j, with the superlacunary bound above; every positive s content tends0. The n-center set in the source convention is (4)/3. Thus a diffuse law can have an uncountable but nowhere dense center set, in contrast to the source's Cauchy interval and its discrete finite examples. The marginal law η itself is nonatomic and singular with zero-dimensional Borel carrier. No moment assumption concealed (η cannot have finite first moment because two distinct sum-centers would then be impossible).

For m finite copies of ρ, any positive rationally independent λ_1,…,λ_m gives a discrete law with exactly 2^m distinct sum-centers, the corresponding finite binary sumset. Formula (1) is an exact structural product operation for arbitrary integer component laws, not just this example. We do not assert every possible finite or compact center set arises from this operation.

## 4. A smooth-density transfer preserving all lattice centers

**Theorem 2.** Let η be supported on a lattice a+hZ, h>0. Fix n≥2. Let ζ be any bounded n-completely mixable law of mean zero supported on [−ε,ε], with 2nε<h. Then the convolution η*ζ has exactly the same n-sum-center set as η:
\[
\mathcal C_n(\eta*\zeta)=\mathcal C_n(\eta).
\]
In particular ζ may be chosen to possess a C∞ compactly supported density, so the convolved law is absolutely continuous with C∞ density. Applying this to the source's integer ρ, n=3, ε<1/6, gives a smooth-density law with exactly two 3-centers 0 and 1/3 in the source convention. The density need not be positive everywhere; no claim for full-support smooth density.

Proof. If η admits n-complete mix with sum C, add to it independently any n-complete mix of ζ (sum0 by finite mean) to obtain sum C and marginals η*ζ. Conversely assume Y_i∼η*ζ with total C a.s. Since 2ε<h, each Y_i uniquely determines its lattice rounding X_i∈a+hZ (nearest lattice point) and residual Z_i=Y_i−X_i∈[−ε,ε], with measurable tie-free rounding on the support. By the convolution representation and uniqueness, marginal X_i∼η and residual Z_i∼ζ (independence of X_i,Z_i under each marginal also true but not needed). Thus
\[
X_1+\cdots+X_n=C-\sum_i Z_i\in[C-nε,C+nε]\cap(na+h\mathbb Z).
\]
Interval length 2nε<h implies this intersection has at most one lattice point. Since random variable lies there a.s., it is a deterministic C' and the residual sum C−C' is deterministic as well. Taking bounded residual expectations gives C−C'=0 because ζ mean0. Therefore X_i form an actual mix of η at sum C, proving exact equality.

For an explicit smooth n-completely mixable ζ, take a random vector V in R² with any smooth rotationally invariant probability density supported on Euclidean disk of radius ε (e.g. normalized exp[−1/(1−|v|²/ε²)] inside, zero outside). For the n evenly spaced unit vectors e_i forming a regular polygon, set Z_i=e_i·V. The e_i sum zero, so Z_1+⋯+Z_n=0. Rotational invariance gives identical marginals, bounded support and zero mean. The projection density is C∞ by differentiating the compactly supported smooth 2D density under integration along the perpendicular axis. This construction includes n=2 antipodal. Convolution with any lattice probability has a locally finite sum of smooth shifts (compact support smaller than lattice spacing), hence is a C∞ density globally. This proves the smooth transfer without relying on a separate complete mixability theorem for unimodal densities.

## 5. Scope

The exact countable-product theorem makes center sets with non-interval, non-discrete topology available by injective lacunary encoding; the exact lattice smoothing theorem separates center-set topology from discreteness of the law. Both are structural statements for all n≥2 within their premises, not a claimed solution of all possible compact center sets or the entire complete-mixability characterization. The source's original nonuniqueness question is prior solved, explicitly not counted here. Standard product probability, Borel–Cantelli and Lusin–Souslin are credited. No external mathematical acceptance or priority assertion.
