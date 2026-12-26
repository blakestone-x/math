# Exact minimum graph size for linear and semilinear vector actions via prime-power scalar quotients

Research manuscript, 26 December 2026. Independently internally audited; priority and external peer review remain pending. This concerns the graph-size aspect, not a factoring algorithm or reduction of factoring to graph isomorphism.

## 1. Source and statement

Avah Banerjee, *Symmetry oracles for integer factoring: reductions and sharp graph-size bounds*, arXiv:2612.40722v1, https://arxiv.org/html/2612.40722v1, Theorem 2 and Proposition 1, determines the minimum size of a simple undirected graph whose automorphisms induce the prescribed GL(d,q) action on an invariant retained set of nonzero vectors for q=3,5, all d≥2. The minimum there is 2(q^d−1). Proposition 1 gives the same-sized evaluation graph realizing ΓL(d,q) for all odd prime powers (and GL when q is prime). It leaves the broader exact graph-size problem unaddressed. We determine a different exact minimum for general prime powers and show that the 2(q^d−1) bound is not optimal when q−1 has at least two distinct prime factors. The source construction and q=3,5 exact results are credited.

Let q=p^f≥3 be a prime power, d≥2, V=F_q^d, X=V\{0}, n=q^d−1, and P=(q^d−1)/(q−1). Write q−1=∏_{i=1}^r ℓ_i where ℓ_i are its distinct maximal prime-power factors (ℓ_i≥2, pairwise coprime). Put s(q−1)=Σ_i ℓ_i.

**Theorem A (semilinear graph-size minimum).** For all q≥3 and d≥3, the least number of vertices in a finite simple undirected graph Γ containing X as an invariant vertex set and satisfying Aut(Γ)|_X=ΓL(d,q), with no restriction on the kernel of the restriction map, is

    n + P s(q−1).

The same holds for d=2 when q=4,8 or q≥13. For q=3,5 and d=2 the formula also holds by the source theorem, since those fields are prime and s(q−1)=q−1.

**Theorem B (linear graph-size minimum).** The same exact value holds replacing ΓL by GL for all q≥5 and d≥3, and for d=2 when q=8 or q≥13. For q=3,5 and d=2 the exact source answer holds; for prime q=3,d≥3 Theorem A already gives GL. In general q nonprime, the construction for GL uses a different internal graph on X than the semilinear construction. The precise small dimensions d=2,q∈{7,9,11} are not resolved by this lower proof but are completed by the accompanying PGL addendum. The nonprime linear case q=4 remains unclaimed.

For instance q=7,d≥3 has auxiliary vertex count 5P instead of 6P, giving total 11P instead of 12P. q=31 has q−1=2·3·5, so the exact graph size is 40P rather than 60P. The formula is all prime-power arithmetic, not just a lower asymptotic estimate. The construction below gives the upper bound even in the unresolved d=2 parameters for the specified action.

## 2. Upper construction from scalar quotient incidence

For each i let H_i be the unique subgroup of F_q^× of index ℓ_i, so |H_i|=(q−1)/ℓ_i. Since F_q^× is cyclic, the intersection of all H_i is {1}: its index is lcm(ℓ_1,...,ℓ_r)=q−1. Every field automorphism preserves each H_i.

Let Y_i be the set of equivalence classes [g]_i of nonzero F_q-linear forms g:V→F_q under multiplication by H_i. These are disjoint auxiliary types, with |Y_i|=n/|H_i|=Pℓ_i. On vertex set X⊔Y_1⊔...⊔Y_r put an edge between x∈X and [g]_i precisely when g(x)∈H_i. This is well-defined. The auxiliary vertices have no edges among themselves.

