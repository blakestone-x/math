# Independent review and source gate, 29 December 2026

Three independent internal reviewers reconstructed the result and reported PASS, including the centered Gaussian product theorem (including singular correlation), finite-dimensional strictly concave optimization and Gaussian tilt, uniform spherical Mills estimate, threshold scale, random direction/radius independence, exact intensity averaging and chi-square uniform integrability, and the unconditional subtraction of the bad-norm event. They explicitly checked c→0 and c→1 arbitrarily quickly and all relative growth regimes. No reviewer identified an unresolved gap in the stated geometric theorem.

Independent supplementary tests included 350 exact odd-dimensional tail inequalities and 300 perturbation identities. The distinct root verifier in this folder recomputes exact rational checks from scratch; see verification.txt. Neither these tests nor reviewer agreement constitute formal or external verification.

Primary sources checked directly:
- Hoehner–Kur arXiv:1801.00167v7 Conjecture 4.2, both limit and monotonicity; only the limit is resolved. The full joint limit also gives the iterated limiting statement by diagonal selection.
- Hoehner–Kur arXiv:2501.10607v4, August 6, 2026, Theorem 1 and subsequent open questions: antipodal equal caps, log N=o(sqrt(n)). The earlier v1 broader statement was superseded; the latest version explicitly leaves unrestricted antipodality and growth unresolved.
- Milman–Nakamura–Tsuji arXiv:2602.07981v1 Theorem 1.10: Gaussian forward-reverse BL with degenerate output covariances; exact parameter assignment/determinant constant is included in the manuscript.
- Mulgund arXiv:2607.14087v4 Lemma 4.1, Appendix B, and adaptive tilting (credited). The main simplex comparison is not used.
- G. Mergen author page as updated December 27, 2026: sharper fixed-angle e^(−t) profile explicitly conjectured, e^(−2t) proved with tangent perturbation and symmetric Šidák. The manuscript credits the tangent approach; coding consequence requires separate review.
- Canonical repository random spherical coverage variance, CLT and antipodal analyses inspected; no matching deterministic all-scale optimum theorem found. This is a scope gate, not a comprehensive priority guarantee.

Limitations: congruent caps; dimension and cap number both diverge; finite total area. No monotonicity claim. No external peer review, no Lean proof, no independent coding theorem claim.

## Rolling 90-day attribution clarification, 29 December 2026
Courtade arXiv:2612.29273v1, 17 December, Corollary 2 directly implies the intermediate Gaussian cutoff bound via individually tilted centered halfspace indicators, with common tilt canceling the sum of their tilts. Our centered-BL derivation remains valid as an independent proof of that prior consequence; new argument specific to spherical tangent scale and all-scale limit remains intact. Direct primary Corollary 2 and latest Mergen e^-2λ prior/e^-λ conjecture checked. No overlapping all-scale theorem found in the Sep30–Dec29 literature screen. No absolute priority claim. Revised TeX/PDF explicitly credit Courtade.
