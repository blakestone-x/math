# Stone conjectures I–X

These names index our own research questions. [Foss et al., Conjecture 5.16](https://doi.org/10.1214/24-PS28) is a published question by other authors. It keeps its original attribution and numbering. See [the original statements I–VIII](../v5/CONJECTURES.md) for quantifiers and tests.

| Question | Status in release 6 |
|---|---|
| I · Minimum waiting | Open. Earlier bounds cover some sizes, dimensions and tails. |
| II · Extremes under unreliable links | Open. The [audit of speed corrections](speed-review.md) does not give the full finite-dimensional comparison. |
| III · Sample scale for free starts | [Candidate proof](stone-iii.md), including a proposed boundary coefficient in fixed dimension. |
| IV · Quantitative cone recovery | Open. Rigidity at zero error does not give a rate. |
| V · Two batches at arbitrary length | [Candidate proof](two-batches.md) of strict decrease at every step. |
| VI · Weak noise at arbitrary length | Open. The [additional obstruction](overlap.md) does not yield the limiting constant. |
| VII · Depth missed by isolated pairs | [Candidate sharp result](memory.md) with $n-2$ batches, and [an exact generalization](exact.md). |
| VIII · Missing clock readings | Open. [A proposed upper bound](geometry-review.md) of $11.2N+19323$ still leaves a gap above $7N-28$ for squared times. |
| IX · Slow departure from the critical window | New open target below. |
| X · Shape of the worst placement | New open target below. |

## IX. Slow departure from the critical window

With $T=np\to\infty$, $p\to0$, $L=\log(1/p)$, $R_n$ in edges from vertex one, put $c_n=T/L^2$. We conjecture that whenever $c_n\to\infty$,
$$
 \frac{\mathrm eT-\tfrac32\log(\mathrm eT)-R_n}{\mathrm e c_n}
                          \longrightarrow \frac{\pi^2}{2}
                       \quad\text{in probability}.
$$
The centering term matters when $c_n$ is smaller than $\log L$. The proposed long-regime result implies this for $c_n/(\log L)^3\to\infty$. The small-barrier expansion of the excursion law suggests the same coefficient after taking the fixed-$c$ limit and then sending $c$ to infinity. Neither argument controls all diagonal sequences. The first test is $c_n$ on the order of $\log L$. A different leading correction on this or any diverging scale refutes IX.

## X. Shape of the worst placement

Fix $0<a<b<\infty$ and $\lambda>0$. For [the placement functional](placement.md) we conjecture that the support of the minimizing measure is a single interval $[u,1-u]$ with $0<u<1/2$. This is stronger than symmetry and absence of atoms. It concerns the Brownian functional even if the graph interpretation fails.

The first variation requires the weighted exceedance probability $K_\mu(t)$ to be maximal on the support. To refute X it would suffice to certify a minimizer with a gap between two support components, for example by a global first-variation bound and a strict inequality on the gap. A plot of a discretized optimizer is insufficient. Neither proposed conjecture is needed for the results in this release.
