# Prescribed fixed subgroups in two nonabelian group families

[Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

This companion addresses the finite-group prescribed automorphism-fixed subgroup question of Deaconescu–Walls, as revisited by [Obreja–Tărnăuceanu, arXiv:2611.07224v1](https://arxiv.org/abs/2611.07224v1), Section 1.

**Results.** Every subgroup of an odd-prime exponent-p group whose derived subgroup has order p is the exact fixed subgroup of an automorphism. In particular, among extraspecial groups, this property holds precisely at odd prime and exponent p. For the relatively free class-at-most-two exponent-p group, the property holds exactly for generator rank at most three; at every rank at least four, no central hyperplane is an exact fixed subgroup.

The proofs are uniform in odd p. The negative exponent-p² extraspecial case is a direct consequence of Winter’s 1972 fixed-coset theorem and an elementary central-lift argument, not a new negative automorphism-group theorem. The positive result extends the source’s Heisenberg example; the free-rank threshold concerns a separate family, not all class-two groups.

Files: `manuscript.tex`, `VERIFICATION.md`, `checker.js` and `independent-checker.js`. The latter two are exact finite-field regressions; run both with Node.js. The analytic proof does not depend on the finite tests.

Prior: [Winter, Rocky Mountain J. Math. 2 (1972), 159–168](https://doi.org/10.1216/RMJ-1972-2-2-159), Corollary 1; Doerk–Hawkes, *Finite Soluble Groups*, §20. The general nonabelian question remains open outside the stated families. No formal verification or external acceptance is claimed.

