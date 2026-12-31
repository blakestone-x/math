# Deciding divisibility-graph automorphism agreement is co-GI-complete, even for commutative three-nilpotent semigroups

Blake Stone — December 31, 2026

## Abstract

For a finite semigroup \(S\) given by its multiplication table, deciding whether every automorphism of its divisibility digraph is a semigroup automorphism is polynomial-time many-one equivalent to Graph Nonisomorphism. This remains true for commutative semigroups with a zero, every product of three elements zero, and all Green \(\mathcal J\)-classes singleton. The hardness construction uses two incidence posets and one multiplication-table marker invisible to divisibility. The upper bound combines all potential violations of multiplication into one Graph Isomorphism instance by an explicit polynomial-size disjunctive composition. This gives an exact complexity boundary for the agreement question posed by Yang, Shao and Zeng, complementary to the structural classification in the accompanying work. No NP-hardness or polynomial-time graph-isomorphism claim is made.

## 1. Model and theorem

For a semigroup \(S\), let \(S^1\) denote \(S\) with an identity adjoined if necessary. The directed divisibility graph \(\operatorname{Div}(S)\) has vertex set \(S\) and an arc \(a\to b\) exactly when \(a\ne b\) and \(a\in S^1bS^1\). Every semigroup automorphism is a divisibility-graph automorphism. We compare these two groups as permutation groups on the same set \(S\), not just as abstract isomorphism types.

Yang, Shao and Zeng, *Automorphism Groups of Divisibility Graphs of Semigroups*, arXiv:2612.48407v1, Problem 3.11, asks under what conditions equality holds. Their Theorem 3.6 gives the full weighted-poset automorphism decomposition of the divisibility graph. An earlier companion in our repository supplies a structural classification of the agreement property (see §6); the present result concerns decision complexity and does not replace that structure theorem.

Write \(\mathrm{GI}\) for the language of isomorphic pairs of finite simple undirected graphs and \(\mathrm{GNI}\) for its complement. Here GI-complete means polynomial-time many-one equivalent to GI, and co-GI-complete means polynomial-time many-one equivalent to GNI. These labels are not assertions that GI is complete for NP or GNI for coNP.

**Theorem.** Given an explicitly tabulated finite semigroup \(S\), deciding
\[
\operatorname{Aut}(S)=\operatorname{Aut}(\operatorname{Div}(S))
\tag{1}
\]
is co-GI-complete. Its negation is GI-complete. Hardness holds even when \(S\) is commutative, has zero, is nilpotent of degree exactly three (all triple products vanish but some double products do not), and is \(\mathcal J\)-trivial. The table produced in the reduction has polynomial size in the input graph sizes.

We work on valid multiplication tables; alternatively validity is testable in polynomial time, and malformed tables can be assigned a fixed answer and handled before the reductions.

## 2. The upper bound, including a single many-one query

