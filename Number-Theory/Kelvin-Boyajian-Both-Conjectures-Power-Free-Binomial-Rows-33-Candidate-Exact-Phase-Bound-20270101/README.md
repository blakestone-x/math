# Both Boyajian conjectures on power-free binomial rows

We prove both open conjectures (2.2 and 2.3) in [Emily Boyajian, arXiv:2612.51156v1](https://arxiv.org/html/2612.51156v1) for every positive integer k. If f(k) is the largest row whose entries are kth-power-free, then the positive factor of f(k)+1 coprime to 30 is one of 1, 7, 11, 13, and f(k)+1 > 30^(k/2)/15. Both results have short analytical proofs, independent of the subsequent computations.

A fixed list of 33 rational candidates gives the exact maximum for every k using integer powers, with no floating-logarithm comparisons. A finite exact certificate over 7920 rational cells and 17 small witnesses strengthens the lower bound to f(k)+1 > 30^(k/2)/√33. The constant √33 is optimal in the unrestricted continuous phase relaxation, not proved optimal along the actual integer-k sequence.

Boyajian's criterion, prior floor and bounded-grid search, Farhi's binomial-row LCM identity, and Granville–Ramaré's squarefree case are expressly credited. No first constant-size algorithm, constant bit complexity, formal Lean verification or external acceptance claimed. Build paper.tex with pdflatex twice; run checker.py with Python 3.
