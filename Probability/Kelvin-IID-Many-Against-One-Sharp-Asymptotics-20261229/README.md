# Sharp asymptotic deficits for extremal iid linear inequalities

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Reproducible exact checker](checker.py)

Let S_m(c) be the largest possible probability, over every common nonnegative distribution, that X₁+⋯+X_m < cX_{m+1} for independent identically distributed observations. This includes laws that change with m and laws without finite means.

**Theorems.**
- As c→∞ with c/m≤1−ε for fixed ε>0, the exact first-order deficit is c−mS_m(c) ~ √[c(1−c/m) log c].
- In the complementary near-one regime b=m−c=o(m), b≫log m, the deficit is c−mS_m(c) ~ √[(c/m)b log(m²/b)].
- For every fixed α∈(0,1), α−S_m(αm) ~ √[α(1−α) log m/m]. Bernoulli laws achieve the sharp first-order value, although this does not claim finite-m optimality.
- Near-saturating laws in the first regime exhibit relative Bernoulli rigidity after a positive rescaling: mass near one is asymptotic to c/m, middle and upper-tail masses are negligible on that scale. No moment convergence is asserted.

The core proof converts an exact sample-wise deficit identity to a bounded random-sum moderate deviation. A second independent two-quantile proof establishes the fixed-proportion constant.

This extends the growing-number-of-observations setting associated with Bellec–Fritz, whose *fixed four-observation* benchmark also appeared in Tao et al.'s AlphaEvolve study and was already solved by Zaytsev–Bellec in November 2026. We do not claim to solve that earlier fixed-size problem. The remaining critical near-one and bounded-c regimes are not covered in this version.

**Verification:** multiple independent analytic audits, two proof mechanisms, exact checker replay, dated prior-art review. Not externally peer reviewed, not Lean-formalized, and no definitive priority claim.
