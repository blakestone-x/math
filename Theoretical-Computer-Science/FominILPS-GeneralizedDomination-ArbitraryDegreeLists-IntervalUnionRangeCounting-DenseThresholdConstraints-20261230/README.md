# Subexhaustive generalized domination, union-range counting, and dense threshold constraints

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Source and verification details](VERIFICATION.md)

Three results:

1. **All arbitrary degree-list domination.** Deterministic exact counting and feasibility in (2^{n-Ω(n/\log n)}\operatorname{poly}(n)) time, with a randomized exact partial-optimization algorithm saving (Ω(\sqrt n/\log^{3/2}n)) in the exponent. Vertex-specific and nonperiodic lists are allowed.
2. **Moderate-dimensional interval unions.** Deterministic truly subquadratic exact bichromatic counting for products of a bounded number of allowed intervals per coordinate, and randomized exact minimum/maximum violated coordinates. Applications include generalized domination with arbitrary binary-weighted neighborhood sums, variable input interval endpoints, and arithmetic intervals of a common input modulus.
3. **Dense linear predicates.** Deterministic constant-base savings for exact counting when a linear number of constraints each combine a bounded number of arbitrary dense linear threshold predicates. Randomized constant-base exact maximization handles a linear number of arbitrary dense linear inequalities, answering the unweighted top-threshold case of the question in Impagliazzo–Lovett–Paturi–Schneider (2014).

The key mechanism is a rank-block recursion that assigns boundary pairs to unique exact subproblems and processes all other pairs in a rounded finite alphabet. Counting uses disjoint branches; optimization uses conservative rounding. Chan's moderate-dimensional counting and Alman–Chan–Williams' exact Hamming search give the terminal algorithms.
