# Reachability in factored digraphs: the product–union complexity boundary

A factored graph can encode a huge directed graph as a compact expression in ordinary graph products and unions. This work identifies how the permitted operators determine the complexity of deciding whether one vertex reaches another. It addresses the operator-count refinement requested in Gupta, Huang, Impagliazzo, Woo and Ye, ITCS 2025, §4, and their full version §6.

| Expression class | Reachability complexity |
|---|---|
| Pure Cartesian or pure union | Polynomial time (known) |
| Pure tensor or arbitrary mixed products without union | W[1]-complete |
| One binary union of two tensor products | XNL-complete |
| One binary union of two Cartesian products | Polynomial time |
| Union of six Cartesian products | XNL-complete |

The mixed-product W[1] upper bound also handles binary distance thresholds. The proofs use unary automata arithmetic-progressions normal forms, bounded-arity digit constraints, and synchronized automata. Exact complexity for three to five Cartesian components is left open. The classifications are under fixed-parameter reductions; no strict complexity-class separation is asserted.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Lean 4: exact mixed-product walk lengths, two-Cartesian-component overlap criterion, digit CSP and tensor-union synchrony](Lean/ExactReachability/README.md). Complexity-class statements and the external unary automata theorem remain in the paper.

Primary question: [ITCS 2025, article 58](https://doi.org/10.4230/LIPIcs.ITCS.2025.58). Prior unary normal forms and automata-intersection results are credited in the paper.
