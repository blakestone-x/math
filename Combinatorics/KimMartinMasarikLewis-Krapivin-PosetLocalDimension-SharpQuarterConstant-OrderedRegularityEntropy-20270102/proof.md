# Sharp asymptotic maximum local dimension of a poset: the quarter constant

## 1. Statement and antecedents

For a nonempty finite partially ordered set $P$ on $n$ elements, a partial linear extension (PLE) is a linear extension of the order restricted to some subset of its elements. A family of PLEs is a local realizer if every comparable pair appears in some PLE in its prescribed order and every incomparable pair appears in both orders among the PLEs. Its local multiplicity is the maximum, over elements, of the number of PLEs containing that element. Write $\operatorname{ldim}P$ for the minimum possible local multiplicity.

**Theorem.** With logarithms base two,
\[
 \max_{|P|=n}\operatorname{ldim}P
 =\left(\frac14+o(1)\right)\frac{n}{\log n}.
\]
The upper estimate holds uniformly over all finite posets. The lower estimate already holds with probability tending to one for a uniformly chosen balanced two-level poset (and, consequently, in expectation to first order).

Kim, Martin, Masařík, Shull, Smith, Uzzell and Wang, *On difference graphs and the local dimension of posets*, European J. Combin. 86 (2020), 103074, https://arxiv.org/abs/1803.08641, established the order $\Theta(n/\log n)$. David Lewis, *The local dimension of suborders of the Boolean lattice*, https://arxiv.org/html/2001.08628v2, §3 Theorem 4, proved the lower bound with leading constant $1/4$ using Crespelle encoding; the balanced-height-two case is explicitly noted after that theorem. We credit this lower constant, not a new entropy lower method. Damásdi, Felsner, Girão, Keszegh, Lewis, Nagy and Ueckerdt, *On covering numbers, Young diagrams, and the local dimension of posets*, SIAM J. Discrete Math. 35 (2021), 915–927, https://arxiv.org/html/2001.06367, §3, relate local dimension to biclique/difference-graph cover numbers and the height-two split. Krapivin, Przybocki, Sanhueza-Matamala and Subercaseaux, *Optimal and Efficient Partite Decompositions of Hypergraphs*, https://arxiv.org/html/2511.11855v1, Theorem 3 and §4, §9, give information-theoretically sharp biclique partition bounds and explicitly note the improved poset upper constant obtainable from them. Their general n-vertex graph local partition constant is 1/2. The straightforward split into 2n vertices and the Damásdi et al. split-to-poset transfer need not balance a vertex's two copies and do not give the quarter coefficient; the ordered construction below avoids that duplication. We use the density-aware row-slicing principle from this work, combined with a new ordered transitivity restriction and weighted orientation of the entropy burden.

The point of the argument is that transitivity forces the graph of genuinely mixed regular pairs, taken in the order of a fixed linear extension, to be triangle-free. This reduces the worst-case entropy density to the Mantel extremum. A load-balanced orientation assigns each block-pair entropy cost to the receiving rows rather than charging it twice. It yields the sharp quarter constant, rather than merely a total-occurrence bound. The steps below are self-contained apart from elementary Hall/max-flow, Mantel (also proved here), and the usual bounded-sum concentration inequality (an elementary fourth-moment alternative is supplied).

This is not a claim about the separate Lewis conjecture on the local dimension of Cartesian powers of a fixed chain.

## 2. Ordering and weighted regular partitions

Fix a linear extension $L_0$ of $P$; it exists by repeatedly deleting a minimal element. Let $G$ be its incomparability graph: an edge is an unordered pair of incomparable elements. Divide $L_0$ into $h$ consecutive intervals of sizes at most $\lceil n/h\rceil$, where $h\ge2$ is fixed until the limit in $n$ is taken. Every pair of vertices in distinct intervals has a well-defined earlier and later endpoint. If a pair across two intervals is comparable, its earlier endpoint is below its later endpoint in the poset.

Fix $0<\varepsilon<\delta/3<1/6$. For disjoint nonempty classes $A,B$, let $p(A,B)=e_G(A,B)/(|A||B|)$. The pair is $\varepsilon$-regular if every $A'\subseteq A,B'\subseteq B$ of sizes at least $\varepsilon|A|,\varepsilon|B|$ has density within $\varepsilon$ of $p(A,B)$.

**Lemma 1.** There is a partition into at most $t=t(h,\varepsilon)$ nonempty classes, each contained in a single initial interval, for which the sum of $|A||B|$ over unordered irregular distinct class pairs is at most $\varepsilon n^2$.

