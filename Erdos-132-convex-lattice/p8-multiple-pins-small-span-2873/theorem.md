# A retained P8, multiple pins and strict small span at order 21 (2873)

On 21 distinct planar sites call a realized positive distance **rare** if it occurs on at most 21 unordered pairs. Normalize the two greatest lengths to \(D>1\) and one; set \(\sigma=D-1\), \(m=\min |XY|\) over distinct sites, and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A pin is a diameter-isolate without a unit neighbor. A cut is an actual unit pair of diameter-isolates; its occupancy is measured at the ordinary paired gaps of the original rolling word [1960][cut]. Suppress only original strictly intermediate true leaf mates in each fan, retaining the original extreme-mate paths. A selected seam is an actual isolate unit from two original extreme diameter mates of a pivot, and its span is the distance between those mates.

**Theorem.** Suppose the original diameter graph has two components containing edges, exactly one a nonstar, and the nonstar retains eight vertices. If there are at least two pins and an actual selected seam of span \(x\) with \(x^2<D(D-1)\), then there are two distinct rare distances.

Cut occupancy does not enter the proof. In the order-21 failure branch, the published angular ceiling [2870][ceiling] also makes a retained P8 possible only at a sole nonstar with no cuts. In particular that ceiling allows dropping the explicit sole-nonstar assumption from the theorem once the same selected-span and pin conditions hold. Equality of the span threshold, larger spans and other branches are not claimed here.

## 1. Original unit ledger and literal defects

