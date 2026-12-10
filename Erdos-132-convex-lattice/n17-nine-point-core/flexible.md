# Flexible nine-point cores at n = 17

This continues the [rigid nine-point exclusion](README.md). The only
nonrigid cases of [Amit–Claude Proposition 18](https://hexagonmath.org/pdf/2610.00534v3)
are their zero-based patterns 124 (five lengths) and 520 (six lengths).
Use the rational parameterizations in their pinned `fifteen.py`: the
function `family` independently checks the saturated lexicographic
Gröbner basis and verifies the parameter substitutions. Work over Q(s).

## Why a finite list of values suffices

For old radii S and b = 8−|S|, an additional point is a circumcenter or
has old radii to at least 9−2b core vertices. In both families every such
anchor set contains a noncollinear triple over Q(s). A specialization can
break this fact only when a previously nonzero triple determinant vanishes.
Keep all these exceptional factors, plus the metric's basis determinant
factor. The original length formula denominators have no real roots.

Enumerate all generic circumcenters and the candidate obtained from
each sufficient anchor triple and each assignment of three old radii.
An anchored candidate whose first old-radius equation is not an identity
only works at a zero of that equation. Add these factors as well.
For the remaining rational-function candidates, a point with more than b
new radii can become valid only if, in every group of b+1 generic new
radii, two lengths become equal or one equals an old length. Intersect
the irreducible factor sets of these group conditions. Off their union,
off the determinant roots, and away from all poles, the specialized
candidate points are images of the generic list. Distinctness of the
core's prescribed radii is part of having that particular pattern; if
two old labels coincide the set belongs to a different pattern.

Pattern 520 has seven generic candidate points, too few for eight
additions. Pattern 124 has 19. Its exact generic Q(s) search has no
eight-point completion. For each rejected search prefix, retain any
b+1 of its distinct generic new radii; it can survive specialization
only at a zero of at least one pairwise difference among these radii
or a difference between one of them and an old radius. Include all such
factors from every rejected prefix. This is sufficient even if two
generic candidates coincide after specialization, since any eight
distinct points can still be assigned eight distinct preimages.

Finally, enumerate planar cores at every retained real root, rebuilding
the core at the root rather than evaluating a potentially singular
candidate formula there. Reuse the rigid core checker, including
the collinear and mixed-field fallback. This tests the full positive
definite solution set on the exceptional parameters, not just rational
parameter values or a sample of the curve.

From the pinned upstream checkout's `seven-distances` directory, run
with Python 3 and SymPy:

```bash
PYTHONPATH=.:fifteen:fourteen python /path/to/flex9.py 124 6 --sieve
PYTHONPATH=.:fifteen:fourteen python /path/to/flex9.py 520 6
```

The number after the pattern index is the worker count.

### Optional exact-arithmetic speedup

Use `--sieve` after the worker count to reduce the time for family 124.
The optimization evaluates the field generator at a root of its defining
polynomial modulo a small prime, only when the required denominators can
be inverted. For an anchor solve whose determinant is invertible there,
it rejects only a mismatched first radius or a modular set of new radii
already larger than the budget. Such a rejection is valid because
reduction preserves all equalities and can merge lengths, but cannot
split a true single length into several residues. All survivors are
checked exactly in the base field, and failed reductions and singular
anchors fall back to exact calculation. The collinear and radical
fallback paths are unchanged.

## Verified replay

| Pattern | Generic extension candidates | Exceptional factors | Factors with realizations | Real embeddings | Retained 17-point placements |
|---|---:|---:|---:|---:|---:|
| 124 | 19 (20 budget-witness groups) | 278 | 272 | 562 | 0 |
| 520 | 7 | 384 | 377 | 756 | 18, each with eight distances and four rare |

The family counts are over parameter factors and embeddings, not
deduplicated similarity classes. Neither branch had an unresolved
radical or a counterexample.
