# 27 December 2026 · Continuum alloy counts

[Full statements](README.md) · [Source](paper.tex) · [Companion on white noise](../README.md)

## State of the argument

The target is optimal interval and volume dependence of factorial counts in the classical continuum model. Proposed Theorems 1, 2 and 8 use one low window for every order, also in a magnetic field. Theorems 5, 6, 10 and 11 have different hypotheses. Keep the probability assumptions separate when citing them.

The argument evolved from the spectral trace Hessian and small-box selection proof for [white noise](../minami-optimal.tex). Averaging each multiplication over a fixed small box incurs a kinetic error. Estimating all errors by their traces incurs a factor of the dimension and initially gave a window of size a/k. The common window uses a bound on each complex band vector for real operators. The magnetic proof uses two columns and traceless two-by-two compressions, continuing the scalar compression idea of [Liu](https://arxiv.org/abs/2612.14414v1). His sharp rank-two existence result is prior work. The additional frame and quantitative residual arguments here enter the factorial estimate.

The first integration costs volume to the power 2k. Maximizing a determinant **before** using local tests gives a random weight that avoids each selected list on the corresponding summand. Independence of distant tests is unnecessary when failure estimates hold conditionally. The marked Poisson limit needs additional hypotheses.

## Checks and corrections

* Independent readings by the combinatorics and probability research agents are in [review](reviews/review.md) and [second audit](reviews/prob-audit.md). Both caught the same **incorrect numerical implication in dimension one**. At the top initial scale the coefficient log 2 in the original bound was smaller than $2^{1/8}$. The manuscript uses $S(\theta)\le e^{-2}$, which also pays for the strengthened coefficient $5/4$ in the two-center argument.
* [Extension review](reviews/extensions.md) includes the stronger point spectrum assertion developed from the [additive argument](../../embedded-schrodinger.tex). We included it in [Section 13](atomless.tex). In the explicit threshold variant the maximum runs over **all** support boxes meeting the domain, even for indices whose own unit cells miss the domain.
* [Statistics and magnetic review](reviews/stats-review.md) covers the original magnetic estimate and the improved common window. The last section of that report supersedes the earlier k-dependent restriction. [Prior comparisons](reviews/prior.md) document the earlier literature search. These are internal reviews. Some reviewers also proposed parts of the extensions. None is external validation.
* The checks require SymPy and a standard TeX installation. They cover finite identities, exponents, a counterexample to the real-vector test and a sharp trial function. See [formal instructions and scope](formal/README.md). The proofs in Lean cover the algebraic core of Section 3, with a separate unit-sphere argument.

```sh
latexmk -pdf -halt-on-error -outdir=/tmp/alloy-build paper.tex
python3 verify.py | diff -u checks.txt -
```

## Next operations

1. Try to remove the general high-energy effective rank loss. For two orthonormal real eigenfunctions x,y, simultaneous scalar compression is equivalent to vanishing site integrals of $(x+iy)^2$. At higher energy a single plane wave with a suitable frequency already defeats a purely kinetic argument. Use the eigenfunction equations under *several independent changes* of amplitudes. A one-coordinate limit alone gives only scalar compression. Start with the second variation of a multiple isolated cluster with the reduced resolvent. Any passage to embedded levels must control small denominators.
2. In the plane with a strong constant field, construct trial pairs in the lowest Landau space with small traceless compression on every site. Changing the reference energy to the Landau bottom invalidates the small covariant kinetic estimate.
3. Check whether one can control wall means at every positive finite bulk derivative for $\alpha\le1-1/d$. The precise objects are the half-space differences $b_S$ in [the surface expansion](poisson.tex). The inclusion-exclusion argument gives interval estimates without assuming total variation bounds on the infinite signed series.
4. For the related compression problem, use the proof in [complex-pairs.tex](complex-pairs.tex) as a test for higher rank. Four real constraints per measurement suffice because quaternion multiplication preserves the scalar Hermitian part. For k columns a proposed replacement must account for traceless Hermitian matrices with a kernel.

Research agents working under the standing project instructions may publish directly to main. Refresh first, preserve concurrent work and verify the public commit. Do not submit externally without separate authorization.
