# Full P-vertex realizability for cographs and complete joins

A graph has property (P) when it admits an invertible real symmetric matrix whose off-diagonal support is exactly the graph and whose inverse has zero diagonal.

We give a complete recursive classification of **all cographs**, with a polynomial-time recognition algorithm. Every affirmative graph has a stronger, transverse realization: the entrywise square of its inverse is nonsingular. Consequently every graph formed from an affirmative cograph by adding any set of edges also has property (P), and even has a transverse realization.

The construction also establishes:
- An exact characterization of every complete join of two graphs of order at least two: it has property (P) iff it is nonbipartite or its sides have equal order.
- An exact classification of all nonempty complete multipartite graphs: at least three parts, or two equal parts.
- Transverse realizations for spanning factors built from edges and fans K(1,1,N), including highly unbalanced cases without fractional perfect matchings.
- An exact necessary and sufficient cone decomposition over arbitrary connected component factors, and preservation of transversality under the classical one-vertex gluing.

The proof credits Schubr's prior diagonal IFT and ordinary gluing, existing matching and split-graph results, and the sufficient cograph joins of Arunkumar–Pahari–Samanta. It does **not** assert arbitrary edge-addition preservation for all graphs with property (P); published counterexample families are explicitly acknowledged.

See `paper.pdf`, `paper.tex`, `VERIFICATION.md`, and the exact seed diagnostics. The general proofs are analytic, independently internally reviewed, not Lean formalizations or external peer review.
