# Hyperinvariant-free weighted shifts over prescribed conservative dynamics

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

This work extends the backward-intertwiner construction of the already known negative solution of the hyperinvariant-subspace problem. Rather than choosing a particular dyadic odometer or irrational rotation, it realizes the construction over arbitrary prescribed conservative ergodic nonsingular dynamics.

## Results

- **Measurable model.** Every invertible, conservative, ergodic, measure-class-preserving automorphism of a standard nonatomic probability space supports the positive-weight forward/backward shift model. Its generated algebra, including scalar multipliers, is transitive. The forward operator is nonzero and norm-quasinilpotent; its nth power norm is bounded by exp(−4 floor(n²/4)). The forward and backward shift fields have uniform exponential weight decay. The backward transport uses the Radon–Nikodym half-density, even if that density is unbounded.
- **Exact model criterion.** Whenever such a model with positive backward weights and coordinate-tail forward fibers exists, the common generated algebra is transitive if and only if the base is conservative and ergodic. A nonergodic set or a dissipative wandering orbit gives an explicit common invariant subspace. This necessity does not extend automatically to the full commutant.
- **Continuous model.** Every infinite minimal compact metric homeomorphism supports one continuous compact-fiber weight construction, independent of the measure. It works for every nonatomic conservative ergodic nonsingular Borel probability on that system.

## Prior work and limitations

The original negative solution and backward-intertwiner architecture are [OpenAI, September 27, 2026](https://github.com/openai/math/tree/main/preprints/Backward-intertwiners-and-a-transitive-commutant-September-27-2026). [Müller and Tomilov, arXiv:2612.00340v1](https://arxiv.org/abs/2612.00340v1) give the simplified dyadic-odometer model and continuous irrational-rotation model, including the exact minimum-envelope construction used here. Domar's 1981 scalar shift theorem supplies the invariant-tail classification.

The new scope is the flexibility of prescribed nonsingular dynamics, the generated-algebra iff criterion, and the general minimal-system model. We do not claim a new negative solution to the hyperinvariant-subspace problem, any result about the ordinary invariant-subspace problem, invertible forward shifts, or invariant projections in crossed-product factors. The compactness statements refer to the shift fibers, not the global operators.

Two independent analytical reviews passed all three theorems. No computational or formalization claim is made; mathematical priority and external peer review remain provisional.
