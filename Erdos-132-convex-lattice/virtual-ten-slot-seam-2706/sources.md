# Provenance and exact replay (2706)

Run standard-library Python 3.10 or later, with assertions enabled:

~~~sh
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
~~~

This is a finite proof check, not sampling. The coarse proof itself forces $M\le17$ before the flank argument is applied. The code asserts this for **every** surviving word and has no earlier upper cutoff for $M$. The local proofs work with $n-2\ge19$ actual records, not a restriction of the input to an arbitrary set of 21 points. Rank 7 need not be actual, but it is at least the third-largest actual rank, and the shortest actual rank remains the shortest padded rank.

Checked 2026-12-14. The mathematical inputs, both used only in their all-order forms:

* [2199](https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md), forest and low-deficit reduction, SHA-256 35bd353d85de4340a40aa34e16ff03ece6af737db19cdc122cb0d00374e51411.
* [1319](https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md), successive ratios above actual rich distances, SHA-256 2e4504f196917ba3f946919c36cf6dace9cae4f23f9616b3caab72cc294cc3ed.

The method is the radial-word test of [2695](https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md), the ordered flank argument of [2420](https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-four-components-selected-seam-2420/theorem.md), and the ten-rank combination in [2699](https://github.com/blakestone-x/math/blob/82aa43ea9b84f57c7e17f1e12e81e693ee0d17a6/Erdos-132-convex-lattice/twentyone-four-component-selected-seam-2699/theorem.md) (SHA-256 6852ff454525452a4d1a883c21d9b6dafbee9d29890070a2e23e3a70bc8c22de). Compare its [JavaScript checker](https://github.com/blakestone-x/math/blob/82aa43ea9b84f57c7e17f1e12e81e693ee0d17a6/Erdos-132-convex-lattice/twentyone-four-component-selected-seam-2699/verify.js) (SHA-256 5ec9dd997d04fc14e7be8b1758276dc5a11f7161980dc5cf066e6e8b284176d7). The Python implementation here enumerates all two-link paths explicitly, uses integer arithmetic throughout, and does not invoke any of these narrower theorems as a black box.

This is a scope extension within a research program. No historical priority, formal verification, external review, or resolution of unrestricted [Erdős problem 132](https://www.erdosproblems.com/132) is claimed.
