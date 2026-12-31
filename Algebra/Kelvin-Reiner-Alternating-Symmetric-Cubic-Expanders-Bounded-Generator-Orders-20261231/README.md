# Bounded-order cubic expanders for alternating and symmetric groups

**Result:** for all n≥5, both A_n and S_n admit nonbipartite cubic Cayley graphs with an absolute two-sided spectral gap, with generators a,b satisfying b²=1, ord(a)≥3 and ord(a) dividing a single absolute constant Q. In fact ord(a)=q=8·2^{4r} exactly for all sufficiently large n, with r the bounded Kassabov generator count. The symmetric-group pairs have a even and b odd.

This strengthens Reiner's just-posted cubic expansion theorem: his all-letter rotation can have unbounded order (for large prime n, its order equals n). In particular the fixed finitely presented virtually free group C_Q*C_2 has property τ relative to the selected normal quotient kernels giving every A_n and S_n. This is not a claim of property τ for all finite-index subgroups or of small optimal orders such as (2,3).

## Method
- Fixed-order cyclic shift on a large core, with the leftover letters attached by bounded disjoint transpositions.
- Reiner–Hall commutator encoding recovers Kassabov generators with decorations on a bounded auxiliary set.
- New decorated-expansion lemma: a reduced positive operator of rank bounded by the auxiliary representation dimension cannot approach a normalized identity in a sufficiently high-dimensional irreducible representation. Conjugation spectral gap and trace duality force uniform displacement.
- Conjugation of the decorated sets by even-length words and bounded overlapping-set generation yield expansion for the squared adjacency operator, hence the required two-sided cubic gap.

## Prior and scope
- A. Reiner, [Symmetric groups as cubic expanders](https://arxiv.org/abs/2612.47259), v1, proves the original uniform two-sided cubic pair result and supplies the two-commutator encoding, overlap lemma, and finite exceptions.
- M. Kassabov, [Symmetric groups and expander graphs](https://arxiv.org/abs/math/0505624), prior uniformly expanding bounded-size generators.
- P. Hall (1961), Frattini subgroups and permutation storage idea as credited by Reiner.
- R. M. Guralnick and W. M. Kantor (2000), generating pair containing an involution for finite exceptions.
- P.-E. Caprace and M. Kassabov, [Tame automorphism groups of polynomial rings with property (T) and infinitely many alternating group quotients](https://arxiv.org/abs/2210.00730), related property (T)/alternating quotient prior.

This contribution is specifically the fixed bounded generator orders for the full family and the elementary decorated expansion lemma. It does not claim a new solution of the original cubic expansion problem, first property-τ group mapping onto alternating groups, random-pair expansion, Ramanujan graphs, bounded-order bipartite variant or all-finite-simple-group extension. Priority screening remains provisional.

- `manuscript.tex`: standalone proof.
- `VERIFICATION.md`: independent analytic review scope and source boundaries.

- `manuscript.pdf`: six-page compiled manuscript.
