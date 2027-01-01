# Compressed routing catalogs for additive spanners

Greedy coloring of the intersection graph of translated quotient itineraries reduces the maximum-degree upper constants in our earlier two-additive product-spanner constructions:

- Binary cube: 2 ln 3.
- Products of arbitrary nontrivial connected factors with maximum degree ≤ D: 2D ln(2D+1).
- Hamming graph over q symbols: 2(q−1) ln(q+⌊q/2⌋), using an additional sign-pair reservation rule.

The constants are limsup bounds for maximum degree normalized by n/ln n, with fixed parameters. They are not claimed optimal. The earlier matching order lower bound remains.

Within the specific binary degree-two quotient model, one catalog per exact-data route and at least two actual coordinates per block, the catalog requires at least 3ᵗ divided by a polynomial in t. This matches the exponential base of the compressed catalog, but is not a lower bound for unrestricted additive spanners.

The complete proof is in [compression-companion.tex](compression-companion.tex) and [compression-companion.pdf](compression-companion.pdf). The [verification note](compression-VERIFICATION.md) explains independent analytic audits and prior scope. The earlier construction is pinned at [immutable companion family](https://github.com/blakestone-x/math/tree/68a0fcd11f12119109bae3d7f7f8141c2b5ef9cc/Graph-Theory/Kelvin-Nenadov-Sawhney-Sudakov-Wagner-Hypercube-Two-Additive-Spanner-Optimal-Order-20270101).

