# K-primitivity of tournaments: exact maximum, all two- and three-color quotas, and the full literal ratio question

January 2, 2027. Complete proof; internally independently reconstructed.

## 1. Historical source and precise claims

A finite digraph is primitive when there is a common positive length of directed walk between every ordered pair of its vertices, including a vertex and itself. Here directed walks may repeat edges and vertices. An arc coloring into \(k\) colors is called \(k\)-primitive when there is one vector \((h_1,\ldots,h_k)\) of positive integers such that every ordered vertex pair is joined by a walk using exactly \(h_j\) arcs of color \(j\) for every \(j\). Every color must be used. A digraph is \(k\)-primitive if it admits such a coloring.

Beasley–Mousley [BM], *k-Primitivity of digraphs*, Linear Algebra and its Applications 449 (2014), 512–519, and the earlier 2013 REGS formulation [REGS], ask for the maximum number of colors admitting this property on tournaments. In [REGS], Problem 1 asks to determine the largest \(k\) for which **every** primitive tournament on \(n\) vertices is \(k\)-primitive, giving the bounds
\[
 \binom{n-1}{2}\le k_{\max}(n)<\binom n2-\left\lceil n/4\right\rceil
 \quad(n\ge4).
\]
The actual [BM] journal abstract and Nej's 2024 review [N, §3.1] instead explicitly describe the maximum over **some** strongly connected \(n\)-tournament, with the same prior bracket. These two quantifications have the same answer below. Moreover, [N, Research problem 1] literally asks to classify strong \(n\)-tournaments that are \(k\)-primitive but not \((k+1)\)-primitive within this bracket.

[REGS, Problem 2] asks which positive block sizes \((\ell_1,\ldots,\ell_k)\) allow an \((\ell_1,\ldots,\ell_k)\)-ratio coloring that is \(k\)-primitive for every primitive tournament. By this definition the players successively choose \(\ell_1,\ldots,\ell_k\) previously uncolored arcs for their respective colors, repeat the cycle, and stop when the last arc is colored, permitting the final player's turn to be incomplete. These are existential color choices, not a winning strategy against hostile players. In particular the allowed colorings for a fixed number of arcs are exactly those of the resulting prescribed color class sizes. [REGS] explicitly credits Beasley–Neal [BN] for the all-ones two-color case and [BM] for the all-ones three-color case. [N, Research problem 2] reasks the ratio-color question in 2024, with a general-digraph extension.

**Theorem 1 (complete maximum and pointwise classification).** For every strong tournament \(T\) on \(n\ge4\) vertices,
\[
 \boxed{\quad T\text{ admits a }k\text{-primitive coloring}
          \quad\Longleftrightarrow\quad
           1\le k\le \binom{n-1}{2}.\quad}                            \tag{1}
\]
Consequently both the existential and universal tournament extremal numbers in the sources are exactly \(\binom{n-1}{2}\). The requested classification in [N, Research problem 1] consists of every strong tournament at precisely that value, and none of them at any larger value. Every strong tournament of order at least four is primitive (also follows directly from the proof). The one-vertex loopless tournament is excluded because no positive-length walk exists, and the only strong three-vertex tournament is a directed triangle, which is not primitive.

**Theorem 2 (unrestricted positive quotas).** Let \(T\) be a strong tournament of order \(n\ge4\), with \(m=\binom n2\) arcs. For every \(k=1,2,3\), and **every** prescribed ordered tuple of positive integers \((a_1,\ldots,a_k)\) of sum \(m\), there exists a \(k\)-primitive coloring having exactly those color class sizes.

More generally, arbitrary positive quotas with \(1\le k\le \binom{n-1}{2}\) can always be realized if any quota is at least \(n\). A second broad sufficient criterion is the existence of a vertex having at least \(h\) outneighbors or at least \(h\) inneighbors, where \(h\ge2\), \(\binom h2\ge k\), and some quota is at least \(h+1\). Every tournament has a vertex with at least \(\lceil(n-1)/2\rceil\) neighbors all in the same direction (indeed every vertex does). Thus for fixed \(k\) and all \(n\ge2k+1\), every positive quota tuple is realizable: its largest quota is at least \(m/k\ge n\), and it follows automatically that \(k\le\binom{n-1}{2}\). In particular every fixed positive ratio tuple is realizable on every sufficiently large strong tournament, with an explicit sufficient size ensuring that all colors have been scheduled.

