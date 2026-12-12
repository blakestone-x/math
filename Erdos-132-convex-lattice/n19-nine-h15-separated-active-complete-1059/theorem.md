# Complete h15 separated-active exclusion for n19 exactly nine distances

**Theorem.** In a nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices, at least two diameter-active hull vertices are adjacent in hull order.

Equivalently, the case in which all diameter-active hull vertices are pairwise nonadjacent is completely excluded, for every diameter multiplicity. This does not exclude adjacent-active configurations and does not solve the full nineteen-point problem.

## Structural reduction

A diameter endpoint must be a strict hull vertex: a nonextreme convex combination lies strictly inside the radius-D disk about any proposed opposite endpoint. The diameter graph is nonempty.

The population-independent nine-rank cap framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`; see [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). It requires every diameter chord to have cyclic step at least five. A step-five chord bounds a directed span-ten cap, forcing two near-full diameter chords that make adjacent hull sites active. Therefore pairwise separation forces every diameter to have cyclic step six or seven.

The possible diameter neighbors of a hull vertex v occupy the consecutive block v+6,v+7,v+8,v+9 modulo15. At most two members of that block can be active under separation. Thus diameter degree is at most two. An independent set on a15-cycle has at most seven sites (its members and their distinct immediate successors are disjoint). Consequently there are at most seven diameter edges by degree sum. It remains to check multiplicities1 through7; multiplicity zero is impossible and multiplicities at least8 are excluded analytically.

Disjoint diameter edges cross by the strict convex quadrilateral diagonal-sum inequality. There are30 possible step-six/seven hull chords. Independently enumerate every m-subset of these chords, retain exactly those whose active set is separated and whose disjoint edges cross, and identify only rotations and reflection. This direct enumeration yields the table below. No full graph is omitted by this reduction; necessary conditions may retain unrealizable graphs, which is harmless because every retained type is excluded by a cited proof.

## Exact source coverage, not just counts

|Diameter multiplicity|Labeled graphs|Dihedral types|Complete proof dependencies|
|---|---:|---:|---|
|1|30|2|1024|
|2|240|12|1025 and1026|
|3|575|24|1028,1030,1047 and the current1059 P3-plus-edge packet|
|4|570|22|1050|
|5|318|14|1057 five-diameter packet|
|6|105|4|1057 six-diameter packet|
|7|15|1|1058|
|Total|1853|79||

`verify.py` recomputes every direct graph set and checks equality, at each multiplicity, to the union of literal canonical edge lists from the referenced proof packets. These lists were fetched from their published `independent.json` files at the exact revisions below and are preserved in `pinned-shapes.json`. The new thirteen-type list is copied from the current P3-plus-edge packet into `new-p3edge-shapes.json`.

The multiplicity-two comparison includes the two separated stars from1026, not only the ten matching types from1025. The multiplicity-three comparison includes seven matchings, four P4 types and thirteen P3-plus-edge types. No triangle survives: its three cyclic gaps would each be at least six and could not sum to15. Each union is checked as an exact set, not inferred from the number of entries.

## Immutable published dependencies

- m=1: [`../n19-nine-h15-m1-1024/theorem.md`](../n19-nine-h15-m1-1024/theorem.md), `acbdb1b9adb458cd36af60792dfe502dc1a02207`.
- m=2 matching half: [`../n19-nine-h15-m2-separated-1025/theorem.md`](../n19-nine-h15-m2-separated-1025/theorem.md), `80d9a53eedceb5c0a37a2dc2c523fb7642a630ad`.
- m=2 contact/star half and combined theorem: [`../n19-nine-h15-m2-contact-1026/theorem.md`](../n19-nine-h15-m2-contact-1026/theorem.md), `ad6a96eba3433c1afbb7bff95ba49090c0946f30`.
- m=3 matching step-six part: [`../n19-nine-h15-m3-step6-1028/theorem.md`](../n19-nine-h15-m3-step6-1028/theorem.md), `391ddbd1a7c3cf6673fd9dc82a051131f0828544`.
- m=3 matching all-step-seven part: [`../n19-nine-h15-m3-step7-1030/theorem.md`](../n19-nine-h15-m3-step7-1030/theorem.md), `2cac7cb407b873ef8e0c6d002b5ff573217b37f2`.
- m=3 P4: [`../n19-nine-h15-m3-p4-separated-1047/theorem.md`](../n19-nine-h15-m3-p4-separated-1047/theorem.md), `e341bc511a417b4cc8540adc7b65b1fd09ac8c72`.
- m=4: [`../n19-nine-h15-m4-separated-1050/theorem.md`](../n19-nine-h15-m4-separated-1050/theorem.md), `552317add6f38506e3d3282a3c9dceecd79eb040`.
- m=5: [`../n19-nine-h15-m5-separated-1057/theorem.md`](../n19-nine-h15-m5-separated-1057/theorem.md), `a88637d5204e965ccf1b56337862a353eb832676`.
- m=6: [`../n19-nine-h15-m6-separated-1057/theorem.md`](../n19-nine-h15-m6-separated-1057/theorem.md), `a88637d5204e965ccf1b56337862a353eb832676`.
- m=7 and the analytic ceiling: [`../n19-nine-h15-m7-separated-1058/theorem.md`](../n19-nine-h15-m7-separated-1058/theorem.md), `90381e2ae5ea033bc0e41b9614c964284d0fbe79`.

The remaining m=3 P3-plus-edge dependency is the co-published [`../n19-nine-h15-m3-p3edge-separated-1059/scope-index.md`](../n19-nine-h15-m3-p3edge-separated-1059/scope-index.md), whose current proof closes all thirteen types with a full portable replay. This is an explicit dependency, not an inference from its shape list alone.

The referenced proofs include their geometric off-hull bounds, exhaustive nonmaximal second-distance masks, exact grouped residuals, and complete unbudgeted terminal searches. The n19 counterexample circle-cap dependency is explicit in those packets. No unresolved cutoff or earlier n17/n18 population is imported.

Since every possible separated-active diameter graph lies in one of the79 excluded types, separation is impossible. The asserted adjacent pair need not itself be a diameter edge; both vertices merely participate in diameter pairs.

## Portable synthesis check

Run `python verify.py`. It requires only Python's standard library and the two saved JSON files. It verifies the immutable revision metadata, enumerates the complete graph families from the30 eligible chords, checks degree and active-set bounds, and compares their canonical sets against the exact source unions. It does not rerun the large geometric searches; those are separately reproducible in the cited proof packets.

Five required files: `theorem.md`, `verify.py`, `pinned-shapes.json`, `new-p3edge-shapes.json`, `replay.txt`.

This is a classical dependency synthesis with an exact finite scope audit, not a Lean formalization. No adjacent-active h15 configuration or other strict hull size is ruled out here.
