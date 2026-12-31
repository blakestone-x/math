# The sharp price of fixed communication delays for symmetric positive definite iterations

For symmetric matrices with spectrum in a fixed contraction interval [a,b] ⊂ [0,1), the worst fixed-delay spectral radius has a sharp phase distinction:

- **One positive remote delay:** the exact maximum for ℓ blocks is the positive root of z² − dℓ z − (b − dℓ) = 0, where dℓ = a + (b − a)/ℓ. It is strictly below one and attained by a rank-one perturbation.
- **Two or more possible positive remote delays:** the worst spectral radius in dimension n is asymptotic to **(√(b−a)/2)n^(1/4)**, even for symmetric delays taking only one or two, scalar blocks, and uniformly positive definite matrices.

The proof combines a sharp sign-mask bound and an asymptotically dense family of symmetric Hadamard orders. This quantifies the symmetric-contraction sector of Ortiz Marrero and Young's [Price of Asynchrony question, §6 of arXiv:2303.11464](https://arxiv.org/abs/2303.11464). The prior unrestricted negative answer by [TrureTuring](https://www.trureturing.org/research/aksoy-et-al-2023-asynchronous-iteration-spectral-radius-refutation/) is explicitly credited. The theorem is worst-case, not a claim about typical Gaussian or Wishart matrices.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Complete frozen proof and source scope](freeze.md)
- [Technical checks](VERIFICATION.md)