**Theorem 3 (literal all-orders ratio answer).** With the exact wording of [REGS, Problem 2], for every primitive tournament, equivalently every strong tournament on \(n\ge4\), the ratio tuple works if and only if
\[
 \boxed{\qquad 1\le k\le3,\qquad
           \ell_1+\cdots+\ell_{k-1}\le5.\qquad}                       \tag{2}
\]
For \(k=1\) this is an empty sum and is zero. The interpretation of the quantifier is important: if the question instead fixes a particular order \(n\), then (2) is not asserted as a characterization for arbitrary \(k\), and if it asks only sufficiently large tournaments, every fixed tuple works by Theorem 2. We therefore give both the literal all-orders and the eventual interpretations, and a complete fixed-order quota theorem in the two- and three-color cases. No arbitrary fixed-order \(k\ge4\) quota classification is claimed.

The proofs use elementary integral circulation algebra. The decisive new facts are a signed transitive-triangle circulation of total weight \(\pm1\), a full-rank cycle-space coloring obtained by merging all tree arcs into its color, and a separate local star construction for the small quota cases. The Olesky–Shader–van den Driessche characterization of an already-colored digraph is prior and is explicitly credited.

## 2. Integer circulation formulation

For a strongly connected finite digraph \(D=(V,E)\) with \(n\ge2\), \(m=|E|\), fix the vertex–arc incidence homomorphism
\[
 B:\mathbb Z^E\longrightarrow \mathbb Z_0^V,\qquad
 B{\bf e}_{a}={\bf e}_{\operatorname{head}(a)}
                    -{\bf e}_{\operatorname{tail}(a)},\qquad
 \mathbb Z_0^V=\{z\in\mathbb Z^V:\sum_v z_v=0\}.
\]
Here \({\bf e}\) denotes a standard coordinate basis vector. Loops, if present in a broader directed graph, have incidence zero. The map is onto because an undirected spanning tree has an oriented integer path between every two vertices, using its actual arcs with coefficients \(\pm1\), so realizes any demand \({\bf e}_v-{\bf e}_u\). Put \(L=\ker B\), the integer circulation lattice. Its rank is \(m-n+1\).

If \(c:E\to[k]\) is a coloring using every color, write
\[
 C:\mathbb Z^E\to\mathbb Z^k,\quad (Cx)_i=\sum_{a:c(a)=i}x_a .
\]
This is an onto homomorphism. The following equivalent criteria are useful:
\[
 \begin{split}
 &\text{the coloring is }k\text{-primitive};\\
 & C(L)=\mathbb Z^k;\\
 & B(\ker C)=\mathbb Z_0^V.                                           \tag{3}
 \end{split}
\]
The second criterion is equivalent to the classical full-gcd condition of [ODV] on the color-count matrix of directed cycles. We provide a short direct proof of all equivalences, in particular so that negative coefficients in the fundamental circulations below cause no issue for the eventual nonnegative walks.

Suppose first the common color-count vector exists. For any \(u,v\), compare the directed \(u\)-to-\(v\) walk with a directed closed \(u\)-to-\(u\) walk of the same vector. Their integer arc-count difference has color image zero and incidence image \({\bf e}_v-{\bf e}_u\). All such images generate \(\mathbb Z_0^V\), proving the third condition.

To see that the third implies the second, let \(w\in\mathbb Z^k\). Because \(C\) is onto, pick \(x\in\mathbb Z^E\) with \(Cx=w\). Choose \(y\in\ker C\) with \(By=-Bx\). Then \(x+y\in L\) has color image \(w\). Conversely, if \(C(L)=\mathbb Z^k\), then for any desired zero-sum incidence \(b\) first choose \(x\) with \(Bx=b\), then a circulation \(y\) whose color image is \(-Cx\); now \(x+y\in\ker C\) maps to \(b\).

