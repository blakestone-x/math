# Failure of the Daugavet property in all four tensor powers

**27 December 2026 · proposed theorem for specialist scrutiny**

**27 December 2026** · [Sharp composition for general profiles](Domination/Composition/README.md) includes [one matrix detecting the operator Lipschitz seminorm](Domination/Composition/universal-band.tex) of every continuous function on the unit interval. [Manuscript](Domination/Composition/paper.pdf) · [Companion Markov estimate](Domination/Composition/../real-diagonal.tex) · [Sharp weighted vanishing threshold](Domination/Composition/../real-vanishing-counter.tex)

**27 December 2026** · [Real polynomial domination on JB*-triples](Domination/real-triples.tex) includes operator spaces. [Positive contractions](Domination/real-positive.tex) and [bounded Walsh degree](Domination/real-walsh.tex) admit the quadratic order. Two obstructions explain the limits of the [last derivative estimate](Domination/real-barrier.tex) and the [matching formula](Domination/real-walsh.tex). [Paper](Domination/paper.pdf) · [Open questions](Domination/HANDOFF.md)

**27 December 2026** · [Real polynomial domination](Domination/real-near.tex) gives a quadratic upper bound up to a squared logarithm, with a [quadratic lower bound](Domination/real.tex). [Noncommuting rotations](Domination/Constants/odometer-sparse.tex) attain the Little Grothendieck endpoint for the whole twisted test family. The general endpoint is open here.

**27 December 2026** · [Quadratic domination](Domination/README.md) gives sharp degree and rank bounds on complex triples, joint continuity for nets, an absolute continuity threshold and both Daugavet equations in Problem 4.3. [Manuscript](Domination/paper.pdf) · [Partial Lean verification](Domination/formal/README.md).

**27 December 2026** · [Little Grothendieck bounds](Domination/Constants/README.md). We propose solutions of Kalenda, Peralta and Pfitzner Questions 8.1, 8.7, 1.1 and 7.4. The single-functional infimum is √2, attained for atomic triples, while the one-state minimum on algebras is 2. The general single-functional endpoint remains open here. [Manuscript](Domination/Constants/paper.pdf) · [Partial Lean proof](Domination/Constants/formal/README.md).

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Independent mathematical reports](reviews) · [Continuation](HANDOFF.md) · [Related work on free Banach lattices](../README.md)

**Theorem 38** gives a single separable closed subspace of scalar L₁ over each field with its inherited norm and the Daugavet property. All its ordinary and symmetric injective powers of degree at least two have strongly exposed points. [Proof](rs-Lone-strong.tex) · [Review](reviews/rs-iterated-analysis.md).

**Theorems 33 and 36** address the two iterated natural symmetric associates over both fields. One Daugavet space works in every degree for the [iterated projective associate](rs-iterated-projective.tex), another for the [iterated injective associate](rs-iterated-injective.tex). Each result covers a whole interval of norms. The second construction allows distortion arbitrarily close to one into L₁ while retaining quantitative estimates. The inherited-norm example in Theorem 38 uses a qualitative limit.

**Theorem 20** gives a second space over either field. For every degree at least two it has common algebraic smooth points for both projective norms and common strongly exposed points for both injective norms. This time the injective powers have arbitrarily small slices. [Paired construction](rs-double.tex) · [Review](reviews/rs-double-review.md) · [Second review](reviews/rs-double-audit.md).

**Theorems 22–23** use a single real space of prescribed values of dimension three on a Cantor set. It works in every degree for both projective norms. [Proposition 21](rs-quad-rank.tex) shows that dimension two never works for the symmetric square in this model. [Three-dimensional construction](rs-three.tex) · [Common tensor](rs-three-joint.tex) · [Review](reviews/rs-three-analysis-audit.md).

**Theorem 30 and Corollary 32** give one real space for all four conclusions of Theorem 20 and the first two natural symmetric associates, in every degree. These are six tensor norms in total, two ordinary and four symmetric. [Finite test and transfer](rs-associates.tex) · [Simultaneous construction](rs-assoc-double.tex) · [Linear estimates](rs-linear.tex) · [Review](reviews/rs-associates-analysis.md) · [Exact cube checks](rs-assoc-check.py).

[Partial Lean verification](formal/README.md) covers the quantitative real norm argument in [Corollary 19](quantified.tex). The existence and tensor geometry of the examples are paper proofs.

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
