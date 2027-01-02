# Every feasible quota vector is primitive on every strong tournament: full fixed-order ratio characterization by unimodular extension

January 2, 2027. Candidate complete strengthening of the companion exact maximum theorem. The only finite certificate consists of 60 explicit small unimodular matrices and 12 five-vertex tournament representatives; the induction for arbitrary order and quotas is purely analytic.

## 1. Statements and historical distinction

We use the same definitions as the companion [P]. A \(k\)-arc-coloring is \(k\)-primitive if one fixed vector of strictly positive color counts is realized by a directed walk between every ordered pair of vertices (including equal vertices). A tournament is primitive if it has this property for one color; for \(n\ge4\) this is equivalent to being strong. The REGS 2013 question of LeRoy Beasley and Sarah Mousley [REGS, Problem 1] and the 2014 publication [BM] had a gap in the upper bound on the maximum \(k\). The companion [P] completely resolves it:
\[
                      r_n=\binom{n-1}{2}.
\]
That proof is exact and self-contained; it also gives all positive prescribed quotas for \(k\le3\), all ratios with the literal all-orders quantifier, and eventual arbitrary fixed-ratio colorings.

Here we strengthen the fixed-order result to its **complete** answer, for every number of colors. In particular [N, Research problem 2], Nej's 2024 review, asks about other game/ratio colorings of a strongly connected tournament of specified order \(n\). The following gives exactly all feasible ones, rather than only the two/three color cases or the eventual regime.

**Theorem 1 (all prescribed color class sizes).** Let \(T\) be any strong tournament on \(n\ge4\) vertices, \(m_n=\binom n2\). For arbitrary positive integers \(a_1,\ldots,a_k\) with \(\sum_i a_i=m_n\), there exists a \(k\)-primitive coloring of \(T\) with precisely those color class sizes if and only if
\[
                         1\le k\le r_n.                         \tag{1}
\]
There is no further arithmetic restriction on the quota vector. The proof constructs a coloring in deterministic polynomial time in \(n\) and the explicit quota input; it uses only a fixed finite seed table, assigning arcs by a greedy invariant, and merging classes. No large-integer lattice search is needed for the construction. A positive common walk-count vector exists by the exact lattice criterion of the companion [P]; this theorem is not a new quantitative bound on the shortest such vector.

**Theorem 2 (fixed-order ratio characterization).** For any strong tournament of fixed order \(n\ge4\), and any tuple of positive integer ratio turn sizes \((\ell_1,\ldots,\ell_k)\), the corresponding \(k\)-primitive ratio coloring exists if and only if
\[
                     k\le r_n,\qquad
             \ell_1+\cdots+\ell_{k-1}<m_n.                         \tag{2}
\]
The sum for \(k=1\) is zero. This is a full fixed-\(n\) answer to the historical ratio problem for tournaments; the same answer holds for every strong tournament of that order. The companion's literal all-orders condition \(k\le3,\ \ell_1+\cdots+\ell_{k-1}\le5\) follows by taking \(n=4\), and the eventual affirmative answer for every positive ratio tuple follows since both \(r_n,m_n\) tend to infinity. We do not assert such a full quota characterization for arbitrary strong digraphs, where the incidence-difference obstruction in [P, §7] is genuinely arithmetic.

The independent new ingredient is the largest-first extension using one incidence-difference basis vector per new vertex. The key inequality \(r_t>t-1\) for \(t\ge5\) guarantees an already-started color with a spare quota, regardless of how the final total of surplus arcs is distributed. This removes the large-class condition from the companion and proves every feasible quota.

## 2. Exact lattice criterion, also valid as an intermediate certificate without strong connectivity