Finally assume the second condition. By strong connectedness every arc belongs to a directed closed walk; the sum \(z\) of a chosen one for each arc is a circulation with every coordinate at least one. For every ordered pair \(u,v\), choose an actual directed path (empty if \(u=v\)) with count vector \(p_{uv}\), and a signed integer circulation \(y_{uv}\) such that \(Cy_{uv}=-Cp_{uv}\). There are finitely many ordered pairs. Choose one large integer \(N\) such that all coordinates of
\[
           f_{uv}=p_{uv}+y_{uv}+Nz
\]
are strictly positive for every pair. They have incidence \({\bf e}_v-{\bf e}_u\) and color image the same \(NCz\), whose coordinates are positive. Replace each arc by \(f_{uv}(a)\) private copies. The resulting directed multigraph is connected on its nonisolated support (in fact it includes every original arc) and balanced except for precisely the one outgoing surplus at \(u\) and incoming surplus at \(v\), or entirely balanced when \(u=v\). The elementary directed Euler trail criterion supplies a directed \(u\)-to-\(v\) walk using exactly those arc copies. If \(u=v\), the Euler circuit can start there because every vertex has positive incident degree. Thus every ordered pair has the required common positive color-count vector, proving the first condition.

For completeness, the usual directed cycle formulation agrees with \(C(L)\). Every integer circulation is a difference of two nonnegative integer circulations: add a sufficiently large multiple of the strictly positive circulation \(z\). A nonnegative integer circulation decomposes into directed cycles by following positive outgoing edges until a cycle appears, subtracting its unit circulation, and repeating; balance guarantees this can continue until all edges are exhausted. Thus directed cycle vectors generate \(L\) over \(\mathbb Z\), and their color images generate \(C(L)\). The condition that they generate \(\mathbb Z^k\) is exactly that the gcd of all \(k\)-by-\(k\) minors of their matrix equals one, by the integer Smith normal form. This is the known [ODV] criterion. All later proofs work directly with the equivalent lattice form (3).

Immediately, any \(k\)-primitive coloring of a strong digraph satisfies the universal upper bound
\[
                            k\le m-n+1.                               \tag{4}
\]
Indeed \(L\) has this rank and a surjection onto \(\mathbb Z^k\) requires at least rank \(k\). This simple restriction is stronger than merely counting distinct directed cycles. It is also necessary for nonnegative matrix tuples arising from a partition of the arcs; no claim is made about arbitrary nonnegative matrices whose support patterns overlap.

## 3. A signed-unit cycle attains the rank ceiling

Fix any undirected spanning tree of the underlying digraph, with a designated actual arc for each tree edge. Write \(J\subset E\) for the set of all non-tree arcs (including any other parallel arcs or loops). Then \(|J|=r=m-n+1\), and the coordinate projection \(L\to\mathbb Z^J\) is an isomorphism. Indeed for every chord \(f\in J\), the signed tree path from its head to its tail together with the actual arc \(f\) is an integer circulation \(z_f\) having chord coordinate one at \(f\) and zero at every other chord. A loop already supplies such a vector on its own. Any circulation minus the corresponding integral combination of these vectors is supported on a tree and must vanish (use the incidence equation at a leaf and remove it inductively). Thus the \(z_f\) form a basis.

Suppose the digraph has an underlying cycle \(Q\) with a specified traversal whose signed arc count equals \(+1\) or \(-1\): each arc contributes \(+1\) when traversed with its actual orientation and \(-1\) when traversed against it. We allow a loop to provide a one-arc cycle, or a two-edge undirected multigraph cycle if applicable; the tournament application only needs an ordinary triangle. Pick one arc \(e\) of \(Q\) and extend the path of remaining cycle edges to an undirected spanning tree \(S\), which can be done because the path has no cycle and the underlying graph is connected. Use the actual arcs along this tree. The chord \(e\)'s fundamental circulation is precisely \(Q\)'s signed incidence vector or its negative, chosen to have \(e\)-coordinate one. Its total arc-coordinate sum is therefore \(\pm1\).

