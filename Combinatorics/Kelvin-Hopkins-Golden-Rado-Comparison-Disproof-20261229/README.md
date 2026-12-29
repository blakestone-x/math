# Infinite counterexamples to Hopkins's golden Rado comparison conjecture

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact verifier](verify.js) · [Executed output](verify-output.txt)

**Internally independently audited disproof of the explicit Conjecture 2 in Brian Hopkins's 2021 paper.** The conjecture predicts that for 2≤a≤b with b/a not an integer ≥2, the golden-mean-shift Rado number with initial color zero is strictly smaller than that with initial color one. In fact, infinitely many coefficient pairs at the fixed nonintegral ratio b/a=3/2 have the reverse ordering.

Let a=2g and b=3g. Write R₀ and R₁ for the two golden Rado numbers, where the coloring has no consecutive ones and the subscript fixes the color of 1. The following hold:

| Positive g | Exact R₁ | Lower bound R₀ |
|---|---:|---:|
| g ≡ 3 (mod 6) | 20g²+3g | 30g²+3g |
| g ≡ 5 (mod 6) | 20g²+3g | 25g² |
| g ≡ 2 (mod 6) | 30g²+g | 30g²+2g |

These three classes cover half of the positive integers g. In particular, **R₀(4,6)=124 and R₁(4,6)=122** exactly. For one class the reversed difference grows at least quadratically. Proof: explicit lower colorings and finite symbolic forcing for the upper bounds, with repeated entries permitted as in Hopkins's definition.

The distinct integral-ratio Conjecture 1 was already addressed by Graham (manuscript Nov 1, Hexagon Nov 23, 2026), which is explicitly credited. The present disproof does not give a complete classification of comparisons or exact R₀ values for all infinite cases.

Two independent internal reviewers reconstructed the symbolic arguments and performed independent exhaustive arithmetic and automatic clause-propagation checks. Root replayed the supplied standalone JavaScript exact checks. No definitive first-priority, external peer-review, or Lean claim.
