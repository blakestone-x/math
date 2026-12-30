# Li–Yuan–Zhang exact (7,3,2) all-shift exceptional classification

Source arXiv:2612.43690v1 §6 Problem 6.8 and Proposition 6.5. Prior own unit-coefficient theorem and its general carry-free and Lucas append lemmas are credited. This packet verifies the nonunit source example exactly. No novelty claim for Lucas, finite automata, or prior unit result.

Checked main theorems:
- LiBinary.exact_bad_iff and exact_explicit_Bad: integer signed-base-2 digits {0,4,−3} represent all integers EXCEPT {2,3} ∪ {3−2^j:j≥1} ∪ {3+3·2^j:j≥0}. Actual inverse-digit parity and spacing-two pair characterization, finite core and well-founded absolute-value descent.
- LiBinary.binary_choose_cf_iff: actual Mathlib binomial coefficient choose(K+L,K) nonzero in ZMod 2 iff actual binary CarryFree K L, with Lucas congruence in both directions.
- LiBinary.all_exceptional_shifts: for every integer c,d, actual shifted binomial choose(7n+c,3n+d) is eventually identically zero mod 2 (literal all sufficiently large proper integer indices with natural top/bottom) iff δ=7d−3c belongs to the explicit exceptional set. Every other shift has arbitrarily large proper nonzero coefficient, from explicit carry-free 3,4 block appended high. No unit-coefficient assumption for the actual source example.
- LiBinary.bad_not_eventually_periodic and fixed_c_two_not_eventually_periodic: for every positive natural period P and tail cutoff N, there is an integer d≥N such that the fixed-c=2 shift is eventually zero but d+P is not. Uses actual positive branch residue modulo seven at j=3k+2 and unbounded successive gaps. Thus even a single fixed-upper-shift exceptional set cannot be given by any finite periodic congruence union, even allowing arbitrary finite prefix exceptions.

The general all-slope digit-matrix criterion, power-sparsity and logarithmic growth exponent remain prose; no formal claim about those parts. Exact Θ(log X) counting corollary also prose.

## Reproduction
Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, ordinary pinned dependencies and Mathlib Lucas module prebuilt. Previous exact public Full.lean SHA 287e3e3602f045491be99ce7ad277c4b1d0264fd2bbc51942bcd5e0689b5e70b, Nonzero.lean SHA 4c0e4c000cb744ecab6674702caee597792d9359fe617c7cfc0241904a524f6e, from [the prior signed-ray Lean packet](../../../Li-Yuan-Zhang-Shifted-Binomial-Rays-Unit-Coefficients-No-Vanishing-20261229/lean). Rebuild these from unmodified pinned sources, then LiBinary.lean and independent Check.lean. No unit-coefficient theorem is applied to the nonunit case, only previously proved generic Lucas, carry append and integer shift arithmetic.

LiBinary.lean 18483B SHA256 4c9dfa3cb3bf35401d8c90c95a34e661092d352948127e807432b68cbd172926. Check.lean 1475B SHA256 84e14e66b662b60f1b628626784216976264307c1225b1501a682759be09c5a8.
Worker exact pinned source replay EXIT0 39 theorem reports, permitted standard axioms or subsets, no warning/error/admissions. Coordinator independently recompiled the pinned prior sources and the full portable build on 2026-12-30: EXIT 0, 39 source declarations and 39 identical independent importer axiom reports. Only standard axioms or fewer. No public CI assertion.
