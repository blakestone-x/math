# Actual Lean verification: bipartite uniqueness finishing lemma and p=2 counting core

Exact source `/agent_notes/Akbari-Oboudi-Bipartite-Edge-Cover-Uniqueness-P2-Counting-Core-Lean419-20261225.lean` 15760 bytes SHA256 f899eb724ed295e30105e3c9c7ed7afa1f6cb38bdec60b31449890931716f4ba.
Mathematical manuscript /agent_notes/Akbari-Oboudi-Conjecture1-All-Complete-Bipartite-Edge-Cover-Uniqueness-Full-Review-20261225.tex 17665 bytes SHA f7bd12d4470b1815dcb19e0abcfb25f062544ba35d0d6502e707937005003bff.

## Formal scope
- Entire bipartite finishing lemma actually verified, by simpler alternative direct degree argument without inclusion-exclusion. The model has left part Fin q, every left vertex has exactly p distinct labeled neighbors in right part Fin r via injective row map N : Fin q → Fin p → Fin r; edges Fin q×Fin p. Covers are actual edge subsets meeting every left and right vertex; actual polynomial over ℝ sums monomials. In `bipartite_edge_cover_unique`, equality with complete neighbor map, p≥2 and q>0 imply r=p and every row map is bijective, exactly complete bipartite graph in this model. It even allows isolated right vertices initially, which cannot satisfy equality. 
- Deficit polynomial is actual A-cover polynomial (independent of N) minus full cover polynomial. Complement of each right star covers A (each row has two distinct neighbors) while omitting that right vertex, giving genuine nonzero coefficient at degree qp−star size. The complete case deficit degree ≤qp−q. Equality forces every star size≥q; injection to Fin q gives ≤q, hence every star meets every row and each row is surjective. Actual finite set counts, coefficient equality and degree implications checked.
- p=2 component bounds: `two_pairs_six_bound` exactly proves size≤12 for local three-edge subsets of six edges meeting two disjoint required pairs, `one_pair_eight_bound` exactly proves size≤55 for four-edge subsets of eight meeting a required pair; `central_bound` proves all h≥5, choose(2h,h)+4≤2^(2h−2) via Pascal and binomial middle. `no_component_loss` verifies exact total tuple arithmetic: if 2^q−2≤product counts with at most q degree-two vertices distributed across components and each c_i≤2^a_i, then all q vertices assigned and no component loses ≥4. `no_triangle_when_two_missing` verifies actual dependent tuple set cardinal obstruction by injecting three distinct forbidden tuples with fixed others and a three-choice varying local coordinate.
- Not formalized: the arbitrary simple graph to bipartite-model structural reduction (paper p≥3 top coefficient argument), Tutte–Berge/Gallai edge-cover matching formula and separator existence for p=2, graph decomposition from separator equality, path local count and triangle local choice construction. The full graph Conjecture1 is at this point a mathematical theorem candidate with key independent formal subtheorems, not a complete Lean proof of the original arbitrary-graph proposition. No priority or peer-review claim.

## Compile/replay
Official Lean4.19.0 release 6caaee842e94; pinned Mathlib git c44e0c8ee63ca166450922a373c7409c5d26b00b. Imports Mathlib.Analysis.MeanInequalities and Mathlib.RingTheory.Polynomial.Vieta. Exact local OLEAN and separate process import exit0, no warnings, 9 #check and 6 #print axioms, all standard [propext, Classical.choice, Quot.sound]. No placeholders or new axioms. Local pinned replay not public CI.
Lean project leanprover/lean4:v4.19.0; lakefile:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.Analysis.MeanInequalities Mathlib.RingTheory.Polynomial.Vieta`. Save exact file as EdgeCoverBipartiteUniqueness.lean; compile `lake env lean -o EdgeCoverBipartiteUniqueness.olean EdgeCoverBipartiteUniqueness.lean`. Independent replay with project directory in LEAN_PATH:
```lean
import EdgeCoverBipartiteUniqueness
#check EdgeCoverUnique.bipartite_edge_cover_unique
#check EdgeCoverUnique.central_bound
#check EdgeCoverUnique.two_pairs_six_bound
#check EdgeCoverUnique.one_pair_eight_bound
#check EdgeCoverUnique.no_component_loss
#check EdgeCoverUnique.no_triangle_when_two_missing
#print axioms EdgeCoverUnique.bipartite_edge_cover_unique
#print axioms EdgeCoverUnique.central_bound
#print axioms EdgeCoverUnique.two_pairs_six_bound
#print axioms EdgeCoverUnique.one_pair_eight_bound
#print axioms EdgeCoverUnique.no_component_loss
#print axioms EdgeCoverUnique.no_triangle_when_two_missing
```
