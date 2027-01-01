# Full Dugan–Park–Selover Rajchgot rationality conjecture

For all fixed nonnegative i,j the exact counting series V_(i,j) of permutations with raj−inv=i and raj−maj=j has an integer numerator over (2x−1)^(i+1)(x−1)^j. This proves arXiv:2612.29788v1 Conjecture 5.11 / Eq. (25) (author PDF; Eq. (6) in experimental HTML), also formalized as the research-open theorem polynomial_numerator in Formal Conjectures PR #12713. The proof uses the source insertion lemma, late-maximum exclusion, protected decreasing-run pumping, and direct free suffix counting. It is analytical, not a Lean formalization and not based on rational coefficient guessing. External review and exhaustive priority certification remain pending.

Build paper.tex with pdflatex twice. Run node checker.js for dependency-free exact bounded diagnostics. The analytic proof applies to every i,j and arbitrary permutation length.


[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
