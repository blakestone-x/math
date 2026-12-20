# A quarter of all ranks for cubic factors; all ranks for cubic graphs with small cuts

**Theorem.** In any \(n\)-vertex graph with a spanning cubic factor, the ordinary Boyer comparison and the comparison with the endpoint-suppressed path, with any one actor suppressed in the host, hold at every rank \(k\le\lfloor n/4\rfloor\). If the graph is itself cubic, both comparisons hold at every rank whenever it is disconnected or has a bridge or two-edge cut. There is no girth condition. The arbitrary-host assertion only concerns the lower ranks.

**Growth comparison.** In the factor, a dissociation set (selected vertices induce maximum degree one) leaves at least two white factor neighbors at every blue actor, so it stalls also in the host. Write \(D_j\) for the number of size-\(j\) dissociation sets and \(B_j=\binom{n-j}{j}\) for the failed coefficient of the endpoint-suppressed path. The latter upper-bounds the ordinary path's failed coefficient. From [4047](../cubic-dissociation-range-4047/theorem.md), counting one-vertex extensions gives
\[
  (j+1) D_{j+1}/D_j\ge n-5j/2-\mathbb E J,
\]
where \(J\) is the matching-size statistic at size \(j\). Its switch comparison and Jacobi real-rootedness arguments apply for every \(j\le n/4\): the weight denominators are positive and the parameter \(c=(n-4j)/2+2\ge2\). Thus \(\mathbb E J\le\mu\le j/2\) for the comparison law and \(\mathrm{Var}\le\mu\); its exact recurrence gives \(2(n+2j-5)\mu-8\mu^2\le3j(j-1)\). The polynomial on the left increases on \([0,j/2]\) whenever \(n-2j-5>0\), which holds for the nontrivial uses \(j\ge2,\ j<n/4\). For \(j=0,1\) use \(\mathbb E J=0\). For \(j\le\lfloor n/5\rfloor\), 4047 gives a lower growth bound at least \((n-2j)^2/(n-j)\) after multiplying by \(j+1\); this dominates the rooted path's \((n-2j)(n-2j-1)/(n-j)\).

For \(n<300\), finite integer bisection in units of \(10^{-6}\) bounds \(\mu\) above by the first gridpoint where the quadratic reaches \(3j(j-1)\) in \([0,j/2]\), or by the first gridpoint above \(j/2\) if that search fails. The exact rational growth lower bound divided by the exact rooted path growth is then multiplied into a cumulative score, flooring each step in units of \(10^{-20}\). The included checker verifies that the score is at least one in the 994 ranks above the inherited band. Cubic orders are even; the empty case is immediate.

**An all-order cumulative certificate.** Put \(B=4000,N=300,G=10^9\), and let bin \(i\) mean \(a/B\le j/n<b/B\) with \(a=i,b=i+1\) and \(0\le i<B/4\). For \(n\ge N\) we have \(\mu/n\le q/G\) whenever
\[
  2(1+2a/B-5/N)(q/G)-8(q/G)^2\ \ge\ 3(b/B)^2 .
\]
The substituted left polynomial is no larger than the actual normalized one and the right side is no smaller. If \(q/G\ge j/(2n)\) the bound is trivial; otherwise monotonicity applies. The checker finds an adequate \(q\in[1,G/4]\) for every bin. Because \((1-2r)^2/(1-r)\) decreases for \(0\le r\le1/4\), the actual growth relative to the rooted path is bounded below by
\[
X_i=\frac{(1-5b/(2B)-q/G)(1-a/B)}{(1-2a/B)^2}>0.
\]
Positive growth also proves inductively that the \(D_j\) divisions are valid. Taylor's formula gives \(\log X\ge X-1-(X-1)^2/(2\min(X,1)^2)\). Let \(l_i\) be the floor of \(G\) times that lower bound. For early bins \(i<B/5\) put \(f_i=\max(l_i,0)\) using the prior nonnegative growth; for later bins put \(f_i=\min(l_i,0)\). For every target rank above the inherited band and at most \(\lfloor n/4\rfloor\), its cumulative log ratio is at least the sum of \(f_i/G\) over all sample indices \(j\ge0\) with \(j/n<1/4\): all early contributions have been included and any appended later ones are nonpositive.

The count of sampling indices in bin \(i\) is \(\lceil n(i+1)/B\rceil-\lceil ni/B\rceil\). Let \(V=|f_0|+\sum_{i=1}^{B/4-1}|f_i-f_{i-1}|\) and \(L=B/4-1\). The integer-unit sum is at least
\[
        (n/B)\sum_i f_i-(V-f_L).
\]
Indeed summation by parts in \(\delta_i=\lceil ni/B\rceil-ni/B\in[0,1)\) bounds the discrepancy \(f_L\delta_{L+1}-f_0\delta_0-\sum_{i=1}^L(f_i-f_{i-1})\delta_i\) below by \(f_L-V\). The 1000-bin [integer checker](check.cjs) verifies \(\sum_i f_i=7887306729>0\) and \(N\sum_i f_i>B(V-f_L)\), proving the comparison for all \(n\ge N\).

**Upper ranks with a small separation.** For a one- or two-edge cut in a connected simple cubic graph, the smaller shore of order \(m\le n/2\) satisfies the local peeling hypotheses of [4119](../cubic-cyclic-small-cuts-4119/theorem.md): the cut size \(q\in\{1,2\}\) is below the girth and \(m\ge q\). Its two max-cut orientations make a fort of size at most \(\lfloor(m+q)/2\rfloor\le\lfloor n/4\rfloor+1\), independent of any global girth-five assumption. If the cubic graph is disconnected, use the smaller color class of a max cut in a smallest component, a fort of size at most \(\lfloor n/4\rfloor\). At every rank \(k\ge\lfloor n/4\rfloor+1\), the seeds avoiding such a fort give at least \(\binom{n-k}{k}\) failures, with or without actor suppression. The fort argument is for the cubic graph itself, not a supergraph.

**Context and verification.** [Boyer et al.](https://arxiv.org/abs/1801.08910), [German](https://arxiv.org/abs/2605.10836), and [Menon–Singh](https://doi.org/10.1016/j.disc.2025.114516) provide the prior problem and related reductions. This strengthens the earlier repo fifth-of-order dissociation band and the girth-five cut result using the inherited switch and fort lemmas, not a claim that the general Boyer conjecture or the 3-edge-connected cubic case is settled. The inequalities and exact profile certificates were independently reconstructed and replayed internally.
