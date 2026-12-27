# Continuation · 27 December 2026

[Paper](paper.pdf) · [Results and tests](README.md) · [Companion problem](../HANDOFF.md)

## Current point

Theorem 18 in [universal-band.tex](universal-band.tex) is the single-matrix test. Take $h_m=\varphi(1/(m+1))$ for a subadditive nondecreasing modulus on $[0,1]$ dominating the identity, valued in $[0,1]$. A single selfadjoint contraction A on the space of square summable sequences has bandwidth errors exactly $h_m$ and recovers the operator modulus of every continuous g on $[-1,1]$ at those arguments, up to absolute constants. The limsup of the ratio of output to input errors is exactly the operator Lipschitz seminorm. It is a limit when $h_{m+1}/h_m$ tends to one.

The upper estimate depends on bandwidth $w=q+2d-1$, whereas the lower uses the gap q. For the uniform lower estimate at each scale approximate the symbol by a Jackson polynomial and compress the test to the two Krylov spaces on one vector. Keeping just the finite-pair argument gives the limit but would miss the uniform lower estimate over g.

## Key dependencies

* [Complex polynomials recording degree](profile.tex) make each low coefficient admissible. The tag $2z^d-z^{2d}$ is stationary at 1. A linear tag costs an extra logarithm in the Poisson integral.
* [Endpoint proof](composition-endpoint.tex) and [matrix transfer](composition-operator-elementary.tex) treat the extra square root at the ends. A second proof from [commutators](commutator.tex) controls second derivatives of real orbits.
* For the [intrinsic modulus](operator.tex) the polynomial approximant has bounded operator derivative inside the algebra. A Hilbert space representation can be much larger. Use the flat Fourier cutoff in [Theorem 13](commutator.tex) and subtract a lower-degree approximation from the linear direction. Compare derivatives in separate representations via the universal second derivative estimate.
* In the [positive case](composition-positive.tex) the Fourier multiplier proof and the level derivative proof are independent. The signed lower bound in [Theorem 17](composition-lp.tex) prevents use of the square sum under a signed pointwise budget alone.

## Extension · 27 December 2026

Both next operations from the preceding checkpoint are in the manuscript. [Theorems 19 and 20](universal-sparse.tex) allow arbitrarily fast singular value decay from index three onward. See the [finite-rank obstruction](universal-obstruction.tex). [Theorem 22](profile-preserve.tex) gives the two-profile classification. A family of finite tridiagonal compressions realizes approximation on the interval and forces the scalar condition at the mean scale. The [upper bound](profile-sufficiency.tex) spends the two budgets separately. [The last corollary](profile-separation.tex) uses Theorem 14 of the [operator moduli project](../../../../../../../../../../Analysis/Aleksandrov-Peller-Sharp-Operator-Moduli-20261227/README.md) to separate the two kinds of preservation by a continuously differentiable real function.

## Next operations

1. Investigate a simultaneous sparse test for every decreasing doubling profile with prescribed tail singular values. The rate $1/(m+1)$ permits gaps with successive ratios tending to one. For a general profile the adjacent errors can have a fixed jump. First characterize which gaps can serve the limiting lower estimate in the proof of Theorem 20.
2. Seek a classification for a whole class of symbols under a simultaneous scalar and derivative budget. For a given derivative modulus apply the Dini theorem from the companion manuscript on the circle. Transfer its binary angles to a fixed compact interval to obtain a necessary condition on the output rate. Then determine when the scalar difference at the mean rate dominates it.

These are proposed proofs under ongoing internal review. [The references](prior.tex) and [source audit](reviews/functional-prior.md) distinguish familiar special cases. Replay commands are in [README](README.md) and [formal/README](formal/README.md). The repository authorization for substantive dated mathematical checkpoints on main stands. Refresh and preserve concurrent edits, never force-push, verify the published files and record the commit. No outside correspondence or journal submission is authorized.
