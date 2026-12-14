# Two rare distances in the 21-site cut-free weak-minimum one-bare sector (2677)

A realized distance of \(n\) distinct planar sites is **rare** if it occurs on at most \(n\) unordered pairs. Normalize the largest and second distinct lengths to \(D>1\), put \(m\) for the least length, and set
\[
                          w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
A cut is a unit pair of diameter isolates. A bare component is a nontrivial diameter component consisting of just one edge. Count only components containing an edge in \(k\).

**Theorem (21 sites).** Suppose \(n=21\), the diameter graph is a forest with \(k\ge4\) nontrivial components, exactly one component is bare, there are no cuts, and \(m\ge w\). Then there are two distinct rare distances.

**Explicit-palette versions.** For \(n\ge21\), retain the forest, exactly one bare component, \(k\ge4\), no-cut, and \(m\ge w\) assumptions. Assume at most eight realized lengths below one and each successive ratio from \(m\) through one is at most two. There are two distinct rare distances if \(n\le5k+1\). With the same explicit palette and ratio assumptions, the upper bound on \(n\) can instead be replaced by the original low-ratio condition
\[
              (1-d^2)/m+m\le\sqrt3 ,
\]
where \(d<1\) is the third largest length. This latter variant has no upper population bound.

This is a synthesis for a specified mixed forest sector, not a theorem for all 21-point sets, for \(k=3\), for cuts, multiple bare edges, or for \(m<w\).

## 1. Original ranks and the saturation branch

Suppose there are fewer than two rare distances. The diameter is rare, since it belongs to a forest. The reduction [2199][forest] supplies a third length \(d\) and the strict inequality
\[
                         \delta=1-d^2<p=D^2-1.
\]
This is a separate two-rare statement in the complementary \(\delta\ge p\) case, not a claim that \(d\) or \(m\) is necessarily the second rare length there. All distances other than the diameter must be rich.

For 21 sites, there are 210 unordered pairs and each realized length other than \(D\) occurs at least 22 times, so there are at most nine nondiameter lengths, hence at most eight below one. A successive gap from \(r\) to \(s>2r\) among lengths at or below one would make the relation \(XY\le r\), including equality of sites, an equivalence relation: triangle inequality gives \(XZ\le2r<s\), so \(XZ\le r\). In each class any occurrence at \(r\) is a diameter pair, and the planar diameter bound is at most the class size (e.g. the straight-line diameter classification in [2199 §1][forest]; classes of size at most two are immediate). Adding the classes gives at most 21 pairs at \(r\), another rare length distinct from \(D\). Thus the explicit factor-two premise is also automatic in any 21-site failure; the pair count alone is not used to infer it. For the explicit-palette versions, use their stated ratio and palette premises.

By [2604, Theorem B][unit], the weak condition \(m\ge w\) rules out selected seams, including equality. Its other hypotheses are now met: \(n\ge21\), at least three nontrivial components, at most eight lows and the actual factor-two chain, and exactly one bare edge. Since unit is rich, its multiplicity is \(n+1\). The same theorem supplies no pins, no hidden fan mates, actual path components, all original switch marks, and saturation at every jump. There are no occupied jumps because there are no cuts. Every jump therefore has either two marked unit legs and one selected ordinary side, or one marked unit leg and two selected ordinary sides. If any jump has two selected ordinary sides, [2640][bare] gives a rare third length in precisely this saturation, a contradiction. We are left with exactly two marked legs and one selected ordinary side at every jump.

## 2. Every longer path produces the actual public F1 chart

Assume a multiedge path has at least four vertices, and enter it through its preceding jump. Choose the half-period start at a different jump just before the preceding component, and use the endpoint exchange to make the first within-path step advance the first coordinate. The original lifted diameter cells [1964 §§1–3][word] read
\[
 (N,S_0),\quad (W,R),\quad (Z,R),\quad (Z,V),\ \ldots,
\]
where \(W,R,Z,V\) are the first four actual vertices of the long path in graph order, and \((N,S_0)\) is the terminal diameter of the preceding component. The two original coordinate ranges in the lift are disjoint, and each has the displayed order; reversing the polygon orientation gives the strictly convex cyclic order \(W,N,V,R,S_0,Z\) among these six vertices. Their four diameters are \(WR,RZ,ZV,NS_0\). The unit edges \(WS_0,NR\) are the two actual incoming legs; \(WV\) is the actual original switch of the two unlike consecutive advances. All remaining pairs among these actives are strictly below one: across these distinct components the mark classification allows only the two indicated legs, and within the four path vertices the other two pairs are two-step chords, neither diameters nor switch marks.

Use the actual selected ordinary double \(X\) at that jump. It is unit to \(W,N\) or to \(R,S_0\), exactly one of those options, and strictly below unit to the other four measured actives. Indeed the ordinary selected side is a two-tight junction, not a three-support site, as in the disk interpretation in [2604 §1][unit] and [2640 §1][bare]. A third component follows this path in the same half-period, since the start was before the preceding component and there are at least three components. A diameter of that third component has both its coordinates after the corresponding coordinates of these two blocks. In the strict reversed cyclic order, the first-row endpoint lies strictly in \(S_0\to Z\) and the second-row endpoint in \(N\to V\): along the unreversed order the first is after \(Z\) and before the second row, while the second is after \(V\) and before the first row at the wrap. Their distances to \(X\) are strictly below one since neither endpoint is either of its two supports.

These are exactly the two chart options and two strict gap conditions of [2629][f1], with the original \(n\ge21\), at most eight lows, factor-two and weak \(m\ge w\) hypotheses. Its theorem excludes the chart. Thus every multiedge component is \(P_3\).

## 3. The original ratio split and order range

We now have one \(K_2\), only \(P_3\)'s besides it, \(k\ge4\), and the no-cut/no-pin/no-seam full-mark all-\((2,1)\) saturation. These are all the original data, with no recomputation after removing any sites.

If \(\delta/m+m\le\sqrt3\), [2672][low] gives \(\mu(d)\le n\), including at equality and without a \(D+d>2\) premise. This also proves the explicit-palette variant with no upper population bound under the low ratio. Otherwise \(\delta/m+m>\sqrt3\). With \(n\le5k+1\), [2666][high] gives \(\mu(m)\le n\) in this same saturation. In the 21-site assertion the inequality holds for every \(k\ge4\). The diameter is distinct from each indicated rare length, contradicting the assumed failure in every branch.

No numerical search or new global #132 claim enters this synthesis. The finite certificates used by the local predecessor theorems remain their own dependencies; the reduction above checks their exact original hypotheses and does not extrapolate their conclusions.
[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[unit]: https://github.com/blakestone-x/math/blob/79800928ee8716c3f75046a90ed2e5a04a015760/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[f1]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Erdos-132-convex-lattice/eight-low-f1-three-component-2629/theorem.md
[bare]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[high]: https://github.com/blakestone-x/math/blob/261aaf38e81ae3a6af50acfc9a1440e5282c764f/Erdos-132-convex-lattice/short-saturated-high-ratio-minimum-2666/theorem.md
[low]: https://github.com/blakestone-x/math/blob/7bda4a2ebe292763bb625b18d3de2240b859cac0/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
