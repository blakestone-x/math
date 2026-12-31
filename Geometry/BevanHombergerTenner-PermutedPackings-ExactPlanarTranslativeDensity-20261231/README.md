# Minimal permuted packings attain the planar translative optimum

A complete answer to Bevan–Homberger–Tenner's 2017 Question 5.5: every minimum-cardinality nontrivial permuted circle packing of radius t has density tending to π/(2√3). Its cardinality is 2√3 t² + O(t). The analogous regular-hexagon limit is 1.

More generally, every fixed planar convex tile K has minimum cardinality area(K)/δ_T(K) · t² + O(t^(1+ε)), for any ε>0, and all minimum configurations have relative density tending to the ordinary best translative packing density δ_T(K). The construction approximates an optimal real packing lattice by primitive-row integer bases, which induce actual modular permutation plots.

[Original question, Section 5](https://arxiv.org/abs/1608.06931v3) · [Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

This resolves the geometric packing question, not the distinct-subsequence greedy conjecture of OEIS A371823.

**Formal proof of the constructive upper:** [Lean 4 finite permutation packing](Lean/README.md) proves that the actual minimum exists and is at most `2√3 t² + 16t + 17` for `t≥1`, with disjoint Euclidean open disks. The classical lower density argument and full limit remain manuscript proofs.
