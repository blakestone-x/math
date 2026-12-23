# Algebraic enumeration for monadic second-order restrictions of bounded-deletion permutation classes

For a permutation class C whose simple permutations lie in one geometric grid class, fix any deletion budget t≥0. We prove that an arbitrary monadic second-order (MSO) sentence in the two position/value orders selects a set of permutations in C^{+t} with an algebraic ordinary generating function. In the stronger weighted version, any formula with finitely many free monadic set variables has a multivariate algebraic generating function counting satisfying assignments, weighted by the cardinality of each set.

This covers nonhereditary logical restrictions, existential colourability and joint distributions of definable unary statistics, rather than only avoidance-based subclasses. It does not claim that arbitrary permutation statistics are MSO-definable, or that the full inversion distribution is algebraic. It does not claim general rationality for arbitrary MSO restrictions on strongly rational classes.

The proof gives a unique canonical deletion presentation (minimum cardinality, then lexicographically earliest deleted positions), encodes the core using an ordered substitution tree and its simple skeletons by regular words, translates the two-order logical formula into tree MSO with finitely many virtual red points, and counts accepted decorated trees with proper algebraic generating-function equations. The construction is effective from a finite basis, a geometric grid matrix containing the simples, the formula and the budget.

This builds on the [geometric-skeleton bounded-deletion theorem](https://github.com/blakestone-x/math/tree/7a6193d91f5278aadeb082449de097a85a9ac3aa/Combinatorics/Bounded-Deletion-Strong-Algebraicity-Rationality-Geometric-Simple-Skeletons-0742).

- [Paper PDF](paper.pdf)
- [Complete LaTeX source](paper.tex)
- [Targeted prior-art review](prior-art.md)
- [Independent internal proof audit](audit.md)
- [SHA-256 manifest](SHA256SUMS)

**Status:** independently internally audited mathematical proof; not external peer review or formal proof assistant certification. Priority provisional. Prior logical rational enumeration within geometric grid classes (Braunfeld) and within small classes (Markström–Räty 2026) is credited explicitly, as are prior logical expressibility results and automata theory.

Reproduce the manuscript with two runs of `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` with amsmath, amssymb, amsthm and hyperref.

