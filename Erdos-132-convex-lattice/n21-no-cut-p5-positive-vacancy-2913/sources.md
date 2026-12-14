# Pinned sources and checks

Exact inputs compared on 2026-12-14, with SHA-256 of each cited file:

* [1319](https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) (`2e4504f196917ba3f946919c36cf6dace9cae4f23f9616b3caab72cc294cc3ed`): Rich minimum gives the ratio bound for the next larger distance.
* [1960](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) (`7f6e3aa1c37a6b4c1ce0770f9d4f8f614113ab288f470eecb8ee67d8ce3b0880`): Original word and switch terminology; not the cut theorem applied to a no-cut set.
* [1964](https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) (`dd15ef9299c08423f7ea41eeb47254804eee0bf633c5a7f3d6c1baf94404e0e7`): Original half-period and suppression of strictly intermediate leaves.
* [2787](https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md) (`96ceb7acbc155f7d0c271e20419027da856647f6a159b13c17adf2be04d83515`): Theorem A on short active siblings.
* [2788](https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md) (`91dfae9e88d0a9fb0531f0c0f71f41d083e4534a1595642f9b772b3c3aaff51c`): Section 1 original forest, ten-label, no-cut ledger and net vacancy bounds, independent of the later equality argument.
* [2795](https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md) (`a925a9b12fd222d22d0815866d3a3525a75dc985d022b3a63f7bd7ba603c105b`): Original two-component displacement and common span.
* [2797](https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md) (`febc7130e42e40af67bd18c262a2d30f6cdd62205c999a2a164d23973c1ed996`): Original two-component mixed support and matching, parts 1 and 2.
* [2803](https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md) (`2a1279a928a9473ed29639d7567cb9e3f8ce6bef42f311b01ec114b1190568c7`): Common span beyond the short band.
* [2812](https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md) (`eb52ba733dd471347c100fe5478e65acea3e604ccb9d60b782ff358f14ac116d`): Section 1 scale before using the no-pin condition.
* [2858](https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/theorem.md) (`a93383af56cc7ec9f3446a9439770c52674d0141751bcdebb1b02e0f7d7a6a62`): Earlier centered coordinates and fixed-point implementation.
* [2860](https://github.com/blakestone-x/math/blob/2dab8cb0261e6a15fc74626e159487f55244ea98/Erdos-132-convex-lattice/p5-two-pins-no-cut-small-span-2860/theorem.md) (`63483332c59cf09afbde53a12a77b13f0112d2c3998927219b8943d9a5778514`): Original no-cut incidence, centered frame and previously handled strict narrow case. Its positive-jump saturation for both jumps is not assumed.
* [2858js](https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/verify.js) (`6078642468936ac5dd9b638c13a31d3cd45a7c387329db8abd19662ec6296205`): Directed integer primitives adapted here, including sign-aware floors. The occupancy and witness tests here are different.

This is a no-cut result using the actual exposed home edge and the exterior active plus an ordinary isolate at one vacancy. It is not a cut-endpoint argument. The theorem and verifier are self-contained relative to the cited public inputs; neither depends on a separate occupied-case verifier. No priority or formal-verification claim is made.

From the packet directory with Node.js 20 or later, no external dependencies:

```sh
sha256sum -c 2913.sha256
node verify.js | diff -u replay.txt -
```

In each form the eight attempt counts are ordered by $K=P_0,P_1,P_3,P_4$, at each index positive then negative vertical offset of $T$ from $K$. The corresponding $H$ indices are $1,0,4,3$. The two circle intersections for $O$ are tested inside each call that reaches that stage.

The initial four controls test only local metric compatibility, not the existence of a full 21-site set with a positive vacancy. Take $D=27/25$, $K=P_0$, $H=P_1$, $T=K+(1/2,-\sqrt3/2)$, and the negative sign in the formula for $O$. Test adjacent, terminals at $x=9/25$ and at $x=\sqrt{D(D-1)}$, and split. In split mode a root in $[.41577,.41578]$ is certified by strict opposite endpoint signs of the continuous residual
$$
             2a\sqrt{1-a^2}-a-(D^2-1)/(2Dx),\qquad a=x/(2D).
$$
This enforces the bordering subangle $\eta=\alpha/2$. At each control all other displayed distances from $T,O$ to the home sites lie strictly between $w$ and one. Their combined lists already force at least 20, 21, 20 and 29 different labels, respectively. Neither the controls nor any comparison assuming $x\ne L$ restricts the main search.
