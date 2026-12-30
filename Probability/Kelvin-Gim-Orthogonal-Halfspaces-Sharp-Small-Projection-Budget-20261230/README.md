# Sharp small-projection-budget recall for orthogonal Gaussian half-spaces

This manuscript extends the oracle projection framework of [Gim, arXiv:2612.46691v1](https://arxiv.org/abs/2612.46691v1) to K equiprobable groups with orthonormal normals, equal event cutoff z, and a common deterministic rank-p projection. The source's two-group fixed-line solution, general multiple-group line objective, and Gaussian threshold and derivative formulas are prior.

The results are:
- exact finite reduction to projection diagonals and group quotas;
- sharp two-term expansion when s=p/K tends to zero, for any fixed finite z and interior selection quota beta, including fixed p;
- an explicit phase transition in which optimal group quotas converge to a two-point law in the outer phases and a constant in the central phase, with mean-square rigidity of projection diagonals;
- a uniform all-rank absolute approximation by a joint concave envelope, with error at most 3/K.

The proof uses classical Schur–Horn and Gaussian Hermite/Mehler results. Novelty is provisional; both independent analytic checks passed. No claim about unknown-normal estimation, heterogeneous or nonorthogonal groups, varying-cutoff asymptotics, or a closed form for the finite-density envelope. No numerical or formal proof tests are claimed.


[Compiled manuscript](manuscript.pdf).


[Rare-event fixed-quota companion](Rare-Event-Fixed-Quota/README.md): exact miss exponent for arbitrary finite norm geometry and all fixed quotas, including subset-sum boundaries, plus perfect recall criterion. Different asymptotic regime, no additional source count.
