# Bounded codegree generalized Turán inequalities for arbitrary hypergraph patterns with a dominating core: an affirmative answer to Kirsch–Nir Question 25

**Candidate theorem, December 25, 2026.** Independent mathematical and priority audit required.

## 1. Statement

Fix integers \(1\le i<q\le t\). Let \(F\) be a simple \(q\)-uniform hypergraph on \(t\) vertices having a dominating \(i\)-set: a set \(D\subseteq V(F)\), \(|D|=i\), such that
\[
D\cup U\in E(F)\quad\text{for every }U\in\binom{V(F)\setminus D}{q-i}.
\tag{1}
\]
Outside these required edges \(F\) can have any additional \(q\)-edges. When \(q=2,i=1\), (1) means exactly that \(F\) contains a dominating vertex, as in the ordinary graph theorem of Kirsch–Nir. When \(i=q-1\), it includes every pattern with one full codimension-one star spanning its vertex set. These are noninduced copy counts: a copy is an injective edge-preserving map of \(F\) modulo its automorphism group. Extra host edges on the image are allowed, and distinct edge-subgraphs on the same set are counted separately, as is usual in generalized Turán numbers.

For any simple \(q\)-uniform host \(H\), write \(n=|V(H)|\), \(m=|E(H)|\), and \(d_H(I)\) for the number of \(q\)-edges containing the \(i\)-set \(I\). Define the real number \(x_H(I)\ge q-1\) uniquely by
\[
d_H(I)=\binom{x_H(I)-i}{q-i}, \tag{2}
\]
using the generalized binomial product and choosing \(x_H(I)=q-1\) when \(d_H(I)=0\). This choice lies in its strictly increasing nonnegative branch. For a copy \(T\) of \(F\) (whose vertex set is \(V(T)\)), put
\[
x_H(T)=\max_{I\in\binom{V(T)}i}x_H(I).
\]
By (1) the image of \(D\) lies in at least \(\binom{t-i}{q-i}\) host edges, so \(x_H(T)\ge t\), and all denominators below are positive.

**Theorem 1.** With \(a_F=|\operatorname{Aut}(F)|\),
\[
\sum_{T\cong F\text{ in }H}\frac1{\binom{x_H(T)-i}{t-i}}
\le \frac{i!(t-i)!}{a_F}\binom ni,\tag{3}
\]
and
\[
\sum_{T\cong F\text{ in }H}\frac1{\binom{x_H(T)-q}{t-q}}
\le \frac{q!(t-q)!}{a_F}\,m. \tag{4}
\]
The second statement requires only one dominating \(i\)-set, not several. The source's edge-resource Theorem 16 for ordinary graphs assumes at least two dominating vertices. Both new inequalities localize the degrees of the original noninduced pattern copies themselves.

Define \(X_F(n;r,q,i)\) as the maximum number of copies of \(F\) in any \(q\)-graph on \(n\) vertices with \(\Delta_i(H)\le\binom{r-i}{q-i}\), and \(M_F(m;r,q,i)\) as the corresponding maximum over all \(q\)-graphs with exactly \(m\) edges and the same degree condition (no vertex bound). Here \(r\ge t\) is an integer. Write \(N(F,K_r^{(q)})=(r)_t/a_F\), where \((r)_t=r(r-1)\cdots(r-t+1)\).

**Theorem 2.** The finite upper bounds
\[
X_F(n;r,q,i)\le N(F,K_r^{(q)})\frac{\binom ni}{\binom ri},\qquad
M_F(m;r,q,i)\le N(F,K_r^{(q)})\frac{m}{\binom rq} \tag{5}
\]
hold for all nonnegative integers \(n,m\). For fixed parameters \(F,r,q,i\), both are asymptotically exact:
\[
X_F(n;r,q,i)=(1+o(1))N(F,K_r^{(q)})\frac{\binom ni}{\binom ri}\quad(n\to\infty),
\]
\[
M_F(m;r,q,i)=(1+o(1))N(F,K_r^{(q)})\frac{m}{\binom rq}\quad(m\to\infty).
\]
The edge-resource equality is exact whenever \(\binom rq\mid m\), and more generally the additive error in the upper formula is bounded by \(N(F,K_r^{(q)})\). The vertex-resource equality is exact whenever an \(i\)-design with block size \(r\), each \(i\)-set covered once, exists on \(n\) vertices. These are exact attainment constructions, not a claim of uniqueness or exhaustive equality classification for nonclique patterns.

For \(q=2,i=1\), the degree condition is exactly exclusion of the star \(K_{1,r}\). Thus we recover the graph result and expand its edge-resource conclusion to all \(F\) with a single dominating vertex. For \(i=q-1\) we obtain arbitrary fixed bounded codegree \(r-q+1\).

