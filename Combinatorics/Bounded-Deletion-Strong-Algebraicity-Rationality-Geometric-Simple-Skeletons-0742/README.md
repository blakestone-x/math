# Bounded deletion preserves strong algebraicity and strong rationality for geometric simple skeletons

For a permutation class C whose simple permutations lie in a common finite geometric grid class, fix any integer t≥0. A permutation belongs to C^{+t} if deleting at most t points yields a permutation in C. This proof shows that every subclass of C^{+t} has an algebraic ordinary generating function. When C is strongly rational, so is C^{+t}. The proof is effective given a finite basis for C and a grid matrix containing its simple skeletons (using Braunfeld's prior computable regular encoding).

This covers infinitely many simple permutations and strictly extends the scope of our [finite-simple manuscript](https://github.com/blakestone-x/math/tree/e2e541962043f45d7269a00e83e9fe79d66d7d1a/Combinatorics/Bounded-Deletion-Strong-Algebraicity-Finite-Simple-Permutation-Classes-0736). A common geometric grid for the entire base class is not assumed. In the already geometrically griddable base case, strong rationality of bounded extensions was known and is credited.

The construction uses bounded-minimal-witness inclusion–exclusion, finitely marked exact order profiles, canonical substitution decomposition and weighted regular languages for arbitrarily long skeletons. It also provides algebraic (rational in the strong-rational case) generating functions for fixed positive counts of minimal witnesses and exact minimum deletion distance.

- [Paper PDF](paper.pdf)
- [Complete LaTeX source](paper.tex)
- [Targeted prior-art review](prior-art.md)
- [Independent internal proof audit](audit.md)
- [SHA-256 manifest](SHA256SUMS)

**Status:** independently internally audited mathematical proof; not external peer review or a formal proof assistant certification. Priority remains provisional; this does not claim a new solution to the specific 2009 almost-avoidance conjecture, whose 231 and 321 clauses were proved in a prior public manuscript by Zixuan He. It builds on Albert–Atkinson–Bouvel–Ruškuc–Vatter (2013), Albert–Ruškuc–Vatter (2015), Brignall–Vatter (2022), and Braunfeld (arXiv:2308.04201v2).

Reproduce the manuscript with two runs of `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` in a TeX Live installation with amsmath, amssymb, amsthm and hyperref.

