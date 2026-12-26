# Four surrounding cops are necessary for every generalized Petersen graph in Burgess et al.'s Question 1

26 December 2026. Exact proof with bounded finite integer certificate, not Lean or external expert verification. Candidate answer to published Question 1, currently independent audit and priority provisional.

## Source, definition, theorem

Andrea Burgess, Rosalind Cameron, Nancy Clarke, Peter Danziger, Stephen Finbow, Caleb W. Jones, David A. Pike, “Cops that surround a robber”, Discrete Applied Mathematics, DOI 10.1016/j.dam.2020.06.019, arXiv:1910.14200v2 https://arxiv.org/pdf/1910.14200. Section 5, printed p29, Question 1 asks if the surrounding cop number σ(GP(n,k)) is 4 for every n>12 and k>1 (under the standing generalized Petersen graph convention 2k<n). Section 4.3 Theorem 4.13 gives the upper bound 4, and Table 2 gives empirical evidence through n=20. We prove the lower bound uniformly for every admissible n,k.

GP(n,k) has vertices a_i,b_i, i modulo n, with a_i adjacent to a_{i±1}, b_i to b_{i±k}, and each a_i adjacent to b_i. The graph is connected and cubic. Source §1, printed p2: first cops choose vertices (multiple cops can occupy one vertex), then robber chooses an unoccupied vertex. Each cop can simultaneously traverse one edge or stay. On the robber turn he may move along one edge or stay, but cannot occupy a cop vertex; if his current vertex has become occupied he must move. Cops win precisely when every neighbor of robber is occupied, and not by merely landing on his vertex. Source §3 Theorem3.1 and Algorithm1 formulate the corresponding configuration-set attractor; this general algorithmic mechanism is prior. Our proof adds a bounded localization and congruence classification, not a new general finite-game algorithm.

**Theorem.** For all integers n>12 and 1<k<n/2, σ(GP(n,k))=4.

## 1. One-step safety and a finite local criterion

A cop configuration C is an unordered triple with repetitions. Write N(r) for the three neighbors of r, and M(r)=N(r)∪{r}. Let D(r,C) mean the three cops can surround r with one simultaneous move. Equivalently, there is a bijection from the three labeled cops to the three distinct members of N(r) with each assigned target in the corresponding cop's closed neighborhood. The finite test checks all six permutations; label order is irrelevant. Call (r,C) one-step safe if r is not occupied and D(r,C) is false.

For a fixed r, consider the following local assertion A(r): for every C not already surrounding r, there is w∈M(r) not occupied by C such that D(w,C) is false. If A(r) holds for every vertex, the robber can forever remain one-step safe: start safe; the next cop move cannot surround the current r, and A(r) supplies a legal one-step-safe robber reply. At every initial C choose r outside the distance-two ball of one specified cop and outside the other two cop vertices. In a cubic graph that ball has cardinality ≤1+3+6=10, while GP has >24 vertices. Then one cop cannot move next to any neighbor of r, precluding D, and r is unoccupied.

The assertion A(r) depends only on placements within distance three of r. Indeed if w∈M(r), any legal occupation of w and any reaching of N(w) in one step must involve a cop at distance ≤3 of r. A cop at larger distance is interchangeable, for all tests in A(r), with a dummy vertex ⊥ whose closed neighborhood is empty. Treating all three cops as independently chosen from the radius-three ball plus one dummy includes every possible C, including configurations with repeated distant cops; extra artificial C are harmless. Rotation i↦i+s acts transitively on each of the two layers, so it suffices to test r=a_0,b_0.

The supplied JavaScript checker function check(n,k) explores radius-three balls by breadth-first search. For each root it enumerates all unordered triples (including repeated entries) from that ball plus ⊥, skips currently surrounded roots, and checks the stated safe-reply criterion using the six assignments. Only exact integer, set and Boolean operations occur. It returns the number of failed triples.

## 2. All but two arithmetic families: finite congruence reduction

Every vertex reached by a path of length at most three from either root can be represented by its layer and an index i+jk modulo n, with integers |i|+|j|≤3, since an outer edge changes i by ±1, an inner edge j by ±1, and a spoke changes neither. Labels may have multiple representations. Equality of labels is decided by the relations n | a+bk with |a|+|b|≤6, and adjacency in the same layer by those with |a|+|b|≤7; the spoke condition is equality of indices. Hence A(r) is completely determined by the congruence truth values

    R(n,k)={(a,b): |a|+|b|≤7, n divides a+bk}.

