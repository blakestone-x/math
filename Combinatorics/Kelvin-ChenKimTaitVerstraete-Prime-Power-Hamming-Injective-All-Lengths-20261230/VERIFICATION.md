# Verification

## Independent analytical checks

Two nonauthor reviews independently verified the full fixed and growing alphabet theorems, including:

- the distinction between injective and proper distance-two coloring, and their equality for q≥3;
- the known two-level projective syndrome construction, including both changes within one block and across distinct blocks;
- exact floor and ceiling parameter selection, Q^r≤M+1<Q^{r+1}, existence of x≥Q, and integer length N≥n;
- the unconditional rightward prime interval, the exact p^r/M factorization, all uniform logarithmic estimates, and the growing-alphabet restriction;
- attribution and limitation to fixed prime powers (plus growing arbitrary alphabets).

The proof is entirely analytic; no numerical experiment or computation is used as evidence. Review status is independent internal mathematical verification, not external peer review.

## Primary sources and prior-art scope

- [Original Chen–Kim–Tait–Verstraete preprint](https://mathweb.ucsd.edu/~jverstra/coupon.pdf), Theorem 1.2(3) and Conjecture 1.3, and [arXiv:1404.6278v1](https://arxiv.org/abs/1404.6278). The original PDF numbering is used. The source explicitly credits the asymptotic cases q=2,3 to earlier work; the present proof does not claim a new binary/ternary result or a better rate for those q.
- [Baker–Harman–Pintz](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf), The Difference Between Consecutive Primes, II, Proc. LMS 83 (2001), 532–562, p.562 gives the needed rightward prime interval.
- [Tanaka, Hexagon 2612.04931v1](https://hexagonmath.org/pdf/2612.04931v1), p.3 treats the coupon-coloring half for prime powers, explicitly distinguishing the injective-coloring assertion. This work makes no claim to that coupon result.
- Earlier distance-two Hamming colorings and hypercube work are acknowledged. Klotz–Sharifiyazdi’s related distance-chromatic-number paper was identified, but full text was not accessible in this check; comprehensive priority is not asserted.
- Searches of rolling October 1–December 30, 2026 literature and older sources for the conjecture, injective Hamming colorings, all-length prime-power distance-two colorings, and prime-gap applications revealed no exact all-length q>3 injective proof in the inspected sources. Canonical repository and external formalization registry searches found no equivalent proof in the examined results. This is a bounded search, not a priority guarantee.

The main theorem addresses all fixed prime powers, not all fixed integer alphabet sizes. The varying-alphabet corollary requires log q=o(sqrt(log n)) and, for arbitrary non-prime-power alphabets, q→∞.

## Acyclic coloring corollary

Two independent nonauthor reviews additionally verified the acyclic transfer: summing the forest edge bound, splitting into two nearly equal coordinate blocks, and applying the exact product and prime upper bounds in [Jamison–Matthews](https://personal.math.vt.edu/gmatthews/acham.pdf), Theorem 4 and Corollary 2 of their preprint. The quantitative errors survive rounding and the prime gap. The binary asymptotic is prior in [Kırtışoğlu, arXiv:2612.31272v1](https://arxiv.org/abs/2612.31272), whose Cartesian-product theorem applies to bipartite factors. No new binary, product-theorem, or star-coloring claim is made. This is a consequence of the main theorem, not a separate source resolution.

Coordinating reviewer compiled the final four-page TeX twice and inspected all rendered pages. The final log has no undefined references or overfull-box warnings. This is an analytic theorem; no finite diagnostic is offered as proof.
