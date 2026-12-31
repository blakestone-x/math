# Three distance eigenvalues in strongly regular switching classes

This manuscript strengthens Suil O, [arXiv:2611.00126v1](https://arxiv.org/abs/2611.00126v1), Theorem 1.3. The original theorem classified diameter-two, non-transmission-regular graphs with three distinct distance eigenvalues (middle value zero) obtained by equitable Seidel switching of a strongly regular graph whose least adjacency eigenvalue is −2.

We remove **both** conditions on the switching witness: if the switching class contains any strongly regular graph, the only non-transmission-regular examples are O's 36-vertex and 55-vertex graphs. The spectral condition forces the least adjacency eigenvalue and the equitability condition of the original theorem, apart from explicitly treated degenerate representatives.

The result extends to switching classes with a connected regular representative whose nonprincipal adjacency eigenvalues all have multiplicity at least two. Every connected vertex-transitive graph of odd order has this multiplicity property. Thus in the odd-order vertex-transitive switching classes, the only non-transmission-regular example is the source's 55-vertex switch of the triangular graph T(11), attained.

The proof uses the exact rank-one identity for the distance matrix, survival of eigenvalues on repeated eigenspaces, strict secular interlacing, and standard strongly regular adjacency algebra. The source's classification and witnesses are explicitly credited.

**Scope and priority.** The unrestricted Section 4 question already has a reported negative answer from the [TrureTuring punctured 256-cube construction](https://www.trureturing.org/research/suil-o-2026-nonregular-distance-spectrum/) (preregistration #38077, direct current registry release 425af9514d88). This contribution is a restricted classification theorem, not a first counterexample to the general question and not a solution for all diameter-two graphs. It does not cover arbitrary even-order vertex-transitive or regular switching classes with simple nonprincipal eigenspaces.

Two independent nonauthor analytical checks passed the core; two passed the repeated-spectrum and odd-order extension. No external acceptance or new Lean verification is claimed. See manuscript and verification.

