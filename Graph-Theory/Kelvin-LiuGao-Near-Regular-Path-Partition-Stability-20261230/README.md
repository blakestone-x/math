# A sharp degree-distribution bound for near-regular path partitions and quantitative regular stability

**Status:** Complete analytical proofs, independently reconstructed by two reviewers. Original exact finite diagnostic included. No external peer-review or formal-proof claim.

## Results

Let $\mu(G)$ be the minimum number of vertex-disjoint paths partitioning a finite simple graph, including singleton paths.

- If every degree lies in $\{d-1,d\}$, for $d\geq1$, then
  $$\mu(G)\leq \frac{n_{d-1}}{d}+\frac{n_d}{d+1}.$$
  Equality in this real-valued bound holds precisely for disjoint unions of $K_d$ and $K_{d+1}$. Neither degree need actually occur. This proves the adjacent-degree case of the Magnant–Wang–Yuan conjecture, with the sharper degree-distribution bound.
- If $G$ is $d$-regular, $d\geq2$, and $D=n-(d+1)\mu(G)$, the number $T$ of vertices outside complete components satisfies
  $$T\leq (1+d^2)(d+3)(1+d(d+1))D.$$
  This gives an explicit strict multiplicative gap for fixed $d$ on regular graphs without complete components. The constant is not claimed optimal.

The principal method is the fixed-endpoint rotation framework of Liu and Gao, with a modified boundary potential and simultaneous induction that accounts for the degree deficits. Regular stability uses a persistent boundary-witness count and a radius-two stopping condition.

## Prior work and limits

- [Liu–Gao, arXiv:2612.43774v1](https://arxiv.org/abs/2612.43774v1), Theorem 1.1 and Corollary 1.2, already prove the regular Magnant–Martin conjecture and exactly classify equality. Their Lemmas 3.1 and 4.1 and boundary method are the explicit antecedents of our proofs.
- [Magnant–Wang–Yuan (2016)](https://digitalcommons.georgiasouthern.edu/math-sci-facpubs/352/), Conjecture 1.3, proposes the more general minimum/maximum-degree bound; its $\delta=1,2$ cases are prior.
- [Kouider–Zamime (2023)](https://doi.org/10.7494/OpMath.2023.43.6.829) proves that conjecture for $\Delta\geq2\delta$.

The new result concerns the exact adjacent-degree distribution and regular stability. No proof of the conjecture for arbitrary larger degree gaps or classification of equality in the floored bound is claimed. Known low-degree and other special regular improvements are not superseded by the nonsharp stability constant.

## Files and exact diagnostic

- `manuscript.tex` — standalone analytical proofs.
- `manuscript.pdf` — compiled proofs.
- `VERIFICATION.md` — independent review and diagnostic counts.
- `checker.js` — original exact finite diagnostic. Run `node checker.js` (no external libraries).

The checker computes minimum path-partition sizes exactly on its finite fixtures using Hamilton-path endpoint subset DP followed by set-partition DP. It checks the inequality, exact equality criterion, and applicable regular stability inequality. The general proof is analytical and does not rely on these tests.
