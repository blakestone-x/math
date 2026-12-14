# Complete order-22 diameter sector with at least three components (2961)

**Theorem.** Let \(S\) be 22 distinct points in the Euclidean plane. If at least three components of the original diameter graph contain edges, then two distinct positive realized distances each occur on at most 22 unordered pairs in \(S\).

No number of lengths, minimum band, actual cut, pin, fan, convexity, or selected-seam hypothesis is imposed. This does not address one or two components or settle unrestricted order 22.

**Proof.** Suppose fewer than two distances are rare. The original diameter graph is a forest by [2199][2199], and by its edge count the diameter is rare. Each other realized length therefore contributes at least 23 unordered pairs. The diameter contributes at least three actual pairs, one in each of three components. Eleven or more labels would contribute at least \(3+10\cdot23=233>\binom{22}2=231\), so there are at most ten actual labels.

Normalize the two largest distances to \(D>1\) and one, and write \(m\) for the actual minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A cut is an original unit pair joining two diameter-isolates. A selected seam is an original diameter-isolate at unit distance from two actual diameter mates of a pivot.

* If \(m<w\) with a selected seam, apply [2952][2952] to the original palette and original components. If \(m<w\) with no selected seam, apply the original order-22 theorem [2954][2954], which allows arbitrary cuts.
* If \(m\ge w\) and there is a cut, [2381][2381] applies. If \(m\ge w\) and there is no cut, use [2363, case 1][2363] at exactly three components and [2771][2771] at four or more. These last two theorems apply at all \(n\ge21\) in the at-most-ten range, to an original forest.

Every case contradicts the proposed failure on the original \(S\), including the boundary \(m=w\). Nothing is inherited from a subset. \(\square\)

This is an exact synthesis of the indicated public scopes, including their independently audited computational antecedents; it is not a claim of priority or a formalization.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2363]: https://github.com/blakestone-x/math/blob/04c3c2877a2dc37889e67c35a705c70128ef33dd/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[2381]: https://github.com/blakestone-x/math/blob/04c3c2877a2dc37889e67c35a705c70128ef33dd/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[2771]: https://github.com/blakestone-x/math/blob/3af39790e378d427d92b831f41405bbadf8dd0a4/Erdos-132-convex-lattice/weak-no-cut-many-components-2771/theorem.md
[2952]: https://github.com/blakestone-x/math/blob/4c16e5ab16b5c4937cd41825c1ae661a55aceb72/Erdos-132-convex-lattice/higher-component-selected-seam-transfer-2952/theorem.md
[2954]: https://github.com/blakestone-x/math/blob/c067e0e3bc50aeba1867dba4f721aaac85c3c324/Erdos-132-convex-lattice/n22-strict-no-seam-higher-components-2954/theorem.md
