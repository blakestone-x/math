# No true mirror maximum-site pair with two new spoke labels

In the **N17 residual** of Erdős–Pach #132, suppose the subcubic diameter graph has cover number at least four and contains a symmetric nonregular five-cycle in its minimum fixed-deficit half with a leafless fixed site. Two nonaxial maximum-site leaves cannot be true mirrors if their two shared spoke-gap labels are both new. Here the N17 residual has exactly eight distances, each nondiameter at least 18 times. This frequency assumption is required for the distance-ratio step below.

The [nonaxial phase atlas](../c5-symmetric-minimum-nonaxial-maximum-pair-atlas.md) describes shared spoke labels. For true mirrors their position angles agree, \(y=x\), and the core's nine candidate squares are
\[
 D_0,\ D_c,\ B,\ 1,\ S_x,\ S_{\beta-x},\ R(x),\ L(x),\ D(x)
 \qquad(D(x)=(2\cos x-1)^2).
\]
The first six are distinct under the no-old-spoke and nonaxial hypotheses. A middle-site leaf \(G\) is forced by the diameter cover and may be assumed attached to \(X_1\) by reflection.

## 1. Seven one-parameter charts

The atlas and the [complementary phase identities](../c5-symmetric-minimum-complementary-no-old-spokes/README.md) show that \(R=B\) forces an old complementary gap and \(L=D_c\) or \(L=S_x\) forces \(x=\gamma\), an old gap. Remove those rows from the atlas. A forced coincidence among the nine labels now lies in one of exactly the following necessary charts, not all necessarily realizable:
\[
 R=S_{\beta-x},\quad L=B,\quad D=D_c,\quad D=B,\quad D=S_x,\quad R=L,\quad R=D.
\]
The [constant-gap proof](../c5-symmetric-minimum-mirror-constant-gap/README.md) excludes \(D=S_x\) (which gives \(x=\pi/5\)). The other six use the following formulas.

* \(R=S_{\beta-x}\) is \(\sin(x+\theta)=(1-D_c)/2\); take the positive-cosine unit pair and subtract \(\theta\).
* \(L=B\) uses the circle-line formula in the complementary proof, with normal \((B,2w)\), right side 1 and norm square \(4B\).
* \(D=D_c\) or \(D=B\) gives \(\cos x=(1+\sqrt{D_c})/2\) or \((1+\sqrt B)/2\).
* \(R=L\) gives \(\sin(x-\theta)=(B-D_c)/2\); again the cosine is positive on the spoke arc.
* \(R=D\) is strictly monotone as an equation in \(c=\cos x\in[k,1]\): \(R(c)\) decreases and \(D(c)\) increases. For a box of \(T\), each fixed trial \(c\) with checked positive \(R(c)-D(c)\) is a lower bound on every possible root \(c\), and each checked negative value is an upper bound. Independent directed binary searches tighten the starting \([k_{\mathrm{lower}},1]\) interval. A trial with uncertain sign never shrinks the root interval.

All branches retain the open angle conditions \(x,\beta-x>0\). Removing the duplicate specified by the chart leaves eight candidate levels, some of which may coincide further. Such lower-color phases are **included**: the first six labels are still guaranteed distinct, but no assumption of eight measured levels is made.

## 2. N17 geometric reduction

By the [universal distance-ratio obstruction for seventeen points](https://github.com/blakestone-x/math/blob/316b3347ec3010bead2713f3d11c05760748f178/Erdos-132-convex-lattice/n17-diameter-cover/c7-five-deficit-ratio-complete/README.md#a-universal-distance-ratio-obstruction-at-seventeen-points), every squared distance of distinct points is at least \(1/16384\) and consecutive squared levels differ by a factor at most four. Thus \(D_0=4T^2\) implies \(T\ge1/256\); discard any other observed squared distance with upper bound below \(1/16384\).

Given the possible core labels, find a largest certified set of six through eight distinct values. Distinction is by interval separation or by their exact status among the six pairwise distinct old-plus-spoke labels. Generating \(G\) from these values leaves at most two unknown squares, even if the core measures less than eight. Among its three squares to \(X_0,X_2,X_3\), some label is therefore known or two are equal. Generate both circle-line intersections at the unit host \(X_1\) for each such condition, as in the [finite support method](../c5-symmetric-maximum-at-most-six-support/README.md), and test the open spoke arc, diameter and minimum distance. An apparent intersection coinciding with an existing point cannot be accepted: its square to that point fails the lower-distance bound once certified sufficiently close.

Build the distinction graph on all measured levels from the core and \(G\). A clique of size nine is impossible; a clique of size eight determines the complete palette, even if some of its certified intervals overlap. Then test that every measured square can match a member. The ratio test excludes any palette partition with all upper bounds below one side of a factor-four gap and all lower bounds above the other; such a gap cannot be consecutive in the ambient set. Finally every additional point is a circle intersection about the unit-separated \(X_2,X_3\). Test both signs against all eight references, including the minimum distance. Merge candidate rectangles only when the merged squared diameter is below \(1/16384\), so each merged rectangle has at most one additional point. At most eight gives at most 16 total points.

## 3. Exact chart covers

The six compact directed covers start at \(1/256\) and end at the upper enclosure of \(T_*\). In the displayed nonconstant chart order, their exact cell counts are
\[
 627,\ 2367,\ 121,\ 179,\ 107,\ 99
\]
with maximum depths \(14,17,14,14,8,7\), respectively. Every cover ends with zero unresolved boxes. No lower-palette chart is discarded by association with a nearby generic case: the circle construction uses the certified six-or-more known values on each cell, and the complete-palette count only when triggered by eight certified labels.

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js`. This does not cover true mirrors **with** an old spoke label, disjoint gap pairs, or nonsymmetric trunks.