Proof: View the adjacency matrix as a symmetric $0$–$1$ matrix, with diagonal zero, and use energy $n^{-2}\sum_{A,B}|A||B|p(A,B)^2$ summed over ordered pairs, allowing $A=B$ with the full square matrix density. It is at most 1 and nondecreasing under refinement, by the weighted variance formula. If the sum exceeds $\varepsilon n^2$, for each irregular pair choose witness subsets of relative sizes at least $\varepsilon$ with deviation greater than $\varepsilon$. Refine each class by every witness subset belonging to that class, into at most $2^{t}$ pieces. On an irregular rectangle, the refinement distinguishes the witness subrectangle, of relative area at least $\varepsilon^2$; Cauchy–Schwarz, or conditional variance followed by Jensen on that subrectangle, shows its energy increment is at least $\varepsilon^4 |A||B|/n^2$. Thus the total increases by more than $\varepsilon^5$. Only finitely many such steps occur, with the number of classes bounded by iterating $t\mapsto t2^t$ starting at $h$. This gives the claim without an equipartition or an exceptional remainder. $\square$

Call a class pair mixed if it is regular, lies in two distinct initial intervals, and its density $p$ belongs to $[\delta,1-\delta]$. Form a reduced simple graph on the classes, with exactly these edges.

**Lemma 2.** The mixed reduced graph is triangle-free.

Proof: A triangle would consist of classes $A,B,C$ in three different initial intervals, say in that order. On a regular pair $(A,B)$, fewer than $\varepsilon|A|$ vertices of $A$ have comparison-neighborhood in $B$ of size strictly less than $(1-p(A,B)-\varepsilon)|B|$: otherwise that bad vertex set and all of $B$ contradict regularity. Likewise fewer than $\varepsilon|A|$ vertices have incomparable-neighborhood in $C$ of size strictly less than $(p(A,C)-\varepsilon)|C|$. Since $2\varepsilon<1$, there exists $a$ avoiding both bad sets. Its comparison-neighbors $B'$ in $B$ and incomparable-neighbors $C'$ in $C$ have sizes at least $(\delta-\varepsilon)|B|$ and $(\delta-\varepsilon)|C|$. The complement of a regular pair is regular. The comparison density between $B',C'$ is at least $1-p(B,C)-\varepsilon\ge\delta-\varepsilon>0$. Hence some $b\in B',c\in C'$ satisfy $b<c$ in $P$. By the order of the intervals and the definition of $B'$, $a<b<c$ in $P$, contradicting $a$ incomparable to $c$. $\square$

For any vertex set $S$, let $s_A=|S\cap A|$. The number of unordered positions between the mixed class pairs inside $S$ is $\sum_{AB\ {\rm mixed}}s_As_B\le |S|^2/4$: blow up each reduced vertex into an independent set of size $s_A$ to obtain a triangle-free graph. To recall Mantel's inequality, for an edge $u v$ of a triangle-free graph on $N$ vertices the degrees sum to at most $N$. Summing over edges gives $\sum_v d(v)^2\le Ne$. By Cauchy–Schwarz this is at least $4e^2/N$, implying $e\le N^2/4$ for $e>0$, also true when $e=0$.

## 3. Exceptions and the entropy cap

Put $H(p)=-p\log p-(1-p)\log(1-p)$, with endpoint values zero. For each vertex $v$ in class $A$, sum the deviations
\[
 b_v=\sum_{\substack{B:\ (A,B)\ {\rm regular}\\
 A,B\ {\rm in\ different\ intervals}}}
 |\deg_G(v,B)-p(A,B)|B||.
\]
The absolute bars enclose the difference between the degree and $p(A,B)\cdot |B|$. For any regular pair, fewer than $2\varepsilon|A|$ vertices deviate by more than $\varepsilon|B|$, by the two regularity tests with all of $B$. Consequently the total deviation for this ordered pair is at most $3\varepsilon|A||B|$. Summing gives $\sum_v b_v\le3\varepsilon n^2$. Let $Z=\{v:b_v>\sqrt{\varepsilon}n\}$, so $|Z|\le3\sqrt\varepsilon n$.

Refine every class into its ordinary and exceptional parts outside and inside $Z$, deleting empty parts. Call these refined types $X_1,\ldots,X_u$, with $u\le 2t$, each still lying in one initial interval. For cross-interval type pairs define a constant weight $c_{ij}$ as follows:
- if either type is exceptional, or the original class pair is irregular, take $c_{ij}=1$;
- otherwise both types are ordinary in a regular original pair; set $c_{ij}=H(p_{ij})$ where $p_{ij}$ is the original density.
Within-interval pairs have weight zero and will be treated separately.

