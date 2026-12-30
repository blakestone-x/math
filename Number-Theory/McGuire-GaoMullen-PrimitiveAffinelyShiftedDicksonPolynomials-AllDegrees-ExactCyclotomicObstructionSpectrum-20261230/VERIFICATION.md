# Verification and scope

Two independent cold mathematical reviews (root and prior reviewer) returned HARD PASS on the full 11,532-byte affine classification, including admissibility, overlapping zero orders, all exceptional power cases, and the primitive indicator. The independent source review confirmed the exact Fu–Wan arXiv:1303.3650v3 Theorem 4.5 hypothesis. Classical Gao–Mullen, JNT 49 (1994), DOI 10.1006/jnth.1994.1086, and McGuire arXiv:2612.07665v1 Theorem 1.1 are credited. Focused source, historical, own repository and live 14,045-entry WRS exact gates found no matching full affine primitive classification as of 2026-12-30. This is bounded prior-art screening, not a claim of exhaustive literature knowledge.

The finite prime-field diagnostic uses exact polynomial gcd, Frobenius powering and order tests; it verifies the irreducibility counts, quadratic phase and lack of primitives in forbidden phases. It is a sanity check, not an assumption of the proof. Run: python check.py (Python 3 with SymPy). Its output is check-output.txt.

The positive phases assert explicit asymptotic counts, not finite-q positivity for all parameters. The degree-two case is outside scope. No claim of a new irreducibility classification or of solving an unrelated primitive polynomial conjecture.
