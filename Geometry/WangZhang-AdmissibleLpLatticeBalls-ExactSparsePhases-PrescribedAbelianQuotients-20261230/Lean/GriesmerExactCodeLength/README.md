# Exact Griesmer code-length theorem

This package formalizes the finite binary linear-code component of the sparse lattice-ball phase, using actual submodules of `Fin N → ZMod 2` and Hamming weight. 

- Classical Griesmer lower bound for every binary linear code, all ranks and positive minimum distances.
- Repeated-simplex attainment when `r > 0`, `D > 0` and `r - 1 ≤ ceil(D / 2^(r-1))`.
- Exact feasibility at arbitrary length in this range, including an actual nonzero minimum-weight codeword at the optimal length.

The bound and repeated-simplex construction are classical Griesmer and Solomon–Stiffler results. The lattice-geometric identification and asymptotics are in the accompanying [paper](../../README.md).

## Reproduction

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Set `HONG_ZHAO_SOURCE` to the existing pinned [HongZhao.lean](https://github.com/blakestone-x/math/blob/439b71178760630e03b73e707ed70e3217fc2a69/Number-Theory/HongZhaoQi-BinaryElementaryGroups-ExactModularHoleInvariants-DivisibleCodes-20261230/Lean/NonzeroModularHoles/HongZhao.lean), set `MATHLIB_ROOT` and optionally `LEAN_BIN`, and run `bash build.sh`.

The principal declarations are `griesmer_bound`, `griesmer_attainment`, `exact_griesmer_feasibility`, and `griesmer_exact_minimum`. See [verification](VERIFICATION.md) for the reproducibility record.
