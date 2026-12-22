# A one-way sparse cut already forces Giraud stability near balance

Let \(H\subseteq\binom{[n]}4\) cover all five-sets and write \(A,B\) for a macroscopic partition with sizes \(a,b\). Suppose only \(o(n^4)\) edges have three vertices in \(A\) and one in \(B\). Let \(\alpha=\lim a/n\), \(\beta=1-\alpha\), passing to a subsequence if needed.

**Theorem.** If \(H\) is asymptotically minimum and \(\alpha>(17-\sqrt{258})/2\), then \(\alpha=\beta=1/2\), the reverse 3+1 layer is also sparse, the asymptotic \(T(5,4)\) covering density equals \(5/16\), and \(H\) is \(o(n^4)\)-edit-close to a Giraud-form cover. In particular proving a single nearly balanced *one-way* sparse cut for asymptotic optimizers would not bypass the first-order problem.

Proof. The counting/Mantel argument of [4312](https://github.com/blakestone-x/math/blob/ec2314027b7d077d81f303fdd0dfe252108fba61/Token-Graph-Domination/oriented-sparse-cuts-4312/theorem.md) uses just this orientation to make the pure \(A\) layer full up to \(o(n^4)\) and the \(2+2\) layer at least half full up to \(o(n^4)\). Put \(p=|H\cap\binom B4|\), \(s=|H_{1A+3B}|\). For each \(x\in A,Q\in\binom B4\), put \(u=|\{T\in\binom Q3:x+T\in H\}|\), \(d=1_{Q\in H}+u-1\). Coverage gives \(d\ge0\) and \(D=\sum d=ap+(b-3)s-a\binom b4\). A local collision estimate is \(\binom u2\le2d\) for every \(0\le u\le4\) (for \(u\le1\) trivial, otherwise \(\binom u2\le2(u-1)\)). For \(x,Y\in A\times\binom B2\), let \(c_{x,Y}=|\{z\in B\setminus Y:x+Y+z\in H\}|\). Two distinct triples in a quadruple intersect in two vertices and have unique union, so \(\sum_{x,Q}\binom u2=\sum_{x,Y}\binom{c_{x,Y}}2\). Since \(\sum c_{x,Y}=3s\), Cauchy yields
\[
 D\ge \frac{9s^2}{4a\binom b2}-\frac{3s}4,\qquad
 p+s=\binom b4+\frac Da-\frac{b-a-3}{a}s.
\]
If \(\alpha\ge\beta\), the second identity gives \(p+s\ge\binom b4-o(n^4)\), hence total normalized density at least \(\alpha^4+\beta^4+3\alpha^2\beta^2\). This has minimum \(5/16\), uniquely at balance. If \(\alpha<\beta\), put \(\eta=\beta-\alpha\). After division by \(\binom n4\), writing \(s=\sigma n^4\), the excess of \(p+s\) over the full \(B\)-layer is at least
\[
24\left[\frac{9\sigma^2}{2\alpha^2\beta^2}-\frac{\eta}{\alpha}\sigma\right]-o(1)
 \ge -\frac43\beta^2\eta^2-o(1).
\]
This implies overall density at least
\[
 \frac5{16}+\frac{3\eta^2}{8}+\frac{5\eta^4}{16}-\frac43\beta^2\eta^2
 =\frac5{16}+\frac{\eta^2(2-32\eta-\eta^2)}{48}.
\]
It exceeds \(5/16\) for \(0<\eta<\sqrt{258}-16\). The upper construction therefore forces balance in the proposed range and forces density \(5/16\). At balance \(p+s=\binom b4+D/a+o(n^4)\); the lower bounds for the other layers and \(5/16\) upper force \(D=o(n^5)\). The collision bound gives \(s=o(n^4)\), and [4312](https://github.com/blakestone-x/math/blob/ec2314027b7d077d81f303fdd0dfe252108fba61/Token-Graph-Domination/oriented-sparse-cuts-4312/theorem.md) applies to the resulting two-way cut. The threshold endpoint and significantly smaller \(A\) are not covered by this argument.

## Three macroscopic classes cannot all have sparse outgoing layers

Suppose \(A_1,A_2,A_3\) partition the vertices with positive limiting proportions \(x_i\), and every class has only \(o(n^4)\) selected edges with exactly three in the class. Each pure layer is nearly full as in 4312. For each \(A_i\) and each unordered pair outside it, the graph of omitted \(2A_i+\text{pair}\) facets on \(A_i\) has total \(o(n^5)\) triangles as the outside pair varies: for each triangle, its union with the outside pair must be covered by a \(3A_i+1\) edge, each of which accounts for at most \(n\) choices of the second outside vertex. The same aggregated supersaturation inequality of 4312 bounds total missing edges by half the possible links plus \(o(n^4)\); it applies separately to pairs in each outside-class pattern. Thus both \(2+2\) and \(2+1+1\) layers are at least half full up to \(o(n^4)\). With exactly three classes the density is at least
\[
 \frac12+\sum_{i=1}^3 \phi(x_i),\qquad
 \phi(x)=\frac52x^4-2x^3,
\]
obtained by taking half of every possible four-set except the \(3+1\) sets and then adding the remaining half of the pure sets. If the largest proportion is at least \(0.4\), merge the other two \(x,z>0\), whose sum \(t\le0.6\). Exact expansion gives \(\phi(x)+\phi(z)-\phi(t)=xz(6t-10t^2+5xz)>0\), while the two-class expression is \(\alpha^4+\beta^4+3\alpha^2\beta^2\ge5/16\). If the largest is below \(0.4\), then \(\sum_i x_i^3(2-\frac52 x_i)\le 0.16\) by monotonicity of \(x^2(2-\frac52x)\) on \([0,0.4]\) and \(\sum_i x_i=1\). The lower bound is then at least \(0.34\). Either way such a three-way partition cannot occur in an asymptotically minimum sequence. This does not address more general overlapping parity-cut families, or classes with vanishing proportions.

Primary comparison: [Sidorenko, §2](https://arxiv.org/abs/2009.12955), Giraud upper bound and construction; [Benítez-Bobadilla et al., §3.2](https://arxiv.org/html/2611.15124v1#S3.SS2), compatible covers in token graph domination. No unconditional Turán solution or compatibility claim.

A separate internal audit verified the covering incidences, strict normalized threshold, and three-class counting. This does not assert that near-optimal covers have the required cut.