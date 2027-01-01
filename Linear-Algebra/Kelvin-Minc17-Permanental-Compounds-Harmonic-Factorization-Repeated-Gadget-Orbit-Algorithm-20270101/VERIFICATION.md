# Verification

Analytical proof: independent cold reviewers reconstructed the harmonic decomposition, signed pair-column cancellation, exact occupancy counts, arbitrary-ring polynomial identity, orbit multiplication count, gadget local matching coefficient formula and trace-resolvent multiplicity extraction. The orbit algebra is classical (Martin 1994, Green 1998); Lavi exact pure-block prior and Feinsilver–McSorley single-class prior are acknowledged.

Run:
```
python check.py
python gadget_check.py
```

Expected output:
```
PASS 159 exact integer characteristic polynomials; 1536 ambient dimensions in total, 537 harmonic sectors.
PASS 39 actual characteristic polynomials; total dimensions 424; orbit basis sizes 1164; triple contingency checks 38296.
```

Both commands were executed successfully in Python 3 + SymPy 1.14.0. The first builds actual permanental compounds for signed integer multiclass shifts and compares their exact expanded characteristic polynomials with the factorization. The second uses independently enumerated middle words to validate triple count coefficients, local matching expansion, exact trace recurrence and residue multiplicities; compares with actual signed gadget compounds for q=2, N=1..4 and all degrees. These examples supplement the analytic proofs and are not general exhaustive proofs. A separate independent reviewer also directly compared 1000 ambient entries, 222 orbits and 30 trace-power checks. No formal Lean compilation or external acceptance claimed.

