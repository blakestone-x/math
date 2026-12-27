# Generic characteristic-polynomial Galois groups of all finite weighted graphs

**Status:** Two independent internal cold mathematical audits and director proof review passed; priority remains provisional, no external mathematical acceptance or full Lean monodromy formalization.

For a finite connected simple graph with independent edge indeterminates, write q for the maximum vertices covered by disjoint edges and cycles (Sachs packing). After removing the forced zero factor, the generic spectrum has q simple nonzero roots. If the graph is nonbipartite its Galois group is the entire symmetric group S_q; if bipartite, the matching dichotomy gives D_r for a perfect matching and B_r otherwise, q=2r. Disconnected graphs give products. This connects graph combinatorics to the exact algebraic symmetry of its spectra, via splitting paired branch points using odd edges and coupling maximal Sachs blocks. Maximum rank/simple nonzero spectrum base construction is prior (Grood et al.; Dahlgren et al.). No claim of fixed iid integer random-matrix probability estimates.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Bipartite companion](../BarySoroker-Garzoni-Sodin-Generic-Bipartite-Galois-20261228/)

[Actual finite Sachs packing and permanent zero-factor Lean proof](SachsRank-Lean/) (author and director local replay; monodromy remains prose).
