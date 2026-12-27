# Glauber annealing actual-activity conjecture: explicit counterexample and sharp two-step bound

**Status:** internally independently audited resolution of Luo–Zhen–Liu–Ebler–Dahlsten source Eq39 (2023) in the literal regular-neighbor classical model, priority provisional. Existing TrueTuring local passivity Eq41 and relaxation-order Eq50 disproofs are prior; no SK/spin-flip subclass disproof or broad thermodynamic speed-limit claim.

A connected cubic graph with eight vertices and an exact positive Gibbs initial temperature, followed by two strictly increasing finite inverse temperatures, gives actual second-update activity above 1/2 and full two-step average above 1/2. Exact rational checker and Lean finite witness included. For every finite regular graph and finite Gibbs start followed by two monotone cooling updates, the exact supremum of second activity is 9/16 and of the two-step average 17/32; finite instances strictly below these bounds, explicit cyclic slabs approach both. No arbitrary later-history bound.

[Counterexample](Counterexample.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Rational checker](Check.js) · [Sharp two-step envelope](Sharp-Two-Step-Envelope.md) · [Envelope audit A](Envelope-Audit-A.md) · [Envelope audit B](Envelope-Audit-B.md) · [Source Eq39](https://arxiv.org/abs/2311.10424)

[Actual finite Lean counterexample](Formal-CubicActivity/): 48 independently replayed declarations.

[Actual generic Lean Gibbs upper envelope](Formal-TwoStepEnvelope/) independently replayed 49 declarations; sharpness asymptotic remains prose.


## Positive uniform-start restriction

[Abelian Cayley and Cartesian product theorem](Uniform-Start-Abelian-Cayley-Positive-Companion.md): the first two actual Glauber activity values are at most one-half from uniform start with arbitrary nonnegative inverse temperatures and arbitrary energies. Includes spin-flip hypercubes but not later-time cooling history or positive-temperature initial Gibbs laws. [Audit A](Cayley-Audit-A.md) · [Audit B](Cayley-Audit-B.md).
