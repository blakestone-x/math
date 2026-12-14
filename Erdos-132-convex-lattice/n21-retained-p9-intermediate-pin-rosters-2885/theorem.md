# Three intermediate-pin rosters on a retained P9 without a cut (2885)

Let \(S\) be 21 distinct planar sites. Normalize the greatest two realized distances to \(D>1\) and one. A realized distance is rare if it occurs on at most 21 unordered pairs. Suppose the original diameter graph apart from isolates is one tree, and the retained extreme-mate path has nine vertices after suppressing only its strictly intermediate original fan mates (true leaves). Let \(u\) count such leaves and \(i\) count original diameter-isolates with no unit partner (pins). Suppose there is no original unit pair joining diameter-isolates.

**Theorem.** If \((u,i)\) is one of \((1,2),(1,3),(2,2)\), the original set has two distinct rare distances.

No position of the omitted leaves or original short-rank restriction is assumed. The proof concerns exactly these three positive-pin rosters, not another pin count, the whole decorated P9, or unrestricted order 21.

## 1. Original strong-band normalization

Write \(m\) for the minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). If \(m\le w/\sqrt2<D-1\), the original retained-nine no-cut result [2778][small] applies. Otherwise assume failure. The diameter forest is rare and the original third rank satisfies \(d^2>2-D^2\) by [2199][forest]. Every nondiameter rank occurs at least 22 times. The original [2793][normal] argument gives exactly ten labels and at least one true selected seam. Every actual selected seam has the same displacement \(q=m<w\), with \(q>1/13\) by [2793 §1][normal]. In particular \(D>1.0673>16/15\) by \(D^2-1=w^2+\sqrt3w\). Hence all original mixed minima, including those at pins and omitted leaves, form a matching by [2849][matching].

The actual retained turns and wrap give \(D<1.115,\ m<w<.131,\ D+3m<\sqrt3\). To see this without a later chart result, use the original adjacent turn product \(\tau^2\) and closing wrap \(2\psi\) from [2849 §1][matching] where \(\tau=\arccos((D+1)/(2D))\), \(\psi=\arccos(1/D)\). Weight the six neighboring products \(3/4,1/4,1/2,1/2,1/4,3/4\), so odd and even turn geometric means multiply to at least \(\tau^2\). Thus \(4\sqrt3\,\tau+2\psi\le\pi\), as worked out on the same retained order in [2871 §1][nine]. At \(D=1.115\), the exact comparisons \(\tau>.322,\ \psi>.458,\ 4\sqrt3>6.928\) contradict \(\pi<22/7\). The raw and full physical half-turns lie within \((.032,.49)\): all their actual mate spans are at least \(m>1/13\) and strictly below one. The arithmetic guards are part of the exact independent integer roster checker.

There are \(A=9+u\) original actives, \(I=12-u\) original isolates, and \(B=12-u-i\) supported isolates. Write \(J\) for the number of actual double-support isolates and \(e\) for the original number of active unit marks. The original no-cut ledger in [2793 §1][normal] gives
\[
              \mu(1)=e+B+J,\qquad e\le8,\quad J\le B .
\]
Thus the exact specified \(i\) must obey \(i\le\min(e+J-10-u,12-u-J)\). All chart rosters retain every such pair of actual masks, then use the given exact \(i\) in the geometric tests. The six original switch positions and two closing positions are true original active unit candidates, not necessarily their retained analogues when a fan is split. There are seven actual candidate internal selection junctions, at the two true extreme mates of the corresponding pivot, and two ordinary candidates with pairs \((P_0,P_7),(P_1,P_8)\). By the original center order [2265 §§1–2][word] before its separate minimum hypothesis, these exhaust all actual doubles; each has only its two actual supports. A hidden mate lies in the interior of every isolate's unit disk (the disk contains both extreme mates and strictly contains the intervening short \(D\)-circle arc), so these are supported only among retained actives. Exclude four consecutive actual selected pivots by [2835][four], since their actual common \(q>1/13\) and original ten labels satisfy its hypotheses.