The proof is formal: construct the finite list of all permitted walks of length ≤3 from the root (using the layers and three edge labels); identify endpoints by R. Record equality and adjacency among endpoints by R; every target and potential local cop lies among these endpoints. All closed-neighborhood memberships and dummy behavior in A(r) are then determined. Thus graphs with identical R have identical A at each root.

Reduce signs to b>0; b=0 has no nontrivial relations since n>12, and negative b follows by negation. Write a+bk=qn in each true relation. Set R=7 and N=2R²=98. For n>N, two independent equations (b,q) and (b',q') are impossible: solving the two linear equations for n gives its absolute value at most |a b'−a' b|≤2R², since the determinant is a nonzero integer. If (b,q) vectors are proportional, consistency implies the constants a are proportional too. Consequently any nonempty pattern for n>N comes from one rank-one line in the pair (n,k).

For each occurring true equation at n>N, we have 0≤q≤b/2. The lower bound follows from a+bk≥−7 and n>98; if 2q>b, then (2q−b)n=2a−b(n−2k)≤14, impossible. Solutions in integers n to bk=qn−a, when they exist, form one arithmetic progression of period b/gcd(b,q)≤7 (including the constant k case q=0). We show that if a solution has n>N, then every solution with n>N is admissible. If q=0 then k is the same fixed integer ≥2, k≤7, so 2k<n. If 2q=b, then n−2k=2a/b is the same positive integer; k≥2 follows from n>98 and |a|≤7. If 0<2q<b, then q≥1, b−2q≥1, and for every n>98, k=(qn−a)/b≥(n−7)/7>2, while n−2k=[(b−2q)n+2a]/b>0. Therefore the arithmetic progression has an admissible point in n=99,…,105. At such point no independent relation can occur, and every proportional relation holds exactly when it did at the original point. The full congruence pattern is preserved, not merely the chosen equation. The empty pattern occurs for example at n=100,k=37, verified by inspecting 1≤b≤7, |a|≤7−b. Thus every n>98 pattern is represented within 99≤n≤114, the slightly oversized range used by the checker.

The two exceptional families excluded from the one-step test are n=3k and n=4k. This exclusion itself is decided by the pattern, through (a,b,q)=(0,3,1) or (0,4,1), respectively: since k<n/2, n divides 3k or 4k precisely when n=3k or n=4k (b=4 could yield 2n=4k only at excluded equality). Consequently a nonexceptional graph never shares its congruence pattern with an excluded representative.

The checker enumerates every integer pair 13≤n≤98, 2≤k<n/2, and one pair per distinct exact relation pattern among 99≤n≤114. It includes triples (a,b,q) rather than only (a,b), which further refines the relation pattern and does not invalidate the reduction above. It finds 43 large patterns. There are 2,279 total representatives, of which 51 fall into one of the two exceptional families. All other 2,228 pass A(a_0),A(b_0), i.e. zero bad placements. This proves the theorem for all nonexceptional n,k, not merely checked finite n.

## 3. Exceptional families: exact shallow attractor

We handle n=mk, m∈{3,4}, with a stronger finite-memory robber invariant. Let L_j(r) be the set of unoccupied-root cop triples from which the cops can force surrounding within at most j future cop turns. Set L_0(r)=∅. The exact recursion is:

C∈L_j(r) if and only if r is unoccupied in C and there exists legal simultaneous cop move C→D for which either N(r)⊆D, or for every w∈M(r), either w is occupied by D or D∈L_{j−1}(w).

There is no loss of a chance to stand still, because w=r is included precisely if r remains unoccupied. A root occupied after cops move is forced to move. If w is a legal destination but currently surrounded, then D∈L_1(w) (all cops can stay), so the safety invariant below excludes such a destination; even in the initial L_0 recursion, counting capture after the robber's reply as a capture on the next cop turn suffices. In particular one can define L_j by this very recursion with capture assessed just after the cop turns. Safety of its stabilized complement then guarantees no legal chosen robber reply is immediately surrounded, as otherwise it would belong to L_1. This avoids any timing ambiguity.

The recurrence is monotone. It can be evaluated without enumerating all triples: for each root r, the only possible post-move D are the triple consisting of N(r), or a rotated member of L_{j−1}(w) for some w∈M(r). To see this, if D does not surround r, then at least one legal destination w exists (at most three occupied vertices in a four-vertex closed neighborhood), and any D satisfying the second condition must occur in that legal w's previous loss set. For each candidate post-move triple, verify the condition and generate its predecessors by independently moving each cop to any member of its closed neighborhood, excluding predecessors occupying r. The graph is undirected, so these are exactly all legal reverse moves. The two root layer loss sets are kept as unordered triples of actual vertex numbers; translating by the modular index w gives the full family of L at w. The supplied function attractor implements this backward generation and union with L_{j−1}. Inclusion of that union is justified by monotonicity (or the meaning "within at most").

