# The original connected retained nine-path with an actual cut at order 22 (2981)

**Theorem.** Let \(S\) consist of 22 distinct planar sites with largest two distinct distances normalized to \(D>1\) and one. Suppose its original diameter graph, apart from isolates, is one tree whose extreme-mate reduction retains a nine-vertex path. If two original diameter-isolates form a unit pair, then two distinct realized distances occur on at most 22 unordered pairs of \(S\).

Suppression describes only the removal from the path description of intermediate true leaves strictly between the two extreme mates in each original fan. All original sites and pairs still count. No original number of pins, ornaments, cuts, or ranks is assumed. This is an original actual-cut retained-nine result at order 22, not a no-cut or unrestricted order-22 theorem.

## 1. Real turns and the new population ceiling

Assume failure. By [2199] the diameter is rare, every other rank occurs at least 23 times, and the third-largest rank \(d\) satisfies \(d^2>1-p\), where \(p=D^2-1\). There are at least eight original diameter pairs, so \(8+10\cdot23>231\) precludes eleven or more actual lengths. Put
\[
 m=\min_{X\ne Y}\lvert X-Y\rvert,\qquad
 \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w.
\]

Use the original cut-open word of [1960]. The seven full retained angles are the seven groups of the positive turns \(x_1,\ldots,x_7\) after summing each original same-coordinate fan; alternation describes their group orientation, not equality of their magnitudes. Every retained mate chord lies on one side of an actual cut and is strictly below one, so the retained full turns lie in \((0,\pi/3)\). The adjacent-turn identity used in [2754, §1] and the log-sine argument of [2254, §1] give \(x_lx_{l+1}\ge\tau^2\), where \(\tau=\arccos((D+1)/(2D))\). Precisely, the actual three-diameter chord is not a diameter, so \(8D^2\sin(x_l/2)\sin(x_{l+1}/2)\cos((x_l+x_{l+1})/2)\ge p\). This function increases in each variable on the physical range, and is bounded above by its value on the two equal turns given by their geometric mean. Assign the two edges incident to even index \(2r\), \(r=1,2,3\), respective weights \((4-r)/4,r/4\). Every odd index has total weight \(3/4\) and every even index one; weighted products and the odd/even arithmetic means give
\[
 (x_1+x_3+x_5+x_7)(x_2+x_4+x_6)\ge12\tau^2.
\]
The whole half-period also pays both terminal-to-cut angles at least \(\gamma=\arccos((3-D^2)/(2D))\), by exchanged-head lengths at most one. Hence \(\sqrt{48}\,\tau+2\gamma\le\pi\), giving \(D<1.09\), \(w<.103\) with the rational comparisons in [scales.py](scales.py). This argument only used the actual cut and diameter directions and did not need a selected seam.

There are \(9+u\) original actives, where \(u\) counts all original intermediate leaf mates. A unit disk centered at any isolate contains the two extreme diameter mates in a fan and hence contains the intermediate mates strictly on the short arc. None of the \(u\) omitted sites can supply isolate unit contacts. The retained unit disks contribute positive boundary arcs by the order-neutral outside-witness proof of [2249, §1], using the midpoint of the ends of an actual cut for strict interior and \(D(D-1)<1\) just established. A noncut double has two consecutive retained disk centers as supports. Its two contacts cross the chosen cut; thus it cannot be on either ordinary shore of the occupied jump, and instead is a genuine internal selector between the two extreme diameter mates at a retained pivot. Its span \(z\in(0,1)\) gives the near intersection displacement
\[
       q=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\in(\sigma,w).
\]
The other intersection is farther than one from the pivot. A selecting point lies inside its two-spoke angular wedge, so cannot itself have a cut crossing both spokes. Different selectors are distinct by the original two-support cap.

Let \(i\) count pins, \(j\) such selectors, \(g\ge1\) original cut components, and \(k\) missing original marks and outer cut arms. The one connected nonstar and one occupied jump give, by [1867] and [1960],
\[
 \mu(1)-22=j+1-g-i-k-u,\qquad
             j\ge g+i+k+u .
\]
There are six original switches, between the last raw turn of one group and the first of the next, with no ordinary unit mark at the occupied jump. All \(j\) distinct selectors and the two ends of a chosen actual cut are different original supported isolates. Write \(B=13-u-i\) for their total supported population. Then
\[
              j+2\le B,\qquad j\ge u+i+1,
              \qquad u+i\le5 .                             \tag{1}
\]
In particular a selector exists, \(m<w\), and [2946] gives exactly ten original lengths and every true selected shift \(>1/13\), so \(D>1.0673\). The no-pin sector is already settled by the exact order-free [2962] with cuts allowed; we assume \(i\ge1\) below, and hence \(u\le4\).