## 2. Proof of Theorem 1

The sole nontrivial classical counting input is the Lovász form of Kruskal–Katona: for a \((q-i)\)-uniform hypergraph with \(\binom y{q-i}\) edges, \(y\ge q-i\), its number of \((t-i)\)-cliques is at most \(\binom y{t-i}\) when \(y\ge t-i\). To cover the cases with \(y<t-i\) without interpreting a generalized binomial outside its positive branch, observe that no such clique can exist since it alone needs \(\binom{t-i}{q-i}\) edges. If \(q-i=1\) the hypergraph is simply a set of vertices and the assertion is exact. If \(t=q\) it counts the edges themselves. This is the same well-known link-shadow tool used by Kirsch–Nir Theorem 18.

Fix a particular distinguished dominating core \(D\) as in (1) in the labeled pattern \(F\). We count labeled injective embeddings \(\phi:V(F)\to V(H)\) taking every pattern edge to a host edge. Fix a host \(i\)-set \(I\) and consider only embeddings with \(\phi(D)=I\). There are at most \(i!\) bijections of \(D\) to \(I\). Every resulting outside image \(\phi(V(F)\setminus D)\) must be a \((t-i)\)-clique of the \((q-i)\)-uniform link \(L_H(I)\), whose edges are the \((q-i)\)-sets \(U\) disjoint from \(I\) for which \(I\cup U\in E(H)\); this follows directly from every edge in (1). The link's edge count is \(d_H(I)\). The additional pattern edges can only constrain the embedding further, never increase its count. For each admissible unordered outside image there are at most \((t-i)!\) assignments of its vertices to those pattern vertices.

If \(x_H(I)<t\), no embedding exists at that \(I\). For every \(I\) with \(x_H(I)\ge t\), Lovász and (2) yield
\[
E_I:=|\{\phi:\phi(D)=I\}|\le i!(t-i)!\binom{x_H(I)-i}{t-i}. \tag{6}
\]
Here \(E_I\) counts all labeled embeddings, regardless of which particular root sets their unlabeled images might have. No division by the number of dominating sets is necessary: each labeled embedding has the image of the single fixed \(D\) exactly once.

For any such embedding, the copy's parameter \(x_H(T)\ge x_H(I)\) by definition. The binomial denominator in (3) is nondecreasing in its argument for all these values. Dividing the contribution of each embedding by this denominator, summing over embeddings with the fixed \(I\) and applying (6) gives at most \(i!(t-i)!\). Summing over all host \(i\)-sets gives at most \(i!(t-i)!\binom ni\). Every unlabeled copy has exactly \(a_F\) labeled embeddings (the automorphism group acts freely by precomposition and its orbits are precisely copies). Its weight is invariant under this action because it depends only on the image vertex set. Divide the embedding sum by \(a_F\) to get (3).

For (4), apply the identical reasoning using its denominator and (6). With \(x=x_H(I)\ge t\) the exact generalized binomial product identity is
\[
\frac{\binom{x-i}{t-i}}{\binom{x-q}{t-q}}
=\frac{\binom{x-i}{q-i}}{\binom{t-i}{q-i}}
=\frac{d_H(I)}{\binom{t-i}{q-i}}.
\]
The first equality follows by splitting the product of length \(t-i\) after its first \(q-i\) factors; it remains valid if \(t=q\) since the denominator then equals 1. The weighted labeled sum for this \(I\) is at most
\[
\frac{i!(t-i)!}{\binom{t-i}{q-i}}d_H(I)
=i!(q-i)!(t-q)!d_H(I).
\]
If there are no embeddings at \(I\), the same bound follows from nonnegativity of \(d_H(I)\); no zero denominator is used. Summing and using \(\sum_{|I|=i}d_H(I)=\binom qi m\), since each host edge contains exactly \(\binom qi\) possible \(i\)-sets, proves (4) after division by \(a_F\). This derivation also works for \(t=q\), where the pattern has one required edge and the conclusion is tautological.

## 3. Consequences and sharp lower constructions

If \(\Delta_i(H)\le\binom{r-i}{q-i}\) then each \(x_H(T)\le r\). Each term on the left of (3) is therefore at least \(1/\binom{r-i}{t-i}\), and each term on the left of (4) at least \(1/\binom{r-q}{t-q}\). Combining and simplifying factorials yields exactly (5).

