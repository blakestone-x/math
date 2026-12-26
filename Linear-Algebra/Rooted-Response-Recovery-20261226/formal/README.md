# What Lean verifies

The two files contain nine named theorems with an axiom report for each. They were elaborated and kernel-checked on Lean 4.19.0. [The build log](build.txt) lists only the standard axioms `propext`, `Classical.choice` and `Quot.sound`. No proof placeholders or additional axioms are used.

## Reproduction

From this directory with Lean managed by elan, run

```sh
lake build
```

The manifest pins mathlib to `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The run used an existing checkout of that revision with source-built dependencies because the usual binary cache was unavailable. A source-only build can use `MATHLIB_NO_CACHE_ON_UPDATE=1`. For the propagation result alone, `lean Moments.lean` works with just Lean and its standard library.

## Scope

* [Inversion.lean](Inversion.lean) proves path peeling, two-load recovery of a terminal edge and diagonal (including the zero exception), the fork identity and its two-setting consequence, same-layer uniqueness and the chorded-cycle separation step. The algebra is over arbitrary fields. The fork equations are the cleared two-by-two inverse formulas. The distinct-gain assumption comes from strict inverse order in the manuscript. The algebra does not establish that matrix inequality or the graph reduction.
* [Moments.lean](Moments.lean) defines the layer condition, entrywise cutoff certificate, matrix-vector iteration and moment as list sums. It proves finite propagation, agreement below the moving cutoff, and `moment_cutoff` for every order $j$ with $j+2<L$. For ordinary matrices take the list of indices once each and usual arithmetic. The result is more general, requiring only three elementary zero identities. It is conditional on entry agreement supplied by the breadth-first lemma and the same coupling vector after switching.

The formal scope ends there. The graph reconstruction, optimality, approximation theory, computational complexity and noisy asymptotic results in the manuscript remain prose proofs.
