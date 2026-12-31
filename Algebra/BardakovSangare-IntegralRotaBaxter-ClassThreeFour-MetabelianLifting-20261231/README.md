# Integral Rota–Baxter lifting beyond class two

This manuscript addresses the integral lattice form of Bardakov–Sangare's Question 8.1 (arXiv:2612.47125v1).

- In class three and arbitrary rank: an exact finite Smith-normal-form lifting criterion, with obstruction annihilated by two; unconditional lifting for split degree-one operators or unimodular degree-two bracket.
- In rank two: every graded integral operator lifts to the actual free class-three and class-four groups. For any higher class, every operator with nonsplit degree-one map (1+\operatorname{tr}A_1\ne0) lifts.
- On every free metabelian nilpotent group: split degree-one maps lift in arbitrary rank and class. In rank two the result is unconditional.

The proof uses a central-extension graph presentation, a divisibility classification in rank two, and an exact Magnus/Koszul commutator module for the metabelian case. It distinguishes integral lifting from classical rational BCH integration. The earlier repository class-two theorem is cited explicitly.

Run `python verify.py` to reproduce the exact integer checks in `check.log`. The proof is in `manuscript.pdf` and `manuscript.tex`; no general arbitrary-rank/all-class claim is made for the non-metabelian problem.
