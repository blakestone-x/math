# With ten hull vertices and two inactive vertices, seven diameters are impossible

**Theorem.** In a hypothetical 17-point Erdős–Pach #132 counterexample having ten strict convex-hull vertices, if exactly two hull vertices are incident to no diameter pair, at most six diameter pairs occur. The specific six-diameter shape with diameter chords 16, 17, 27, 37, 38, 49 is also excluded. No general ten-hull closure is claimed.

## Lens geometry and possible diameter forests

Use the [ten-hull cap from batch 965](https://github.com/blakestone-x/math/blob/f40ba816a04adce4b0526d9e91b67490c83987f6/notes/Fathom-proof-batch-2026-12-10-965utc.md) and the [two-inactive lens theorem from 966](https://github.com/blakestone-x/math/blob/c86b2ee2a452917d4992d30e4d94fe966be576ad/Erdos-132-convex-lattice/n17-diameter-cover/h10-two-inactive-lens-966/theorem.md). Label the inactive sites 0=A and 5=B, with the other boundary labels cyclic. They are at the second distance d. All diameters cross the chord AB, on each open side there are four active hull vertices, and there is a perfect matching of four diameters between those two sides. By crossing, it is the matching between i and i+5 for i=1,2,3,4. The only other candidate diameter edges join consecutive matching blocks, at most one of the two choices per gap. There are 27 labeled cases and ten after reflection/rotation of the chord labels. There are exactly three seven-diameter shapes. The earlier lens and adjacent-double argument in 966 excludes the last of them (type 9). Here we exclude the other two (types 7 and 8), as well as type 4 at six diameters.

## Exhaustive support and hull markings

The candidate d-chord pool uses the strict convex diagonal inequality against every diameter. Keep AB, discard all nonanchor pairs on the same side of AB, and require the heavy side with four nonextremes in its closed half-plane to contain a d-contact with each inactive anchor. Both rules follow from the half-lens inequality and the nine-point-core condition of 966. Every active hull vertex must support a nonextreme. A nonextreme's support is empty, one active site, or one adjacent active pair, by the ten-hull cap and the disk-contact lemma. An adjacent double cannot share a diameter center of degree at least three (966); no double footprint can repeat. The latter uses just the two circle intersections being on opposite sides of the supporting hull edge, or coinciding.

The finite input generator takes all possible collections of distinct doubles, then one obligatory singleton for every uncovered active vertex, then an arbitrary multiset of remaining singletons or empty supports. It tests the upper bound of four nonextremes on each closed side, applying the heavy-side constraint whenever four supports force a side. It retains only total second-distance multiplicities between 18 and 28 minus the number of diameters, and checks the nine-point-core condition through the independent-set bound on the combined diameter and second-distance graph. Every operation is a necessary filter. The closed-side and support tests are conservative when an inner position is unspecified. No no-four-cycle condition is used here.

For types 4 and 8 there are 22 surviving hull d masks each. For type 7 there are 208 masks, with 108 representatives under reflection. The two top-three rank-sum chambers are both exhausted for each selected hull mask using the pinned geometric rank checker from [batch 960](https://github.com/blakestone-x/math/blob/dba7d5d8367cb4ab6b23a14734a88afe17716b49/notes/Fathom-proof-batch-2026-12-10-960utc.md). There is no unsettled budget row.

| Forest type | Diameters | Hull masks tested | Rank-search nodes | Distinct full hull words |
|---|---:|---:|---:|---:|
| 4 | 6 | 22 | 275,411 | 1 |
| 7 | 7 | 108 reflection representatives | 636,974 | 6 |
| 8 | 7 | 22 | 278,607 | 0 |

## Exact planar obstructions

For each of the seven residual rank words construct the twice-Gram matrix for the nine vectors from hull vertex zero to the other hull vertices. Planarity forces all mixed 3-by-3 minors to vanish. Each minor is a homogeneous cubic in the eight squared-length ranks, equivalently in their positive consecutive gaps. In three words a full-rank certificate modulo 1009 forces the cubic span to be all 120-dimensional over the rationals, a contradiction. In the other four words, 119 modular pivots supply exact integer minor rows. Fraction-free rational row reduction in the consecutive squared-length gaps gives an explicit first row whose only nonzero entry is at the cube of the first gap. This forces the least squared length to vanish, another contradiction. No numerical geometry, modular coordinate assumptions, or optimization solver is used.

All three seven-diameter types in this two-inactive class are therefore excluded. The six-diameter type 4 is excluded separately. Other six-diameter types, other ten-hull inputs, and the unrestricted problem are not asserted here.

## Replay

Run python3 verify.py for the independently reconciled support, mask and stored rank ledgers. To reproduce exact rank outputs, run node rank.cjs TYPE MASK for each representative in type7.json and each (TYPE,MASK) heading in rank-4-8.out. Check every chamber's complete flag, and compare the emitted words; the type-7 ledger stores distinct words per mask and the raw number of leaves per chamber. Compile gram-pivot.cpp with C++17 and run python3 sign.py sign-words.json ./gram-pivot with SymPy installed. The Python checker expands the selected cubics exactly and verifies the four first-gap consequences.
