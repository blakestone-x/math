# Growing balanced complete multipartite thresholds in random prime Cayley sum graphs
2026-12-22. Primary Joos–Larkin–Mattos arXiv:2612.35498v1, https://arxiv.org/html/2612.35498v1 Theorems1.1 (growing cliques) and1.3 (growing complete bipartite); Remark2.5 identifies where graph structure enters their rank proof. New balanced multipartite extension uses their method, with exact rank proof and all uniformity checks. Targeted prior search no matching result; novelty provisional, method explicitly credited. Independent cold audit requested.

**Theorem.** Fix integer k≥3. For any positive integer t=t(n) with t=o(log n) as odd prime n→∞, the threshold in random Cayley sum graph Γ_p on F_n for containing the balanced complete k-partite graph H=K_{t,...,t} is
p0=n^{-2/((k−1)t)}.
This equals the Erdős–Rényi threshold exponent v(H)/e(H) (comparison not needed in proof). Holds for t fixed or growing; constants may depend on fixed k. We do NOT claim uniform in k growing unless otherwise addressed. This extends primary beyond its clique and bipartite classes.

Put v=kt, E=binom(k,2)t², ρ=E/v=(k−1)t/2, regular degree2ρ. Graph is connected nonbipartite and edge-transitive. Each edge-sum color class is a matching.

## 1 Collision-rank lemma (extension of their Lemma2.2)
For ANY partition Π of edges of H into m nonempty matchings, the span of differences e_i+e_j−e_a−e_b over same-class edges has dimension at least v(E−m)/E. (Ordinary real or rational rank.)

Proof: Use z_{ij}=(e_i+e_j)/sqrt2, unit edge vectors, and U=span of within-class differences. U⊥all-ones. For unit u∈U,
Σ_{ij∈E(H)} <z_ij,u>²
= (1/2)Σ_{ij∈E(H)}(u_i+u_j)²
= ρ Σ_i u_i² +(Σ_i u_i)²/2 − (1/2)Σ_{parts V_a}(Σ_{i∈V_a}u_i)²
≤ρ.
Here complete multipartite supplies exactly the cross-part quadratic identity; this is the new extension of JLM (7). Sum over orthonormal basis U gives T=Σ_e ||P_U z_e||²≤ρ dimU. Within matching class C, z_e mutually orthogonal unit, and P_U z_e−P_U z_f=z_e−z_f, squared norm2. Pairwise squared distance identity yields |C|(|C|−1) ≤ |C| Σ_e∈C ||P_U z_e||² after dropping nonnegative squared sum. Thus Σ_C(|C|−1)=E−m≤T. Rearrange.

## 2 Uniform counting and 0-statement
We adapt JLM Lemma2.4 and Theorem2.1 explicitly for this H. Let X_m be ordered distinct F_n vertex tuples having exactly m edge sums; each induces matching partition Π_x. Set s=ceil(v(E−m)/E). Each tuple annihilates at least s independent integral collision rows over Q. Every independent s×v matrix B of collision rows has some nonzero s-minor of absolute determinant ≤2^s by Hadamard (rows consist of +1,+1,−1,−1 since same-class edges disjoint). Since v=o(log n), 2^s≤2^v<n eventually, so rank over F_n remains s and kernel has n^{v−s} tuples. At most E^{2s} ordered matrices (each row determined by ordered edge pair).

For a fixed x∈X_m, count independent matrices B annihilating x: after selecting j<s independent rows, refine Π_x by declaring e,f same iff in same original class and e_e−e_f in the span of chosen rows, where e_e=e_i+e_j. This is again matching partition Π_j. Its collision span contained in selected row space; Section1 gives |Π_j|≥E−jE/v. If t_C is number of refined pieces of original class C, choose one representative edge per piece. Pair each two reps in C to get a new independent collision vector; these rows distinct across unordered pairs (ordered canonically). Count ≥Σ_C binom(t_C,2)≥(|Π_j|−m)²/(2m) by Cauchy and |Π_j|≥m. Since s−1<v(E−m)/E, for j≤s−2,
|Π_j|−m> (E/v)(s−1−j).
At last step j=s−1 at least one new independent row exists by original rank lemma. Thus number of ordered matrices for x at least
[(E/v)²/(2m)]^{s−1}((s−1)!)² ≥ [E² s²/(128 v² m)]^{s−1},
using (s−1)!≥(s/8)^{s−1}, valid also s=1. Put z=s²/(128v²m)≤1, so this lower bound ≥E^{2s−2} z^s. Double-count matrix–tuple pairs:
|X_m| ≤ E²(128 v² m/s²)^s n^{v−s} ≤ (2^{13} m)^v n^{v−s}
using E²≤2^{4v}, m^s≤m^v, (v/s)²ˢ≤2^{2v} (same elementary JLM estimates). For s=0 (m=E), trivial |X_m|≤n^v suffices.

