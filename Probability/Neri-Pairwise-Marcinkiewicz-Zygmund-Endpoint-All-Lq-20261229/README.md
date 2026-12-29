# Pairwise Marcinkiewicz–Zygmund endpoint in Lq, 1<q<2

Affirmatively resolves Neri's explicit Remark 1.14(ii) endpoint question for ℓq, and more generally every strongly measurable random element in Lq of a σ-finite measure space. Pairwise independent identically distributed mean-zero variables with finite qth norm moment satisfy the almost-sure MZ law at the exact exponent q. Quantile capping and rare-event-sensitive orthogonal-block maximal bounds control dense contributions; pairwise sparse excess and scalar Etemadi handle tails. Classical scalar and fully independent results credited. No q>2 or VMZ endpoint claim.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** two independent hard mathematical audits, novelty provisional, no external peer review.

**Upper variational companion:** [Failure for q>2, p=q′](Upper-Variational-Endpoint/README.md), one bounded pairwise iid law with infinite r-variation simultaneously r<q; ordinary upper endpoint remains open.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/QuantileConvolution/README.md). Actual finite and infinite convolution summability, q-power inequalities and dense/sparse dyadic kernels. 17 theorem reports from each of two clean runs; no full measure-theoretic SLLN claim.