Now give every chord \(f\in J\) its own distinct color \(f\). Assign every tree arc color \(e\). This is an \(r\)-coloring: one class has \(n\) arcs, and the other \(r-1\) classes each have one arc. In the fundamental circulation basis \(z_f\), the color-count matrix has every row \(g\ne e\) equal to the corresponding row of the identity matrix, because its color contains the unique chord \(g\). The remaining row may have other entries, but its \(e\)-column entry equals the sum of all coordinates of \(z_e\), which is \(\pm1\) because all arcs of \(Q\) belong to color \(e\). Expanding the determinant along the other identity rows gives exactly \(\pm1\). Thus \(C(L)=\mathbb Z^r\), and (3) proves that the coloring is \(r\)-primitive.

Every fewer-color coloring obtained by merging nonempty classes of this coloring is primitive in its number of colors. In fact a merger is composition \(C'=MC\) with \(M:\mathbb Z^r\to\mathbb Z^k\) the onto map that sums coordinates within the new classes; hence \(C'(L)=M(\mathbb Z^r)=\mathbb Z^k\). This reproduces in the present constructive case the known class-merger principle of [BM].

For a tournament on \(n\ge4\), there is always a transitive triangle: choose a vertex with at least two outneighbors, possible because the average outdegree is \((n-1)/2>1\), and take those two neighbors, which have exactly one arc between them. Its three arcs can be traversed around the triangle with two forward and one backward, giving signed sum one. Thus the construction works for every strong \(n\)-tournament. Since \(m=\binom n2\), the ceiling (4) equals \(\binom{n-1}{2}\). This proves (1) in full, without needing a separate theorem on periods of strong tournaments. Existence of a \(k\)-primitive coloring implies ordinary primitivity by summing the color-count coordinates; hence the asserted equivalence of strong and primitive at orders at least four holds in this case (ordinary primitivity always implies strong connectivity). The source's lower bracket is attained universally and its loose upper is sharpened to equality.

The same proof yields the stated broader sufficient condition for any strongly connected digraph with a signed-unit underlying cycle. A directed triangle is not a signed-unit cycle; its signed sum in either orientation is \(3\) or \(-3\). The transitive triangle is the critical distinction.

## 4. Arbitrary quota constructions

Let \((a_1,\ldots,a_k)\) be positive integers summing to \(m\). First suppose one, say \(a_i\), is at least \(n\). In the maximal coloring of §3, assign its unique \(n\)-arc class to color \(i\), and distribute the remaining \(r-1=m-n\) singleton chord classes among the \(k\) desired colors: \(a_i-n\) additional ones to \(i\), and \(a_j\) to each \(j\ne i\). Their required counts are nonnegative and sum \(m-n\). Every final class is nonempty. This is an onto merger of the maximal coloring; it remains primitive by the same lattice argument. This proves the first general quota condition.

Here is the second general construction, not dependent on the tree-heavy class. Choose a vertex \(v\) with \(h\) distinct neighbors \(w_1,\ldots,w_h\) all outneighbors or all inneighbors, and assign all \(h\) arcs between \(v,w_j\) to color \(i\) whose quota is at least \(h+1\). Among the \(\binom h2\) arcs between the neighbors choose any \(k\) distinct ones and give these \(k\) arcs the \(k\) different colors, including one of color \(i\). This uses \(h+1\) arcs of color \(i\) and one of every other color, fitting the quotas. For any one of these selected chords \(w_jw_l\), the signed circulation on the triangle \(v,w_j,w_l,v\) has zero net contribution from the two arcs at \(v\): since they have the same actual direction relative to \(v\), one is traversed forward and the other backward, and they have the same color. The remaining chord gives precisely plus or minus the unit vector of its color. Thus these \(k\) integer circulations have color images generating all of \(\mathbb Z^k\), regardless of how the other arcs are colored. Fill the remaining arcs arbitrarily to meet the quotas; this is possible by the count inequalities and the total sum. Equation (3) proves the resulting coloring is \(k\)-primitive.

The quota criterion is invariant under permuting color names and does not impose an extra proper-edge-coloring restriction (adjacent arcs may and often must have the same color in this problem). Since every vertex of a tournament has at least \(\lceil(n-1)/2\rceil\) neighbors in one of its two directions, the stated uniform consequence follows.

