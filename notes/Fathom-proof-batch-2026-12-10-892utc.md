# Fathom proof batch 892: fourteen hull vertices and nine diameters are impossible

**Theorem.** A hypothetical 17-point counterexample to the first Erdős–Pach #132 assertion cannot have exactly fourteen strict convex-hull vertices and nine diametral pairs. None of the component exclusions or the local cycle bridge uses the nine-point-core theorem. This does not rule out the other hull sizes or diameter multiplicities.

The original 17-point reduction supplies exactly eight lengths, each nondiameter occurring at least eighteen times. The [local cycle bridge](https://github.com/blakestone-x/math/blob/56ec38676bccae7591e7decf0c08b69b2eacf32b/notes/Fathom-proof-batch-2026-12-10-872utc.md) excludes cyclic diameter graphs in this slice. All diameter endpoints lie on the hull. A forest with nine edges and k nontrivial components occupies 9+k vertices, so on the fourteen hull vertices k is one of 1, 2, 3, 4, 5. Close them by:
- **1 and 3:** [pure geometric coupled-profile proof](Fathom-proof-batch-2026-12-10-891utc.md).
- **2:** [new Ptolemy product-order proof](../Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-complete-892/two-component-ptolemy-closure.md).
- **4:** [isosceles-trapezoid common-product proof](https://github.com/blakestone-x/math/blob/23afec63720cbb96b4b8864928f20b8e111f1b4f/notes/Fathom-proof-batch-2026-12-10-887utc.md).
- **5:** [geometry-only five-component proof](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/notes/Fathom-proof-batch-2026-12-10-861utc.md).

For the new two-component case, Ptolemy and comparisons between forced trapezoid product groups reduce 354 hull t markings to four. Three fail the pinned seven-run obstruction; in the fourth the third distance can occur on at most fifteen pairs, short of eighteen. The stronger d-only product filter retains 393 candidate markings across all five component counts, without asserting any is realizable.
