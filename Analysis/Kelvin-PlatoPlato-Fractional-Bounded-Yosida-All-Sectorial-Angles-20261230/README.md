# Fractional bounded-generator quasi-reversibility for all sectorial angles below π/2

The ordinary Yosida backward regularization in [Plato–Plato, arXiv:2612.46946v1](https://arxiv.org/html/2612.46946v1) requires sectorial angle θ<π/4. We study the modified bounded generator

    A_(α,β) = A(1+(αA)^β)^(-1/β),   0<β≤1.

For every sectorial angle θ<π/2, choose β with (1+β)θ<π/2. The bias semigroup exp(t A_(α,β)) exp(−tA) is uniformly bounded over α>0 and t≥0, on arbitrary complex Banach spaces. No bounded H∞ calculus or invertibility of A is required. For all 0<s≤1+β the bias on D(A^s) is at most a constant times (t α^β)^(s/(1+β)) ||A^s u||. The noise bound C exp(t/α) has the sharp universal exponential coefficient 1, even without the bias-angle restriction.

The angle threshold for a fixed β is sharp over the class of all sectorial operators: a normal diagonal example fails above π/[2(1+β)], and an explicit direct sum of 2×2 Jordan blocks fails at equality. More generally, scaled filters analytic at zero with first nonzero higher error term of integer degree m cannot be universally stable when θ>π/(2m). This explains the usefulness of the fractional correction.

The proof is analytic, using sectorial resolvent contour estimates with rational subtraction. Two independent internal nonauthor reviewers passed each of the main theorem, endpoint and noise estimates. No numerical computation is claimed.

The work does not claim first all-angle regularization: Huang–Zheng's unbounded fractional quasi-reversibility and older bounded approximations are credited. Further, the ordinary smooth-domain Dirichlet Laplacian already has sectorial angle zero over all Lp with 1<p<∞, a classical result, so this is not a claim of first all-p heat inversion. No minimax optimal rate or external peer-review claim.

- [Compiled proof](manuscript.pdf) · [TeX](manuscript.tex)
- [Verification and scope](VERIFICATION.md)

## Further result

[Exact universal criterion for general scaled filters](General-Scaled-Filter-Stability-Companion/README.md): independently audited same-source companion.
