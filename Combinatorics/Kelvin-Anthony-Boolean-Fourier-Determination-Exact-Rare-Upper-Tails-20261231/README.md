# Rare upper tails of Boolean Fourier determination
Exact multiplicative asymptotics for the rare high-degree failure of determination of a random Boolean function by low-order Walsh coefficients; includes a conditional unique-rival law.

Let k < n/2, s = 2^(n−k), and R be the relative size of the radius-k Hamming ball. If R/(1−2k/n) → 0, then for independent signs with fixed positive bias probability p,
**Pr(Dₙ > n−k−1) ∼ E(|[f]ᵈ|−1) ∼ 2^(k+1) S(n+1,n−k+1) [p(1−p)]^(s/2).**
Here S is a Stirling number of the second kind. The same asymptotic covers a moving bias subject to the explicit theorem condition. Almost every failure has exactly one rival with minimum support; its orientation approaches the uniform law.

- [Manuscript PDF](paper.pdf) · [LaTeX](paper.tex)
- [Verification](VERIFICATION.md)
- Exact finite checkers included as accompanying source; these corroborate the structural enumeration and small-instance minimum/gap, not the asymptotic proof itself.
- Primary source: [Anthony, arXiv:2612.47375v1](https://arxiv.org/abs/2612.47375v1), December 29, 2026.

The classical minimum signed-trade structure and Reed–Muller weight gap are explicitly credited to Ghorbani–Kamali–Khosrovshahi–Krotov and earlier work. Our contribution is the Stirling prefactor and rare probabilistic transfer via established weight estimates. **This is not a solution to Anthony's Question 4.2 about median localization.** Independently internally audited; external refereeing and priority remain open.
