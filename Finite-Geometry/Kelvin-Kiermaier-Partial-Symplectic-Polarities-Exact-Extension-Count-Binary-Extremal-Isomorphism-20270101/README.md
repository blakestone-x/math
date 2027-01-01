# Partial symplectic polarities: exact extension counts and binary extremal isomorphism classes

For every partial symplectic polarity on an arbitrary domain of a finite projective space of even underlying vector dimension, this theorem gives the exact extension number. It first checks rank and coordinate support, then uses a gain-graph consistency test and one alternating-matrix completion formula. The procedure uses polynomially many field operations in the explicit input.

For the binary sharp-hole extremal problem explicitly left unclassified up to isomorphism by Kiermaier, we give an exact orbit criterion, Burnside formula, explicit representatives in ambient dimension six, and full automorphism groups. Nonextendable class counts in ambient vector dimensions 4,6,8 are respectively 1; 31; and 99,517,736,159. Almost all large-dimensional classes have ambient automorphism group of minimum order 2^(n−1), not trivial.

Source: [Kiermaier, Partial symplectic polarities, arXiv:2612.50408v1](https://arxiv.org/abs/2612.50408v1), Lemma 4.1, Theorem 4.2, Proposition 4.3 and Example 3.4. His sharp hole threshold, binary normal form, transposition example, and calibrated alternating reconstruction are prior and used, not claimed as new. Related binary reconstruction of Kurz, arXiv:2611.30333v1, is also credited. We give no new claim about existence of q-analogs of the Fano plane.

## Files

- paper.tex / paper.pdf: complete analytic proofs, exact enumeration table and limitations.
- extension-checker.js / extension-output.txt: direct all-field finite extension count diagnostic, including gain graph.
- burnside-checker.js / burnside-output.txt: exact symplectic matrix enumeration and integer orbit counts.
- orbit-checker.js / orbit-output.txt: complete quotient orbit masks in dimensions 2,4.
- VERIFICATION.md: reproducibility and evidence scope.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
