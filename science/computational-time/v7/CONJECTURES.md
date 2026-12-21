# Stone conjectures through XII

These numbers label the project's own questions. We keep the [first eight statements](../v5/CONJECTURES.md) and [release 6 register through X](../v6/CONJECTURES.md) intact. The named predictions by Brunet, Derrida, Mueller and Munier, by Mallein and Ramassamy, and by Foss and coauthors retain their original attribution. Internal proof attempts need independent review.

## Changes since release 6

| Question | Current status |
|---|---|
| I, II, IV, VIII | Open. No change of status. |
| III, V, VII | Prior candidate results. No promotion to verified theorem. |
| VI · Weak noise | [Improved lower bound](quantum.md). Neither a matching upper bound nor existence of the limit is proved. |
| IX · Slow departure from the critical window | [Candidate proof](graph.md) for every sequence with $np/\log^2(1/p)\to\infty$, including convergence in mean absolute error. |
| X · Shape of the worst placement | [Candidate proof](support.md) for sufficiently small positive mass at fixed barriers. Arbitrary mass remains open. |

## XI. A limiting width for independent binary jumps

Use two independent children per parent with displacement 1 with probability $1/4$ and zero otherwise. Use the speed and constants of [the particle problem](particles.md). We conjecture that
$$
 A_N=\sqrt{D/(v-v_N)}-\log N-3\log\log N
$$
converges to a finite real number as $N\to\infty$ through the integers.

The candidate velocity proof bounds this sequence. It does not establish convergence. A persistent oscillation tied to the lattice could defeat XI. Two subsequences with separated limiting intervals would suffice. The [replication identity](replicas.md) rules out the stronger claim of one common constant for all sibling laws with the same mean measure. If XI holds, on even capacities the common-jump model has a limit smaller by $\log 2$, and the dyadic speed gaps rescaled by $(\log N)^3$ converge to $2D\log 2$. The averaged version has a separate argument.

## XII. A limiting width for the ordered graph

Let $C(p)$ be the free longest-path speed at fixed $p$. With $L=\log(1/p)$ and $\kappa=\pi^2/2$, we conjecture the existence of a finite real limit of
$$
 B(p)=\sqrt{\frac{\kappa}{1-C(p)/(\mathrm e p)}}-L-3\log L
              \qquad (p\downarrow0).
$$
This is equivalent to a constant coefficient after the logarithm at order $L^{-3}$ in the normalized speed. The [proposed graph estimate](graph.md) bounds $B(p)$ only. The inequality comparing geometric and uniform rank laws does not transfer such a constant. An informative first target is a bound on the variation of $B$ over each interval $e^{-2u}\le p\le e^{-u}$ that is summable along $u=2^k$. Adjacent intervals touch, so such a bound would imply convergence by the Cauchy criterion. No equality between the limits in XI and XII is proposed.
