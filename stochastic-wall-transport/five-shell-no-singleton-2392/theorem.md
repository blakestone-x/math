# An eight-coordinate five-shell frame cannot have a singleton column

On the standard $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, consider five real pointwise orthonormal columns taking values in $\mathbb R^8$. Their individual Fourier supports lie on the squared lattice shells $32,33,441,2466,2467$, respectively. A singleton means support on exactly one antipodal pair of nonzero frequencies.

**Corollary.** Every column has at least two different antipodal frequency pairs.

**Proof.** The [public singleton lifting application](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/application.md) assembles the at-most-one-singleton bound for precisely these shells and ambient dimension. If a singleton exists it is therefore the only one. The possibilities are exhausted by the following exact public statements.

| Shell | Exclusion |
|---|---|
| 32 | [2379, Corollary 1](https://github.com/blakestone-x/math/blob/ebe0cb9b2c6f32b5c824dfb1079717a1adbf5ff3/stochastic-wall-transport/five-shell-s32-four-shell-seven-2379/theorem.md) |
| 33 | [2373](https://github.com/blakestone-x/math/blob/03225986602740d94cdf9f12784a7eb8b03e608c/stochastic-wall-transport/five-shell-two-high-matchings-2373/theorem.md) |
| 441 or 2466 | [2366, singleton application](https://github.com/blakestone-x/math/blob/f4c164de8ec51327ea0df2be2e212ed376883b88/stochastic-wall-transport/five-shell-six-space-carrier-2366/application.md) |
| 2467 | [2376 v2, five-shell consequence](https://github.com/blakestone-x/math/blob/12d0d423987bcc7b69404a42e31e55df68d2554e/stochastic-wall-transport/four-shell-seven-coordinates-2376/theorem.md) |

So no singleton exists. Each column has norm one and is real, hence its support is nonempty and invariant under negation. It follows that it has at least two pairs. $\square$

This is a synthesis of scoped, previously published results. It does not prove or disprove existence in eight ambient coordinates. The ten exact public file hashes and the scope of the separate interface review are recorded in [audit.md](audit.md). No additional finite search is needed for this implication.
