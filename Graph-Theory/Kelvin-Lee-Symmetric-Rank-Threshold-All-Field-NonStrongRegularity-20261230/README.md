# Symmetric rank-threshold graphs: all-field obstruction
For any prime power q, k≥2 and m=4k−1 or 4k, the graph on symmetric m×m matrices over F_q with edges joining differences of rank at least 2k+1 is not strongly regular. In particular it is neither positive nor negative Latin-square type. The result complements Jon Lee's affirmative m=3,4 cases in Section 6.3 of [arXiv:2611.12780v1](https://arxiv.org/abs/2611.12780).

**Priority:** the [Omega Institute theorem 1.2](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/SpectralGraph/LeePositiveLatinSquareType.html) already refutes the universal affirmative assertion using q=2,m=7,d=5 (Nov. 24, 2026). No first negative answer is claimed. We establish the uniform stronger failure of ordinary strong regularity across all higher dimensions in Lee's proposed family and every finite field. Schmidt's classical symmetric bilinear form association schemes, full spectra and trace-form distance codes are cited. We do not classify arbitrary rank thresholds outside this family.

The proof computes one character eigenvalue through cancellation of consecutive ranks, lower-bounds its magnitude above the Latin-square order plus one, and contradicts the Delsarte clique bound using a classical trace-form clique. This argument works unchanged in characteristic two.

- `manuscript.tex` / `manuscript.pdf`: self-contained theorem and proof.
- `checker.py`: exact finite-field rank-count and Fourier diagnostics, runnable with Python 3.
- `VERIFICATION.md`: scope of independent review and checker results.
