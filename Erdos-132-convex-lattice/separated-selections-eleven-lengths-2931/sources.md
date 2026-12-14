# Public inputs and replay for 2931

The first three inputs support the general finite theorem. The next three are needed only for its order-21 application. Pinned SHA-256 values checked on 2026-12-14:

* [1964](https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) (`dd15ef9299c08423f7ea41eeb47254804eee0bf633c5a7f3d6c1baf94404e0e7`): Original simultaneous diameter list and retention of both extremes at each fan.
* [2797](https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md) (`febc7130e42e40af67bd18c262a2d30f6cdd62205c999a2a164d23973c1ed996`): Part 1, short mixed unit support (uses no minimum equality).
* [2870](https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md) (`e6e4c0750a34206f7828faeb426bee9df8e29830691b3f9444c05997547af931`): Ordinary gap comparison, product weights and numerical lower endpoints, used with the direct charge for at least two component gaps.
* [2788](https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md) (`91dfae9e88d0a9fb0531f0c0f71f41d083e4534a1595642f9b772b3c3aaff51c`): Section 1, before the equality case: two-component order-21 forest, palette and displacement bound.
* [2795](https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md) (`a925a9b12fd222d22d0815866d3a3525a75dc985d022b3a63f7bd7ba603c105b`): Two-component common displacement in the order-21 application.
* [2803](https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md) (`2a1279a928a9473ed29639d7567cb9e3f8ce6bef42f311b01ec114b1190568c7`): Common span and true extreme-mate incidence in the same application.
* [2858js](https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/verify.js) (`6078642468936ac5dd9b638c13a31d3cd45a7c387329db8abd19662ec6296205`): Directed arithmetic origin.
* [2919js](https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/verify.js) (`d7a1df1eb3758a7c5b8cf8e948729aaca1f6ba3de646a27571b5493e2c61c896`): Adapted basic directed and disjoint-rank primitives. No five-path charts or assumptions enter this proof.

Use Node.js 20 or later and the standard library:

```sh
sha256sum -c 2931.sha256
node verify.js | diff -u replay.txt -
```

The inputs to each search are ordered as the diameter, the common end span and then the free spans in path order. All search boxes have closed endpoints; each bisection records two children, and total nodes must be twice the number of rejected leaves minus one. The geometry counter includes infeasible intervals, the angular budget and the original nondiameter bounds. The rank counter is for disjoint intervals of actual squared distances, using no restriction on the minimum.

Before each search a local arithmetic control uses diameter 1077/1000 and every span 289/1000, checking all path, chord and designated support enclosures. The number of disjoint squared-distance intervals found is 13 at five turns and 15 at six. These controls are local parameter tests, not assertions about completion by exterior components. No independent external review or priority is claimed.
