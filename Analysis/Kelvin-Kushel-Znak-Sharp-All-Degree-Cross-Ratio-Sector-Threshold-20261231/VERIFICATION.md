# Verification and prior art

The all-degree three-regime theorem passed two independent analytical internal reviews (root and stitching). Both reconstructed the low-degree phase bounds, the universal alternating-sign localization of every residue root, the interlacing telescope, the positive-vector sharp witnesses and the extension by small positive appended coefficients. The entire-series extension also passed independent review: geometric decay of the cross-ratio sequence ensures entireness, partial sums converge locally uniformly, Hurwitz preserves the open-sector exclusion, and a sufficiently small positive tail retains the strict counterexample by Rouché. No external peer review or formal proof certification is claimed.

Exact author diagnostics, using the included standalone JavaScript checker:

- M=3,…,12, all three sharp base degrees M+1, 2M, 3M−1.
- 30 dense positive rational polynomials and 30 exact rational complex roots.
- 225 exact coefficient cross-ratio comparisons, 225 exact sector-angle predicates (positive imaginary part of z^k for every 1≤k≤M), and 30 exact threshold inequalities.
- All accepted calculations in BigInt rational arithmetic. Floating-point starting proposals are used only to locate rational candidates; acceptance, coefficient positivity and polynomial evaluations are exact.

The underlying universality and sharpness assertions are analytic. The finite checker corroborates the explicit counterexample construction, not a proof by extrapolation.

Priority: ordinary M=2 sharp thresholds (finite and entire) are explicitly excluded from novelty. Direct earlier sources include Nie–Xie, New criteria for polynomial stability, DOI 10.1093/imamci/4.1.1; Xie–Xie, On the optimum criterion of polynomial stability, DOI 10.1093/imamci/5.3.187; and Katkova–Vishnyakova, DOI 10.1016/j.jmaa.2008.05.079, Theorems 1–3. The current Kushel–Znak primary paper itself cites the latter. Generalized Hurwitz TN sufficiency, earlier polyphase interlacing, adjacent-ratio stability results, and degree-angle exclusion are separately credited. The contribution is the sharp universal step-M coefficient cross-ratio threshold for M≥3, which concerns sector exclusion rather than total nonnegativity. Targeted rolling-90-day and older searches did not locate the exact three-regime result; external priority remains provisional.

Independent unchanged checker replay also PASS (stitching reviewer): the same 30 witnesses, 225 cross ratios, 30 roots, 225 angle predicates and 30 threshold comparisons. Repeated tests are the same instances and counts are not summed.

