# A simultaneous sample, dimension and bond limit

**Candidate corollary of the path constructions.** Let $H_n$ be the longest path length in vertices of $n$ independent uniform sites in a cone interval, with each strict forward edge retained independently with probability $p\in(0,1]$. Use the normalized cone, endpoint and cap factor $U=\mathrm e\,a^{1/D}$ of weaklimit.md. Define
$$
 L=\log(1/p),\qquad J=L+\tfrac12 D\log D,\qquad
 t=U(np)^{1/D},\qquad \kappa=\pi^2/2 .
$$
Allow the cone, endpoint, dimension $D\ge1$ and bond probability to vary with $n$. If $J\to\infty$ and
$$
                    t/J^6\longrightarrow\infty ,
$$
then
$$
 \boxed{\quad J^2(1-H_n/t)\longrightarrow\kappa
                 \quad\text{in probability and in }L^1.\quad}       \tag{1}
$$
In the range $L\ge D^6$ the weaker condition $t/J^{23/5}\to\infty$ suffices. In particular (1) holds for every fixed $D$ with $p=n^{-\alpha}$ for fixed $0<\alpha<1$. Equivalently for the probability limit one can use $J^2\log(t/H_n)$. For the expected length, $J^2\log(t/\mathbb E H_n)\to\kappa$.

The proof needs the **finite constructions** of weaklimit.md for $L\ge D^6$ and crossover.md with speedlimit.md otherwise. Merely inserting a varying $p$ or $D$ in the iterated limits of those papers would leave a gap. The powers above are sufficient conditions. No sharp transition in sample size is asserted, and the result does not cover $p=1/n$ at fixed dimension.

## Upper tail

Use Poisson intensity $\lambda_0/p$ on $(0,tv)$, where $\lambda_0=U^{-D}$. The count has mean $n$. For any fixed $0<\delta<\kappa$ the reachable-endpoint estimates in the respective papers give a block length $m\asymp J^2/D$, discount $\beta\sim D$ and endpoint integral $M_m$ satisfying
$$
              -\log M_m\ge(\kappa-\delta/4)\beta m/J^2 .
$$
Indeed take the strip and reflected Brownian parameters to approach $\kappa$, then the Brownian horizon sufficiently large and fixed, then $J$ sufficiently large. In the weaklimit.md range $J/L\to1$. The rooted endpoint estimate becomes, for any integer $h\ge m$ and $r=\lfloor h/m\rfloor$,
$$
 \Pr_{\rm Pois}\{H\ge h\}
       \le \exp\{L+\beta(t-rm)+r\log M_m\}.
$$
The term $L$ pays for an extra independent edge from the inserted root to the first vertex of a chosen path. Put $h_0=\lceil t(1-(\kappa-\delta)/J^2)\rceil$. For $h\ge h_0$ the logarithm on the right is at most
$$
                 -c_\delta Dt/J^2-\beta(h-h_0)
$$
for sufficiently large $J$, since $L+O(\beta m)=O(J^2)=o(Dt/J^2)$. Thus the upper tail is summable with a negligible contribution even after multiplication by $J^2$.

All Poisson upper and lower tail bounds in this paper transfer to a fixed sample of $n$ at a factor at most three for large $n$. Indeed scaling the interval preserves the order. Conditioning the Poisson count to be at least $n$ for an increasing event, or at most $n$ for a decreasing event, gives each comparison by monotonicity using common marks. Both count events have probability tending to $1/2$.

## Lower tail

Choose fixed parameters in the confined-path construction so the increased intensity $\lambda_0 e^\tau/p$ satisfies
$$
             0\le\tau/D\le(\kappa+\delta/4)/J^2 .
$$
Take the observation interval $(0,sv)$ with $s=t e^{-\tau/D}$ to preserve mean count $n$. Start the exploration with an auxiliary inserted root at zero, never included in the final path. All bonds involving it can be removed after the path is selected. The first actual vertex then starts a valid path.

Use the independent slabs in the companion proofs. Let $S$ denote their deterministic level width and $k$ the number of guaranteed vertices on success, excluding any extra vertices used for initial amplification. The constructions give
$$
 \frac{S-k}{k}=o(J^{-2}),\qquad
 k\asymp
 \begin{cases}
  J^{13/5}/D & (L\ge D^6),\\
  J^2(\log D)^2/D &(L<D^6).
 \end{cases}                                                     \tag{2}
$$
Failures have probability smaller than every inverse power of $J$. In the second range this follows because $J$ is polynomially bounded in $D$. All positions can be explored in unbounded slabs first. An endpoint inside the desired interval guarantees that the selected path is contained there.

### Fluctuations within a slab

