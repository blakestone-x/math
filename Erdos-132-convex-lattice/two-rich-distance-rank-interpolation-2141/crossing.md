# A crossing-number check without shallow cuttings

This is an alternative, weaker result in the setting of [the main proof](theorem.md). Suppose $X$ is a cover of the two rich labels and $t=|X|\le C_0\sqrt n$, with $C_0$ fixed. Then $k=\Omega_{C_0}(n^{2/3})$. The argument does not need to extract a complete bipartite set of far pairs.

Write $H(y),d(y)$ as in the main proof and $s(y)=(d(y)-1)_+$. Then
$$
 \sum_y s(y)\ge n+2,\qquad
 \sum_y s(y)^2\le2\sum_y\binom{d(y)}2\le16\binom t2\le8t^2.
$$
In particular $t=\Omega(\sqrt n)$ by Cauchy–Schwarz. Take $h=\lfloor n/(192t)\rfloor$, which is at least two for sufficiently large $n$. Sample the pins independently with probability $1/h$.

For a target with $H(y)\le h$ and any two of its label neighbors, the probability that both are sampled and no other far pin is sampled is at least $1/(4h^2)$, using $(1-1/h)^h\ge1/4$. Whenever this occurs, those two pins are the top two for squared distance from $y$, strictly above all the others. They form an edge of the convex hull of the lifted sampled pins: in a tie they are the entire maximizing vertex set of a linear functional, and otherwise the second vertex has an improving edge, necessarily to the first. The lifting and improving-edge argument are given in §3 of the main proof. Each such edge has at most eight possible targets. The expected number of events is therefore at most $24t/h$ by planarity, and
$$
        \sum_{H(y)\le h}\binom{d(y)}2\le96th\le n/2.
$$
Thus the targets with $H(y)>h$ carry total excess at least $n/2$. Cauchy–Schwarz gives at least $n^2/(32t^2)=\Omega_{C_0}(n)$ such targets. Since $H(y)>n/(192t)$ for these targets, there are $\Omega_{C_0}(tn)$ far incidences. Consequently for some constant $\alpha>0$ depending only on $C_0$, at least $\alpha t$ pins have at least $\alpha n$ far targets each.

Take $r=\lfloor n^{1/3}\rfloor$ of these pins. We adapt the circle-arc method of [Mathialagan, §3, proof of Theorem 3.6](https://arxiv.org/pdf/1912.01883#page=6). If the claimed lower bound failed there would be a sequence with $k=o(n^{2/3})$. Draw the at most $k$ circles per chosen pin supporting its far targets. Use all $n$ sites as vertices and join consecutive sites around each circle containing at least three sites. Every site on such a circle is a far target of its center. These arcs give at least $\alpha rn-2rk$ edges counted with multiplicities.

Delete arcs whose endpoint perpendicular bisector contains another chosen pin besides the center. For each center, each of its circles and each other pin, the line of centers can account for at most two such arcs: it meets the interior of each at an arc midpoint. Thus at most $2kr(r-1)=o(rn)$ arcs are lost. What remains is a simple graph: a duplicated edge would have had two centers on its bisector, and no retained circle gives two edges on the same pair.

The crossing number is $O(r^2k^2)$ since distinct circles meet at most twice. For precision, at a multiple intersection away from the vertices one may replace the portions in a small disk by chords in general position, with at most one crossing per pair of participating arcs; at a vertex use a crossing-free radial fan. Arc interiors initially contain no sites. The [simple-graph crossing lemma, ibid. Theorem 3.2](https://arxiv.org/pdf/1912.01883#page=5) gives a lower bound $\Omega_{C_0}((rn)^3/n^2)=\Omega_{C_0}(r^3n)$, since the number of edges eventually exceeds $4n$. Hence $k=\Omega_{C_0}(\sqrt{rn})=\Omega_{C_0}(n^{2/3})$, the contradiction. $\square$