## 2. True minimum costs and the exceptional small-band chart

Under the local [2106, §1] comparisons, an active pair within \(w\) can only be two true sibling leaves. A minimum sibling gap is consecutive in its short fan arc. At most one retained mate at a pivot is a leaf, so all active minimum pairs number at most \(u\). The \(B\) supported isolates are strictly exposed by their original unit disks, including ones whose partners are other isolates. The [2249, §2] normal proof applies with \(D+3m<\sqrt3\): their minimum pairs are boundary sides; a pin has at most three supported minimum neighbors, and adjacent pins cannot both attain three. Let \(f\) be the number of missing minimum sides on the supported convex boundary. Each route between the two ends of a genuine cut must have at least ten links to consist entirely of minimum sides, because \(9m<1\). Thus \(f\ge1\), and \(f\ge2\) when \(B\le10\). For \(f\ge1\) the minimum graph on the supported sites consists of exactly \(f\) paths or singleton vertices.

For \(i=1,2,3,4\), we may bound the pin-incident minimum pairs **within the isolates** by \(G_i=3,6,10,15\) respectively. If the pin graph has \(e\) internal minimum pairs and cover number \(\kappa\), then at least \(\kappa\) pins lose a possible third supported contact, giving \(3i+e-\kappa\). In four vertices \(e\le5\), and if \(e\ge4\) then \(\kappa\ge2\); the smaller counts give the stated upper bound too. With five pins, \(G_5=19\) follows from the abstract contact bound \(4i-1\) of [2905]. This uses its **contact theorem**, not its corollary conditional on \(m<\sigma\): \(P\) is the set of pins and the supported outward normals expose their vertices on all isolates, with the local normal angle condition from \(D+3m<\sqrt3\). A minimum contact to an active is never included in \(G_i\).

If \(m<\sigma\) there can be no mixed minimum contact by comparison through a diameter mate. For \(i\le3\) we have \(\mu(m)\le u+B+G_i=13-i+G_i\le20\). For \(i=4\), \(B\le9\) forces \(f\ge2\), and \(\mu(m)\le u+B-2+15=22\). The only remaining small possibility is \(i=5,u=0\), where (1) gives \(j=6,B=8\) and the exact original unit ledger forces \(g=1,k=0\). Hence the six actual switch marks are unit. Their bordering turns are the full alternating sequence \(x,y,x,y,x,y,x\), by the strict monotonicity of the complementary mark recursion. All six selected turn slots are actual but their shifts need not agree. Up to reversing the path the one unselected slot is one of \(1,2,3,4\): reflection reverses seven turns, mapping index \(s\) to \(8-s\). The two parities both appear among the six selected slots, so both distinct parameter shifts exceed \(1/13\) even if they differ. All mate spans exceed \(w\) by [2106, §1] since there are no true siblings in the bare path; thus the raw half-sine lower bracket requires no lower bound on \(m\).

The exact [small checker](small.js) measures the nine actual vertices and each selected site on its own near bisector, with \(D\in(1.0673,1.09)\), complementary half-sines, and the actual angular cut charge. It extends the dyadic primitives and measured-only proof of the public [2749, §4] bare unequal-shift check to these four original masks. It skips only actual diameter pairs, unit three-step marks and actual selection supports (the shifts themselves are recorded separately). All other measured pairs are strictly low by the original active mark rule and noncut support restriction. Nine disjoint outward low intervals contradict the ten actual ranks. No unmeasured position, actual per-rank quota or common-shift equation is used. All four exact chart replays terminate with zero open, ruling out the exceptional small case.

## 3. The common-minimum charts at order 22

Now \(m\ge\sigma>w/\sqrt2\), and [2946] gives every shift \(q=m>\sigma\), so \(m=\sigma\) is impossible and all selected full turns agree. The order-free [2835] excludes four consecutive original selected turns of this common \(q>1/13\) in a ten-rank forest with 22 sites. The normal atlas therefore skips precisely such selector masks, and skips the pin-free cases already proved by [2962]. In particular seven selectors are impossible, and six selected of seven can occur only with a central unselected turn. This does not impose equality on the unequal-shift exceptional chart.

With \(\ell\) true marked original switches and \(j\) true selections, the true pin ceiling in each chart is
\[
        i\le I_{\max}=\min\{j+\ell-7-u,\ 11-u-j\}.
\]
The first term comes from paying the \(6-\ell\) missing original active marks, plus \(g\ge1\); the second comes from the actual supported population with two distinct cut endpoints outside the selector set. The original fixed-order proof used \(10-u-j\) for the second term; the new upper bound is used here, including any newly allowed original shape. Enumerate every positive ordered seven-part composition of \(7+u\), every true selector subset without a run of four, and each **exact** subset of marked original switches. No row with \(I_{\max}<1\) is needed, and each original \(u\le4\) occurs. Reflection reverses the groups, the selections and the six mark bits. The inherited [2754, §3] mark parity recursion uses the exact present original complementary equations, with direct equality for singleton selected groups and the exact group sum for split selections. A truly missing mark forced by these equations is contradictory. There is no required sibling-minimum predicate on these pinned rows, and no different geometric pruning rule beyond these original state and rank conditions.