If L_4=L_3, the complement of L_3 among unoccupied-root states is forward viable: each cop move from such a state does not capture and has at least one legal robber response in the same complement. In particular no such response is already surrounded, since L_1⊆L_3. This complement is exactly the surviving set in the source §3 formulation. It suffices to check that a single initial C has a surviving vertex; indeed for any adjacent configurations C,C', existence of a surviving vertex at C implies some viable reply after the legal move C→C', and hence existence at C'. The cop configuration graph is connected, since GP is connected and individual cops can move independently; therefore existence propagates to every starting C. This argument is also the source Corollary3.2.

Exact calculations for each m and each admissible k≤19 give the following increments in |L_j(a_0)|+|L_j(b_0)|, j=1,2,3,4:

| m | k range | increments | viable witness |
|---|---|---|---|
| 3 | 5,…,19 | 51,48,168,0 | r=a_0; all three cops at a_{−1} |
| 4 | 4,…,19 | 54,36,72,0 | r=a_0; all three cops at a_{−1} |

Thus the attractor stabilizes in every tested case, with a surviving vertex for some configuration.

## 4. Why this exceptional check covers all k

A losing triple in L_j(r) necessarily has every cop at distance at most 2j from r. This follows inductively from the recurrence: for immediate capture each cop is at distance at most 2; otherwise at least one legal w∈M(r) has the post-move triple in L_{j−1}(w), so each original cop is at distance at most 1+1+2(j−1)=2j. The stronger proof of localization is by backward generation: starting from N(r), each step shifts the center by at most one edge and each cop by at most one edge. All candidates needed for testing membership at a neighboring root are within radius 2j of that root. Therefore every equality and transition needed to construct L_1,…,L_4 and compare their rooted members is determined by formal walks of length ≤9, modulo index relations; direct edge-adjacency comparisons between radius-eight endpoints can be made via one extra edge. More explicitly, if C is a predecessor from a post-move triple centered at w, that candidate is produced by appending the root→w edge and reverse cop move to the previous formal walk of length ≤2(j−1). To check its post-move triple against all other w'∈M(r), prepend the reverse w'→r edge to the post-move walk, of total length ≤2j. All these representations lie within the claimed bound.

For n=mk, formal index labels i+j'k with |i|+|j'|≤9 and same layer coincide iff their i-coordinates agree and their j'-coordinates agree modulo m, provided k>18. Proof: their difference is i−i'+(j'−j'')k; if divisible by mk then k divides i−i', whose absolute value is ≤18<k, so the difference in i vanishes. Conversely the stated congruence in j yields equality. Consequently the entire rooted walk and comparison pattern needed by L_1,…,L_4, and the near witness a_{−1}, is independent of k for every k≥19, at fixed m. The checked representative k=19 certifies every larger k. Combined with §3, this proves four cops necessary also for all exceptional graphs.

With the prior Theorem 4.13 upper bound, the theorem follows.

## 5. Certificate, reproducibility, scope

Exact checker file: Burgess-et-al-GP-Surrounding-Cops-All-Parameters-Finite-Certificate-20261226.js, 2,913 bytes, SHA256 a9d4cb084790ad56d7977e4a49d4be44cd381d0368ae767c391f4fb9919772e2. Run in an ordinary modern JavaScript interpreter (e.g. Node). It outputs:

{"N":98,"patterns":43,"representatives":2279,"generic":2228,"skipped":51,"exceptional":31,"status":"PASS"}

Independently developed whole-game rotationally reduced enumeration matched exceptional attractor increments for n=15,18,16,20. Independently developed bounded-radius explicit triple recursion matched the same counts and checked all initial cop triples in the small cases and in a succession of larger exceptions. The fast backward certificate is the final simpler proof; external cold audit still required.

Direct source and current indexed conventional searches on source ID, author names, exact question phrases, aiXiv and TrueTuring did not return a later exact surrounding-cop solution. Live project source ID gate returned zero. Ordinary cop-number results, including newer generalized Petersen graph work, do not answer this surrounding variant. This is not a claim of absolute novelty or settled priority. The source Algorithm1 and finite empirical table are explicitly credited. No ordinary cop-number conjecture, general cubic graph classification, or external acceptance is claimed.