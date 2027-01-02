# Relative dimension is unbounded for planar posets

Blake Stone — January 2, 2027.

## Abstract

We answer Question 3 of Dürrschnabel, Hodor, Micek, Stumme and Trotter (2026) negatively: relative dimension is not bounded on posets with planar order diagrams. In fact there is an absolute constant \(c>0\) such that for every sufficiently large \(N\), some \(N\)-element planar poset has relative dimension at least \(c\log N/\log\log N\). The proof starts from the planar recursive Kelly posets of Bosek, Grytczuk and Trotter (2020), who established unbounded local dimension. A new weighted reversal-capacity inequality on their explicit height-two core makes the lower bound apply to average rather than maximum frequencies. Replacing selected vertices by short upward chains realizes the weights without losing planarity. No monotonicity of relative dimension under taking induced subposets is used.

## 1. Exact question and antecedent

[D] D. Dürrschnabel, J. Hodor, P. Micek, G. Stumme and W. T. Trotter, *Relative Dimension of Posets*, arXiv:2609.05166v1, September 4, 2026, https://arxiv.org/html/2609.05166v1 , introduces relative dimension. For a nonempty finite poset \(P\), it is
\[
            \operatorname{rdim}(P)=
                 \frac1{|P|}\min_{\mathcal L}\sum_{L\in\mathcal L}|L|,
\]
where \(\mathcal L\) is a local realizer: a family of partial linear extensions (linear extensions of induced subposets) in which every pair occurs together, each incomparable pair occurs in both orders, and comparable pairs occur only in their prescribed order. The average frequency contrasts with the maximum frequency minimized for local dimension. As emphasized by [D], relative dimension need not be monotone under induced subposets. Their §4 Question 3 asks whether relative dimension is bounded for posets with **planar diagrams**, explicitly suggesting the known recursive planar construction as a starting point. A planar diagram here means an upward drawing of the Hasse diagram without crossings, not merely a planar undirected cover graph.

[BGT] B. Bosek, J. Grytczuk and W. T. Trotter, *Local dimension is unbounded for planar posets*, arXiv:1712.06099v2 (January 2, 2020), https://arxiv.org/html/1712.06099v2 , §2 and Proposition 2.1, construct a planar poset \(K(n,d)\) for integers \(n\ge3,d\ge1\), by recursively arranging \(n\) copies of a smaller drawing below distinguished points of a Kelly drawing. Their Theorem 3.2 proves unbounded **local** dimension. We use their established construction and its stated core relation, not their Ramsey argument. In particular the original planar construction is entirely prior.

We prove the following.

**Theorem 1.** For all integers \(d\ge2\) and \(n\ge\max(3,d^2)\), there is a poset \(P(n,d)\) with an upward planar diagram, on at most \(8n^d\) elements, such that \(\operatorname{rdim}(P(n,d))\ge d/8\). Therefore for every sufficiently large integer \(N\), the maximum relative dimension of an \(N\)-element poset with a planar diagram is at least \(c\log N/\log\log N\) for an absolute constant \(c>0\). This directly answers [D, Question 3] negatively.

## 2. The exact recursive core

Use the notation of [BGT, Proposition 2.1], relabeling \(a_i,b_i\) by their indices when convenient. The core is an induced height-two subposet of \(K(n,d)\). Its first antichain consists of leaves \(A_x\) indexed by words \(x=(x_1,\ldots,x_d)\in[n]^d\). Its other antichain consists of vertices \(B_{p,i}\), where \(p\) is a prefix word of length \(k-1\), \(1\le k\le d\), and \(i\in[n]\). These correspond exactly to their sequences in \(A^d\) and the union of \(A^{k-1}\times B\). The comparability is
\[
 A_x<B_{p,i}\quad\Longleftrightarrow\quad
 (x_1,\ldots,x_{k-1})=p,\qquad x_k\ne i.
\tag{1}
\]
There are no other strict comparabilities in the core. This is precisely their proposition, using \(a_i<b_j\) iff \(i\ne j\) in the standard example. It is important that for each prefix the comparisons are those of a standard example with whole descendant sets replacing its minimal elements.

For a vertex \(v=B_{p,i}\) at depth \(k\), denote by \(Q_v\) the set of leaves whose word begins with the longer prefix \(pi\). Then
\[
                         |Q_v|=n^{d-k}.
\tag{2}
\]
Every \(A_x\in Q_v\) is incomparable with \(v\). Call its desired order \(v<A_x\) a target reversal. Each leaf belongs to precisely one such \(Q_v\) at each depth \(1,\ldots,d\), so there are exactly
\[
                           d n^d
\tag{3}
\]
target reversal pairs. We only use these incomparable pairs to prove our lower bound; all other pair requirements could only increase the cost.