For clarity, let \(r\) count all actual mixed minimum pairs, including active–pin pairs. One active has at most one such pair, by the strict open \(30^\circ\) mate cone, so \(r\le9+u\). Using all actual pair types above,
\[
 r\ge10+i+f-G_i,\qquad
 f\le u-i+G_i-1,\qquad
 f\ge 1+\mathbf1_{\{13-u-i\le10\}} .                      \tag{2}
\]
Indeed \(\mu(m)\le u+r+B-f+G_i\). The lower bound on \(r\) obtained with the last lower \(f\) decreases with \(i\) (the \(G_i\) increments are at least three and the other two increments at most two). The upper bound on \(f\) increases with \(i\). Therefore the weaker bounds at \(I_{\max}\) are always safe. For a bare row with \(I_{\max}=1\), the true \(i=1\) gives \(f=1\), and at least one route between the actual cut ends consists entirely of minimum sides. It has at most eleven sides since \(B=12\) and the other route is nonempty. Hence \(q\ge1/11\), rather than the smaller order's \(1/10\). No different full-cycle cosine estimate is used on this possibly open minimum path.

## 4. Original optional positions and exact checks

The normal geometry and dyadic arithmetic are the local constructions of [2754, §§3–5], with all true original actives and actual selected isolates measured. Optional enumeration is invoked only if eight disjoint intervals pin the eight original low ranks; the original rich-rank comparisons of [1319] apply unchanged. For the first actual selected pair \(U,Y\), [2695, §1]'s local squared-difference argument gives \(UW>YW\) for a remaining isolate \(W\), and the triangle inequality gives \(UW-YW\le q\). Since \(Y\) is noncut, \(YW<1\). Each ordered radius pair and sign furnishes one allowed coordinate slot; retaining both signs at a possible tangency only overcounts. Every original unmeasured site fits, including both actual cut endpoints; the required clique has \(N=22-\#\text{measured}\) vertices. Degree and coloring probes retain any true clique, the short clique search has a nonrejecting budget, and measured-pair and top-class degree bounds must permit 23 actual original pairs at every non-diameter rank.

From (2) the normal solver requires enough measured/optional mixed minimum contacts. If the \(f\) cap is at most three, it builds the conservative possible minimum graph on selected and optional sites: the original \(B\) supported vertices occupy at most \(f\) components, and adding possible edges only joins them. At least \(N-I_{\max}\) eligible optional color classes then lie in components allotted to them, including all components of original selected sites; false vertices and overlapping capacity can only overcount. Thus this is the same boundary-component test with the **new** true population and safe \(I_{\max}\), not a 21-site quota on a subset.

The pinned [source diff](source-delta.diff) and [antecedents](antecedents.tsv) exhibit every source change. The normal transfer applies (1), (2), the exact four-run cut from [2835] and the no-pin cut from [2962], allows the extra pin value, uses the weaker bare lower bound, and otherwise retains the old original geometry and interval primitives. The measured-only exceptional chart reuses the public small-chart primitives but constructs the nine original positions and the correct six real supports for each of four masks. Every undecided box splits into two covering closed children; a cap reports open, never a successful rejection. Fresh exact replays stop with zero open: four measured-only rows (8,124 boxes, depth 15), and 3,497 normal rows (888,751 boxes, depth 23).

~~~sh
set -o pipefail
python3 -B scales.py | diff -u scales.txt -
node small.js | diff -u replay-small.txt -
node normal.js | diff -u replay-normal.txt -
~~~

This is precisely the original one-tree retained-nine actual-cut order-22 sector. It does not combine no-cut arguments or any unsettled packet.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2106, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2249, §2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2254, §1]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/n19-seven-vertex-diameter-path-with-cuts-2254/theorem.md
[2695, §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2749, §4]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2754, §1]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
[2754, §3]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
[2754, §§3–5]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2905]: https://github.com/blakestone-x/math/blob/03582f2d44945e8d4b5e1c09b7a3f0a6b43d2cc4/Erdos-132-convex-lattice/strict-pin-contact-budget-2905/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2962]: https://github.com/blakestone-x/math/blob/3b3a3c0655ca99f5d10a1cbdeb39533175ba73b2/Erdos-132-convex-lattice/order-free-connected-pin-free-one-pin-2962/theorem.md
