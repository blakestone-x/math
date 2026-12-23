# Polynomial time compression for chain scheduling with binary delays

For the exact and minimum unit-job chain models of Bodlaender and van der Wegen (IPEC 2020), a polynomial many-one reduction converts binary times and delays to unary while preserving the job count, chain count and thickness. The output horizon is at most N³+4N. This answers all binary XP gaps in the source's Section 6 and transfers the unary complexity classifications. It does not claim FPT, a classification of maximum delays, or arbitrary processing times.

- `paper.pdf`, `paper.tex`: self-contained mathematical proof.
- `AUDIT-MATH.md`, `AUDIT-INDEPENDENT.md`: independent AI mathematical audits of the exact text (not external peer review or Lean verification).
- `PRIOR-ART.md`: provisional prior-art search; source Lemma 5.1 gives a weaker delay-dependent date bound, explicitly credited in the paper.
- `check.py`, `REPLAY.txt`: supplemental deterministic finite test, not the proof.
- `SHA256SUMS`: manifest.
