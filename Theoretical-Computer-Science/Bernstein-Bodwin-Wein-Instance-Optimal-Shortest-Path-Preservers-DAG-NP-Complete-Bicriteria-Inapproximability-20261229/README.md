# Instance-optimal shortest-path preserving reweighting is hard even with stretch

Source: Bernstein, Bodwin and Wein, ITCS 2024, arXiv:2308.13054v4, Open Question 4 (Section 1.5), literal Definitions 1.2 and 1.6.

For every fixed rational one-sided stretch at least one, the aspect-ratio threshold-five problem is NP-complete on simple DAGs with directed paths of length at most nine. Unless P=NP, even DAGs admit no polynomial-time O(n^(1/2-epsilon)) approximation to the optimum for fixed epsilon in (0,1/2). The constructive reduction gives exact nonattained SAT/UNSAT infima L+2 and (L^2+2L+3)/2. A linearized-SAT version also rules out this approximation to the exact optimum when the output may use any prescribed polynomial-time computable rational stretch of polynomial bit length.

- `paper.pdf`: self-contained mathematical proof.
- `paper.tex`: LaTeX source.
- `verify.py`, `verify.out`: supplemental exact all-pair checks on both constructions.

The result is about preserving every shortest path of the reweighting, not preserving all original ties or approximate paths in the reweighting. It does not contradict the source's universal O(n) upper bound for DAG aspect ratio. The manuscript explains these distinctions and cites the source and adjacent work.


**Actual Lean reduced scalar gap and cycle:** [11 theorem declarations, pinned replay](lean/README.md). Exact infima and nonattainment, Boolean extraction and finite cyclic implications are proved. The graph realization, all-pair preservation and complexity proof remain prose.
