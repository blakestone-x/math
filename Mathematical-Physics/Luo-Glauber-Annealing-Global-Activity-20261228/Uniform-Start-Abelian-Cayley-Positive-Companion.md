# Positive two-update Glauber activity on all abelian Cayley graphs and Cartesian complete/cycle products from uniform start

Candidate 2026-12-28, independent review required. Same program as global Eq39 counterexample and sharp 9/16 envelope, no separate named count. Source Luo–Zhen–Liu–Ebler–Dahlsten PRE108 054119, arXiv:2311.10424v1 https://arxiv.org/html/2311.10424 §IV.1 Eqs30–32, §IV.2 Eq33 and Eq39–40. Their general activity conjecture is false even cubic as separately audited, while this positive theorem explains why its disproof does not automatically carry to SK/Ising configuration hypercubes. Prior TrueTuring local-passivity Eq41 and energy-order Eq50 failures separately credited in parent. Direct source/current conventional searches found no exact abelian Cayley or Cartesian product uniform two-step statement; priority provisional, no new general Glauber property asserted.

## 1. Statement

Let G be a finite undirected simple regular graph with degree d≥1. Suppose either:
(i) G is an undirected Cayley graph of any finite abelian group with a symmetric generating set excluding identity; or
(ii) G is a Cartesian product of finitely many regular graphs each of degree at most two or a complete graph (one-vertex factors allowed).
More generally (i) includes graphs formed by pairwise commuting fixed-point-free involutions with distinct neighbors at each vertex, even if disconnected.

Choose arbitrary real energies on vertices. Start from the uniform distribution, i.e. inverse temperature β0=0. Execute two source Glauber updates at arbitrary nonnegative finite β1,β2, not necessarily ordered. Then A1=1/2 and A2≤1/2, where A1,A2 are actual accepted jump probabilities for the first and second updates. Hence the actual two-step average≤1/2. If G connected, nonconstant energy, and both β positive, then A2<1/2. This is only a two-update theorem from uniform start (infinite temperature), no claim for strictly positive starting inverse temperature or for arbitrary later history. It covers arbitrary energy functions on spin-flip hypercubes but not their entire cooling runs.

## 2. Reduction to divergence pairing

For odd increasing functions φ,ψ define D_φ(v)=Σ_{w~v}φ(E_v−E_w), D_ψ analogously. For Glauber φ(x)=tanh(β1 x/2), ψ(x)=tanh(β2 x/2). They are odd nondecreasing for β≥0, strictly increasing when β>0. We prove ⟨D_φ,D_ψ⟩≥0 for the graph classes above and any such odd nondecreasing functions.

Indeed outgoing acceptance probability at v is a_φ(v)=(1+D_φ(v)/d)/2. Sum over v D_φ=0 by antisymmetry. As opposite directed acceptances sum one and the proposal is uniform among d neighbors, first update sends the uniform law to p1(v)=(1−D_φ(v)/d)/N, N=|V|. The second actual activity is
 A2=1/2−⟨D_φ,D_ψ⟩/(2Nd²).
A1=1/2. Thus nonnegative pairing suffices; strict pairing proves strict A2.

## 3. Local square sign identity

Orient a 4-cycle cyclically; label raw energy differences x1,x2,x3,x4 along oriented edges, so Σ x_i=0. Write f_i=φ(x_i),g_i=ψ(x_i). At each vertex take the cross terms between its two incident edges, f outgoing along one times g outgoing along the other plus reversed assignment. Since the two neighboring cycle edges oriented along and against the outgoing directions, summing these cross terms at the four vertices gives
 −Σ_cyclic (f_i g_{i+1}+f_{i+1}g_i)
 =−[(f1+f3)(g2+g4)+(f2+f4)(g1+g3)] ≥ 0.
For any odd nondecreasing φ, if a+b≥0 then a≥−b, so φ(a)+φ(b)≥0; likewise ≤0 for a+b≤0. The opposite-edge raw sums x1+x3 and x2+x4 negate each other, hence each displayed product is nonpositive. No monotonicity of energy around square required.

## 4. Abelian Cayley graphs

