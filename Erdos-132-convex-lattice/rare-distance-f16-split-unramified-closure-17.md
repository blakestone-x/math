# Split unramified dyadic residue-F16 case: dependency index

**Restricted theorem.** There is no 17-point Erdős–Pach #132 counterexample in the real-quartic ratio-field case having a dyadic completion unramified of degree four over \(\mathbb Q_2\) and whose metric is split there. This result concerns that local type only. It says nothing about the nonsplit residue-\(\mathbb F_{16}\) type, other local types, arbitrary quartic configurations, or general #132.

Use the [core bounds](../Erdos-132-grid/rare-distance-core-exclusions.md) and [split-coordinate normalization](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). There are eight squared colors: seven frequent, and the diameter as the sole rare color. Normalize each of the two projected coordinates to be integral with at least two coarse digits, and classify pairs as root just when both coarse digits differ. The root palette is nonempty: take two points differing in one projection; if their other digits are equal, a point with a different other digit differs from at least one of the two in both digits. The root palette cannot contain all eight actual squared colors, because 17 points and 16 possible first projection digits force a pair sharing that digit, hence deeper. Exact squared colors cannot occur at both levels because the common product scale makes their valuation depend only on the color.

The remaining exhaustive splits are:

| Actual root colors | Position of the diameter | Exclusion |
|---:|---|---|
| 1–5 | Either | [Earlier palette bounds](rare-distance-f16-five-frequent-root-17.md) and their pinned dependencies remove all palettes of size at most five. |
| 6 | Root | [Six root colors with the diameter](rare-distance-f16-six-root-with-diameter-17.md). |
| 6 | Deeper | [Positive shoulders](rare-distance-f16-six-frequent-positive-shoulders-17.md), [empty shoulders](rare-distance-f16-six-frequent-empty-shoulders-17.md), and the [two-rhombi lemma](rare-distance-split-rhombi-four-cross-colors.md). |
| 7 | Root | [Seven root colors with the diameter](rare-distance-f16-seven-root-with-diameter-17.md). |
| 7 | Deeper | [Trace-one obstruction](rare-distance-f16-seven-frequent-trace-face-17.md), [proper-span obstruction](rare-distance-f16-seven-frequent-proper-span-17.md), [nonmatching diameter](rare-distance-f16-seven-frequent-nonmatching-17.md), [matching diameter](rare-distance-f16-seven-frequent-matching-17.md). |

The [three-residue norm-graph proof](rare-distance-f16-seven-frequent-three-residues-17.md) is a separate analytic demonstration of a special case covered by the proper-span obstruction; its independent replay is optional.

The newly completed seven-color checkpoints replay in this order, all with Node.js 18 or later and no packages or input data:

    node verify_f16_seven_frequent_trace_face_17.js
    node verify_f16_seven_frequent_proper_span_17.js
    node verify_f16_seven_frequent_nonmatching_17.js
    node verify_f16_seven_frequent_matching_17.js
    node verify_f16_seven_root_with_diameter_17.js

For the six-color rows run the commands in their respective notes, notably the four-point ratio and two-deeper-shape verifiers for the empty-shoulder branch. The previous five-color theorem is an already assembled reduction and lists its earlier dependencies. No published prior result about a different residue-field size is used to turn this restricted theorem into a statement about all real quartic fields.

The [real quartic corollary](rare-distance-all-real-quartic-17.md) combines this restricted local closure with earlier global ramification and splitting constraints; the proof in this note remains local.
