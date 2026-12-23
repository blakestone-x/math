# Exact finite-field existence threshold for irregular orthomorphisms

An irregular orthomorphism is a permutation `f` of a finite field such that `f(x)-x` is a permutation and no translation of `f` has a nontrivial multiplicative equivariance.

**Theorem.** Such a map exists over every finite field of order $q\ge8$, and over none of orders 2, 3, 4, 5 or 7. Moreover it can have the largest possible reduced polynomial degree: $q-3$ for $q\ne8$, and 4 at $q=8$.

This answers the finite exception question in [Allsop–Wanless (2021), preprint §4](https://arxiv.org/abs/2103.02153v1); the final [journal version](https://doi.org/10.1016/j.ffa.2021.101893) already established the all-field asymptotic assertion. The new construction fills $q\equiv1\pmod3$, and provides maximum degree in that class, using two disjoint translated three-point trades. The other existence cases and the general maximum-degree theorem are credited to Allsop–Wanless and Fear–Wanless. The result does not answer the separate conjecture about the proportion of orthomorphisms attaining maximum degree.

- [Readable manuscript (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent internal cold audit](audit.md) and [second independent cold audit](audit-second.md)
- [Prior-art scope and limitations](prior-art.md)
- [Exact finite verification](verify.py) and [replay](replay.txt)

The proof for all large fields is symbolic; the only exhaustive check is the 19 normalized orthomorphisms of the seven-element field, with complete Python 3 code in the manuscript and here. The internal audit is not external peer review or formal verification. Priority remains provisional.

Reproduce finite check: `python3 verify.py`. Verify package hashes with `sha256sum -c SHA256SUMS`.
