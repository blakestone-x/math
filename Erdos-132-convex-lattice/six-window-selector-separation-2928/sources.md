# Reproduction and public inputs for 2928

The six-window theorem and the no-cut corollary have different hypotheses. Only the single-selector part of the corollary uses the bare all-marked path, the pin count and the additional mixed partners. The proof and calculations make no assertion of external peer review, formal verification or priority.

Pinned public leaves, checked by SHA-256 on 2026-12-14:

* [1319](https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) (`2e4504f196917ba3f946919c36cf6dace9cae4f23f9616b3caab72cc294cc3ed`): Successive-rank bound applied at the actual rich minimum.
* [1964](https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) (`dd15ef9299c08423f7ea41eeb47254804eee0bf633c5a7f3d6c1baf94404e0e7`): Suppression of strictly intermediate true leaves and the original rotating diameter word.
* [2787](https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md) (`96ceb7acbc155f7d0c271e20419027da856647f6a159b13c17adf2be04d83515`): Theorem A, all short active chords are true sibling pairs.
* [2788](https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md) (`91dfae9e88d0a9fb0531f0c0f71f41d083e4534a1595642f9b772b3c3aaff51c`): Section 1 only: two-component reduction, original incidence identity and vacant-jump bound, before using minimum equality.
* [2795](https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md) (`a925a9b12fd222d22d0815866d3a3525a75dc985d022b3a63f7bd7ba603c105b`): Two-component common seam displacement and unique short rank.
* [2797](https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md) (`febc7130e42e40af67bd18c262a2d30f6cdd62205c999a2a164d23973c1ed996`): Parts 1 and 2: actual unit supports and supported mixed matching.
* [2803](https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md) (`2a1279a928a9473ed29639d7567cb9e3f8ce6bef42f311b01ec114b1190568c7`): Common span beyond the short band and equality at matched pivots.
* [2809](https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md) (`5fe83b615006b2b116b74c79ec89b9b4ce99aa282c6a20eeb7f679e62eb7fc7a`): True-leaf alternatives for a shared mixed minimum.
* [2812](https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md) (`eb52ba733dd471347c100fe5478e65acea3e604ccb9d60b782ff358f14ac116d`): Section 1, pin-independent original scale and angular budget.
* [2819](https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md) (`3e69306cbe6d1a13f6dc3aff2eec6072e9890f6ab4c2dd803480cddaa81ec3bc`): At least one pin is necessary here.
* [2870](https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md) (`e6e4c0750a34206f7828faeb426bee9df8e29830691b3f9444c05997547af931`): Section 1, gap and Ptolemy bounds; order-21 corollary, no-cut retained ceiling.
* [2919](https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/theorem.md) (`b9f8a5234927446d40b6dd16ef03e1b7195005c92f03fa6698af69c574ec56af`): Section 2, test M: local normals and pin-degree estimates only, with the bare hypotheses verified anew. Section 3: alternating three-vector identity. The five-vertex theorem is not applied.
* [2858js](https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/verify.js) (`6078642468936ac5dd9b638c13a31d3cd45a7c387329db8abd19662ec6296205`): Directed arithmetic origin.
* [2919js](https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/verify.js) (`d7a1df1eb3758a7c5b8cf8e948729aaca1f6ba3de646a27571b5493e2c61c896`): Adapted directed primitives, rotation of mixed witnesses and label-count method. The six-window profiles and saturated exterior test are separate.

Use Node.js 20 or later, standard library only:

```sh
sha256sum -c 2928.sha256
node verify.js | diff -u replay.txt -
```

The declared tree for each of the six modes starts at depth zero. The replay gives rejected-leaf counts for geometry (including domain, product and total-angle tests), disjoint squared ranks, and additional witnesses. The witness stage tests for an exterior edge in the four two-selection modes, or a pair of supported minimum matches in the two single-selection modes. A witness rejection means every necessary choice was excluded, not that just one choice failed.

**Local controls, not 21-site models.** Before searching, the program uses $D=27/25$, $x=33/100$ and the two free spans $35/100,37/100$ where applicable. It checks the five diameters, four spans and designated support and displacement identities in each mode, plus the three unit switches in each single-selector mode. No rank or complete-incidence claim is made for the control parameters.

To test the exterior subroutine in isolation, take eight artificial collinear anchors at first coordinates $jD/10$, $j=2,3,0,10,4,6,7,8$ in node order, with $D=11/10$, $m=1/10$ and a supplied short threshold $12/100$. The ten supplied squared slots are $m^2,3/100,6/100$, the five values $D^2(25+i^2)/100$ for $i=0,1,2,3,5$, and $1,D^2$. An exterior pair $(D/2,\pm D/2)$ gives the positive control using equal central slots and opposite signs. Removing the second slot exercises saturation of the eight high slots alone. The negative control replaces the five central values by $8,10,12,14,16$ divided by 100 while retaining $6/100$. These are tests of the exterior-distance routine only; the relations among anchors and the supplied short threshold are not required to obey the theorem.