For any nonempty set $S$ let its weight be the sum of these pair weights over all unordered cross-interval positions contained in $S$, not merely the edges of $G$. Put $D=\max_S w(S)/|S|$. By Lemma 2, ordinary mixed pairs contribute at most $|S|^2/4$. Regular nonmixed pairs contribute at most $H(\delta)|S|^2/2$ by monotonicity and symmetry of binary entropy. Irregular pairs contribute at most $\min(|S|^2/2,\varepsilon n^2)$; upon division by $|S|$ this is at most $\sqrt{\varepsilon}n$ (use the smaller term, or their geometric mean). Positions meeting $Z$ contribute at most $|Z||S|$. Counting overlaps in these upper bounds is harmless. Therefore
\[
 D\le n\left(\frac14+\frac{H(\delta)}2+4\sqrt{\varepsilon}\right). \tag{1}
\]
For ordinary $v\in X_i$ its sum of deviations across good regular ordinary types $X_j$ is at most $b_v+|Z|$. Indeed for $X_j=B\setminus Z$,
\[
 |\deg(v,X_j)-p_{ij}|X_j||\le
 |\deg(v,B)-p_{ij}|B||+|B\cap Z|
\]
and each such original class $B$ occurs at most once as an ordinary target. Thus this sum is at most $4\sqrt{\varepsilon}n$. \tag{2}

## 4. Charge entropy to the receiving vertices

For each unordered cross-interval pair $i,j$ give a demand $c_{ij}|X_i||X_j|$ that may be allocated fractionally to either of its endpoints $i,j$. Give type $i$ capacity $D|X_i|$. Feasibility follows by weighted Hall/max-flow: every subset of demand nodes has both endpoints in its neighbor type set $I$; its total demand is at most $w(\bigcup_{i\in I}X_i)\le D\sum_{i\in I}|X_i|$. The network has source-to-demand capacities equal to demands, unlimited demand-to-eligible-type arcs, and type-to-sink capacities. The asserted cuts therefore imply full demand flow. This holds for real capacities as well (finite-dimensional max-flow, or limit of rational feasible allocations). For positive demand let $\tau_{ij}$ denote the fraction sent to type $i$, so $\tau_{ij}+\tau_{ji}=1$. For zero demand choose any such complementary pair. Dividing the capacity inequality by $|X_i|$ yields
\[
 \sum_{j:\ {\rm cross\ interval}} \tau_{ij}c_{ij}|X_j|\le D. \tag{3}
\]

Let $R=\lceil(\log n)^3\rceil$. Split each type into nonempty macroblocks of size at most $R$, using at most $\lceil |X_i|/R\rceil$ blocks. Their total number $q\le n/R+u$. Independently for each pair of blocks in distinct intervals, of types $i,j$, designate the first block as receiver and the other as head with probability $\tau_{ij}$ (otherwise reverse). Each unordered cross-interval position belongs to exactly one oriented block pair. For $v\in X_i$, let $P_{v,j}$ be the number of its potential positions toward type $j$ assigned to the block containing $v$ as receiver, and $E_{v,j}$ the number of actual incomparability edges among those positions. They have expectations $\tau_{ij}|X_j|$ and $\tau_{ij}\deg(v,X_j)$ respectively, because every opposite block in that type uses the same allocation probability.

For each fixed $v,j$, each random sum comprises independent increments of magnitude at most $R$, with at most $q$ summands. Its fourth centered moment is at most $3(qR^2)^2$ up to a harmless absolute constant: expand the fourth power of a sum of centered independent variables, leaving only one-index and paired-index terms. Sum these fourth powers over the at most $2nu$ variables. Some orientation makes their sum at most the expectation $O_u(n(qR^2)^2)=O_u(n^3R^2)$. Every individual deviation is then $O_u(n^{3/4}R^{1/2})=o(n)$, uniformly since $u$ is fixed. Fix that orientation. In particular (3) implies for all $v$
\[
 \sum_j c_{ij} P_{v,j}\le D+o(n). \tag{4}
\]
For ordinary types, using (2) gives
\[
 \sum_{j:\ {\rm good}}|E_{v,j}-p_{ij}P_{v,j}|
 \le 4\sqrt{\varepsilon}n+o(n). \tag{5}
\]
Here and below good means ordinary and regular cross-interval pair, including nonmixed regular pairs; bad types have weight 1. Equation (5) follows by replacing both terms by their expectations, whose difference is $\tau_{ij}(\deg(v,X_j)-p_{ij}|X_j|)$, then summing errors over fixed $u$.

