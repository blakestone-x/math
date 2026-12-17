# Independent internal audit: the two-exception rectangle profile

**2026-12-17. PASS.** This is mathematical and computational review by an independent AI worker. It is not formal verification or external peer review.

* `theorem.md`: `a7c4cb29271b9107ffa335cfbd864db8893f17a09406947f37f5bc21aed22e74`.
* `verify.js`: `43cef25b2852489e55644ba94f75afdf3a8492ab6065674f1df069823562cf67`.

I read the manuscript and checked the applicable assumptions and conclusions in its six pinned inputs. This uses those results, not a fresh proof of every cited predecessor. The main checks were as follows.

* **Deficit and trial domain.** The two-exception threshold from [S] is \(16+150=166\); the one-exception use of [C] is its collared block bound, not its label-count-dependent sufficient condition. In the deficit problem, padding allows wall-tangent first variations while the ordinary masses remain admissible. The convex-hull inequality has the correct sign for a minimum of the deficit from the lower envelope. I checked the disappearing-chart and cap-fit inequalities, the active-pair continuation to (5), and the use of the smaller-chamber pressure bound of [T].
* **Small chambers.** A complementary pocket off a single ordinary-free chamber cannot contain an ordinary sector connected to its collar. The innermost remaining arc gives the excluded circular disk or half-disk. For a two-sided cell, differentiation of the signed segment sum gives the claimed positive derivative on either side of the straight case; the reflected wall case forces equality and the whole-label cap. In the three-sided case, the third-center identity forces equal outer turns, including the separate zero-curvature case. Simplicity stops those turns before the second meeting of the outer circles. The chamber contains the half-lens area plus a strictly positive remainder.
* **Incidence and stress.** Euler with both collars gives \(v_0+b_0=2N+2-2d\), including any detached components. Saturation of all inequalities in (11) excludes detached networks, forces both exceptional labels at every triple and leaves just the two ordinary intervals per wall. The exceptional adjacency path then exhausts the network unless all cuts are strips. For this path the horizontal dilation and vertical test identities give the constant projected stress in (12). Cauchy–Schwarz and the positive-pressure size bounds cover both length ranges strictly.
* **Signed geometry.** The bottom chord's mean tangent angle and the nonzero center displacement force horizontal alignment. For each subsequent cell the angle-difference parameter has magnitude below \(\pi\), so its sine cannot vanish on another branch. The derivative numerator \(2F\cos(\beta-s)-4\cos\beta\) is strictly negative by (13). This forces the next angle even before knowing its sign; the positive turns then give that sign, with the top-wall case handled by its turn sum. The scaled stack has exactly \(k\) half-cells per label and the paired score at \(km,kn\). Constancy along the whole scale interval for \(k>1\) would violate the active-pair size bound.
* **Ends and equality.** The jump-free interval licenses the tapered dilation without touching any exceptional pieces there. In the compression and reflection step the two transformed lengths use respectively \(\sqrt{1+3\cos^2s}\) and \(\sqrt{1+3\sin^2s}\) in the original arclength parameters. Rationalization gives the claimed outside saving; the stem estimate and all four angular exclusions leave a strict saving. This is a feasible comparison, not an assumption that the compressed arcs remain circular. I also checked cap removal and the two possibilities for the residual exceptional mass, the equality cases after strict subadditivity across blocks, and the recovery of original labels from the carriers meeting the collars.

Literal Node replay completed successfully:

```
PASS: 46 exact rational guards
```

The rational guards check the Machin and trigonometric enclosures, chart witness and explicit margins including the folding table. They corroborate the analytic proof rather than certify the underlying topology by computation. Scope: exactly two arbitrary positive exceptional areas, at least two ordinary labels of normalized areas at least 166, free walls. No sharpness of that sufficient threshold or theorem for more exceptions follows.
