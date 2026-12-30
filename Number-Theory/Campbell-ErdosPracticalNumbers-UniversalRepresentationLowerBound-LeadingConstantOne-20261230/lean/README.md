# Lean verification: Campbell practical-number lower-bound finite core

Companion to the strengthened universal lower bound in John M. Campbell, arXiv:2612.01830v1. The source proves divergence and a universal coefficient 1/128; the research manuscript improves the lower coefficient to 1−o(1). This formalization checks the substantive finite analytical and combinatorial parts of the sharpening, not the full number-theoretic asymptotic theorem.

## Actual checked finite dual

The objects are arbitrary real sequences on the natural numbers and literal finite sums over `Finset.range`. Given counts r_i, envelope W_i and suffix lower bounds t_j−E ≤ sum_{i≥j} r_i W_i, the weighting identity uses u_0=0 and u_{i+1}=1/W_i. It proves exactly

    sum_j (u_{j+1}−u_j) sum_{i≥j} r_i W_i = sum_i r_i.

The kernel checks triangular finite-sum interchange, exact summation by parts, weight nonnegativity from positive nonincreasing W_i, and the resulting lower bound. When t_{j+1}=q t_j, the finite lower bound is

    (1−q) sum_{j=0}^{N−1} t_j/W_j + t_N/W_N − E/W_N ≤ k.

`geometric_suffix_majorant_bound` furthermore starts from a sequence D_i≤W_i (and nonnegative r_i), so the replacement of the source logarithmic divisor count by a positive majorant is explicitly justified.

## Actual truncated subset count

For an arbitrary finite set S of distinguishable objects, `truncated S K` is the literal powerset of S filtered to subsets of cardinal at most K. `truncated_weight_bound` proves

    |truncated S K| z^K ≤ (1+z)^|S|,  0≤z≤1.

The proof uses finite sums over actual subsets, not a numerical counting assumption. `log_truncated_bound` chooses z=K/|S| and proves

    log |truncated S K| ≤ K(1+log(|S|/K)),

for 1≤K≤|S|. `entropy_envelope_mono` proves monotonicity of the continuous function x(1+log(U/x)) for 0<x≤U by an elementary logarithm inequality; `log_truncated_rounded_bound` proves the floor-error-free extension from integer K, M=|S| to upper bounds R≥K, U≥M with R≤U. This is the precise bounding step used for distinguishable large-prime occurrences in the manuscript. The mapping of actual integer divisors to such subsets remains prose.

## Actual source logarithmic mesh

The final theorem `exact_source_mesh_lower` specializes the general finite dual to the manuscript's exact functions

    T_j = X exp(−1−jη)
    W_j = T_j(4+jη)/(L−1−jη−2log L)
    B_j = (L−1−jη−2log L)/(4+jη).

Here X>0 and η>0, L−2log L+3≥0, and the denominators L−1−jη−2log L are at least 4 over the entire finite mesh. The proof establishes W_j>0 and W_{j+1}≤W_j by explicit exponential inequalities, T_{j+1}=exp(−η)T_j, T_j/W_j=B_j, and the exact finite logarithmic lower bound by telescoping:

    (L−2log L+3) log((4+Nη)/4)−Nη ≤ η sum_{j=0}^{N−1} B_j.

In place of a continuous integration assumption, this uses the individually checked inequality log(x+η)−log x≤η/x and a finite induction. The final checked bound from the suffix inequalities, nonnegative r_j, D_j≤W_j, and total count at most k is

    [(1−exp(−η))/η] *
       [(L−2log L+3)log((4+Nη)/4)−Nη] + B_N−E/W_N ≤ k.

This is the manuscript's principal new finite weighted-suffix/mesh estimate, with all positivity and monotonicity explicit. It does not assert by itself the asymptotic practical-number result. The source Lemma 2 extracting the simultaneous suffix inequalities from practical-number representations, the small-prime count, the actual divisor-occurrence encoding, and the final L→∞ estimate with η=1/log L and N chosen by a floor remain prose. Campbell's source arguments are credited.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, all manifest dependency revisions exact. After normal pinned dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script compiles the actual source into a new temporary build directory and separately imports and checks the 23 reported theorems. It rejects warnings/errors, dependency mismatches, unexpected axioms, and nonmatching or duplicate source/importer reports. The original pinned exact source run returned exit zero with 23 standard-or-fewer axiom reports and no warnings. Independent fresh module/importer verification is performed before release.