## 5. Exact ordered biclique decomposition from row entropy

For each head macroblock $Q$, aggregate all receiver macroblocks assigned to it, but separately those in earlier intervals and those in later intervals. Thus there are at most two binary link matrices per head: columns are the vertices of $Q$ in their natural order, and rows are all vertices from the chosen side's receiver blocks. Rows from different receiver macroblocks are placed in the same link. Each cross-interval edge of $G$ appears in exactly one link. Crucially, every vertex in a link's rows is earlier than every head-column vertex, or all are later. We never mix the two directions.

Set $B=\lfloor n/R^8\rfloor$ and $M=\log B-\log R=(1-o(1))\log n$; restrict to sufficiently large $n$ so $B>R$. In each link slice each row into consecutive nonempty column intervals by taking at each step the longest possible remaining initial segment for which $\binom{\ell}{a}\le B$, where $\ell$ is segment length and $a$ its number of ones. Singletons qualify. Any nonfinal slice has $\binom{\ell}{a}>B/R$, because extending it by the next bit would exceed $B$, and the ratio of the two binomial coefficients is at most $\ell+1\le R$ in either bit case. Thus if a row has $s$ slices,
\[
 (s-1)M \le \sum_{\rm slices}\log \binom{\ell}{a}
 \le \log\binom{\ell_{\rm row}}{a_{\rm row}}.
\]
The last inequality is the injection assigning to each slice a subset of its prescribed size and taking their union.

For every interval of columns and every nonempty subset $T$ of that interval, collect all rows having a slice on that interval with exactly $T$ as its ones. If there are any, create the biclique between $T$ and that row set. Every one-entry belongs to exactly one of these bicliques. The load on a row is at most its slice count, since slices with zero ones produce none. For a fixed link the number of possible guests is at most $R^2(R+1)B$: there are at most $R^2$ intervals and at most $R+1$ possible cardinalities, each admitted cardinality contributing at most $B$ subsets. This is $O(n/R^5)$, uniformly for every head vertex's load from that link. A vertex is a head in at most two links, so its total head charge is $o(n/\log n)$.

Each receiving vertex belongs to at most $q$ link rows (one per opposing head block). For vertex $v$, group those rows by head type $j$. The product of the row binomial coefficients in such a group is at most $\binom{P_{v,j}}{E_{v,j}}$ by the same disjoint-position injection, including the empty group convention. The standard bound $\log\binom{a}{b}\le a H(b/a)$ follows by considering the probability of the $b$-success event for independent Bernoulli variables of mean $b/a$; endpoints follow directly. Hence the total receiving charge is at most
\[
 q+\frac1M\sum_{j:P_{v,j}>0} P_{v,j} H(E_{v,j}/P_{v,j}). \tag{6}
\]
For a bad pair the summand is at most its positional weight $P_{v,j}c_{ij}=P_{v,j}$. For a good pair it is at most
$P_{v,j}c_{ij}+P_{v,j} H(|E_{v,j}/P_{v,j}-p_{ij}|)$.
To see this entropy inequality, couple Bernoulli variables of means $r,s$ using the same uniform variable; their mismatch probability is $|r-s|$. Either variable is determined by the other and the mismatch bit; the entropy chain rule gives $|H(r)-H(s)|\le H(|r-s|)$.

For each ordinary $v$, pad the good positional weights by a zero argument with remaining weight up to $n$, since all $P_{v,j}$ sum to at most $n$. Concavity then gives a total error at most $nH((\sum_{\rm good}|E-pP|)/n)$. For sufficiently small fixed $\varepsilon$ and large $n$, (5) bounds this by $nH(5\sqrt\varepsilon)$ using monotonicity below $1/2$. For exceptional $v$ no good group is needed and the error is zero. Equations (1), (4), (6) therefore show every vertex's cross-interval biclique load, head plus receiver, is at most
\[
 \left(\frac14+\frac{H(\delta)}2+4\sqrt\varepsilon+
 H(5\sqrt\varepsilon)+o(1)\right)\frac{n}{\log n}. \tag{7}
\]
All little-oh terms are uniform over the input poset for fixed $h,\varepsilon,\delta$, because the number of types is uniformly bounded.

Each biclique has one side entirely earlier than the other in $L_0$, and all cross-side pairs are incomparable in $P$. Put the later side first, the earlier side second, and within each side use the induced order of $L_0$. This is a PLE of $P$: there is no prescribed cross-side comparison to violate, and each within-side comparison follows $L_0$. It reverses every edge covered by the biclique relative to $L_0$. Thus the cross-interval PLE family has the same multiplicity upper bound as (7). Retain only one copy if two PLEs coincide, which cannot harm coverage.

