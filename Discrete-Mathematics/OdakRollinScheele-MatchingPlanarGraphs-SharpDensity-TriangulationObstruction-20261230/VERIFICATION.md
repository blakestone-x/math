# Verification record (30 December 2026)

Two fresh independent mathematical reconstructions passed the frozen 9,020-byte proof. Both checked source crossing definitions and Questions 3 and 6 in Section 7 of the actual GD 2026 paper, the antidiagonal count and complete-bipartite attainment, the circular cycle-power validity, the generic convex perturbation preserving all crossings and center-side signs, the center triangle's long arc, two disjoint reverse-paired matchings of size k, and the upper cover by the first and last k positions on either arc.

## Exact scope

The density maximum is taken over all n-vertex two-layer graphs, also connected ones for n≥1. For prescribed bipartition sizes both greater than k+1 only the stated upper bound is provided, not a separate fixed-partition equality. The circular counterexample applies to every integer k≥1 and odd n≥6k+3. The exact 2k optimum is for that drawing, not a universal relaxed triangulation guarantee. The exact pathwidth and circular treewidth questions are not claimed.

## Diagnostic

Run `python verify.py` (standard library only). The script exhausts all ordered bipartite adjacency matrices on 2 through 8 vertices and checks the exact extremal edge counts at k=0,1,2,3. Separately it computes piercing matching numbers for all chords of C_n^(k+1) at k=1 through 10, n=6k+3, then uses complete interval dynamic programming over triangulations to verify minimax exactly 2k. These are finite reproducibility checks; the manuscript's elementary proofs establish the infinite statements.

## Prior and build

Actual source arXiv:2607.19981v1 and GD2026.15 pp15:14–15:15 were checked. The source's complete bipartite lower construction, classical matrix/permutation extremal reasoning and Firman et al. GD2024.14 outer ordinary k-planar triangulation theorem are credited. Capoyleas–Pach's classical convex-geometric crossing theorem is included as neighboring prior, not used as a novel theorem. Focused current/historical searches, live 14,045-paper WRS registry and own repository exact source screen did not identify the exact source-question answers; priority remains provisional. No external expert acceptance or full Lean formalization asserted.

Two final clean LaTeX passes and all three PDF pages rendered and visually checked.
