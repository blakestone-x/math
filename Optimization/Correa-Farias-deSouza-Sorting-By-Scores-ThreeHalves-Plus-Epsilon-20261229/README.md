# Sorting a sequence by scores: a 3/2+ε approximation

Corrêa, Farias and de Souza (2014, arXiv:1210.5955v2 §6 p.11) ask whether the general problem of minimizing the maximum contiguous subsequence sum admits a polynomial-time approximation better than two. For arbitrary rational inputs and every ε>0 the answer is yes: a (3/2+ε)-approximation, polynomial in input bit length and 1/ε. The proof transfers the classical 3/2 stock-size approximation (Kellerer–Kotov–Rendl–Woeginger 1998) using clipped negative entries, one distinguished virtual debit, small positive balancing fillers and a cyclic shift before decoding. This is not an exact factor-3/2 guarantee or a PTAS.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** three hard independent internal audits, no external peer review; priority provisional.

**Lean:** [Exact rational stock-size transfer](Lean/README.md) independently compiled, 38 theorems. Complexity and black-box stock solver remain prose.