For every \(n\ge2k+1\), the largest quota is at least \(m/k=n(n-1)/(2k)\ge n\). The first construction applies, proving the all-positive-quota result at all such orders. It remains to establish the small orders for \(k=2,3\) to obtain Theorem 2 exactly.

## 5. All small quota cases without computation

For \(k=1\) any strong tournament at the considered orders is primitive by §3. For \(k=2\), the first condition gives all orders \(n\ge5\). At \(n=4\), the only positive pair quotas, up to permuting their names, without a quota at least four are \((3,3)\); this follows from the \(k=3\) witness \((1,2,3)\) by merging its 1-arc and 2-arc classes.

For \(k=3\), the first condition handles all \(n\ge7\). The only positive triples up to name permutations with maximum strictly below \(n\) at each remaining order are
\[
\begin{array}{c|c}
 n& (a_1,a_2,a_3)\text{ up to permutation}\\ \hline
 4&(1,2,3),\ (2,2,2)\\
 5&(2,4,4),\ (3,3,4)\\
 6&(5,5,5).
\end{array}                                                         \tag{5}
\]
For example the sums are respectively 6, 10, 15; with three entries each at most \(n-1\), the listed partitions give exactly those sums.

When \(n=6\), every vertex has at least three same-direction neighbors. Each quota is five. Use the star construction of §4 with \(h=3\) and \(k=3=\binom32\).

When \(n=5\), if some vertex has at least three neighbors in the same direction, the star construction with \(h=3\) applies because the largest quota in either listed case is four. Otherwise every vertex has exactly two outneighbors and two inneighbors. Pick any vertex \(v\). Its two outneighbors \(u_1,u_2\) supply a triangle; assign the two arcs between \(v\) and these vertices, and the chord between them, all color \(A\). The two inneighbors \(w_1,w_2\) likewise supply a triangle; give its three arcs color \(B\). These six arcs are distinct, since the two neighbor pairs are disjoint. Assign a single mixed chord between some \(u_j\) and \(w_l\) color \(C\). Its triangle with \(v\) is a signed circulation whose color vector includes \(C\)-coordinate \(\pm1\), and whose other coordinates occur only at \(A,B\). The first two triangles each have signed color count precisely plus or minus the unit of its own color (the two arcs at \(v\) cancel). Consequently the three color vectors generate \(\mathbb Z^3\), independently of the colors of the other three arcs. For quotas \((2,4,4)\) take \(A,B\) the two quotas four; for \((3,3,4)\) take \(A,B\) any two quotas at least three. Then the assigned colors respect the quotas, including a positive quota for \(C\). Fill remaining arcs to match them. This proves the only remaining \(n=5\) case.

When \(n=4\), every strong tournament is equivalent up to relabeling and global arc reversal to the following orientation on \(0,1,2,3\): order the unordered pairs as \(01,02,03,12,13,23\), direct each from its larger to its smaller endpoint except \(03\), directed from \(0\) to \(3\). To verify the assertion, a strong finite tournament contains a directed cycle and hence a directed triangle (a shortest directed cycle of length at least four is shortened by a chord). The fourth vertex has mixed orientation toward the triangle, since otherwise the tournament is not strong. Its outneighbors in the triangle number one or two; global reversal exchanges these cases, and cyclic permutation of the triangle makes all choices of the unique outneighbor equivalent. The displayed orientation contains the directed triangle \(0\to3\to2\to0\) and its remaining vertex has mixed adjacency to it. This proves the assertion. Relabeling preserves all color quota feasibility, and reversing every arc also preserves it because every required walk reverses to a walk for the opposite ordered vertex pair with the same color-count vector.

Use the three signed triangle circulations traversed as \(0,1,2,0\), \(0,1,3,0\), and \(0,2,3,0\); in the ordered arc basis above they are
\[
  -{\bf e}_{01}-{\bf e}_{12}+{\bf e}_{02},\qquad
  -{\bf e}_{01}-{\bf e}_{13}-{\bf e}_{03},\qquad
  -{\bf e}_{02}-{\bf e}_{23}-{\bf e}_{03}.
\]
These are integer circulations even if some traversals go against actual arc orientation; §2 shows precisely why they suffice.

