# Exact border determinants of directed cycle polynomials and independent products

This paper gives three related results over every field:

- A strongly connected directed multigraph on n vertices has universal shifted adjacency determinant det(I−A) of exact ordinary and geometric border size n. Arbitrary nonzero coefficients on support containing the empty packing, every simple cycle and any optional vertex-disjoint cycle packings satisfy the same lower bound.
- For absolutely irreducible factors f_i on disjoint variable blocks, all with nonzero constants and all variables active, the product satisfies the additive support-rank lower bound sum(N_i−h_i+1), where h_i is rational support rank. Independent squarefree monomial factors add their number. Equality holds if the individual support-rank bounds admit exact determinant uppers. This is not a general product-additivity theorem.
- Consequently the determinant of I−A for an arbitrary directed graph has exact size equal to the number of vertices on a directed cycle (size one if the determinant is constant one). Independent squarefree factors add their number in the nonconstant case.

The strongly connected proof combines absolute irreducibility, circulation span, and the [nonhomogeneous support-rank predecessor](https://github.com/blakestone-x/math/tree/de7a5c3dcd8e0ddd4d5bcca2e4c709a49c376c0f/Complexity-Theory/Kelvin-Lempers-Shifted-Acyclic-Path-Polynomial-Nonhomogeneous-Exact-Border-Determinantal-Complexity-20270101). The product bound uses exact full rational translations and iterated simple-component logarithmic residues, retaining frame rank and the entire volume at each independent factor intersection. Classical structural determinant irreducibility, circulation theory, and Lempers's residue method are credited.

See paper.tex and VERIFICATION.md. No arbitrary-coefficient upper, generic lower under affine substitutions, general multiplicative additivity, Lean verification or external peer-review claim.

Exact diagnostic: run `python checker.py` (SymPy required) for the coordinating independent symbolic SCC determinant product and edge-support checks, plus exact circulation ranks. This is a consistency check, not the border lower proof.

