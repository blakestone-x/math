# Last-in Breadth-First Search Trees on Bipartite Graphs

Three results resolve the Max-Internal complexity question of Beisegel–Köhler–Scheffler–Strehler (IPEC 2026, Table 1) and settle a complementary restricted case:

1. Maximizing the internal vertices of a last-in BFS tree is W[1]-hard, even on connected bipartite graphs of radius at most two, with arbitrary start.
2. Uniquely Restricted Matching is W[1]-hard by the requested matching size, even in bipartite graphs without isolated vertices.
3. Maximizing leaves of a last-in BFS tree on bipartite graphs is fixed-parameter tractable in the requested leaf number, with a deterministic factorial-squared times polynomial algorithm.

A fixed-root radius-two graph connects the search problem exactly to the uniquely restricted matching number. A bounded-copy argument handles unrestricted start choice; the leaf algorithm separates FIFO discovery from last-in parent choice.

[Manuscript PDF](manuscript.pdf) · [Verification and sources](VERIFICATION.md)

[Lean formalization](Lean/BFS/README.md): the graph construction, matching characterization, and fixed-root FIFO correspondence.
