# Exact tree-support criterion for simultaneous coordinate equivalence of diagonal arrangements

**Status:** full theorem of stated linear scope with independently audited real topological consequence, partial Lean core, exact checker corroboration. Priority provisional, no outside peer review. AI-assisted.

For any hypergraph whose edges each have size at least two and over any field, its diagonal subspace arrangement admits one common linear coordinate basis iff the hypergraph has a tree support (each hyperedge induces a connected subtree). The equivalence gives an integral unimodular change of coordinates and recognizes the property through the classical weighted spanning-tree algorithm. In the real tree-supported class, connected components of the arrangement complement are aspherical exactly when all inclusion-minimal hyperedges have size ≤3; the fundamental group is the appropriate right-angled Coxeter commutator.

The recent [Tril arXiv:2612.44672v1](https://arxiv.org/abs/2612.44672) gives a distinct sufficient K(π,1) metric condition. Tril’s earlier common-star conversion (arXiv:2409.18001 §4), Iriye–Kishimoto, tree-support combinatorics, common-basis criteria and Panov–Veryovkin’s coordinate flag theorem are prior. This does not classify general diagonal complements or assert tree support necessary for their asphericity.

[Five-page paper](manuscript.pdf) · [TeX](manuscript.tex) · [proof](proof.md) · [audit](audit.md) · [exact checker](verification.txt) · [partial Lean](lean/README.md).
