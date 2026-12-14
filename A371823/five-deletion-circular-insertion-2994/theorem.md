# Five deletions: an exact compressed histogram and a universal safe insertion

Let an oriented circle carry a permutation of \(1,\ldots,m\), with \(m\ge19\) and circular Manhattan breadth at least seven. Put \(N=m+1\). For each of the \(m\) gaps insert \(N\), and use all \(N\) cuts to read an indexed linear child. Its deficit is \(\binom N5\) minus the number of distinct standardized patterns obtained by deleting five entries. Write \(p_i\) for the position of \(m-i\), \(0\le i\le4\), and \(d_{ij}\) for their old shortest cyclic distance.

**Results.** The histogram has the exact sparse polynomial formula below, which requires only the five largest positions and at most 30 old gaps. The number of gaps preserving circular breadth seven, or equivalently giving deficit zero at every cut, is
\[
m-30+\sum_{0\le i<j\le4}\max\{0,\min(2(5-j),\,10-i-j-d_{ij})\}-J.
\]
Here \(J\in\{0,1\}\) is one exactly when \(p_1,p_4\) have distance four and \(p_0\) is three or four positions beyond \(p_4\) in the direction of the unique short arc from \(p_1\) through \(p_4\). In particular **every such parent has a safe gap**, including the finite orders below 29. This guarantees an available insertion, not that the greedy rule chooses it.

## Compressed polynomial

Put \(w_i(h)=\binom{m-i-h}{5-i-h}\) for \(1\le h\le5-i\). By the [per-child deficit formula], the only positive contributions are from the five largest old entries, and their weights add. In the old circle let the footprint of \(i\) be the gap midpoints within \(5-i-\frac12\) of \(p_i\). For a gap in this footprint, the short arc after insertion from the new site to \(p_i\) has \(h_i\) edges, with \(h_i\le5-i\). This short arc survives all cuts except its \(h_i\) edges. Opposite or same directions are relative to the new site.

For a gap with active indices \(I\), and any nonempty \(S\subseteq I\), let \(H_+(S),H_-(S)\) be the maximum short-arc length on each orientation, or zero if none. Then the coefficient generating polynomial of the deficit histogram is
\[
mN+\sum_{\text{old gaps }g}\ \sum_{\varnothing\ne S\subseteq I(g)}
 (N-H_+(S)-H_-(S))\prod_{i\in S}\big(z^{w_i(h_i)}-1\big).
\]
Indeed for a fixed cut and gap, its generating monomial factors as a product of \(1+(z^{w_i}-1)\) over its surviving arcs. The union of the lost cut positions for a chosen \(S\) consists of two disjoint initial arcs, of lengths \(H_+(S)\) and \(H_-(S)\), because their total is at most ten, less than \(N\). Thus exactly \(N-H_+-H_-\) cuts survive jointly. There are at most 30 individual gap incidences and, by the classification below, \(|I(g)|\le3\). The formula includes the constant coefficient and requires no scan of the full circle away from these gaps. Available safe gaps are exactly those with no active index: any positive footprint arc survives some cut. Equivalently they are exactly the gaps keeping the cyclic Manhattan breadth at least seven, since old cyclic distances cannot decrease and a new–old pair fails precisely when \(1+i+h_i\le6\).

The single-index terms combine, for \(t=i+h\), to
\[
 \sum_{t=1}^5 t(2N-t-1)\big(z^{\binom{m-t}{5-t}}-1\big).
\]
The double terms can be read in constant-size windows. For \(i<j\), whenever footprints meet, use the unique lift with \(p_i=0,p_j=d=d_{ij}>0\), reflecting the circle if necessary. The common midpoint is \(l+\frac12\) for integer
\[
\max(-(5-i),d-(5-j))\le l\le\min(4-i,d+4-j).
\]
Then \(h_i=|l+\frac12|+\frac12\), \(h_j=|l+\frac12-d|+\frac12\); the signs give the orientations as usual. This window has exactly the pair overlap in the displayed safe-gap count. There is no second lift contributing, since joint half-reach is at most eight and \(m\ge19\). No other positions enter.

## Triple geometry

Breadth requires \(d_{ij}\ge7-(j-i)\), and intersection requires \(d_{ij}\le9-i-j\). Thus every overlapping pair has \(i\le1\). A triple must have indices \(0,1,j\) for \(j\in\{2,3,4\}\). The footprints of \(1,j\) meet only when \(d_{1j}=8-j\), at the single midpoint \(3+\frac12\) on the lift with \(p_1=0,p_j=8-j\). The footprint of \(0\) could contain that point only if an integer lift of its position lies in \([-1,8]\). Its distance to \(p_1\) is at least six, restricting this to \(6,7,8\). Since \(p_j\le6\) and the distance to \(p_j\) is at least \(7-j\), the lift of \(p_0\) is at least \(15-2j\). Thus \(j=4\) and \(p_0=7\) or \(8\). Conversely either configuration gives exactly the asserted triple. Its \((h_0,h_1,h_4)\) is respectively \((4,4,1)\) or \((5,4,1)\); the arcs for \(0,4\) share a direction and \(1\) is opposite. Thus the only triple generating terms (when present) are respectively
\[
 (N-8)(z^{m-4}-1)(z-1)^2 \quad\hbox{or}\quad (N-9)(z-1)^3 .
\]
No quadruple is possible. Inclusion-exclusion using the same pair overlaps yields the safe-gap count.

