# Velocity for Brownian branching with imperfect selection

**Candidate theorem.** Take $N$ independent standard Brownian particles. At Poisson rate $N$, copy a uniformly chosen particle to replace the particle of rank $J$, using ranks **from the right before the event**. Parent and victim are independent and can coincide. Use fresh random choices with fixed rank law $q_j$ and independent subsequent motions. For constants $c,\delta,C>0$ independent of $N$, assume
$$
 F(k)=\sum_{j=1}^k q_j\le k/N-c(k/N)(1-k/N),\qquad
 N q_j\le C j/N\quad(j\le\delta N).                              \tag{1}
$$
The first condition is for every $k$. The second is only near the leading edge. Let $L=\log N$, $W=L+3\log L$. Starting at zero, the common limiting velocity at fixed $N$ satisfies
$$
          v_N=\sqrt2-\frac{\pi^2}{\sqrt2\,W^2}+O(L^{-3}).          \tag{2}
$$
The same holds from any fixed finite initial configuration by monotone comparison. This includes always replacing the leftmost particle (standard $N$-BBM) and replacing the worse of $d\ge2$ independent uniform samples with replacement, for any fixed $d$. In the latter case $F(k)=(k/N)^d$ and even the leader can be killed.

[Maillard, Theorem 1.1 and the discussion on page 5](https://arxiv.org/pdf/1304.0562#page=5) proves a fluctuation limit in the standard model at times of order $\log^3 N$, with specific initial conditions and the predicted centering in different units. He explicitly distinguishes this from the limiting velocity at fixed $N$. [Mercer, Appendix](https://arxiv.org/pdf/2412.04527#page=32) studies the leading speed deficit for $N$-BBM. [Mercer, Theorem 2](https://arxiv.org/pdf/2605.04860#page=5) treats a rank law with a protected leading fraction. Our proposed third-order estimate uses (1), which allows positive replacement probability at every rank and requires a cumulative bias throughout. We do not claim inclusion of all rank laws covered by that theorem. The coefficient is the [Brunet–Derrida–Mueller–Munier prediction](https://arxiv.org/abs/cond-mat/0512021). The following argument is continuous in time and independent of the discrete speed estimates.

## 1. A speed law and a bound on the spread

Sorted configurations can be coupled monotonically. Pair by rank, use identical Brownian increments for corresponding particles until the next event, sort again and use the same two ranks. These maps commute with translation. Restart this construction also at integer times. From an all-zero start the maximum is subadditive over intervals of integers in the independent driving arrays. Over duration $h$, every path in the process is a path of a free binary BBM from one of the original $N$ particles, by removing the victim at each split. The maximum absolute excursion from a path's own start during this interval has tail bounded by
$$
                  \min(1,4Ne^h e^{-z^2/(2h)}).
$$
Indeed each path extends to time $h$ in the free tree, where the expected sum of any path test is $e^h$ times its single Brownian expectation per initial particle, by conditioning on the tree. Use reflection. The resulting $L^2$ norm is $O(h+L+1)$ and the estimate holds conditionally on the initial state. Kingman's theorem gives a deterministic speed of the maximum at integer times, almost surely and in mean.

To bound the spread, start a comparison population at the leader alone. Keep its sorted positions dominated by the top $k$ actual ranks when its size is $k$. At an event of source rank $I$ and victim rank $J$, duplicate comparison rank $I$ if $I\le k$ and remove the old comparison rank $J$ if $J\le k$. Pair motions and sort before each event as above. This preserves domination because every surviving comparison entry has a distinct dominating actual entry, including the new copy. Until extinction or reaching $N$, the size has birth and death rates
$$
 b_k=k(1-F(k)),\qquad d_k=(N-k)F(k).
$$
Thus $b_k-d_k\ge c k(1-k/N)$, $b_k\ge k(1-k/N)$ and $d_k/b_k\le(1+c)^{-1}$ (use $d_k\le k(1-k/N)$). The probability to reach $N$ from 1 is bounded below uniformly by biased gambler's ruin. Each visited state is left for good with probability bounded below at each departure, by taking an upward step and avoiding return. The expected duration to absorption is at most $C\sum_{k<N}1/[k(1-k/N)]\le C'(1+L)$.

Consequently for integer $h=\lceil C_0(1+L)\rceil$, with $C_0$ large, the comparison reaches $N$ by $h$ with probability at least $\eta>0$ uniformly in the initial configuration. Thereafter continue with the same replacement rule. Its paths from the original leader are again contained in a free BBM, since each comparison particle duplicates at rate one and killings only remove entries. Hence on success the actual spread at $h$ is at most the sum of two maximum excursions, one for each system. On failure it is at most the old spread plus twice the actual excursion. For the spread $D_t$ this gives
$$
  \|D_{t+h}\|_2\le\sqrt{1-\eta}\,\|D_t\|_2+C(1+L).
$$
Iteration and the same excursion bound for shorter durations give $\sup_t\|D_t\|_2=O(1+L)$ from the zero start. For fixed $N$, Borel–Cantelli on integer times and the unit excursion bound now give a common speed at all real times, also in mean.

## 2. A continuous record bound

Use the coordinate $x=\sqrt2(v_* t-P)$ at physical position $P$, with $v_*=\sqrt2\lambda$, $\lambda=\sqrt{1-\gamma}$. In a free binary BBM the expected count of paths starting at $x$ and ending at $y$ at time $t$ uses the path law of zero-drift Brownian motion with generator $\partial^2$ weighted by
$$
                        e^{\lambda(y-x)+\gamma t}.                \tag{3}
$$
This follows by the Brownian density tilt and the factor $e^t$. At first exit the same formula applies at the exit time for counting first exits along genealogies. Indeed count exits by a fixed time $H$ by summing over unrestricted descendants at $H$ with factor $e^{-(H-t)}$ for an exit at $t$. Each such exit then has conditional mean weight one. Apply the path identity and then increase $H$.

Take $w=W+B$, $u=w^{-3}$, $\gamma=\pi^2/(w+1)^2-A/w^3$ with $A,B$ large fixed. Start at coordinate zero relative to a particular current particle. Stop each retained lineage on reaching $-1$, and weight it by $e^{-ut}$ for the elapsed time. In the strip $(-1,w)$ the expected discounted free exit count through $-1$ from $y$ is
$$
 H(y)= e^{-\lambda(1+y)}
       \frac{\sin(k(w-y))}{\sin(k(w+1))},\qquad k=\sqrt{\gamma-u}.
$$
Indeed the weighted hitting probability after removing the spatial exponential solves $f''+k^2 f=0$ with endpoint values 1 and 0. Stopping is justified since $k^2<\pi^2/(w+1)^2$, the Dirichlet decay rate. Consequently $H(0)\to e^{-1}(1+2\pi^2/(A+1))$ and $H(w-1)\le C_A e^{-\lambda w}$. Choose $A$ so the first limit is strictly below one.

For a lineage hitting $w$ before its final exit count attempts as follows. Each visit to $w$ arms an attempt, completed at the next visit to $w-1$, after which a new visit to $w$ is required. Children inherit the state. At each completion count subsequent exits at $-1$ before a return to $w$. Every high lineage exiting at $-1$ is covered. Conditional on the history at completion the expected discounted contribution is at most $H(w-1)$ by dropping future selection.

In each unit interval the expected number of completions is at most $C N$, uniformly in all initial positions and states. Extend the at most $N$ particles to free trees for that interval. Each completion has at least one terminal descendant. On each terminal path allow one initial completion, then each additional completion requires an upward movement of one followed by a downward movement of one. After a completion the probability of the next upward passage within one time unit is bounded strictly below one, uniformly for bounded drift, by the Brownian maximum law. The strong Markov property gives a geometric bound. The path identity before tilting thus proves the claimed estimate. It applies also to descendants from a single record time by including all particles then alive.

The conditional expected sum of exit weights from a given particle is therefore at most
$$
              H(0)+C_A N w^3e^{-\lambda w}\le \rho<1
$$
by taking $B$ large. At each exit restart relative to its position. The expected sum of $e^{-ut}$ over successive $j$th record exits is at most $N\rho^j$ by conditioning at each exit and summing nonnegative terms. This does not require independence between record families. With $0<\beta<-\log\rho$, the sum over all records with weights $e^{\beta j-ut}$ has finite expectation. If a retained path reaches $x\le-z$, it has passed through $\lfloor z\rfloor$ records. The finite sum implies $v_N\le v_*+u/(\sqrt2\beta)$ by sending time to infinity. Expansion gives the upper half of (2).

## 3. A continuously killed forest

For the lower bound use $\gamma=\pi^2/w^2$ in (3). Kill at the walls of $(0,w)$. Let $K_t$ be the driftless killed kernel multiplied by $e^{\gamma t}$ and $a_t(x,dy)=e^{\lambda(y-x)}K_t(x,dy)$ the expected descendant kernel. Use $d(x)=1+\min(x,w-x)$, $f_t=(1+\min(t,w^2))^{-3/2}$ and horizon $T=4w^3$. Uniformly up to $T$,
$$
 \begin{aligned}
 K_t(x,(0,w))&\le C,\\
 K_t(x,y)&\le C d(x)d(y) f_t &&(t\ge1),\\
 K_t(x,y)&\le C w^{-3}d(x)d(y) &&(x\le w/4,\ y\ge w/2,\ t>0),\\
 K_t(1,[1,2])&\ge c w^{-3} &&(w^3/2\le t\le T).
 \end{aligned}                                                    \tag{4}
$$
For $t\ge w^2$ use the Dirichlet series with terms
$$
 \frac2w e^{-(j^2-1)\pi^2 t/w^2}\sin(j\pi x/w)\sin(j\pi y/w),\qquad j\ge1.
$$
Each sine costs at most $j\pi d/w$ at its argument and the first term dominates for the lower bound. For $t\le w^2$ the exponential prefactor is bounded. Use thirds of the interval, survival at the nearer wall from either end bounded by $C d/\sqrt t$ by reflection, and the unrestricted middle density $C/\sqrt t$. For the separated bound, stop forward at the first trisection point of $[x,y]$ and backward from $y$ at the second. Their hitting probabilities before the outside walls are at most $C d(x)/w$ and $C d(y)/w$ by gambler's ruin. Between them the free density over any remaining time $s$ is at most $C s^{-1/2}e^{-cw^2/s}\le C'/w$. This decomposition follows by the Markov property at the first hit, symmetry of the remaining killed kernel and the Markov property from the other end. These estimates prove (4).

Start a tree at coordinate 1. Count all hits of $[1,2]$ at a set $\mathcal J$ of integer times between $w^3/2$ and $T$. Their expected number is at least $c|\mathcal J|/w^3$. From any particle at $y$ at any intermediate time, expected remaining hits are bounded by $C g(y)$ with $g(y)=e^{-\lambda y}d(y)$. Indeed at most one target time is less than one time unit away and the remaining bounds sum since $\int_0^T f_t\,dt\le C$. The second moment from 1 is bounded by a constant. Equal or ancestral pairs cost a bounded multiple of the first moment. Ordered pairs splitting at a binary birth cost at most
$$
              C\int_0^T\int a_s(1,dx) g(x)^2\,ds\le C.
$$
The inequality follows by the total mass bound for $s<1$, then the density estimate and exponential integrability of $e^{-\lambda x}d(x)^3$. Thus the tree succeeds with probability at least $c(|\mathcal J|/w^3)^2$.

## 4. Charging losses from rank selection

Grow $M$ independent trees from 1 with the strip killing just described. The full forest includes all their particles. Keep a marked subforest of size at most $m=\lfloor\delta' N\rfloor$, where $0<\delta'<\min(\delta,1)$. Mark all seeds, assuming $M\le m$. Pair its particles in decreasing physical position with the corresponding actual ranks, starting with actual positions at least as large. Between events couple motions as in Section 1, removing marks on hitting the walls. At an actual event with $k$ marks just before it, a source $I\le k$ duplicates the corresponding marked particle. A victim $J\le k$ loses its old mark. When both ranks agree the new copy can remain marked. If the size exceeds $m$, remove the worst mark. Then domination still holds by the injection argument of Section 1.

In this construction each marked particle branches at rate one, since the uniform source assigns that rate to each rank, independently of the victim rank. Unmarked particles and their descendants evolve freely subject only to the walls. Sorting again at the instant of an event preserves the ordering comparison. The marginal full forest therefore has the required independent branching law. In particular, conditional on an event and the post-event forest, each lost child has the ordinary full continuation in expectation. This construction never conditions the full forest on a future selection event.

Charge each missing hit at the first loss on its ancestry by the bound $C g(y)$ above. For a marked particle ranked $j$ the loss rate from victim selection is at most $Cj/N$. The possible loss at a size overflow has total rate at most $m$ when $k=m$, and the removed coordinate is the worst of the old marks, possibly duplicated. For any $z\le y$ one has $g(y)\le Cg(z)$ since $d(y)\le d(z)+y-z$ and $\lambda\ge1/2$. Thus this overflow cost per unit time is at most $C\sum_{j=1}^m (j/N)g(y_j)$ by using just the worse half of the marks and $m\asymp N$. In both cases rank is at most the number of full particles with coordinate no larger. The total expected loss is bounded by
$$
        \frac{C}{N}\int_0^T \mathbb E\sum_{y,z\text{ in full forest at }t}
                          g(y)\mathbf1_{\{z\le y\}}\,dt .          \tag{5}
$$
Pairs include a particle with itself. Multiplicities refer to identities.

We show (5) is at most $C M^2 e^w/(Nw^3)$. Diagonal terms before division by $N$ cost at most $CM T(1+w)$ from (3)–(4). Distinct pairs descend from different seeds or from two children at a split at time $s$. From a common coordinate $x$ define their cost over a remaining duration $h$ by
$$
 B_h(x)=\int_{z\le y} e^{\lambda(z-2x)} d(y) K_h(x,dy)K_h(x,dz).
$$
Different seeds cost at most $M^2\int_0^T B_h(1)\,dh$. Same-seed pairs cost at most
$$
           2M\int_0^T\int a_s(1,dx)\int_0^{T-s}B_h(x)\,dh\,ds
$$
by conditioning at the splitting birth of rate one. When $x>w/4$ or $y<w/2$, after including the ancestor exponential the exponent is bounded by $3w/4$ since $z\le y$. The remaining factors are polynomial by (4), negligible at the required order. Otherwise apply the separated bound to the $y$ kernel. Integrating $y\ge z$ gives $\int_z^w d(y)^2dy\le(1+w-z)^3$. For the other kernel,
$$
       \int_0^T\int e^{\lambda z}(1+w-z)^3 K_h(x,dz)\,dh
                                     \le C e^{\lambda w}d(x).
$$
Use the mass bound up to time 1, then the density bound with $d(z)\le1+w-z$. The resulting integrated pair cost here is at most $C w^{-3}e^{\lambda(w-2x)}d(x)^2$. Integrating against the ancestor kernel costs only a constant beyond $C e^w/w^3$, exactly as in the second moment. This proves the stated bound on (5).

Consequently, whenever the actual top $M$ dominate the seeds, the probability that the leader misses the physical position corresponding to coordinate 2 at every target time is at most
$$
         \exp[-c M(|\mathcal J|/w^3)^2]+C M^2e^w/(Nw^3).           \tag{6}
$$
Here a leader already ahead of the target counts as a success.

## 5. Stopping despite a vulnerable leader

Start at a leader translated to physical position zero. Put $R=\lceil D\log L\rceil$ for a large constant $D$. For $1\le r\le R$ set $M=r^6$, $w=W-r$, $H=2M$. At time $H$ at least $M$ actual particles are at positions $\ge-3H$ except with probability at most
$$
                         C e^{-cM}+C H M^2/N.
$$
Indeed start the comparison from one, capping at $M$ by retaining the best and stopping the comparison on any victim among the current marks. The probability of such a victim is at most $CH M^2/N$ by (1). Up to that event the birth rate before saturation is at least one (use proposals $I=1$), so a Poisson lower tail suffices. The full BBM excursion bound from one controls displacements.

Test the actual leader at integers $t$ in the window
$$
 \left[\left\lceil(2-1/r)L^3\right\rceil,\
       \left\lceil(2-1/(r+1))L^3\right\rceil\right)
$$
against the threshold $-3H+\sqrt{2(1-\pi^2/w^2)}(t-H)-1/\sqrt2$. This uses (6) from time $H$, placing the seeds at $-3H$ with coordinate 1, so the new coordinate of a point $P$ is $1+\sqrt2(v_*(t-H)-3H-P)$. The shifted window has length at least $c w^3/r^2$ inside $[w^3/2,4w^3]$. Since $e^w/(Nw^3)\le C e^{-r}$, the failure probability in that window is at most $C e^{-c r}$ conditional on the block's initial state. All tests concern the same unmodified process. No conditioning on failure in other windows is used.

Stop at the first success or at $n_*=\lceil2L^3\rceil$ on total failure. Let $v_0=\sqrt2-\pi^2/(\sqrt2 W^2)$. The positive loss relative to $v_0$ times elapsed time is at most $C(1+r^6)$ on success in window $r$, by expansion. Reaching window $r>1$ requires failure in the preceding one, so the expected loss on successful blocks is uniformly bounded given their initial state.

Repeat at each stopping time. Up to deterministic integer time $n$ at most $1+n/L^3$ blocks start. Total failures require care because a rank rule can kill an isolated leader. At each possible integer start $t<n$, even when it is not a block boundary, consider a hypothetical block. Its positive loss on total failure is bounded by the failure indicator times $C n_*+D_t$ plus the excursion bound variable over $n_*$ multiplied by that indicator. By Section 1 and Cauchy–Schwarz the unconditional expectation is at most $C L^3 e^{-cR/2}$. Choose $D$ so this is $O(L^{-3})$ and sum over all $n$ possible starts. Thus both kinds of loss total $O(1+n/L^3)$ in expectation. Including the block straddling $n$ and returning to $n$ costs at most another $O(n_*+L)$ in expectation by the bound on maximum forward excursions from $n$. Divide by $n$ and let $n\to\infty$ at fixed $N$ to obtain the other half of (2).

Review should focus on the marked-rank coupling, the integral in (5) and the treatment of exceptional blocks. No assertion about a limiting width constant, genealogy or the fluctuations of a stationary population is required here.

## 6. A distance observable for two-way selection

At replacement events sample two potential victims uniformly with replacement and remove the one further left. At any time $t$ write
$$
         A_t=\frac{1}{N^2}\sum_{i,j=1}^N|X_i(t)-X_j(t)|.
$$
The mean of the two sampled positions is the population mean in conditional expectation. Their minimum has conditional expectation smaller by $A_t/2$. Since the source is independent uniform, the population mean increases by $A_t/(2N)$ in conditional expectation per event. Brownian motion has zero drift and events have rate $N$. Integrability follows from Section 1. Integrating the conditional drift, dividing by elapsed time and using the common speed in mean proves
$$
       \lim_{T\to\infty}\frac1T\int_0^T\mathbb E A_t\,dt
            =2v_N=2\sqrt2-\frac{\sqrt2\,\pi^2}{W^2}+O(L^{-3}).
$$
The identity with twice the velocity is exact at fixed $N$. It concerns a time average and requires no assumption of stationarity. Thus the proposed velocity estimate would also determine the third-order correction for a directly observable measure of population diversity.