Here are details allowing a shorter sample than a bound based solely on the full slab diameter. Each slab displacement $X$ satisfies $0\preceq X\preceq DSv$. Its law is within $o(J^{-A})$ in total variation, for every fixed $A$, of the law obtained by weighting by the path count $Z/\mathbb E Z$. In the range using amplification, first condition on reaching the target number of eligible sites, whose failure probability satisfies the same bound. The claim then follows from Cauchy–Schwarz and the relative variance bounds in the companion proofs.

In this weighted law, selecting a counted path uniformly gives the normalized first moment law of its increments. Given their levels $s_i$, the increments are independent with means $s_i v$ because the restrictions and exponential weight depend only on the levels. All other parts of the displacement, including any amplification distance and the endpoint adjustment, are parallel to $v$, and the total level is exactly $S$. We have
$$
         \max_i s_i\le 1+W,\qquad D(1+W)=O(J)
$$
by confinement. Moreover we may condition this law on $\sum_i s_i^2\le C k$ for an absolute $C$, at additional total variation cost smaller than every inverse power of $J$.

To see this, before confinement the independent levels have gamma law of shape and rate $D$. For $z=1/4$ the quantities $\mathbb E e^{zs_i}$ and $\mathbb E[s_i^2e^{zs_i}]$ are bounded absolutely by the gamma formula. By the union bound, a level exceeds $\sqrt{k}$ with probability at most $C_1 k e^{-z\sqrt{k}}$ over the whole path. For the truncated exponential moment,
$$
 \mathbb E[e^{z s_i^2/\sqrt{k}}\mathbf1_{\{s_i\le\sqrt{k}\}}]
 \le 1+C_2/\sqrt{k},
$$
by $e^x-1\le xe^x$. Markov's inequality gives probability $O(e^{-c\sqrt{k}})$ for violating the squared-level bound if $C$ is large enough. The weighted law costs at most a factor $\mathrm e/P$, where $P$ is the confinement probability, since the final centered level times $D$ lies in $[0,1]$. In the first range $-\log P=O(L^{3/5})$, in the second it is $O((\log D)^2)$. Both are $o(\sqrt{k})$ by (2) and the dimension ranges.

### Directional concentration and the endpoint

Set $a_0=\delta/(16J^2)$ and take $b=\lfloor s(1-4a_0)/S\rfloor$ slabs. Couple each actual displacement to an independent copy of the conditioned weighted law just described, with mismatch probability $o(J^{-A})$ for all fixed $A$. This uses the common part of the two probability measures, independently per slab. By Markov's inequality the fraction of mismatches plus the fraction of failures is at most $J^{-5}$ except with probability $o(J^{-A})$ for every fixed $A$. This argument permits arbitrarily many slabs. Each mismatch changes the displacement by at most $DS$ in the norm
$$
            \|x\|_v=\sup_{f\in K^*,\,f(v)=1}|f(x)|.
$$

For the coupled weighted displacements condition on all levels. For every such $f$, each random increment has functional value in $[0,Ds_i]$ with mean $s_i$, hence variance at most $Ds_i^2$. The sum over all slabs has conditional mean $bS$ including the deterministic adjustments, variance at most $C D b k$, and individual centered summands bounded by $O(J)$. Bernstein's inequality shows that the probability of deviation exceeding $a_0 bS/2$ is at most
$$
                  2\exp\{-c_\delta t/(D J^4)\}.
$$
The normalized positive functionals admit a $1/2$-net in the dual norm of size at most $5^D$, by packing disjoint balls of radius $1/4$ in the ball of radius $5/4$. The net estimates $\|\cdot\|_v$ within a factor two. Both sample conditions give
$$
             t/(D J^4)\gg D+\log J
$$
with ratio tending to infinity, using $D\le L^{1/6}$ in the first range and $D=O(J)$ in the second. Therefore the probability that the sum deviates from $bSv$ in norm by more than $a_0 bS$ is smaller than every inverse power of $J$. The mismatch displacement contributes $o(a_0 bS)$ as well.

Consequently the final actual reference lies strictly below $sv$ except with probability $o(J^{-A})$ for every fixed $A$. The selected path then has, on the same high probability event, at least
$$
 (1-J^{-5})bk
 \ \ge\ t(1-(\kappa+\delta)/J^2)
$$
vertices for sufficiently large $J$, since $S/t=o(J^{-2})$ by (2). This proves the lower tail. The lower deviation of $H_n/t$ from one is bounded by one, so its exceptional contribution after multiplying by $J^2$ vanishes. The summable upper tail controls the opposite deviation. Letting $\delta$ decrease to zero proves (1).
