# Both nonstars: strict small span and multiple pins without cuts (2880)

On 21 distinct planar sites normalize the two greatest realized lengths to \(D>1\) and one and call a realized positive length rare if it occurs on at most 21 unordered pairs. Let \(m\) be the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A pin is a diameter-isolate with no unit partner and a cut is an actual unit pair of diameter-isolates. Use original ordinary jumps [1960][cut] and retain the two original extreme diameter mates at each fan, suppressing only its strictly intermediate true leaves. A selected seam is a diameter-isolate unit from two original extreme diameter mates of a pivot; its span is the distance between those two mates.

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, neither a star. Suppose there are no cuts, at least two pins, and a selected seam of span \(x\) with \(x^2<D(D-1)\). Then there are two distinct rare distances.

This packet treats the original no-cut sector at strict small span only. It does not assert an all-span result, a theorem for one pin, or a conclusion for unrestricted order 21.

## 1. Four original retained types and the vacancy ledger

Assume failure. Use [2795][seams], [2803][span] and the original scale in [2812, §1][scale] to get the original forest, exactly ten actual distances, every nondiameter rank rich, and \(D<7/6,\ 1/13<m<w<x<1\). All actual selected seams have span \(x\) and displacement
\[
                       m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},
\]
and \(m\) is the only actual realized rank at most \(w\). The published retained-order ceiling [2870][ceiling] gives \(D>106731/100000\) and the unordered retained types \((4,4),(4,5),(4,6),(5,5)\) in this no-cut, two-nonstar branch.

Let \(j_s\) count actual selected internal seams, \(u\) the omitted true leaves, \(i\) the pins, and \(L_0\) the missing original switch marks. For a vacancy let its contribution be the number of actual noncut ordinary double junctions minus its missing crossed active legs. Write \(J-M\) for the sum over the two vacancies. The original no-cut unit ledger of [2788, §1][ledger] is
\[
                   N-21=j_s+J-M-2-u-i-L_0,\qquad N=\mu(1)\ge22 .
\]
Each vacancy contributes at most one by the local eight-low chart invoked there, which uses no global equality-minimum assumption. Thus \(i+u+L_0+1\le j_s\). Two adjacent retained pivots cannot both be selected: the product of their original extreme spans is at least \(D(D-1)\) by crossing-edge Ptolemy on their original retained three-edge path, since its end chord is at most one in the forest. Hence retained orders \(4,5,6\) permit at most \(1,2,2\) selected pivots, respectively. A positive-net vacancy has either one junction and two crossed units or two junctions and one crossed unit; in particular at either of its facing diameters it has a real crossed active unit leg to the other facing edge.

* \((4,4)\) permits at most two selected pivots altogether, whereas \(i\ge2\) needs at least three. 
* For \((4,5)\) and \((4,6)\), exactly three selections are forced, with \(i=2,u=L_0=0\), and **both original vacancies are positive**. There is one selected pivot in the retained P4 and two in the other bare path. Thus all its original three-edge switch chords are unit. In type \((4,6)\) the bare home P6 is in the precise **local atlas** of [2862, §§2–3][six]: all three home switches are actual unit, the two equal selected spans at strict threshold must be at the same pivot parity by the unit-switch involution, so reversal places them at \(1,3\); at a positive vacancy there is an actual exterior facing diameter and crossed active unit from one of its endpoints to a home facing endpoint. The contractor in those sections uses only that exterior diameter and crossed unit, not the other component being a star. It applies here without importing that packet's original sole-nonstar theorem or its unit ledger.
* For \((5,5)\), there are three or four selections, so choose a **home** P5 with both terminal internal pivots selected (its only independent pair). If the exterior P5 has only one seam, there are three selections and the ledger forces \(i=2,u=L_0=0\) with **both original vacancies positive**. If each P5 selects both terminal internal pivots, the ledger allows at most one of \(u,L_0\) to be positive, each at most one. Even without deciding these defects, \(J-M\ge3+i+u+L_0-j_s\ge1\), so at least one true positive vacancy exists.

## 2. The sole optional original defect for \((5,5)\)

At any of the home or exterior turns let \(A,B\) be adjacent original angles entering a switch, possibly actual portions on opposite sides of a hidden fan. Like their full parent angles they are in \((0,\pi/3)\): any original extreme mate span is less than \(2-D\) by the strict quadrilateral comparison with an exterior diameter crossing the two spokes. If the switch chord is unit, alternating its three actual oriented diameter vectors gives
\[
 D^2-1=2ab\cos((A+B)/2),\qquad
 a=2D\sin(A/2),\quad b=2D\sin(B/2).
\]
For fixed \(A\), the equivalent equation
\[
          \sin(B+A/2)=\sin(A/2)+(D^2-1)/(2Da)
\]
determines \(B\) uniquely on the physical domain \(B+A/2<\pi/2\); interchange \(A,B\) for the other direction. Denote the selected full angle by \(\alpha=2\arcsin(x/(2D))\), its marked companion by \(v\), and the companion span by \(L=2D\sin(v/2)\). In any actual triple using \(\alpha,v\), crossing-edge Ptolemy gives \(xL\ge D\sigma>x^2\), hence \(v>\alpha\).

