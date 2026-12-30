# When renewal-gap potentials admit Bowen additive representatives

An exact theorem on the one-sided binary full shift gives a necessary and sufficient condition for a bounded renewal-gap statistic to admit a continuous additive representative with uniformly bounded error. Such a representative exists exactly when the successive gap-weight differences tend to zero.

Alternating gap weights give counterexamples to the continuous bounded-error and Bowen sublinear-representation questions in Cuneo (2020, §4.2, Eq. 4.7) and Holanda–Santana (2024, Questions A/B in the full-shift setting). The construction extends to an almost additive Bowen sequence on the full countable Markov shift having a coercive first potential, corresponding to the question discussed by Littin–Corredor–Beltrán (December 2026). It also yields an explicit stationary renewal measure that is invariant, ergodic, full-support and quasi-Bernoulli, but has no continuous uniform cylinder Gibbs potential.

**Mechanism.** If adjacent gap weights have persistent same-sign increments, insert a zero after each of many deliberately long markers. Continuous additive sums change arbitrarily little at each insertion by matching suffixes and choosing the lengths using the continuity modulus. The gap statistic changes by a fixed amount at each insertion. The discrepancy can be amplified without bound. Conversely, vanishing increments give a telescoping continuous future-distance potential.

**Scope.** One-sided shifts only; no assertion about arbitrary almost additive families, two-sided failure, DLR or other Gibbs definitions. The ordinary uniformly sublinear representation theorem of Cuneo remains valid. Holanda–Santana's equivalence of A/B for transitive closing systems, earlier negative Hölder case and negative nonhyperbolic bounded-error cases are credited. No refutation of the latest source's maximizing-measure theorem.

**Primary references**
- [Cuneo, arXiv:1909.08643v2](https://arxiv.org/abs/1909.08643v2), §4.1 and §4.2 Eq. (4.7).
- [Holanda–Santana, arXiv:2307.11322](https://arxiv.org/abs/2307.11322), Questions A/B and Corollary 6; [JMP DOI](https://doi.org/10.1063/5.0181706).
- [Littin–Corredor–Beltrán, arXiv:2612.45469v1](https://arxiv.org/abs/2612.45469v1), introduction.
- [Shmerkin, MathOverflow 53406](https://mathoverflow.net/questions/53406/example-of-a-quasi-bernoulli-measure-which-is-not-gibbs), 2011.
- [Ferreira, arXiv:2608.21352v2](https://arxiv.org/abs/2608.21352v2), §10.4 Eq. (49), classical renewal-cylinder formula in a distinct weak-Gibbs transfer problem.
- [Yayama, ETDS DOI](https://doi.org/10.1017/etds.2025.10262), related continuous Gibbs factor question.
- [Stanford UQ Question 118](https://uq.stanford.edu/question/118), earlier model attempts: [o3 renewal proposal](https://uq.stanford.edu/answer/124639c4-50bf-4176-a991-113807b7eb21) in fact gives the same parity-geometric gap family (our numerical example is its parameter r=1/2). [o3 Pro even-zero proposal](https://uq.stanford.edu/answer/b0d27dec-2191-4c5f-ac8d-1a4152929d5f) is related. Both full texts were directly inspected and their proposed arguments do not establish continuous uniform cylinder non-Gibbsness. The o3 construction also starts at a renewal rather than stationarity. The new proof is the insertion obstruction and exact bounded-weight classification, not priority for proposing the gap law.

The proof has received two independent internal analytical checks. No external referee endorsement or absolute priority claim is made. The complete theorem and proofs are in `manuscript.tex`; see `VERIFICATION.md` for the verification and source scope.

[Compiled manuscript](manuscript.pdf).