## Guaranteed safe gap at orders at least 29

The footprints have sizes \(10,8,6,4,2\), totaling 30. For \(m\ge31\) their union leaves a gap. If \(m=29\) or 30 and they covered the circle, their total excess multiplicity would be at most one. No footprint could contain another (each has size at least two), so the shortest distance between any pair of centers is strictly larger than the difference of their integer radii \(5-i,5-j\). It follows that the left and right endpoints of the midpoint intervals occur in the same cyclic center order: along each clockwise gap between centers, subtracting a difference of radii leaves a strictly positive step for both endpoint sequences. Thus if the union covers, two consecutive centers must have clockwise separation at most the sum of their integer radii; otherwise the midpoint gap between the earlier right endpoint and the later left endpoint is uncovered.

Among the five centers in circular order, at least two of \(2,3,4\) are consecutive (three chosen vertices cannot be independent in a cycle of length five). For each distinct \(i,j\in\{2,3,4\}\), breadth gives shortest distance at least \(7-|i-j|>(5-i)+(5-j)\). This contradicts coverage. The claim follows.


## The small orders: every such parent extends

For \(24\le m\le28\), suppose the five footprints cover all \(m\) gaps. Among \(2,3,4\) at least two centers are consecutive, so the previous same-endpoint-order argument forces some containment. Circular containment of two of these intervals requires the shortest center distance at most the difference \(|i-j|\) of their integer radii; breadth requires at least \(7-|i-j|\). Therefore the only possible containment is the footprint of \(4\) inside the footprint of \(0\), with cyclic center distance three or four. Their radii are one and five, so \(p_4\in\{3,4,m-3,m-4\}\) after setting \(p_0=0\).

The remaining four footprints must themselves cover the circle, and none of them can contain another. In their cyclic order, indices \(2,3\) cannot be consecutive: breadth requires their clockwise spacing at least six and their radii sum to five. Hence, by reflection if needed, the order is \(0,2,1,3\). The clockwise gaps \(g_0,\ldots,g_3\) sum to \(m\), and the four radius sums give \(g_i\le(8,7,6,7)_i\). Every possible tuple comes from subtracting a nonnegative composition of \(28-m\) from \((8,7,6,7)\), discarding nonpositive gaps and tuples failing a true breadth inequality. Once \(p_4\) is chosen, this gives exactly the top-position rosters enumerated below.

For each such roster, the companion tests existence of an actual full parent using the following finite exact search. Domain \(D_v\) is the bitset of available positions of value \(v\). Start all domains full except the five singletons. Iterate these necessary reductions to a fixed point:
1. A singleton position cannot be used by another value. A position appearing in only one domain must be used by that value; two such positions in one domain or a missing position make the state impossible.
2. For each pair of values with gap \(k\le5\), retain a position \(x\) in the first domain only if the other domain contains some \(y\) with circular distance at least \(7-k\). This is exactly the required breadth constraint for the pair. Larger value gaps impose no further constraint beyond distinct positions.

Abort a state only when one of these necessary tests fails. Otherwise branch on every position in one smallest nonsingleton domain. This exhausts the candidates: no pruning changes possible full assignments, and each branch strictly shrinks a domain. The exact enumeration is small:

| \(m\) | Top-position rosters | Search nodes | Full parents in these rosters |
|---:|---:|---:|---:|
| 24 | 3 | 3 | 0 |
| 25 | 4 | 4 | 0 |
| 26 | 4 | 4 | 0 |
| 27 | 3 | 3 | 0 |
| 28 | 1 | 7 | 0 |

Finally [Bevan–Homberger–Tenner, Theorems 2.25 and 3.4] imply \(m\ge24\) for any circular breadth-seven parent of size at least six, by taking an arbitrary linear reading and noting its breadth is no smaller than the circular breadth. For sizes two through five, the positions of consecutive values \(1,2\) already exclude circular breadth seven. Thus every nontrivial breadth-seven circular parent has an insertion of the next maximum preserving breadth seven. The result can be iterated along **an** insertion path, not necessarily the maximizing path.

Run \(\texttt{python3 -IB verify.py}\) with assertions enabled and compare to \(\texttt{replay.txt}\). In addition to the exact small-order exclusion, the companion independently compares the compressed per-gap cut histogram to direct cut scoring on deterministic abstract top-position rosters, and literally standardizes all five-deletion patterns in three actual children. The abstract rosters are only tests of the polynomial formula, not claims of realizability.

The source gives the exact one-child deficit from the breadth characterization of [Bevan–Homberger–Tenner]; the argument here specializes it to the first triple overlap and a compressed five-delete distribution. [Batch 2757] treats four deletions. The greedy conjecture in [A371823] remains open; no claim is made about any newly computed canonical row, priority, or external review.

[per-child deficit formula]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/A371823/insertion-deletion-mean/README.md
[Batch 2757]: https://github.com/blakestone-x/math/blob/703bdb5f71aedacc4c0822095cbd1dee4281b7ef/A371823/four-deletion-histogram-2757/theorem.md
[Bevan–Homberger–Tenner, Theorems 2.25 and 3.4]: https://arxiv.org/html/1608.06931v3
[Bevan–Homberger–Tenner]: https://arxiv.org/abs/1608.06931
[A371823]: https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq
