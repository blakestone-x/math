# Independent internal audit: regular forests and triple deletion (2250)

**PASS** on the specified maximum when the actual second length is L. I did not contribute to this proof. There is no conclusion here about arbitrary second ranks, a third-rank bound or general rarity. This is not external peer review, formal verification or a priority assessment.

The exact SHA-256 hashes checked were:

* theorem.md: `be4e59c22a64a030eb9f4b8f29d7ae8581547ebffc1139c42c530168d03d674e`
* verify.py: `bc7bbc7070533eb0d34d6c96485b5a8c6e7056519f1cfbc2d9f05791a38e880e`
* replay.txt: `c0d2da0db2eaca8ef6573b9c1f0185b4b1cd90a83de3dab29a399816eb244044`
* sorted raw concatenation: `b141101d65158787d581a42e8920c92e8c677130c0fb4f71c16b5c5232f14650`.

## Geometry

A deleted stride-three pair has its two interior positions retained: otherwise there would be four consecutive holes or a singleton retained run. This gives exactly e double-count corrections, also cyclically. Angular neighbors are at traversal stride two, so a pair of angularly adjacent holes requires a triple; three such angular holes would force a forbidden run. Thus all angular gaps and all corner offsets are as claimed. The displayed factorization establishing 2W<L expands exactly, and its bracket is positive already using the cubic term and x>.9. The radius function is strictly increasing for positive offsets through 3a by direct differentiation.

With two radii above W, their directions are either in the same open sector or miss opposition by more than 3a because distinct triple centers cannot have stride one or three. Maximizing over the two radial segments gives strict separation below L, including H=7. With one large radius, interpolation on its two boundary arcs forces the comparison at the sector center. Both endpoints of norm W are strict by 2W<L. The opposite direction then lies in the closed Voronoi cell relative to the two directions at offset 2a from the missing center. Its endpoints force X to equal the central corner and the opposite radius to equal r. Neither other triple sectors nor adjacent corners intrude, as stride two between centers is also impossible. The sector pair boundaries on the opposite side have a unique support at each far end.

## Incidences and attainment

The two corners of one sector pair cannot coexist. When a cut is present, a selected corner on either side must participate: on the opposite side use the strict interpolation from its corner to each far end when the central corner is absent. Cut participants are strictly exposed among extras by their partners, split into two linear blocks, and the crossing rule gives a chain of at most c−1 cut cells. A nearer participant and the far endpoint of a supporting half-arc block a farther participant by strict short-arc clipping, except for the explicitly isolated far-end case opposite a selected central corner. In that case both open half-arcs are outside the disk at that corner. Thus at most four active incidences can come from participants. Nonparticipants have at most one each. The simultaneous bounds 2t and t+3 give exactly the stated local allowance, and the corner budget outside sectors sums correctly.

Every prefix of the construction takes at most two new incidences per site, attaining two until the cap and one thereafter. The extra open-arc positions are distinct, avoid the two-support corners and give no extra cuts by the same localization and short-arc comparisons. All added distances stay below D. This includes b=0, h=1 and the case of zero active L-pairs, where the class with f=0 is rightly excluded.

## Diagnostics

The author replay matched exactly. [independent.py](independent.py) generates run compositions rather than scanning masks. It checks the prefix construction at H=7,9,…,21 with four additional positions at offsets of a third and two thirds of a sector half-width. It isolates the largest root of the relevant Chebyshev polynomial of the second kind using integer recurrence, brackets cosines by directed integer intervals, handles intentional ties by exact offsets, and checks strict distances with upper bounds. Run `python3 -IB independent.py` and compare [independent.txt](independent.txt); columns are H, words, triple blocks, pairs, prefixes. These are diagnostics only. Arbitrarily many added singles and unbounded odd H rely on the geometric proof.
