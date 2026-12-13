# Proof and source ledger for the 13/25 manuscript

This is an integrated review draft of [the 13/25 theorem](https://github.com/blakestone-x/math/blob/aa72939d2b7e1405ad697fa7ccb87d7593063d73/Erdos-132-convex-lattice/rare-distance-13-over-25-growth-1842/theorem.md). All repository-specific steps are included in the manuscript. External results are cited in the text and listed in [the bibliography](rare-13-25.bib). The links identify provenance and permit comparison with the earlier proofs; the paper does not assume any earlier power bound for rare distances.

## Components

Each digest identifies the exact **source** file, not an excerpt or the resulting manuscript.

* **§§3–7, 11, parts of §§8–9, 15:** [Ordered pool, displacement packing, local parts, incidence bounds, shell pruning and one pin](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex). SHA-256 `80afbceb2132d69d9ace2a2ebfdbb0299d7a6471b38e5f195f095842f488a1db`.
* **§§8–9:** [Two-way confocal comparison](https://github.com/blakestone-x/math/blob/5959779a8660589a63602478d834edc25207ac32/Erdos-132-convex-lattice/two-way-confocal-comparison-1822/theorem.md). SHA-256 `055795749ac8a2f1684bcfd37e5fe4471ded2f62dae19b3a07361625f7363557`.
* **§10:** [Rotation energy on a common set of outputs](https://github.com/blakestone-x/math/blob/555da9d691062e9887c2e9ea64b8e1f726c7610a/Erdos-132-convex-lattice/large-core-rotation-energy-1835/theorem.md). SHA-256 `a30ce21fdeebf77fef14417e340403db6b8ea339d8adf78c4ea0c92539f48545`.
* **§12:** [A common-image pencil](https://github.com/blakestone-x/math/blob/c4a23213f95904d5c727acd3019a935863500a69/Erdos-132-convex-lattice/common-image-pencil-obstruction-1837/theorem.md). SHA-256 `6e954fb6b339808cbaa00cb61dfa9774b6f653edac7c8e312bbce2533e9dce9a`.
* **§13:** [The pinning argument](https://github.com/blakestone-x/math/blob/67f0312497165435a5771e98a5a0a066ec818266/Erdos-132-convex-lattice/adaptive-pin-rotation-frequency-1840/theorem.md). SHA-256 `ace3bc35b4e2a2415f529f8c07e2567efc7c9184a5661a180adb86323ec4cdb3`.
* **§§14–16:** [Application and optimization at 13/25](https://github.com/blakestone-x/math/blob/aa72939d2b7e1405ad697fa7ccb87d7593063d73/Erdos-132-convex-lattice/rare-distance-13-over-25-growth-1842/theorem.md). SHA-256 `cb7279f07f963f11e58a765f9115ac0980ef1f9bb43c0abcafca1e0425833472`.
* **Appendix A:** [The heavy-circle theorem](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md). SHA-256 `cb09baee82e6624a6e75ba24291e73ca35bc261e269989a2c5fc03a66ea14eef`.
* **§13 and Appendix B:** [Endpoint clarification for the ordinary pinning bound](https://github.com/blakestone-x/math/blob/d31dd1bfb1a0dadeec251fa5d4510e476ec2c6c1/Erdos-132-convex-lattice/adaptive-pin-rotation-frequency-endpoint-note-1851/erratum.md). SHA-256 `73732fd0e20195b4cf48a4dd83f0a26defc3d03d21c3544d38b9505d750031cc`.

## Reading the transfer

* §§3–7 use the original padded degree bound, translation packing, local rank windows, incidence bounds and **first**, uniform circle estimate. The values here are $\alpha=13/25$, $\beta=.004$, $G=.5222$, two widths $.0905,.275$ and upper cutoff $.751$. The upper cutoff follows from Appendix A. No restriction of the anchor pool at exceptional centers is required.
* §§8–9 give the comparison both ways between a test point and a possible opposing triangle. With the first triangle, test and admissible local conic fixed, at most one noncongruent opposing shape yields the same record. The line case, point weights and geometric degeneracies are treated in the manuscript.
* In §§10–13 a common subset restricts **output tests**, not potential anchors. The family used for a frequency estimate may be trimmed further; its original count and relative union exponent remain those of the layer in §§15–16.
* The ordinary argument in §13 uses [the endpoint clarification](https://github.com/blakestone-x/math/blob/d31dd1bfb1a0dadeec251fa5d4510e476ec2c6c1/Erdos-132-convex-lattice/adaptive-pin-rotation-frequency-endpoint-note-1851/erratum.md). The second comparison in $\Lambda>Q_0+E/2\ge\max(1/3,2E,F(G))$ can be equality when $E=0$ and $Q_0=F(G)$. The first comparison is strict, so the required strict bound on $\Lambda$ follows. Nothing in the statement or arithmetic changes.
* §§14–16 specialize the two frequency bounds, divide placements by shape and by multiplicity, and contradict the lower bound for the **original** layer. The eight-pin margins, continuous condition and both affine pieces of the final comparison are checked in [verify.py](verify.py). The [earlier 251/500 estimate](https://github.com/blakestone-x/math/blob/142cfc7aa43011a9eda690419ed820ff6274bdcc/Erdos-132-convex-lattice/rare-distance-251-over-500-growth-1827/theorem.md) is background, not an input.

## Files

SHA-256 digests of the review artifacts. The script and replay are unchanged from the 13/25 theorem packet; the bibliography is unchanged from the earlier square-root manuscript.

```text
a9431cedb28bbeb1e2337f5efaccd2416344a8e79a2eef59ff3574832f521827  rare-13-25.tex
ba347a52190259cbbeb5ae2db29daa9449a5f02bd63de33343828d23ed732eb7  rare-13-25.pdf
03a6bfa4d9c4adce45ff87ae084b12ddca6a70d63192109e3ba49131eb15a428  rare-13-25.bib
e09dba6501ab1d8d44a18d7c1e754bf6b8a8b104068dba5982d22f6160eb8b4e  verify.py
8e495e8ab92be9014ff667d10e1b00cc5daffe3f43c5bdf4d20cae26f3beb4f3  replay.txt
```