Every unlabelled copy of H corresponds to exactly |Aut(H)| labelings of that edge subgraph. Here |Aut H|≥(t!)^k≥(t/euler_e)^v=(v/(k euler_e))^v. Therefore the number S_H(m) of copies with m color values satisfies
|S_H(m)|≤(C k m/v)^v n^{v m/E}
for universal C (e.g. 2^13 euler_e), since v−s≤v m/E. This is direct JLM Theorem2.1 generalization with k factor from automorphism lower bound.

Now let p=h n^{-v/E}, h→0. Every m with copy has m≥Δ(H)=(k−1)t≥v/2. Since k fixed, (C k m/v)^v≤exp(O_k(m)) (use log(m/v)≤m/v and v≤2m). Expected copy count ≤Σ_{m≥Δ} exp(O_k(m)) h^m=o(1) by geometric sum. Markov proves 0-statement, uniformly for t=o(log n).

## 3 Uniform 1-statement
Use rainbow ordered distinct label tuples X. Generic count |X|=(1−o(1))n^v uniformly since at most O(v²+E²)=o(n) forbidden nontrivial linear equalities of dimension v−1. Let Z count those with all E distinct sums selected, E Z=|X|p^E.

For any edge subset J, signless incidence row rank r_J over F_n (odd characteristic) satisfies r_J≥v |J|/E=|J|/ρ by automorphism averaging: full signless incidence rank v because connected graph has triangle and odd characteristic, so choose independent row basis of size v, then random automorphism sends each edge to uniform edge by edge-transitivity. Its intersection with J independent, expected size v|J|/E. This is JLM Lemma3.1 proof valid here.

For fixed x∈X, rainbow y with overlap on exactly edges J of y has ≤E^{r_J} n^{v−r_J} possibilities: assign those r_J independent row values from x palette (at most E choices per row), solve full-rank linear equations. Count subsets J of rank r≥1: choose row basis r of its edges (≤binom(E,r)), and J lies in row-span closure F_R with rank r, hence ≤ρr edges. Therefore at most binom(E,r)2^{ρr} such J. Disjoint palettes independent, overlapping probability ≤p^{2E−|J|}. For fixed x sum bound then normalized variance:
Var Z/(E Z)² ≤ (n^v/|X|) Σ_{r≥1} (2^ρ E²/(n p^ρ))^r.
Absolute constant1 per binomial upper E^r. Write p=f n^{-1/ρ}, f→∞. Then base is (2/f)^ρ E²→0: if t bounded (thus ρ bounded≥1) immediate, if t unbounded E polynomial in ρ and log f→∞. Geometric sum→0, second moment gives Z>0 w.h.p. This is uniform growing H. QED.

## Scope
JLM's actual cited methodology exactly supplies collision-matrix counting and automorphism-rank averaging for their classes; here we prove needed regular multipartite spectral inequality and check uniform automorphism factor. Fixed k essential in 0-statement as written, no uniform k→∞ claim. For fixed t and k variable one might exploit better rank or counting; separate open extension. Primary search exact phrases random Cayley sum complete multipartite thresholds returned no direct prior; still provisional novelty. No claim of stated conjecture resolution. Independent cold audit requested.

## Additional uniform regime: fixed part size t, varying number of parts k
The same threshold is valid whenever min(k,t) is bounded and v=kt=o(log n), even if k→∞ and t fixed (including cocktail-party graphs t=2). Section3 1-statement already uniform in both: v/E=1/ρ, ρ≥v/3 and E=O(ρ²) for k≥3, so base (2/f)^ρ E²→0 for f→∞. Rank lemma and all minor conditions uniform.