At each prefix \(p\), any single PLE can reverse targets belonging to at most one child \(i\). Indeed if it reversed \(B_{p,i}<A_x\) for \(x\) beginning \(pi\), and \(B_{p,j}<A_y\) for \(y\) beginning \(pj\), \(i\ne j\), then (1) also imposes \(A_x<B_{p,j}\) and \(A_y<B_{p,i}\) in that same PLE. These four relations form a directed cycle, impossible.

For reference the total size of the established ambient poset has the elementary bound
\[
                          |K(n,d)|\le7n^d\quad(n\ge3).
\tag{4}
\]
Indeed [BGT, §2] has a base \(K(n,1)=K_{n+1}\), the Kelly drawing, with \(2(n+1)\) distinguished minimal/maximal points and \(2n\) auxiliary chain points, hence \(4n+2\) vertices. Their recursion constructs the next depth from a new base block and \(n\) copies of the previous depth, identifying vertices at attachments. Ignoring identifications only increases the count, giving \((4n+2)\sum_{j=0}^{d-1}n^j\le(4n+2)n^d/(n-1)\le7n^d\) for \(n\ge3\). We do not need any further structure of the noncore vertices, nor whether a particular core-maximal vertex is globally maximal in the ambient diagram.

## 3. Weighted reversal capacity of one PLE

Let \(L\) be an arbitrary PLE of the induced core. For each included leaf \(A_x\), let \(r_x\) count the number of its \(d\) target reversal pairs reversed in \(L\). Let
\[
          R(L)=\sum_{\substack{x\in[n]^d\\A_x\in L}} r_x,
            \qquad
          S(L)=|\{x:A_x\in L\}|.
\]
A core vertex \(v=B_{p,i}\) is called active in this PLE if at least one of its target pairs is reversed. Activity implies \(v\in L\), and at every prefix at most one child vertex can be active, as proved above.

We claim
\[
           R(L)\le S(L)+\frac dn
                           \sum_{\substack{v\in L\\v\text{ a core }B\text{-vertex}}}|Q_v|.
\tag{5}
\]
For every nonnegative integer \(r\), \(r\le1+\binom r2\); indeed the difference is \((r-1)(r-2)/2\ge0\) for all integral \(r\ge0\). Consequently,
\[
                         R(L)\le S(L)+\sum_{A_x\in L}\binom{r_x}{2}.
\tag{6}
\]
The last sum counts unordered pairs of distinct target reversals witnessed at the same leaf. Such a pair uniquely has a shallower vertex \(v\) and a deeper vertex \(w\), both active, and \(Q_w\subset Q_v\): their prefixes lie along that leaf word. For any such nested pair the number of leaves contributing to this pair is at most \(|Q_w|\), even if the actual reversed subset is smaller.

Fix an active \(v\) at depth \(k\), and a deeper depth \(\ell\), \(k<\ell\le d\). Among the prefixes of length \(\ell-1\), precisely \(n^{\ell-1-k}\) extend the fixed length-\(k\) prefix defining \(Q_v\). Each one has at most one active child vertex at depth \(\ell\); each such vertex has descendant size \(n^{d-\ell}\). Therefore
\[
       \sum_{\substack{w\text{ active},\ {\rm depth}(w)=\ell\\Q_w\subset Q_v}}
                     |Q_w|
                 \le n^{\ell-1-k}n^{d-\ell}
                 =\frac{|Q_v|}{n}.
\tag{7}
\]
No disjointness assumption on the selected leaves is needed: this bounds the capacities of the full descendant sets. Sum (7) over at most \(d\) deeper levels and then over the active shallower vertices. Every unordered same-leaf pair has been assigned to its unique shallower vertex, so (6) gives
\[
              R(L)\le S(L)+\frac dn\sum_{v\text{ active}}|Q_v|,
\]
which is at most the right side of (5). This is the weighted average-cost replacement for the original maximum-frequency Ramsey argument.

Put
\[
                              w_v=\frac dn|Q_v|>0 .
\tag{8}
\]
Then every local realizer \(\mathcal L\) of the induced core satisfies
\[
      d n^d
        \le \sum_{L\in\mathcal L}R(L)
        \le \sum_x c(A_x)+\sum_v w_v c(v),
\tag{9}
\]
where \(c(z)\) is its occurrence count. The left inequality follows from the \(dn^d\) distinct target pairs (3), each required to be reversed at least once; the same pair may be reversed multiple times and causes no difficulty. The right inequality sums (5) over the PLEs. This is a fully weighted cost statement, independent of any attempted induced-subposet monotonicity of relative dimension.

