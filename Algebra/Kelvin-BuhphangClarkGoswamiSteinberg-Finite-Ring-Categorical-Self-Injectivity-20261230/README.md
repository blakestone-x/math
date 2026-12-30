# Categorical self-injectivity of Hausdorff ample groupoid algebras over finite rings

**Status:** Complete analytic proof, independently reviewed three times. No external peer-review or formal-verification claim.

## Theorem

Let G be a nonempty Hausdorff ample groupoid with unit space X and let R be a nonzero finite unital ring, possibly noncommutative. The Steinberg algebra RG is categorically left self-injective if and only if all three conditions hold:

1. R is left self-injective.
2. X is extremally disconnected (the closure of each open set is open).
3. The range-source map (r,s): G → X × X is proper.

When X is compact this characterizes ordinary left self-injectivity, with properness equivalent to compactness of G. There is no second-countability condition. For noncompact unit space, properness does not mean global compactness; infinite discrete orbits with finite isotropy are allowed.

## Method and prior work

Necessity uses Baer's criterion on disjoint compact-open unit pieces to bound range and source fibers, then a dense locally constant fiber-count locus to force compactness of compact-unit reductions. Sufficiency uses a finite compatibility-set diagonal extension and proper-support realization of unitary coinduction.

[Buhphang–Clark–Goswami–Steinberg, arXiv:2612.10444v1](https://arxiv.org/abs/2612.10444v1) already establish the infinite-ring classification (Theorem 4.7 and Corollary 4.8), the classification for **all unital rings** with second-countable unit spaces (literal Corollary 4.12), compact-unit extremal-disconnectedness necessity (Proposition 4.11), flatness and passage of injectivity to compact-open corners (Corollary 4.3 and Proposition 4.4), and record the classical group-ring theorem (Theorem 4.1). Pierce's 1967 Corollary 24.2 already handles finite-field pure-unit groupoids.

The claimed extension concerns nonzero finite coefficient rings, potentially noncommutative, and arbitrary Hausdorff ample groupoids without second countability. No non-Hausdorff or new infinite-ring classification is asserted.

- `manuscript.tex` — complete proof.
- `VERIFICATION.md` — review and priority scope.

The proof is analytical, not based on finite testing.


[Compiled manuscript](manuscript.pdf).