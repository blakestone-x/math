# A fixed-generation cutoff for the Poisson branching walk

The [critical-window proof](critical-window.md) uses Chen, Madaule and Mallein (CMM), [arXiv:1507.04506v2](https://arxiv.org/abs/1507.04506v2), Proposition 4.1, equation (4.2). Their framework explicitly allows infinitely many children [on p. 2, immediately after (1.1)](https://arxiv.org/pdf/1507.04506v2#page=2). Applying the proposition as stated requires no extra finite-offspring assumption. This note checks a detail of its proof for the particular walk and trajectory tests we use.

In the [proof on p. 34](https://arxiv.org/pdf/1507.04506v2#page=34), see the line beginning “Moreover, one sees” in the paragraph immediately below the bound on $\chi_n$, following (4.3). It asserts that the probability of some generation-$\ell$ prefix reaching $\log n$ tends to zero for fixed $\ell$. Here that probability is one for every $\ell\ge1$, since the first generation is unbounded above. What the displayed bound on $\chi_n$ needs is that the **weighted contribution** of those prefixes tends to zero. We prove this directly, keeping the same cutoff. All page references concern the linked preprint.

## The estimate

Set $N=n+\ell$ for fixed $\ell\ge1$. Each particle has independent Poisson offspring displacements with intensity $dy/\mathrm e$ on $[-1,\infty)$. Write $V(v_k)$ for the position of the ancestor at generation $k$ of particle $v$, with $V(v_0)=0$. For fixed $\beta>1$ define
$$
 Z_N(A)=N^{3\beta/2}\sum_{|v|=N} e^{-\beta V(v)}\mathbf1_A(v).
$$
Then, for some finite $K=K(\ell,\beta)$,
$$
 Z_N\left(\max_{k\le\ell} V(v_k)\ge\log n\right)
       \xrightarrow{\mathsf P}0,
 \qquad Z_N(\mathrm{all})=O_{\mathsf P}((\log N)^K).
 \tag{1}
$$
The second bound is deliberately crude. We give an elementary proof without assuming any limit theorem for the branching walk.

Let $S$ be a walk from zero with steps distributed as a rate-one exponential minus one. Since $e^{-y}dy/\mathrm e$ on $[-1,\infty)$ is its increment law, iteration of the Poisson mean formula gives
$$
 \mathbb E\sum_{|v|=r} e^{-V(v)} f((V(v_k))_{k\le r})
       =\mathbb E f((S_k)_{k\le r})
$$
for nonnegative measurable $f$. Applying this identity at each first crossing below $-h$ and summing over generations bounds the probability of any such crossing in the tree by $e^{-h}$.

We need two elementary estimates. For $r\ge1$ the density of $S_r$ is bounded by $C/\sqrt r$ by the gamma density and Stirling's formula. For either $Y=S$ or $Y=-S$ and $b\ge0$,
$$
 \Pr(\max_{k\le r}Y_k\le b)\le C(1+b)/\sqrt r .
$$
Indeed, stop on leaving $[-a,b]$ with $a=\sqrt r$. Conditional on the pre-exit position and exit side, the overshoot is bounded by one or is a rate-one exponential by memorylessness. For the exit time $\tau$, stop the martingale $(a+Y_k)(b-Y_k)+k$ at $\tau\wedge r$. The product is nonnegative inside and its expected negative part at exit is at most $a+b+2$. Thus $\mathbb E(\tau\wedge r)\le ab+a+b+2$. The probability of a lower exit by $r$ is at most $(b+1)/(a+b+1)$ by stopping $Y$ at the same time. Adding $\Pr(\tau>r)$ proves the estimate.

For $x\ge-h$, let $D_x$ be the event that the walk stays above or at $-h$ through $N$ and ends in $[x,x+1)$. Split the increments into three independent groups of nearly equal lengths. The first group must stay above $-h$. The reversed partial sums of the last group must stay below $x+1+h$. Given both outer groups the middle sum is restricted to an interval of length one. Consequently
$$
 \Pr(D_x)\le C(1+h)(2+x+h)N^{-3/2}.
$$
If $A=\{\max_{k\le\ell}S_k\ge\log n\}$, replace the first-group bound by $\Pr(A)\le C_\ell(1+\log n)^\ell/n$ from the gamma tails. This gives
$$
 \Pr(D_x\cap A)\le C_\ell(1+\log N)^\ell(2+x+h)N^{-2}.
$$

Take $h=\log\log N$ and $d=\tfrac32\log N-3h$. Except with probability tending to zero, the whole tree stays above $-h$ and every position at generation $N$ is at least $d$. Indeed the expected number of particles staying above $-h$ and ending below $d$ is bounded, by the walk identity and summing unit intervals from $-h$ up to $d$, by
$$
 C e^d(1+h)(3+d+h)N^{-3/2}=o(1).
$$
On this good event only intervals $x=d+i$, $i=0,1,\ldots$, contribute. For each interval the expected contribution restricted to the good event is at most
$$
 N^{3\beta/2} e^{-(\beta-1)x}\Pr(D_x)
$$
or the same expression with $D_x\cap A$ for discarded paths. Summing the geometric tails gives at most a power of $\log N$ in the first case and $N^{-1/2}$ times a power of $\log N$ in the second. Markov's inequality proves (1).

## Returning to the comparison in CMM

The second term in the bound on $\chi_n$ is exactly the discarded mass in (1) multiplied by $(n/N)^{3\beta/2}$. For our tests we can also verify the rest of that comparison directly. Let $F$ be a bounded Lipschitz function of the trajectory supremum, constant for sufficiently large arguments. We take $F$ nonnegative. This includes the continuous ramps used to approximate the barrier and the constant test. The full maximum divided by $\sqrt N$ and the maximum from generation $\ell$ onward, recentered at $V(v_\ell)$ and divided by $\sqrt n$, give test values differing by $O_{F,\ell}(\log n/\sqrt n)$ on every retained path. Indeed all prefix positions lie in $[-\ell,\log n]$. Removing the prefix and recentering changes the unscaled maximum by at most $2(\ell+\log n)$, and the two scale factors differ relatively by $O_\ell(1/n)$. For maxima beyond a fixed sufficiently large multiple of $\sqrt n$ the test values coincide.

Thus the contribution from retained paths to the comparison error is at most $O_{F,\ell,\beta}(\log n/\sqrt n) Z_N(\mathrm{all})$, including the normalization change. This tends to zero in probability by (1). The discarded paths contribute at most a constant times their vanishing mass. This verifies $\chi_n\to0$ in probability for the needed tests, with $n\to\infty$ before $\ell\to\infty$ as in CMM.

## Recovering the needed transform

For completeness one can now start at [CMM Proposition 3.1, equation (3.2), p. 20](https://arxiv.org/pdf/1507.04506v2#page=20), without using their Proposition 4.1. Write $Z_N[F]$ for the sum defining $Z_N$ with the indicator replaced by $F$ evaluated on the full trajectory scaled by $\sqrt N$. The preceding comparison allows its replacement, up to $o_{\mathsf P}(1)$ for fixed $\ell$, by
$$
 \sum_{u\in U_{n,\ell}} e^{-\beta V(u)} Z_n^{(u)}[F],
 \qquad
 U_{n,\ell}=\{u\in\mathcal T_\ell\mid \max_{k\le\ell}V(u_k)<\log n\}.
$$
Here $\mathcal T_\ell$ is generation $\ell$. The retained set is finite almost surely by summability of $e^{-V(u)}$. Conditional on the tree through generation $\ell$, the subtree sums are independent copies of $Z_n[F]$. Thus the conditional Laplace transform at argument one is a product of terms $\Psi_n(V(u))$, where $\Psi_n(x)=\mathbb E\exp(-e^{-\beta x}Z_n[F])$.

Let $q=C_\beta\mathbb E[F(\mathcal E)^{1/\beta}]$ for the standard excursion $\mathcal E$. By (3.2), for any $\delta>0$ and sufficiently large $A$ and $n$,
$$
 |{-\log\Psi_n(x)}-qxe^{-x}|\le\delta xe^{-x}
 \qquad (A\le x\le\log n).
$$
Indeed this first holds for $1-\Psi_n$ with tolerance $\delta/2$, since $\log n\le\tfrac32\log n-A$ eventually. Increasing $A$ absorbs the quadratic log error.

On $\{\min_{|u|=\ell}V(u)\ge A\}$ the product therefore lies between $\exp[-(q+\delta)D_{n,\ell}]$ and $\exp[-(q-\delta)_+D_{n,\ell}]$, where $D_{n,\ell}=\sum_{u\in U_{n,\ell}}V(u)e^{-V(u)}$. On that event $D_{n,\ell}$ increases to the derivative martingale $D_\ell$ as $n\to\infty$. The event has probability tending to one as $\ell\to\infty$ by the terminal estimate above applied at generation $\ell$. Using the usual derivative martingale convergence $D_\ell\to D_\infty$ from [CMM, p. 2](https://arxiv.org/pdf/1507.04506v2#page=2), take expectations and pass successively to $n\to\infty$, $\ell\to\infty$ and $\delta\downarrow0$. All transforms are bounded by one, and convergence in probability of the comparison error suffices. This gives
$$
 \lim_{N\to\infty}\mathbb E e^{-Z_N[F]}=\mathbb E e^{-qD_\infty},
$$
the precise transform needed for the barrier approximation. The cutoff estimate (1) is elementary. This final deduction still relies on CMM's trajectory estimate (3.2) and derivative martingale convergence.

## Tests involving interior times

For the [layer calculation](layer.md) it suffices to extend the comparison to every bounded nonnegative Lipschitz test in a Skorokhod metric dominated by uniform distance. On the good event above the expected weighted mass of trajectories with a jump larger than $6\log N$ before scaling is at most
$$
 N^{3\beta/2} e^{-(\beta-1)d}
       \Pr(\max_{1\le i\le N}|S_i-S_{i-1}|>6\log N)=o(1).
$$
Indeed the prefactor is $N^{3/2}$ times a power of $\log N$ and the probability is $O(N^{-5})$. On the remaining paths the full and recentered indices at each time differ by at most $\ell+1$. Positions are bounded by $6N\log N$ in absolute value, so even the change of scale costs only $O_\ell(\log N/\sqrt N)$ in uniform distance. The previous argument now gives the transform for these tests.

For a Borel trajectory set whose boundary has zero excursion probability, approximate its indicator from below and above by clipped multiples of distance to the complement and one minus clipped distance to the set, respectively. This covers tests combining a supremum cutoff and a coordinate cutoff at $u\in(0,1)$. Both are continuous at continuous paths. The excursion has a density at each such time by the killed-kernel representation. Bounded linear combinations with nonnegative coefficients work by the same sandwich. This argument avoids assuming that evaluation at an interior time is continuous at every path with jumps.
