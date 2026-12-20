# Degree-two reduction for Boyer's zero-forcing conjecture, and the fifth and sixth coefficients

For a finite simple graph \(G\), let \(z(G;k)\) and \(f(G;k)\) count the forcing and failed initial blue \(k\)-sets, respectively, under the ordinary rule: a blue vertex with exactly one white neighbor may color that neighbor blue. A blue set is stalled if it admits no force. A nonempty white set is a fort if no vertex outside it has exactly one neighbor in it. Its complement is proper stalled, and any initial blue set disjoint from a fort fails. Conversely, a failed set lies in a proper stalled closure. The coefficientwise path-extremal [conjecture of Boyer et al.](https://arxiv.org/abs/1801.08910) asks for \(f(G;k)\ge f(P_n;k)=\binom{n-k-1}{k}\) for every \(G,k\).

**Theorem.** Any smallest-order counterexample to the full conjecture is connected and has minimum degree at least three. More generally this reduction holds at a fixed coefficient \(k\) when all smaller coefficients are known. Every graph does satisfy the conjecture at \(k=5,6\). Also, every graph with no \(K_4\) minor satisfies it at **all** coefficients. The general conjecture stays open.

## 1. The degree-two polynomial recurrence

Let \(v\) have degree two with distinct neighbors \(x,y\). Let \(H\) contract \(xv\) to \(X\) and retain \(Y=y\); let \(J\) contract the three vertices \(x,v,y\) to one vertex \(w\). In both minors suppress loops and repeated edges. Write \(\mathcal F_G(z)=\sum_k f(G;k)z^k\). Then, coefficientwise,
\[
 \mathcal F_G(z)\ \ge\ \mathcal F_H(z)+z\mathcal F_J(z).
\]
In fact fix any initial blue set \(B\) outside the three distinguished vertices. Let \(g_i,h_i,j_i\) be the numbers of failed seeds extending exactly this \(B\) using \(i\) distinguished vertices in the respective graphs. Out-of-range counts are zero. We prove \(g_i\ge h_i+j_{i-1}\). Below a local subset “fails” when adjoining it to this \(B\) fails.

**Lifts from \(H\).** From a proper stalled closure with \(X\) white, restore \(x,v\) both white and give \(y\) the color of \(Y\). Blue vertices outside \(x,v,y\) retain their white-neighbor counts; if \(y\) is blue, it retains its count or gains one from a white neighbor that was already represented by \(X\). With \(X,Y\) both blue, restore all three blue; \(v\) is spent and all other blue counts agree. With \(X\) blue and \(Y\) white, restore \(x\) blue and \(v,y\) white. The contribution of white \(Y\) at \(X\) becomes white \(v\) at \(x\), and white \(y\) can only add another if \(xy\) was already an edge. Other blue vertices retain their white-neighbor counts. Each lift is proper stalled. Consequently a failed empty local seed of \(H\) lifts to the empty seed in \(G\), failed \(X\) to \(x\), failed \(Y\) to \(y\), and failed \(XY\) to **every** two-vertex local seed in \(G\). These implications allow the closure to be larger than its original seed.

**Lifts from \(J\).** Use the condensation lift of [Ufferman–Swanson, Theorem 2, degree-two cases](https://arxiv.org/pdf/2202.03821#page=8), applied to each proper stalled closure. If \(w\) is white, take \(v\) blue and \(x,y\) white. An outside blue can gain a white neighbor only if it already saw the white \(w\); \(v\) sees two whites. If \(w\) is blue, take \(x,y\) blue, with \(v\) blue if at most one of \(x,y\) sees an outside white vertex. If exactly one endpoint sees any, it sees at least two because the union of those white neighbors was the white neighborhood of stalled \(w\). If both endpoints see an outside white, take \(v\) white to give each a second white neighbor. In all cases the lift is proper stalled. Thus a failed empty local seed but successful singleton \(w\) implies failure of \(v\): the failed closure cannot contain \(w\). A failed \(w\) implies failure of \(x,y,xy\) as individual local seeds.

**The only collision.** If both \(X\) and \(Y\) fail, then \(v\) also fails. When \(XY\) fails this follows from the all-blue lift. Otherwise neither singleton closure contains both vertices, since a proper stalled superset of a successful seed is impossible. In \(G\) the two lifted white complements \(F_1,F_2\) are forts, the first containing \(v,y\) but not \(x\), the second containing \(v,x\) but not \(y\). Then \((F_1\cup F_2)\setminus\{v\}\) is a fort: it is nonempty, \(v\) has both \(x,y\) in it, and every other vertex outside it is outside both input forts and not adjacent to \(v\). It sees either no neighbors in the union or at least two from one of the forts. The new fort avoids \(B\cup\{v\}\).

Now rank zero follows from \(H\). At rank one use the two distinct singleton lifts from \(H\); if \(j_0=1\) and \(j_1=0\), add \(v\). If \(j_1=1\), there are already \(x,y\) from \(J\), enough unless \(h_1=2\), in which case the collision gives \(v\) too. At rank two, failure of \(XY\) gives three failed pairs and otherwise only a possible \(j_1\) is required, covered by \(xy\). Rank three has zero right side. This proves the pointwise inequality and then the polynomial recurrence.

## 2. Reduction of the conjecture and the treewidth-two class

For a fixed \(k\) with \(n\ge2k+1\), the two minor orders \(n-1,n-2\) give the exact path target by Pascal:
\[
 \binom{n-k-2}{k}+\binom{n-k-2}{k-1}=\binom{n-k-1}{k}.
\]
At smaller orders the path's failed count is zero; \(k=0\) is automatic on nonempty graphs. Thus an order-minimal counterexample has no degree-two vertex. Exclude leaves by the published Menon–Singh recurrence ([German v2, Lemma 4](https://arxiv.org/html/2605.10836v2)). Exclude disconnected graphs using multiplication of forcing polynomials, the comparison on smaller connected components, and concatenation of paths: any forcing set of a path contains an endpoint or an adjacent pair. After joining two paths, if neither a global endpoint nor an internal adjacent pair was present, both joining endpoints were selected and become adjacent. This proves the required coefficientwise comparison of the product for paths. It handles isolated vertices as disconnected components, with the one-vertex graph immediate. For a fixed rank, the smaller ranks used in multiplication and Pascal are allowed by hypothesis.

Both reductions use only minors or components. Graphs with no \(K_4\) minor are partial 2-trees and have a vertex of degree at most two in every nonempty minor; see [Foucaud et al., background on partial 2-trees](https://arxiv.org/abs/1610.03999). The same induction proves every coefficient simultaneously for this class. This is the treewidth-at-most-two class; no assertion about all 2-degenerate graphs is needed.

## 3. The fifth coefficient

With the [universal fourth coefficient](../path-extremal-four-sets-4042/theorem.md) and the earlier ranks known, it suffices to exclude a smallest connected counterexample of minimum degree at least three. For \(n\le10\) the path fails no five-set, and at \(n=11\) [Ufferman–Swanson, Theorem 2](https://arxiv.org/abs/2202.03821) gives a failed five-set, the one required. At \(n=12\), their Theorem 1 supplies a failed set of size at least six. At \(n=13\), a minimum-degree-three graph has an even cycle: an endpoint of a longest path has at least three neighbors on that path; two positions have the same parity, and the intervening path with the two edges back to the endpoint is an even cycle. The even-cycle clause of Theorem 1 gives a failed set of at least seven. All five-subsets of a failed set fail. These two small orders therefore have at least \(\binom65=6\) and \(\binom75=21\) failed sets, exactly the respective path bounds.

For \(n\ge14\) count possible first actors, as in [Curtis et al., Lemma 3.4](https://arxiv.org/abs/2208.12899). Per vertex of degree \(3,4,5\), its exact count of five-sets on which it can first act is \(3\binom{n-4}{2},4(n-5),5\) respectively, by choosing the omitted neighbor and the remaining vertices outside its closed neighborhood. At degree greater than five it cannot act. The first expression is the largest. Thus \(z(G;5)\le3n\binom{n-4}{2}\). For \(s=n-14\), the path count exceeds this upper bound by
\[
56+346\binom{s}{1}+200\binom{s}{2}+54\binom{s}{3}+6\binom{s}{4}>0.
\]
The identity follows by expanding the path count \(\binom n5-\binom{n-6}{5}\) or taking finite differences. This closes \(k=5\) at every order. \(\square\)

## 4. The sixth coefficient

Using the fifth coefficient just proved, again only a smallest connected counterexample of minimum degree at least three matters. At \(n\le12\) the failed-six-set target is zero. At \(n=13,14,15\), the failed-set theorem of Ufferman–Swanson gives a failed set of size \(\lceil n/2\rceil\) (use an even cycle in odd order, as proved above). Its six-subsets meet the path target \(\binom{n-7}{6}\) at each of these orders.

A first actor of degree \(d\in\{3,4,5,6\}\) occurs on exactly \(d\binom{n-d-1}{6-d}\) six-sets. For \(n\ge16\) this is largest at \(d=3\), and among \(d\ge4\) it is largest at \(d=4\), by the displayed binomial expressions \(3\binom{n-4}{3},4\binom{n-5}{2},5(n-6),6\). The path count minus \(3n\binom{n-4}{3}\) has Newton coefficients \(273,3171,1806,548,93,7\) at \(n=19\), so is positive for all \(n\ge19\). At \(n=16,17,18\), the refined first-actor bound, counting cubic vertices at the degree-three rate and all others at the degree-four rate, already works unless the number of cubic vertices is at least \(11,13,17\), respectively. It suffices to substitute \(10,12,16\) in the refined bound at the respective orders, since it increases with the number of cubic vertices.

Take a maximum cut \((A,B)\). Every vertex has at least half its neighbors opposite, hence at least two. Six-sets contained in one side are stalled, supplying \(\binom{|A|}{6}+\binom{|B|}{6}\). For a cubic vertex \(v\) on the opposite side of a side of size \(s\), write \(a\in\{2,3\}\) for its cross degree. There are at least
\[
 \binom{s-a}{5}+a\binom{s-a-1}{4}
\]
further stalled six-sets with only \(v\) outside that side. In the first term choose five nonneighbors of \(v\); in the second choose one cross neighbor \(u\) of \(v\) and four nonneighbors. If \(u\) has cross degree two, omit one fixed same-side neighbor of \(u\) (it exists by minimum degree); then it still sees at least two white neighbors. All other chosen vertices on the side retain their cross whites, and \(v\) sees at least two whites. The lower bound permits the fixed omission even if unnecessary. The two terms, distinct choices of \(v\), and the two cut orientations give disjoint families, distinguished by the outside singleton and by the intersection with its cross neighborhood. The minimum of the gain over \(a=2,3\) at \(s=8,9,10\) is \(4,21,66\).

Only cut sizes \(8+8\) at \(n=16\), \(9+8\) at \(n=17\), and \(9+9,10+8\) at \(n=18\) need the mixed six-sets: otherwise the larger side alone contains enough six-sets. The respective lower bounds including some or all mixed sets are
\[
56+11\cdot4\ge84,\qquad
112+9\cdot4+4\cdot21\ge210,\qquad
168+17\cdot21\ge462,\qquad
238+7\cdot66\ge462.
\]
These are the path targets \(84,210,462,462\). In the \(9+8\) cut at least four cubic vertices are on the size-eight side; transfer each available cubic count to the appropriate opposite-side gain. In the \(10+8\) cut at least seven cubic vertices are on the size-eight side. Thus \(k=6\) is universal. \(\square\)

**Verification and prior art.** The three-vertex condensation lift and leaf recurrence are credited above. The combined two-minor coefficient recurrence and the singleton fort splice are the new ingredients here; no priority claim. Two independent cold reads reconstructed the stalled lifts and fixed-rank induction. An exact replay checks the local inequality on 33,866 graphs and 532,754 fixed outside seeds through order seven, including triangles and disconnected graphs. Run node check.cjs. The analytic argument, not the finite range, proves the recurrence and both coefficient comparisons. No external peer review is claimed.
