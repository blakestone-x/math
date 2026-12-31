# Optimal positive bases of size 2n−3

For every n ≥ 6, a positive basis of 2n−3 unit directions has cosine measure at most **1/√(n+6)**. The only equality configurations are three regular triangles and n−6 antipodal pairs in mutually orthogonal subspaces.

This is the full size 2n−3 of [Hare–Jarry-Bolduc–Planiden's conjecture](https://arxiv.org/abs/2612.30920v1), following our [full size 2n−2 theorem](https://github.com/blakestone-x/math/tree/10388b5b5b88192830637efc3295d6bef41e9c4a/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/Full-Size-2n-Minus-Two-Sharp-Cosine-Measure). It supersedes the explicit unresolved three-shared mixed-angle case in the [preceding structural partial](https://github.com/blakestone-x/math/tree/7ec2e394227deda0c8571607166d702b12f9114f/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/Full-Size-2n-Minus-Two-Sharp-Cosine-Measure/Next-Size-2n-Minus-Three-Structural-Partial). For n=6 the size is n+3 and is already covered by [Mingchang Liu, Hexagon 2612.04835v1, Theorem 1.3](https://hexagonmath.org/pdf/2612.04835v1). The additional unconditional positive-basis size family is n≥7, with priority qualified.

The proof uses normalized Gale structure, a pointwise crossing-group extension, and Liu's centered cone-volume trace law on selected cores. Two exact four-variable interval certificates exclude coincident active minima and distinctly selected cores with an additional crossing cutter. Both pure analytic and finite rational steps are explicit in the manuscript.

## Reproduce
Run `node verify-distinct-cut.js` and `node verify-coincident.js` with ordinary Node and BigInt support. The previous all-angle two-shared checker is in the pinned full size 2n−2 packet. See VERIFICATION.md for exact terminal counts.

## Scope and prior
This is a theorem for every **positive basis** at this size, not arbitrary potentially redundant spherical coverings or other remaining sizes. The earlier direct-sum and convex-hull shifted bounds in [Evidence Press, Nov 15 2026](https://doi.org/10.5281/zenodo.24242263) and Liu's centered cone trace law (Eq. 4.1, §2) are expressly credited. No external peer review or absolute originality claim.
