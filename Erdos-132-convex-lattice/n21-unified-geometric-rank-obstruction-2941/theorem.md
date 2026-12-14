# One combined geometric and rank obstruction at order 21 (2941)

Let \(S\) be 21 distinct points in the Euclidean plane and call a positive realized distance **rare** if it occurs on at most 21 unordered pairs. Normalize the two greatest lengths to \(D>1\) and one. Let \(m\) be the least distance and put \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A diameter edge has length \(D\); a cut is an actual unit edge joining two diameter-isolates; a pin is a diameter-isolate with no unit partner. A selected seam is an actual diameter-isolate at unit distance from two diameter mates of a common pivot. A retained path suppresses only the strictly intermediate true leaves of original diameter fans; all counts still use the original point set. Write \(r\) for retained path order in a connected branch, \(u\) for omitted true leaves, and \(i\) for pins.

**Theorem.** If fewer than two distances are rare, there are exactly ten distinct positive lengths, their squares span a vector space over \(\mathbb Q\) of dimension 5 or 6, and the original diameter graph is a forest with no cut and a selected seam. Exactly one of the following structural branches is necessary:

| Components containing edges | Necessary constraints |
|---|---|
| One | \(m>w/\sqrt2\), all selected seams have displacement \(m>1/13\), and \((r;u,i)\) is one of \((7;1,0),(7;1,1),(7;2,0),(8;2,1),(10;1,2)\). |
| Two | Both components are nonstars, with at least one pin in the original set, and the common selected mate span \(x\) satisfies \(x^2\ge D(D-1)\). The unordered retained orders are \((4,4),(4,5),(4,6),(5,5)\). |

These are necessary alternatives, not existence claims. In particular this does not settle unrestricted order 21 or the full conjecture.

## Proof

The published [2774 synthesis][2774] gives the forest, ten actual lengths, \(m<w\), a selected seam, and one or two components containing edges; in the one-component branch there is no cut and \(r\in\{7,8,9,10\}\). [2932][2932] independently gives squared rank 5 or 6. For two components apply [2935 and its residual corollary][2935]; its cut theorem prevents any actual cut, before the other exclusions. We need only refine the connected branch. The full retained-nine theorem [2904][2904] already excludes \(r=9\).

Let \(e\) count original unit pairs on diameter-active vertices and \(J\) count isolates having exactly two original unit partners. With no cut, the number of isolates with at least one unit partner is \(B=21-r-u-i\). The original [2793 §1][2793] ledger and the explicit retained-seven account [2882 §1][2882] count every unit pair exactly once as
\[
              22\le\mu(1)=e+B+J.
\]
In the cited scopes the at most two original supports per isolate and the \(J\)-slot restriction include intermediate original leaves. The ordinary junctions contribute at most two to \(J\), and the internal ones occur only at the \(r-2\) retained pivots. The active unit candidates are the \(r-3\) switches and two closing legs, so \(e\le r-1\). These claims are used below at \(r=7,8\) only (the \(r=10\) maximum-pin conclusion is taken directly from [2869][2869]).

* **Retained seven.** Here \(e\le6,\ J\le7\), so \(u+i\le5\). The short-minimum result [2882][2882] excludes \(m\le w/\sqrt2\) if \(i\le3\). If \(i\ge4\) in that band, then either \(u=0\), excluded by [2798][2798], or \((u,i)=(1,4)\), excluded by [2895][2895]. In the remaining band [2793][2793] makes all selected displacement \(m>1/13\), and [2835][2835] forbids four consecutive selected internal pivots. Thus \(J\le 4+2=6\) and \(u+i\le4\). The bare path is already excluded; \((4,0)\) is excluded by [2884][2884]. Whenever \(u+i\ge3\) in the retained possibilities, either \(u\ge2\) or \(u=1\) and \(i\le3\), so [2934][2934] applies. The three displayed cases remain.
* **Retained eight.** [2780][2780] excludes the entire short-minimum band, [2832][2832] the bare path, and [2843, case 1][2843] the pin-free case. Now [2793][2793] and [2835][2835] make at most five of six internal pivots selectable, so \(e\le7,\ J\le7,\ u+i\le5\). With \(u=1\), the counts \(i=1,2,3,4\) are excluded respectively by [2923][2923], [2907][2907], [2899][2899] and [2894][2894]. With \(u=2\), the counts \(i=2,3\) are excluded by [2899][2899] and [2894][2894]; \(i=1\) is kept. [2891][2891] excludes all \(u=3\). Thus the only additional possible cell is \((4,1)\). Its count gives \(e+J\ge14\), requiring equality in both caps. Since \(J=7\), both ordinary junctions and five internal pivots are occupied, and the omitted internal pivot must be number 3 or 4 to avoid a run of four. These two patterns reverse one another. In both patterns the two real closing legs are unit (all seven active marks occur). With the original common displacement above 1/13 [2917 v2, Theorem B][2917] directly excludes this five-selector plateau, including equality and all mate spans. Only \((u,i)=(2,1)\) remains.
* **Retained ten.** [2888][2888] excludes \(u=0\); [2861][2861] with [2853][2853] excludes \(u\ge2\). For \(u=1\), the small band is covered by [2778][2778]. [2843, case 1][2843] excludes \(i=0\), [2853][2853] excludes \(i=1\), and [2869][2869] excludes \(i=3\) and \(i\ge4\). Thus only \((1,2)\) remains.

Every input is a GitHub-public theorem in the pinned snapshot; no pending theorem or audit is assumed. The rank restriction is simultaneous with the geometric roster, not an implication from the roster itself. This is a structural reduction, not an originality claim. \(\square\)

[2774]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[2778]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[2780]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/retained-p8-no-cut-small-minimum-2780/theorem.md
[2793]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[2798]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-bare-p7-no-cut-2798/theorem.md
[2832]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-bare-p8-no-cut-2832/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2843]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/connected-pin-free-small-span-one-pin-2843/theorem.md
[2853]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p10-one-pin-far-pairs-2853/theorem.md
[2861]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p10-two-omissions-2861/theorem.md
[2869]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p10-one-omission-three-pins-2869/theorem.md
[2882]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p7-large-omissions-no-cut-2882/theorem.md
[2884]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p7-four-omissions-zero-pins-strong-2884/theorem.md
[2888]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-bare-p10-no-cut-all-pin-counts-2888/theorem.md
[2891]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p8-three-omissions-no-cut-2891/theorem.md
[2894]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p8-maximal-omission-pin-sum-2894/theorem.md
[2895]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p7-one-omission-four-pins-2895/theorem.md
[2899]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p8-two-intermediate-pin-rosters-2899/theorem.md
[2904]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-entire-original-retained-p9-2904/theorem.md
[2907]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p8-one-omission-two-pins-2907/theorem.md
[2923]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p8-one-omission-one-pin-2923/theorem.md
[2932]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/defect-three-odd-rank-2932/theorem.md
[2934]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/retained-p7-three-omission-and-selector-rosters-2934/theorem.md
[2935]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-two-components-with-a-star-2935/theorem.md
[2917]: https://github.com/blakestone-x/math/blob/7698ab69c2aa3db29bdb7e067fa8a8b9bfdb634f/Erdos-132-convex-lattice/hidden-mate-selected-triple-plateau-2917/theorem.md