For the semilinear construction, within X place all edges between distinct vectors on the same one-dimensional linear subspace (a disjoint family of cliques of size q−1). For the linear construction at q>4, fix a primitive element a∈F_q^× and instead connect x to ax and a^{-1}x (each projective line induces a cycle on q−1≥4 vertices). In either construction, all GL maps act on X via their natural permutations and extend to graph automorphisms on Y_i by [g]_i↦[g∘T^{-1}]_i. In the semilinear construction, for T invertible σ-semilinear, the same formula becomes [g]_i↦[σ∘g∘T^{-1}]_i, a linear form because σ cancels the semilinearity of T^{-1}; this preserves the edge relation because σ(H_i)=H_i. The internal line cliques are also preserved.

We show the full action is exactly as claimed.

### 2.1 Intrinsic distinction of vertex types

For fixed x≠0, the evaluation map on linear forms g↦g(x) is a surjective F_q-linear functional, each fiber size q^{d−1}. Thus the number of neighbors of x in Y_i is |H_i| q^{d−1}/|H_i|=q^{d−1}. An auxiliary vertex [g]_i has neighborhood g^{-1}(H_i), all nonzero, of size |H_i|q^{d−1}.

The degree of x is r q^{d−1}+b where b=q−2 for line cliques, and b=2 for line cycles at q>4. Because q≥3,d≥2 we have 0<b<q^{d−1} in either version. Consequently X is distinguished from all auxiliary types by degree modulo q^{d−1}; the Y_i are pairwise distinguished by degree since their subgroup orders |H_i| are distinct. Thus every graph automorphism preserves X and each Y_i.

The graph is connected: for independent x,y there exists a linear form with g(x)=g(y)=1, giving a common auxiliary neighbor of any fixed type. For dependent distinct x,y, choose z independent of both and concatenate such two-step paths. Each auxiliary vertex has nonempty neighborhood in X. This establishes connectivity even without the internal edges on X.

### 2.2 Reconstructing every affine hyperplane on V from graph neighborhoods

For fixed type i, write N_i([g])={x∈X:g(x)∈H_i}. For distinct [g]_i,[h]_i in Y_i, these neighborhoods are disjoint iff g,h are proportional. Proof: if h=ag, distinct cosets mean a∉H_i, so H_i∩a^{-1}H_i=∅. Conversely if g,h are independent, the combined linear map V→F_q² is surjective, so choose x with g(x)=h(x)=1, giving a common neighbor. Thus the relation on Y_i of equality or disjoint neighborhoods partitions Y_i into parallel classes, exactly the ℓ_i cosets of forms on each one-dimensional dual subspace.

The union of all neighborhoods in one such parallel class is {x∈X:g(x)≠0}. Distinct dual directions have distinct kernels, so these unions identify the same dual direction across all types. Hence the graph automorphism on X preserves the entire family of linear hyperplanes with zero omitted (complements in X of these unions).

Now fix a dual direction represented by nonzero g. Its parallel class in each type i consists of sets {x:g(x)∈aH_i} as a ranges over F_q^×. Intersect one such neighborhood from each type, always within this same dual direction. Because ∩ H_i={1}, every nonempty intersection of the multiplicative cosets a_iH_i consists of exactly one field element a, and hence the corresponding neighborhood intersection is exactly {x:g(x)=a}. Conversely every a≠0 arises by choosing its coset in each type. Thus all nonzero affine level hyperplanes are reconstructed from the graph. This also works for r=1, H_1={1}. The graph intrinsically recognizes the family, without selecting an arbitrary representative of a dual direction; a different representative merely relabels its nonzero levels.

Let F be the restriction to X of any graph automorphism. Extend to V by F(0)=0. The reconstructed nonzero affine hyperplanes are mapped to nonzero affine hyperplanes, while each recovered kernel is mapped to a kernel after adding 0. Thus F permutes all affine hyperplanes of V. It follows that F also permutes affine lines: in d=2 these are already hyperplanes; in d>2 every affine line is an intersection of d−1 suitable affine hyperplanes, and the image of the intersection is the intersection of their images. A nonempty affine subspace containing q points is a line. The fundamental theorem of affine geometry over F_q (d≥2,q≥3) now gives that F is an invertible affine semilinear transformation. Since F(0)=0 it is semilinear with no translation. This is the same standard theorem used by Banerjee §2.2, but the reconstruction now uses intersections of scalar quotient neighborhoods rather than one form per vector.