For the arcs \(E\) of an orientation of a complete graph on vertex set \(V\), write \(b_a={\bf e}_{\operatorname{head}(a)}-{\bf e}_{\operatorname{tail}(a)}\), and let \(B:\mathbb Z^E\to\mathbb Z_0^V\) be the incidence map with these columns. Here \(\mathbb Z_0^V\) denotes integer vertex vectors with coordinate sum zero. It is onto since the undirected underlying graph is connected. For a coloring with every color nonempty write \(C:\mathbb Z^E\to\mathbb Z^k\) for the class-sum map. Then
\[
 C(\ker B)=\mathbb Z^k
    \quad\Longleftrightarrow\quad
 B(\ker C)=\mathbb Z_0^V.                                           \tag{3}
\]
Indeed both \(B,C\) are onto. Given a desired image by one, select any antecedent and use the displayed condition to correct its image by the other to zero. This proves both directions, and does not require strong connectivity: it is a statement about signed integer arc vectors.

For a **strong** digraph the conditions in (3) are equivalent to actual \(k\)-primitivity. The classical [ODV] characterization and companion [P, §2] prove this equivalence; we recall the elementary constructive argument. If all ordered pairs have a walk of the same color vector, subtract a closed walk of that vector from the open walk for each pair; its incidence demand is the difference of the two vertex basis vectors, while its color demand is zero. Conversely if (3) holds, for any actual path \(p_{uv}\) from \(u\) to \(v\) choose an integer circulation \(y_{uv}\) with \(Cy_{uv}=-Cp_{uv}\). Strong connectivity supplies a strictly positive integral circulation \(z\) by summing directed closed walks containing all the arcs. Add \(Nz\) for one sufficiently large \(N\) to each \(p_{uv}+y_{uv}\), making every arc coordinate positive. The resulting directed multigraph is balanced except for the required \(u,v\) imbalance (or balanced when \(u=v\)), has every original arc on its support, and its common strictly positive color vector is \(NCz\). Euler trails realize these vectors exactly for every pair. This yields \(k\)-primitivity. In particular, negative signed circulations used in the intermediate algebra do not mean negative arc traversal counts in the final walks.

The rank of \(\ker B\) is \(m_n-n+1=r_n\); onto color lattices thus force \(k\le r_n\). This establishes necessity in (1). Also
\[
 \ker C=\left\langle{\bf e}_a-{\bf e}_b:
                        c(a)=c(b)\right\rangle_{\mathbb Z}.
\]
It follows by choosing a representative arc in each color and subtracting its coordinate from every other arc of that color. In particular \(B(\ker C)\) is generated by the incidence differences \(b_a-b_b\) for same-color arcs.

The extension proof below will maintain the algebraic condition (3) on the induced tournament on the first \(t\) vertices, whether or not it is itself strong. Only the full final tournament uses strong connectivity to infer actual walks. This matters because an arbitrary induced five-vertex subset of a strong tournament need not be strong.

## 3. The five-vertex unimodular seed

Let \(t=5\), so \(m_5=10,r_5=6\). Six nonempty classes contain four surplus arcs beyond their initial one arc each. Their possible ordered quotas, after permuting class names, are exactly
\[
\begin{split}
 Q_1&=(5,1,1,1,1,1),\\
 Q_2&=(4,2,1,1,1,1),\\
 Q_3&=(3,3,1,1,1,1),\\
 Q_4&=(3,2,2,1,1,1),\\
 Q_5&=(2,2,2,2,1,1).
\end{split}                                                        \tag{4}
\]
This exhausts the five partitions of four, padded with zeros and then adding one to each part.

We give an explicit finite certificate proving that **every orientation of \(K_5\)** possesses a coloring for each tuple (4) satisfying (3), not merely every strong member. Label vertices \(0,1,2,3,4\). Index unordered pairs in lexicographic order
\[
                   01,02,03,04,12,13,14,23,24,34 .
\]
An orientation is encoded by a ten-bit nonnegative integer \(x\): pair index \(e\), starting from zero, is oriented from the smaller endpoint to the larger if bit \(e\) of \(x\) is one, and opposite if it is zero. Write \(\epsilon_e=+1\) or \(-1\) for that orientation sign. A coloring word has ten digits from 0 to 5 in this same pair order. The six signed fundamental circulation vectors of the star tree at 0 are, for \(1\le i<j\le4\),
\[
               \epsilon_{0i}{\bf e}_{0i}
              +\epsilon_{ij}{\bf e}_{ij}
              -\epsilon_{0j}{\bf e}_{0j}.                           \tag{5}
\]
Here \({\bf e}_{uv}\) denotes the arc coordinate vector, irrespective of the actual orientation. They give the traversal \(0,i,j,0\) with signed arc counts. They lie in \(\ker B\), and they form an integer basis because each chord coordinate \(ij\) occurs just in its own circulation with coefficient \(\pm1\). This is also the usual spanning-tree circulation argument from [P].

