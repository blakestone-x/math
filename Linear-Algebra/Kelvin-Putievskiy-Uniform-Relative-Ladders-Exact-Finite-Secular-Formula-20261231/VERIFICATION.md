# Verification and overlap disclosure

The initially reconstructed extreme-spectrum/conditioning theorem overlapped the independent stronger fixed-bottom-index result published on current main at immutable de19bb492a0e792d52cc532e942b41af2b25fb9b. That earlier manuscript and README were read in full. The overlapping base was not published separately or counted. This companion's claims are only the exact finite 2×2 secular determinant and uniform shifted individual relative ladder theorem, including its signed counterpart. The earlier manuscript explicitly says it does not give a closed finite spectrum formula and focuses fixed-index bottom limits; it does not give this uniform relative shifted-index matching.

Primary source: Boris Putievskiy arXiv:2612.48704v1, 30 Dec 2026, latest revision checked 31 Dec; Theorem 7.5/Remark 7.10 and conclusion lines 738–739. Earlier Rogers–Cameron–Loly arXiv:1711.11084 actual Section 6 gives exact doubly affine constant row/column sum special case. Prior checks included rolling 90-day and older searches for source ID, author, block-recursive singular-value and compounding terminology, current ProofXiv list, other registry search endpoints, and exact canonical repository queries; no matching relative all-index result was found. This is not exhaustive priority proof.

## Exact evidence

- Author SymPy checker: 27 exact full dilation characteristic-polynomial identities versus the proposed rational 2×2 determinant.
- Independent JavaScript/Bareiss checker: 27 characteristic-polynomial identities certified through 513 exact nonpole evaluations and degree bounds.
- Author finite rational Schur-inertia checker: 912 exact bracket comparisons, including 144 repeated-pole instances from B-power ratios; all optional border and Schur cases; r=20,40,80.
- Floating-point numerical diagnostics for base are not used as evidence for this companion's asymptotic theorem.

The uniform all-index theorem is analytic. No finite diagnostic substitutes for the proof. No proof-assistant certification or external review is claimed. Two independent nonauthor analytic reviews (root and fresh independent reviewer) passed the initial, bottom-inclusive finite and signed variants. Fresh reviewer also actually ran both exact inertia checkers: 912 rectangular (144 repeated-pole) and 1,476 signed (72 absent-sign,216 repeated-pole), PASS. Root repeated all four raw checkers, same counts and 27 exact SymPy and 513 Bareiss evaluations; numerical diagnostics separate. No external review.
- Additional signed scalar rational checker: 1,476 exact Schur sign checks, including 72 absent-sign and 216 repeated-pole cases, covering both signs, eta<0, eta=0, eta>0, and optional null border. All passed.

PDF compiled twice and all five pages visually inspected. SHA-256 `74a6cc839e35b515b0b52cb3ed3151ec055677de2a648c159695d6705a35169a`. Exact commands: `python verify-inertia.py`, `python verify-signed.py`, `python verify-secular.py`, `node verify-secular-independent.js`.
