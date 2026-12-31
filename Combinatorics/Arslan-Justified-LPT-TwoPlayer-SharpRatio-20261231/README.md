# Sharp two-player makespan improvement over LPT

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact checker](verify.py) · [Certificates](certificates.json)

Burak Arslan's [Question 2](https://arxiv.org/abs/2612.46879) asks how much a justified allocation rule can improve the familiar longest-processing-time-first heuristic.

For two players, the exact answer for the largest load is a factor of **11/10**. A six-job instance attains it: LPT produces 11 versus the justified rule's 10.

Any violation would reduce to eight jobs. A finite family of 8,960 rational linear certificates rules out every such violation. Run `python verify.py` to replay all certificates without a numerical solver.

The arbitrary-player version is not covered. See the [sharp two-player minimum-load companion](../Arslan-Justified-LPT-TwoPlayer-SharpMinimumLoad-20261231/README.md).

[Complete Lean proof of both sharp ratios](Lean/FullSharpRatios/README.md): all 17,920 exact rational dual cases, all-length reduction, and the sharpness witness are checked by the kernel.

[Exact sharp makespan formula for every player count](../Arslan-Justified-LPT-AllPlayer-ExactSharpMakespanRatio-20261231/README.md): (7n−3)/(6n−2), attained by an integer staircase. This newer elementary theorem supersedes the finite optimization method for the makespan objective.
