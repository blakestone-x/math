# Exact edge counts of automorphism orbit-code order polytopes for all partitions

[Four-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact checker](check.py) · [Output](check.out) · [Verification](VERIFICATION.md) · [Lean reflected increment kernel](formal/README.md).

Complete exact formula and O(n) integer arithmetic algorithm for the number of edges, for every distinct length set in the orbit-code order polytope. Nested ideals' connected difference occurs on one active gap interval. The local reflected kernel f_Δ(h−g)−f_Δ(h+g), with f_Δ(j)=(Δ+1−|j|)_+, yields exact three-phase counts and collapses by odd convolution to a closed length-gap formula. Two sliding box sums per transition give linear arithmetic in the explicit code length n.

[Bazaz–Raja arXiv:2612.42164](https://arxiv.org/abs/2612.42164) Problem12.1 edge-count part is answered, not the full f-vector or isomorphism question. Source connected-difference adjacency and Stanley/Dutta–Prasad prior credited. Exact checker reproduces all 11 literal source Table2 rows and all 127 distinct length subsets of 1..7 by direct order-ideal graph connectivity. Dual independent internal audits; not an algorithm logarithmic in compressed n. Priority provisional.
