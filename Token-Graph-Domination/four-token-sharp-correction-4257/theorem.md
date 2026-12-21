# Sharp second-order term for four-token domination on \(K_{2,m}\)

**Abstract.** The domination number of the four-token graph of \(K_{2,m}\) is \(T(m,4,3)+m^2/4+O(m)\), where \(T(m,4,3)\) is the minimum size of a triple family meeting all four-sets. This determines the quadratic additive correction without determining the leading Turán term. The proof combines sampling down, lifting a smaller cover, and triangle supersaturation. It also shows that the pairs omitted from the type-two layer of every nearly optimal dominating set are close to a complete bipartite graph.

**Theorem.** For \(m\ge6\),
\[
T(m,4,3)+m^2/4-20m
\ \le\ \gamma(F_4(K_{2,m}))
\ \le\ T(m,4,3)+\lfloor(m-1)^2/4\rfloor.
\]
The upper bound is Suvagiya's Theorem 1. The lower is the contribution here. Moreover, for any sequence of dominating sets of size at most \(T(m,4,3)+m^2/4+O(m)\), the graph of unselected type-two pairs differs by \(O(m)\) edge edits from a complete bipartite graph with part sizes \(m/2+O(\sqrt m)\). The constants in this stability assertion may depend on the constant in the size hypothesis.

## Proof

Let the small side of \(K_{2,m}\) be \(\{x,y\}\), its large side \(V\). Vertices of \(F_4\) are four-subsets of their union; moves swap one occupied vertex with one unoccupied vertex in the opposite side. A dominating set includes or neighbors every vertex. Fix a dominating set \(D\), and let \(D_i\) be the selected configurations with \(i\) vertices from the small side. Set \(b=|D_0|\), \(p=|D_2|\), \(H=\{R\in\binom{V}{3}:\{x\}\cup R\in D\text{ or }\{y\}\cup R\in D\}\), and \(d=|D_1|-|H|\) (the number of triples selected in both positions). Abbreviate \(T_m=T(m,4,3)\), \(E=|D|-T_m\).

Every four-set of \(V\) containing no member of \(H\) must itself belong to \(D_0\): its only other potential dominators are its constituent triples in the type-one layer. Adding one triple for every uncovered four-set therefore shows \(b+|H|\ge T_m\), and so \(0\le d\le E-p\).

Put \(q=\lceil m/2\rceil\), \(f=\lfloor m/2\rfloor\), \(C_m=\binom m3\), \(C_q=\binom q3\), with \(T_3=0\). Restrict \(H\) to a uniform \(q\)-subset and repair each uncovered quartet there with one triple. Taking expectations and dividing by \(C_q/C_m\) gives
\[
|H|+\frac{q-3}{m-3}b\ge \frac{C_m}{C_q}T_q.
\]
The ratio \((q-3)/(m-3)\) is zero when \(q=3\), since no quartet then survives.

Conversely partition \(V\) randomly into \(q\) labeled groups, \(f\) pairs and at most one singleton, with the singleton's label also randomized if present. Lift a minimum \(q\)-point cover: select all triples sharing a group label, and all triples of three distinct labels that form a cover edge. Four vertices with a repeated label contain a triple sharing that label; otherwise their four labels contain a cover edge. There are exactly \(L=f(m-2)\) repeated-label triples, since each contains exactly one of the disjoint group pairs. Conditional on distinct labels, the unordered triple of labels is uniform, by label exchangeability. Therefore
\[
T_m\le L+(C_m-L)\frac{T_q}{C_q}\le L+C_m\frac{T_q}{C_q}.
\]
Combining, \(b f/(m-3)\le E-p-d+L\). Since \(f/(m-3)\ge1/2\), \(b\le2(E-p+L)\).