For the quota tuple \((1,2,3)\), give the six arcs in the displayed order colors
\[
                           (A,B,C,C,C,B).
\]
Their three signed color vectors, written as rows in the order \(A,B,C\), are
\[
                    \begin{pmatrix}
                         -1&1&-1\\
                         -1&0&-2\\
                          0&-2&-1
                    \end{pmatrix}.
\]
Its determinant is \(1\). For the tuple \((2,2,2)\), take instead
\[
                           (A,A,B,C,B,C).
\]
The three vectors are the rows of
\[
                    \begin{pmatrix}
                          0&0&-1\\
                         -1&-2&0\\
                         -1&-1&-1
                    \end{pmatrix},
\]
whose determinant has absolute value one. Hence the color lattices are onto in both explicit colorings. The two disjoint-class sums of the first witness give the final \((3,3)\) two-color case. This completes all entries of (5) analytically. An independent exact finite checker also tests every isomorphism class at these orders; no computation is needed for the proof.

This proves Theorem 2 in every case.

## 6. The ratio question and its quantifier boundaries

Given positive integers \(\ell_1,\ldots,\ell_k\), let \(L_0=\ell_1+\cdots+\ell_k\) and \(s_i=\ell_1+\cdots+\ell_i\), with \(s_0=0\). For every fixed arc count \(m=qL_0+r\), \(0\le r<L_0\), the ratio schedule forces final arc quantities
\[
                 a_i=q\ell_i+
                  \max\{0,\min(\ell_i,r-s_{i-1})\}.                   \tag{6}
\]
This follows by counting \(q\) full rounds plus the remaining partial round. Every coloring with exactly these quantities can be played in that schedule: each player's successive turns take any required number of its already designated color class, which never runs short before its final turn because the total required quantity is exactly (6). No further constraint is imposed by scheduling.

For all \(n\ge4\), we have \(m\ge6\). With positive block sizes and the cyclic schedule, the last color has at least one arc exactly when \(m>s_{k-1}\) if fewer than one full round occurs; if a full round occurs the same inequality holds automatically. Earlier colors then also have at least one arc. Thus all colors occur already at the smallest order \(n=4\), and hence at every larger order, exactly when \(s_{k-1}<6\). If this fails then every proposed coloring on a strong 4-tournament lacks at least the last color, making the required positive common count impossible. Furthermore when \(k>3\), Theorem 1 rules out any \(k\)-primitive coloring of a strong 4-tournament because its integer circulation rank is three. These prove necessity in (2). Conversely if \(k\le3\) and \(s_{k-1}\le5\), then for every \(m=\binom n2\), \(n\ge4\), all quotas in (6) are positive. Theorem 2 supplies the required coloring on every strong tournament with those quotas. It can be arranged in the schedule, proving sufficiency.

For the alternate eventual interpretation, for any fixed positive tuple the first full round is completed once \(m\ge L_0\). For \(n\ge2k+1\) and such \(m\), Theorem 2's first general quota construction applies. Thus every fixed tuple works on every strong tournament at all \(n\) satisfying these two explicit inequalities, which is a complete affirmative eventual answer. In particular for \(k\le3\) at any fixed \(n\ge4\), the precise condition is simply that \(m>s_{k-1}\); for arbitrary \(k\) at fixed \(n\), the two general quota conditions apply but no exhaustive characterization is asserted. The source's all-ones \(k=2,3\) results are precisely special cases of (2), with full credit to [BN,BM], rather than new claims of those special cases.

## 7. A general digraph incidence-difference criterion

