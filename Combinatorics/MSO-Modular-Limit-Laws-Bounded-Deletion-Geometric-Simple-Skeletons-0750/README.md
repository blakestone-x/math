# Modular MSO limit laws for bounded-deletion permutations

For an infinite permutation class C whose simple permutations lie in a common geometric grid class, fix t≥0 and choose a uniform random length-n permutation from C^{+t} (those brought into C by deleting at most t points). For every monadic second-order sentence in the two-order signature, there is a finite period such that the probability of the sentence converges along each residue class of lengths. A finite list of sentences enjoys a common period and joint convergence of their truth patterns.

The proof uses the [companion MSO enumeration theorem](https://github.com/blakestone-x/math/tree/48d12513bb9b648d5a533e5cc2ef6534c2691fd5/Combinatorics/MSO-Bounded-Deletion-Geometric-Simple-Skeletons-0747), converts the canonical tree automaton enumeration to nonnegative polynomial equations with nilpotent Jacobian, applies Banderier–Drmota's exact residue-class coefficient asymptotics, and compares numerator and denominator probabilities.

The recent Markström–Räty theorem already proves modular convergence for small permutation classes, including bounded-deletion extensions of small classes. This result extends the structural scope to classes of potentially much larger growth. It does not prove ordinary first-order convergence or a modular law on all proper permutation classes.

- [Paper PDF](paper.pdf)
- [Complete LaTeX source](paper.tex)
- [Targeted prior-art review](prior-art.md)
- [Independent internal proof audit](audit.md)
- [SHA-256 manifest](SHA256SUMS)

**Status:** independently internally audited proof, not external peer review or a formal proof assistant certification. Priority provisional.

Reproduce the manuscript with two runs of `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` (amsmath, amssymb, amsthm and hyperref).

