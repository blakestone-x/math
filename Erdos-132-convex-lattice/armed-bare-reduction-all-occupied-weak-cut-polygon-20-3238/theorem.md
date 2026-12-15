# An armed bare edge reduces the 20-site all-occupied weak cut polygon (3238)

Let \(S\) have \(n=25\) or \(26\) distinct planar sites, with second-largest distance one and diameter \(D>1\). A distance is rare if it occurs on at most \(n\) original unordered pairs. Put \(A\) for the diameter endpoints, \(C\) for endpoints of original unit pairs of diameter isolates (cuts), and \(H=A\cup C\) in strict original polygon order. Let \(m\) be the original minimum.

**Theorem.** Assume \(|H|=20\), at least three edge-bearing diameter components and one of retained order at least eight, every original jump occupied by a cut, and \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\). Retention suppresses only strictly intermediate original true fan leaves in the description. If there are not two distinct rare distances, some actual bare diameter edge has both bordering pairs of terminal cut arms present and both bordering extreme cuts have \(9/9\) open shores. Moreover all original active-active polygon sides have rank at most two. With genuine cyclic indices putting those extreme cuts at \(0\)--\(10\) and \(2\)--\(12\), and that bare diameter at \(1\)--\(11\), the chords \(2\)--\(10\) and \(0\)--\(12\) both have rank exactly nine. This is a necessary-condition theorem, not a closure of the remaining rank-two all-occupied branch.

## 1. A fully armed original bare component

Assume failure. [2199][2199] gives the original diameter forest, rare diameter and \(\delta<p\) with \(p=D^2-1,\ \delta=1-d^2\), where \(d\) is the third-largest distance. All other lengths are rich. [3200][3200] supplies exactly twelve original lengths, no selected seam and \(h+q\le8\) for the numbers of edge-bearing components and occupied jumps. Equality with a cut would require \(|H|=22\). Since all jumps are occupied, \(h=q=3\). Use increasing ranks \(\lambda_1=m,\lambda_2=\ell,\lambda_3=\tau,\ldots,\lambda_{10}=d,\lambda_{11}=1,\lambda_{12}=D\).

There are zero ordinary doubles outside \(C\): the original support listing [3202 §1][3202] allows them only from ordinary junctions if no seam is selected, and both supports of a proposed ordinary double cannot be strictly separated by the actual cut when both disjoint unit pairs would have to cross it. This listing uses no low-deficit bound. The original [1960][1960] unit ledger, as used for all-occupied cuts in [3231 §1][3231], gives
\[
 1\le \mu(1)-n=6-g-\beta-u-b-w-i\le3-\beta-u-b-w-i .
\]
Here \(g\ge q=3\) counts cut components, \(\beta\ge1\) multiedge diameter components, \(u\) omitted original leaves, \(b\) missing switches, \(w\) missing actual cut arms, and \(i\) pins. Thus \(\beta+u+b+w+i\le2\). If \(\beta=2\), the lone actual bare component has all its border arms present. If \(\beta=1\), there are two actual bare components and at most one missing arm; a missing arm has one active endpoint, belonging to only one component. At least one bare component again has all four arms at its two terminal cells. This choice concerns the actual single-edge component without any hidden replacement.

At this bare component take the original last–last cut to its left and first–first cut to its right in the cyclic advancing order, as in [3231 §2][3231]. These extreme cut edges exist also in a shared-cut graph, since otherwise two edges from the two extreme positions would invert the original coordinatewise cut order [1960 §1][1960]. Exactly one original active vertex on each shore belongs to the bare component, with no intermediate cut endpoint between its bounding extreme cut pairs. Write the cuts as \(0\)--\(k\) and \(2\)--\((k+2)\), with bare diameter \(1\)--\((k+1)\) and indices modulo 20. The chosen arms really are the slots adjoining these terminal pairs: on each incident jump the two arms at the bare end use the corresponding extreme pair of cut endpoints. By [2444 §1][2444], each cut has at most ten open vertices on either shore, so \(k\in\{9,10,11\}\).

## 2. A reciprocal bound using only the completed bare terminal charts

Let \(AB\) be the chosen bare diameter and \(U,V\) the actual extremes of either terminal cut; label so \(x=AU\), \(s=BV\) are its two near sides. Both are at most \(\lambda_4\). In fact, from either cut endpoint read its first eight successive positions into the shore of the near side. No vertex in that prefix can be its cut mate because every actual cut spans at least nine steps in either direction. The prefix strictly increases by [2444 §1][2444] (each far position has a real mate other than the endpoint from which distance is measured), and its final chord is at most one. Its initial chord consequently has rank at most four, and in particular is strictly below one.

For \(M=2+\sqrt3\), applying the literal rich-gap map of [1319][1319] twice gives \(\lambda_2^2\le M m^2\) and \(\lambda_3^2\le\max(M^2,4M-1)m^2=M^2m^2\). The next factor is strictly below two; hence \(\lambda_4<2Mm<(15/2)m\). This bounds the two near-side ratios by \(15/2\) without requiring reflection. As in [3207 §1][3207] there are five induced original diameters (edges 01, 34 and 67 of eight consecutive retained vertices of the long component, and one from each companion), so \(p/D^2\le\sin^2(\pi/10)<.1\).