## 4. Turning weights into actual vertices while preserving the planar diagram

For every core \(B\)-vertex \(v\), replace it in the ambient poset \(K(n,d)\) by a chain of
\[
                              m_v=\lceil w_v\rceil\ge1
\tag{10}
\]
vertices. All other vertices, including the \(n^d\) core leaves, are kept unchanged. By chain replacement we mean the following directed diagram operation: replace the vertex by a directed path of length \(m_v-1\), let all original incoming edges meet the bottom vertex of that path, and let all outgoing edges leave its top. The new order is the reachability order of the resulting directed acyclic graph. Its restriction to any choice of exactly one representative per chain, together with all untouched vertices, is exactly the original poset: contraction gives an original directed path for every cross-group path, and any original directed path lifts by passing from bottom to top through each intermediate chain as necessary. For paths beginning or ending at a chosen representative, the portion of the initial or terminal chain supplies the corresponding connection. In particular all clones have precisely the same strict order relations to outside groups as the original vertices did, except for the new within-chain relations themselves. This argument does not require the replaced vertex to have been globally maximal.

We verify that the operation preserves an upward planar diagram. In the existing finite upward drawing of \(K(n,d)\), choose mutually disjoint sufficiently small open neighborhoods of the selected vertices, containing no other vertices or nonincident arcs. For a given vertex, all its incident incoming arcs approach from strictly smaller height and all outgoing arcs depart to strictly larger height. Choose nearby horizontal lines immediately below and above this vertex that intersect the corresponding incoming and outgoing arcs in their disjoint local segments; strict upward monotonicity yields one intersection for each appropriate arc, and taking the lines sufficiently near the vertex places all intersections within the small neighborhood. Remove just the portions between these lines and the vertex. Draw the new directed path vertically at the old horizontal coordinate, inside the slab between the lines. Draw all incoming segments as a fan of straight segments from their distinct lower-line intersections to the new bottom, and all outgoing segments as a fan from the new top to their distinct upper-line intersections. The bottom and top have heights strictly between the two lines; the path lies strictly between the two fans. Distinct segments of one fan meet only at their common endpoint, and every segment is strictly upward. If one fan is empty there is nothing to reconnect on that side; if \(m_v=1\) we may leave the original vertex intact. The neighborhoods may be chosen so small that the new straight segments and path remain in them, avoiding all other arcs and other local replacements. This gives an upward drawing without crossings of the resulting directed graph. Its Hasse diagram is a subgraph of this reachability-generating graph: a cover relation must occur as an arc, since a directed path with an intermediate vertex would contradict being a cover. Deleting any noncover arcs therefore leaves an upward planar Hasse diagram. The new poset \(P(n,d)\) is planar in the required diagram sense.

