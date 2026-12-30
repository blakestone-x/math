# Exact mixing times for sparse cubelike graphs

For a connected simple cubelike graph on 2^d vertices with connection set of size m:

- If m ≤ 2d+1, every instantaneous uniform mixing time is an odd multiple of π/4 or π/8. This proves the root-of-unity conjecture in that entire sparse degree range.
- If m ≤ 2d, it mixes if and only if its binary connection matrix M has nonsingular Gram matrix MMᵀ over F₂. Its mixing times are then exactly the odd multiples of π/4.

The proof combines the standard Fourier autocorrelation identity with a shortened relation-code criterion, binary basis exchange at m=2d+1, and a self-duality obstruction at m=2d. It addresses an infinite sparse subclass of the problem explicitly left open by [Cao–Luo, arXiv:2612.46170v1](https://arxiv.org/abs/2612.46170), Section 6. The fixed-time Gram criterion is elementary; the exclusion of all other times is the contribution.

The general cubelike conjecture and possible odd π/8 mixing at m=2d+1 remain unresolved by this proof. No claim of sharp degree threshold or weighted extension.

## Files

- manuscript.tex — complete proof and citations; build with pdflatex twice.
- checker.js — exact finite diagnostics, run with Node.js.
- VERIFICATION.md — independent analytic review and source overlap checks.

Both internal reviewers passed the analytic argument. External mathematical review and priority remain provisional.


[Compiled manuscript](manuscript.pdf).

[Structural companion: bipartite cactus classification](Bipartite-Cactus-Classification/README.md). Separate theorem for connected bipartite cacti, not a claim about unrestricted cubelike graphs.
