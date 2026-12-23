# Polynomial encoding compression for unit-job scheduling with temporal difference constraints

A polynomial many-one reduction turns arbitrary binary signed temporal difference constraints, finite release dates and deadlines for individual unit jobs into unary data with magnitude at most N⁴+4N. It preserves the temporal constraint graph, job count, machine count and the full time-window intersection pattern. The proof uses a componentwise least temporal baseline and collision-free global cut shifts in the Slack vector. For the common chain-window model of Bodlaender and van der Wegen (IPEC 2020), arbitrary mixed two-sided delays, including pure maximum delays, are polynomially equivalent in unary and binary and lie in XP parameterized by the number of chains or chain-window thickness. The companion exact/minimum case has a smaller cubic bound; this paper genuinely generalizes the encoding reduction. No claim of XP for arbitrary temporal graphs, FPT, or W-classification for mixed/maximum delays. The separate 2026 individual-window coupled-task hardness result is credited.

- `paper.tex`, `paper.pdf`: self-contained proof.
- `AUDIT-MATH.md`, `AUDIT-INDEPENDENT.md`: two independent AI cold mathematical audits of exact source, not external peer review or Lean verification.
- `PRIOR-ART.md`: provisional primary literature and direct archive search, including limitations.
- `check.py`, `REPLAY.txt`: supplemental exact finite replay.
- `SHA256SUMS`: manifest.
