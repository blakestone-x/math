# Complete unique-step-six, one-adjacency matching subgroup

**Combined theorem.** In a nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices, the three-edge diameter matching cannot have exactly one adjacent pair among its six active endpoints and exactly one cyclic-step-six diameter.

This combines three disjoint scoped proofs. It is not a full three-diameter or full one-adjacency exclusion.

## Exhaustive partition

The population-independent diameter cap bound forces every matching diameter to have cyclic step at least six: step five would force two more diameters sharing endpoints, and smaller steps violate the cap bound. Steps are thus six or seven.

Disjoint diameters cross, and the diameter matching on six cyclic endpoints pairs opposite endpoints. Direct endpoint enumeration gives1050 labeled six-subsets with exactly one adjacent pair and38 dihedral forced matching shapes. Of those, exactly nine have all steps at least six and exactly one step six. The generic123-type diameter census independently gives precisely the same nine shapes.

Let C,D be the unique adjacent active pair and let A,B be their respective diameter mates. Exactly one of the following occurs:

1. The unique step-six chord meets neither C nor D. There are exactly two types.
2. It meets C or D and A,B have cyclic separation three. There are exactly three types.
3. It meets C or D and A,B have cyclic separation two. There are exactly four types.

These alternatives are disjoint by definition. The two independent graph enumerations verify that their union is the entire nine-type set; no other separation occurs in that set. `verify.py` checks canonical set equality for both enumerations and the partition sizes2,3,4, not just their sum.

## Pinned proofs

|Part|Types|Full d-masks|Grouped visits|Terminal masks|Terminal visits per order|
|---|---:|---:|---:|---:|---:|
|Step-six chord disjoint from adjacent pair|2|296,819|13,900|9|154|
|Incident, mates separated by three|3|520,166|68,466|9|180|
|Incident, mates separated by two|4|649,126|49,298|0|0|
|Total|9|1,466,111|131,664|18|334|

- Disjoint part: [`../n19-nine-h15-m3-adj1-one6-disjoint-1034/theorem.md`](../n19-nine-h15-m3-adj1-one6-disjoint-1034/theorem.md), commit `b10a3a960a6da3eaa5158193d89c3f9838e16a0b`.
- Separation-three part: [`../n19-nine-h15-m3-adj1-one6-gap3-1039/theorem.md`](../n19-nine-h15-m3-adj1-one6-gap3-1039/theorem.md), commit `4430989c11f9d99e8f464ec8ffd6a05ee700bc6a`.
- Separation-two part: [the current theorem](theorem.md), with its complete portable replay.

Each proof uses the same independently justified off-hull bound of at most five second-distance pairs, hence at least fifteen on the hull. All complete full-mask families, including nonmaximal masks, are checked. The two earlier packets retain and separately eliminate every grouped residual by unbudgeted terminal search in both rank-value orders. The current packet has no grouped residuals.

The scope does not include any all-step-seven one-adjacency matching, nor diameter graphs with a different endpoint adjacency pattern, nor nonmatchings. Previously proved all-step-six and exactly-two-step-six subgroups are separate and are not counted here.