The following table contains orientation representatives \(x\), sizes of their relabeling orbits, and one coloring word for each \(Q_j\) in (4). The signs of the six-by-six determinants of the color images of (5) are appended in the last column, in \(Q_1,\ldots,Q_5\) order. They all have absolute value one.

\[
\begin{array}{r|r|ccccc|c}
 x&\text{orbit size}&Q_1&Q_2&Q_3&Q_4&Q_5&\text{det signs}\\ \hline
0&120&0000012345&0001012345&0001121345&0001122345&0012123345&+++++\\
2&40&0000102345&0001102345&0001121345&0001123425&0012124335&--++-\\
4&120&0000012345&0001012345&0001121345&0001122345&0012123345&+++-+\\
5&40&0000012345&0001012345&0001121345&0001123425&0012123453&----+\\
8&120&0000012345&0001012345&0001121345&0001122345&0012123345&++++-\\
9&120&0000012345&0001012345&0001231145&0001132245&0012124533&-----\\
10&120&0000102345&0001102345&0001211345&0001122345&0012124533&----+\\
11&40&0000012345&0001012345&0001121345&0001122345&0012123345&++-++\\
12&120&0000012345&0001012345&0001121345&0001122345&0012123345&+++--\\
40&40&0000012345&0001012345&0001121345&0001122345&0012123345&-----\\
41&120&0000012345&0001012345&0001231145&0001122345&0012124335&++++-\\
76&24&0000012345&0001012345&0001121345&0001123425&0012123345&--+++\\
\end{array}                                                        \tag{6}
\]
All the checks in (6) use fixed-size exact integers, and the complete portable verifier is provided as a separate 2,838-byte JavaScript file. The following spells them out so the table is auditable without relying on a graph-isomorphism library, a search heuristic, or a floating-point determinant:

* The relabeling \(\sigma\in S_5\) sends each pair bit \(x_e\) to the bit on the unordered pair \(\{\sigma(i),\sigma(j)\}\), flipped if and only if \(\sigma(i)>\sigma(j)\) for \(i<j\). Iterate all 120 permutations. For each displayed representative this gives the displayed orbit size, the representative is the minimum of its orbit, the orbits are mutually disjoint, and their sizes sum \(1024=2^{10}\). Therefore the table covers all possible orientations. Equivalently, the exact vertex-permutation loop in the verifier checks every ten-bit mask appears in exactly one such orbit.
* Count each digit in each word to verify precisely the indicated quota tuple. The column matrix of the \(C\)-images of (5) is unimodular: its transpose has rows indexed by the six pairs \(1\le i<j\le4\), and its row has three signed contributions as in (5), placed in the three designated color coordinates, combining contributions if their color digits coincide. The determinant signs displayed in (6) are obtained by exact integer elimination. The verifier uses the Bareiss fraction-free determinant recurrence with pivot swaps. Alternatively direct expansion of these six-by-six matrices gives the same signs.
* There are only 60 such matrices. The verifier independently checks that every determinant is \(+1\) or \(-1\), and that all counts and all orientation orbits are correct. It contains no search for a successful coloring; the displayed words themselves are sufficient certificates.

Thus their image lattice \(C(\ker B)=\mathbb Z^6\) by (5), proving (3) on the seed for each quota tuple and each orientation, including every nonstrong seed. Since permuting class names permutes the rows or columns of this matrix, the same holds for arbitrary ordered versions of the quota tuples. This establishes the exact base certificate needed for the induction.

