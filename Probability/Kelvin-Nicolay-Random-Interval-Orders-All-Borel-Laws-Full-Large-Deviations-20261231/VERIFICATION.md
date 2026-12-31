# Verification

## Scope and prerequisites
The theorem concerns every Borel law of **closed** intervals in ([0,1]) with the **strict** order (iprec j) iff (max J_i<min J_j). The proof explicitly invokes Nicolay arXiv:2612.26078v1, Theorem 2 (arbitrary-law almost sure log-volume limit and moment exponents), and his Section 2.3 negative-moment regularization. The already established uniform-endpoint LDP, independently overlapping Loots LLN, and older McDiarmid–Penman–Iliopoulos order estimates are credited. No uniform replacement of the random log volume by empirical entropy is asserted.

## Independent analytical verification
Two nonauthor reviewers separately reconstructed the finite-entropy theorem and its every-Borel-law extension.

- First cold review: exact entropy change of law; finite-mixture continuity including endpoints; first-order inequalities; inverse-moment self-improvement and optimizer stability; differentiability and exact moment-tilt costs; upper kink; finite nonsteep negative boundary and no-negative-moment lower bound; ordinary and extended LDP upper/lower topology. All passed.
- Second cold review: independently checked the same ingredients, all boundary regimes and explicit examples; all passed.
- Both independently checked the all-Borel-law extension: coverability mass partition, positive-exponent LLN and differentiation when the typical entropy is infinite, exact sublinear chain insertion count, conditional event asymptotics and the impossibility of any ordinary-real-space LDP with positive diffuse singleton mass. All passed.

No computational experiments are needed for this theoretical result. The examples are analytic via exact probability-vector optimization and integral convergence tests. No Lean proof or external referee assessment exists.

## Prior-art checks
Rolling 90-day and older searches used several formulations of random interval orders, linear extensions, entropy, arbitrary interval laws and large deviations. Direct primary sources checked include Nicolay (16 December 2026), Loots (22 December 2026; Section 5 and explicit comparison in introduction), and McDiarmid–Penman–Iliopoulos (2018). No competing general-law/nonsteep LDP was found in the inspected sources; this does not establish absolute priority. Canonical repository checks against current and archived research catalogs and relevant direct category trees found no overlap before the work began.

## Reproduction
Compile `paper.tex` using a standard LaTeX installation with amsmath, amssymb, amsthm, geometry and hyperref; run twice for references. The mathematical argument is self-contained once the stated source moment and LLN results are granted.

Both independent nonauthor reviewers passed the exact integrated 29,563-byte manuscript. The coordinator compiled and visually inspected the nine-page PDF. No machine formalization is claimed.
