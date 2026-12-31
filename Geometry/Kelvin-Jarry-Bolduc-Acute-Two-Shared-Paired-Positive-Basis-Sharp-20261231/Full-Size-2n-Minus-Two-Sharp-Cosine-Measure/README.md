# Optimal positive bases of size 2n−2

For every n ≥ 4, a positive basis of 2n−2 unit vectors has cosine measure at most **1/√(n+4)**. Equality is attained only by two regular triangular positive bases and n−4 antipodal pairs in mutually orthogonal subspaces.

This resolves the size 2n−2 case of [Hare–Jarry-Bolduc–Planiden's conjecture, as restated in Jarry-Bolduc arXiv:2612.30920v1 Conjecture 2.6](https://arxiv.org/abs/2612.30920v1). For n=4, the size is already n+2, covered by Böröczky–Wintsche; for n=5 it is n+3, covered by [Mingchang Liu, Hexagon 2612.04835v1, Theorem 1.3](https://hexagonmath.org/pdf/2612.04835v1). For n≥6 this is an unconditional additional positive-basis size family, subject to prior-art limits. Liu's Theorem 1.5 also gives a conditional large-dimension result for arbitrary spherical coverings; it does not provide an explicit uniform guarantee in this size family.

The proof reduces normalized Gale rows to k or k+1 extreme vertices (k=n−2), covers every structure, and resolves the main two-shared-direction paired case for both angle signs. Two compact three-variable scalar inequalities are certified using exact rational exhaustive bisection. The earlier [acute paired bound](../README.md) is a special case, not a separate conjecture resolution.

## Reproduce
Run `node verify.js` and `node independent-checker.js` with Node and BigInt support. Both exact rational checkers passed; terminal counts are in VERIFICATION.md.

## Prior and scope
The [Evidence Press Nov 15, 2026 unrefereed candidate](https://doi.org/10.5281/zenodo.24242263) established the direct-sum bound and convex-hull shifted extension; those overlapping cases and averaging method are credited. It explicitly leaves the global intermediate-size problem open. The new result is for **all positive bases at this size**, not arbitrary potentially redundant spherical coverings, and does not claim other intermediate sizes. 

[Complete nine-page proof](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)