The same reformulation provides a useful exact max-color principle beyond tournaments, without claiming that all primitive digraphs attain their cycle-rank ceiling. Let \(D\) be a strongly connected primitive finite digraph on \(n\ge2\) vertices and \(m\) arcs, with each actual arc designated separately. Form the set of all differences
\[
                    b_a-b_b\in\mathbb Z_0^V\qquad(a,b\in E),
             \quad b_a=B{\bf e}_a .
\]
Let \(d(D)\) be the minimum cardinality of a subset of these arc-pair differences which generates \(\mathbb Z_0^V\) as an integer lattice. Such a subset exists: the all-one-color map \(C_1x=\sum_a x_a\) is primitive by hypothesis, so by (3) \(B(\ker C_1)=\mathbb Z_0^V\), and \(\ker C_1\) is generated by all \({\bf e}_a-{\bf e}_b\). In particular \(n-1\le d(D)\le m-1\).

Then the exact maximum possible number of primitive colors is
\[
                          \boxed{k_{\max}(D)=m-d(D).}                 \tag{7}
\]
Indeed given any \(k\)-coloring, in each color class choose one representative arc \(a_0\); the free integer group \(\ker C\) has as a basis precisely the \(m-k\) differences \({\bf e}_a-{\bf e}_{a_0}\) for those arcs \(a\ne a_0\) of each class. If the coloring is primitive, their images under \(B\) generate \(\mathbb Z_0^V\), so \(d(D)\le m-k\) and \(k\le m-d(D)\).

In the reverse direction choose \(d(D)\) generating differences and fix an actual pair of arcs representing each. Regard these pairs as edges in an auxiliary undirected graph whose \(m\) vertices are the actual arcs of \(D\). This graph is a forest. If it contained an undirected cycle, then by orienting its pair differences consistently around the cycle, their sum would telescope to zero as a relation on arc standard coordinate vectors and hence also after applying \(B\). One of them would thus be an integer combination of the others; removing it would still generate the desired vertex lattice, contradicting minimal cardinality. Loops representing zero differences, repeated pairs or oppositely oriented repeats are likewise never needed in a minimum generating set. Consequently the auxiliary graph has \(m-d(D)\) components. Color the arcs of \(D\) by these components. Each selected pair lies in one class, so its coordinate difference belongs to \(\ker C\). Its images still generate all of \(\mathbb Z_0^V\), giving the third condition of (3). Thus this coloring is primitive and attains (7).

In particular the cycle-rank ceiling \(m-n+1\) is attainable if and only if the arc incidence differences contain a basis of the rank-\((n-1)\) zero-sum lattice (equivalently, a choice of \(n-1\) difference columns with determinant \(\pm1\) after deleting one common vertex row). For a primitive digraph the entire set of differences generates that lattice, but not every such generating set has a basis subset: full integer generation by a set of columns does not imply a full-size minor of absolute value one. This is why a mere rank argument does not provide a maximum-color construction for arbitrary primitive digraphs. Our signed-unit cycle theorem is an explicit strong sufficient case, including the full tournament family. No assertion that every primitive digraph with sufficiently many distinct cycles is 3-primitive is made. The general Beasley–Kirkland [BK] counterexamples, for larger numbers of cycles, are not contradicted.

One can also express the fixed-order quota problem exactly in this representation: choose a forest on the arc set whose nonempty component orders are the prescribed quotas, and require its incidence-difference labels to generate \(\mathbb Z_0^V\). Necessity comes from spanning each color class by a tree of representative differences as above; sufficiency is the same as the last paragraph. This is an exact reformulation rather than a polynomial-time optimization algorithm. It gives a natural finite integer certificate for a successful coloring and an arithmetic obstruction when no such forest exists.

## 8. Sources, prior boundaries, and verification

[REGS] Douglas B. West, *K-primitive arc-colorings of digraphs (2012)*, originators LeRoy Beasley and Sarah Mousley, presented by Sarah Mousley, REGS 2013. Actual source https://dwest.web.illinois.edu/regs/kprimarc.html , lines 12–19, contains both literal problems and the bounds and all-ones precedents quoted above.

[BM] LeRoy B. Beasley and Sarah Mousley, *k-Primitivity of digraphs*, Linear Algebra and its Applications 449 (2014), 512–519, DOI https://doi.org/10.1016/j.laa.2014.02.039 . The actual publisher landing-page abstract defines the maximum over some strong tournament; the same loose bracket is reproduced by [N] and the literal [REGS] formulation and is contrasted here with Theorem 1. Mousley's actual May 2013 honors thesis *Tournament Directed Graphs*, https://digitalcommons.usu.edu/honors/652/ , abstract and Chapter 3, gives the same bracket, and Chapter 4 treats a separate Sands–Sauer–Woodrow conjecture. No claim on that separate conjecture is made.