## 4. Largest-first unimodular extension

Let \(n\ge5\) and first consider the maximum possible number of colors \(k=r_n\). Fix final quotas \(a_i\ge1\) of sum \(m_n\), and write
\[
                 e_i=a_i-1\ge0,\qquad
                  \sum_{i=1}^{r_n}e_i=n-1 .                        \tag{7}
\]
Call \(e_i\) the final number of surplus arcs of that color. Relabel the colors, temporarily, so that
\[
                          e_1\ge e_2\ge\cdots\ge e_{r_n}.
\]
At the end restore the original names. No assumption is made on the orientation of the tournament during the extension.

Choose any five vertices. Start the six colors having the largest final surplus quotas \(e_1,\ldots,e_6\). There exist integers \(d_i\) for these colors with
\[
             0\le d_i\le e_i,\qquad \sum_{i=1}^{6}d_i=4.             \tag{8}
\]
Indeed if \(\sum_{i\le6}e_i<4\), their nonincreasing nonnegative integral ordering would imply \(e_i=0\) for every \(i>6\) (otherwise the first six would each be at least one), giving \(\sum e_i<4\) in contradiction to (7) and \(n\ge5\). Thus their sum is at least four, and fill four units without exceeding the caps. The seed table applies to the ordered quota tuple \(1+d_i\), after permuting the names as required: this tuple has sum ten and belongs to one of the five types in (4). Hence these five vertices have a coloring satisfying (3), using exactly the six largest final classes so far, and respecting their final capacities.

Now inductively suppose \(t\) vertices, \(5\le t<n\), have been treated. They span a tournament with \(m_t=\binom t2\) arcs. Exactly its \(r_t=\binom{t-1}{2}=m_t-t+1\) largest final colors have been started, and each started color has a positive number of assigned arcs not exceeding its final quota. No other colors have been started. The current coloring satisfies (3) in the algebraic sense on those \(t\) vertices. The total number of surplus arcs already used, beyond one per started color, is exactly
\[
                         m_t-r_t=t-1.                               \tag{9}
\]

**At least one started color has a spare surplus quota.** There are two cases. If an unstarted color has \(e_i>0\), then all previously started colors (which are the largest) have final surplus at least one. If no started color had a spare, they would all have had their final surplus exhausted, giving at least \(r_t\) already used surplus arcs. This contradicts (9), because \(r_t=(t-1)(t-2)/2>t-1\) for \(t\ge5\). If instead all unstarted colors have final surplus zero, then every remaining surplus arc must be assigned to an already started color. Their total remaining number is \((n-1)-(t-1)=n-t>0\) by (7) and (9), so at least one started color has a spare in this case also.

Pick any such started color \(i\), and fix one existing representative arc \(b\) of that color, necessarily with both endpoints among the first \(t\) vertices. Take the next vertex \(v\), and any one of the \(t\) arcs \(a\) between it and the existing vertices. Give \(a\) color \(i\); this uses exactly one of its spare surplus units. The difference of its vertex incidence column and that of \(b\),
\[
                            b_a-b_b,
\]
has \(v\)-coordinate \(+1\) or \(-1\) according to the actual direction of \(a\), since \(b\) does not meet \(v\). Therefore it extends the generated zero-sum lattice on the first \(t\) vertices to the generated zero-sum lattice on the first \(t+1\). Explicitly, for any target zero-sum integer vector on the enlarged set, subtract the appropriate integer multiple of this difference to kill its \(v\) coordinate, then use the old lattice to express the resulting zero-sum vector supported on the earlier vertices. The old same-color differences remain same-color differences in the enlarged coloring. Thus after adding \(a\) the enlarged color-difference image is already onto the enlarged zero-sum vertex lattice. This is an integral basis-extension argument using a unit pivot; it is independent of all arc orientations, all magnitudes of the quotas, and which spare class was chosen.

