# Exact non-unit spectral defect count of a canonical voxel MAC Stokes stencil

**Status:** internally audited algebraic/topological theorem for the specified canonical masked staggered stencil, explicitly not a reproduction of the source binary solver. External priority provisional, no empirical solver speed or hardware claim.

In arbitrary dimensions the velocity operator factors as BᵀB+CᵀC+2P and the pressure Schur eigenvalue defect count equals |V(Y)|+c0−b1(X,Y), including the zero mode. This implies the exact empirical Eq. (32) for separated periodic square obstacles of size k≥2 under explicit standard ghost elimination; isolated point holes differ. A one-hole free-slip corner example still has two positive nonunit modes, no blanket converse about no-slip. Independent integer factorization/modular regression 120 masks and square cases.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Checker](Check.js) · [Source](https://arxiv.org/abs/2307.05266)

## All-dimensional separated cuboids and arbitrary tangential slip

[Exact companion](Separated-Cuboid-Mixed-Slip.md) · [Audit A](Cuboid-Audit-A.md) · [Audit B](Cuboid-Audit-B.md). All d≥2 cuboidal obstacles (including singleton widths), explicit ℓ∞ separation≥3, all free/no/mixed slip. Exact graph-topological formula, SPD under this geometry, closed no-slip and free-slip counts. In 3D identical k-cube holes no-slip nonunit count is 6k²H−H−2; includes zero. No source binary/hardware claim.
