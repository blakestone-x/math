# Optimal-order two-additive spanners of general Cartesian products

Let Xₙ be the Cartesian product of n arbitrary nontrivial finite connected graphs, each of maximum degree at most a fixed D. We construct a spanning subgraph with distances at most the original distances plus two and maximum degree O_D(n/ln n), independently of the sizes and diameters of the factors.

For every fixed integer K ≥ 2, the optimal maximum degree is Θ_D,K(n/ln n). The normalized lower and upper limits lie between 1/K and 2D ln((D+1)(2D+1)), respectively, uniformly in the factors. These constants are not asserted optimal.

The construction uses tree-parity control syndromes and proper colors of data factors. Full coordinate lines in a block-sum quotient permit actual factor geodesics, including zero-net-color walks with a deferred final edge. There is at most one temporary control change and its reversal.

The color-hub selector is established prior in Fertin–Liestman–Shermer–Stacho (2005), and block-sum projection is credited to Asensio–Filmus–García-Marco–Knauer. The result extends the binary and Hamming companions to factors of unbounded order and diameter. No one-additive, minimum-edge, growing-degree, fault-tolerance, or optimal leading-constant claim is made.

- Complete proof: [product-companion.tex](product-companion.tex) and [product-companion.pdf](product-companion.pdf)
- Audit and optional diagnostic scope: [product-VERIFICATION.md](product-VERIFICATION.md)

Earlier [Hamming-graph companion](https://github.com/blakestone-x/math/blob/da27b15659ddc27064227fb21a6030a869ffe7ee/Graph-Theory/Kelvin-Nenadov-Sawhney-Sudakov-Wagner-Hypercube-Two-Additive-Spanner-Optimal-Order-20270101/qary-README.md) (immutable version) gives the sharper complete-factor lower constant (q−1)/K.


- Run `node product-checker.js` to reproduce the exact finite route diagnostic in `product-output.json`.
