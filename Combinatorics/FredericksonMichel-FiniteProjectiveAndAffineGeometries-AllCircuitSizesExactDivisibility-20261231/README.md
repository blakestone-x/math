# Every circuit size in all finite projective and affine geometries

For every finite projective geometry PG(n−1,q), a partition into circuits of a prescribed common size k exists exactly when 3≤k≤n+1 and k divides (q^n−1)/(q−1). One circuit and translates by a subgroup of the Singer cyclic group suffice. For AG(n,q), the exact criterion is 3≤k≤n+2 and k divides q^n; additive subgroup translates suffice.

This extends the [companion maximal-circuit theorem](https://github.com/blakestone-x/math/tree/3972d1beb8a43df0be19504ee7661537c1201fdc/Combinatorics/FredericksonMichel-FiniteProjectiveAndAffineGeometries-HamiltonCircuitExactDivisibility-20261231) to all smaller lengths, using elementary Gauss and Jacobi sums and twelve exactly verified finite certificates. The affine proof is entirely constructive. The original Frederickson–Michel primitive-prime binary theorem and classical binary line spreads are credited, not claimed again.

Run `python check.py` from this directory to check all twelve projective exceptions (only Python standard library). `field.py` supplies exact arithmetic, `certificates.json` the witnesses, and `generate.py` the optional fixed-seed discovery script.

- [Lean 4: complete affine all-size divisibility theorem](Lean/AffineCircuit/README.md), including actual disjoint covering and minimal affine dependence. [Lean 4: complete projective all-size divisibility theorem](Lean/FourierTriple/README-Hamilton.md), including all 17 Hamilton exceptions and the actual unconditional `projective_all_iff`.
