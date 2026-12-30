# Verification record

## Exact mathematical scope

- Frozen main proof: 22,120 bytes, `AravindSaxena-PathSetPacking-FeedbackEdgeNumber-RandomizedFPT-CoreChains-ColoredMatchingSieve-20261230.md`.
- Frozen deterministic companion: 6,718 bytes, `AravindSaxena-PathSetPacking-FeedbackEdgeNumber-DeterministicFPTApproximationScheme-ExactSmallOpt-PerfectHashMatching-20261230.md`.
- Independent mathematical reconstructions by the coordinator and prior-art lane: HARD pass for both. They checked the one-port replacement, same-path two-port and two-path binary interactions, path/cycle component slot bound, exact matching reduction, padding, characteristic-two cancellation and color sieve, fixed-evaluation witness extraction, signed weight DP, and both deterministic threshold branches.

## Source and exact prior-art review

- The actual preprint [arXiv:2209.08757v3](https://arxiv.org/html/2209.08757v3), §6, explicitly poses FPT by feedback edge number. Sections 5.1–5.2 provide the core decomposition, one-port local replacement and the source degree-two compatibility technique, credited in the paper.
- The publicly accessible abstract of [Algorithmica 87 (2025), 1864–1898](https://doi.org/10.1007/s00453-025-01329-5) still lists only the factor-four approximation by feedback edge number. Its subscriber-only complete article was not inspected.
- Focused current/historical searches for exact feedback-edge-number FPT, combined parameter and parameterized approximation scheme found no matching accessible result. Direct repository ID/path search and 14,045-entry live WRS snapshot found no exact match. This is a bounded literature search, not a universal novelty guarantee.
- Classical antecedents include Xu–Zhang, COCOON 2018, forest PSP; Aravind–Saxena core structure/normal form; Mulmuley–Vazirani–Vazirani algebraic matching; and Naor–Schulman–Srinivasan deterministic splitters. The novel proposed step is the compression of core interaction components into colored matching options with at most two hanging-tree resources.

## Reproducible diagnostic

Run `python verify.py` with Python 3; see `verification.log`. This dependency-free small-instance checker compares exact brute-force whole-instance path packing with the core-option matching reduction, testing 105 collections on theta, figure-eight, and complete cores with attached trees. It enumerates local tuples and matchings exhaustively, rather than implementing the asymptotic forest or algebraic algorithm. All 105 comparisons passed, including 4,706 type guesses, 1,234 binary-interaction component occurrences, 42 cyclic interaction occurrences and 1,990 unary both-port evaluations. These finite checks supplement, not replace, the proof.

The final LaTeX source compiled twice without layout or reference warnings; all six PDF pages were rendered and visually inspected.
