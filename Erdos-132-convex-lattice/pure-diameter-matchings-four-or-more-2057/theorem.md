# A second rare length for every diameter matching with at least four edges

**Theorem.** Let S consist of n distinct planar points. Suppose its
whole diameter graph is a matching of f≥4 edges and any number of
isolated vertices. Write D,1,d for the three largest distinct
lengths in decreasing order, after normalizing the second to one,
and μ for multiplicity on unordered pairs. Then

    μ(1)>n   ⇒   μ(1)+μ(d) ≤ 2n−ℓ,   hence μ(d) ≤ n−1−ℓ.

Here is the meaning of ℓ. A cut is a unit pair between isolated
vertices of the diameter graph. Its endpoints lie in opposite
gaps of the cyclic list of the 2f diameter endpoints, read in
the convex polygon of diameter and cut endpoints. For each pair
of opposite gaps carrying cuts, take the number of components of
those cuts on their own endpoints, minus one. Sum over the
occupied gap pairs to obtain ℓ; the empty sum is zero.

**Consequently at least two of the three largest lengths occur
at most n times each.** Indeed μ(D)=f≤n/2, and either μ(1)≤n
or the displayed implication applies. There is no requirement
on n beyond the hypotheses, the sizes or orientation of the
gaps, active unit pairs, the number of cuts or their components,
or how many sites avoid both largest lengths.

## Proof by partition of the gap

The [matching barrier, 1926](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives existence of these ranks. Use σ=D−1, p=D²−1 and δ=1−d².
Since f≥4 gives D<1.084, the sign comparison between d and
2−D is unchanged by squaring. Thus

    D+d>2    ⇔    δ < 1−(2−D)² = p−2σ².

Assume μ(1)>n. The following three results apply to the same
normalization and definition of ℓ.

* If δ<p−2σ², apply the [low-deficit all-arm bound, 2051](https://github.com/blakestone-x/math/blob/5b6fb158b76e6ed7f1c52c5fe281057456ae222f/Erdos-132-convex-lattice/low-deficit-all-cut-arms-2051/theorem.md).
  This permits all missing arms as well as no cuts.
* If p−2σ²≤δ≤p, apply the [radial strip bound, 2055](https://github.com/blakestone-x/math/blob/4e0e90e7a06f8af7ce5b7591e75c0764f99545c7/Erdos-132-convex-lattice/near-high-deficit-matching-cut-bridge-2055/theorem.md).
  In particular this handles D+d=2 and any saturated cut strips
  in this range.
* If δ>p, apply the [high-deficit bound, 2008](https://github.com/blakestone-x/math/blob/b0bdd76005f1011835e51b0def314fa07ce71f1e/Erdos-132-convex-lattice/high-deficit-diameter-matching-with-cuts-2008/theorem.md).
  Its hypothesis is δ≥p, so the upper seam is covered twice.
  It uses h for f and permits active unit contacts.

Each gives μ(1)+μ(d)≤2n−ℓ, proving the theorem.

This is a synthesis, not a fourth independent proof. It does
not assert the sum bound when μ(1)≤n. It concerns the **whole**
diameter graph, not a matching found inside a larger graph;
smaller matchings and shared diameter endpoints are not covered
by this argument.
