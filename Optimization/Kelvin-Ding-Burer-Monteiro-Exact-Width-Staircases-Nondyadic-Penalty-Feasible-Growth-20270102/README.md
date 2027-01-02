# Exact width staircases and non-dyadic Burer–Monteiro growth

Source: Lijun Ding, [Growth and Error Bounds for Overparameterized Burer–Monteiro Formulations of Semidefinite Programs](https://arxiv.org/abs/2612.00572v1), §4.4 (rank-dependent sharp dyadic examples). Classical singularity-degree guarantees and the original examples are prior.

## Results
- A rank-threshold chain realizes arbitrary finite monotone dyadic width staircases, with an explicit reset recurrence for the exact augmented-Lagrangian exponent and a separate exact feasible-objective exponent. The latter can be 2 while the former is 2^d at singularity degree d.
- A discrete log-convex chain at singularity degree m has exact feasible exponent 2m and exact penalty exponent max(2m, 2s(m−1)) for residual penalty power s>0. The standard augmented-Lagrangian exponent 4(m−1) need not be dyadic (e.g., 12 at degree 4 and 20 at degree 6), irrespective of width.
- Both SDP families satisfy primal/dual Slater and have unique matrix optimum of arbitrary prescribed rank, and the facial degree proofs allow arbitrary reduction certificates.

These are exact sharp local growth statements for the constructed families, not general SDP classification, LICQ, or algorithmic convergence claims. Full mathematical proofs and independent audits are included. Compile the manuscript twice with pdflatex.
