# Sharp volume bounds for alcoved zonotopes of metric trees

A companion to Criado and Santos, *Alcoved zonotopes and their metric trees*, [arXiv:2612.46911v1](https://arxiv.org/abs/2612.46911). The exact split representation is also established in Delucchi–Hoessly, [European Journal of Combinatorics 87 (2020), 103098](https://doi.org/10.1016/j.ejc.2020.103098).

For any connected simple outerplane graph, the unique edge conductances maximizing the weighted spanning-tree polynomial at fixed total conductance L are proportional to

- 1 minus the sum of 1/(face length) over its incident bounded faces.

The maximum is an explicit product of face factors. Applying that result to compatible tree splits gives a sharp volume bound for the centered distance polytope of an n-site metric tree of total length L:

`2^(n−1) (L/(n−1))^(n−1) (4/3)^(n−2)`

in the gauge with the last coordinate set to zero. For Euclidean quotient volume divide by √n. Equality holds exactly for binary leaf-labelled trees with pendant lengths twice the interior lengths; every such topology is optimal. The same method optimizes weights on each fixed topology.

The paper includes full analytic proofs. The split representation, outerplanar graphical connection, and matrix-tree theorem are prior; the contribution concerns the exact weight optimization and sharp volume/equality. No arbitrary metric maximization claim.

Files: `manuscript.tex`, `manuscript.pdf`, `checker.js`, and `VERIFICATION.md`.

[Quantitative four-point companion](Four-Point-Zonoid-Distance/README.md): exact unrestricted zonoid distance Δ/8 versus alcoved Δ/4 in the variation norm. All-size lower bound, no exact higher-dimensional claim.