The digraph \(D=\operatorname{Div}(S)\) is computable in polynomial time by enumerating \(xby\) for \(x,y\in S^1\), for each \(b\). A divisibility-graph automorphism \(g\) fails to be a semigroup automorphism precisely when there exist \(a,b\in S\) with
\[
g(ab)\ne g(a)g(b).
\tag{2}
\]
Enumerate every ordered pair \(a,b\), its product \(c=ab\), and every ordered triple \(a',b',c'\) with \(a'b'\ne c'\). Ask whether there exists a digraph automorphism of \(D\) taking \(a,b,c\) to \(a',b',c'\), respectively. If equality patterns within these ordered triples differ, reject this query directly. Otherwise color each vertex by the subset of the three coordinate indices in which it occurs. The two marked color copies of \(D\) are isomorphic if and only if such a graph automorphism exists. This operation works also when two or all three entries coincide. Thus the negation of (1) is the OR of polynomially many colored directed-GI instances. There are at most \(|S|^5\) queries.

For completeness, we give explicit elementary encodings that combine these into one ordinary GI instance. Directed colored graph isomorphism reduces to undirected colored graph isomorphism by replacing each directed arc \(u\to v\) with the undirected path \(u-s_{uv}-t_{uv}-v\), using fresh distinct colors for all \(s\) nodes and all \(t\) nodes, and retaining all original-vertex colors in a separate color set. There are no loop arcs here. Incidence and the two auxiliary colors preserve orientation and recover exactly the original arcs. The size is polynomial.

To combine two colored undirected GI queries \((A,B)\) and \((C,D)\), first define a connected ordered-pair encoding \(P(X,Y)\): take disjoint copies of \(X\) and \(Y\), introduce a central root and a left and a right root, join the central root to both side roots and each side root to every vertex in its corresponding graph, and give the three new roots three distinct fresh colors. Relabel the underlying vertex colors by side if desired; the side roots already distinguish the two parts. Use color sets consistent across the four tuples. This encoding is connected even for empty constituents and satisfies
\[
P(X,Y)\cong P(X',Y')\quad\Longleftrightarrow\quad
X\cong X'\ \text{and}\ Y\cong Y'.
\]
Now compare the two colored graphs
\[
P(A,C)\sqcup P(B,D),\qquad
P(A,D)\sqcup P(B,C).
\tag{3}
\]
An isomorphism permutes their two connected components. Under the direct matching of components, such an isomorphism is equivalent to \(C\cong D\), while under the crossed matching it is equivalent to \(A\cong B\). Conversely either of these equalities supplies one of the matchings. Consequently (3) is a single GI query for
\[
(A\cong B)\ \lor\ (C\cong D).
\]
For \(m\) initial queries, pair them in a balanced binary tree, padding to the next power of two with fixed false GI instances. At each internal node the maximum number of vertices of either output is at most four times the maximum child graph size plus six. Height at most \(\lceil\log_2 m\rceil\) therefore gives polynomial final size \(O(m^2(M+1))\) when the initial maximum size is \(M\). Consistent fresh colors can be assigned by tree depth or by node, with the same colors used on both sides of that node's query; their number remains polynomial. The construction is polynomial-time in the size of the original multiplication table. For no queries, use a fixed nonisomorphic graph pair.

Finally reduce colored undirected GI to ordinary GI. If the two input graph orders differ, return a fixed nonisomorphic pair. Otherwise let the common order be \(N\ge1\) and encode each color index \(i\in\{1,\ldots,k\}\) by adjoining \(2+(N+1)i\) new degree-one leaves to every original vertex of color \(i\). All original vertices have degree greater than one, so are recognizable, and their resulting degree ranges for different colors are disjoint because original degrees are between 0 and \(N-1\). An uncolored isomorphism exactly preserves original vertices, their colors and their original adjacencies; a color-preserving isomorphism extends to all the new leaves. The number of vertices added is polynomial in \(N,k\). Empty graph cases are decided directly. This completes a self-contained single many-one reduction from the negation of (1) to GI, and from (1) to GNI. It relies only on standard ideas of coloring and graph composition; no new general reducibility theorem for GI is claimed.

## 3. Recoverable connected bipartite graph encodings

We construct the hardness reduction between pairs of arbitrary finite simple undirected graphs \(G_1,G_2\), each with at least one vertex. Empty graph cases can be decided directly and replaced by fixed known yes or no instances produced from nonempty graphs.

For any such \(G\), let \(C(G)=G\vee K_3\) be the join with a disjoint 3-clique. Every vertex of \(C(G)\) has degree at least three, and \(C(G)\) is connected. Let \(m=|V(C(G))|\ge4\). Construct \(H(G)\) by adjoining a vertex \(p\) adjacent to every vertex of \(C(G)\), attaching two new leaves to \(p\), and attaching a path \(p-q-r\) with new vertices \(q,r\), where \(r\) is a leaf. There are no additional edges.

The vertex \(p\) is canonically recognizable: its degree is \(m+3\), strictly larger than every \(C(G)\)-vertex degree, which is at most \(m\) in \(H(G)\). It is also larger than all attachment degrees. The vertex \(q\) is the unique degree-two vertex, since every \(C(G)\)-vertex has degree at least four in \(H(G)\), and all remaining attachment vertices have degree one. In particular the edge \(\{p,q\}\) is fixed by every automorphism of \(H(G)\) and preserved canonically by every isomorphism between such graphs.

Deleting \(p\) leaves a unique largest connected component, namely \(C(G)\), with at least four vertices; the other components have one or two vertices. In \(C(G)\), the three new join vertices are universal. Any three universal vertices may be deleted to recover a graph isomorphic to \(G\): all universal vertices are mutually interchangeable by automorphisms (even if some vertices of \(G\) were already universal). Hence \(H(G)\) determines \(G\) up to isomorphism, and any isomorphism of \(G\) extends to an isomorphism of \(H(G)\). Thus
\[
H(G_1)\cong H(G_2)\quad\Longleftrightarrow\quad G_1\cong G_2.
\tag{4}
\]

Let \(B(G)\) be the ordinary incidence graph of \(H(G)\): one vertex set is \(V(H(G))\) and the other is a new vertex for each edge of \(H(G)\); join a vertex-node to an edge-node if the vertex is incident with that edge. This is connected and bipartite, every edge-node has degree two, and some vertex-node (including \(p\)) has degree bigger than two. A connected bipartite graph has a unique bipartition up to exchanging its two parts. Therefore every automorphism, and every isomorphism between two such incidence graphs, respects the vertex-node versus edge-node parts; the part containing a degree-greater-than-two vertex must map to the corresponding part. Incidence then recovers \(H(G)\). Consequently
\[
B(G_1)\cong B(G_2)\quad\Longleftrightarrow\quad G_1\cong G_2.
\tag{5}
\]
The incidence graph also has a canonical edge \(e_*= \{p,\widehat{\{p,q\}}\}\), where the hat denotes the vertex-node representing the edge \(\{p,q\}\) of \(H(G)\) on the edge-node side of \(B(G)\). Every graph automorphism fixes \(p\), fixes \(\widehat{\{p,q\}}\), and hence fixes \(e_*\); every isomorphism to another such incidence graph carries these to the respective canonical objects. The terms vertex-node and edge-node are relative to \(H(G)\), whereas \(e_*\) is an actual edge of \(B(G)\).

## 4. The commutative nilpotent semigroup construction

Set \(B_i=B(G_i)\), with disjoint vertex sets, and \(B=B_1\sqcup B_2\). Define a finite set
\[
S=\{0\}\ \sqcup\ V(B)\ \sqcup\ \{s_e:e\in E(B)\},
\]
where all symbols are distinct. The vertices of \(B\), including both bipartition parts, are called the top elements. The \(s_e\) are the lower elements. Let \(p_i,e_{*,i}\) be the canonical vertex and canonical edge in \(B_i\).

Define a commutative multiplication by the following rules:
* whenever \(x,y\) are distinct top elements joined by an edge \(e\) of \(B\), set \(xy=yx=s_e\);
* set the unique nonzero square
\[
p_1^2=s_{e_{*,1}};
\tag{6}
\]
* every other product is zero.

In particular \(0\) and all \(s_e\) annihilate every element on both sides. This is a well-defined commutative associative semigroup: every product of two elements is zero or lower, so every way of associating a triple product yields zero. There exists a nonzero double product because \(B_1\) has edges. Thus the nilpotency degree is exactly three.

We compute every principal two-sided ideal explicitly. Write \(I(x)=S^1xS^1\). Then
\[
I(0)=\{0\},\qquad I(s_e)=\{0,s_e\},\qquad
I(x)=\{0,x\}\cup\{s_e:e\text{ incident with }x\}\quad(x\in V(B)).
\tag{7}
\]
The first two identities follow from the annihilating rule. For a top element \(x\), multiplication by another top element yields exactly its incident edge symbols and possibly zero. Every multiplication on both sides by actual elements of \(S\) is a triple product and hence zero. The marked square (6) does not change the set on the right of (7), because its edge \(e_{*,1}\) is already incident with \(p_1\) and therefore its symbol is already present from the product with the other endpoint. The identity term \(x\) is included by \(S^1\).

All principal ideals are distinct: the lower and zero ideals differ explicitly, each top ideal contains its own unique top element, and no lower ideal contains any top element. Hence \(S\) is \(\mathcal J\)-trivial. Its divisibility graph is exactly the strict-order directed graph of the height-two incidence poset with zero: \(0\) is the unique least element; each \(s_e\) is above zero and below precisely the two top endpoints of \(e\); the top elements are maximal. No pair of distinct top elements is comparable, and no pair of distinct lower elements is comparable. Every top element has at least one incident edge, since each \(B_i\) is connected with more than one vertex. Therefore the top elements and lower elements are internally recognizable by the order, as the maximal and nonzero nonmaximal elements respectively.

Every automorphism of \(\operatorname{Div}(S)\) fixes \(0\) and induces a graph automorphism of \(B\) by permuting top vertices and preserving incidence. The action on each lower symbol \(s_e\) is forced by its two upper neighbors: \(s_e\) must map to \(s_{g(e)}\), since \(B\) is a simple graph with exactly one lower symbol per edge. Conversely every graph automorphism of \(B\) extends uniquely by those rules to a divisibility-graph automorphism. This establishes the exact correspondence
\[
\operatorname{Aut}(\operatorname{Div}(S))\cong \operatorname{Aut}(B).
\tag{8}
\]

## 5. The multiplication marker separates precisely the isomorphic case

Under (8), every graph automorphism respects the distinct-endpoint product rule, the annihilating rule, and all zero products except perhaps the squares at the marked site and its image. A graph automorphism of \(B\) either preserves each connected component \(B_i\) or exchanges them. In the first case its restriction to \(B_1\) fixes the canonical \(p_1\) and canonical edge \(e_{*,1}\). Hence it preserves (6), and also the zero square of every other top vertex. Such an automorphism is a semigroup automorphism.

In the second case, which is possible exactly when \(B_1\cong B_2\), the canonical marker vertex \(p_1\) maps to \(p_2\) and the lower symbol \(s_{e_{*,1}}\) maps to \(s_{e_{*,2}}\). The latter is nonzero. But \(p_2^2=0\), while (6) gives \(g(p_1^2)=s_{e_{*,2}}\ne0=g(p_1)^2\). Thus the divisibility-graph automorphism is not a semigroup automorphism. Conversely, if the two components are isomorphic, exchanging them by any isomorphism and its inverse supplies exactly such a graph automorphism.

Using (5) and (8), we have proved
\[
\boxed{
G_1\cong G_2
\quad\Longleftrightarrow\quad
\operatorname{Aut}(S)\ne\operatorname{Aut}(\operatorname{Div}(S)).
}
\tag{9}
\]
All constructions increase graph size by at most a polynomial and the multiplication table contains \(|S|^2\) entries, so this is a polynomial-time many-one reduction from GI to disagreement, equivalently from GNI to agreement. It already produces commutative, \(\mathcal J\)-trivial semigroups of degree exactly three. The upper bound of §2 applies to every finite semigroup, including this restricted class. This proves the theorem.

In fact the reduction identifies the group index exactly: it is 1 if the graphs are nonisomorphic and 2 if they are isomorphic. In the latter case the component-preserving subgroup has index exactly 2 in the automorphism group of the disjoint union, and it is exactly the semigroup automorphism subgroup. No analogous index restriction is asserted for general semigroups.

## 6. Sources and distinction from previous results

* Xuan Yang, Yong Shao, Lingli Zeng, *Automorphism Groups of Divisibility Graphs of Semigroups*, arXiv:2612.48407v1, https://arxiv.org/pdf/2612.48407. Source Problem 3.11 asks for equality conditions; Lemma 3.1 and Theorem 3.6 describe the weighted \(\mathcal J\)-poset and full graph automorphism group. These structural results are prior. Our reduction directly uses their definition of directed divisibility, with a specific nilpotent multiplication marker not detectable from the principal ideals.
* Yang, Shao and Zeng, *Divisibility graphs of semigroups as weighted poset blow-ups*, arXiv:2611.13455v1, https://arxiv.org/abs/2611.13455, Theorem 3.5 is the antecedent graph reconstruction result.
* Blake Stone, *Divisibility-graph automorphism agreement for all semigroups*, repository packet `Algebra/YangShaoZeng-DivisibilityGraph-AutomorphismAgreement-AllSemigroups-20261231`, immutable tree https://github.com/blakestone-x/math/tree/19553a2edbe8251e63efa8538755f1ef3e453a42/Algebra/YangShaoZeng-DivisibilityGraph-AutomorphismAgreement-AllSemigroups-20261231, supplies a complementary structural classification including infinite semigroups. The present finite input-table computational result is distinct from that structural theorem.
* J. Araújo, P. von Bünau, J. D. Mitchell and M. Neunhöffer, *Computing automorphisms of semigroups*, author PDF https://www.math.rwth-aachen.de/~Max.Neunhoeffer/Publications/pdf/computing14.pdf, §7 proof beginning with Frucht's theorem at printed p. 21, constructs a commutative nilpotent semigroup from a graph to realize its automorphism group. Our use of a distinct output for each edge and of an invisible diagonal marker is a different encoding targeted at the agreement problem, not a claim of novelty for graph-to-nilpotent-semigroup constructions.
* Jacobo Torán, *Reductions to Graph Isomorphism*, ECCC 2007/071, https://eccc.weizmann.ac.il/report/2007/071/download/, and the author PDF https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/reductions.pdf, are background on the standard robustness and composition of graph-isomorphism reductions. The elementary disjunctive gadget in §2 is given in full to make the many-one upper bound self-contained.

The result concerns the exact equality of automorphism groups of the given semigroup and its directed divisibility graph. It does not assert such complexity for other semigroup graph models, for arbitrary succinct presentations, or for the abstract isomorphism of two groups. The reductions are many-one polynomial-time and not claims of a lower bound excluding polynomial algorithms.