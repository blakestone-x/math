# Sharp cross-deficit exponents for higher-order Godbersen inequalities

**Status:** complete proof with two independent internal mathematical checks; external review and priority remain provisional.

This result extends the sharp first-deficit comparison of Daniel Hug and Maud Szusterman (arXiv:2612.50926v1, 31 December 2026) to a broad class of genuinely higher-order targets.

## Main theorem

For a complementary partition `d=(d_0,…,d_p)` of (n), put `r=n-max_i d_i`, its least mixed-volume multiplicity. Retain a largest part and contract the other parts to nonnegative integers totaling `l≤r`, then refine those smaller parts arbitrarily while retaining the part (n-l). Every resulting target (e) satisfies

```text
delta_e(A) <= C_n delta_d(A)^(1/(r-l+1))
```

for every convex body (A). The exponent cannot be improved for any fixed admissible pair. The constant is finite and explicit, but deliberately nonoptimal.

In particular, a classical source of index (k) controls **every higher-order target of least multiplicity `l≤k`** with optimal power (1/(k-l+1)). For (1<l<k), this is strictly smaller than the tempting power (l/k). The (l=1) power and its stronger dimension-uniform constants are already due to Hug–Szusterman.

## Exact face phase

Truncate the face of a standard (n)-simplex with (m) vertices, `1≤m≤n−1`, by the barycentric parameter ε. The resulting body (K_ε) satisfies

```text
delta_d(K_epsilon) = c_(d,m) epsilon^h + O(epsilon^(h+1)),
h = max(1, r-m+1),   c_(d,m) > 0.
```

Writing (a_j=n-d_j), (R=n-m), the coefficient is

```text
c_(d,m) = sum over j with a_j >= h of
  binom(a_j,h) binom(m,a_j-h+1) binom(R,h-1) / binom(n,a_j).
```

For `s` = number of slots with `a_j=r`, the coefficient further simplifies:
* m≤r: `s * binom(r,m−1) * binom(n−m,r−m) / binom(n,r)`.
* m≥r: sum over `a_j≤m` of `a_j * binom(m,a_j) / binom(n,a_j)`.

At (m=1) the known coefficient (sr/n) is recovered. At (m=l) the source and target orders are (r-l+1) and (1), proving sharpness simultaneously across the allowed class.

## Files

- `paper.tex`: complete proof and primary-source citations.
- `paper.pdf`: compiled eight-page manuscript.
- `check.py`: standard-library exact finite algebraic diagnostic for the face phase.
- `VERIFICATION.md`: checks, reproduction instructions, prior-art and scope restrictions.

## Sources and scope

- [Hug–Szusterman, Global stability for individual Godbersen inequalities](https://arxiv.org/html/2612.50926v1): Theorem 5 (first-deficit stability), Lemma 5 (partition refinement), Theorem 6 (relative first variation), Appendix A (sharp first-two-index comparison), Appendix B (vertex phase).
- [Kotrbatý, On a generalization of Godbersen's conjecture](https://arxiv.org/html/2502.02149v1): Section 4, Eq. (11) and subsequent anti-blocking coordinate-cover factorization.

The Godbersen inequalities and equality characterization, the first-deficit power, and the coordinate-cover factorization are prior results. The proposed new scope is the sharp cross-deficit comparison for `l≥2` under the stated profile relation and the arbitrary-face `m≥2` phase with exact coefficient. No claim is made for unrelated profiles, sharp constants, dimension-uniform constants, or mixed bodies in different slots.

