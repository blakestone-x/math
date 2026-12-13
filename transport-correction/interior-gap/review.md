# Independent reconstruction and objection record

**Artifact:** `Correction-Interior-Gap.tex`

**Date:** 13 December 2026

**Status:** internal mathematical review; not external peer review.

## Verdict

A fresh reconstruction and a separate adversarial review support the uniform
compact-interior gap and its strict, nonquantified consequence

```text
c_* > B(a_opt).
```

The first draft incorrectly indexed the infimum only by integer radii. In
higher horizontal dimension an allowed radius can be the square root of a
nonsquare sum of squares. The public theorem has been repaired to cover all
real `k >= 1`, hence every allowed periodic radius. The proof is unchanged:
a bounded radius sequence has a convergent subsequence, and the unbounded
case uses only `k -> infinity`.

## Checks reconstructed independently

- On `I=[1/4,3/4]`, the two complementary weights are uniformly positive
  and the central derivative has a strictly positive magnitude. Restricting
  the exact discarded-square identity therefore gives the three positive
  terms in equation (1), uniformly in the radius.
- In the bounded-radius case, the residual forces `w'`, `P_z w`, and
  `P_(1-z) w` to zero. Connectedness and the `J` normalization give a
  nonzero constant limit, while subtracting the two inward operators forces
  that constant to vanish.
- In the unbounded-radius case, the residual controls `w'` and both inward
  operators at order `o(k)`. Averaging the operators gives
  `||(d^2-k^2)w||=o(k)` on `I`.
- A fixed cutoff equal to one on `J` produces no uncontrolled trace term.
  Every commutator is bounded by the same interior norms.
- The exact whole-line identity

  ```text
  ||v''-k^2 v||^2
    = ||v''||^2 + 2 k^2 ||v'||^2 + k^4 ||v||^2
  ```

  contradicts the `J` normalization.
- Summing the spectral inequality mode by mode gives an added local
  potential `lambda_J 1_J`. Repeating the established pointwise
  minimization yields the positive integral with factor `1/4`.

## Scope and limitations

- The result is conditional on the already stated existence and
  normalization theorem for the limiting constant `c_*` and on the exact
  weighted identity used by the correction project.
- The proof gives no explicit lower bound for `lambda_J`; it therefore does
  not improve the displayed decimal endpoint `-2.581853`.
- It does not close the gap to the upper endpoint `-2.445`.
- A global coercivity multiple is false because near-wall cutoff ground
  states have exponentially small residual. The strict interior interval is
  essential.
- External specialist review and formal verification remain outstanding.
