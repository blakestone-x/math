# Disjoint representatives of prescribed rich distances, without rank restrictions

Let $S$ be $n\ge 2$ distinct points in the Euclidean plane. A positive distance is **rich** if it is realized by more than $n$ unordered pairs. For a family $F$ of distinct lengths let $\tau(F)$ and $\nu(F)$ denote the minimum vertex cover size and the maximum matching size of the union of the corresponding graphs on $S$. Write $\log$ for the natural logarithm.

**Theorem.** There are absolute constants $c_0,c_1,c_2>0$ with the following properties.

1. For any $t\ge2$ prescribed rich lengths, writing $F$ for that family,
$$
 \tau(F)\ \ge\ \nu(F)\ \ge\
 c_0\max\left\{\sqrt n,\left(\frac{nt^2}{\log^2(2n)}\right)^{1/3}\right\}.       \tag{1}
$$
2. **Any** prescribed family of $l\le c_1 n/\log^2(2n)$ rich lengths has a rainbow matching: one pair of each prescribed length, with all endpoints distinct. One may additionally preselect **any one pair** whose length is outside the family, and require all chosen pairs to avoid its two endpoints. This includes any prescribed diameter pair.
3. More generally, for $l\ge1$, let $h\ge1$ be an integer with
$$
 h\le c_2\max\left\{\frac{\sqrt n}{l},
                     \left(\frac{n}{l\log^2(2n)}\right)^{1/3}\right\}.           \tag{2}
$$
With the same optional preselection, every prescribed rich length except possibly one can receive $h$ pairs instead of one, **all** pairs still vertex-disjoint. Even the exception receives one pair. Any length with minimum individual vertex cover number among the requests can be designated for that single pair.

This concerns arbitrary ranks, not just the longest few distances. It does not require few distinct distances, does not assert that the family of all rich distances is always small enough, and does not resolve the two-rare-distances problem. No optimality or priority claim is made.

## 1. A common cover

Take a vertex cover $P$ of the $t$ rich graphs together and write $m=|P|$. For $Q=S$ each chosen length has more than $n$ ordered incidences from $P$ to $Q$, since every edge has at least one end in $P$. By the [bipartite energy bound, (2)](../bipartite-distance-energy-exceptional-mass-2142/theorem.md), which allows $P\subseteq Q$,
$$
                  tn^2<n^2+C(mn)^{3/2}\log(2m).
$$
Since $t-1\ge t/2$, this yields the second lower bound for $m$ up to an absolute constant. In fact the logarithm here need only be $\log(2m)$.

For the first bound restrict to any two of the chosen lengths. Any two distinct pins of $P$ have at most eight common neighbors in the union of those two graphs, by four radius assignments and at most two circle intersections per assignment. Each site off $P$ with $b$ neighbors in $P$ contributes at most $1+\binom b2$ incidences. Adding the edges internal to $P$ therefore gives
$$
                 2n+2\le n-m+9\binom m2 .
$$
This implies $m\ge\sqrt{2n}/3$. As the endpoints of a maximum matching form a cover, $\nu(F)\ge\tau(F)/2$; the reverse comparison $\nu(F)\le\tau(F)$ is immediate. This proves (1) with an absolute $c_0>0$, which we can take at most one.

## 2. A common-cover obstruction to disjoint representatives

We include the graph case of [Haxell's hypergraph matching criterion](https://doi.org/10.1007/BF01793010), so the constant and its application to repeated requests are explicit.

**Lemma.** Let a finite indexed family of finite graphs on a common vertex set have no system of pairwise vertex-disjoint representative edges, one from each graph. Then some $r\ge1$ of the indexed graphs have union admitting a vertex cover of size at most $3(r-1)$. Graphs in the family may repeat.

**Proof.** Restrict to a minimal failing subfamily. Fix one index $0$ within it. There are systems $M$ of disjoint representatives of all other indices in this subfamily. Regard each representative as tagged with its index, and call it a blocker of an edge if it intersects that edge, including equality.

Maintain a list of chosen edges $x_1,\ldots,x_j$ and prescribed blocker sets $Y_1,\ldots,Y_j$, initially empty, realized by some such $M$: for each $i$, the blockers of $x_i$ in $M$ are **exactly** $Y_i$. Let $Y$ be their union. The chosen edges are mutually disjoint; the sets $Y_i$ are nonempty and pairwise disjoint as sets of tagged edges. Let $J$ consist of index $0$ and the indices represented in $Y$.

If possible take an edge $x$ from any index in $J$ avoiding the endpoints of all chosen edges and all of $Y$. Among the systems $M$ realizing the previous prescriptions choose one minimizing the number of blockers of this fixed $x$. That minimum is positive. Indeed, if $x$ has no blocker and comes from index $0$, it completes the system. Otherwise its index has a representative $y$ in some $Y_i$. Replace $y$ by $x$ in the minimizing system. This still represents all indices except $0$, preserves every prescription before step $i$ (the old blocker sets are disjoint and $x$ avoids the chosen edges), and reduces the number of blockers of $x_i$ by one. This contradicts the minimization at step $i$ for the fixed edge $x_i$.

Append $x$ and its minimizing set of blockers to the lists. These blockers are disjoint from $Y$ as a set of representatives, so the process must terminate by finiteness. At termination the endpoints of all chosen edges and of $Y$ cover the graphs indexed by $J$. Each member of $Y$ touches a chosen edge, adding at most one further endpoint. The cover size is at most $2j+|Y|\le3|Y|=3(|J|-1)$. This also covers the possibility of an initially empty graph. $\square$

## 3. Applying the obstruction

Choose the exceptional length with minimum individual cover size, and request it once. Request each other length $h$ times. If an outside pair was prescribed, delete its two endpoints before seeking disjoint representatives. Every requested length still has an edge: if every pair at a rich length touched one of those two endpoints, then among the other $n-2$ sites at most two could meet both by circle intersection. The pair of endpoints does not itself have that length, giving at most $n$ edges in total.

Suppose the system fails. Apply the lemma to the indexed copies after the optional deletion. For the $r$ obstructing indices, let $t$ be the number of distinct requested lengths among them. Restoring the deleted endpoints to the cover if necessary gives an original cover of these $t$ graphs of size at most
$$
                       3(r-1)+2<3r\le3th .                              \tag{3}
$$
Take $c_2=c_0/8$. If $t\ge2$, (2) and $t\le l$ give
$$
   3th\le 3c_2\max\left\{\sqrt n,\left(\frac{nt^2}{\log^2(2n)}\right)^{1/3}\right\},
$$
contradicting (1). If $t=1$ then $r\ge2$, as no requested graph is empty after deletion. Hence this length was not designated exceptional. Its individual cover size is at least $c_0\sqrt n/2$: otherwise it and the designated length would have individual covers whose union contradicts (1) for those two lengths. But $h\le c_2\sqrt n$ since $l\ge1$ and $n\ge2$, so (3) contradicts that lower bound as well. This proves part 3.

Finally $h=1$ is allowed whenever $1\le l\le c_2^3n/\log^2(2n)$. Taking $c_1=c_2^3$ proves part 2, with the empty request automatic. $\square$
