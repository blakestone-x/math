# Exact minimum uncolored simple graph size for prescribed natural finite-field linear and semilinear actions

Frozen candidate 2026-12-29, independent new proof. Primary: Avah Banerjee, "Symmetry oracles for integer factoring: reductions and sharp graph-size bounds", arXiv:2612.40722v1, submitted December 24, 2026, https://arxiv.org/html/2612.40722v1, §2 and Theorem 2. Banerjee proves exact minimum 2(q^d−1) for q=3,5 and d≥2 and constructs a graph of that size inducing ΓL(d,q) for every odd prime power q. The result below extends this particular prescribed-action graph size problem, not the separate arithmetic-symmetry-oracle-to-GI problem. It credits Banerjee's opposite-pair column rank and evaluation graph as the starting points. No first-priority or external acceptance claim.

## 1. Statement and scope

Let q be a prime power, d≥2, V=F_q^d, and X=V\{0}, |X|=N=q^d−1. A finite simple undirected uncolored graph Γ on a vertex set containing X realizes a permutation group G on X if X is invariant under every graph automorphism and the group of restrictions Aut(Γ)|_X is exactly G. This is Banerjee's §3 definition; arbitrary kernels of restriction, arbitrary auxiliary edges, and disconnected graphs are permitted in the minimum.

For q≥3, factor b=q−1 as the product of its distinct prime powers m_i=p_i^{a_i}, i=1,…,r. Put L=N/b and D(b)=Σ_i m_i. Then:

(a) The exact minimum order realizing ΓL(d,q) is N+L D(q−1).

(b) The same exact minimum holds for GL(d,q) for every q≥3 except q=4. In the exceptional case this argument proves 2N≤min order≤3N for GL(d,4), not exactness.

(c) For q=2, ΓL=GL. For d≥3 the exact minimum is 2N. For d=2 it is N=3 (the whole symmetric group on the three nonzero vectors).

All stated exact minima have connected uncolored simple witnesses with unique extensions of prescribed permutations. Lower bounds apply to any realization under the definition above, including arbitrary restriction kernel. If q−1 is a prime power then (a),(b) recover 2N (including the known q=3,5). Whenever q−1 has at least two prime factors, D(b)<b, so the construction is strictly smaller than Banerjee's single evaluation-layer graph. Example q=7: N+5N/6, rather than 2N. For q=13: D(12)=4+3=7, so N+7N/12.

## 2. General lower bound for q≥3

Suppose Γ realizes either GL(d,q) or ΓL(d,q), so every linear map has at least one graph-automorphism extension. Write U=V(Γ)\X, k=|U|, and C_x∈{0,1}^U for the incidence row of a vector vertex x with all auxiliary vertices. Treat these as complex row vectors; use the ordinary Hermitian inner product.

### 2.1. The scalar subgroup must act faithfully on the row family

Let t∈F_q^*, t≠1. If C_{tx}=C_x for every x∈X, consider the permutation τ multiplying vectors in one fixed projective line (one-dimensional linear subspace minus zero) by t, fixing every other vertex of Γ, in particular all auxiliary vertices. It preserves all within-line edges: adjacency on that line is invariant under the global scalar t, and all endpoints in that line are multiplied by t. It preserves between-line edges: any ordered pair of independent vectors can be carried to any other such pair by a linear map, hence these edges are constant over independent pairs. All cross incidences to U are preserved by the assumed row equalities, and auxiliary edges are untouched.

Thus τ is an automorphism. It is not semilinear (nor linear): choose x on the moved line and y independent of x, so that y and x+y are outside the moved line and fixed. Additivity would require τ(x+y)=τ(x)+τ(y)=tx+y≠x+y. Contradiction. Therefore no nonidentity scalar fixes every incidence row.

### 2.2. Fourier rows and nonzero full prime-power frequencies

Let \widehat{F_q^*} be the complex characters of its cyclic multiplicative group. For any character χ and nonzero x define
F_χ(x)=Σ_{a∈F_q^*} χ(a) C_{ax}.
The inverse finite Fourier formula holds componentwise. For any t∈F_q^*,
F_χ(tx)=χ(t)^{-1} F_χ(x).

Fix one of the full prime-power divisors m_i=p_i^{a_i} of b, and an element t_i of order p_i. If every F_χ(x) were zero for all x and characters χ with m_i dividing ord(χ), then every nonzero Fourier row would have character order whose p_i part is at most p_i^{a_i−1}, and χ(t_i)=1. Fourier inversion would give C_{t_i x}=C_x for all x, contradicting §2.1. Hence choose a character χ_i with ord(χ_i) divisible by m_i and a vector with F_{χ_i}(x)≠0.

