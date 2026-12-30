# Two-sided matching-planarity belongs to XNLP

The two-sided recognition problem for 2-layer k-matching-planar graphs
belongs to XNLP, and hence XP, parameterized by k. This affirmatively
answers the XP part of Question 1 of Odak--Rollin--Scheele
([arXiv:2607.19981v1](https://arxiv.org/abs/2607.19981v1)).
The proof uses their twin reduction and locality with a canonical one-pass
implementation, a half-square past-component encoding, and a sliding order
marker preserving all potential crossing witnesses.

- [Manuscript](manuscript.pdf) and [TeX](manuscript.tex)
- [Verification](VERIFICATION.md)
- `python3 verify.py`: finite comparative diagnostic (not the theorem proof)

This establishes XNLP membership, not hardness or completeness, and makes
no deterministic FPT claim.
