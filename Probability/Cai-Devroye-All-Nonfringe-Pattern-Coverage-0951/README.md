# The all-pattern coverage threshold for non-fringe subtrees of conditioned Bienaymé trees

**Blake Stone — December 23, 2026**

Cai and Devroye ([ALEA 2017, §6, p.610](https://alea.impa.br/articles/v14/14-29.pdf#page=32)) ask for a non-fringe version of their Theorem 4.5 on when every possible tree of bounded size occurs inside a conditioned Galton–Watson tree.

We give the general threshold in terms of an explicit integer knapsack cost B(k): maximize the sum of log(1/p_d) over prescribed internal degrees d with positive offspring probability, subject to total degree at most k−1. The rarest possible non-fringe pattern of size at most k has root probability exp(−B(k)), because its leaves are unrestricted.

For a critical offspring law in a stable domain of attraction with index α∈(1,2], every possible non-fringe pattern of size at most k occurs with high probability if B(k)≤log n−(α+1+ε)log log n. If B(k)−log n tends to +∞, at least one possible pattern is absent with high probability.

This gives a deterministic bracket for irregular offspring probabilities and a sharp first-order inverse whenever B(k) is regularly varying. In particular, if C=sup_d log(1/p_d)/d is finite, the largest universally covered size K_n satisfies K_n/log n→1/C in probability (zero if C is infinite). For full binary trees the constant is 2/log 2; for critical geometric offspring it is 1/(2 log 2); for Poisson(1), K_n is asymptotic to log n/log log n in probability.

**Scope:** answers the stated non-fringe first-order coverage question, with a more general cost criterion. No claim of a sharp second-order cutoff inside the logarithmic cost window; no exact ratio for arbitrary irregular B without regular variation. The earlier fringe-coupon threshold and degree-count optimization are due to Cai–Devroye; Kortchemski–Vetter's structural microscopicity and individual count estimates are used as prior results.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art assessment](PRIOR-ART.md)

Reproduce using `pdflatex paper.tex` twice and verify the exact files by `sha256sum -c SHA256SUMS`. Internal independent mathematical audit is not external peer review or formal verification.
