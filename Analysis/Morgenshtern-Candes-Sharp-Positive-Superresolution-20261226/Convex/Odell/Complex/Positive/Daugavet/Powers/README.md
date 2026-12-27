# Failure of the Daugavet property in all four tensor powers

**27 December 2026 · proposed theorem for specialist scrutiny**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Independent mathematical reports](reviews) · [Continuation](HANDOFF.md) · [Related work on free Banach lattices](../README.md)

**Theorem 18.** Over each of the real and complex fields there is a single separable Banach space W with the Daugavet property for which every tensor power of degree at least two fails this property in all four versions below.

| Tensor norm on powers of W | Additional conclusion in every degree ≥ 2 |
| --- | --- |
| Ordinary projective | A Fréchet smooth point, with an open ball of linearity over the reals |
| Symmetric projective | The same symmetric algebraic tensor works for both projective norms |
| Ordinary injective | Octahedral despite failure of the Daugavet property |
| Symmetric injective | Also octahedral, including even real degree |

**Corollary 19.** On the symmetric tensors this also holds for any norm between the ordinary and symmetric versions of the projective norm, and for any norm between the two injective versions. In each degree one rank-one operator works uniformly throughout each interval. [Argument](rs-intermediate.tex) · [Exact contact and affine dimension checks](verify.py) · [Output](checks.txt).

## Why this is surprising

The Daugavet property says that adding a rank-one operator to the identity always gives the largest possible norm. Many familiar spaces of functions have this property. Forming products of vectors gives several new spaces depending on which combinations are allowed and how the size of a tensor is measured. Even if the original space satisfies this exact norm identity, it can fail for every one of those four constructions and for every number of factors greater than one.

[Hamad](https://arxiv.org/abs/2611.02060v1) had already answered the old two-factor question negatively for the ordinary norms, using separate real spaces for the two squares. The work here uses his extension construction. It addresses simultaneous failure in all degrees, both symmetric norms and both scalar fields. [Martín and Rueda Zoca](https://arxiv.org/abs/2010.15936v1) and [Dantas, Martín and Perreau](https://arxiv.org/abs/2507.06143v3) give positive theorems under stronger hypotheses. In particular the latter authors prove that a Daugavet space has the polynomial Daugavet property. The conclusion here separates that property from preservation under symmetric projective powers. See the [literature comparison](reviews/rs-priority-analysis.md).

## Main proof

1. Choose a norm in [four real dimensions](four.tex) or [two complex dimensions](joint-complex.tex). A tangent bound for a logarithm keeps every degree under control at once. Move finite families of equality cases within their level sets so that even after deletions they span the needed tensor spaces. The families for multilinear forms and for polynomials have different roles.
2. Prescribe the allowed restrictions of functions in C[0,1] on a Cantor set by this finite-dimensional space. Freedom on the complementary intervals gives the Daugavet property. Near equality on the chosen tests forces agreement on all remaining directions by averaging signs or phases. [One exposing tensor works for both projective norms](common.tex). This space retains the Daugavet property in [both injective powers](rs-hex-limits.tex).
3. On a second space [transfer the exposed forms to strongly exposed vectors](rs-injective-transfer.tex) in all injective powers. The transfer costs at most 3 to the power N in degree N. Finally [take the maximum sum](simultaneous.tex). The first obstruction survives an arbitrary extra summand. In the injective test, almost attaining the norm of a tensor supported on the second summand forces all the dual arguments to concentrate there.

## Shorter independent examples

* The hyperplane of real continuous functions satisfying f(0) + f(1/2) + f(1) = 0 already suffices for ordinary projective powers. See the [hexagon proof](rs-hexagon.tex), [quantitative estimate](rs-hex-quant.tex) and [limitation for the symmetric square](rs-hex-noexpo.tex).
* In fixed degree use a finite-codimensional subspace of C[0,1] for the symmetric norm over [the reals](rs-symmetric-real.tex) or [the complex numbers](rs-symmetric-complex-finite.tex).
* A [complex two-dimensional Hilbert quotient](holomorphic.tex) suffices for all symmetric projective powers and also for [all ordinary projective powers](rs-hilbert-ordinary.tex). The ordinary proof for this example uses first derivatives of tests.

These are mathematical proofs in prose. The separate [free-lattice Lean result](../formal/README.md) concerns a different problem. The reports are internal reviews. External evaluation and originality checks remain open.
