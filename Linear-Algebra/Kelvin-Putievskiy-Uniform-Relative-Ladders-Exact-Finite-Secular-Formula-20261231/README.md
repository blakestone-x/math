# Individual relative singular-value ladders and exact finite secular formula

A companion to the already published [Extreme singular-value ladders and conditioning of block-recursive matrices](https://github.com/blakestone-x/math/tree/de19bb492a0e792d52cc532e942b41af2b25fb9b/Linear-Algebra/Putievskiy-RecursiveMatrices-ExactExtremeSingularLadders-Conditioning-20261231), addressing Boris Putievskiy's [arXiv:2612.48704v1](https://arxiv.org/abs/2612.48704).

## Distinct contribution

The earlier paper determines all fixed-index extreme singular values, conditioning and the global logarithmic law. This companion instead determines the relative correspondence of individual singular values through **every growing index, including the bulk and bottom, uniformly in recursion depth**, with exact finite border-rank offset. It also gives an exact 2×2 secular formula for the complete finite singular spectrum, not merely its extremes.

In detail, let E be the orthogonally centered interaction of a real rectangular generator G, q=rank E>0, B the number of generator entries, δ=rank G−q, and d_j^(r) the j-th decreasing member of the multiset {B^(-k) σ_i(E): 0≤k<r, 1≤i≤q}. Then uniformly for all sufficiently large j≤rq and every r,

    σ_(j+δ)(T_r[G]) / [B^(3(r−1)/2) d_j^(r)] = 1 + O_G(1/j).

The compact limit admits the same relative estimate with the infinite local multiset. The proof treats collisions from generator singular-value ratios that are integer powers of B, includes every null-border/Schur-defect case, and uses a uniform two-dimensional Schur inertia argument. For symmetric generators there are corresponding exact sign-specific offsets.

This does not resolve arbitrary-order CP tensor rank, claim repeated-copy direct-sum nonadditivity, or assert a general nonnormal eigenvalue law.

See the standalone manuscript and exact finite diagnostics. External novelty and peer review remain provisional.

Independent internal mathematical reviews PASS, and all exact diagnostics were replayed. [Proof PDF](paper.pdf) · [Verification](VERIFICATION.md).
