# Strict improvement from the discarded interior terms

**Status:** internally reviewed proof proposal. External specialist review
and proof-assistant verification remain outstanding.

The proof establishes a uniform positive spectral gap, over every allowed
horizontal radius, for the terms discarded
by the direct two-wall weight method on a compact interval inside the optimal
weight's central affine arc. Consequently, under the existing limiting-
constant framework,

```text
c_* > B(a_opt)
```

strictly. The gain is not quantified, so this package does not improve the
current decimal endpoint `c_* > -2.581853`.

The global analogue is false because near-wall ground-state cutoffs have
exponentially small residual. Localization to a strict interior interval is
essential.

Files:

- `Correction-Interior-Gap.tex`: editable proof.
- `Correction-Interior-Gap.pdf`: compiled manuscript.
- `review.md`: independent reconstruction and objection record.
- `SHA256SUMS`: integrity hashes.