Assign each of the remaining \(t-1\) new arcs a fresh distinct color, selecting the next \(t-1\) largest final classes not yet started. Their new count one never exceeds their positive final quotas. These additional singleton classes do not remove any previously generated differences. The number of these new classes is exactly
\[
                        r_{t+1}-r_t=t-1 ,
\]
so the induction invariant about the set of started classes is preserved. This maintains (3) by its incidence-difference formulation, with every color count positive and under its final quota.

After treating all \(n\) vertices, there are exactly \(r_n\) started colors and exactly \(m_n\) assigned arcs. Since the final quotas sum \(m_n\) and none is exceeded, every one is attained exactly. The full strongly connected tournament satisfies (3), hence the coloring is \(r_n\)-primitive.

The construction is a deterministic polynomial-time algorithm: sort at most \(m_n\) integers (each quota at most \(m_n\)), distribute four initial surplus units, look up a fixed five-vertex seed coloring under one of finitely many relabelings, and add vertices with the stated simple quota bookkeeping. Each arc is assigned once, and checking spare capacities or sorting color names involves at most polynomial operations. The proof supplies the lattice surjectivity certificate without computing arbitrary Smith normal forms. This completes the max-rank proof for every \(n\ge5\).

For \(n=4\), \(r_4=3\), and the already completely analytic companion [P, §§4–5] gives all positive triples of sum six. Its three unordered patterns are \((4,1,1),(3,2,1),(2,2,2)\). The first is the transitive-triangle tree construction and the latter two explicit three-by-three determinants in the unique strong four-tournament up to relabeling/reversal. This handles the only smaller relevant order.

## 5. Every smaller number of colors, and the exact schedule

Suppose now \(1\le k<r_n\) and all target quotas \(a_1,\ldots,a_k\) are positive with sum \(m_n\). Split each \(a_i\) into a positive number \(q_i\) of positive integral pieces, where \(1\le q_i\le a_i\) and \(\sum_i q_i=r_n\). This is always possible: start with all \(q_i=1\), increase them by a total of \(r_n-k\) without exceeding \(a_i\), possible because \(\sum_i(a_i-1)=m_n-k\ge r_n-k\). One can take one piece \(a_i-q_i+1\) and \(q_i-1\) pieces equal to one, for instance. The resulting \(r_n\) positive quotas sum \(m_n\). Apply the proven maximum-rank construction, then merge the classes corresponding to the pieces of the same desired original quota. An onto color lattice remains onto under the onto class-sum map \(\mathbb Z^{r_n}\to\mathbb Z^k\). Thus the merged coloring is \(k\)-primitive, with exactly the desired quotas. This proves the sufficiency in (1) in all cases, and also its construction claim.

For positive ratio turn sizes \(\ell_1,\ldots,\ell_k\), define \(b_i=\sum_{j\le i}\ell_j\) with \(b_0=0\). Write \(m_n=q b_k+r\), \(0\le r<b_k\). The number of assigned arcs of color \(i\) in the specified repeated schedule, permitting a final incomplete turn, is necessarily
\[
             a_i=q\ell_i+\max\{0,\min(\ell_i,r-b_{i-1})\}.            \tag{10}
\]
Conversely any coloring of those quantities can be arranged in that schedule by having each turn choose its own previously designated arcs; the quantities in (10) guarantee no turn runs short before its specified last partial turn. In particular all the colors occur if and only if \(m_n>b_{k-1}\). If the condition fails, a color class is empty and cannot be used a positive number of times in a walk. If it holds, the quota theorem applies exactly when \(k\le r_n\). This proves (2) in both directions. The scheduling arithmetic may be done in the binary sizes of the \(\ell_i\), and the construction itself depends on the bounded positive quantities \(a_i\) once they exist. This is an existential ratio coloring, not an assertion of a strategy against adversarial choices.