Use additive group notation. Partition the symmetric generating set into inverse classes C={a,−a}; when a=−a this is a singleton. Define D_{φ,C}(v)=Σ_{s∈C}φ(E_v−E_{v+s}). The within-class contribution Σ_v D_{φ,C}D_{ψ,C} is nonnegative pointwise. For singleton it is a product of same-argument odd nondecreasing functions. For a pair of directions, if the two raw differences at v sum positive, negative, or zero, the corresponding φ and ψ sums have that weak sign by the argument in §3. Thus product nonnegative.

For two distinct inverse classes C={a,−a}, T={b,−b}, consider for each basepoint v the square v,v+a,v+a+b,v+b. These vertices are all distinct because neither generator zero, a≠±b, and group operation regular. Their edges in cyclic order alternate the classes. Apply §3 to the cross contribution of its two incident square edges at each vertex. Summing over all basepoints v counts exactly all cross terms
 Σ_w [D_{φ,C}(w)D_{ψ,T}(w)+D_{ψ,C}(w)D_{φ,T}(w)],
multiplied by a positive factor e_C e_T where e_C=2 if a=−a and e_C=1 otherwise, similarly for b. To verify multiplicities, the four corners of square at base v use at their respective vertices the signed pairs (a,b), (−a,b), (−a,−b), (a,−b). As v runs over group every vertex occurs once in each fixed corner role, so each of four sign pairs contributes once; if an inverse pair degenerates to singleton the duplicated sign choices contribute the stated factor. Repeated geometric 4-cycles under additional group relations do not matter because we sum labeled basepoint squares and count each analytic term directly. The nonnegativity in §3 therefore implies each pair-of-class contribution is nonnegative.

Sum all within/cross classes. If connected and energies nonconstant, there is an edge in some class with nonzero raw difference. For singleton class the two endpoints give positive within-class terms when functions strict. For a two-element class, its edges form disjoint cycles of length ord(a)≥3. On a cycle containing nonconstant energy, choose a vertex of maximum energy adjacent to a strictly lower value (exists by connectedness of that cycle); both raw differences there are nonnegative with at least one positive, so within-class product strictly positive. Hence total strictly positive. The same square proof directly works for any commuting involutive maps with pairwise distinct neighbors and no fixed points: two different involutions give four distinct vertices and partition vertex set into square orbits; all within- and cross-term positivity follows. On hypercube Q_d the singleton directions are coordinate flips. No representation-dependent graph assertion.

## 5. Cartesian product closure

Suppose two regular graphs each have nonnegative divergence pairing for every real energy assignment and arbitrary odd nondecreasing φ,ψ. Then their Cartesian product has this property. Decompose D into the two coordinate contributions. Each within-factor pairing is nonnegative by summing across fixed other-coordinate fibers. Mixed-factor terms group exactly by product squares: for every pair of edges (one from each factor) the four vertices form a square, and every cross-factor incident pair at a vertex occurs in precisely one such square. Apply §3 to this square's four corner contributions. Thus nonnegative. Induct for finitely many factors.

Regular degree-zero/one/two graphs have property pointwise: at most two raw differences, signs of φ and ψ sums agree weakly with their total, as §3. Complete graphs have property for a different reason: on a clique of n vertices, D_φ(v)=Σ_{w}φ(E_v−E_w) including harmless w=v, so it is nondecreasing as a function of E_v on the common energy multiset. D_ψ has same order and both vectors sum zero. Therefore Σ_v D_φ D_ψ=(1/(2n))Σ_{u,v}(D_φ(u)−D_φ(v))(D_ψ(u)−D_ψ(v))≥0. This covers all Cartesian products of complete graphs (Hamming graphs), cycles and edges, and products thereof. For strictness under connected nonconstant energy, some fiber is nonconstant because any nonconstant connected landscape has an edge with nonzero difference. In degree≤2 fiber a maximal-energy vertex adjacent to lower energy gives positive pairing, just as above. In clique fiber both strictly increasing functions yield positive difference for a distinct energy pair, ensuring strict pairing. Cross terms nonnegative, so total strict.

Sharp 1/2 attained for constant energies (or if either inverse temperature zero), consistent with uniform law or acceptance half. This proof is algebraic and fully finite, imposes no physical model beyond literal source Glauber rule. It does not address positive starting inverse temperature, where the uniform pairing identity changes into Gibbs-weighted net-current divergence, or third/later steps. No first world-priority claim.