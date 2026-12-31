# Verification

Two independent mathematical reviewers reconstructed the complete construction and gave full passes. They checked the exact characteristic-dependent equation, branch-form existence over finite and infinite fields, geometric normality via the Jacobian and Serre criterion, grading and parameter sequence, Stanley's symmetric numerator criterion, the central residue sum, and the exact dip identities. Both the source Hibi–Miyashita latest version v2 and older relevant literature were checked.

The optional integer convolution checker, executed independently of the formal residue argument, returned:

```
PASS 594 families; 4752 central coefficients; 8316 symmetry comparisons.
```

It tests all s = 8,…,18, ℓ = 3,…,11, and degree choices valid in characteristics 0, 2, 3, 5, 7, 11. Its checks use BigInt exact integer arithmetic in a sliding-window product convolution. Neither numerical evidence nor the optional checker is used in the proof.

The classical antecedents are explicitly credited. No proof assistant compilation, peer review, or universal historical priority is claimed.
