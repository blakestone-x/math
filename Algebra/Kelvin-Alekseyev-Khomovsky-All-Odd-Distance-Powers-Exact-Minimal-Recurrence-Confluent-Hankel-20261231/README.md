# Exact recurrence orders for every odd distance power

For every positive odd exponent (p=2m-1), the generic minimal eventual homogeneous constant-coefficient recurrence order of the Toeplitz determinant with diagonal parameter (x) and off-diagonal entries (|i-j|^p) is exactly

**((2m² + 1)·3ᵐ + 1)/2.**

This answers the explicit all-higher-odd-power question in [Alekseyev–Khomovsky, Section 8](https://arxiv.org/html/2612.47447v1), building on their upper bound and the prior exact cases (p=1,3,5). The new argument separates reciprocal-product modes by a valuation and proves their maximal confluent Hankel contributions cannot cancel, using a negative reciprocal-weight identity.

- [Manuscript](paper.tex)
- [Exact checker](check.cpp)
- [Checker output](check.out)
- [Verification and scope](VERIFICATION.md)

The proof is analytical in characteristic zero. The exact modular checker supports five exponents, including (p=7,9), but is not a substitute for the all-power proof. Two independent internal cold mathematical reviews passed; no external peer review or formal proof-assistant certification is claimed.
