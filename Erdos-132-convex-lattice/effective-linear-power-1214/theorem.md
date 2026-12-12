# A stronger rare-distance threshold by linear extraction and sparse anchors

**Theorem.** For every integer $K\ge1$, any set of
$$
n\ge 2^{258368}K^{2418}
$$
distinct points of the Euclidean plane determines more than $K$ positive distances occurring on at most $n$ unordered pairs. Consequently the uniform lower bound is $\Omega(n^{1/2418})$.

This combines [linear witness extraction](./linear.md) with the [sharper sparse-anchor and circle estimates of batch 1213](../effective-anchor104-1213/theorem.md) in the [pooled argument of batch 1211](../effective-pooled-power-1211/theorem.md). It is a classical strengthening based on Mehta's proof of divergence, not a new Lean verification or a solution of all finite cases. For $K=1$ the threshold $2^{258368}<10^{78000}$ suffices. No optimality or priority is claimed.

## Transfer of the thresholds

Suppose at most $K$ distances are rare. Keep
$$
J=2^{105}K,\quad L=\lceil2^{16}K^{1/4}\rceil\le65537K^{1/4}\le2^{17}K^{1/4},\quad
\alpha=1/L,\quad \eta=\frac1{2^{12}LJ^2}.
$$
Use the proofs of [linear extraction, §§1–3](./linear.md), **not** its final numerical size hypothesis. Its geometric, conflict and averaging arguments remain unchanged. The following checks replace every large-size estimate. In batch 1213 the sparse-anchor threshold for reciprocal density $q\ge1$ and subchain cap $B\le10b$, $b\ge1$, is
$$
\max(128K,\ 2^{864}b^{48}q^{104});
$$
the circle threshold is $\max(128K,2^{64}q^8)$. In all applications $n\ge128K$.

**Large-distance core witnesses.** If $|Z_d|>\eta n$, §§1–2 of linear extraction and the class count of [batch 1209, §3](../effective-transverse-power-1209/theorem.md) give an independent class of size greater than $\rho n$ with $\rho^{-1}=2^{40}LJ^{22}$. Its separated-site chain uses
$$
q=12J/\rho\le2^{44}LJ^{23}\le2^{2476}K^{93/4},\qquad B=5,\quad b=1 .
$$
We have $n\ge q>4J/\rho$, enough for the chain selection and the wide-class contradiction. The anchor threshold satisfies
$$
2^{864}q^{104}\le2^{864+2476\cdot104}K^{93\cdot104/4}
=2^{258368}K^{2418}.
$$
Thus the exceptional-set estimate holds.

**Pooled short distances.** The union argument in [batch 1211, §3](../effective-pooled-power-1211/theorem.md) uses $q=24KJL\le2^{127}K^{9/4}$ and $B=8K^2+2\le10K^2$. Taking $b=K^2$ costs at most $2^{14072}K^{330}$. The same size hypothesis covers $8KJL$, $8K^2+3$ and $2J^2+3$. The grid and crossing argument has no further threshold.

**Three outer layers.** With $N=8748$, $s_0=J^{2/3}$ the two direct circle calls of [batch 1199, §3](../effective-mehta-threshold-1199/theorem.md) use
$$
q=2(4NJ^2+1)\quad\text{or}\quad q=4(J+1),
$$
both at most $2^{17}J^2=2^{227}K^2$. Their $2^{64}q^8$ is at most $2^{1880}K^{16}$. The pair bound uses a single pinned-block anchor threshold with $B=1$, $b=1$ and
$$
q=2(32N^2J^2+1)(42J^{15}+1)\le2^{39}J^{17}=2^{1824}K^{17}.
$$
This costs at most $2^{190560}K^{1768}$. The remaining thresholds $5,2,1,\lceil256N^2Js_0\rceil$ are at most $2^{245}K^2$. As in batch 1211 only the arc summation changes, not these inputs.

No other large-size condition enters the shared/split geometry of batch 1209. Now the final average in batch 1211, §4 is unchanged: the rich top-$J$ cores have a mean edge count greater than $3\alpha n/2$ but below $11\alpha n/8$, a contradiction. Taking $K=\lfloor(n/2^{258368})^{1/2418}\rfloor$ whenever positive gives the stated growth bound.

**Replay.** Run **python3 verify.py** to check these substitutions, separately from the linear-extraction arithmetic. The replay does not recheck the geometric arguments or Lean files.
