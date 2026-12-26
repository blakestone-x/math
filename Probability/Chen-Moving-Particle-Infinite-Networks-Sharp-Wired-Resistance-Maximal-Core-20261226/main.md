# Exact moving-particle constant on infinite networks is wired resistance

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `2ef63b7246aa9f8f11a1bd76cd7610ea69c48fbd37d8d9e1333fc618ff556c8b`. 


Candidate proof, 26 December 2026. Source Joe P. Chen, *The moving particle lemma for the exclusion process on a weighted graph*, Electronic Communications in Probability 22 (2017), paper 47, DOI 10.1214/17-ECP82, arXiv:1606.01577v4, §1 p2 following (1.9), asks optimality on finite weighted graphs and more broadly on resistance spaces. The finite sharpness is prior: https://www.trureturing.org/research/chen-2017-exclusion-moving-particle-optimality/ gives formal linear-observable converse; Chen's own 2026 rigidity paper arXiv:2611.18483 addresses equality structure on finite graphs. Chen's 2016 lecture slides also mention harmonic equality. We do not claim the finite argument new. The present result identifies the exact boundary condition of the infinite-network constant, and extends it to the full L² form under arbitrary finite per-vertex rates, by coordinate-fiber radial truncation. Conventional targeted prior searches found no matching infinite wired theorem, but priority is provisional. No claim covering arbitrary non-discrete resistance spaces.

## 1. Statement and definitions

Let V be an infinite countable set and c_{uv}=c_{vu}≥0 conductances (u≠v) with finite total rate d(u)=Σ_v c_{uv}<∞ at each vertex. The positive-edge graph is connected. A finite positive-edge path therefore exists between any distinct x,y.

For a real finitely supported function h on V write

 E_el(h)=Σ_{unordered {u,v}} c_{uv}(h(u)−h(v))².

Define the wired effective resistance by

 R_W(x,y)=sup_{h finitely supported, E_el(h)>0} (h(x)−h(y))²/E_el(h).      (1)

It is finite, bounded by the sum of resistances along any finite x–y path by Cauchy–Schwarz, and positive by the test h=1_x. This is the usual wired resistance (Dirichlet boundary at infinity); we verify its finite wiring limit below.

Let μ be any nontrivial probability law on a standard measurable state space, meaning that some measurable function has positive finite variance. Put ν=μ^V, let T_uv swap the coordinates at u,v, and define the product swap Dirichlet energy

 D(f)=1/2 Σ_{unordered {u,v}} c_{uv} ||f∘T_uv−f||²_{L²(ν)},            (2)

possibly infinite, for real square-integrable f. A cylinder observable depends on a finite set of coordinates. Bernoulli(α), 0<α<1, is the exclusion case of the source. The energy is exactly the usual reversible SEP energy; for general iid marks it describes the swap form.

**Theorem.** For every distinct x,y, the least nonnegative constant K such that

 1/2 ||f∘T_xy−f||² ≤ K D(f)                                      (3)

for all square-integrable cylinder observables f is R_W(x,y). The same exact least constant holds for every f∈L²(ν) with D(f)<∞, without requiring bounded rates or any finite-support restriction. The maximal form is precisely the graph-norm closure of cylinder observables.

The sharp constant, unlike the law of marks, depends only on the network; the degenerate iid law would give zero on both sides and is excluded. Finite graph variant is exactly the known ordinary effective-resistance theorem and sharpness.

## 2. Finite product-space inequality (credited)

Chen 2017 Lemma 8, Eq (3.4), states the finite weighted-graph moving-particle inequality for uniform permutations, with the same factor 1/2 as (2)–(3). It directly implies the inequality for every iid mark law on a finite vertex set F.

Indeed fix a deterministic tuple z=(z_v:v∈F) of marks and consider the function on permutations σ given by F_z(σ)=f((z_{σ(v)})_{v∈F}). Right composition by transposition (u v) swaps precisely those coordinate marks. Apply Lemma 8 to F_z and average over z distributed as μ^F. For every fixed permutation, the permuted tuple has law μ^F, so each uniform-permutation averaged squared difference equals the corresponding product-measure squared difference after averaging z. Tonelli justifies this even for unbounded square-integrable f; choose representatives and ignore the null set where one of the finitely many permuted tuples is exceptional. This proves the finite product inequality with ordinary R_eff. This step is a consequence of Chen's credited finite interchange result, not a new independent principle.

