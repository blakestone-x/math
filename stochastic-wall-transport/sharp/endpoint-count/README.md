# Endpoint radius-count criterion

This supplement closes the endpoint (s=O(1)) case of the radius-count
problem for the enstrophy-constrained stochastic wall-transport model.  Put

\[
b=B^2/2,\qquad L=\log b,
\]

and let (R_N(b)) and (R_\infty(b)) denote the optimal physical
resistances with at most (N) distinct positive horizontal radii and with no
radius-count constraint.  Conditional on the inherited results D1--D7 stated
in the supplement, the internally reviewed theorem is

\[
bR_N(b)=bR_\infty(b)+o(L)
\quad\Longleftrightarrow\quad
\frac{2\pi^2N}{L}-\log L-5\log\log L\longrightarrow+\infty.
\]

The necessity proof localizes a near optimizer to the middle of the
logarithmic strip with an exact IMS estimate, converts saturation into an
(o(L^{-1/2})) convolution error, and applies the full-rectangle projector
rank inequality.  The sufficiency proof uses a rounded logarithmic frequency
grid, treats both endpoint ramps explicitly, and restores the exact physical
budget with a second-order cancellation.  The same radii are used at both
walls, so the count is not doubled.

The first fresh audit found that an earlier draft had not displayed the
Jensen replacement competitor and had overextended a (q\gtrsim r) bound
across a transition ramp where a fixed base list could have common zeros.
The final source displays the Jensen inequality and partitions the molecular,
true-grid, and outer-floor regions separately.  Two independent reviewers
then rechecked the patched file and found no remaining contradiction.

## Files

- `Endpoint-Count-Supplement.tex` and `.pdf`: theorem, proof, complete
  D1--D7 dependency ledger, source map, and two reviewer checklists.
- `rescaling_check.py`: exact symbolic check of the budget-restoration
  identity and its second-derivative majorant.
- `review-a.md`: first adversarial reconstruction, the objections it raised,
  and its final check of the repaired source.
- `review-b.md`: independent reconstruction and final check of the patched
  supplement.
- `SHA256SUMS`: hashes of all proof artifacts.

Reproduce the local checks with

```bash
python3 rescaling_check.py
tectonic Endpoint-Count-Supplement.tex
sha256sum -c SHA256SUMS
```

The result is internally reviewed only.  It has not received external peer
review or proof-assistant formalization, and it does not determine the exact
finite-budget optimizer support or the minimum number of real stochastic
drivers.
