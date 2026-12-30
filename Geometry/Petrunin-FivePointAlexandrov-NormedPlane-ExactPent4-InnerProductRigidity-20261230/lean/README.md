# Petrunin Pent(4): finite negative-plane construction

This Lean supplement formalizes the full finite five-point witness construction in the accompanying proof of the normed-space Pent(4) rigidity theorem. The analytic repeated-positive-second-difference existence lemma remains a separate prose proof, so this does not claim that the full rigidity theorem is kernel checked.

## Verified proposition

The final theorem `PentFour.exact_pent_four_witness` holds in an arbitrary real normed vector space. Let u,v be the base and displacement (respectively q,hv in the manuscript) and D>0 be the scaled positive common second-difference surplus. Its only mathematical hypotheses beyond the space structure are
```
‖u+v‖² + ‖u−v‖² − 2‖u‖²       = 2(‖v‖²+D)
‖u+v+v‖² + ‖u‖² − 2‖u+v‖²     = 2(‖v‖²+D).
```
There is no added linear independence or distinctness hypothesis. It proves:

1. The five actual norm points (-v,0,v,u,u+v) are distinct. The first positive surplus alone suffices.
2. There exists 0<d<1. In zero-sum coefficient coordinates, the strictly negative plane has generators z=(1,-2-d,1,d,0) and xi=(0,-1,1,1,-1); their span is explicitly injective in the two coefficients.
3. The affine projection into a plane is represented concretely by the five coordinate pairs (d,0),(0,0),(0,d),(-1,-1),(-1,d-1). Its affine zero-sum kernel is exactly the above span, not only contained in it.
4. The literal associated form from the squared norm distances of the five actual points is strictly negative on every nonzero vector in this affine kernel. Exact Gram evaluations include W(z,z)=-2dD+d²‖u‖², W(xi,xi)=-2D and W(z,xi)=-dD.
5. Every ordered triple of distinct projected indices is noncollinear, by the exact two-coordinate determinant.
6. Exactly projected index 1 (zero-based array, hence source p2) is expressible as a convex combination of the other vertices. The formal predicate NonExtreme uses actual nonnegative real weights of sum 1 with the chosen vertex's weight 0, and equality of both projected coordinates. The proof establishes equivalence to a kernel vector with that vertex as its sole negative coordinate, then checks the coefficient inequalities. Thus exactly four vertices are extreme.

The kernel therefore verifies the algebra and finite convex geometry producing the source's Pent(4) pattern from the explicit common-positive-defect premise. It does not formalize the convex measure analysis yielding that premise from non-Euclidean norms, the Jordan–von Neumann characterization, or the general independence-of-negative-plane statement in the source's definition.

## Reproduction

Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a` and Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with Mathlib's manifest-pinned dependencies and prepared ordinary Lake cache.

```bash
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/pinned/mathlib bash build.sh
```

Set MATHLIB_DEPS if dependencies reside outside .lake/packages. The fresh build verifies pins, compiles the exact source and an independent importer, and matches the theorem names and standard-or-fewer axiom sets of all 19 declarations in both runs. No public CI assertion.