If \(u=1\) and both P5s have both terminal seams selected, the one omitted leaf splits a turn in one home fan into two strictly positive original portions. Every original switch is then marked. The boundary between two successive pivot fans compares the last real spoke-step of the preceding fan and the first real spoke-step of the next fan in the word [1964][word]. Thus at a split pivot it uses the actual nearer portion; the internal meeting of its same-fan portions is not itself a switch.

If a terminal (selected) pivot is split, the opposite marked transition makes the middle pivot turn \(v\), since the other terminal pivot has unsplit angle \(\alpha\). Its marked transition next to the split selected pivot now forces the corresponding proper portion to equal \(\alpha\), impossible because the entire selected angle is \(\alpha\). If the middle pivot is split, its two actual marks with the terminal \(\alpha\) pivots give two portions each \(v\). The two P5 components together then have internal turn cost \(4\alpha+3v\), with \(\alpha v\ge1-1/D\) by the same actual Ptolemy bound and angle dominating chord divided by \(D\). By AM–GM and the two genuine ordinary gaps [2870, §1][ceiling], their total cost exceeds
\[
            2\sqrt{12(1-1/D)}+4\arccos(1/D)>\sqrt3+\sqrt2>22/7>\pi,
\]
contradicting the rolling half-turn. The strict concrete bounds follow already from \(D>16/15\): \(\sqrt{1-1/D}>1/4\) and \(\arccos(1/D)>\sqrt2/4\) from \(\cos z>1-z^2/2\) at the positive angle. Thus \(u=0\).

If instead one original switch is missing, each middle P5 pivot still has at least one of its two marked comparisons to the two actual terminal \(\alpha\) pivots, so its companion \(v\) is unchanged and the unmarked three-step length is identically unit by symmetry of the switch expression. It suffices that the resulting home and exterior shapes are \(\alpha,v,\alpha\); no fictitious contact is used to choose the reference vacancy. By the original vacancy inequality the case with two seams on each P5 has at least one genuine positive vacancy, irrespective of whether both are positive.

## 3. Choosing a real reference vacancy and reconstructing both orientations

The primary retained bare P5 has both terminal seams selected and turn word \(\alpha,v,\alpha\). In the chart the exterior type is one of these four, read **from the actual exterior facing edge at the chosen vacancy** toward the rest of the exterior path:

| Case | Exterior turns | Seams used | Why the reference vacancy exists |
|---|---|---|---|
| a | \(\alpha,v\) | first terminal pivot | The P4 has one seam, and **both** vacancies are positive. Choose the one incident to the selected-terminal end. |
| c | \(\alpha,v,\alpha\) | both terminal pivots | At least one vacancy is positive; either end gives the same turn word and the same two selected roles. |
| d | \(v,\alpha,v\) | middle pivot | In this one-seam P5 case both vacancies are positive; either end works. |
| e | \(\alpha,v,\alpha\) | first terminal pivot only | In this one-seam P5 case **both** vacancies are positive; choose the one incident to the actually selected terminal end. |

Each endpoint-facing edge is one of the two actual extremes of that component block in the original rolling order, so choosing the end means choosing exactly one of the two original jumps. The table does not choose from a vacancy in a smaller set or treat an unselected equal-span pivot as actually carrying a seam. In every row select a genuine crossed unit \(KT=1\) at the reference vacancy, with \(K\) one of the home facing endpoints and \(T\) one of the exterior facing endpoints. Let \(Q\) be the opposite actual endpoint, \(TQ=D\). The chart needs no particular ordinary double site, only this original crossed unit. In particular, for rows a and e it would not be justified to omit the opposite end role without the displayed two-positive-vacancy condition.

For the primary P5 choose \(P_2=0\) and the four lifted oriented diameter bearings \(-\alpha-v/2,-v/2,v/2,\alpha+v/2\). Let
\[
 a=x/(2D),\quad c=\sqrt{1-a^2},\quad V=a+(D^2-1)/(2Dx),\quad W=\sqrt{1-V^2},
 \quad L=2D\sqrt{(1-Wc-Va)/2}.
\]
The physical inverse-sine branch is the one above, \(0<v+\alpha/2<\pi/2\). With \(b=L/(2D),d=\sqrt{1-b^2},s_0=ad+cb,c_0=cd-ab\), the five actual home points and two selected seams are
\[
\begin{array}{lll}
 P_0=(xs_0,xc_0), &P_1=(Dd,-L/2), &P_2=0,\\
 P_3=(Dd,L/2), &P_4=(xs_0,-xc_0),\\
 Y=(Dd-mc_0,-L/2+ms_0), &Z=(Dd-mc_0,L/2-ms_0).
\end{array}
\]
This is the alternating signed diameter walk and the inward shortest selected displacement along the actual two-spoke bisectors. The allowed \(K\)'s are \(P_0,P_1,P_3,P_4\), and do not depend on which side the other unit candidate lies.