## 3. Exact cylinder upper bound by wiring

Fix a cylinder observable f and let S⊂V be finite, containing x,y as well as every coordinate on which f depends. Construct the finite wired network W_S with vertex set S∪{∞}, the original conductances within S, and

 c^S_{u∞}=Σ_{v∉S} c_{uv}, u∈S.

This graph is connected: given a finite path in the infinite network, replace each outside portion by ∞ and erase consecutive repeats. Every edge defining an outside excursion has positive conductance to ∞, and some outside vertex exists and is accessible from S. Conductances summed at ∞ are finite since S is finite.

Give W_S iid marks of law μ, and extend f to this finite product set by ignoring the mark at ∞. The entire Dirichlet energy is exactly the original D(f), not merely bounded. For edges within S this is obvious. For an edge from u∈S to v∉S, the mark at v is independent of all marks in S with law μ. The before-and-after pair of evaluations of f therefore has precisely the same distribution as for swapping u with ∞ in the finite product model. Hence all outside edges incident to u sum to c^S_{u∞} times the finite exchange contribution. Edges entirely outside S make no contribution. Likewise the left side of (3) is unchanged.

The finite theorem hence yields (3) with K=R_eff(W_S;x,y). Subtracting the value of any voltage at ∞ from all finite-network voltages makes that value zero without changing any differences or energy. The remaining voltages are in exact bijection with original graph functions supported in S, and their energies coincide. By the finite-network Dirichlet characterization,

 R_eff(W_S;x,y)=sup_{supp h⊂S, E_el(h)>0} (h(x)−h(y))²/E_el(h) ≤ R_W(x,y).       (4)

This proves the desired upper bound. It also proves that as S increases along any exhaustion containing x,y, these resistances increase to (1), the standard wired limiting network resistance. Crucially neither a reflecting nor freely exhausted network is used. The wiring is exact at the level of a product expectation, not an approximation of the configuration dynamics.

## 4. Sharp lower bound

Choose a centered scalar mark function a with variance σ²∈(0,∞). For every finitely supported h on V define f_h(η)=Σ_v h(v)a(η_v). This is a square-integrable cylinder function. Direct subtraction and independence give

 1/2 ||f_h∘T_uv−f_h||² = σ²(h(u)−h(v))²,       D(f_h)=σ² E_el(h).

Hence every K in (3) must dominate (h(x)−h(y))²/E_el(h) whenever the denominator is positive. Taking the supremum proves K≥R_W, completing the exact cylinder theorem. This is the same linear-observable transfer as the credited finite converse, but the finite-support test class selects the wired, not the free, Dirichlet domain at infinity.

## 5. Full maximal L² domain without bounded rates

For functions f∈L²(ν), the form (2) is closed: each map f↦sqrt(c_uv/2)(f∘T_uv−f) is bounded into L², and their countable direct sum defines a closed operator on its natural finite-square-sum domain (coordinatewise limits preserve each component). The associated graph norm is ||f||²+D(f). We show that cylinder functions are a core of this maximal form even for unbounded total rates, provided the per-vertex rates are finite.

For each finite subset A⊂V, let H_A consist of tensors of mean-zero coordinate functions on A and constants off A, completed in L². The spaces H_A for distinct A are orthogonal, and their Hilbert direct sum is all L²(ν): finite tensor products split into constants plus centered coordinates, and finite-coordinate functions are dense in the countable product L² by the martingale convergence theorem (or the generating cylinder σ-algebra). Write f=Σ_A f_A in this orthogonal decomposition. The operator U_e f=f∘T_e for an edge e is an isometry carrying H_A onto H_{eA}, where eA is the set transformed by the transposition. The component in H_A of U_e f is U_e f_{eA}, and Parseval gives

 D(f)=1/2 Σ_e c_e Σ_A ||U_e f_{eA}−f_A||².                       (5)

For ε>0 write P_{A,ε} for the metric projection onto the closed radius-ε ball centered at zero in H_A. Define r_ε=Σ_A P_{A,ε}(f_A) and f^{(ε)}=f−r_ε. The sum for r_ε converges in L² because each projected norm is at most ||f_A||. The only nonzero components of f^{(ε)} are those with ||f_A||>ε; there are finitely many by square summability. Their support union is finite, so f^{(ε)} is a square-integrable cylinder observable.