The true arms at this terminal are \(UB=VA=UV=1\). Place \(U=(0,0)\), \(V=(1,0)\); the opposite-side positions of \(A,B\) are \((x^2/2,x\sqrt{1-x^2/4})\) and \((1-s^2/2,-s\sqrt{1-s^2/4})\), up to global reflection. Squaring yields
\[
 p=x^2s^2/2+2xs\sqrt{1-x^2/4}\sqrt{1-s^2/4}
 =2xs\cos(\arcsin(x/2)-\arcsin(s/2)).
\]
In particular \(\sqrt3 xs<p\le2xs\), since \(0<x,s<1\). Put \(r_x=(p+x^2)/(2Dx)\). If \(x\ge s\), then \(x\ge\sqrt{p/2}\), so convexity of \(r_x\) on \([\sqrt{p/2},1]\) bounds it by the larger of \((3/2)\sqrt{p/(2D^2)}\) and \(D/2\), both strictly below \(1/\sqrt2\) since \(p/D^2<.1\) and \(D^2<10/9\). If \(s>x\), take \(t=s/x<15/2\). Then
\[
 r_x\le (s+x/2)/D
 <(\sqrt t+1/(2\sqrt t))/\sqrt{10\sqrt3}<1/\sqrt2 .
\]
The last bound follows because \(t+1+1/(4t)\) increases for \(t\ge1\) and its value at \(15/2\) is \(128/15\), with \(256^2<3\cdot150^2\). The argument is symmetric in the two sides and applies to both fully armed terminals.

Choose either cross-cut chord across the bare: its endpoints come from different bordering cuts and lie on the same strict side of the bare diameter, and each has a true arm to the opposite active end. Label them \(U',X'\) so \(U'B=X'A=1\), \(AU'=x'\), \(BX'=y'\). Squaring in the bare diameter frame gives the same-side reciprocal identity of [3216 §2][3216]:
\[
 |U'X'|^2=1-p-2x'y'\bigl(\sqrt{1-r_{x'}^2}\sqrt{1-r_{y'}^2}-r_{x'}r_{y'}\bigr)<1-p<d^2 .
\]
The parenthesis is positive because both \(r\)'s are below \(1/\sqrt2\). No rank restriction above four, tier of marked switches, reflection, or vacant jump is used.

## 3. The asymmetric span nine and the two balanced span eights

If the chosen cuts have asymmetric shores, swap shores to take \(k=9\). Then the actual chord \(0\)--\(11\) is a reciprocal chord of §2 using the true arms \(0\)--\(10\) and \(11\)--\(1\). The original interval \(11,\ldots,19,0\) spans nine in the closed long arc of cut \(0\)--\(9\). It contains no cut mate of 0: the only possible one in this interval is 11, but \(0\)--\(11<d\) by §2. Hence strict original nesting applies also at 0, and the chord has rank at least nine.

In general, if a span-\(k\) interval with this strict nesting has rank exactly \(k\), every subinterval has rank equal to its span (use the lower rank bound from nested steps and extend the subinterval to the full interval). For \(k=8\) or 9 this implies that the \(k+1\) real sites have equal sides \(m\) and equal two-step chords \(\ell\). Strict convex order and equality of these successive triangles give a circular chain with constant half-step \(\alpha>0\) and \(k\alpha<\pi\). Strict nesting implies \(\sin(k\alpha)>\sin((k-1)\alpha)\), hence \(\alpha<\pi/(2k-1)\). Consequently \(\ell/m=2\cos\alpha>\sqrt{2+\sqrt3}\), contradicting [1319][1319]. This is the original circular-chain argument of [3231 §1][3231], here applied only to an actual strict interval. Thus in the asymmetric placement rank at least ten is required, contradicting \(0\)--\(11<d\).

It follows that \(k=10\) for the selected bare component. The actual chords \(2\)--\(10\) and \(0\)--\(12\) are reciprocal by their four true arms and each is strictly below \(d\). The intervals \(2,\ldots,10\) and \(12,\ldots,19,0\) each span eight within a different closed arc of \(0\)--\(10\). Neither contains any cut mate of its sole cut endpoint: the possible mates of 10 are \(19,0,1\), and the possible mates of 0 are \(9,10,11\). Therefore strict nesting applies to both. Each has rank at least eight, cannot have rank eight by the circular comparison above, and has rank at most nine because it is strictly below \(d\). Both have rank nine.

Every original active-active side lies within one of these two actual intervals: the four complementary boundary sides in the original cyclic list join the bare active vertices 1 or 11 to neighboring cut endpoints. If an active-active side in either interval had rank at least three, its seven strict extensions to the full span eight would produce rank at least ten. Thus all have rank at most two. No assertion is made about the sizes of other genuine cut arcs. \(\square\)

**Reproduction.** Run sha256sum -c 3238.sha256 and python3 -IB verify.py | diff -u replay.txt -. The verifier checks the rational and cyclic bounds used in the analytic proof.

[1319]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2444]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3207]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[3216]: https://github.com/blakestone-x/math/blob/ba74a22b54ac2f8888ba90398bc1c0b2440ab494/Erdos-132-convex-lattice/third-smallest-side-matching-cut-polygon-21-orders25-and26-3216/theorem.md
[3231]: https://github.com/blakestone-x/math/blob/8d669df46b5d84f3a71a15b8da3473bb885f6802/Erdos-132-convex-lattice/all-occupied-weak-cut-polygon-21-orders25-and26-3231/theorem.md
