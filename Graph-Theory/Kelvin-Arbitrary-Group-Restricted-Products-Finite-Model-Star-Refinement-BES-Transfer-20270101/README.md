# Exact finite-model transfer for dense restricted product tables in arbitrary groups

**Closest public prior:** [Cinna Davis's arbitrary-ambient-group note for Erdős 810](https://github.com/1337isnot1337/solved-conjectures/blob/f462139738907586e623a69df6da313126a5c796/research/erdos-burr-graham-sos-rainbow-four-cycle/ARBITRARY-GROUPS.md) already gives the small restricted-product reduction, opposite-translates approximate group, coset nilprogression and commuting-grid averaging. It forces four-cycles with one equal opposite product, including many popular multipliers. Our paper explicitly credits this mechanism and develops additional consequences rather than claiming priority for it.

- Dense partial multiplication tables over **arbitrary groups**, with only O(n) observed product labels, contain a subtable exactly isomorphic to a positive-density part of a finite group table of polynomially growing size. The finite abelian version has size at least exp(c sqrt(log n)).
- This transfers every fixed local finite-group configuration theorem to the arbitrary-group-realizable restricted-product setting. Examples: Nenadov–Sudakov–Tyomkyn's Brown–Erdős–Sós bound min{k+3,8 sqrt(k)}, and Long's complete labeled subgrid dichotomy.
- Two alternating equal products along a four-edge path or four-cycle occur, including refinements by a linear **total** palette, not only bounded splitting per product. Quantitative count n² exp(c sqrt(log n)).
- Includes Solymosi's historical Conjecture 2.3 finite-group pattern, already an immediate consequence of large abelian subgroup averaging and multidimensional Szemerédi; no claim of first resolution.

The proof is a finite-window sharpening and transfer of known approximate-group machinery. It requires exact group realization, not arbitrary Latin squares/quasigroups, and it does not solve unrestricted star edge coloring or unrestricted Brown–Erdős–Sós. Finite-model density is relative to model size, not to the original square. Previous abelian restricted result [immutable parent](https://github.com/blakestone-x/math/tree/d0e088d740d30f48411ce02b73538db3e85c297a/Graph-Theory/Kelvin-Dvorak-Mohar-Samal-Dense-Additive-Sum-Refinement-Superlinear-Star-Coloring-20270101) is included as a special case, not a new count.

Files: paper.tex, paper.pdf when compiled, VERIFICATION.md.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