For such χ_i, the same row is nonzero for every choice of x: linear transitivity on nonzero vectors and graph extension permute U, preserving the norm. If x,y represent distinct projective lines, they are independent. A linear map may send x→t x and y→y for an arbitrary t∈F_q^*, and extend to a graph automorphism. Its induced permutation operator on C^U sends F_χ(x) to F_χ(tx)=χ(t)^{-1}F_χ(x) and fixes F_χ(y). Choose t with χ(t)≠1; inner-product invariance forces these two Fourier rows orthogonal. Therefore the L rows indexed by one representative per projective line are nonzero mutually orthogonal, and span an L-dimensional subspace.

### 2.3. One eigenvector per eligible auxiliary permutation cycle

Fix a primitive scalar g generating F_q^* and choose one graph-automorphism lift of gI. Its permutation operator T on C^U sends C_x to C_{gx}, with the convention that T permutes coordinate indicator vectors by the auxiliary restriction. Thus all F_χ(x) lie in the eigenspace of T with eigenvalue χ(g)^{-1}. The eigenspace for any root of unity of order h has dimension exactly the number of cycles of T on U whose lengths are divisible by h: each length-j cyclic permutation contributes one such eigenvector if h|j and none otherwise.

No assumption that this lift has order b is needed. Its order may be larger because of arbitrary graph restriction kernel; the actual auxiliary cycles have arbitrary lengths j. For each i, §2.2 gives an L-dimensional subspace in an eigenspace of eigenvalue order divisible by m_i. Hence at least L distinct cycles of T have lengths divisible by m_i.

For any positive integer cycle length j, let I(j)={i:m_i|j}. Because the m_i are pairwise coprime integers at least two,
j≥∏_{i∈I(j)}m_i≥Σ_{i∈I(j)}m_i,
with empty sum zero. For a nonempty collection of at least two coprime integers the product exceeds the sum (initial factors at least 2 and 3; induct on the number); equality for a singleton is allowed. Summing over actual permutation cycles gives
k=Σ_cycles j ≥Σ_i m_i #{cycles with m_i|j} ≥ L Σ_i m_i.
This proves all lower bounds for q≥3, with no assumption on distinct incidence patterns, size of the kernel, auxiliary graph structure, or a faithful action of the original scalar group on U separate from a lift. It also explains why additively combining prime-power sizes rather than requiring a single q−1-cycle is sharp.

## 3. Modular evaluation-layer construction for q≥3

For every i let H_i be the subgroup of F_q^* of index m_i. Since the indices are the full distinct prime-power factors, ∩_i H_i={1}. Write h_i=|H_i|=b/m_i.

For each i take an auxiliary copy Y_i of (V^*\{0})/H_i, i.e. nonzero linear forms with equivalence f∼cf for c∈H_i. Its cardinality is N/h_i=L m_i. The graph has disjoint vertex classes X and Y_1,…,Y_r. Join a vector x to a form class [f]_i precisely if f(x)∈H_i. This is well-defined because H_i is a subgroup. No edges join two auxiliary vertices (whether same class or different classes). Inside X join x to gx (unordered) for every x, with g a fixed primitive field element, so every projective fiber is a cycle of length b if b≥3; if b=2 it is one edge. Write δ=2 for b≥3, δ=1 for b=2.

Every X vertex has exactly q^{d−1} neighbors in each Y_i: among the N nonzero forms h_i q^{d−1} evaluate at x into H_i, and each class contains h_i forms. Every Y_i vertex has exactly h_i q^{d−1} X-neighbors, since each nonzero target value has q^{d−1} preimages. Hence
deg(x)=r q^{d−1}+δ, deg([f]_i)=h_i q^{d−1}.
As 0<δ<q^{d−1} for q≥3,d≥2, these distinguish X from all auxiliaries; distinct h_i distinguish the Y_i from each other. This is an uncolored graph whose prescribed classes are invariant by internal degree, with no added marker vertices.

### 3.1. Recover the underlying projective directions of forms graph-theoretically

Fix i. The neighbor set of [f]_i consists of x with f(x) in one nonzero multiplicative coset of H_i when the projective direction of f is fixed. If f,g are proportional but not H_i-equivalent, their neighbor sets are disjoint. If f,g are independent linear forms, the map (f,g):V→F_q² is surjective; their neighbor sets intersect in h_i² q^{d−2}>0 points (all nonzero). Thus within Y_i the graph of disjointness of X-neighbor sets is a disjoint union of complete graphs of size m_i≥2, one for each projective direction of nonzero forms. Any graph automorphism preserves these blocks.

