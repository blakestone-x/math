# Mahler rectangular squarefree sieve: exact arithmetic and counting (Lean)

This formalization covers the finite arithmetic of the rectangular squarefree sieve used in the unconditional Paudel–Petersen–Wang even-degree Mahler-density result.

## Main checked statements

- `pell_box_card`: for every positive integers B,d, odd B, and real X>0, at most two distinct integer pairs (A,p) with A,p>0, A odd, X≤A≤2X and A²B−4=dp² occur in any finite set. This proof needs neither squarefreeness, coprimality, number fields, nor a unit-ideal theorem.
- The replacement elementary proof constructs α=(BA+p√(Bd))/2 and β=(BA−p√(Bd))/2, proves their norm B and positivity, and proves the ratio trace α₂/α₁+α₁/α₂=(BA₁A₂−dp₁p₂)/2. Oddness of A,B and the equation forces d,p odd; the trace is literally an integer. A strictly increasing α-ratio is >2. The interval bound BA/2<α<BA excludes three.
- `large_square_divisor_pairs`: for every finite set of integer pairs (A,B) in [X,2X]×[Y,2Y], A,B positive odd, Y≥1, X,P>0, for which A²B−4=dp² with positive integers d,p and p≥P, its cardinality is at most 32X²Y²/P². The proof chooses witnesses, proves an injection into quadruples, proves d≤8X²Y/P², bounds actual finite fibers by two and counts the rectangular integer choices. This is a uniform exact bound for the large-divisor sector, with no primality assumption on the large square divisor.
- `prime_square_good_count`: for every odd prime p≥3, exactly p⁴−(2p²−p) ordered pairs over the actual ring ZMod(p²) satisfy B≠0 and A²B≠4. The proof gives an explicit finite-ring equivalence from R ⊕ Rˣ to the bad pairs over any finite nontrivial commutative ring with unit right-hand side, then specializes the unit count to Euler's totient.
- `quadratic_sieve_root_card`: for every odd prime p≥3 and arbitrary integer B, at most two residues x∈[0,p²) satisfy p² ∣ x²B−4. The proof derives the two-sign congruence directly by prime divisibility, without an assumed Hensel lemma.

The prime-counting estimates, CRT density limit, Mahler measure and field discriminant estimates, and realization of the continuous exponent interval remain mathematical prose. The Lean statements establish the finite arithmetic and large-square-divisor counting mechanism but not the full number-field theorem.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. With a built checkout including Mathlib.Tactic, set MATHLIB_ROOT and LEAN_BIN and run `bash build.sh`. It compiles a named module and fresh import-only checker, confirms exact hashes and compares 30 reports. Author source pass exit 0, no warnings; axioms restricted to propext, Classical.choice, Quot.sound, or fewer. No sorry or native_decide.
