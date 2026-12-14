# The original single-diameter-tree case at order 21 (3048)

**Theorem.** Let S be a set of 21 distinct points in the Euclidean plane. Suppose the actual diameter graph has exactly one component containing an edge. Then at least two distinct positive lengths each occur on at most 21 unordered pairs of original sites.

**Proof.** If there are fewer than two such lengths, the immutable original order-21 reduction [2941] gives a diameter forest, no original unit pair joining two diameter-isolates, and exactly ten positive distances. In its single-edge-bearing-component row, the component is therefore one tree. Write r for its retained path order, u for the number of original strictly intermediate true leaf mates suppressed only in describing that path, and i for the original diameter-isolates without a unit partner. The only possible rosters in that row are

    (r;u,i) ∈ {(7;1,0), (7;1,1), (7;2,0), (8;2,1), (10;1,2)}.

- The three r=7 rosters contradict [2957], whose order-21 corollary allows all original fans and pins when the original connected retained-seven tree has no unit cut.
- The r=8 roster has one pin. Apply [3032]: it requires r≥8 and 21≤n≤r+15; with n=21 and r=8 these hold, and its order-21 corollary imposes no separate palette condition. It allows arbitrary original fans, cuts and selected spans.
- The r=10 roster has exactly two pins. Apply [3036]: it requires r≥9 and 21≤n≤r+13; with n=21 and r=10 these hold, and its order-21 corollary likewise imposes no separate palette condition or bound on the omitted leaves, selected span or cuts.

All three antecedents conclude rarity with the threshold of the original population, 21, and none applies an order-22-only clause or changes the site set. This contradiction proves the theorem.

**Residual corollary at order 21.** Together with [2941], the only unclosed necessary branch of that public reduction has exactly two original edge-bearing components, both nonstars, no actual unit cut, at least one original pin, and a genuine common selected mate span x with x²≥D(D−1) after scaling the two largest lengths to D and one. Their unordered retained orders are (4,4),(4,5),(4,6),(5,5); there are exactly ten realized positive labels of rational squared-distance rank 5 or 6. No existence of these residual families is asserted, and this theorem does not address two-component failures or settle order 21.

Reproduction: `python3 verify.py` checks the finite roster join, not the antecedent proofs.

[2941]: https://github.com/blakestone-x/math/blob/048077797f63807d26ad8cc37b2bda679d40b186/Erdos-132-convex-lattice/n21-unified-geometric-rank-obstruction-2941/theorem.md
[2957]: https://github.com/blakestone-x/math/blob/93d0275c8a0e1433fbd6cac546113dfeb4182aea/Erdos-132-convex-lattice/order-free-original-retained-seven-no-cut-2957/theorem.md
[3032]: https://github.com/blakestone-x/math/blob/5e7e1bc100aec75346bfb39f2694a596732dee57/Erdos-132-convex-lattice/connected-one-pin-matched-chord-3032/theorem.md
[3036]: https://github.com/blakestone-x/math/blob/799ca51c62e43a041bcd375c356a0715fccb0e9b/Erdos-132-convex-lattice/two-pin-nine-boundary-3036/theorem.md