In the clique construction all ΓL maps extend, so the restriction group is exactly ΓL. In the cycle construction with primitive a, any F with field automorphism σ sends an internal ratio a to σ(a). Preservation of the graph on X forces σ(a)∈{a,a^{-1}}, equivalently p^k≡±1 mod q−1 for some 0≤k<f. If 1≤k<f and q>4, then 2≤p^k≤q/p≤q/2<q−2, contradiction to either congruence. Thus k=0 and F is GL. The case q=3 is prime, so its clique construction gives GL already. We make no GL claim at q=4, where Frobenius does invert primitive scalar and this simple internal cycle mechanism cannot distinguish it.

For every [g]_i the neighborhood uniquely identifies the auxiliary vertex: if h independent of g, choose x with g(x)=1,h(x)=0; if proportional but different cosets, their neighborhoods are disjoint. Therefore once F on X is known its extension to every Y_i is unique. The lower theorem below, however, allows arbitrary kernels. Total vertex number n+PΣ ℓ_i.

## 3. Lower bound via scalar-sensitive neighborhood orbits

Let Γ be *any* graph as in Theorem A or B, not necessarily the preceding construction, with auxiliary set U=V(Γ)\X (here V(Γ) denotes graph vertex set). Since X is invariant, U is invariant. For each u∈U form the adjacency subset S_u=N_Γ(u)∩X. The collection of all distinct subsets S_u is invariant under the natural G=GL(d,q) action: every g∈G has some lift to a graph automorphism, which sends S_u to S_{g̃u}. This is true even if restriction has a large kernel, and no consistent choice of lifts is required.

Let Z={tI:t∈F_q^×} be the central scalar subgroup of G, of order q−1. Decompose the set of distinct adjacency subsets into G-orbits, and for an orbit representative S write K=Stab_G(S) and ℓ=[Z:K∩Z]. Because Z is central, the stabilizer in Z is the same for every subset in a given G-orbit. We prove that the lcm of these scalar orbit indices across all adjacency orbits is exactly q−1.

Suppose a nonidentity t∈F_q^× fixed every adjacency subset under global scalar multiplication. Pick any one-dimensional linear subspace L and define a permutation τ of X which multiplies all x∈L\{0} by t and fixes every x outside L. Extend τ by identity on U. This preserves every edge between X and U: for each auxiliary subset S, global t-invariance means membership is unchanged under t within the chosen line. It preserves every edge within X as well. On the one line L the rotation is restriction of the GL scalar tI and hence preserves all internal adjacencies; outside L unchanged. Between L and its outside, any nonzero x∈L and y outside L are independent. All unordered independent pairs lie in one GL-orbit, so every such adjacency is unchanged. Finally edges within U are unchanged. Thus τ is a graph automorphism.

But τ is not additive: take nonzero x∈L and y independent of x. Both y and x+y are outside L and hence fixed, whereas τ(x)=tx≠x. A semilinear transformation is additive, so τ is neither GL nor ΓL. Contradiction. The intersection of scalar stabilizers over all orbits is therefore trivial. For cyclic Z this is equivalent to lcm(ℓ over all representatives)=q−1.

Next consider an orbit with ℓ>1. Since ℓ>1, S is neither empty nor all X. The group SL(d,q) acts transitively on X: first choose a linear transformation mapping one nonzero vector to another, then correct its determinant by a map fixing the target vector and scaling some independent coordinate. (d≥2.) For d≥3, or d=2,q≥4, SL(d,q) is perfect. For d≥3 this also follows directly from elementary matrix generation and the commutator identities [E_{ik}(a),E_{kj}(b)]=E_{ij}(ab) with three distinct indices; for d=2,q≥4 see standard simplicity/perfectness of SL_2(q).

