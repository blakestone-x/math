# Verification and evidence

## Analytic review

Two independent nonauthor reviewers reconstructed the proof and both passed the exact statements:

| Component | Reviewer A | Reviewer B |
|---|---|---|
| Norm-orbit labeling and inclusive polar quotient | PASS | PASS |
| Exact characteristic-p support via Lucas digits | PASS | PASS |
| Restricted-exponent interpolation support bound | PASS | PASS |
| Odd-line obstruction and every-subgroup extension, including p-divisible index | PASS | PASS |
| Coordinate-independent irreducible symplectic stabilizer | PASS | PASS |

Reviewer A independently checked the two-preimage spread-line argument, division by the common p-power before reduction, and the trace-pairing argument on any irreducible symplectic element. Reviewer B independently checked the exact quotient and all modular exponents, including prime-power cases; their separate follow-up review checked the coordinate-independence result and the precise projective order. Both consulted the primary source and distinguished its established parity and spectrum results, index-five examples, and stabilizer proposition from the new bound.

These are internal independent mathematical audits, not formal proof-assistant certification or external referee reports. The proof is analytic and applies uniformly to all odd prime powers.

## Exact diagnostic computations

Both scripts run in standard JavaScript (no packages). All retained outputs were actually obtained in V8; no claim is made that Node was used during the original internal verification. The author replay later matched the saved JSON exactly, and the independently written composite-field checker was also replayed without modification.

- `checker-author.js`: 17 fields, q = 3,5,7,11,13,17,19,23,29,31,37,41,43,9,25,27,49. Checks primitive generators, integer orbit-quotient row sums, exact Fourier support, and all **51,536** matrix-square entries. Output: `author-output.json`.
- `checker-independent.js`: 9 fields, q = 3,5,9,25,27,49,81,121,125. Independently searches for primitive polynomials for F_(p^(2e)) and uses exponent/log tables with exact base-p field additions. It checks **82,284** quadratic character values, **908** autocorrelation identities comprising **166,384** terms and representing every entry of Q², and **166,384** Fourier summands, with every expected support matched. Output: `independent-output.json`.

In each field, the row sum is q²+q+1 and Q²=q² I+(q+1)d J_all, with d=(q²+1)/2 and J_all the all-ones matrix. The Fourier support is exactly the constant index and indices 2l+1 with each base-p digit of l bounded by (p−1)/2.

The tests overlap on some fields and use different counting conventions; their totals should not be added as if they were independent geometric incidences. In particular, the programs check the orbit quotient and Fourier identities, not the existence or nonexistence of geometric m-ovoids. The all-q argument and its implications require the analytical proof.

## Source positioning

Primary [Zou arXiv:2612.46975v1](https://arxiv.org/html/2612.46975v1), Theorem 1.1, Section 3.2, Proposition 4.1, Problem 4.2; earlier [Cossidente–Culbert–Ebert–Marino](https://doi.org/10.1016/j.ffa.2006.04.001) and [Feng–Wang–Xiang](https://doi.org/10.1016/j.jcta.2020.105279), as cited in the manuscript. The earlier general m-ovoid spectrum question is Bamberg–Law–Penttila, Combinatorica 29 (2009), Question 9.3(a). Exact source and semantic prior-art searches covering recent 90-day literature, older publications, repository holdings and proof registries did not identify the same modular subgroup bound. This is not exhaustive priority certification. The source's field model and known constructions are prior. No claim of an unrestricted spectrum answer, resolution of Problem 4.2, or restriction on reducible or semilinear stabilizers.

## Reproduction

    node checker-author.js
    node checker-independent.js

The resulting JSON should match the corresponding retained output files. No numerical tolerance is needed. For the manuscript:

    pdflatex paper.tex
    pdflatex paper.tex

