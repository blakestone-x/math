# Independent review of the leverage and square-root arguments

26 December 2026 · Internal mathematical review. I took the two normalized electrical formulas for hitting and projected means as hypotheses here. I checked the comparison of their minima, the leverage bound, its quantitative remainders and the examples.

## Leverages and signs

The short edges form a forest under the noncycle hypothesis. Adding a common positive resistance to them selects the unique minimizing current in the limit. Indeed positive-network unit flows are acyclic after removal of zero currents, and are bounded edgewise by one. A subsequential limit minimizes the limiting energy by testing against every fixed feasible flow. Any two minimizers agree on positive edges by strict convexity there. Their difference is then a circulation on the short forest, hence zero. For an edge incident to a sink, the maximum principle gives nonnegative current entering the sink. Subtraction of the two optimal flows, with the two endpoints as respective sinks, leaves the unit endpoint flow. This proves the sum of the two inward numbers equals the leverage, including for shorts by continuity. The term subtracted from the trial bound sums to
$\sum_i 1/d_i-(2n-1)/N$.

In the suppressed graph, all degree-two vertices disappear and loops count twice in degrees. The link calculation agrees with series reduction, including a loop's two positive segments and a bridge's two forced segments. A parallel bundle has at most one direct member by simplicity. The lower bound $p\ge1/\min(d_i,d_j)$ applies to **every** nonloop link. If it is a bridge then $p=1$. Otherwise the deleted-link network supports a downhill unit current. A through-vertex with flux $f>0$ has both sums of squares between $f^2/(d-1)$ and $f^2$, so the local energy at that vertex controls half their absolute difference. Summing cancels interior-edge terms. A remaining direct parallel edge contributes equally to both terminal square sums, as required. Endpoint fluxes alone also suffice for the stronger single-link estimate where their incident nonloop stars are disjoint after deletion.

The vertex charging step uses $b_d\le1/3$, with equality at degree three. For a core with at least two vertices the weighted spanning tree has at least one edge at every vertex. The vertex surplus equals
$(1/3-b_d)(\mathbb E\deg_T-1)/2$.
The separate one-vertex argument is essential since that tree has degree zero.

## Remainders and the order of the deficit

Write $S=\sum p(1-p)-\sum_i r_i-1/3$ on the original graph. For $h\ge2$ core vertices, $b_d\le5/18$ on noncubic core vertices. For a single link with a cubic endpoint,
$B+r_i+r_j\le5/6$ follows from $r_3+b_3/2=1/3$ and $r_d+b_d/2\le1/2$. Thus $p-B\ge1/30$. For a parallel bundle the average surplus per link is at least $q/16$ since $6d^2-31d+57>0$. All its links have the same $q$. Charging the subdivided links only costs at most $16S$ in the sum of squared missing probabilities, including loops and singleton bundles. The separate estimates for the other remainders each use $S$ as an upper bound. They need no disjoint charging across estimates.

With $U,W$ the cubic and remaining core vertices, $E$ the expected excess tree degrees over one on $W$, $L$ loops on $W$ and $Q$ the sum of missing probabilities on links touching $U$, the estimates give $E\le36S$, $L\le6S$, $Q\le30S$. Cubic incidences count internal loops twice. Each cross link contributes at least $1/3-1/4$ at the $W$ endpoint in the expansion of $E$. This gives $|U|\le12E+6L+2Q\le528S$, $h\le1092S+2$, and $k\le2200S+2$ for the number $k$ of subdivided links. The single-vertex core has $k$ loops and directly satisfies bounds of this order.

In a short run, the common vertex between adjacent shorts has no further edges. Its two inward numbers sum to $1-2/N$. The leverage one of the next short forces the rightward number to increase by $2/N$. With $s$ shorts, $\sum_{j=1}^s\min(j-1,s-j)=\lfloor(s-1)^2/4\rfloor$ for $s\ge1$, giving the claimed inequality, also valid separately for $s=0$. If $D=n/2-(K_{\rm hit}-K_{\rm tr})=o(\sqrt n)$ along any subsequence then $h,k=o(\sqrt n)$, $z=n-h-k\sim n$, and $2n\le N\le h(h-1)+2k+2n=(2+o(1))n$. The run bound $D\ge(z^2/k-2z)/(2N)$ forces $D/\sqrt n\to\infty$, a contradiction. Under $D=O(\sqrt n)$ the same argument gives $k=\Theta(\sqrt n)$ and $N=\Theta(n)$.

## Lower construction

For $t\asymp\sqrt n$ pendant triangles with balanced paths to a common hub, $N=2(n+t-1)$. In an arm with $\ell$ internal path vertices, index these $j=0,\ldots,\ell-1$ from the triangle end. The triangle side has stationary mass $(7+2j)/N$. Both incident edges are bridges, so the gap contribution equals $(1-(16+4j)/N)^2/2$. At the triangle attachment vertex, the incoming currents under either optimizer are $(1-7/N,2/N,2/N)$ by conservation on the bridge and reflection symmetry. This contributes $(2/3)(1-9/N)^2$. Ignoring the nonnegative remaining terms gives
$D\le5t/6+n/t+O(1)$ since $\sum\ell^2=(n-1-3t)^2/t+O(t)$. Thus $t=\lfloor\sqrt{6n/5}\rfloor$ gives $D\le\sqrt{10n/3}+O(1)$. This does not establish optimality of the coefficient.

## Independent finite check

The companion Python script computes leverage complements by deleting each positive edge in turn and dividing integer weighted spanning-tree counts, after contracting the short forest. It does not form the nonbacktracking matrix or use core suppression. On all qualifying labelled graphs of orders 4 through 6 it checked 7, 241 and 11,998 graphs respectively. Using nauty 2.8.9 `geng -qcd2` the counts for orders 4 through 8 were 2, 10, 60, 506 and 7,441. The minimum values of $S$ at these orders were $4/9,5/12,1/3,1/3,1/3$. No counterexample was found. These finite checks and internal review do not constitute formal verification.
