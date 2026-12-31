# Exact eventual residue reduction for the higher-codimension cube relaxation

Xiang and Yao, [arXiv:2612.43497v1](https://arxiv.org/abs/2612.43497), solved the codimension-one cube/Nieuwland problem by maximizing the smallest singular value of a matrix with columns in the unit cross-polytope.

For a fixed row dimension $m$ and arbitrary column count $n\ge m$, let $H_m(n)$ be the maximum squared least singular value under the same column constraint. The present result proves:
- A sparse optimizer exists with at most $D_m=m(m+1)/2-1$ non-axis columns and total column-face dimension at most $D_m$.
- Exactly $H_m(n)=1+H_m(n-m)$ whenever $\lfloor n/m\rfloor\ge D_m$.
- Every value reduces to finitely many algebraic base cases at $n\le mD_m-1$, giving an exact finite algorithm in fixed row dimension.

The proof adds a trace tie-break to the within-face perturbation mechanism of source Proposition 3.21, then deletes one signed axis column from each row. Classical $m=1$, $m\mid n$, $m=2$, and source codimension-one exact regimes are explicitly credited. The older unpublished Huber–Ligocki 2026 title is acknowledged as inaccessible for full comparison.

**Scope:** this is the least-singular-value relaxation. A contained $m$-cube additionally requires a tight frame. No equality of the relaxation and the actual general cube-in-cube optimum, nor a stabilization theorem for the latter, is asserted. Two independent nonauthor analytical checks passed the proof.
