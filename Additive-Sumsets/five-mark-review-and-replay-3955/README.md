# Five-mark diameter: review and replay packet

**Result.** The smallest diameter of five integers with distinct unordered h-term sums has leading constant **7/25**. The complete geometric proof is in [batch 3954](../five-mark-exact-diameter-3954/theorem.md). This packet consolidates it and records two checked follow-ups:

- The explicit family is primitive for every even m ≥ 10, with exact first collision at order 5m−8. It improves the uniform upper bound to (7/25)h³ + (372/25)h² + O(h). The true quadratic coefficient is not determined.
- The collision-free atom in the limiting five-mark model is positive precisely for 0 < λ < 25/7. It is O(ε⁵) as ε = 1 − (7/25)λ decreases to zero. Every ruler within O(h²) of the asymptotic lower bound has at least one inner gap of size O(h²). Neither estimate is asserted sharp.

For example, m = 10 gives `{0, 3292, 6735, 30844, 34381}`. Its sums are distinct through order 41; at order 42, `41×6735 + 34381 = 10×3292 + 9×30844 + 23×0` is the first collision.

[Review manuscript (PDF)](review.pdf) · [LaTeX source](review.tex) · [Readable proof text](manuscript.md) · [BibTeX](references.bib)

## Reproduce

From a complete checkout, with Node.js 18 or newer:

```sh
node Additive-Sumsets/five-mark-review-and-replay-3955/replay.cjs
```

The runner verifies the exact pinned source bytes, then runs all 25 checks offline. It does not need npm, a network connection or a Git executable after checkout. Add `--list` for the manifest or `--quick` for six diagnostics only. **Quick mode does not certify the geometric proof.** [File and case manifest](replay-manifest.md).

This is a computer-assisted, independently audited internal research draft. No external review or submission is claimed.