Metric projection onto a closed convex set in a real Hilbert space is nonexpansive: if a=P(x), b=P(y), the projection characterization yields ⟨x−a,b−a⟩≤0 and ⟨y−b,a−b⟩≤0; adding gives ||a−b||²≤⟨x−y,a−b⟩≤||x−y||||a−b||. Projection onto a centered ball commutes with any isometry onto another Hilbert space (equivalently P_ε(v)=min(1,ε/||v||)v, with zero treated separately). Hence

 ||U_e P_{eA,ε}(f_{eA})−P_{A,ε}(f_A)||
 =||P_{A,ε}(U_e f_{eA})−P_{A,ε}(f_A)||
 ≤||U_e f_{eA}−f_A||.

For each fixed e,A the left side tends to zero as ε↓0 because both projected norms are ≤ε. Weighted dominated convergence in (5), using D(f)<∞, now gives D(r_ε)→0. Similarly ||r_ε||²→0 by dominated convergence over A, since each projected norm tends to zero and is bounded by ||f_A||. Therefore f^{(ε)}→f in graph norm. No bound on sup_u d(u), no cutoff of edges, no finite-degree chaos truncation, and no stochastic completeness of an associated Markov process is used.

The cylinder inequality passes to the limit since T_xy−I is bounded on L², and the energy norm is continuous in graph norm (it is the norm of the closed direct-sum map defining D). Thus (3) holds for the entire maximal finite-energy space. The linear cylinder lower bound still proves sharpness.

## 6. Strict difference from ordinary free resistance

Let V be the infinite d-regular tree, d≥3, with all conductances one, and x,y adjacent. The free resistance (limit through induced finite connected exhausted networks without identifying boundaries, equivalently supremum voltage quotient in all finite-energy functions) is 1. In every finite connected induced subtree the edge xy is the unique path, hence no parallel route; alternatively the voltage equal to 1 on one component of the tree minus xy and zero on the other has finite energy exactly 1 and unit difference, giving free lower 1, while that single edge gives upper 1.

The wired resistance is 2/d. To verify this directly, remove the edge xy. In either resulting rooted component, every vertex has d−1 descendants. Wire the vertices a distance M from its root into the same common boundary point at infinity for the two components. The resistance r_M from a root to the wire obeys

 r_0=0,  r_{M+1}=(1+r_M)/(d−1),

by d−1 parallel equal series branches. Thus r_M→1/(d−2). Reinstate edge xy; there are two parallel x–y paths, one the edge of resistance 1 and one the two tail networks in series through the common wire with resistance 2r_M. The wired finite network corresponding to the support of all vertices of depth <M in the two components is precisely this reduction. Its resistance is 2r_M/(1+2r_M)→2/d. Equation (4) confirms this is exactly R_W.

Thus the sharp moving-particle constant is 2/d, strictly less than the free value 1, already on a bounded-degree unit-conductance transient tree. The discrepancy grows with degree. Even if one chooses the conventional free resistance form on the infinite graph, it does not produce the optimal coefficient for local swap observables. The finite theorem alone does not distinguish these boundary conventions.

## 7. Scope and prior

- Source: J. P. Chen, ECP 22 (2017), Theorem 1 and p2 (1.9) conjecture, Lemma 8 Eq (3.4) exact finite interchange inequality, https://arxiv.org/pdf/1606.01577v4.
- Finite optimality already formally proved via linear occupation observables: https://www.trureturing.org/research/chen-2017-exclusion-moving-particle-optimality/ . Chen's finite equality classification: *Rigidity of the moving particle lemma for the interchange process*, arXiv:2611.18483, https://arxiv.org/abs/2611.18483 . Those results are not claimed here.
- Conventional electrical-network wired/free distinction is classical. The statement (4) derives the standard wired characterization directly rather than asserting the distinction is new.
- Direct source/title and focused search for "moving particle lemma" + wired resistance, infinite network, cylinder observables returned the finite papers and traditional resistance references, not the exact infinite product-swap theorem. Specialist archive coverage limited. The live user's repository exact source identifier search returned no results before this work; recheck before release.
- The theorem answers a concrete noncompact network version of the broader resistance-space agenda, not the full continuum question. It is valid independently of constructing a stochastic process for every countable unbounded-rate network; it is a precise statement of the quadratic form. The per-vertex summability hypothesis suffices for finite-energy cylinders, and the radial support-fiber cutoff gives the maximal-domain core for all these rates. No stochastic hydrodynamic conclusion or classification of all equality observables is asserted.