## 2. Signed exact rosters

Use every composition of \(7+u\) positive consecutive raw angles into the seven retained full half-turns. A composition with a group of size \(s\) records all \(s-1\) original omitted leaves there; when \(u=2\) this includes both a size-three group and two size-two groups. No terminal-only assumption or sibling equality is used. Along the original path, a switch is between the last raw angle of one group and the first of the next. Source masks choose the exact original unit switches and closing legs, and the exact original seam and ordinary doubles, not a selected subset of them.

The directed original diameter vectors \(V_k=(-1)^k(P_{k+1}-P_k)/D\) sweep in the true forward half-period after reflection. Reversal reverses the group order and each original raw order, the seven selected internal bits and the six original switch bits. It interchanges the two ordinary bits and fixes each closing bit (nine retained vertices is odd). The smaller literal name represents the entire reversal orbit; the fixed-point name is used once. The independent integer roster enumerates the same possible original sites and incidence and emits its ordered-name hash, independent of the geometric traversal.

The actual unit-switch equality for raw half-turns \(a,b\) is
\[
                   8D^2\sin a\sin b\cos(a+b)=D^2-1.
\]
On the physical band it defines a decreasing complementary involution that increases with \(D\). Use the smaller square-sine root and the outward monotone corners as in [2832 §2][method]. At a feasible interior solution the lower complementary corner has a real smaller root by monotonicity; an unavailable rounded upper-corner discriminant leaves an upper bound broad or above the physical cap. Unmarked switches keep the necessary three-step at-most-unit inequality without forcing equality. Mark edges in the parity graph are odd and selected singleton edges to the common-angle node are even. An inconsistent sign cycle fixes the component at the involution fixed point; an unmarked switch between opposite signs of one component or between two fixed components is impossible. Every selected split group instead has its **sum** equal to the common selected angle. To remove one representative, require that it occurs once in this sum, is not the common representative and occurs in no other remaining selected split sum. Reverse recovery of the removed representatives proves that this dimension reduction preserves all original solutions. Original marks, common angles and original raw sums are then imposed together.

If both actual closing legs are marked, put \(K=-V_1+V_2-\cdots+V_6\), \(R=1+K\). The odd and even legs divided by \(D\) are \(K\) and \(R-V_7\) up to orientation. They give \(|R-1|=|R-V_7|=1/D\), with \(V_7\ne1\). Reflection on the unit circle gives \(V_7=R^2/|R|^2\). Here \(R_x>0\) from \(|K|<1\), and \(R_y>0\) follows from the actual argument of \(V_7\) in \((0,\pi)\). Dividing by \(V_6\) gives a conservative contractor for the final full half-turn and then its true raw group. An uncertain positive denominator leaves this contractor unused. No equal-leg contraction is applied under a different mark choice.

## 3. Original geometric and population tests

By [2787][siblings], original active minima are true sibling minima, at most \(u\). At the verified \(D+3m<\sqrt3\), only the local boundary and normal argument of [2249 §2][support] is used: supported-to-supported minimum pairs lie on the supported convex cycle, so there are at most \(B\), each pin has at most three supported minimum contacts, and the pins attaining three are independent in their minimum graph. For \(i=2,3\), the number of isolate–isolate minima incident to at least one pin is at most \(G_i=6,10\), respectively. Mixed pin minima are counted only in the separate matching. For two pins the pin–pin edge, if present, loses one supported contact. For three the pins of supported degree less than three form a cover of the pin minimum graph, of size at least its edge count minus one. In particular the original mixed matching must have at least
\[
                  M\ge22-u-B-G_i=10+i-G_i .
\]
No unverified higher-pin or other decorated path theorem is used.

