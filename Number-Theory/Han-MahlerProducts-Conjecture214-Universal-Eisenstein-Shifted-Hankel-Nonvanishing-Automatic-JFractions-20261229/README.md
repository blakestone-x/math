# Unit Hankel determinants and automatic shifted Jacobi fractions

[Manuscript (PDF)](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md)

An exact finite-state proof of the once-shifted portion of Guo-Niu Han's Conjecture 2.14, strengthened to a universal Eisenstein-ring theorem. All ordinary, once-shifted, and auxiliary mixed determinants are among six units; the three sequences and both Jacobi fractions are automatic after any applicable field specialization. The proof works in characteristic zero as well as in positive characteristic, including modulo seven.

**Priority scope.** The author's original arXiv:2612.42464v1 listed the ordinary and shifted cases. His [29 December 2026 revised draft, immutable commit 6029029c](https://github.com/GuoniuHan/mahlerhankel/blob/6029029c000933f10a6c16752549b6304736d0b7/mahlerhankel.pdf), Theorem G5 and revised Conjecture 2.14 p.275, establishes the ordinary case and retains only the once-shifted question. Badziahin–Eggins [arXiv:2211.05915](https://arxiv.org/abs/2211.05915) and Han's same-day [M9 Theorem 14](https://github.com/GuoniuHan/m9congr) already cover unshifted normality/automaticity for the cyclotomic family. Han–Yang [arXiv:2611.21968](https://arxiv.org/abs/2611.21968) and earlier literature provide general shifted determinant formulas. No first unshifted result is claimed. The contribution is the shifted unit/nonvanishing and automaticity result and its simultaneous exact determinant certificate.

Run the self-contained exact verification using Python 3.8+:

```sh
python certify_eisenstein.py
python certify_mod7.py
```

The first checks 91 reachable states over the universal Eisenstein ring; the second independently checks 91 states for each of the four modulo-seven parameters. They exhaust a finite transition system whose exact recurrence is proved in the manuscript; these are not finite-order conjecture checks. Both scripts use Python standard library only. OpenAI AI assistance is disclosed in the manuscript. Two independent internal mathematical cold audits passed; external expert review remains outstanding.