We claim KZ cannot contain SL. If it did, every commutator between elements of SL could be written as the commutator of elements of K, because Z is central. Since SL is perfect, SL⊆K. But transitivity would then force S either empty or all X, contradiction. Thus KZ∩SL is a proper subgroup of SL. The image of SL in G/Z is PSL(d,q), and KZ contains Z, so the image of KZ∩SL is a proper subgroup of PSL. Therefore

    [G:KZ] ≥ [SL:SL∩KZ] ≥ P,

using the classical minimum proper subgroup index of PSL(d,q) for the parameters of Theorem A/B (d≥3,q≥3; or d=2, q=4,8 or ≥13). For clarity, the first inequality follows by injecting the cosets of SL∩KZ in SL into cosets of KZ in G; the second uses the central quotient and the known index theorem. The minimum degree result is not our own: see B. N. Cooperstein, *Minimal degree for a permutation representation of a classical group*, Israel J. Math. 30 (1978), 213–235, and the explicit linear-groups discussion in A. Ballester-Bolinches, R. Esteban-Romero, P. Jiménez-Seral, *Maximal subgroups of small index of finite almost simple groups*, arXiv:2203.16976v2, https://arxiv.org/pdf/2203.16976v2, printed p. 7, including the d=2 exceptional cases and PSL(3,q), PSL(4,q) cases. For PSL(2,4) the group is A5 with minimum index 5, and PSL(2,8) minimum index 9. The theorem is not used in the excluded dimensions/fields.

By orbit-stabilizer, each scalar-sensitive orbit contains at least

    [G:K] = [G:KZ][KZ:K] = [G:KZ]ℓ ≥ Pℓ

distinct adjacency subsets. Distinct subsets require distinct auxiliary vertices, so |U|≥P Σ ℓ, summing only those ℓ>1. Repeated identical neighborhoods can only increase actual auxiliary count.

Finally, the lcm property implies Σ ℓ≥s(q−1)=Σ_i ℓ_i. Indeed each maximal prime power ℓ_i dividing q−1 divides at least one orbit index ℓ. Assign it to one such orbit. Any orbit with assigned prime powers has index at least their product (they are pairwise coprime), and a product of two or more integers ≥2 is at least their sum, by induction starting from ab≥a+b. For a singleton equality holds, and empty assignments contribute no required lower bound. Sum over all scalar-sensitive orbits to obtain Σℓ≥Σ_i ℓ_i. This establishes |U|≥P s(q−1), matching our construction.

The source's q=3,5, d=2 exact minima use its signed adjacency argument, and ΓL=GL in those prime fields. Our lower proof for general q=3,5,d≥3 is independent but not a priority claim. For d=2,q=7,9,11 the minimum index bound in PSL can be smaller than P, so this proof alone does not cover those cases. The accompanying PGL addendum gives their matching lower bounds. No attempt is made to infer a matching lower merely from our upper construction.

## 4. Novelty scope and sources

The source graph-size model and full evaluation graph are Banerjee's arXiv:2612.40722v1, Theorem 2 and Proposition 1 (verified directly in the source §2). In its full evaluation representation each auxiliary vertex is a nonzero linear form, corresponding to one scalar quotient H={1}. The present main contribution is compression via several coprime-index scalar quotients and exact orbit-index lower bound even when the restriction has a kernel. Its upper bound can be strictly smaller than the source full evaluation size, and the comparison is sharp in all stated parameters. When q−1 is a prime power s(q−1)=q−1 and the older size is sharp by the new broad lower proof. For composite q−1 with at least two distinct prime factors, the sum is strictly smaller than product except the repeated 2 case (not distinct prime-power factors), so improvement is strict.

The fundamental theorem of affine geometry, the minimum index theorem for finite simple projective special linear groups, and elementary cyclic group arithmetic are established tools and credited. Conventional searches on 26 December 2026 for the source exact title/identifier and the scalar quotient graph-size action, yielded the source full evaluation graph and known group theory, not the compressed exact result. This remains provisional priority. No assertion of an efficient factoring reduction, security exploitation, or general graph-isomorphism hardness is made.
