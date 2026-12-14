# Sources and exact checks for 2982

This packet concerns eight actual sites with a specified six-point core and a constrained exterior edge. Its classification and separate diameter-forest corollary are proved here. They use no smaller-population exclusion, no presumption that the displacement is an ambient minimum and no prescribed frequency of any label.

* Geometric context: [2870](https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md) uses Ptolemy and ordered diameter turns. The short outer-edge angle comparison needed here is reproved in §6; no numerical bound or roster from there is required.
* Computation: [2928 integer-grid primitives](https://github.com/blakestone-x/math/blob/9266d4e518dac546977632b05ac8e9f9d6bfafc2/Erdos-132-convex-lattice/six-window-selector-separation-2928/verify.js) at SHA-256 `6838c45516d7e60e50381bbfc16e49af6dde673ae8dd201a63514f028c238c09`, authenticated 2026-12-14. This reuses directed integer arithmetic and the interval disjointness test, not the six-window theorem, its ambient rank assumptions or its search charts.
* Context search, 2026-12-14: planar diameter forests, largest and second-largest distances, prescribed odd-polygon subconfigurations and few-distance sets. The bibliographic leads [On large distances in planar sets](https://doi.org/10.1016/0012-365X(87)90027-6) and [The two largest distances in finite planar sets](https://doi.org/10.1016/0012-365X(95)00202-8) are contextual only, not proof inputs. The comparison was bounded, not a full-text literature survey. No historical priority, external peer review or formal verification is claimed.

## Reproduction

Node 20 or later; standard library only, no command-line parameters or environment options.

~~~sh
sha256sum -c 2982.sha256
node verify.js | diff -u replay.txt -
~~~

The script uses its root box only for exclusion or reduction to the four analytic cases. The separate scalar tests work with unclipped, outward-rounded evaluations over entire rational brackets. They test strict endpoint signs, group separations, geometric validity and positive separations. The degree-five sine polynomial in the third root test is exactly the multiple-angle expression in §5. The extra common-intersection assertion within each group is only a control; equality uses the analytic proof.

For independent controls, two exact tuples (D,u,v,h) are tested:

* (1.08, .135, .59, .25) has eighteen lengths.
* (1.13686, .19717, .64249, .17365) has the strictly separated groups of I and the required height signs, yet also has eighteen lengths. This is why order of groups alone neither proves equality nor counts solutions.

In the search a nonempty box passing a group test transfers to a mathematical implication for any true configuration within it with at most ten lengths. The 132 terminal boxes of that kind are not 132 candidate configurations.
