# One-way sparse cuts imply token-cover compatibility, and the two-way barrier

Let \(H\) be a 4-uniform cover of every 5-set of an \(n\)-set. Let \(M\) be the family of triples contained in no edge of \(H\). For a bipartition \(A\sqcup B\), write \(a=|A|,b=|B|\), and \(s_A=|H_{3A+1B}|\). For \(Y\in\binom B2\) let \(m_Y=|\{x\in A:Y+x\in M\}|\).

## One-way finite estimates

For \(a\ge4,b\ge2\),
\[
 |M\cap\binom A3|\le \frac{4s_A}{b},\qquad
 (a-2)\sum_{Y\in\binom B2}\binom{m_Y}{2}\le 3(b-1)s_A .
\]
For the first inequality, extend each missing \(A\)-triple by one vertex from \(A\) and one from \(B\). Its all-\(A\) facet is forbidden. Each resulting 5-set is credited to a selected \(3A+1B\) facet, and any such facet can be credited at most \(4(a-3)\) times: there are \(a-3\) choices for the new \(A\) vertex and at most four missing \(A\)-triples for each. Divide by \((a-3)b\). For the second inequality, choose two distinct missing \(A\) completions \(x,x'\) of \(Y\) and any third \(A\) vertex \(z\). Every \(2A+2B\) facet of \(Y+x+x'+z\) contains at least one of \(Y+x,Y+x'\) and is forbidden. A selected \(3A+1B\) facet covers it, and can be credited at most \(3(b-1)\) times: extend by another \(B\) vertex and choose which of the three \(A\) pairs were the two missing completions. This proves both bounds without assuming \(H\) is extremal.

Write \(D=\binom b2\) and \(Z=\sum_Y m_Y\). Since \((m-1)_+^2\le 2\binom m2\), Cauchy–Schwarz gives
\[
 Z\le D+\sqrt{\frac{6D(b-1)s_A}{a-2}}.
\]
Thus if \(a,b=\Omega(n)\) and \(s_A=o(n^4)\), there are \(o(n^3)\) missing triples with *odd* intersection with \(A\), namely \(AAA\) and \(ABB\). A fixed finite family of oriented macroscopic cuts, each with its own sparse \(3A+1B\) layer, therefore ensures \(|M|=o(n^3)\) as long as all but \(o(n^3)\) triples have odd intersection with at least one designated \(A\) side. Equivalently, their three membership labels have nonzero XOR outside \(o(n^3)\) triples. A macroscopic partition into a fixed number of classes works if each class has only \(o(n^4)\) selected facets with precisely three vertices inside that class. The criterion does not assume sparse opposite orientations. If additionally \(|H|=T(n,5,4)+o(n^3)\), adjoining \(M\) to an arbitrary minimum triple cover gives a compatible pair at the required second-order scale of [4265](../compatible-cover-equivalence-4265/theorem.md). No structural claim that such cut families exist in near-minimum covers is made.

## The two-way barrier

Suppose a single macroscopic cut has \(s_A+s_B=o(n^4)\), where \(s_B=|H_{1A+3B}|\), along a sequence of asymptotically minimum \(H\). The all-\(A\) quadruple layer is full up to \(o(n^4)\) omissions: each omitted pure quadruple extended by an arbitrary \(B\) vertex needs a selected \(3A+1B\) facet, and each such facet can serve at most \(a-3\) such pairs. Symmetrize for pure \(B\).

For each \(BB\) pair \(Y\), the graph \(G_Y\) on \(A\) whose edges represent unselected \(2A+2B\) facets has triangles only where an alternative \(3A+1B\) facet covers the corresponding 5-set. Thus \(\sum_Y t(G_Y)\le(b-1)s_A\), with \(t(G_Y)\) counting triangles. If \(e=e(G_Y)\), summing common-neighbor bounds across its edges and applying Cauchy gives \(3t(G_Y)\ge4e^2/a-ae\). Therefore \(e\le a^2/4+3t(G_Y)/a\), using the factorization \(4e(e-a^2/4)/a\) when \(e>a^2/4\). Consequently the selected 2+2 layer has at least half its pairs of pairs, up to \(o(n^4)\). If \(a/n\to x\) on a subsequence, the attained density is at least \(x^4+(1-x)^4+3x^2(1-x)^2=1-4u+5u^2\), \(u=x(1-x)\le1/4\). This is at least \(5/16\), with equality only at equal shores. The prior Giraud upper bound \(5/16\) therefore forces the Turán density itself to equal \(5/16\), asymptotically equal shores, and asymptotic equality in every layer lower bound. In particular, proving two-way sparse cuts for arbitrary optimizers is not a bypass of the open first-order problem.

In fact it forces Giraud edit-stability along that sequence. For all but \(o(n^2)\) choices of \(Y\), the graph \(G_Y\) has \(o(n^3)\) triangles and \((1/4+o(1))a^2\) edges, uniformly after excluding the exceptional pairs: this follows from the small aggregate triangle count, the aggregate edge count at equality, and the one-sided supersaturation estimate. Any such graph is \(o(n^2)\)-close to a complete balanced bipartite graph. For a direct proof, first discard the \(o(n)\) vertices incident to more than \(\epsilon_n n^2\) triangles, for \(\epsilon_n\downarrow0\) slowly enough. In the remaining graph choose a maximum-degree vertex of degree \(\Delta\). Its neighborhood \(C\) has \(o(n^2)\) internal edges. With remaining class \(D\) and new total \(n'\),
\[
 e=e(C)+\sum_{v\in D}d(v)-e(D)\le o(n^2)+\Delta(n'-\Delta)-e(D).
\]
Since \(e=(1/4-o(1))n'^2\), both classes have size \(n'/2+o(n)\), \(e(D)=o(n^2)\), and the cut is complete up to \(o(n^2)\) edges. Restore the discarded vertices arbitrarily. Repeat all of this with shore directions switched.

Define \(X(aa',bb')\in\{1,-1\}\) as \(+1\) for a selected 2+2 facet and \(-1\) otherwise. For a typical fixed \(BB\) pair its sign matrix on \(A\) has the form \(g(a)g(a')\) with \(o(n^2)\) erroneous entries, and symmetrically for a typical \(AA\) pair. Each orientation hence has its sign triangle identity on all but \(o(n^5)\) ordered choices of a pair and an opposite-shore triple. Choose independent uniform anchors \(a_0,b_0\). For all but \(o(n^4)\) quadruples in expectation the three required identities (one \(A\)-triangle for \(bb'\), two \(B\)-triangles for \(aa_0,a'a_0\)) hold; repeated vertices cost only \(O(n^3)\). Fix anchors attaining the bound and put \(S(a,b)=X(aa_0,bb_0)\) for all nonanchor cells, filling anchor cells arbitrarily. Then
\[
 X(aa',bb')=S(a,b)S(a',b)S(a,b')S(a',b')
\]
apart from \(o(n^4)\) exceptions. The full pure layers and this binary-matrix parity rule give a Giraud-form cover: a 5-set wholly or mostly in one shore has a pure facet; in a 3+2 set the product of the three rectangle signs is \(+1\), so some rectangle sign is \(+1\). This cover differs from \(H\) by \(o(n^4)\) edits. Conversely that edit closeness implies small 3+1 layers immediately. The equivalence is scoped to asymptotically minimum covers with two macroscopic shores; the one-way parity test above is unconditional as a shadow criterion.

## Sources and status

[Benítez-Bobadilla et al. §3.2](https://arxiv.org/html/2611.15124v1#S3.SS2) supply the compatible-cover sufficient construction. [4265](../compatible-cover-equivalence-4265/theorem.md) establishes the converse at second-order scale and that closeness to a Giraud cover implies small missing shadow. [Sidorenko §2](https://arxiv.org/pdf/2009.12955) credits Giraud and supplies the \(5/16\) upper bound. The new ingredient is the one-way oriented estimate with the cut-parity family condition, and the converse showing that the two-way sparse-cut hypothesis implies Giraud edit-stability among asymptotically minimum covers. No general optimum structure, no unconditional compatibility, and no external priority or review claim.


An independent internal audit verified the two incidence counts, the one-sided density calculation, the typical-link Mantel argument, and the cocycle reconstruction. This proves neither existence of the required cuts in near-optimal covers nor unconditional five-token compatibility.