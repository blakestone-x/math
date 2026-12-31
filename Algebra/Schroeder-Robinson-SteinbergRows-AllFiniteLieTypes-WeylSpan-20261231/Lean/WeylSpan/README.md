# Weyl-span and class-dominance core

Sixteen Lean declarations prove the reflection-invariant span of the bad-root set, two routes to rank loss (irreducibility or explicit connected nonorthogonality), opposite-pair counting, finite absolute class dominance, quotient injective-lift bound and central-character cancellation. The integrated theorem derives the quantitative row lower bound from explicit root and class-value hypotheses. Algebraic group character formulas and class parametrization remain prose.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set LEAN_PATH to the built Mathlib library paths and run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/WeylSpan.olean" WeylSpan.lean
lean -j1 CheckWeylSpan.lean
```

Both independent logs agree and use standard Lean axioms only.
