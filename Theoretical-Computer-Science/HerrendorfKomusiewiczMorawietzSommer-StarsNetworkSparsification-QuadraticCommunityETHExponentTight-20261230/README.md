# The quadratic community exponent for Unweighted Stars Network Sparsification is ETH-tight

[Three-page proof (PDF)](manuscript.pdf) · [TeX](manuscript.tex)

Assuming ETH, Unweighted Stars Network Sparsification cannot be solved in time 2^{o(c²)} poly(input), where c is the number of communities. This matches the known quadratic-exponential upper bound and closes the explicit exponent gap posed by Herrendorf, Komusiewicz, Morawietz and Sommer (MFCS 2024, full version §6).

The reduction compresses sparse SAT into a Boolean edge-CSP on O(√N) groups using a balanced harmonious coloring, then uses doubled group labels and a linear number of forced star communities to implement an exact reciprocity penalty. This theorem concerns arbitrary simple host graphs with unit costs, not clique hosts or bounded-size communities.

[Verification and exact diagnostic](VERIFICATION.md).
