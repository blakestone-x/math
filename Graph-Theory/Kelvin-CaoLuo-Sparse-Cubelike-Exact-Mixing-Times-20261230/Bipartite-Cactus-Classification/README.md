# Uniform mixing on bipartite cacti

A structural companion to the Cao–Luo quantum-walk packet. This manuscript classifies exact **global**, simultaneous instantaneous uniform mixing on all connected finite simple bipartite cactus graphs of order at least two.

## Results

- The complete list is **K₂, K₁,₃ and C₄**. Their exact mixing times are included (known examples).
- Among all trees, only K₂ and K₁,₃ can even approximately mix globally to uniform.
- Every bipartite cactus with two or more cycles fails even approximate global uniform mixing.
- In any bipartite graph with vertices (a,b) of different degree parity, the maximum transition-probability discrepancy at every time is at least (1/[n(d(a)+d(b))]).
- In any graph with a nonidentity automorphism moving (s) vertices, that discrepancy is at least (1/(2s)-1/n). The resulting support threshold is sharp.

The proof combines a Gaussian-integer commutation obstruction, unitary control of a moved vertex pair, terminal-cycle reflections, and the established spectral-ratio theorem.

**Scope:** global mixing at one common time, or approximation along common times, for adjacency quantum walks. No local, chiral, general weighted-cactus or approximate even-cycle-corona classification is asserted. The proof is unconditional and does not use Schanuel's conjecture.

## Attribution and verification

This is a companion to [Cao–Luo, arXiv:2612.46170v1](https://arxiv.org/abs/2612.46170v1), not a solution of their general cubelike root-of-unity conjecture. [Monterde, arXiv:2603.20977v1](https://arxiv.org/abs/2603.20977v1) already proves stronger local twin obstructions and partial tree classifications. Earlier positive star and cycle results, the spectral-ratio theorem, and [Balani's even-cycle exclusion](https://arxiv.org/abs/2612.33602v2) are explicitly credited.

Two independent analytical reviews passed. A retained finite diagnostic checks the structural case split and reflection automorphisms, not the analytical quantum dynamics. Literature priority and external peer review remain provisional.

- [Manuscript PDF](manuscript.pdf)
- [Editable manuscript](manuscript.tex)
- [Verification record](VERIFICATION.md)
- [Reproducible diagnostic](cactus_qwalk_diag.py)


[Compiled manuscript](manuscript.pdf).
