# Fathom proof batch 53: exact A202062 asymptotics

The [analytic appendix](../201-avoiding-ascent-sequences/asymptotics.md) proves that the actual number of length-n 201-avoiding ascent sequences is asymptotic to C μ^n n^(−9/2), with relative error O(1/n), growth constant μ=7.29589694323977237… and amplitude C=13.4299960869439017…. Both constants equal the exact trigonometric expressions in [Guttmann and Kotěšovec](https://arxiv.org/html/2109.09928v3).

The proof selects the actual counting branch of the earlier cubic, checks its unique dominant singularity and transfers the first nonanalytic term to the coefficients. The [independently replayed arithmetic checker](../201-avoiding-ascent-sequences/verify_asymptotics.py) verifies the discriminant, isolations and amplitude identity exactly. The paper credits Maillard with extracting the amplitude polynomial from the candidate cubic; this appendix links it to the proven counting series and supplies the analytic justification.

This is a classical proof on the separate A202062 review line, based on review 35. It is not a Lean formalization of the asymptotic, a Left to Solve submission, or a proof of the paper’s separate L-convex-area result.
