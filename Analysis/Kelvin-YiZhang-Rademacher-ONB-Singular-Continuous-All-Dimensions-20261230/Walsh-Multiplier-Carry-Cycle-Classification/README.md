# Exact Walsh multiplier completeness on dyadic Cantor measures

This note corrects the classification in Theorem 4 of [Yi–Zhang arXiv:2612.46478v1](https://arxiv.org/html/2612.46478v1) and supplies a stronger theorem. The claim concerns this precise preprint version.

For base B=2^m and the uniform Cantor law with digits {0,B/2}, its canonical Walsh spectrum consists of integers with base-B digits 0 or 1. All odd multipliers give orthonormal systems; a multiplier t is complete exactly when t is odd and every state of
`f(c)=floor((c+t(c mod 2))/B)`, `0≤c≤floor((t−1)/(B−1))`, reaches zero. This is an exact finite criterion, not a numerical cutoff. In particular, **t=7 is complete**, and so is every t=2·4^r−1, r≥1, despite their exclusion by the source classification.

We also determine both signed two-block families cB^r±s (c positive even <B, s odd <B): the plus family is complete iff c+s<B; the minus family iff c>s.

The paper identifies another false intermediate assertion (27 incomplete) in the source proof of Theorem 5, but **does not claim that Theorem 5's conclusion is false**. It makes no claim about all powers, exponential spectrality, or the middle-third Cantor Walsh question.

Classical Walsh product basis and source Theorem1/Lemma3 bit projection are credited. Exponential scaling prior by Dutkay–Haussermann, Dutkay–Kraus and Dutkay–Han–Sun is distinct. This is a companion to the earlier same-source Rademacher result, not another source count.

Both theorems received two independent analytic reviews. See VERIFICATION.md and run `node check.js` for the finite diagnostic. Priority remains provisional and the work has not been externally refereed.

**General alphabet companion:** [Exact decidability of Walsh digit multipliers](General-Dyadic-Rational-Alphabet-Decidability/README.md), via rational finite-state reachability, Parseval linear programs and span tests; nonuniform product weights cannot support a Walsh ONB.
