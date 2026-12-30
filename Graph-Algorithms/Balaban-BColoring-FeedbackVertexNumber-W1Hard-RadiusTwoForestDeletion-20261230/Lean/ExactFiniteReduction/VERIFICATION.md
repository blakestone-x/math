# Balabán exact radius-two forest b-coloring gadget

Source: Jakub Balabán, Finding b-Colorings Using Feedback Edges, arXiv:2512.14390v1, MFCS 2026 article 36, source §5 feedback vertex question. The exact proof is the supplied clique-modulator graph from our source theorem, with each of the eleven literal vertex categories, exact adjacency, and color count K=p(W+1)+2p+1. Prior credits and complexity inference remain in parent manuscript.

Main checked statements:
- BalabanForest.exact_packing_sound: for p≥2, B≥1 and W=pB, any proper K-color b-coloring of the literal graph yields exact assignment of every item to a bin with total weight B. Proves all relevant candidates are saturated, star and bin palettes are anonymous bijections, missing base-minus colors force assigned item witnesses, and every bin has at least B assigned weight before total equality.
- BalabanComplete.exact_packing_iff: the converse and exact equivalence, constructing literal palette on all vertices with active/inactive token bijections, exact leaf-complement equivalences, and properness and all witnesses. The converse assigns every leaf, selector, dummy and control token.
- BalabanDegree.no_higher_bcolor and at_least_packing_iff: arbitrary q>K cannot have a b-coloring, because every outside witness has q≤K by actual finite neighbor covers, and the named vertices number only 2p+1. Literal at-least-K variant iff exact packing.
- BalabanTopology.vertex_finite, actual_connected (positive weights), anchor_clique and anchor_card: actual finite symmetric irreflexive graph and connectedness, supplied deletion clique of cardinal exactly 2p+1. residual_edge and residual_degenerate/no_residual_cycle_set show every residual edge is a unique-parent depth-increasing edge and every nonempty finite residual vertex subset has a vertex of internal degree≤1, hence no simple cycle. residual_reach_iff and root_distance_two characterize the residual connected components by the explicit root and prove every residual vertex is at most two edges from that root.

These statements prove the finite graph's exact decision equivalence, actual connectedness, supplied clique modulator, residual forest and radius-two property. The W[1]-hardness inference also uses the external Unary Bin Packing hardness theorem, parameterized reduction runtime and preprocessing, which remain prose. No W[1]-membership or feedback-edge hardness claim.

## Reproduction and hashes
Lean 4.30.0-rc1 commit 714601b..., Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, standard pinned dependencies (ordinary Mathlib only, no project extras). Source SHA256:
- BalabanForest.lean 25162B 697af4d85b7113f7cbb6f89371686facb16d352680c70baa282152591aeb2815
- BalabanComplete.lean 17097B be31aab37cdb1399dfd52642f787a021d1a72ec33cf87fab111fe17daca3d8ca
- BalabanDegree.lean 8184B 1fd82fe2412df4fc08f235381ccd3e195b78cf8ff908855551b868fa949e7817
- BalabanTopology.lean 10131B 38cddf078a4b3e270de2e1c379359fa2efd7aaadfe6f1991bbbd407d9f5b8d48
- Check.lean 1393B 4d5518acb056158044b9b5151fbd2e37ef26808a5c86b8c67586b137bd9cafcb
- CheckComplete.lean 1244B c3f1111eaa7366c2e24a4b692f5dcc7a083577ac8cc79272fd135e67f0cfb6a4
- CheckDegree.lean 475B 5444a4f23d6ebe13624fd8a28763b3cd450998c57d1b3b032c1b601b9eb65b53
- CheckTopology.lean 874B c80498bb45ff6d9725abe07521dd6c4a4c9868118c417b89f1ce915c07dc22d4
- build.sh 1897B fcba4def988c8a99133d78556384c11df9699ed107cca9218307c9804e11acea

A fresh portable build on 2026-12-30 rebuilt all four modules and separate importers, with 31+27+10+18=86 declarations and 172 matching source/import axiom reports. Only propext, Classical.choice, and Quot.sound or subsets; no warnings, errors, or admissions. No public CI claim.
