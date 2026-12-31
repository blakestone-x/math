# The sharp makespan advantage of justified over LPT scheduling

Arslan's Question 2 (arXiv:2612.46879v1, §9) asks how much justified allocation can improve LPT for descending job sequences. For the largest-load objective, the exact answer for every integer n ≥ 2 is

**(7n−3)/(6n−2), tending to 7/6.**

A descending integer staircase of length 2n+2 attains this bound with perfectly balanced justified loads. The elementary proof uses a first-divergence residual count comparison and the classical critical-job estimate. The separate minimum-load and other partial-sum objectives are not claimed.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Detailed proof and scope](freeze.md)
- [Reproducible exact integer construction checks](check.py): run `python3 check.py`.

The two-player result and general finite optimization reduction in the repository are credited predecessors. The formula here supersedes those methods for makespan alone.

[All-player minimum-load staircase lower bound](../Arslan-Justified-LPT-AllPlayer-MinimumLoadStaircaseLowerBound-20261231/README.md): (7n−4)/(6n−3), with the proposed matching upper still open.

[Complete Lean proof of the exact all-player factor](Lean/AllPlayerExact/README.md): arbitrary finite player/job counts and tie choices, unconditional upper, and literal parametric positive integer staircase proving sharpness.