[N] Monimala Nej, *K-Primitivity: A Literature Survey*, arXiv:2402.18586v1 (2024), actual https://arxiv.org/html/2402.18586v1 , §3.1 lines 222–228 verifies the cycle-count criterion, old bracket, and earlier results; lines 243–252 expressly list research problems 1 and 2 on the classification of strongly connected tournaments by exact maximum \(k\), and further game/ratio colorings. Theorem 1 fully answers the first, while Theorems 2–3 give the literal all-orders and eventual ratio answers, plus the exact all-quota theorem in two and three colors. The general digraph ratio question of [N] is not fully solved by (7).

[ODV] D. D. Olesky, B. L. Shader and P. van den Driessche, *Exponents of tuples of nonnegative matrices*, Linear Algebra and its Applications 356 (2002), 123–134, the classical gcd criterion for \(k\)-primitivity; also stated expressly on [REGS] lines 8–9. This criterion is prior; §2 proves the equivalent incidence-lattice description directly for clarity, not a first characterization of already-colored primitive digraphs.

[BK] LeRoy B. Beasley and Steve Kirkland, *A note on k-primitive directed graphs*, Linear Algebra and its Applications 373 (2003), 67–74, actual abstract https://doi.org/10.1016/S0024-3795(02)00574-8 . Every primitive digraph is 2-primitive; for each \(k\ge4\), they construct a primitive digraph with \(k\) cycles which is not \(k\)-primitive. These are exact prior results and distinct from our max-rank/quotas on tournaments. Their separate general three-cycle question is not claimed solved here.

[BN] LeRoy B. Beasley and Cora L. Neal, *Properties of 2-primitive tournament digraphs*, Congr. Numer. 163 (2003), 33–40; [REGS] credits the \((1,1)\) ratio case. [BM] credits the respective \((1,1,1)\) case. The new conclusion is arbitrary quotas, the literal exact ratio condition and broad eventual construction.

Current independent source screening at 16:40 UTC: fresh AIRR 5,406 records, complete cached WRS 14,045 titles (fresh request HTTP 403), two independent normalized queries around k-primitive tournaments, colored walk Parikh/circulation counts, strong tournament/arc colors and incidence rank, no exact result returned. Direct current sources and explicit Hexagon query yielded the actual [REGS], [BM], [N] bracket only, no exact cycle-rank equality; closest unrelated native titles concern tournament zero forcing and cycle packing. The director independently screened the complete recursively expanded own repository at actual main 4f984530: untruncated Combinatorics (3,615 paths), Graph-Theory (5,901), Discrete-Math (894), Theoretical-Computer-Science (1,831), Linear-Algebra (871), Matrix-Theory (14) had no exact Beasley/Mousley/KPrimitive/PrimitiveTournament/ratio color/Olesky/Shader alias. The expanded direct and explicit Hexagon gate at 16:49 UTC on arbitrary quota/ratio and incidence-difference generator criteria was likewise clear in the retrieved sources. Geometry, discovery and prior independently reconstructed the full argument, including the signed Euler equivalence, small-order quota constructions, schedule, and exact incidence-difference maximum principle, with no gap. An exact portable diagnostic (BeasleyMousley-TournamentKPrimitivity-ExactQuotaDiagnostic-20270102.js) replays all six small unordered quota cases across the 1, 6, and 35 isomorphism types of strong tournaments at orders 4, 5, and 6; the proof itself is entirely analytic and does not rely on this finite checker.

The director independently reconstructed the complete core proof (signed incidence and positive Euler construction, cycle-rank determinant, all small quota cases, schedule and minimum difference-generator exact maximum). The core and its separate exact diagnostic are frozen. The later full fixed-order all-quota strengthening is maintained as a distinct companion and does not change any assertion or proof in this core.