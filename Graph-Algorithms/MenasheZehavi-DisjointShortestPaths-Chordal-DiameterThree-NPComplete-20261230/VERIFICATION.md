# Verification and priority

## Proof review

Frozen proof: 9,301 bytes, December 30, 2026. Two independent mathematical cold audits (root and prior lane) both returned HARD PASS. They independently reconstructed the order inequalities (including two-occurrence variables), chordality and exact diameter, shortest-path forms, cyclic saturation, SAT equivalence, polynomial size, and the minimum-sum target. The primary source's definition and Section 6 open question were checked directly.

The PDF was compiled with two clean TeX passes and all three pages visually inspected.

## Exact independently structured diagnostic

Run `python verify.py` with Python 3. The script constructs the graph from each formula, separately checks its chordality by maximum-cardinality search and its diameter via reachability, extracts actual shortest-path supports from adjacency, and solves their disjoint packing by an exact generic recursive search. It compares the result with exhaustive Boolean assignments. The script does not use the proof's cyclic truth-choice shortcut in the packing solver.

The logged test covers 793 distinct nontrivial both-sign formulas, including 356 satisfiable and 437 unsatisfiable. The largest graph has 1,240 vertices. All checks passed. This is a finite reproducibility diagnostic, not the general proof.

## Source and prior scope

- B. Menashe and M. Zehavi, Theoretical Computer Science 1064 (2026) 115723, [DOI](https://doi.org/10.1016/j.tcs.2025.115723), actual Section 6 explicitly poses the chordal DSP hardness question. Their algorithms for split and well-partitioned chordal graphs are prior.
- P. Heggernes, P. van 't Hof, E. J. van Leeuwen and R. Saei, [Finding Disjoint Paths in Split Graphs](https://pimvanthof.github.io/disjointpathssplit.pdf), Section 3 and Theorems 2–3, credits Lynch's SAT occurrence/variable/clause construction and proves ordinary VDP hardness on split graphs. This earlier result does not impose individual shortest paths. The two-clique rank and cyclic matching devices are the mechanism of the present reduction.
- The recent December 2026 general fixed-k minimum-sum algorithm (arXiv:2612.20867) concerns an XP algorithm, not variable-k chordal DSP hardness.
- Direct repository code and category-title/DOI checks, the live WRS catalog (14,045 entries), and targeted current and historical searches did not identify a matching chordal DSP hardness theorem during the priority screen. This is a scoped priority check, not a claim of exhaustive historical absence.