For 0-statement with bounded t, count vertex SETS A of size v which admit a balanced k-partition with exactly m distinct sums on the cross edges, not copies. Every one of the v! ordered tuples x representing such a set has some witness partition on its coordinate positions; choose one witness for each x, whose cross-edge graph H_x is a permuted copy of H. Sections1–2 collision-rank and independent-row multiplicity counts apply to H_x with same v,E. Count all ordered collision matrices B across COMPLETE graph K_v (not only a fixed H): at most binom(v,2)^{2s}. Since binom(v,2)/E≤k/(k−1)≤3/2 for k≥3, replacing E^{2s} by this factor costs ≤(3/2)^{2v}. Every B has F_n rank s as before. Double counting all x with chosen witness gives at most (C m)^v n^{v-s} ordered tuples, even though chosen witness may vary. Divide by v!≥(v/euler_e)^v (NOT H automorphism) to get number of vertex sets ≤(C' m/v)^v n^{v m/E}. No need to count partitions in the matrix step: one per x suffices, all x count once and rows anywhere.

For any such A, let R_A be full restricted pair sumset. The chosen witness has m cross sums, and exactly k binom(t,2)=v(t−1)/2 missing intra-part edges; hence |R_A|≤m+v(t−1)/2≤t m (since m≥(k−1)t≥v/2). Every possible cross palette of cardinality m for that A is an m-subset of R_A, at most binom(t m,m)≤(euler_e t)^m possibilities. Thus chance some such palette selected is ≤(euler_e t)^m p^m, union bound over all A,m. For bounded t, absorbs into exp(O_t(m)) as before, yielding o(1) when p=h n^{-v/E},h→0. The s=0 case counted trivially ordered tuples≤n^v and divide v!, same bound. This avoids automorphism loss for large k.

Combining both proofs gives 0-statement with constants depending only min(k,t), so uniform sharp threshold whenever that minimum is bounded; even for arbitrary varying k,t the same estimates give absence under p=o(n^{-v/E}/min(k,t)^{O(1)}), not asserted sharp there. The manuscript should state the strengthened scope explicitly. Fresh independent audit requested.

## Full uniform theorem: both k and t may grow (1956, supersedes bounded-min scope)
The threshold is sharp for **every k=k(n)≥3, t=t(n)≥1 with v=kt=o(log n)**, as odd primes n→∞. The previous uniform rainbow 1-statement and vertex-set collision bound remain. New palette compression removes all k,t-dependent prefactors.

For a vertex set A admitting a balanced multipartite witness with cross palette S of size m, its full restricted palette R_A is contained in A+A. Write K=m/v≥1/2. Every difference d=a−b with a,b∈A admits at least v−2t distinct ordered representations d=(a+x)−(b+x) in S−S using x outside the parts of both a and b. Both sums are cross colors; adding x gives injective ordered pairs; different d use distinct ordered pairs. Therefore
|A−A|≤m²/(v−2t)≤3m²/v=3K² v.
The Plünnecke–Ruzsa inequality now yields |A+A|≤(|A−A|/v)² v≤9K⁴ v. For precision, use Petridis arXiv:1101.3507v3, Combinatorica32 (2012), Thm1.5 (nonempty subset X of −A with |X+2A|≤(|A−A|/v)²|X|, then one translate of A+A is contained therein). Here is the short self-contained argument: for nonempty finite B and X minimizing |X+B|/|X| among nonempty subsets of −A, say ratio K0, every subset Y⊆X has |Y+B|≥K0|Y| (including empty). For any ordered finite C={c_i}, define X_i={x∈X:x+c_i not already in X+{c_1,...,c_{i−1}}}. Then new elements of (X+B)+c_i beyond prior union are at most |X+B|−|(X\X_i)+B|≤K0|X_i| since (X\X_i)+c_i lies in prior X+C and adding B lies in prior expanded union. Summing gives |X+B+C|≤K0|X+C|. With B=C=A, |X+2A|≤K0|X+A|=K0²|X|≤(|A−A|/v)²v; translate A+A by any x0∈X. Thus no omitted additive-combinatorics hypotheses.

Palette compression: Given support A and possible cross palette S⊂R_A, let T=R_A\S be omitted colors; form graph F_T on A with all pairs whose sum in T. Every edge of F_T is within a witness part, hence each component lies in one such part. T is EXACTLY the subset of colors r∈R_A whose every occurrence edge has endpoints in the same F_T component: one implication is definition of F_T; the other follows since any edge cross-part would have endpoints in different components. In particular T uniquely determined by its component partition. Obtain that partition by selecting at most v−1 colors of T greedily: start all vertices isolated, if some edge of a color in T joins different current components add all edges of that color; each addition decreases component count by≥1, stop once no such color remains. Then the components are exactly F_T's. As chosen color subset T' determines union graph and components, and hence T, distinct T cannot share any such T' certificate. Thus possible T (and S) number at most Σ_{j=0}^{v−1} binom(|R_A|,j). No count of H partitions is needed. With |R_A|≤9K⁴v this is at most (C (1+K)^4)^v: if |R_A|<v then ≤2^v, else use binom(R,j)≤(e R/j)^j increasing in j≤v≤R, sum ≤(v+1)(e R/v)^v≤(C(1+K)^4)^v. Since K≥1/2, v log(C(1+K)^4)=O(m) with uniform absolute constant (log(1+K)≤K and v≤2m).

Combine with previous vertex-set count N_m≤(C m/v)^v n^{v m/E} using matrices over K_v (uniform E_complete/E≤3/2). Total possible support/palette pairs ≤exp(O(m)) n^{v m/E}, uniform in k,t. Probability selected p^m each, so for p=h n^{-v/E}, h→0, union bound Σ_{m≥Δ}(C h)^m=o(1) with universal C. Uniform 1-statement already as in Section3, since ρ≥v/3, E=O(ρ²), Hadamard v=o(log n). This removes all prior bounded k/t caveats. Primary JLM arXiv2612.35498v1 method credited; new ingredients general complete multipartite spectral inequality and support/palette compression. Targeted exact phrase prior search no matching growing balanced multipartite theorem; provisional novelty. Fresh Move audit requested.