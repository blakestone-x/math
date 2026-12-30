# Superexponential critical horizons in pinwheel covering

For Jalan's critical horizon f(k), we prove

- log₂ f(k) ≥ k²/20 − 5/4 for k≥10, so f(k)^(1/k) → ∞;
- f(k) ≤ 2^(7·2^k), improving the previously reported upper bound 2^(k!).

The explicit unschedulable team with 5t+m distinct periods has exact lifetime

`34^t (2^t+1)^m + (34^t−1)/33 − 1.`

The method multiplies the size of a finite hole-gap potential alphabet by tensoring compatible templates, then amplifies the lifetime with each additional agent. This answers the ratio-boundedness part of Problem 2 in [Jalan's paper](https://arxiv.org/abs/2612.45509), but does **not** determine the exact asymptotic growth.

- [Manuscript PDF](manuscript.pdf) and [TeX source](manuscript.tex)
- [Exact illustrative template checker](verify_tensor.py) and [output](checker.log)
- [Verification and scope](VERIFICATION.md)

Uses the [previously verified five-agent seed and tripling certificate](https://github.com/blakestone-x/math/tree/3060808b7615d98d0bdb820f87117d25a4d5641e/Combinatorics/Jalan-PinwheelCovering-ExactTriplingCriticalHorizons-20261230). No duplicate seed binaries included.
