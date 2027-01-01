# Verification

## Exact mathematical scope and prior

- Direct primary source Defant–Lee–Ma–Zhang, [arXiv:2612.50859v1](https://arxiv.org/html/2612.50859v1), submitted Dec. 31 2026: §2.6 Eq.(13) defines the killed chain; §4.1 Lemma4.1 carrier/background and §5.3 Lemma5.4 gambler ruin are prior. Proposition4.3 Eqs.(27)–(28) general weak survival estimate and line441 expressly leave sharp absorption times unclaimed. Theorem3.3/3.4 exact sharp terminal return (X_k) spectra/norms are not full (P_m). No reproof of them or of integrability is claimed.
- Prior Lee [arXiv:2604.12136v1](https://arxiv.org/abs/2604.12136v1), general pivots in Remark 3.1 already resolved by October 8 Lean on the closed parameter cube: immutable [LeeReductionInvertibility](https://github.com/the-omega-institute/trureturing/blob/0bb02e9e3cb57c4034c5762c079e498b20f8b64a/D5/S3/StatisticalMechanics/LongRangeSwap/LeeReductionInvertibility.lean) and LeeCollisionExit, proof by bounded positive exit and harmonic uniqueness. Classical path determinant, gambler ruin, spectral comparison and Chebyshev recurrence are credited.
- Adjacent Lee arXiv:2611.32766 and He WRS-P000187-v1 (Nov. 30, 2026; direct WRS text inspected) treat physical order-word mutual information, not this full auxiliary collision chain. No claim about those physical time laws.
- Recent/older arXiv, author, title, exact-source and AI/formal searches and canonical archive screen found no exact same scope. At exact canonical snapshot 000dfd5111c3e6d086fc02d44861179811132728 direct full index (920,432 chars), both full archives and relevant untruncated category trees were searched; only unrelated Defant combinatorics appeared. Live WRS 14,045 works returned zero exact ID; four long-range swap hits included the distinct information result explicitly cited above. This is a provisional source-relative novelty assessment rather than absolute priority.

## Independent analytical checks

The entire main A1–A4 theorem passed independent reviews by the coordinating mathematical reviewer and separate flagship reviewer: closed-parameter characteristic factorization with cycle signs and disjoint matchings, forced-state elimination, exact path Schur complement with Chebyshev gap PSD inequality, nonnormality-safe quadratic killing time via favoured-direction gambler ruin escape, and exact all-distinct record-minimum triangular attainment. The optional G/H fixed-composition radius and all universal equality cases passed independent full reviews by the coordinating mathematical reviewer and a separate fresh reviewer: positive Rayleigh convexity in excess gaps, realizable maximizing carrier/background, strict continuant log-concavity and central-gap comparison, rank-one gap equality and sine vector characterization. Exact manuscript fidelity review is a separate final gate.

## Reproducible exact diagnostics

Run these scripts in the same directory (Python 3 with SymPy 1.14 and Node.js):
```sh
python checker.py
python central.py
node distinct.js
```
checker.py constructs each literal scaled rational interior matrix and compares exact SymPy characteristic polynomials with its independently assembled matching factors, all active compositions at two species (mle5) and three species (mle3), three endpoint/interior/fair parameter settings each. 168 exact comparisons (2,466 state dimensions), all PASS. central.py imports that script and uses exact squarefree factorizations, rational real-root intervals and polynomial gcd/root counts to check candidate nonzero roots and the equality classification in all 168 fixtures (51 equality fixtures), all PASS. distinct.js checks every initial distinct word and marker through (m=8), exactly 3,219,686 states, all maxima equal triangular numbers. Raw outputs are included. Finite diagnostics supplement, not replace, the proofs.

## Typesetting

Two successful pdfLaTeX passes, 9 pages, no final overfull or underfull warnings or undefined references. All pages rendered and visually inspected.

22 UTC release: Root independent mathematical PASS for A1–H, flagship 5938-byte cold A1–A4 PASS and exact final 32,200-byte TeX full mathematical fidelity PASS; Fresh 4038-byte cold G/H PASS and final pooled G/H fidelity PASS. Root independently reran checker.py, central.py and distinct.js; all three output files byte-identical, 168 exact matrix characteristic comparisons / 2466 dimensions, central comparison including 51 equality cases and 3,219,686 distinct states. All diagnostics are checks, not substitutes for the exact unbounded proof. Latest primary source and rolling 90-day/older screens refreshed, exact current canonical full index and direct category trees through 811893f6377b2b922a89f043a409876ad4beb64e show no overlap beyond credited prior terminal X_k and invertibility. Source unchanged; author compiled PDF twice and root visually inspected all nine pages. No physical generator/continuous-time rate claim or external acceptance.