Let \(Q\) be the graph on \(V\) of pairs whose unique type-two configuration (with both \(x,y\)) is absent from \(D\), and let \(t=\#K_3(Q)\), \(e=e(Q)\). If \(R\) is a triangle of \(Q\), neither type-one variant of \(R\) has a type-two dominator: such a move would leave a selected pair of \(R\). There are no edges inside the type-one layer. Thus either \(R\) lies in a member of \(D_0\), or both type-one variants are selected. Counting gives \(t\le d+4b\le9(E-p)+8L\).

For \(D\) of minimum size, Suvagiya's upper bound implies \(E\le m^2/4\), \(L\le m^2/2\), and hence \(t\le25m^2/4\). Writing \(\deg(v)\) for the degrees of \(Q\), the neighborhood intersection inequality gives
\[
3t=\sum_{uv\in E(Q)}|N(u)\cap N(v)|\ge\sum_v\deg(v)^2-me\ge4e^2/m-me.
\]
If \(e\ge m^2/4\), the right side is at least \(m(e-m^2/4)\). Thus in all cases \(e\le m^2/4+3t/m\) and
\[
p=\binom m2-e\ \ge\ m^2/4-(77/4)m\ \ge\ m^2/4-20m.
\]
Since \(|D|\ge T_m+p\), this proves the theorem. This elementary triangle inequality is the same classical supersaturation bound cited as Lemma 3.6(i) by Benítez-Bobadilla et al.

## Stability

Under the more general size hypothesis \(E\le m^2/4+O(m)\), the same estimates give \(b=O(m^2)\), \(t=O(m^2)\), \(p\ge m^2/4-O(m)\); also \(p\le E\), so \(p=m^2/4+O(m)\), \(d=O(m)\), and \(e=m^2/4+O(m)\). By the neighborhood inequality,
\[
\sum_v(\deg(v)-m/2)^2\le 3t-me+m^3/4=O(m^2).
\]
For \(uv\in E(Q)\) define \(s(uv)=m-|N(u)\cup N(v)|\ge0\). The identity
\(\sum_{uv\in E(Q)}s(uv)=3t-\sum_v\deg(v)^2+me=O(m^2)\)
follows by inclusion–exclusion and the bound \(\sum\deg(v)^2\ge4e^2/m\). The numbers of triangles at vertices sum to \(3t\), and the incident sums of \(s\) total \(2\sum s\). Choose \(v\) simultaneously with \(\deg(v)=m/2+O(\sqrt m)\), \(O(m)\) incident triangles and incident sum \(O(m)\): by Markov with sufficiently large constants each violation rules out fewer than one third of the vertices. Set \(A=N(v)\), \(B=V\setminus A\). Then \(e(A)\) equals the number of triangles at \(v\). The missing edges across \(A,B\) are exactly \(\sum_{u\in A}s(uv)\), since \(s(uv)\) counts those vertices of \(B\) not adjacent to \(u\). Finally \(|A||B|=m^2/4-O(m)\), so subtracting the crossing edges and \(e(A)\) from \(e\) gives \(e(B)=O(m)\). Deleting the internal edges and adding the missing crossing edges proves the assertion.

## Scope and checks

- [Benítez-Bobadilla, Contreras-Mendoza, Gómez-Galicia, Trujillo-Negrete (2026), Theorem 1.4 and §3.2](https://arxiv.org/html/2611.15124v1#S3.SS2) give the leading Turán term and a general upper correction; they also use supersaturation for the three-token case.
- [Suvagiya (2026), Theorem 1](https://arxiv.org/html/2612.00048v1) supplies the sharp-order upper correction. Neither of those bounds supplies the matching quadratic lower correction. [Chinman et al.](https://arxiv.org/abs/2610.28936) is related work on complete-bipartite token domination. Targeted literature checked December 21, 2026; no priority assertion.
- The proof is analytical and uses no computational or Turán conjecture assumption. It does not identify \(T(m,4,3)\), settle Turán's \((4,3)\) conjecture, or give exact finite domination numbers.
- Independent internal audit reconstructed the layer-adjacency argument, sampled-repair normalization, lift, supersaturation and stability. Not externally peer reviewed.
