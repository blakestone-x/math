# Exact period-ten values for mixed-sign Kotzig Nim

Conjectures 4.20, 4.21 and 4.23 of Tan and Ward (2014) hold, and conditional Corollary 4.22 becomes unconditional.

On a cyclic board of size n, with moves +1 and −2 and a previously marked start vertex, the exact Sprague–Grundy values for n mod 10 = 0,1,...,9 are

**1, 1, 2, 0, 1, 2, 1, 0, 0, 2.**

The second player wins precisely for residues 3, 7 and 8. The proof compresses every possible early reversal into an interval with a forced chain at its boundary; short mex recurrences determine the full infinite sequence.

- [Mathematical manuscript](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Independent checker](check.py) and [replay](check.log)
- [Tan–Ward primary paper](https://math.colgate.edu/~integers/og6/og6.pdf)
- [Arun's 2025 partial resolution](https://doi.org/10.1016/j.tcs.2024.114957)
