# The full original two-component retained-five nonstar family at 21 sites

**Theorem 2924.** Let \(S\) be 21 distinct planar points. Suppose its original diameter graph has exactly two components containing edges, exactly one of which is a nonstar, and that the extreme-mate reduction of the nonstar retains a five-vertex path. Then \(S\) determines two distinct positive distances each occurring on at most 21 unordered pairs.

Here a single edge counts as a star. The reduction suppresses only strictly intermediate true leaf mates of original diameter fans; it alters no point or multiplicity in the assertion. There are no conditions on how many such leaves occur, the number of pins, whether there are unit cuts, or the selected span.

**Proof.** If two original diameter-isolates realize the original second-largest distance, [2915 v2][cut] applies. Otherwise normalize the original diameter and second-largest distance to \(D>1\) and one. This is the no-cut case. A pin is an original diameter-isolate with no unit partner anywhere in \(S\). If there is no pin, apply the two-component pin-free theorem [2819][free].

Suppose the statement fails and there is at least one pin. The two-component failure reduction [2795 §1][minimum] gives an actual selected seam with original displacement equal to the minimum. By [2803 §1][span], its two unit supports are the original extreme diameter mates of that pivot: the two selected rays saturate the short angular cone containing every actual diameter mate. The pair has a positive actual mate span \(x\). No site or incidence is changed in this reduction.

| Original pin count | \(x^2<D(D-1)\) | \(x^2\ge D(D-1)\) |
| --- | --- | --- |
| Exactly one | [2852][narrowone] | [2919][wideone] |
| At least two | [2860][narrowmany] | [2913][widemany] |

All entries are theorems on the same original 21-point configuration, with the same definition of retention and with a sole nonstar retaining five vertices. None requires a bare path. The two comparisons exhaust the same actual span, including equality on the right, and both positive pin counts are covered. Thus all possible failures are contradicted. \(\square\)

This joins one original retained-path family. It is not a result for any other sole-nonstar retained order, for two nonstars without a cut, or for unrestricted order 21. The synthesis is analytic; some independently checked inputs include exact computational certificates.

[cut]: https://github.com/blakestone-x/math/blob/dccf7fe4c13857fa49aaf77ddb103d8e83e7376f/Erdos-132-convex-lattice/n21-up-to-two-components-actual-cut-2915/theorem.md
[free]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[narrowone]: https://github.com/blakestone-x/math/blob/596e78d1ea254567f0c336e797626caebe75b96d/Erdos-132-convex-lattice/p5-one-pin-no-cut-small-span-2852/theorem.md
[narrowmany]: https://github.com/blakestone-x/math/blob/2dab8cb0261e6a15fc74626e159487f55244ea98/Erdos-132-convex-lattice/p5-two-pins-no-cut-small-span-2860/theorem.md
[widemany]: https://github.com/blakestone-x/math/blob/8fad863a0fd92c067d9275ff6c6de06f3711a7ee/Erdos-132-convex-lattice/n21-no-cut-p5-positive-vacancy-2913/theorem.md
[wideone]: https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/theorem.md
