# Ordinary diamond: exact quenched transfer and a certified dimension enclosure

This is an exact computational supplement to the strict-regime dynamical-percolation theorem for the ordinary diamond hierarchical lattice. See [lemma.md](lemma.md) for the mathematical transfer derivation, uniform strict-regime bound, deterministic finite-block Lyapunov bracket, and optional strict Jensen comparison with annealed growth.

For standard path orientations, the interval certificate gives
`0.818288971678561 ≤ dim_H T ≤ 0.835306483813716`
when the companion sharp quenched dimension theorem is applied. The numerical enclosure is orientation-specific; the strict existence bound itself holds for every fixed attachment orientation.

## Reproduce

```sh
g++ -std=c++17 -O3 certify.cpp -o certify
./certify 26
```

The program enumerates 33,554,432 symmetry representatives with exact signed 128-bit interval arithmetic, including the logarithms; no floating point is used. It also supplies a rational Perron upper bound to tighten the final interval. The exact run output is in [certificate-26.txt](certificate-26.txt). Compiler assertions check the critical arithmetic inequalities and potential overflow before large products.
