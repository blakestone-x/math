# A central three-distance obstruction to the standard Delsarte linear program

**Status:** a proved limitation of the standard pairwise distance-distribution LP, not a binary code construction. Internal AI claim-first reconstruction and mathematical audit passed. No external peer review or Lean proof is claimed.

The source question is [Djaljapayan–Huang–Yu, Question 7.2](https://arxiv.org/html/2611.09675v1#S7), which seeks a fixed proportional improvement on the upper bound n + binom(n,3) for actual binary three-distance codes when the distance set varies and differs from {2,4,6}.

For lengths n=12s² with s even and D={6s²−3s,6s²,6s²+3s}, these central even distance parameters obey the three standard LRS integer conditions. The full ordinary Delsarte LP admits integral distance-distribution weights of total (n³−100n²)/6 for all sufficiently large s. An explicit squared-cubic LP dual gives a matching leading n³/6. This shows that this relaxation and these integrality conditions alone cannot prove the requested uniform proportional gap. It does not rule out stronger pair-distribution inequalities, integer projections, semidefinite bounds, or structural arguments about actual codes.

- [Proof PDF](Central-Delsarte-Barrier.pdf)
- [LaTeX source](Central-Delsarte-Barrier.tex)
- [Exact supplementary checker](check.py) — run `python3 check.py`; 19 lengths up to n=19,200 checked with exact integer arithmetic, including all polynomial moments by symmetry.
- [Replay output](REPLAY.txt)
- [Independent audit](INDEPENDENT-AUDIT.md)
- [Prior-art and scope](PRIOR-ART.md)

The analytic proof covers all sufficiently large lengths in the specified infinite family; the finite replay is an additional check only.
