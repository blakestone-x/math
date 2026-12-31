# Verification

Two independent analysts reconstructed and passed the entire result, including the arbitrary characteristic-zero field extension. They independently checked the exact logarithmic differential span, the finite reduction by independent supports (including nonsimplicial cones), the dilation direction multiplier and grade independence, the full rank-two continued-fraction profile, the unbounded improvement example, and the cofiber scope.

Supplementary author integer diagnostic: `checker.js` was actually executed on 128 primitive-ray cones with determinant at most 20. It separately enumerated 799 Hilbert-basis entries, compared 114,176 multigraded differential defects and 769 exact dilation ranks, and returned no discrepancy. Maximum observed ratio of height bound to exact threshold was 10. These finite checks are not the proof.

Primary sources directly checked:
- [Adiprasito–Korshunov, arXiv:2612.48811v1](https://arxiv.org/html/2612.48811v1), Proposition 4.1, Sections 4.3–4.4 and equations (4.2)–(4.3).
- [Cortiñas–Haesemeyer–Walker–Weibel, arXiv:0709.2087](https://arxiv.org/pdf/0709.2087), formulas (3.3)–(3.4), Proposition 5.2, Theorem 5.5, Propositions 5.6–5.7, Corollary 5.8, Example 5.9 and Künneth formulas preceding Corollary 4.5.
- [Cortiñas–Haesemeyer–Walker–Weibel, arXiv:0905.4642v2](https://arxiv.org/abs/0905.4642v2), Theorem 3.8 and Example 3.9 (curve cones and rational normal examples), and Theorem 4.3 (conic). Srinivas's earlier conic quotient is credited through their citation; his primary paper was not directly inspected.
- Classical exponent-cone Hilbert basis/negative continued fraction (Cox–Little–Schenck, §10.2).

This is independently reviewed analytical mathematics, not a formal proof-assistant verification, journal acceptance, or claim of absolute priority. The theorem is distinct from the source's upper bound, and does not claim the classical differential identification or earlier individual curve-cone K1 computations as new.


Root compiled twice and visually inspected five pages. Root independently ran the unchanged checker in V8 and Node; both returned 128 cones, 799 entries, 114176 grades and 769 dilation comparisons. PDF SHA-256 `2e06ac985191bdc40144c1ccfa9cd79d48c153de0be8e63e56c7e9e0ee8e3c68`.
