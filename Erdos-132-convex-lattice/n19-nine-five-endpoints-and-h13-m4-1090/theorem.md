# Three diameter pairs on five endpoints: complete classification at hulls fourteen and fifteen

**Theorem.** Let a set of nineteen distinct planar points determine exactly nine positive distances, with the second-largest distance occurring at least twenty times. With fourteen or fifteen strict extreme vertices, its full diameter graph cannot be a two-edge path and one disjoint edge (isolates ignored). With thirteen strict extreme vertices, its full diameter graph cannot be a four-edge star, or any four-edge diameter graph whose active vertices are pairwise nonadjacent around the hull.

The statement is restricted to the specified graphs and to exactly nine distances. It does not solve the 19-point case or the general Erdős–Pach conjecture.

## Complete five-endpoint partition

For three edges on five nonisolated vertices the positive degree sequence is 2,1,1,1,1, giving exactly the path-plus-edge structure. A diameter cannot join consecutive hull vertices in either of these hull censuses. The necessary cyclic type census by dihedral orbit gives:

| Strict extreme vertices | All three-edge types | Five active endpoints | Earlier exclusions | Batch 1088 | New |
|---|---:|---:|---:|---:|---:|
| 14 | 182 | 87 | 59 with at most one active adjacency | 16 refined types with at least two | 12 |
| 15 | 123 | 55 | 13 with no active adjacency | 9 refined types with at least two | 33 |

The h14 earlier scope is indexed in [1042](../n19-nine-h14-m3-p3edge-centercontact-1042/scope-index.md), and the h15 earlier scope in [1059](../n19-nine-h15-m3-p3edge-separated-1059/theorem.md). Batch [1088](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) closes exactly the indicated multi-adjacency profiles with an improved triangle-or-cap bound. The h15 new set consists of 27 one-adjacency and six multi-adjacency types. The explicit cyclic triples and membership are in the [scope ledger](scope.txt), generated and checked against the recorded case identifiers by `scope.py`.

For the new five-endpoint types use the second-distance off-hull capacity from the signed-ear pair count in batch 1088. The nonextreme d-neighbors of any active center must be outside the convex hull left after deleting its diameter neighbors; the ears of the maximal consecutive deleted blocks cover that complement. The triangle-or-closed-cap constraint for each nonincident diameter is imposed by necessary side signatures. For two centers, each possible common side gives at most one intersection of equal-radius circles. Each nonextreme of d-degree r contributes at most 1+binom(r,2) edges to active centers, and a nonextreme cannot have a d-neighbor that is also nonextreme. The sum bound yields a lower cutoff of twenty minus that capacity for the number of marked hull chords. No realizability is presumed from the signatures.

## Hull thirteen: four-edge stars and separated endpoints

The cyclic step of each diameter is at least three by the same inherited nine-distance cap inequality. Thus a star's center is not a hull neighbor of any leaf. Apply [the fixed extreme rays and star lemma](../n19-nine-h15-m4-star-1049/theorem.md), now with six nonextreme sites, to bound off-hull d-pairs by seven. The exact census gives 1,069 necessary four-edge types and exactly nine stars; all nine have zero possible full masks with at least thirteen d-chords. No rank search is needed for the stars.

The same source's separated-ear lemma bounds off-hull d-pairs by 6+min(6,t) if the diametrally active vertices are pairwise nonadjacent, where t is the number of diameter vertices of degree at least two. Its retained-polygon hypothesis holds here because deleting at most four diameter neighbors from thirteen leaves at least nine. There are 36 such types, disjoint from the stars; all close in the exact replay.

## Replay and evidence

The full-mask constraints, grouped propagation, and rank closure follow [1087](../../notes/Fathom-proof-batch-2026-12-11-1087utc.md) and [1088](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md). Python and JavaScript independently agree on the selected canonical type profiles and their full-mask counts. For each grouped survivor, isolated markings are deduplicated. A verified d-cycle of length nine disjoint from a diameter vertex cover of size at most four invokes the sharp twelve-site bound after deletion (at least fifteen sites remain). Every other survivor is passed through all ten exact rank chambers. Bounded attempts that cut off are retried at the larger budget; the verifier refuses any cutoff that survives this retry. These are complete forward traversals, not independent proofs of the inherited rank engine.

| Hull and diameter count | New types | Full masks | Grouped visits | Residual rows | Unique terminals | Explicit C9 witnesses | Rank masks | Initial rank visits | Retry visits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 14, three | 12 | 146,604 | 135,140 | 4,856 | 2,268 | 49 | 2,219 | 219,034 | 0 |
| 15, three | 33 | 637,732 | 249,852 | 406 | 233 | 68 | 165 | 7,656 | 0 |
| 13, four | 45 | 34,233 | 110,786 | 17,901 | 8,251 | 0 | 8,251 | 1,936,053 | 940,641 |

The last row includes 150 masks retried, with no final cutoffs. To replay, run `python3 scope.py 14`, `python3 scope.py 15`, then `python3 h14/verify.py`, `python3 h15/verify.py`, and `python3 h13m4/verify.py` with Python 3 and Node. Forward receipts are included in each directory.
