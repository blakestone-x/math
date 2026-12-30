# Exact exponent-two lattice phase

An actual real-coordinate additive subgroup containing the integer lattice, with quotient exponent dividing two, is exactly the Construction-A lattice of a binary linear code. The quotient is genuinely additively equivalent to the code and has index 2 to the code's rank. Distinct lattice points are separated by at least one half in some coordinate.

For the closed unit ℓp power ball, admissibility (only zero and the signed coordinate vectors) is equivalent to every nonzero codeword having Hamming weight greater than 2^p. For p ≥ 1 this is the source's norm ball; the power-sum formulation holds for all positive p. With D = floor(2^p)+1, the final theorem `BinaryLattice.exact_exponent_two_griesmer` is exact feasibility of an index-2^r admissible subgroup at dimension N iff the Griesmer bound is at most N, in the stated repeated-simplex attainment range r−1 ≤ ceil(D/2^(r−1)).

This proves the actual exponent-two portion of the [lattice-ball phase paper](../../README.md), using classical Construction A and [Griesmer code length](../GriesmerExactCodeLength/README.md). Other quotient types remain outside this formal theorem.

## Reproduction

Run `bash build.sh` with Lean 4.30.0-rc1, Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, `GRIESMER_DIR` pointing to the sibling proof directory and `HONG_ZHAO_SOURCE` pointing to [HongZhao.lean](https://github.com/blakestone-x/math/blob/439b71178760630e03b73e707ed70e3217fc2a69/Number-Theory/HongZhaoQi-BinaryElementaryGroups-ExactModularHoleInvariants-DivisibleCodes-20261230/Lean/NonzeroModularHoles/HongZhao.lean).

The exact source hashes and reproducible kernel replay record are in [VERIFICATION.md](VERIFICATION.md).


## Complete finite sparse phase and uniform maximum-index theorem

The additional modules establish the exact sparse quotient classification for every p ≥ 1, when N ≤ 2·2^p−1: **any** admissible finite-index integer overlattice is a binary Construction-A lattice, without assuming an exponent-two quotient. The exact index/code correspondence holds at every rank. Odd prime orders and order four are excluded by actual centered residue norm inequalities.

For every δ ∈ (0,2) there is a threshold P ≥ 2 such that whenever p ≥ P and N ≤ (2−δ)2^p, the maximum possible finite index is attained and equals 2^r, where r is the greatest rank satisfying g_r(D(p)) ≤ N, with D(p)=floor(2^p)+1. This is the literal maximum-index theorem `UniformLattice.sparse_uniform_maximum`, including rank zero and every finite quotient type; the repeated-simplex copy-count condition is proved automatically in this uniform range.

Run `bash build-complete.sh` with the same pinned dependencies. It replays all five named source modules and independent importers: 93 declarations in this lattice packet, including the previous 39, in addition to the separate 43-declaration Griesmer packet. See [complete verification](VERIFICATION-COMPLETE.md). The fixed-p normalized-limit problem and prescribed-group asymptotics remain outside this proof.
