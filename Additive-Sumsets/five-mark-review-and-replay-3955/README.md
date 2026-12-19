# Five-mark diameter: review and replay packet

**Result.** The smallest diameter of five integers with distinct unordered h-term sums is **exactly determined for all sufficiently large h**. The [eventual formula](../five-mark-eventual-optimum-3969/theorem.md) starts with 7h³/25 + 27h²/25, has least quasiperiod 62,790, and has a unique minimizer up to translation and reflection. The onset is not specified. The [geometric leading-term proof](../five-mark-exact-diameter-3954/theorem.md) and these checked follow-ups are collected in the review:

- The explicit family is primitive for every even m ≥ 10, with exact first collision at order 5m−8. It improves the uniform upper bound to (7/25)h³ + (372/25)h² + O(h). The true quadratic coefficient is not determined.
- The collision-free probability in the limiting model is positive precisely for 0 < λ < 25/7. As ε = 1 − (7/25)λ decreases to zero, it equals Cε^(23/2) + O(ε^12), with [the closed expression](manuscript.md#5-closed-prefactor-and-certified-evaluation) and rigorous interval **0.158820398291 ≤ C ≤ 0.158820398292**. This is not a finite-degree moving-window estimate.
- Every near-optimal ruler splits, up to reflection, into clusters of three and two marks within O(h²) of the two endpoints. This is necessary, not a converse or a uniqueness result.

For example, m = 10 gives `{0, 3292, 6735, 30844, 34381}`. Its sums are distinct through order 41; at order 42, `41×6735 + 34381 = 10×3292 + 9×30844 + 23×0` is the first collision.

[Review manuscript (PDF)](review.pdf) · [LaTeX source](review.tex) · [Readable proof text](manuscript.md) · [BibTeX](references.bib)

## Reproduce

From a complete checkout, with Node.js 18 or newer:

```sh
node Additive-Sumsets/five-mark-review-and-replay-3955/replay.cjs
```

The runner verifies the exact pinned source bytes, then runs all 28 geometric, construction and probability checks offline. The separate [eventual-optimum checkers](../five-mark-eventual-optimum-3969/theorem.md#reproduction-and-status) verify the arithmetic minimizer census. It does not need npm, a network connection or a Git executable after checkout. Add `--list` for the manifest or `--quick` for nine diagnostics only. **Quick mode does not certify the geometric proof.** [File and case manifest](replay-manifest.md).

This is a computer-assisted, independently audited internal research draft. No external review or submission is claimed.