Now let \(\mathcal M\) be any local realizer of \(P(n,d)\), with occurrence count \(c'(z)\) for its vertices. Select one uniform random representative of each replacement chain, independently if desired, and retain all the core leaves while omitting all noncore vertices. By the order property just proved, this random induced subposet is isomorphic to the original core. Restricting all PLEs of \(\mathcal M\) to it gives a local realizer (discarding empty or duplicate PLEs can only reduce counts). Thus (9) implies for every representative selection
\[
                          d n^d\le
                \sum_x c'(A_x)+\sum_v w_v c'(\widehat v),
\tag{11}
\]
where \(\widehat v\) is the chosen representative of the chain of \(v\). Take expectations:
\[
 \begin{aligned}
 d n^d
    &\le\sum_x c'(A_x)+
                   \sum_v\frac{w_v}{m_v}
                           \sum_{z\text{ in chain of }v} c'(z)\\
    &\le\sum_x c'(A_x)+
                   \sum_v\sum_{z\text{ in chain of }v} c'(z)\\
    &\le\sum_{L\in\mathcal M}|L|.
 \end{aligned}
\tag{12}
\]
The middle step follows from \(w_v\le m_v\); the last adds any untouched noncore occurrence counts. This proves that *every* local realizer of the expanded planar poset has total cost at least \(d n^d\). Only a representative-sampling argument on total costs has been used; a high-relative-dimension subposet need not have forced high relative dimension of an arbitrary ambient poset.

## 5. Cardinality and the all-order consequence

For each depth \(k\), the \(n^k\) descendant sets \(Q_v\) partition the \(n^d\) leaves, so \(\sum_{{\rm depth}(v)=k}|Q_v|=n^d\). Therefore
\[
                    \sum_v w_v=\frac dn(d n^d)
                                      =d^2 n^{d-1}.
\tag{13}
\]
The replacement of a vertex by \(m_v\) adds exactly \(m_v-1\le w_v\) vertices. Apply (4) and (13) to get
\[
                    |P(n,d)|\le 7n^d+d^2 n^{d-1}
                                        \le 8n^d
                            \quad(n\ge d^2,\ n\ge3).
\tag{14}
\]
Minimize (12) over all local realizers and divide by (14), obtaining \(\operatorname{rdim}(P(n,d))\ge d/8\). This already demonstrates unboundedness for planar diagrams.

For the quantitative all-order statement, take \(d=\lfloor(\log N)/(4\log\log N)\rfloor\), using natural logarithms and sufficiently large \(N\) so \(d\ge2\). Set \(n=d^2\). Then \(8n^d=8d^{2d}\le N\) for all sufficiently large \(N\), since \(\log(8d^{2d})=\log8+2d\log d\le\log8+\tfrac12\log N\). Let \(s=|P(n,d)|\le N\), and form the disjoint union of \(\lfloor N/s\rfloor\) copies of \(P(n,d)\) and a chain on the remaining \(N-s\lfloor N/s\rfloor\) vertices (omit the chain if it is empty). Disjoint unions of upward planar diagrams are upward planar, by placing them in separate horizontal regions. The local-realizer total cost of the resulting poset on the copies is at least the sum of their individual minimum total costs: restrict every PLE to each disjoint copy, and the sum of those restrictions' costs is no larger than its original cost, while each restriction is a local realizer after empty or duplicate removals. Hence its relative dimension is at least
\[
                    \frac{s\lfloor N/s\rfloor}{N}\,\frac d8
                                  \ge \frac d{16}.
\]
The last inequality uses \(\lfloor N/s\rfloor\,s\ge N/2\) for every \(1\le s\le N\). This is \(c\log N/\log\log N\) with an absolute \(c>0\), proving the final assertion.

## 6. Sources and scope

[D] above, actual §1.3–1.4 and §4 Question 3 read directly. Their question is exactly about **planar diagrams**, and their paper explicitly suggests [BGT] as a starting point. This is not a conjecture about all posets with planar cover graphs; our negative answer holds on the narrower planar-diagram class, hence also implies unboundedness on its supersets.

[BGT] above, actual §2 recursion and Proposition 2.1 read directly, including the induced core exact comparability (1) and the original planar local-dimension theorem. We use the structural construction as a prior theorem; the new proof is (5), (9), and the chain expansion/representative sampling (10)–(14). Their established Ramsey proof for local dimension is not reproduced or claimed novel. In particular we make no first assertion of unbounded ordinary or local dimension of planar posets.

Kelly's original planar examples: D. Kelly, *On the dimension of partially ordered sets*, Discrete Math. 35 (1981), 135–156, as explicitly used in [BGT]. We import the planar base and recursion; the new argument only modifies diagrams locally. We do not claim a lower bound for the relative dimension of the unmodified \(K(n,d)\). Nor do we assert a new answer to the separate block-relative-dimension Question 4 here; it has different requirements and a recent external negative answer, and is not needed for our result.

## 7. Verification and current-source scope

The actual [D] v1 paper and [BGT] arXiv:1712.06099v2 were directly reopened on January 2, 2027. In particular [BGT] §2 explicitly defines the planar recursive K(n,d), with n copies of the previous depth attached to a Kelly block, identifies its core vertex sets, and gives Proposition 2.1 with exactly the strict comparison relation used in (1). Its Theorem 3.2 proves only the earlier unbounded-local-dimension assertion, fully credited. Current targeted searches for Question 3, relative dimension of planar posets, recursive Kelly average dimension, and Bosek–Grytczuk–Trotter weighted constructions identified [D], [BGT], adjacent ordinary-dimension results, and the external answer to separate Question 4, but no matching solution of Question 3. A fresh title sweep at 08:05 UTC over 14,045 WRS and 5,366 AIRR records found no matching relative-dimension paper. This is scoped evidence, not external refereeing or an exhaustive priority adjudication.

The Director, independent prior reviewer, and independent discovery reviewer each cold reconstructed the full 17,103-byte mathematical core, including the exact standard-example sibling exclusion, same-leaf reversal-pair charging to the shallower ancestor and the n-to-one descendant capacity, weight realization via chain splitting in the actual upward diagram, representative restriction and weighted expectation, ambient cardinality accounting, and disjoint-copy all-order extension. All found no gap. This proof is frozen after their receipts.
