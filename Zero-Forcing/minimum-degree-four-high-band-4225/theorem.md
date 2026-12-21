# A universal high-rank Boyer band for minimum degree four

**Theorem.** For any \(n\)-vertex finite simple graph of minimum degree at least four and \(k\ge 491n/1000\), the number of zero-forcing \(k\)-sets is no greater than on \(P_n\). This also holds with any one actor suppressed, compared with the path with an endpoint suppressed. We prove at least \(\binom{n-k}{k}\) ordinary failures, the stronger suppressed-path benchmark, with the binomial interpreted as zero above the midpoint.

Choose a maximum cut with largest shore imbalance and call its smaller shore \(B\), \(N=|B|\). Each vertex of \(B\) has strictly more crossing than internal neighbors: flipping a tied vertex from the smaller shore increases imbalance at unchanged cut size, also when balanced. Thus every \(B\)-row has at least three crossing neighbors. All vertices have at least two crossing neighbors. If a maximum crossing matching has size at most \(k\), a minimum crossing vertex cover is a nonempty fort of size at most \(k\), because each outside vertex sees all its at least two crossing neighbors in the cover. Otherwise the matching size exceeds \(k\), so \(k<N\le n/2\). Use this smaller shore as the blue base.

For each matched vertex in \(A=V\setminus B\) classify it by internal degree \(0,1,\ge2\), with respective normalized counts \(i,\ell,d\), and put \(s=i+d\) and \(M=.491\). In particular \(i+\ell+d\ge M\). Apply the switching construction of [4193](../crossing-cover-reduction-4193/theorem.md) with shores exchanged: select a triple at every base row, forbid pairs of selected switches within a triple, and forbid the selection of each leaf's unique internal neighbor or the selection of each internal degree-at-least-two vertex's two prescribed internal neighbors, together with that actor itself. The latter witnesses are chosen individually. Use only families with no isolates or no leaves; then no additional conflict arises from an isolate neighboring an omitted leaf mate. The stalled set keeps every base vertex except mates of switched leaves, and includes all selected switches. Every retained base actor sees at least two white triple vertices. Switched leaves have two white witnesses including their mate, switched higher-internal-degree vertices two internal whites, switched isolates zero white neighbors. The complement is nonempty (at least one base row remains blue since in each family its omitted mates are a proper subset of the base; alternatively if every base row is omitted they themselves are white). Thus its subsets fail.

Preferentially include an omitted matched \(A\)-end in the triple of its distinct mate row. Each such row contributes at most one rather than three active blocker edges. A leaf-only family's internal conflicts form a matching. With edge counts divided by \(n\), the bounds for the nonleaf (\(S\)), leaf (\(L\)), and leaf-plus-internal-degree-at-least-two (\(L+D\)) families are respectively
\[
 E_S\le1.5-2\ell+2d,\quad
 E_L\le1.5-2s+\ell/2,\quad
 E_{L+D}\le1.5-2i+\ell+2d.
\]

For \(S\), either one independent switch set has \(N+b\ge n-k\) and its stalled set suffices, or all independent switch sets have \(b<n-k-N\). The normalized count of disjoint failed seeds obtained by fixing those \(b\) switches and choosing any \(k-b\) base vertices is at least \(X^b\) compared to \(\binom Nk\), where
\[
 X=\frac{3M-1}{1-2M}=\frac{473}{18}.
\]
In fact each quotient factor \((k-j+1)/(N-k+j)\) for \(j\le b\) has numerator at least \(2k+N-n\ge 3k-n\) and denominator at most \(n-2k\); seeds for different switch sets do not coincide. By the [weighted independence-polynomial bound in 4222](../minimum-degree-five-all-ranks-4222/theorem.md), for active count \(tn\) and edge budget \(En\) this gives the exponent lower bound
\[
 t\,\frac{\log(1+Xz)}{z},\qquad z=1+2E/t
\]
for the ratio against \(\binom Nk\). For either other family use the ordinary domain shadow of 4193: choose a uniform \(k\)-subset of the \(N\) blocks, use one representative per chosen block, and apply the independence-polynomial bound inside that domain. The expression is \(tq\log(1+z)/z\), \(z=1+2Eq/t\), with \(q=k/N\), and increases in \(q\). Use the conservative \(q=.98\). These lower bounds increase in \(t\) at fixed \(E/t\) and decrease in \(E/t\) at fixed \(t\), by the integral formula for \(\log(1+x)/x\).

The following cases give conservative evaluation points. Each listed \(t\) is a lower bound for the family size in that case, and the displayed \(E/t\) upper-bounds its edge-to-size ratio:
| Case | Family | \(t\) | \(E\) | strict lower bounds for \(tq/z\), logarithm (use \(q=1\) in \(S\)) |
| --- | --- | ---: | ---: | --- |
| \(\ell\le .297\) | \(S\) | .194 | 1.294 | .01352, 5.93 |
| \(\ell\ge .3215\) | \(L\) | .3215 | 1.32175 | .03478, 2.30 |
| intermediate \(\ell\), \(d\le .0465\) | \(S\) | .1695 | .95 | .01388, 5.77 |
| intermediate \(\ell\), \(d>.0465\) | \(L+D\) | .3435 | 1.595 | .03332, 2.40 |

For the first and third rows use \(s\ge M-\ell\) and respectively \(d\le s\) or \(d\le .0465\). The upper bounds \((1.5-2\ell+c)/(M-\ell)\) increase in \(\ell\) for \(c=0,.093\), so the maximal ratio uses the upper end of that case, adding two in the first row. For the second row use \(E_L\le 1.5-2M+2.5\ell\). For the last row \(t=\ell+d\) and \(E\le1.5-2M+4t-\ell\le .221+4t\). The corresponding ratios decrease with their case size. All four certified exponent bounds exceed .079. The absolute target is at most \(\exp(.0783n)\): for \(r=k/n\) the standard binomial bound gives exponent
\[
(1-2r)\big(1+\log((1-r)/(1-2r))\big)\le .018(1+\log(509/18))<.0783.
\]
The function decreases to zero on this interval, as is seen by writing \(x=1-2r\) and noting \(x(1+\log((1+x)/(2x)))\) increases in \(x\). In the nontrivial branch \(\binom Nk\ge1\), so this absolute comparison suffices. The rational guards are replayed by the included checker.

**Audit and scope.** Reconstructed independently from the cut and counted seed families. The unresolved middle degree-four band is not closed; the earlier [low band](../degree-four-factor-transfer-4085/uniform-low.md) reaches .31. This proof does not assume tied vertices in one shore are independent, which is false in general. Targeted checks of [Boyer et al.](https://arxiv.org/abs/1801.08910), [Curtis et al.](https://arxiv.org/abs/2208.12899), [German](https://arxiv.org/abs/2605.10836) and the repository's degree-four results found no subsuming universal fixed-degree-four high band. No peer review or priority guarantee.
