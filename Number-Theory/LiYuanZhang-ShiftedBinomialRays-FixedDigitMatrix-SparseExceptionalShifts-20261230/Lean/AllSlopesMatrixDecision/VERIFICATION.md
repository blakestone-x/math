# Li–Yuan–Zhang exact general fixed-state shifted-binomial criterion

Source arXiv:2612.43690v1 §6 Problem 6.8; classical Lucas, finite automata and earlier own unit-coefficient theorem credited. This packet verifies the exact all-slope Sections 1–2 arithmetic criterion from our manuscript, not a complexity-theory or asymptotic growth claim.

Checked statements:
- LiAutomaton.run_digits: literal finite-state transition with signed carry t and residues w,z modulo A; both directions exact arbitrary digit-word numeric identities, with genuine carry bound and no assumed coprimality. State cardinal (2 max(A,b)+3) A². Every nonnegative integer has a base-p digit list for p≥2.
- LiAutomaton.zero_bounded: acceptance by a finite zero-input suffix is exactly finite precomputed predecessor reachability up to state cardinal (rather than the source's slightly tighter shortest-path bound S−1). Uses actual finite monotone set stabilization. This is independent of shift magnitude.
- LiAutomaton.matrix_criterion: actual product of finite 0–1 natural matrix entries applied to initial row and finite accepting-set indicator is positive iff an exact carry-free signed-digit representation A U−b V=value(input word), V of prescribed residue modulo A. Both directions, with finite padding.
- LiShift.choose_cf_all_iff: actual Mathlib choose(K+L,K) in ZMod p nonzero iff generic carry-free p digits for every prime p. LiShift.unshifted_block constructs a positive carry-free pair (b u,A u) without unit-coefficient hypothesis when p∤a=A+b, using order of a unit in ZMod a. Exact shift_from_congruence and high-digit append preserve correct integer shift even without coprime slopes.
- LiShift.signed_digit_criterion / all_shifts_matrix_decision: for all positive A,b, prime p∤A+b, arbitrary integer shifts c,d, any base-p digit list representing |δ| with δ=(A+b)d−bc, the actual binomial ray is not eventually zero mod p iff the fixed matrix criterion is positive. Original slope and residue c−d if δ≥0, complementary slope and residue d if δ<0, using actual complementary choose symmetry. An input digit list always exists.
- LiShift.one_nonzero_iff_not_eventual / nonzero_arbitrarily_large: one proper nonzero coefficient is equivalent to arbitrarily large proper nonzero coefficients, hence to non-eventual-vanishing. All sufficiently large integer indices are proper.
- LiShift.step_finite_digits / accepts_padding: every edge uses a search over the two finite digit alphabets, and appending input zeros preserves acceptance.

The separate LiBinary packet verifies the exact source (7,3,2) example and nonperiodicity. Sections 3 and 5 of the manuscript (power-sparsity, spectral growth exponent), bit-operation complexity, and exact enumeration runtime remain prose; no machine-model or novelty claim for prior methods.

## Exact artifacts and replay
Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; ordinary pinned dependencies including prebuilt Mathlib Lucas. Prior [published signed-ray modules](../../../Li-Yuan-Zhang-Shifted-Binomial-Rays-Unit-Coefficients-No-Vanishing-20261229/lean), unmodified Full.lean SHA 287e3e3602f045491be99ce7ad277c4b1d0264fd2bbc51942bcd5e0689b5e70b, Nonzero.lean SHA 4c0e4c000cb744ecab6674702caee597792d9359fe617c7cfc0241904a524f6e.
- LiAutomaton.lean 16890B SHA 71bca4c50079bebc383e818c2a0f5bcf037fa2af15c4f959ab2a8ead0f29a3e1
- LiShift.lean 15638B SHA 903b80bbce4a74e614f064d18dfc2f2a08a4132f9a61219b7fe66b94c6e916e8
- Check.lean 834B SHA a9099790a138a89429f260dd9039a923bdf78b50adff36b82b5c46b8a929bf66
- CheckShift.lean 801B SHA dd2953557798f514362b7d54cdabca3d650639dbc0175a34202c2e274c0eb7ab

Worker checked exact source modules in pinned stdin: 20+18=38 declarations, all standard axioms or fewer, no warning/error/admissions. Prior modules already independently built. Reproduction script fresh named modules plus separate importers; expected 76 matching reports. Coordinator independent portable build on 2026-12-30: EXIT 0, LiAutomaton 20 and LiShift 18 matching source/import declarations, 76 reports in all. No public CI assertion.
