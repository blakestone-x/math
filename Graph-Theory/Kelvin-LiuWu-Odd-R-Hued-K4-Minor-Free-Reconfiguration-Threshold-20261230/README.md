# Sharp odd-parameter r-hued reconfiguration threshold for K4-minor-free graphs

**Complete negative answer to Liu–Wu, Section 5 Question 1.** For every odd integer r≥5, the exact single-vertex r-hued recoloring connectivity threshold of K4-minor-free graphs is floor(3r/2)+3, not floor(3r/2)+2. An explicit graph with treewidth two and maximum degree r=2ν+1 has a frozen coloring using k=3ν+3 colors on 2k vertices. All k! color permutations are distinct isolated reconfiguration states. The source's upper bound supplies matching sufficiency.

- [Standalone manuscript](manuscript.tex); compile twice with pdflatex.
- [Verification](VERIFICATION.md).
- Exact construction checks: `python check.py`, `node check-independent.js`, `node check-bfs.js`.
- Primary: [Liu–Wu arXiv:2612.46373v1](https://arxiv.org/abs/2612.46373v1), Theorem 1.5 and Section 5 Question 1.
- Two independent nonauthor analytic and finite checks passed. No external peer review or vertex-minimality claim; no claim about the other Section 5 questions.
[Compiled manuscript](manuscript.pdf) · [Verification](VERIFICATION.md).
