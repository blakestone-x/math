# One split diameter, all deficits

**Theorem.** Let S be n distinct planar points whose **entire**
diameter graph, apart from isolated vertices, is one path of two
edges and at least three further single-edge components. Thus the
single edges are disjoint from one another and from the path.
There are two distinct distances in S each occurring on at most
n unordered pairs.

More precisely, normalize the second-largest distinct distance
to one. Write D>1 for the diameter, d for the third-largest
distinct distance, and μ for multiplicity. Then

    μ(1)>n    ⇒    μ(d)≤n−1−ℓ.

Here ℓ is nonnegative. There are no additional assumptions on
the number of isolated vertices, unit pairs or their placements.

**Proof.** Call the diameter endpoints active. A cut is a unit
pair with both endpoints inactive. The active sites are strictly
exposed by the disks centered at their diameter partners. In
their cyclic order the two leaves of the path form one block;
collapse this block for indexing and pair opposite blocks. Each
jump between consecutive components represents two opposite
gaps in the active polygon. Every cut connects such a pair of
gaps. For each occupied jump take the number of connected
components of the cuts there, on their endpoints, minus one.
Sum these values to obtain ℓ, with empty sum zero. These
definitions agree in the following two proofs, including at
the wrap and on the two jumps incident to the split. The active
order, placement of cuts and existence of d are justified in
§§1–2 of the first and the setup and accompanying geometry
of the second.

Put p=D²−1, δ=1−d², and assume μ(1)>n.

* If δ≥p, [2025, Theorem (1)](https://github.com/blakestone-x/math/blob/074fdfcde41381bfa9f80227043af50e7267d12d/Erdos-132-convex-lattice/high-deficit-single-fan-diameter-2025/theorem.md)
  gives μ(d)≤n−1−ℓ.
* If δ≤p, [2064, Theorem](https://github.com/blakestone-x/math/blob/04c0de9c0a0cce3df48f9c148d44561c5608390f/Erdos-132-convex-lattice/low-deficit-single-fan-diameter-2064/theorem.md)
  gives μ(1)+μ(d)≤2n−ℓ. Since μ(1)≥n+1 by integrality,
  the same bound on μ(d) follows.

The overlap δ=p leaves no gap. For the rarity conclusion, the
diameter itself occurs only once per single-edge component and
twice on the path, hence fewer than n times. Take the second
distance to be one if μ(1)≤n and d otherwise. ∎

This synthesis asserts the common conditional bound, not a
combined multiplicity bound in the high-deficit range. It does
not apply to fewer than three extra edges, other diameter
components, or a single path specified merely as a subgraph.
