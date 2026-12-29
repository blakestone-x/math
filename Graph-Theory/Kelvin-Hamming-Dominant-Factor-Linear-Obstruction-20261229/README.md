# Linear obstruction to the dominant-factor threshold in Hamming graphs

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact verifier](verify.py) · [Actual executed output](verify-output.txt)

For four Cartesian factors, Peng–Wu (Dec 9, 2026) proved that when the largest complete-graph order A is at least 2v+1 (v the second largest order), the metric dimension is A−1. The analogous threshold fails by a linear margin for five or more factors.

Let r≥4 smaller factors all have order v, and the final order A≥v. If the metric dimension is q=A−1, then

```
q ≥ max{(60v−120)/29, [36(r−2)v−12(r−2)(r+2)]/(17r−33)}.
```

For five factors (r=4) we provide explicit resolving boards whenever A−1≥ceil(16v/7+40), improving the generic dominant-factor upper condition. The leading threshold coefficient is therefore between 60/29 and 16/7. It is not determined exactly.

The proof encodes two-element color classes as partial labeled matchings. Robust prefix resolution forces oppositely ordered triple walks to form the same triangle; four labels cannot all close, giving the linear obstruction. Explicit orthogonal matching blocks and a corrected remainder construction obtain the sufficient bound.

Two independently reconstructed proof audits passed and root executed an exact integer verifier (243,847 response vectors; 325,708,578 forbidden-difference comparisons), all passing. Cartesian product only, not direct/tensor product. Prior Peng–Wu and Cáceres et al. are credited. No external review, Lean proof or absolute priority claim.
