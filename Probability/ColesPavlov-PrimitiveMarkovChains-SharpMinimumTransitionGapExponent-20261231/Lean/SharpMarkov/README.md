# Sharp Markov gap: matching finite stochastic matrix family

The module verifies the actual family underlying the sharp minimum-transition exponent theorem motivated by Coles–Pavlov arXiv:2611.10951v1. For n=m+3 it works on Fin(m+3) with independently variable row parameters t_i (the row 1 parameter is ignored). All constants, parity, reset and progress destinations are literal functions on these states. The n=2 family is handled separately.

## Checked results

* `P` is precisely the source matching matrix: 0 goes to 1 or 2, 1 goes to 0, intermediate states progress or reset to the opposite-parity base, and the terminal state self-loops or resets. `row_sum` holds for all commutative ring parameters. For real constant parameter p∈(0,1/2], `stochastic_nonnegative` and `minimum_transition` establish actual row-stochasticity, nonnegativity, and minimum positive entry exactly p.
* `determinant_zero_when_parameter_zero` constructs the actual closed prefix and a nonzero parity-sign nullvector in that prefix of I+P whenever any active row parameter is zero. The block-triangular determinant is zero. `M_det_affine` proves literal determinant row-affinity, `det_factor_all` multiplies the active row factors by induction, and `det_all_one` computes the remaining coefficient 2 by the actual upper-triangular matrix obtained after swapping base states. Consequently `determinant_formula` proves det(I+P)=2∏_{i≠1}t_i over every commutative integral domain. `determinant_constant` gives 2p^(n−1).
* `p0_blocks` constructs the actual block decomposition at p=0 after reindexing the state type as Fin2 ⊕ Fin(n−2). `p0_charpoly` gives the characteristic polynomial (X²−1)X^(n−2), not merely an assumed eigenvalue list.
* `Walk` is the inductive walk relation using precisely positive matrix entries. `directed_diameter_upper` constructs a walk of length at most m+2 between every pair for 0<p<1. `diameter_witness` proves that every walk from state 1 to the last state has length at least m+2, and one of that length exists. Thus the positive-support directed diameter is exactly n−1. `primitive_walk` constructs a fixed-length walk of length 2(n−1) between every ordered pair using the terminal loop. `primitive_matrix` proves every entry of the actual 2(n−1)-th matrix power is strictly positive.
* `Ptwo_det`, `Ptwo_charpoly`, `Ptwo_stochastic`, and `Ptwo_primitive` verify the actual 2×2 family, determinant 2p, characteristic polynomial (X−1)(X+1−p), minimum p and positive square.

The continuity of roots and limiting eigenvalue ratio giving gap ∼p^(n−1) are in the paper, not formalized here. The universal sharp lower bound p^D/[450(D+1)^5], variance/phase argument, and mixing-time estimates also remain prose. This module proves the concrete matching family and exact determinant/spectral starting data, not the entire analytic theorem.

## Reproduce

Use Lean 4.30.0-rc1 (commit 714601ba) and built Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh`. This compiles the named source and independent importer in a fresh directory, checks 65 exact matching reports and rejects warnings/errors/nonstandard axioms. Author source compile exited 0 with 65 reports, standard axioms or subsets. No admissions or native_decide.
