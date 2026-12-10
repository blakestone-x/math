# Flexible nine-point cores at n = 17

This continues the [rigid nine-point exclusion](README.md). The only
nonrigid cases of [Amit–Claude Proposition 18](https://hexagonmath.org/pdf/2610.00534v3)
are their zero-based patterns 124 (five lengths) and 520 (six lengths).
The complete specialized replay currently excludes family 520. Family 124's
generic exclusion and exceptional list are recorded separately; this note
does not claim its exceptional specializations are all excluded.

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
PYTHONPATH=.:fifteen:fourteen python /path/to/flex9.py 124 6
PYTHONPATH=.:fifteen:fourteen python /path/to/flex9.py 520 6
```

The last argument is the worker count.

## Verified replay

- **520 (six old lengths):** seven generic candidates, 384 exceptional
  irreducible polynomials, 377 with at least one admissible planar embedding
  (756 embeddings total). The specialized exact search retained 18 placements,
  each with eight distances and four rare distances. No radical candidate
  or counterexample survived.
- **124 (five old lengths):** 19 generic candidates, 20 radius-budget witness
  groups, and 278 possible exceptional factors. The generic search found no
  eight-point extension. The exceptional replays are not included in the claim.