For the historical literal "every primitive tournament" quantifier, both \(r_n\) and \(m_n\) are strictly increasing for \(n\ge4\), so the necessary and sufficient inequalities for all such orders reduce to \(k\le3\) and \(b_{k-1}<6\), exactly the companion's result. For fixed positive tuple and large enough \(n\), both inequalities automatically hold. No further finite exceptions or extra ratio constraints occur.

## 6. Scope and sources

[P] Companion *K-primitivity of tournaments: exact maximum, all two- and three-color quotas, and the full literal ratio question*, January 2, 2027. Exact signed incidence lattice argument, cycle-rank ceiling, transitive-triangle unit construction, four-vertex quota witnesses and literal all-orders and eventual ratio cases. Immutable repository proof: https://github.com/blakestone-x/math/blob/a6b2f16e73f86bdc41d33eade5c679da531a6a0b/Graph-Theory/BeasleyMousley-Nej-KPrimitiveTournaments-ExactMaximumAllRatioColorings-IntegralCycleLattice-20270102/proof.md (proof blob fe3ff8ec1dd2dca9d761956b6809990497e5186a); this new proof extends its quota scope rather than repeating its prior theorem.

[REGS] Douglas B. West, *K-primitive arc-colorings of digraphs (2012)*, originators LeRoy Beasley and Sarah Mousley, presented REGS 2013. Actual https://dwest.web.illinois.edu/regs/kprimarc.html , lines 16–19 explicitly define the repeated ratio turns, allow the final turn to be incomplete, and ask Problem 2. The known all-ones 2- and 3-color results are credited there. We make no further-adversarial-game interpretation of its existential wording.

[BM] LeRoy B. Beasley and Sarah Mousley, *k-Primitivity of digraphs*, Linear Algebra Appl. 449 (2014), 512–519, DOI https://doi.org/10.1016/j.laa.2014.02.039 . Prior merger lemma, exact k-max bracket, and cited game/ratio antecedents. [BN] LeRoy B. Beasley and Cora L. Neal, *Properties of 2-primitive tournament digraphs*, Congr. Numer. 163 (2003), 33–40, two-color all-ones case as credited by [REGS].

[N] Monimala Nej, *K-Primitivity: A Literature Survey* arXiv:2402.18586v1 (2024), actual https://arxiv.org/html/2402.18586v1 , lines 243–252. Research problem 2 explicitly asks about other ratio/game colorings of a strongly connected \(n\)-tournament and also about general digraphs. Equations (1)–(2) give the full tournament answer. The general digraph part is not claimed solved.

[ODV] D. D. Olesky, B. L. Shader and P. van den Driessche, *Exponents of tuples of nonnegative matrices*, LAA 356 (2002), 123–134, classical characterization of a colored digraph by the full integer gcd of its cycle color counts. Its exact equivalent lattice condition is the only walk-existence tool used, already established directly in [P]. Here the significant new feature is prescribed color cardinalities and the simple constructive extension with a guaranteed available largest-first color.

The exact five-vertex seed table checker is independently executable integer JavaScript with no dependencies and reports PASS: 12 orientation representatives, orbit sizes \(120,40,120,40,120,120,120,40,120,40,120,24\), all \(1024\) labeled orientation masks, all 60 explicit words and determinants. The table is a fixed finite certificate, not an inference from finite tests to asymptotics: the proof for arbitrary order is the exact invariant in §4. No claim of a fully machine-formalized proof, general digraph full quota characterization, or optimal common walk-length bound is made.

Independent mathematical cold reconstructions by the geometry, discovery and prior lanes verified the full induction and all 60 seed determinants, including independent permutation determinant expansion and orbit verification. Root independently reconstructed the analytic argument. The direct current and Hexagon exact-scope gate at 16:50 UTC and native full AIRR 5,406/WRS 14,045 title/abstract gate at 16:40 UTC found no matching all-quota tournament theorem. The own canonical recursive tree at 4f984530 was checked under the relevant names and circulation/ratio aliases before investment; exact parent is explicitly pinned above. The general digraph quota problem is not resolved.
