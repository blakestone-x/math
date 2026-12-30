# Inexact optimal-pair BFGS: sharp fixed-tolerance obstruction and adaptive doubly exponential convergence

The [Kumada–Marumo–Takeda source](https://arxiv.org/abs/2612.45875v1) obtains doubly exponential convergence with exact extreme generalized eigenpairs and an exp(-Ω(k²)) bound under fixed relative tolerance. Section 9 asks about inexact pairs. This manuscript separates two precise regimes.

- Every positive fixed tolerance below 1/2 permits a three-dimensional quadratic instance and an admissible sequence of genuinely inexact Ritz pairs with *exact* objective residual ratio δ₀^(2k)(ε/2)^(k²−1). Thus the prior quadratic-log exponent cannot be uniformly improved from the fixed-tolerance oracle assumption alone.
- The parameter-free adaptive relative tolerance ε_k=min(1/4, ||g_k||²) guarantees doubly exponential convergence from any admissible initialization, with the same delayed quadratic recurrence exponent as the exact-pair source theorem. A gap-free backward-error spectral deletion lemma is the key new ingredient.

No fixed-cost eigensolve or actual Lanczos lower-bound claim is made; each admissible supplied pair must meet the source orthogonality and relative Rayleigh requirements. Earlier greedy quasi-Newton rates, classical inexact Newton forcing rules and source exact/global convergence theory are credited.

Three independent nonauthor analytical reviews passed. No external expert acceptance claimed. See [verification](VERIFICATION.md). [Manuscript](manuscript.pdf) · [Editable source](manuscript.tex).

[Predetermined accuracy companion](Predetermined-Accuracy-Rate-Spectrum/README.md).
