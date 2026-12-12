# Further nine-hull subcubic diameter exclusions

**Theorem.** For a hypothetical 17-point Erdős–Pach #132 counterexample with nine strict hull vertices, none of the complete diameter-edge sets in this table is possible. Vertices 0 through 8 are in cyclic order.

|Case|Complete diameter edges|Hull t masks|Attachment lists over all d masks|t masks passing single-site|Coupled instances|Nodes|Leaves|Survivors|
|---|---|---:|---:|---:|---:|---:|---:|---:|
|1|03,04,05,16,27,38|8768|2236|1185|11911|598366|2753|0|
|2|03,04,05,15,16,27,38|10368|2236|1374|12347|1254856|25209|0|
|3|03,04,14,15,16,27,38|7408|2425|1076|12156|1283667|323|0|

## Certificate

Use the [pinned nine-core, active-center, ear and coupled-geometry inputs](https://github.com/blakestone-x/math/blob/5840188bda0560f02763d4d8dd4f4cee90286784/Erdos-132-convex-lattice/n17-diameter-cover/nine-hull-subcubic-893/nine-hull-two-degree-four-cases.md). As in the preceding seven-diameter certificates, each inner site has at most two hull d-neighbors; all possible doubles are distinct consecutive hull pairs. For every chosen subset of doubles the checker computes its path components and tests that at most one contains an internal hull D/d chord. Every unchorded component must have a singleton (otherwise replacing its k−1 double neighbors by its k hull vertices gives an independent nine). The eight sites thus lie in known order on the strictly convex intersection boundary. All singleton placements are tested. There are seven individual hull d candidates and seven candidate doubles in every case here, so at least three d candidates must actually be marked to reach 18 d pairs. The local diagonal tests and attachment enumeration give exactly 99 actual-candidate d masks per row. For each, all subsets of its permitted hull t pool are tested; no t subset is rejected solely on external numerical coordinates. There are no upper multiplicity assumptions specific to a particular number of diameter pairs.

The single-site sign enumeration, bridge bounds, paired t-versus-lower ray test, convex disk tests, and full upper-three-radius two-circle criterion are as in the pinned proof. The following early prunings preserve every possibility. First, circles about distinct sites with assigned exact radii have at most two common sites. Before searching, compare each inner d and t hull-neighborhood to every fixed-rank hull-neighborhood. When joining two inner profiles check their four common-neighbor intersections. For each pair of hull centers and each rank pair, debit the known common hull sites and all known double points at (d,d), and reject assignments totaling three common sites. Unknown lower-rank pairs are never counted as an exact radius.

For rows flagged clique=true in the checker there is an additional upper bound: possible inner t edges are chords on the convex eight inner sites. Every two such disjoint edges cross (t is their maximum possible length). Enumerate every maximal clique of the meet-or-cross relation on the 28 chords by the included exact backtracking search (120 cliques, each of size eight). A partial assignment has a forced set F and allowed set M of inner t edges. Any completion lies in a maximal clique C containing F and can have at most |C intersect M| edges. The maximum of these upper bounds prunes the search; if there is no such C there is no completion. This is a bound, not an assumption that a full eight-edge clique occurs. In all rows the original complete circle check still runs at leaves. The listed search counts describe this verifier and not geometric configurations.

Standalone replay: run `node verify-more-subcubic.cjs`, optionally appending a 1-based row number. Distinguish the scope of the listed cases from the whole nine-hull problem.
