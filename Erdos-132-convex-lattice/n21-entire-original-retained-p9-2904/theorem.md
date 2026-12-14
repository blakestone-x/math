# Two rare distances in the full retained-nine diameter-tree case at 21 sites

**Theorem 2904.** Let \(S\) consist of 21 distinct points in the Euclidean plane. Suppose that apart from isolates its original diameter graph is a single tree and that its extreme-mate reduction retains nine vertices. Then there are two distinct positive realized lengths each occurring on at most 21 unordered pairs in \(S\).

The reduction suppresses only the strictly intermediate mates of each original diameter fan, which are true leaves. It describes the retained path; no original point is removed for purposes of counting distances. This result includes arbitrary positions and counts of such leaves, any number of pins, and the presence or absence of a unit cut.

**Proof.** Suppose the theorem fails. The original diameter is rare by [2199][forest]; hence each nondiameter length must occur on at least 22 pairs. If \(L\) distinct positive lengths are realized then \(1+22(L-1)\le\binom{21}{2}=210\), so \(L\le10\). For \(L\le9\), apply [2563][nine] to the original connected diameter tree. Hence \(L=10\). Normalize the second-largest realized length to one and write \(D>1\) for the diameter.

If any original unit pair joins two diameter-isolates, apply [2754 v2][cut]. Its scope is this actual unit cut and original retained path at exactly ten realized lengths, with arbitrary suppression. Suppose there is no cut. Let \(u\) be the number of suppressed original leaves and \(i\) the number of original diameter-isolates (pins) with no unit partner.

For \(u=0\), use [2857][bare]. For \(u\ge3\), use [2871][many]. If \(i=0\), use the first case of [2843][free]. The remaining possibilities have \(u\in\{1,2\}\) and \(i\ge1\). Write \(m\) for the minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The band \(m\le w/\sqrt2\) is covered by the original retained-nine no-cut result [2778][small]. In the remaining band the [2793 §1][ledger] original incidence calculation has \(e\le8\) active unit pairs (six true original switch candidates and two closing candidates), \(B=12-u-i\) supported isolates, and at most two unit supports per such isolate. If \(J\) are double-supported, then
\[
22\le\mu(1)=e+B+J\le 8+2(12-u-i),
\qquad u+i\le5.
\]
Thus the remaining positive-pin cases are exhausted by the following table:

| Original suppressed leaves \(u\) | Original pins \(i\) | Checked result |
| --- | --- | --- |
| 1 or 2 | 1 | [2877][one] |
| 1 | 2 or 3 | [2885 v2][middle] |
| 2 | 2 | [2885 v2][middle] |
| 1 | 4 | [2874 v2][upper] |
| 2 | 3 | [2874 v2][upper] |

Each input is a rarity theorem on the original 21-point set, not a theorem on a smaller point set obtained by deleting leaves or pins. All cases contradict failure. \(\square\)

This synthesis gives a whole connected retained-path family, not all connected diameter trees at 21 points, unrestricted order 21, or the full conjecture. The synthesis itself uses no new computational exclusion; the exact certificates and reproduction instructions remain with their pinned inputs.

[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/connected-nine-labels-all-orders-2563/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
[bare]: https://github.com/blakestone-x/math/blob/36b3bf74c6cf6a7d0ed7acefbc8697d9f886809b/Erdos-132-convex-lattice/twentyone-bare-p9-no-cut-2857/theorem.md
[free]: https://github.com/blakestone-x/math/blob/1712cee6927e4166023da12545a10ce53961cae9/Erdos-132-convex-lattice/connected-pin-free-small-span-one-pin-2843/theorem.md
[many]: https://github.com/blakestone-x/math/blob/f0e247a90756a01a5af27bd93e04e88b59772283/Erdos-132-convex-lattice/n21-retained-p9-at-least-three-omissions-2871/theorem.md
[one]: https://github.com/blakestone-x/math/blob/c151cfa058e6a8203e27829a8de4572069644e97/Erdos-132-convex-lattice/n21-retained-p9-one-pin-one-two-omissions-2877/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/f33bc7de343708f837aebf713648153bbee5d343/Erdos-132-convex-lattice/n21-retained-p9-intermediate-pin-rosters-2885/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/aeaced1ecfee711b3c2d0d98acbb6df1d4566733/Erdos-132-convex-lattice/n21-retained-p9-max-pin-one-two-omissions-2874/theorem.md
[small]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
