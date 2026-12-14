# One original omitted leaf and four pins on a retained P7 (2895)

Let \(S\) consist of 21 distinct planar sites. Normalize its largest two realized distances to \(D>1\) and one. A distance is rare if it occurs on at most 21 unordered pairs. Suppose the original diameter graph apart from isolates is one tree. Suppressing only its strictly intermediate original fan mates leaves the retained path \(P_0,\ldots,P_6\). Assume that exactly one original true leaf is suppressed, exactly four original diameter-isolates lack a unit partner (pins), and no original unit pair joins diameter-isolates (no cut).

**Theorem.** The original set has two distinct rare distances.

The scope is exactly the original retained-seven/one-omission/four-pin no-cut roster. It includes all original minima and no other pin or omission count.

## 1. Strong band: an original count

Write \(m\) for the minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Assume failure. The original [2793 §1][normal] reduction gives exactly ten realized lengths, every nondiameter length on at least 22 pairs, and an actual internal selection. There are eight original actives, thirteen isolates, and nine supported isolates. Write \(e\) for the number of original active unit marks and \(J\) for actual doubles. The original no-cut unit equation is
\[
                          22\le\mu(1)=e+9+J .
\]
In the original rolling order [2265 §§1–2][word] there are only four true original switches and two closing-leg candidates, so \(e\le6\); there are five possible internal and two ordinary doubles, so \(J\le7\).

If \(m>w/\sqrt2\), the actual common-seam conclusion of [2793][normal] gives the same displacement \(q=m>1/13\) at every internal selected junction. By [2835][four], the original ten-label forest cannot have four consecutive internal selections, so \(J\le4+2=6\). The displayed unit equation then gives \(\mu(1)\le21\), a contradiction. This common-displacement argument is not used in the next band.

## 2. Short band: three exact original charts

Suppose \(m\le w/\sqrt2\). The same original count with \(e\le6,\ J\le7\) now forces exactly \(e=6,\ J=7\). Hence every one of the four original switches and both actual closing legs is unit, and **all** five actual internal selections and both ordinary junctions are present; no equality between their displacements is assumed. The sole original split can be at any internal pivot. Path reversal sends pivot \(j\) to \(6-j\), keeps the full masks, and gives the three distinct representative splits at pivots 1, 2, 3. This includes the off-vertex original true leaf in the reconstruction and in the measured distances. The original switch slots straddle last-to-first original raw fan boundaries, not a substituted retained edge. Both original ordinary support gaps are \((P_0,P_5)\) and \((P_1,P_6)\); the actual closing legs are \((P_0,P_6)\) and \((P_1,P_5)\).

All actual selected displacements \(q_j\) individually exceed \(1/13\) by the original [2793 §1][normal] result (which uses its full radial antecedent chain); each \(q_j<w\). Thus \(D>1.0673\) by \(D^2-1=w^2+\sqrt3w\). The original retained-seven angular calculation in [2854 §1][seven] gives \(D<1.194\) and \(w<.219\). It uses the actual consecutive-turn Ptolemy products, the two actual leg comparison, and no mixed-minimum assertion. Since there are eight original low labels and the rich ratio bound [1319][ratio] gives consecutive ratios at most two up to one, \(m\ge1/256\). Every actual raw half-turn is above \(.0015\) because its actual mate span is at least \(m\); every full or raw half-turn is at most \(\arcsin(1/(2D))<.49\) from the strict original full mate spans below one. The independent arithmetic roster verifies all scalar bounds used in the chart seeds.

A chart has six positive raw angles split into five groups, with exactly one group of size two at its original fan. All four unit switches impose the complementary involution on the bordering raw variables:
\[
                   8D^2\sin a\sin b\cos(a+b)=D^2-1 .
\]
The partial derivatives are positive on the actual physical band. The original signed graph is the two path blocks separated by the one within-fan raw gap. Each block needs one representative and its alternating complement; including \(D\) gives three search variables. The smaller square-sine root is used with outward monotone corners as in the previously audited original bare-seven switch method [2798][method]. An unavailable upper complementary endpoint leaves the bound broad or beyond the physical cap. The physical full angles are the within-group sums. Their original half-period and closing-leg constraints are necessary; the checker also tests the two actual measured closing legs rather than forcing any equality on an unobserved seam displacement.

For each chart and each candidate interval box, reconstruct the retained sites and the one original suppressed leaf. The latter lies on the true \(D\)-circle of its actual fan pivot at the raw angle, and its diameter edge is included in the original edge list. In each actual internal junction, compute its own near displacement \(q_j\) from its **own** full half-turn; the far circle intersection is outside the pivot's unit disk. At both ordinary junctions the checker keeps both signed unit-circle intersections, a relaxation of the original inward choice. The actual original support ties are imposed by construction and the actual original active marks are checked by interval containment of unit. Apart from the original diameter and named unit pairs, every reconstructed original chord is strictly below one; for the chosen internal pivots include their own \(q_j\) in that low pool. If nine low chord intervals are disjoint, they would require nine distinct original low labels, contradicting the actual eight. An interval too broad for these tests is retained and bisected.

The standalone [checker](verify-small.js) uses the directed \(2^{-23}\) grid, exact products or BigInt shifts, integer-corrected square-root and division endpoints, and the outward alternating sine series through degree eleven plus one grid unit for the remainder through \(1.572\). Both closed child boxes are included; reaching any cap produces an unresolved stop and a nonzero exit status. The geometric replay is separate from the independent integer [roster](roster.py). The three exact roots close in 136,377, 119,023, and 244,563 visits (depths 23, 25, and 27), with no unresolved boxes, a total of 499,963 visits. This excludes the last original band.

    sha256sum -c 2895.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=128 verify-small.js | diff -u small.replay.txt -

[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[seven]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[method]: https://github.com/blakestone-x/math/blob/ed6a9ef743f8b63880020cff09493b916fe32c83/Erdos-132-convex-lattice/n21-bare-p7-no-cut-2798/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