For the vertex-resource bound, choose a family \(\mathcal B\) of \(r\)-sets of an \(n\)-element vertex set in which distinct blocks intersect in fewer than \(i\) vertices. By Rödl's 1985 solution of the Erdős–Hanani asymptotic packing conjecture, for fixed positive integers \(i<r\) there exists such a family of size \((1-o(1))\binom ni/\binom ri\) as \(n\to\infty\). The case \(i=1\) also follows directly by disjoint \(r\)-sets. Form \(H\) from the union of the complete \(q\)-graphs on these blocks. An \(i\)-set lies in at most one block, and every host edge arises inside one block, so \(d_H(I)\le\binom{r-i}{q-i}\); equality holds for all covered \(I\). Because \(t\ge q>i\), the \(t\)-vertex images of copies lying inside individual blocks cannot coincide between distinct blocks. Consequently the host contains at least \(|\mathcal B|\,N(F,K_r^{(q)})\) copies. This matches the finite upper bound asymptotically. If an exact Steiner design exists, the block count equals the upper expression and the same proof gives equality. There is no need to assert that all copies in an arbitrary host arise inside blocks: the lower construction counts only those inside blocks, and the upper bound controls all others.

For the edge-resource bound take \(\lfloor m/\binom rq\rfloor\) disjoint complete \(q\)-graphs of order \(r\), plus \(m\bmod\binom rq\) isolated \(q\)-edges on fresh disjoint vertices. Each isolated edge alone has all nonzero \(i\)-degrees equal to 1, at most the permitted threshold (since \(r\ge q\)). Disjointness preserves the maximum degree bound and the total edge count is exactly \(m\). Each full component contributes \(N(F,K_r^{(q)})\) copies and the full components are disjoint, so the total is at least the corresponding floor expression. The floor error is less than \(N(F,K_r^{(q)})\), and when the divisibility condition holds it vanishes. This proves all assertions of Theorem 2.

## 4. Exact relationship to the source and prior art

Kirsch–Nir, A localized approach to generalized Turán problems, Electronic Journal of Combinatorics 31(3) (2024), #P3.34, DOI 10.37236/12132, printed pp.22 and 26, Theorem16 and Question25. Primary PDF https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i3p34/pdf/ directly checked. Question25 explicitly asks whether the localized/generalized Turán statements in Theorem16 or Theorem11 can be extended to \(q\)-uniform hypergraphs with bounded maximum \(i\)-degree, especially \(i=1,q-1\). Theorems 1–2 answer affirmatively for the full displayed dominating-core class, all \(i\), and sharpen the graph edge-bound hypothesis relative to the source. No claim that the vague question seeks, or that this proof supplies, an extension for every possible \(q\)-graph pattern without a dominating core.

Kirsch–Nir Theorem11 establishes more general graph localized comparisons by counting multiple dominating vertices, and Theorem16 applies its first two cases to asymptotic vertex/edge counts. Their Theorem18 extends the vertex-local resource clique bound to hypergraphs using link counts and Lovász shadow inequalities. Those methods are prior. The present proof retains one distinguished dominating core even for a nonclique pattern and normalizes its link clique bound either by the vertex count or the edge count via exact generalized binomial cancellation. This is a direct, elementary generalization of existing methods, not a claim to invent them.

Kirsch–Radcliffe, Many cliques in bounded-degree hypergraphs, SIAM J. Discrete Math. (2023), DOI 10.1137/22M1507565, arXiv:2207.02336, prior nonlocalized clique results. When \(F\) is a complete hypergraph, the present inequalities reduce to the known vertex-local theorem and the corresponding edge-local conjecture (not counted here as a separate discovery). The companion general clique theorem treats intermediate resource and equality cases. Here the distinction is nonclique patterns and a single fixed dominating core.

Lovász approximate Kruskal–Katona theorem, Combinatorial Problems and Exercises, Exercise13.31(b); also P. Keevash, Shadows and intersections: stability and new proofs, Adv. Math. 218 (2008), DOI10.1016/j.aim.2008.03.023, §1. All classical shadow inequalities credited.

V. Rödl, On a packing and covering problem, European J. Combin. 6 (1985), 69–78, DOI 10.1016/S0195-6698(85)80023-8, exact primary text https://www.sciencedirect.com/science/article/pii/S0195669885800238 , main theorem (2), asymptotically optimal fixed-parameter packing. No new packing theorem claimed.

December 25, 2026 indexed searches for the exact paper, dominating-vertex generalized edge Turán bound and bounded-codegree hypergraph dominating pattern located the source and related clique/degree results but no matching Q25 theorem. Independent direct WRS supplementary gate: title/abstract `bounded codegree dominating hypergraph` zero and full text `Kirsch Nir bounded codegree dominating hypergraph` zero among 12,447 papers and 12,637 PDF versions; exact source DOI also zero. Priority remains provisional. No independent human review or formal proof claimed.