## 6. Within intervals, conclusion, and lower bound

Within any initial interval of size $m$, split its linear order into consecutive small blocks of length at most $s=\max(1,\lfloor\log m-2\log\log m\rfloor)$ for $m\ge 3$ (handle smaller $m$ directly). For each block $Q$, assign every edge from it to a later block to head $Q$. Group the later vertices by their exact nonempty incomparability-neighbor subset of $Q$. Each subset and receiver group gives a biclique, with the vertices ordered in separated intervals of $L_0$ and hence one reversing PLE as above. Each vertex is head for at most $2^s$ guests from its own block and is receiver for at most $\lceil m/s\rceil$ earlier blocks. Within its own small block, individually cover each incomparable pair by its two-element reverse PLE, at most $s-1$ occurrences per vertex. For $m\to\infty$ this bounds the total at $(1+o(1))m/\log m$. In particular for fixed $h$ and the balanced intervals, the contribution is at most $(1/h+o(1))n/\log n$.

Add the full linear extension $L_0$ to this within-interval reversing family and the cross-interval PLEs. Every comparable pair appears in its prescribed order in $L_0$. Every incomparable pair appears in its forward order there and in its reverse order in one of the constructed PLEs. The union is a local realizer. Equation (7) now yields
\[
 \limsup_{n\to\infty}\frac{\log n}{n}\max_{|P|=n}\operatorname{ldim}P
 \le \frac14+\frac1h+\frac{H(\delta)}2+4\sqrt\varepsilon+H(5\sqrt\varepsilon).
\]
For each fixed $h,\delta$, let $\varepsilon\downarrow0$ (with $\varepsilon<\delta/3$ and $5\sqrt\varepsilon<1/2$), then let $\delta\downarrow0$, then $h\to\infty$. The desired upper constant is $1/4$.

For completeness we give the known lower mechanism, credited to Lewis and Crespelle. On fixed labeled antichains of sizes $\lfloor n/2\rfloor$ and $\lceil n/2\rceil$, independently choose every possible comparison from the first antichain upward into the second. All $2^{\lfloor n^2/4\rfloor}$ choices are distinct valid posets. A local realizer of multiplicity $k$ has total occurrences at most $nk$. Choose an arbitrary order of its nonempty PLEs, concatenate the words of element labels, and flag the final letter of each PLE; this is a word of length at most $nk$ over at most $2n$ symbols. It determines the encoded family. The family determines the whole poset: every pair appears at least once, and precisely incomparable pairs appear in both orders. Thus at most $\sum_{j\le nk}(2n)^j\le(2n)^{nk+1}$ such posets have local dimension at most $k$. For any fixed $\eta>0$, setting $k=\lfloor(1/4-\eta)n/\log n\rfloor$ gives the proportion at most $2^{-\eta n^2+o(n^2)}$. The uniform upper bound and this lower bound imply convergence in probability to the quarter constant for a random balanced two-level poset, and the same leading coefficient in expectation by boundedness from the uniform upper theorem. This completes the proof.

## 7. Scope

The theorem concerns all finite posets, without a height restriction. It does not assert a quantitative finite-$n$ convergence rate beyond the uniform little-oh (the regularity proof supplies a very large threshold). No efficient uniform algorithm in the accuracy parameter is claimed. The leading constant and the mechanism are the contribution: a transitivity-driven triangle obstruction in an interval-refining entropy partition, and the weighted Hall balancing needed to pass from total compression to maximum multiplicity. Regularity, Mantel, entropy continuity, weighted Hall, the earlier biclique slicing method and the lower entropy bound are explicit antecedents.

## Verification receipt

Fresh direct source checks: Lewis v2 §3 Theorem 4 states the quarter lower bound and explicitly the balanced two-level specialization; Damásdi et al. §3 gives the biclique and split comparison; Krapivin et al. §9 notes the improved upper constant from the sharp biclique decomposition. Current targeted searches found no matching upper quarter constant. Fresh 07:28 UTC WRS 14,045 and AIRR 5,360 full-record local dimension/poset and local-realizer aliases returned zero exact relevant records. This is a scoped search, not a universal priority assertion.

Prior, discovery and Director independently cold HARD on the 20,606-byte mathematical proof: each reconstructed weighted regularity, mixed triangle exclusion, induced density cap, exception handling, weighted Hall orientation, fourth moment, ordered slicing, reversing PLEs and encoding lower bound. Frozen after all three cold reviews; source/receipt edits only.
