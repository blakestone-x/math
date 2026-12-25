# Weighted permutation diagonals: sharp Poisson-binomial approximation

**Status:** two independent internal mathematical audits passed, not externally peer-reviewed or Lean-verified. Priority provisional.

For every bounded-mean probability matrix, its random permutation diagonal sum is uniformly within O(1/n) total variation of a same-mean sum of at most n+O(1) independent Bernoulli variables; the rate cannot be improved over this approximation class. A degree-only endpoint-assignment approximation has rate O(n^-1/2), optimal within that class. The results extend the distinct prior model of Roos 2024 and complement the limit classification and exact-defect crossover.

- [Paper PDF](proof.pdf) · [Prior-corrected LaTeX](proof.tex) · [Exact audited v1](v1-audited.tex)
- [Cold audit 1](audit-predual.md) · [Cold audit 2](audit-taranenko.md)
- [Roos 2024](https://arxiv.org/abs/2409.01845v1)
- [MO374584 earlier extremal tail theorem](https://lefttosolve.com/p/mo-374584), credited to Mapika; the current formal proof/review uses the rook/PB approach and notes a shorter proof by Connor Anderson. No first proof of the older theorem is claimed.

The v2 citation correction changes only attribution. No theorem or mathematical proof changed.
