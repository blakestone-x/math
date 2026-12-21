# The next correction can detect sibling dependence

## An exact identity at every generation

Fix any jump distribution. In model I each parent has two children with independent jumps. In model S each parent draws just one jump and gives it to both children. The two laws have identical mean offspring measures, hence identical functions $\psi$. Use fresh randomness across parents and generations. If model I starts with $N$ particles and model S starts with two copies of each, the entire selected position process in S at capacity $2N$ can be coupled to equal two copies of I at capacity $N$. In particular
$$
                            v^{\rm S}_{2N}=v^{\rm I}_{N}.
$$

Indeed, group S parents into pairs at equal positions. Give the two parents the independent jumps of the two children of the corresponding I parent. Each displacement occurs twice. Selection of the highest $2N$ positions keeps exactly two copies of the highest $N$ positions as a multiset, even in a tie. Pair again. This induction only concerns positions. It makes no identification of family trees.

For positive deficits put
$$
 A_N^i=\sqrt{D/(v-v_N^i)}-\log N-3\log\log N .
$$
It follows exactly that
$$
 A_{2N}^{\rm S}-A_N^{\rm I}
       =-\log 2-3\log\left(1+\frac{\log 2}{\log N}\right).
$$
A single constant depending only on $\psi$ cannot give an $o(1)$ width residual after subtraction for both laws. This conclusion does not require our upper or lower bound. If the limits exist under the proposed expansion, they differ by $\log 2$.

## A speed difference without assuming a limiting constant

Here is a consequence of the two-sided bound in this draft for a bounded law meeting its hypotheses. Let $F_k=v^{\rm I}_{2^k}$, $l_k=k\log 2$, and $\Delta_k=v^{\rm I}_{2^k}-v^{\rm S}_{2^k}=F_k-F_{k-1}$. Then
$$
 \frac{1}{m}\sum_{k=r+1}^{r+m}l_k^3\Delta_k
          =2D\log 2+O\left(\frac1m+\frac{\log r}{r}\right)
$$
uniformly for integers $m\ge1$ and large $r$. In particular the gap cannot be $o((\log N)^{-3})$ on the whole dyadic sequence.

To see this write $F_k=f(l_k)+E_k$ with $f(l)=v-D/(l+3\log l)^2$ and $|E_k|\le C l_k^{-3}$. The mean value theorem gives the displayed leading term per difference of $f$ with error $O(\log k/k)$. For the errors, summation by parts gives endpoint terms bounded by a constant and an interior sum bounded by $C\sum_{k=r+1}^{r+m-1}1/k\le Cm/r$. Divide by $m$. The same averaging conclusion with an $o(1)$ error for $m=r$ needs only the leading deficit $D/l_k^2+o(l_k^{-2})$, by the same summation. Pointwise convergence of $l_k^3\Delta_k$ is a separate question.

## Exact and simulated checks

For jumps equal to one with probability $1/4$ and otherwise zero, $\psi(t)=\log((3+e^t)/2)$. The critical tilt is about 2.553245, $v$ about 0.8107104 and $D$ about 1.933547. [The diagnostic](particle_check.py) enumerates all reachable states of level counts relative to the leader and solves the stationary equations in fractions at capacities 2, 4 and 8. With zero or one jumps the descendants of the leader can fill the population after $\lceil\log_2 N\rceil$ steps, bounding the spread by that many levels. The expected leader increment under stationarity equals the speed by the common speed law and bounded convergence. At $N=2$ the exact speeds are $1253/2144$ and $7/16$ for I and S. The paired identities hold exactly at $N=2,4$ against doubled capacities.

The simulation samples binomial level counts without storing individual particles. It uses 20 runs per setting, discards 3,000 generations and averages 24,000 more. In all twelve larger settings the shifted formula was closer than the leading one and overshot the measured speed. The two laws are related by the exact coupling above, so this is a test on one family of models. At $N=2^{38}$ the measurements were $0.8089542$ and $0.8088625$, with between-run standard errors $0.0000186$ and $0.0000240$. The leading prediction was $0.8079234$ and the shifted prediction $0.8092310$. Even the smaller discrepancy exceeds 14 standard errors. These errors exclude equilibration bias and asymptotic truncation. The experiments cannot identify the coefficient 3 or certify the remainder.

![Comparison of leading, shifted and observed speed deficits](speed.png)