The union of the X-neighbor sets of a direction block is precisely X\ker(f). Consequently a block in Y_i and one in Y_j represent the same direction if and only if the two unions are equal. The graph automatically aligns blocks across layers without auxiliary-auxiliary edges. Distinct directions have distinct kernels.

### 3.2. Recover every affine hyperplane avoiding the origin

Fix a direction f, with class labels across all Y_i. Take one neighbor set from each direction block. The intersection condition is f(x)∈ a_i H_i for each i, for some coset representatives a_i∈F_q^*. The map
F_q^*→∏_i F_q^*/H_i
is injective since the common kernel is trivial, and bijective since both cardinalities equal ∏m_i=b. Therefore any collection of these cosets has intersection exactly one nonzero scalar c. The intersection of the corresponding neighbor sets is exactly {x:f(x)=c}. Conversely every such level appears. For r=1, this reduces to the direct evaluation graph with H_1={1}.

Every graph automorphism thus permutes all affine hyperplanes avoiding 0 on X. Extend its restriction P by P(0)=0. For any parallel family through nonzero levels, its q−1 disjoint affine hyperplanes avoiding 0 map to q−1 disjoint affine hyperplanes avoiding 0. Disjoint affine hyperplanes in an affine space of dimension at least two are parallel. Their complement is the unique remaining level, the hyperplane through zero. Thus P also permutes all linear hyperplanes and hence all affine hyperplanes. It preserves affine subspaces as intersections of hyperplanes, and preserves their dimensions by cardinalities. In particular it preserves lines and planes, and parallelism (disjoint coplanar lines stay disjoint coplanar). The fundamental theorem of affine geometry gives P semilinear since P fixes zero and d≥2. For completeness, for independent x,y the parallelogram construction yields P(x+y)=P(x)+P(y). For proportional nonzero x,y with x+y nonzero, compare expansions at x+y+z for independent z. For x+y=0, independent z gives P(z)=P((-x)+(x+z))=P(-x)+P(x)+P(z) (the indicated pairs are independent), and hence additivity also there. Write P(ax)=σ_x(a)P(x). Applying additivity to independent x,y and scalars a shows σ_x=σ_y=σ_{x+y}; compare proportional vectors with another independent vector. The common σ is additive and multiplicative by applying P to (a+b)x and a(bx), bijective and fixes 1, hence a field automorphism. This is the same affine-reconstruction principle used by Banerjee's §§2.1–2.2, extended here to recover the affine hyperplanes from the separate multiplicative-quotient layers.

### 3.3. Field automorphisms and exact target group

Every invertible σ-semilinear map P on V induces permutations of Y_i by [f]_i↦[σ∘f∘P^{-1}]_i, because σ preserves the unique subgroup H_i and maps nonzero forms to nonzero forms. These preserve all vector–auxiliary edges; conversely the full incidence subgraph without inside-X edges has no other induced maps by §3.2. Its auxiliary extension is unique since each neighbor set identifies one form class from its direction and a multiplicative coset; if two distinct directions, the neighbor sets cannot agree because their intersection size h_i² q^{d−2} is strictly less than h_i q^{d−1} (h_i<q).

Inside-X primitive-cycle edges are preserved by P exactly when σ(g)∈{g,g^{-1}} (for b=2, these are one element). For q=p^e with e=1 this is automatic. For e>1 every nonidentity σ is a Frobenius power g↦g^{p^j}, 1≤j≤e−1. The exponent p^j lies between 2 and q/p; it is not 1 mod b. It can be −1 mod b only if p^j=q−2; since p^j≤q/p, this requires q≤4 for p=2, or q≤3 for p≥3. The only such field with e>1 is q=4, where indeed 2≡−1 mod3. Therefore for every q≥3 except 4 the primitive edges eliminate all nontrivial σ; the graph realizes GL(d,q) exactly, with unique extensions. At q=4 this graph realizes ΓL(d,4) exactly, not GL.

To realize ΓL for all q≥3 without the above restriction, replace the primitive-cycle edges within X by all edges within each same projective fiber, i.e. make each fiber a clique K_b. Then deg(x)=r q^{d−1}+b−1 also distinguishes X (0<b−1<q^{d−1}); all ΓL maps preserve these cliques, and §3.2 excludes any larger action.

Graph connectedness: independent vector pairs have a common neighbor in any one layer by choosing a form evaluating to 1 on both. For a proportional pair choose an independent third vector and connect through it. Every auxiliary vertex has neighbors. These constructions have exactly N+Σ_i Lm_i vertices. Combined with §2, this proves (a),(b) except the stated q=4 GL gap.

