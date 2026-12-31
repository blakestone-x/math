# Verification and prior audit

Two nonauthor mathematical audits independently checked:
- exact construction, peripheral matchings and all cut contributions;
- all six vertices of the truncated ordered-count simplex and both concavity inequalities;
- exact Cheeger equality, efficient tight cover, and the 9/10 bound;
- tight-cover criterion, submodularity, first inadmissible union, complement size, integer rounding, and the strict n=3 endpoint of the universal theorem.

Both auditors independently enumerated all 616,665 nonempty admissible subsets in the same n=20, a=2, 100-edge cyclic-matching fixture. Counts overlap and must not be added. All feasibility and h=4 tests passed. The attached independent JavaScript checker reproduces the finite fixture (run `node checker.js`). One audit also independently checked the earlier n=10, 21-edge construction over all 637 admissible nonempty cuts, exact h=5/3 and efficient mass 8.

Source checked directly: MO506070 Conjecture B, Dec20 2025 correction, MSE5118288 exact floor conjecture, and the updated live LeftToSolve record. The older cached index falsely showed no solution, but the live record shows @chelindos-eng's December 24, 2026 merged PR347686, Lean accepted formal refutation, source-statement review pending. The prior n10 graph (universal apex, three triangles, connecting triangle) and ratio 24/25 are expressly credited. The new claims are the all-even-a quantitative family with ratio ≤9/10 and h→∞ and independent universal lower bound. Earlier DSM odd-order examples only address the no-floor inequality. No first-disproof or external acceptance claim.

The definitive proof is uniform analytic, not a finite computation. The new theorems have not been compiled in Lean; the cited prior formal refutation is external. 

