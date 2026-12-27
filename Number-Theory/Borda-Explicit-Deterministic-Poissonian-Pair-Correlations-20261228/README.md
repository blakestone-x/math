# Explicit deterministic polynomial-growth Poissonian pair-correlation sequences

**Independently audited theorem candidate** answering Borda's explicit construction question (arXiv2612.05438v1, Dec 2026) in an algorithmic sense. For each fixed rational c>0,d>1, the deterministic algorithm outputs the first N terms of one consistent integer sequence in time polynomial in numerical N (not bit length). The growth is a_n=c n^d+O(n^(d−1)), and the fractional parts {a_n α} have Poissonian pair correlations simultaneously for every irrational α of Diophantine type γ<d, including every algebraic irrational and almost every α. A finite conditional-expectation algorithm over exact rational threshold graphs supplies the construction without a random oracle.

[Proof and explicit algorithm](Proof.md) · [Independent audit A](Audit-A.md) · [Independent audit B](Audit-B.md)

Borda's recent random existence, continued-fraction discrepancy, and deterministic obstruction (including critical approximants with ||qα||≤B q^−d infinitely often) are fully credited. This is a deterministic algorithm with a large fixed polynomial exponent, not a simple closed formula, log-index polynomial algorithm or assertion of critical γ=d. Direct live Project Diderot search at 325-paper snapshot found no matching author/ID/title; external priority and peer review remain provisional.
