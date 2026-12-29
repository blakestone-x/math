# Independent alternative checks

- From the paper directory, run `node science-audit/alternate-module.js verify.js` for a different exact free-plus-torsion closure method using the primary verifier's transition representation. All accepting outputs vanish, with 35 scalar mod9 generators, 120 cross generators split 43/36/41 and 1,080 cross transitions.
- `node science-audit/direct-contractions.js verify.js` independently computes finite polynomial recurrences and Mahler coefficient contractions and compares them to the weighted representation (101 scalar cases, 845 cross cases).
- `python science-audit/direct-determinants.py` (requires NumPy) independently computes 299 direct Hankel determinants for orders 2–300 using exact modular elimination with pivot valuation. No source verifier imported.

These finite samples are corroboration only. The free-plus-torsion closure is an all-word check; the separate Python/SciPy verifier in independent-audit also independently reconstructs the transition matrices and continued fraction. All scripts were executed successfully; internal mathematical verification is not external peer review or kernel-verification of the concrete automata.
