# Finite-width obstructions for Borel compatibility covers

A ZFC partial resolution of Question 1 in Jialiang He, Guangyin Ma and Yinhe Peng, [*Dichotomies for Compatibility in Borel Posets*, arXiv:2612.46543v1](https://arxiv.org/abs/2612.46543).

For Borel maps preserving finite incompatibility, on the unrestricted class of Borel posets:

- There is **no least obstruction** for countable Borel n-linked covers, for any fixed n ≥ 2. Every obstruction basis must have at least n distinct members: one of each finite incompatibility width 2 through n, and one of infinite width.
- There is **no finite obstruction basis** for countable Borel centered covers. Every basis must contain a member of each finite width ≥ 2, and a member of infinite width.

The proof gives an exact coanalytic separation criterion for finite-width posets and a Borel-enlargement/transfer theorem for common-lower-bound obstructions in classically ccc posets with Borel binary compatibility. The finite-width hierarchy extends the source's two-branch construction using Camerlo's unconditional theorem on strongly inseparable disjoint coanalytic sets.

The general unrestricted **countable-basis** question remains unresolved. The result does not contradict the original least-obstruction theorems under Borel compatibility assumptions. No determinacy assumption is used.

## Files

- `manuscript.tex`: standalone proof.
- `VERIFICATION.md`: two independent analytical reviews, precise prior/source scope, and reproduction.

Build using two standard `pdflatex manuscript.tex` passes. The proof is analytic and requires no numerical experiments.


[Read the compiled proof (PDF)](manuscript.pdf).
