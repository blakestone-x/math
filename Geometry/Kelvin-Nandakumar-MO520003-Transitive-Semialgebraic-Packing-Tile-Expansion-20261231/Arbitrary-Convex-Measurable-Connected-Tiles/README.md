# Arbitrary convex packing-to-measurable-connected-tile expansion

This companion removes the semialgebraicity hypothesis from the [parent packing-to-compact-tile theorem](../README.md), while weakening the tile convention to bounded Borel path-connected regions, not necessarily closed.

Every transitive periodic packing of congruent copies of an arbitrary full-dimensional compact convex body in Euclidean space admits an equivariant enlargement into congruent bounded path-connected measurable tiles, with pairwise measure-zero intersections. Their individual volume equals body volume divided by packing density. If the input packing is globally optimal, this is the infimum and attained minimum under the bounded measurable tile convention.

The construction awards points to the lexicographic minimum of squared distance to a body and minus its shrinking derivative, then adjoins the original body. Common-projection ties are null by convex separation and Fubini. The award relation persists along the segment to the winning projection, which proves path connectivity without taking a Hausdorff limit.

The exact regular pentagon value (3/(5-sqrt5)) follows from Hales–Kusner's earlier packing theorem and the parent compact semialgebraic construction; this companion is a generalization in body class, not a new packing density result. No claim of compactness, regular-closedness, optimal perimeter, trimming, nontransitive packings, or unbounded tiles.

- [Manuscript](manuscript.pdf) ([TeX source](manuscript.tex))
- [Verification](VERIFICATION.md)
- [Original MathOverflow question](https://mathoverflow.net/questions/520003/to-expand-and-trim-a-regular-pentagon-into-tiles)
- [Hales–Kusner density theorem](https://arxiv.org/abs/1602.07220v2)
