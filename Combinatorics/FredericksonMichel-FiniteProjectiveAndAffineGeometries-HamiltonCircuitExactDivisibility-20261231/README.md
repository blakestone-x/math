# Hamilton-circuit decompositions of finite projective and affine geometries

Two exact divisibility criteria:

- The full rank-n finite projective geometry PG(n−1,q), over any finite field of order q, can be partitioned into Hamilton matroid circuits (minimal dependent sets of n+1 points) **if and only if n+1 divides (q^n−1)/(q−1)**.
- The full n-dimensional affine geometry AG(n,q) can be partitioned into circuits of size n+2 **if and only if n+2 divides q^n**.

For the complete binary matroid the projective criterion is exactly n+1 | 2^n−1. In particular, the result answers Frederickson–Michel's all-odd-prime question in the 2024 GRWC problem list, even when 2 is not a primitive root. It also covers admissible composite circuit sizes and all nonbinary finite fields.

One projective circuit is chosen as a multiplicative-coset transversal and generates the decomposition by a subgroup of the Singer cyclic group. Elementary Gauss sums and Fourier convolution give the transversal at large ranks; a coordinate-hyperplane argument handles large fields. Explicit deterministic certificates handle all eight small binary and seventeen exceptional nonbinary cases. The affine construction uses a single additive transversal and requires no computational exceptions.

- [Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex)
- [Binary certificates and checker](check.py), run python3 check.py
- [Nonbinary certificates](projective-certificates.json) · [Checker](check_projective.py), run python3 check_projective.py
- [References](references.bib) · [Research record](VERIFICATION.md)