The checker measures every original active by its raw angle or retained displacement, and every actually selected junction. Ordinary supports are directed opposite their counterclockwise boundary sides, so the root in the inward half-plane is determined by the true order of the outward unit normals in the strictly feasible disk intersection [2265 §2][word]. Measure the original active pairs and junction distances both globally and, where available, in a rotated local frame. Original diameter and unit pairs are exactly the named incidences; all other measured pairs are strictly below one. More than eight disjoint observed low intervals is impossible. When seven intervals force or allow an insertion, only safe ordering guards of the original rich-rank ratio [1319][ratio] are imposed; any use of a general single missing interval checks all possible order insertions, and an unused rank atlas never rejects a box. Include \(m=q\) as the lowest and apply the original strict third-rank gap.

For each of the first up to three actual selected pivot–junction pairs separately, put \(Y=0,U=-qe\) with inward unit direction \(e\). The two-support radial argument of [2695][radial] applied to its true supporting unit disks gives \(2H(W\cdot e)\ge |W|^2\) with \(H=(D^2-1-q^2)/(2q)>0\), hence \(WU^2\ge q^2+(1+q/H)WY^2\) for every unmeasured isolate \(W\). Thus its ordered pair of actual ranks with the true \(U,Y\) and its sign locate it in a clipped circle-intersection interval; both signs and tangencies are retained. Each recursion role \(\mathrm{which}\) uses its own original selected junction \(P[\mathrm{active}+\mathrm{which}]\), not the first measured junction. Original optional isolates have at most one unit support since every actual double is measured; they have at most one mixed minimum by [2849][matching]. Mixed contacts to a selected pivot are already paid; an unselected retained pivot can get one only when its full half-turn is strictly smaller than the common selected angle, by the two support-disk inequalities at radius \(m\) (equality makes its actual selected seam).

For consecutive measured junctions in true boundary order, a fully minimum chain pays at least \(\lceil |Y-Y'|/m\rceil-1\) intermediate sites; use the least necessary costs and original population. The code may use all actives as a relaxed upper mixed count or consider fewer pins for this test, always an upper feasibility bound. Degree cores and greedy independent classes on the optional compatibility graph contain the actual optional clique; bounded clique recursion retains on exhaustion. The class matching to as-yet-unpaid active labels upper-bounds additional true pairs because any actual clique takes at most one site from a class and mixed minima form a matching. Prospective measured pairs are optimistically counted, never asserted. A minimum-component allowance and class-to-rank degree scores can likewise overcount but not discard a true clique: the per-label bound adds every eligible measured pair and half of the largest required independent-class scores (twice measured degree plus capped optional degree). Every nondiameter label needs 22 pairs. These are necessary relaxations on original sites, not inferred reconstructions.

## 4. Exact reproduction

The standalone checker accepts only the three displayed original \((u,i)\) pairs. There are no alternate retained orders, environment-controlled modes, chart shards or auxiliary rosters. Use the \(2^{-23}\) grid, outward integer endpoints including corrected division and square-root seeds, sine enclosure through degree eleven and an outward remainder through \(1.572\), and both closed children at each split. Reaching a cap reports an unresolved row and fails. The independent exact integer roster checks ordered names and dimensions; the JS transcript's separate ordered full-record digest includes every chart name, traversal count and rejection count.

| Original pair | Charts | Visited boxes | Maximum depth | Unresolved |
|---|---:|---:|---:|---:|
| \((1,2)\) | 2,491 | 329,511 | 21 | 0 |
| \((1,3)\) | 522 | 15,786 | 13 | 0 |
| \((2,2)\) | 2,443 | 134,233 | 22 | 0 |

    sha256sum -c 2885.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=160 verify-normal.js 1 2 | diff -u u1-i2.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=160 verify-normal.js 1 3 | diff -u u1-i3.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=160 verify-normal.js 2 2 | diff -u u2-i2.replay.txt -

[small]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/f0e247a90756a01a5af27bd93e04e88b59772283/Erdos-132-convex-lattice/n21-retained-p9-at-least-three-omissions-2871/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[method]: https://github.com/blakestone-x/math/blob/073b39ab8612faa8204886a46186bca286defa75/Erdos-132-convex-lattice/n21-bare-p8-no-cut-2832/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[support]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
