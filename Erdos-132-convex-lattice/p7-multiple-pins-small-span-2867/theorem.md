# Seven retained vertices and multiple pins at strict small span (2867)

On 21 distinct planar sites normalize the largest two realized distances to \(D>1\) and one. A positive distance that occurs on at most 21 unordered pairs is **rare**. Write \(m\) for the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A pin is a diameter-isolate without a unit neighbor, and a cut is an actual unit pair of diameter-isolates. Retained diameter paths suppress only strictly intermediate original diameter mates; these are original true leaves. A selected seam is a diameter-isolate at unit distance from two original extreme mates of one pivot, and its span is the distance between those mates.

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, exactly one a nonstar, and that nonstar retains exactly seven vertices. Suppose at least two pins and an actual selected seam of span \(x\) with \(x^2<D(D-1)\). Then there are two distinct rare distances.

Cut occupancy is arbitrary. The exterior star may consist of one edge. Equality of the span threshold, larger spans, other retained orders, and unrestricted order 21 are outside the claim.

## 1. The original unit and defect counts

Assume failure. From [2795][seams], [2803][span] and the original scale calculation (which is independent of the pin hypothesis) in [2812, §1][scale], the original diameter graph is a forest, there are ten actual ranks, every original nondiameter rank is rich, \(16/15<D<7/6\), and
\[
  1/13<m<w<x,\qquad
  m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
The only actual realized rank at most \(w\) is \(m\). All selected seams have common span \(x\). Call the seven retained home actives \(P_0,\ldots,P_6\), with pivot indices \(1,\ldots,5\). The retained edges and turns are original, with the turn between the original extreme diameters at each pivot. For two adjacent pivots, their full extreme spans \(a,b\) satisfy \(ab\ge D\sigma\) by Ptolemy on their actual retained three-edge diameter path: the outer diameters cross, and its end chord is at most one since a fourth diameter would close a cycle. Thus selected pivots are independent even when a retained pivot had an omitted leaf.

Let \(s=0\) for an external single edge and \(s=1\) for a multiedge star, so \(\beta=1+s\) is the multiedge component count. Write \(j_s\) for the total actual selected internal seams, \(u\) for the omitted true leaves in both components, \(i\) for the pins, and \(L_0\) for the missing actual switch marks. There are at most \(3+s\) selected pivots: at most three in the five home positions, at most \(s\) outside. The exact original unit ledger of [2788, §1][ledger] is applicable independently of its minimum-equality theorem. In its notation it says
\[
 N-21=j_s+(J-M)+r-K_0-\beta-u-i-L_0-(g-r),
\]
where \(N=\mu(1)\ge22\), \(r\) counts occupied jumps, \(J-M\) is the net of vacant-jump doubles and missing legs, \(K_0\) is the number of missing occupied arms, and \(g\ge r\) counts nontrivial cut components. The local eight-low argument in that same §1 gives \(J-M\le2-r\). Thus
\[
                   i+u+L_0\le j_s-s\le3.
\]
This is the original two-jump ledger, without discarding a cut or replacing any isolate. There are at least \(j_s-s\ge2\) actually selected home pivots. If \(u\) or \(L_0\) is one, then \(i=2,\ j_s=3+s,\ u+L_0=1\), and the three actual home selections must be \(1,3,5\). In all cases there is at most one of the two defects; outside cut occupations independently remain arbitrary.

## 2. Actual unit switches and the four boards

Every turn in the home word is in \((0,\pi/3)\), including a full retained fan turn: its mate span and an exterior diameter are opposite sides in their strict quadrilateral (the diameter crosses its two spokes), whose cross-component diagonals are at most one. The span is therefore less than \(2-D<D\). In the angularly lifted half-turn [1964, §§1,3][word] the marked switch between two unlike single steps has the unused fourth cell of the three actual diameter cells. When neither bordering fan has a suppressed intermediate spoke at that transition, the candidates are the three-edge end chords of the home retained path. For the actual turn angles \(A,B\) at such an adjacent pair of steps respectively, set \(a=2D\sin(A/2)\), \(b=2D\sin(B/2)\). Expanding their alternating original three-edge sum shows
\[
  \text{marked end chord}=1
     \quad\Longleftrightarrow\quad
  D^2-1=2ab\cos((A+B)/2).
\]
This identity applies to any such original three-edge path, not only one with all four endpoints retained. For fixed \(A\) the equation is
\[
 \sin(B+A/2)=\sin(A/2)+\frac{D^2-1}{2Da}.
\]
It uniquely determines \(B\) on the actual domain, since \(0<B+A/2<\pi/2\), and the original equation is symmetric in \(A,B\).

Let \(\alpha=2\arcsin(x/(2D))\). Its uniquely determined companion is denoted \(v\), with span \(L=2D\sin(v/2)\). In every board below a full \(\alpha,v\) consecutive pair occurs. The original Ptolemy product gives \(xL\ge D\sigma>x^2\), so \(L>x\) and \(v>\alpha\).

* **No omitted home leaf, all home switches marked.** The full five-turn word alternates the two companions. All actual selections therefore share one parity; opposite parities would make both angles equal to \(\alpha\), contrary to the strict span. An actual pair of selected positions is, up to reversal, \(1,3\), \(1,5\), or \(2,4\). Other actual selected sites can be dropped only from the measured anchors, not from the original ledger.
* **No omitted home leaf, one missing home switch.** We have the three actual selected odd positions \(1,3,5\). For each of the even pivots, of its two adjacent three-edge switches at least one is marked. Thus its angle is \(v\), and the actual shape is again the alternating odd-selection board. A sole missing switch outside the home component leaves the first case unchanged. An omitted leaf in the exterior star also leaves the home marks unchanged.
* **One omitted home leaf.** Then all original switches are marked and \(1,3,5\) are selected. If \(H\) is the omitted true leaf at pivot \(j\), its original diameter spoke lies between the two retained extremes. Its fan is the two same-symbol steps through the original cell of \(H\). There is no switch at their meeting. If \(1<j<5\), the different-pivot step immediately before this pair uses the original three consecutive cells consisting of the outside spoke, first extreme, and \(H\)'s spoke; the different-pivot step immediately after uses \(H\)'s spoke, second extreme, and the other outside spoke. The two marks are thus actual altered three-edge end chords. At \(j=1\) or \(5\) only the one home-side transition is needed and has the same local description. The turn from the bordering pivot is unchanged; the part at \(j\) is the strictly positive part of its split turn nearest that transition. All other home switches are unaffected.

If this omitted home pivot is odd, an adjacent even pivot has another odd neighbor whose fan is unchanged: choose pivot \(2\) if \(j=1\), either even if \(j=3\), and pivot \(4\) if \(j=5\). The unaffected mark there makes its turn \(v\). The mark toward the split pivot then makes the corresponding strict part at \(j\) equal \(\alpha\) by uniqueness, impossible because the whole selected turn at \(j\) is \(\alpha\) and the other part is positive. Hence \(j\) is even, by reversal \(j=2\). Both original marked transitions toward selected pivots \(1,3\) make their respective split portions equal \(v\). The full turn at \(2\) is \(2v\); the turn at \(4\) is still \(v\). The omitted original leaf then faces exactly halfway between its two original extreme spokes in that fan. This is the fourth board, with all three actual selected sites measured.

No possibility has been dropped by requiring a unit at a virtual retained corner: in the last board both used marks are the actual original corners involving \(H\).

## 3. Two-coordinate rank contractor

Use \(D,x\) only. Put \(a=x/(2D)\), \(c=\sqrt{1-a^2}\), \(V=a+(D^2-1)/(2Dx)\), \(W=\sqrt{1-V^2}\). The physical inverse-sine branch is selected by \(0<v+\alpha/2<\pi/2\), and
\[
 L=2D\sqrt{(1-Wc-Va)/2}.
\]
Directions of the two lifted diameters around \(P_3=0\) have angles minus/plus half of the actual pivot-\(3\) angle. Obtain the other bearings in their original order by addition or subtraction of \(\alpha,v\), or \(2v\) at the one affected pivot. Traversal of the retained path alternates the signs of these lifted vectors. In the even-omission board, use the original radius-\(D\) midpoint ray of that fan for the omitted leaf. At each selected pivot the original isolate is at displacement \(m\) toward the bisector of the rays to its two extreme mates. Those directions are the half-\(\alpha\) vectors from the preceding lifted direction with the same sign as the corresponding traversal. All anchored points are actual and distinct.

An exterior original diameter exists. It crosses the two original spokes about \(P_3\), so its lifted bearing toward its upper endpoint lies strictly between the last home direction and the half-period reverse of the first home direction, with a margin at least \(2\psi\) at each end, \(\psi=\arccos(1/D)\), by the exchanged-head bound of [2812, §1][scale]. This holds at either occupancy. The verifier only uses the necessary order of the two endpoint cosines on their actual interval inside \((0,\pi)\); it does not place an exterior endpoint, charge a marked cut, or import a cut-dependent cap.

The measured list skips known diameter edges (including the extra original one in the omission board) and known seam unit and minimum contacts, retaining representatives \(D,1,m\). All other measured lengths are at most one: between actives any additional diameter would close a cycle, and seam sites are original isolates. Apart from the named incidences, all pairs involving a measured active exceed \(w\). An active–active short pair would have to comprise two true leaves with the same original mate by [2787][siblings]; here the two endpoint leaves have different mates, and the potential extra leaf is the only true leaf of its pivot. A short mixed pair would have to be \(m\), and by [2797][mixed] both actual seam supports would then belong to the other active's original fan, making a diameter four-cycle unless this were its named pivot. Seam-to-seam distances retain only the original lower bound \(m\). The tester encloses all these bounds weakly.

A greedy disjoint family of closed squared-length enclosures gives a lower bound on the number of distinct actual ranks. As a second bound, use the interval hull of \(x^2,L^2\) with weight two, using their actual strict distinction proved above, and count exclusively intervals disjoint from that whole hull and each other. All calculations on \(D\in[16/15,7/6]\), \(x\in[3/40,9/20]\) use directed integer endpoints on the \(2^{-24}\) grid, exact corrections of division and square-root seeds, and BigInt fallback. The middle-coordinate cap follows from \(x^2<D(D-1)<7/36\). Child boxes share their entire partition boundary; any depth or precision exhaustion would give an open leaf. A contradiction in all four boards excludes the hypothetical original set.

Reproduce with stdlib Node 20 or later:
~~~sh
for c in bare13 bare15 bare24 omitted2; do
  env -u NODE_OPTIONS -u NODE_PATH node verify.js "$c" || exit
done | diff -u replay.txt -
~~~
The four exact replay counts are 3,393; 4,001; 2,689; and 347 nodes, with zero open in all four. The packet asserts no larger span, other retained size, or absent actual selection.

## Exact antecedents

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