Let \(u_0=\alpha+v/2\), \(\psi=\arccos(1/D)\), and let \(\Phi\) be the sum of the exterior turn row. The exterior block has conservative angular endpoints \(u_0+2\psi\) and \(\pi-u_0-2\psi\) by the original exchanged-head bounds. Each of its lifted diameter vectors points toward its upper endpoint, since it crosses both original home spokes \(P_2P_1,P_2P_3\) properly, and the lifted interval is inside \((0,\pi)\). Call the bearing of its reference facing diameter \(\theta\). If \(K\) is in the first home edge, the vacancy is immediately before that edge's reverse at wrap, so the facing exterior diameter is the last in the exterior block and
\[
               u_0+2\psi+\Phi\le\theta\le \pi-u_0-2\psi .
\]
If \(K\) is in the last home edge, the exterior facing diameter is its first, and
\[
               u_0+2\psi\le\theta\le \pi-u_0-2\psi-\Phi .
\]
Their cosine bounds are encoded on the actual interval inside \((0,\pi)\); each endpoint uses exact sine/cosine addition formulas rather than an approximate chosen angle.

Use independent coordinates \(D,x,\xi,\eta\), with \(\eta=\cos\theta\). Choose both signs of \(T_y-K_y\) in
\[
        T=K+(\xi,\ \pm\sqrt{1-\xi^2}),\qquad
        Q=T-\varepsilon D(\eta,\sqrt{1-\eta^2}).
\]
Here \(\varepsilon=1\) when \(T\) is upper and \(\varepsilon=-1\) when \(T\) is lower. **Both original upper/lower roles** are tested; there is no restriction that the crossed unit must have its exterior end above the home center. Since \(P_2=0\), both exterior points lie in its unit disk, and hence in the coordinate square used for their intervals.

Number exterior path vertices from its chosen facing edge, starting at its original leaf. Both possible assignments of that leaf to the upper or lower endpoint are allowed. Read the exterior turn word while **increasing** the lifted bearings if the facing edge was first, **decreasing** if it was last. If \(\theta_j\) is the resulting lifted bearing of edge \(R_jR_{j+1}\), either initial sign \(s=\pm1\) gives the path formula \(R_{j+1}-R_j=s(-1)^jD(\cos\theta_j,\sin\theta_j)\). For an actual selected exterior pivot \(j\) its original inward seam instead has displacement \(s(-1)^jm(\cos((\theta_{j-1}+\theta_j)/2),\sin((\theta_{j-1}+\theta_j)/2))\) from \(R_j\); the sign follows because the ray to the preceding mate is the reverse of its preceding edge. This reconstruction covers the degree-two centers on either side of a reference diameter and does not assume they coincide with a particular endpoint of the actual crossed unit.

## 4. Exact rank test and reproduction

All measured sites in each of the four roles are original. The bare home and exterior paths have no short active–active chord: by [2787][siblings] such a pair must be true sibling leaves, impossible on a bare path of order at least four. A mixed contact at most \(w\) must be the actual \(m\); by [2797][mixed] every unit support of that isolate would then be a diameter mate of the active. Such a contact to a different original active would create a diameter four-cycle from the two original supports (or join the wrong diameter components). Only the named mixed matches are skipped. Non-diameter measured pairs are bounded above by one in the original forest, and comparisons involving two isolates only use the lower bound \(m\). Known actual units and diameters can be represented once, and the displayed rank test may omit additional pairs; it does not invent a length or assume any unmeasured site.

Each pairwise disjoint family of squared-distance enclosures supplies a lower bound on different actual labels. The test separately gives the shared interval hull for \(x^2,L^2\) weight two because of their proven strict distinction, adding only intervals disjoint from the whole hull and each other. The initial box is \([106731/100000,7/6]\times[3/40,9/20]\times[-1,1]^2\). Every interval operation rounds outwards on a \(2^{-24}\) grid using integer corrections of division and square roots, safe products and BigInt fallback. A split retains the shared boundary, and any width, depth or visit exhaustion reports an open box. This is an exact necessary-condition atlas, not a sampling of actual configurations.

Reproduce with stdlib Node 20 or later:
~~~sh
for c in a c d e; do
  env -u NODE_OPTIONS -u NODE_PATH node verify.js "$c" || exit
done | diff -u replay.txt -
~~~
All four replay roles have zero open boxes. Together with the vacant-type unit count and the exact local P6 gate, this gives the original two-nonstar, multiple-pin, strict-span no-cut conclusion.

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
[six]: https://github.com/blakestone-x/math/blob/a7751b3ba5e1a8893a2f2dd7fb73716f4266d99c/Erdos-132-convex-lattice/p6-two-pins-small-span-2862/theorem.md
