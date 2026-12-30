# Verification
Frozen theorem and proof independently reconstructed by two mathematical reviewers. Both checked the synchronous forcing recurrence, odd-depth normalized monotone satisfiability convention, first firing of the pre-marked conjunction gates, exact deadline paths, clean-copy earliest-signal induction, and global proxy selections. The strengthened bipartite and independent pre-marked-set condition was checked directly.

## Exact diagnostics
Run `python verify.py` (standard library only). The saved log records:
- 9,910 exact comparisons of the forcing recurrence to its monotone expression;
- 66,277 additional-selection subsets checked on generated circuit graphs (all selections of size at most the budgets, omitting redundant pre-marked vertices);
- 547,326 earliest-signal timing and truth comparisons in clean copies;
- 24 layered formulas, spanning all combinations of one to four propagation rounds, thresholds one to three, and budgets one and two; 18 satisfiable, six unsatisfiable.

The diagnostic is finite corroboration. The theorem rests on the proof.

## Sources and overlap checks
The primary IPEC 2026.1 proceedings Theorem 11, and arXiv:2609.29966v1 Theorem 17 (HTML lines 428–432), leave the gap explicitly. The source Lemmas 12–14 (arXiv HTML lines 321–377) supply the antecedent circuit-gate framework, and Lemma 16 the copy protection idea. Kanj–Xia arXiv:1112.1040v1, abstract lines 30–33 and Section 2.2 lines 81–87, state precisely the normalized depth convention and even-level classification.

Direct own-repository and current WRS index checks returned no exact match for source ID 2609.29966, IPEC2026.1, pre-marked forcing and author names. Source-specific historical searches found the original gap and adjacent general forcing work. No priority claim is made for the already known normalized satisfiability classification or the original authors' gate and copy gadgets.
