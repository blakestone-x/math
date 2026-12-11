# Nineteen points with eight distances: thirteen strict hull vertices are impossible

**Theorem.** A nineteen-point counterexample to Erdős–Pach #132 determining exactly eight distances cannot have thirteen strict hull vertices.

Use the [nineteen-point cover proof](../n19-eight-cover-1014/theorem.md), which requires diameter vertex-cover number at least six. Hopf–Pannwitz gives at most thirteen diameter pairs, since all diameter endpoints lie on the strict hull. Thus six through thirteen diameter edges suffice and graph types with a five-vertex cover are inadmissible. Every smaller distance occurs at least twenty times.

Use the size-generic cap descent, diameter/crossing incidence, ear/wedge, ordered-product, convex trapezoid and SSS rules of the [prior complete rank proof](../n18-h15-eight-complete-996/theorem.md), now with thirteen strict hull vertices and 78 chord slots. The hypothetical full set has **six nonextreme sites**. For each diameter type the ear/wedge profiles upper-bound the second-distance neighbors of any one nonextreme by C. No pair of nonextreme sites can be at the second distance, hence the necessary number of rank-seven hull marks is at least **20−6C**. The independent census records C=2 for these types. The rank code uses the exact five-cover test and fresh nineteen-point marking threshold; no eighteen-point hull population rule is used. Cocircularity is not imposed in the rank search.

The independent integer census matches 654 admissible diameter types and 162,304 full rank-seven markings. The correct-size C++ and pure JavaScript first-pass receipts agree for all eight diameter edge counts, with 161,304 grouped visits. The two terminal engines agree on all 73 residual rows, totaling 11,484 retry visits and 127 rowwise-distinct words. Every one of the ten chambers per row is exhausted without cutoff.

For each word an equal-diagonal convex quadrilateral with equal opposite sides forces four concyclic sites. Repeatedly joining the resulting circles when they share three strict hull sites certifies that all thirteen hull points lie on one circle in every word.

The previously proved [regular-grid saturation](../n18-h13-eight-complete-999/theorem.md) now applies verbatim. Its proof needs only thirteen distinct cocircular sites in any set with at most eight distances. Kneser's theorem puts the sites on one regular grid of order 13–17, and the exact saturation bound is at most seventeen total sites. It does not assume the full set has eighteen points. It therefore forbids nineteen points too.

## Replay

Run `python3 verify.py` for the hash-checked terminal records, census totals and exact circle-word checker. With `--pure` it also regenerates both ranks stages in pure JavaScript; with `--native` it instead builds the C++17 engine for thirteen hull sites and regenerates both rank stages. Add `--independent` to regenerate the separate Python input census. The compact receipt archive is restored locally at replay time. The saturation checker is in the linked prior packet.