## 4. Explicit GL(d,4) upper 3N, not asserted optimal

Take X and two distinct copies Y,Z of nonzero linear forms. Make X and Z cliques, Y independent. Join x to both form copies when f(x)=1. Join f in Y to g f in Z, where g generates F_4^*. These last edges form one perfect matching. Degrees of X, Y, Z respectively are N−1+2q^{d−1}, q^{d−1}+1, N−1+q^{d−1}+1, pairwise distinct for d≥2, q=4. Thus all classes invariant. By the direct evaluation incidence, each restriction on X is semilinear P, and its action on each of the two form copies is uniquely f↦σ∘ f∘P^{-1}. The cross matching is preserved exactly when σ(g)=g, so σ is trivial. Every GL map extends uniquely. This connected uncolored graph realizes GL(d,4) on 3N vertices. The general lower bound is 2N, leaving the precise value open in this proof and not claimed settled.

## 5. Binary field: sharp rank bound without the scalar group

For q=2,d≥3, GL(d,2) is 2-transitive on X because every distinct pair is independent. The internal induced graph on X is therefore complete or edgeless. If every incidence row C_x were identical, then every permutation of X extends by identity on the auxiliaries, giving a forbidden nonlinear permutation. For example a transposition of two distinct vectors x,y fixing every other vector is not linear: choose z outside span(x,y), then x+z and z are fixed while their difference x is moved. So the rows are not all identical.

The real Gram matrix CC^T of row vectors is invariant under the GL permutation action. 2-transitivity implies that it has one common diagonal value a and common off-diagonal value c. Nonidentical rows imply a−c>0, from squared distances between two rows. On the N−1 dimensional zero-sum subspace of R^X it acts by a−c, so the linear span of row differences has dimension N−1. Each incidence row has the same sum by transitivity, hence row differences lie in the zero-sum subspace of R^U, dimension k−1. Therefore k≥N.

The direct evaluation graph on X and Y=V^*\{0} with edges f(x)=1 and a complete graph inside X (Y independent) has distinct degrees and order 2N. Since q=2 all affine hyperplanes avoiding zero are evaluation sets; complements and intersections recover all affine subspaces as above. The induced map on X is additive and hence linear; every linear map extends uniquely. It is connected. This proves the sharp binary d≥3 bound. For d=2, GL(2,2)=S_3, and K_3 already realizes it without auxiliaries.

## 6. Prior screen and audit scope

Direct source latest arXiv:2612.40722v1 §2.3 explicitly restricts the signed rank argument to q=3,5; §2.1–2.2 Proposition1 gives the 2N evaluation construction for odd prime powers (GL for prime, ΓL in general), and Remark5 expressly does not assert a binary lower bound beyond the q=2,d=2 exception. The current candidate credits Banerjee's result in those cases and the affine-hyperplane incidence construction itself. The new sharp formula uses the prime-power partition of the multiplicative group, distinct quotient evaluation layers, and a Fourier-rank allocation across all cyclic auxiliary orbits; the primitive-edge field-automorphism removal is an additional construction improvement.

Classical sources explicitly inherited: Jaffke–de Oliveira Oliveira–Tiwary (2020) prescribed permutation-group graph embedding (versus abstract Frucht realization), Nica (2017) finite-field unimodular graph, Qiao–Du–Koolen (2016) affine hyperplane incidence, fundamental theorem of affine geometry, and classical minimum faithful permutation degree of a cyclic group (sum of its prime-power factors). The new lower multiplies that last quantity by the number of projective lines and handles arbitrary restriction kernels, rather than assuming a faithful group action on the auxiliaries.

Direct live WRS 13,749 papers: source ID2612.40722 zero, semilinear graph11 unrelated, prescribed linear action30 broad and no apparent exact match in reviewed hits. Diderot330 exact prescribed linear action zero. Conventional source and aliases produced Banerjee's current paper and unrelated group action/abstract embedding references; no matching prime-power formula found. Other archives/indexing are not exhaustive. No historical first-solution assertion. Source itself does not formulate a separately numbered all-q conjecture, so report this as a substantive generalization/sharp classification of its stated minimization framework, not a claimed solution of the source's main factoring question.

Independent review requests: (i) Fourier orientation and order-p character kernel exactly; (ii) auxiliary lift arbitrary order and repeated column patterns; (iii) local projective-fiber scalar rotation edges; (iv) coset layers and exact degrees; (v) affine reconstruction including d=2, q=2; (vi) primitive Frobenius exception and exact GL(d,4) bounds. No public changes.