Assume failure. The original forest, ten realized ranks and common selected displacement are [2795][seams] and [2803][span]. From the original scale of [2812, §1][scale], independent of its pin-free hypothesis,
\[
16/15<D<7/6,\qquad
1/13<m<w<x<1,\qquad
m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
The only actual length at most \(w\) is \(m\), and every original nondiameter rank is rich.

Write \(P_0,\ldots,P_7\) for the home nonstar's retained path and \(1,\ldots,6\) for its internal pivots. Two adjacent selected pivots would have extreme span product \(x^2<D\sigma\), impossible: in their original three-edge retained diameter path the outer edges cross, and Ptolemy gives product at least \(D(D-1)\) because the opposite end chord is at most one in the forest. Thus the selected home pivots form an independent set of size \(j_H\le3\). Let \(s=1\) if the exterior star is multiedge and zero otherwise; at most \(s\) original selections are exterior, and the multiedge component count is \(1+s\).

In the exact original ledger of [2788, §1][ledger] use \(u\) for the number of omitted true leaves, \(L_0\) for missing original switch marks, \(i\) for the pins, \(j_s\) for all selected internal seams, \(J-M\) for the net at vacant jumps, \(r\) for occupied jumps, \(K_0\) for missing occupied arms, and \(g\) for nontrivial cut components. Then
\[
 N-21=j_s+J-M+r-K_0-(1+s)-u-i-L_0-(g-r),
 \qquad N=\mu(1)\ge22 .
\]
The local eight-low obstruction used in that section gives \(J-M\le2-r\), not predicated on the equality-minimum statement of the paper. With \(g\ge r,\ K_0\ge0,\ j_s\le j_H+s\), it follows that
\[
                  2\le i\le i+u+L_0\le j_H\le3.
\]
Hence at least two genuine home selections exist. The home path has one of three mutually exhaustive data types: no defect in its fans or switches; one missing original switch with all home fan mates retained; or one true omitted home leaf with all original switches marked. A defect in the other component or at an ordinary jump does not add a home-defect type. Each home-defect case has exactly three selected home pivots, and never both varieties of defect. No deletion of any site is made to obtain the unit inequality.

## 2. Original atomic turns and the complete roster

Each retained full fan angle lies in \((0,\pi/3)\): its span and an exterior diameter are opposite in a strict quadrilateral with both cross-component diagonals at most one, so that span is less than \(2-D<D\). An original **atomic angle** in a fan is the angle between successive original spokes. Without an omitted leaf each home full angle is atomic; at the single possible omission the full angle is the sum of two positive atoms. At their meeting the two consecutive rolling steps are of the same type, not a switch. At a boundary between successive retained pivots the original unlike-step switch, when marked, uses the last original atom of the preceding fan and the first original atom of the next fan. This is because its three original cells meet at the shared extreme diameter, with the neighboring actual spokes in the two adjacent fans [1964, §§1,3][word]. If a fan is split, the original mark on either side uses the closest actual spoke, so its end chord meets the real omitted leaf on that side, rather than the unused retained end chord.

Let \(\alpha=2\arcsin(x/(2D))\). For a marked switch at consecutive actual angles \(A,B\), write \(a=2D\sin(A/2)\), \(b=2D\sin(B/2)\). The three original diameter vectors have alternating signs. Expanding the squared end length gives
\[
 D^2-1=2ab\cos((A+B)/2)
       \quad\Longleftrightarrow\quad
 \sin(B+A/2)=\sin(A/2)+(D^2-1)/(2Da).
\]
Since \(0<B+A/2<\pi/2\) and the first equation is symmetric, either actual angle uniquely determines the other. Thus any consecutive block of marked switches containing a selected unsplit angle \(\alpha\) alternates \(\alpha,v\), where \(v\) is the unique companion. These two angles cannot be equal: any linking original marked triple with extreme span \(x\) at one pivot and companion span \(L=2D\sin(v/2)\) at the other gives \(xL\ge D\sigma>x^2\) by actual crossing-edge Ptolemy. This applies equally when one span uses an original intermediate mate. Hence \(L>x\) and \(v>\alpha\) wherever such a companion occurs.

The following exact enumeration uses only positive angles, actual marks and the original independent selection constraint:

1. Take any independent set of size at least two among \(1,\ldots,6\). For size two include no home defect; for size three also allow a missing boundary \(b=1,\ldots,5\) (the switch between pivot \(b\) and \(b+1\)) or one hidden leaf \(h=1,\ldots,6\) (splitting that fan). This is 14 selection sets and 58 literal input rows.
2. A selected split pivot is impossible. All home marks then hold, so removal of the adjacency between its two atoms leaves precisely two complete marked blocks. At least one contains another, unsplit selected pivot. Its bordering atom in the selected split fan therefore equals \(\alpha\) or \(v>\alpha\), whereas it is a strict part of the entire selected angle \(\alpha\). This rules out 12 rows.
3. Split the linear list of atomic angles into marked blocks at any unmarked boundary and also between two atoms belonging to the same pivot. Mark a block's anchors wherever there are selected unsplit angles. Opposite anchor parities in a block are impossible, accounting for 12 further rows. Otherwise propagate the exact alternating pair through each anchored block. Unanchored blocks remain undetermined.
4. In 22 of the remaining rows a contiguous seven-vertex window has an alternating five-turn word of actual full angles and at least two actual selected pivots. After reflecting the window their selected pair is one of \(1,3\), \(1,5\), \(2,4\), with indices local to its own seven vertices. These rows are certified **directly** by the three local subatlas runs below, not by applying a global retained-order-seven theorem to a smaller set. A free boundary atom, where present, is outside that chosen window.
5. The other 12 inputs have all atoms fixed. Path reversal maps \(j\mapsto7-j\) and reverses the order of portions within a split fan; it gives the following six rows. The letters A and V denote \(\alpha,v\). In a doubled token its first letter is the first original portion encountered when reading the lifted path from \(P_0\).

| Case | Actual home selections | Missing \(b\) | Hidden \(h\) | Six full-turn tokens |
|---|---|---:|---:|---|
| 0 | \(1,3,5\) | 0 | 2 | A VV A V A V |
| 1 | \(1,3,5\) | 0 | 4 | A V A VV A V |
| 2 | \(1,3,6\) | 0 | 4 | A V A VA V A |
| 3 | \(1,3,6\) | 0 | 5 | A V A V AV A |
| 4 | \(1,3,6\) | 3 | 0 | A V A A V A |
| 5 | \(1,3,6\) | 4 | 0 | A V A V V A |

An exact finite roster reconstruction in `roster.py` implements these decisions by original atoms and selected-pivot incidence only. The tabulated absence of a free atom in the six remaining charts is checked there, not assumed from a real-valued search.

## 3. Actual measured-site rank certificates

Both kinds of board use \(D,x\) alone. With \(a=x/(2D)\), \(c=\sqrt{1-a^2}\), \(V=a+(D^2-1)/(2Dx)\), \(W=\sqrt{1-V^2}\), the physical branch \(0<v+\alpha/2<\pi/2\) gives
\[
                        L=2D\sqrt{(1-Wc-Va)/2}.
\]
There is an actual companion chord in every used board, including the boards where such a chord is between an extreme and an omitted original leaf. Near the center \(P_3=0\), take the two lifted diameter bearings to be minus/plus half the actual full angle at that pivot. Recover each remaining bearing by its ordered additions or subtractions of the prescribed atoms. The actual consecutive path vectors alternate signs. At an omitted fan, the first atom determines its real original extra spoke on the radius-\(D\) circle. At a selected unsplit pivot use the actual inward radial displacement \(m\) toward the bisector of its two original extreme spokes. This gives precisely the named original seam sites. No fictitious unit chord or new active site is created.

For a local seven-vertex window, its physical marked geometry is identical after reindexing its seven home actives. Their directions are a subinterval of the same original home direction block. For either size, an actual exterior diameter is present and crosses both central spokes, so the upper-oriented exterior direction is after the last measured home bearing by at least \(2\psi\), and before the reversed first measured home bearing by at least \(2\psi\), \(\psi=\arccos(1/D)\). This is the original exchanged-head budget [2812, §1][scale] at the true component gaps; any unmeasured portion of a home block can only increase these angular separations. The tester uses only the necessary ordering of the two endpoint cosines on their actual interval in \((0,\pi)\). There is no numerical cut test, no assumed position of that exterior pair, and no refitting a reduced palette.

Record representatives \(D,1,m\) and skip named occurrences of them: original diameter edges, and each chosen seam's actual supports and matching pivot. All other measured lengths are at most one; a further original diameter between path vertices would close a cycle. By [2787][siblings], a measured active–active length at most \(w\) must be a true sibling pair. The measured path itself contains no such pair, since at most its two original endpoints can be true leaves and their original graph distance is greater than two. In a six-role omission board the extra true leaf is the only one at its fan (none of the listed split pivots is terminal internal). The code conservatively allows the extra leaf to have a short true sibling only in the unused terminal-fan shapes. By [2797][mixed] the only possible short mixed contacts are the named minima, since applying the matching to another active would require that active to share both original seam supports as diameter mates with its matched pivot, giving a four-cycle. Distances between seam isolates use only the original lower bound \(m\). These original arguments remain valid inside any seven-window, regardless of other unmeasured original sites and marks.

The exact test counts pairwise strictly disjoint squared-length intervals. Its second count gives the shared enclosure hull of \(x^2,L^2\) weight two because these actual original ranks differ, and allows only other intervals disjoint from that whole hull and from one another. Every rejection therefore certifies inadmissible metric or angle constraints, or more than ten genuine realized labels. The verifier works on \([16/15,7/6]\times[3/40,9/20]\), using \(x>w>1/13\) and \(x^2<D(D-1)<7/36\). Its \(2^{-24}\)-grid enclosures use exact safe integer and fallback BigInt products, and directed division and square-root corrections. Both children retain their common subdivision boundary. Width or depth exhaustion gives an open leaf. None occurs in the three local windows or six full-path boards.

Reproduce:
~~~sh
python3 -IB roster.py | diff -u roster.replay.txt -
for c in win13 win15 win24 0 1 2 3 4 5; do
  env -u NODE_OPTIONS -u NODE_PATH node verify.js "$c" || exit
done | diff -u replay.txt -
~~~
This excludes the stated original P8 branch; it does not invoke a publication or completeness of an adjacent retained-order conjecture.

## Exact antecedents

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[ceiling]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
