# Sharp two-player minimum-load improvement over LPT

[Two-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact checker](verify.py) · [Certificates](certificates.json)

For two players, a justified allocation's smallest load can exceed LPT's smallest load by at most the sharp factor **10/9**.

The six-job sequence 7, 3, 3, 3, 2, 2 achieves the bound: LPT's smaller load is 9; a justified allocation balances both at 10.

A critical-job argument reduces every possible violation to eight jobs. The supplied 8,960 rational linear certificates rule out all violations. Run `python verify.py` to replay them with exact arithmetic and no numerical solver.

This answers the minimum-load objective of Arslan's Question 2 for two players, complementing the separate sharp 11/10 makespan result.

[Complete Lean proof of both sharp ratios](../Arslan-Justified-LPT-TwoPlayer-SharpRatio-20261231/Lean/FullSharpRatios/README.md): all 17,920 exact rational dual cases, all-length reduction, and the sharpness witness are checked by the kernel.

[All-player minimum-load staircase lower bound](../Arslan-Justified-LPT-AllPlayer-MinimumLoadStaircaseLowerBound-20261231/README.md): (7n−4)/(6n−3), with the proposed matching upper still open.
