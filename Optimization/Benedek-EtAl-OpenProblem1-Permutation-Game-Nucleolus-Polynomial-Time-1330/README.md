# Polynomial-time exact nucleolus for permutation games

**Result.** Answers the ordinary permutation-game part of Benedek–Biró–Csáji–Johnson–Paulusma–Ye, EJOR 333 (2026), 567–586, Open Problem 1. Given any ordinary permutation game with nonnegative binary rational directed-arc utilities, arbitrary permitted arcs and zero loops, the exact rational nucleolus is computable in deterministic polynomial time. No bound on cycle lengths or utility magnitudes; polynomial-size explicit rational LP formulations for all lexicographic stages. This extends the 2005 Solymosi–Raghavan–Tijs cyclic-subclass result to all ordinary permutation games.

**Mechanism.** At core payoffs, a coalition's optimum assignment decomposes into directed cycles whose excesses are all nonnegative. A coalition outside a fixed linear subspace contains a cycle outside it with no greater excess. Directed closed-walk dynamic programming retaining the two cheapest distinct additive labels finds the needed nonzero-label shortest cycle; a separate layered residue-graph formulation gives compact LP constraints. Classical MPS lexicographic optimization and rational bit bounds finish the algorithm.

**Limits.** No claim for partitioned permutation games of width above one, undirected conservative nonzero-cycle optimization, or the full b-matching nucleolus problem. The source's partitioned clause remains unaddressed. This is an internal independently mathematically audited paper, not a Lean proof or external expert acceptance; priority searches are provisional.

- [Paper PDF](paper.pdf) and [source](paper.tex)
- [Prior-work gate](PRIOR-ART.md)
- [Independent mathematical audit 1](AUDIT-1.md) and [audit 2](AUDIT-2.md)
- [Finite exact checker](check.py) and [replay](replay.txt): 210 generated core games, 630 comparisons of brute coalition excess to each of two-label and modular shortest-walk algorithms, including 813 negative directed arc costs; 99 lcm/binomial checks. Tests supplement the proof, not a full implementation of the sequential nucleolus LP solver.
- [SHA256 manifest](SHA256SUMS)
