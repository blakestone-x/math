# 27 December 2026 · Little Grothendieck constants

[Current results](README.md) · [Manuscript](paper.pdf) · [Formal scope](formal/README.md)

The immediate outstanding problem is the exact constant √2 for a single functional in the diffuse case of [KPP, Questions 1.2 and 7.1](https://arxiv.org/abs/2002.12273v3). For this question it suffices to work with weak-star to weak continuous operators to a Hilbert space on JBW*-triples. [Normal restriction](normal.tex) and the bitranspose show equivalence. Do not substitute the one-state Jordan inequality. Its sharp constant is 2, as proved by the [matrix corner](state.tex).

## What works

* [The image perturbation](metric.tex) gives the sharp infimum √2 and uses no structure decomposition. The squared distance penalty is applied on the image of the unit ball. The perturbed function attains its maximum there. Pull back and use a first derivative to get a normal functional. In the second variation the error is a multiple of the same positive quadratic expression. Two other proofs use a [small operator perturbation](image.tex) or a [support inequality](baire.tex) with a formal [Lean check](formal/README.md).
* A dimension-independent extension of the method of KPP Proposition 3.4 would fail. [The exact finite formula](majorant.tex) shows the loss can approach two even in the presence of a tiny secondary functional. A fixed type II corner already exhibits a discontinuity. It is crucial to choose the perturbation before forming the seminorms.
* [Atomic triples](atomic.tex) permit passage to the endpoint. Bounds on individual ordered singular values survive weak-star passage against compacts. Keep the common limiting list and dominate each limiting density separately. The paired eigenvalues for skew factors and the alternating form for spin factors need their own arguments.

## Next mathematical operation

Study [the twisted fermionic example](obstacle.tex). It is a conditional obstruction. Positivity of the defect forces f plus a twisted copy of its right density to equal twice the prescribed diagonal. For a sequence of scalar biases δⱼ on auxiliary number projections it gives δⱼ → 0 and a bound on the squared commutators by a constant times δⱼ plus the squared spectral tail. The direct comparison of b58d985c was invalid since the conjugated right density is just the left density. The corrected comparison needs two commutator bounds. A summable tail estimate at scale wⱼ² controls the commutator with Zⱼ and, via a pair of consecutive automorphisms, the commutator with a transverse local unitary. That would contradict the moment 2wⱼ. We have no such tail rate. A proposed new experiment should use a finite exterior-power block at fixed occupancy to balance these biases and test whether the norm estimate survives mixtures of different blocks. The CAR identities of the present construction cannot simply be imposed on a fixed occupancy slice. A positive route should instead seek a coupled limit of two densities beyond the compact-operator argument. Approximate unitary equivalence alone does not supply an intertwining partial isometry in diffuse factors.

## Verification

Use `latexmk -pdf -halt-on-error paper.tex`, `python3 -B verify.py | diff -u checks.txt -` and the command in [formal/README.md](formal/README.md). The reviews refer to earlier concatenated drafts. The final files split these at input boundaries. The reviews of the sharp lower bound and both image proofs are in [reviews](reviews). The diffuse test is subsequent exploratory work. No external refereeing or claim of priority is implied. The mission retains the repository authorization to publish substantive dated math checkpoints on main, refresh before integration and never force-push.
