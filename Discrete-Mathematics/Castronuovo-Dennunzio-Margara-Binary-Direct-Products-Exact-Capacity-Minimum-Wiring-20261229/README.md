# Exact capacity and minimum wiring support for binary direct products

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

In the fixed repeated-wiring model of [Castronuovo–Dennunzio–Margara arXiv:2612.37473v1](https://arxiv.org/abs/2612.37473), the exact binary capacity for d≥3 is 2^(d−1)+1, with sharp minimum support d+1 at capacity. A single fixed simplex cycle is universal on every encoding up to capacity, constructively in O(nd²) depth. For 3≤n≤2^(d−1), minimum support is two with suitable fixed encoding and O(n log n) depth; for n≤2 support zero suffices. For d=2 the capacity is two.

This answers the binary construction problem explicitly left in §8, with exact support classification. The source rank bound, classical Jordan theorem, Gadouleau–Riis and Burckel–Gioan–Thomé memoryless instruction construction are prior. No claim of optimal depth or first universal gate architecture. Independently mathematically audited; priority provisional.

[Lean-checked quotient-chart instruction simulator](lean/README.md): 22 declarations with separate importer replay; complete capacity and depth remain prose.
