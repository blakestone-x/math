# Exact limits from the initial losses

This note refines the [conformal risk audit](README.md). For fixed initial losses we determine the sharp infimum and attained maximum. We then show that a single i.i.d. construction approaches the conditional lower bound simultaneously for every count of active Bernoulli paths. For this second result even smooth paths suffice.

## Setup

Let $N=n+1\ge2$, $B>0$, and $d=N\alpha-B$ with $0\le d<(N-1)B$. On $[0,1]$ take right-continuous nonincreasing nonnegative loss paths $L_i$ with $x_i=L_i(0)\le B$ and $L_i(1)=0$. Define

$$
t_i=\inf\left\{u:\sum_{k\ne i}L_k(u)\le d\right\},
\qquad H=\sum_i L_i(t_i),\qquad S=\sum_i x_i,\quad M=\max_i x_i .
$$

The set is always nonempty. When paths are exchangeable the expected test loss is $\mathbb E H/N$. In this note $S$ denotes only the initial total. The case $d<0$ would simply select the terminal point for every holdout.

## Fixed starts

Call $i$ forced if $S-x_i\le d$. Write $F$ for the sum of the forced initial losses. Over continuous paths with the given starts and zero ends,

$$
\boxed{\inf H=\max\{F,\min(S,d)\},\qquad \max H=\min\{S,d+M\}.}
$$

Both inequalities also hold on right-continuous paths with no simultaneous jumps. A forced index has $t_i=0$, so $H\ge F$. The [deterministic bound](README.md) gives $H\ge\min(S,d)$ without simultaneous jumps. For the upper bound, choose $j$ minimizing $t_i$. Monotonicity and feasibility at $t_j$ imply $H\le \sum_i L_i(t_j)\le d+x_j$. Also $H\le S$.

**Attaining the maximum.** Choose $x_j=M$. Keep this coordinate fixed and proportionally reduce all others to total $\min(S-M,d)$. If any reduction is needed, before its end the sum excluding $j$ exceeds $d$, and every other exclusion gives at least that sum. Thus $j$ is evaluated at $M$. Drop $j$ to zero while keeping the others fixed. Every other threshold has now been reached with its retained loss, since their total is at most $d$. Finally reduce everything to zero. The construction uses linear interpolation between states.

**Approaching the infimum.** If all indices are forced, $H=S$. Otherwise $S>d$. Hold the forced coordinates fixed until all others have vanished, then reduce the forced coordinates to zero.

* If $F\ge d$, reduce the unforced coordinates proportionally to zero. For each unforced $i$, the excluding sum stays above $d$ before the reduction ends. When $F=d$, this follows from $S-x_i-F>0$. Hence $H=F$.
* If $F<d$, put $q=d-F$ and choose $j$ largest among the unforced coordinates. The remaining unforced coordinates have total $r=S-F-x_j>q$. Hold $j$ fixed while reducing those others proportionally to total $q+\varepsilon$, with $0<\varepsilon<r-q$. The sum excluding $j$ stays strictly above $d$, as does every other unforced exclusion by maximality of $j$ within this group. Drop $j$ to zero while keeping the others fixed. Its own threshold still has not been reached. Now reduce the remaining unforced coordinates to zero. They contribute at most $q+\varepsilon$ to $H$, so $H\le d+\varepsilon$.

The fixed-start constructions may coordinate the paths using the entire vector of starts. This freedom matters when comparing them with independent sampling.

## Sharp i.i.d. lower bound at Bernoulli starts

Rescale to $B=1$ (divide $d$ and all losses by the original $B$). Let $x_i$ be i.i.d. Bernoulli with parameter $p$, and let $K=\sum_i x_i$ and $m=\lfloor d\rfloor+1$. For i.i.d. paths satisfying the setup and having no jumps at fixed locations,

$$
\boxed{\inf \mathbb E H=
\mathbb E\left[K\mathbf1_{\{K\le m\}}+d\mathbf1_{\{K>m\}}\right],
\qquad K\sim\operatorname{Binomial}(N,p).}
$$

Here and below, no jumps at fixed locations means probability zero of a jump at each specified location. Together with independence it rules out simultaneous jumps almost surely. The same infimum holds over smooth paths. For $K\le m$ all positive starts are forced. For $K>m$ none are forced, so the preceding lower bound gives $H\ge d$.

**A common i.i.d. law for every count.** Take $\beta=d/m+\varepsilon<1$ with $\varepsilon>0$. Inactive paths vanish identically. An active path falls continuously from one to $\beta$ by time $1/4$, stays there until an independent uniform time in $[1/2,3/4]$, then drops to zero. For $K>m$ no active threshold is reached during the first fade because $m\beta>d$. When a drop leaves exactly $m$ active paths, their excluding sums become $(m-1)\beta\le d$. Each pays $\beta$. Every departed path, including the last to drop, faced at least $m\beta>d$ in other losses at departure and pays zero. Thus $H=m\beta$ on this event. Let $\varepsilon\downarrow0$.

**Smooth paths.** Replace each drop with a decreasing ramp of duration $0<\eta<1/4$. Use smooth transitions with all derivatives zero at both ends for the initial fade and the ramp. For instance interpolate with $g(s)/(g(s)+g(1-s))$ on $[0,1]$, where $g(s)=\exp(-1/s)$ for $s>0$ and zero otherwise. If the ramps are disjoint the count argument is unchanged. Survivors may hit their thresholds inside the last relevant ramp, while their own losses remain fixed. The probability of overlap is at most $8\eta\binom N2$ by the union bound, and $0\le H\le N$. Taking $\eta,\varepsilon\downarrow0$ proves the infimum.

### Why a limit is needed

For $p>0$ and $d>0$ the infimum is not attained even allowing i.i.d. right-continuous paths without fixed jumps. It suffices to condition on all $N$ starts being active, a positive-probability event that preserves independence and the no-fixed-jump hypothesis. Let $t=\max t_i>0$ and $A=\{i:t_i=t\}$. Each $t_i$ depends only on the other paths, so almost surely $L_i$ has no jump at $t_i$.

Suppose $H=d$. For each $j\in A$,

$$
H\ \ge\ L_j(t)+\sum_{i\ne j} L_i(t-)\ \ge\ L_j(t)+d.
$$

Thus every $j\in A$ has $L_j(t)=L_j(t-)=0$, and each $i\notin A$ satisfies $L_i(t_i)=L_i(t-)$, making it constant on $[t_i,t)$. These outside paths sum to $d$ just before $t$. For each $j\in A$, the sum excluding $j$ strictly exceeds $d$ for all $u<t$. Hence some other member of $A$ must still be positive arbitrarily close to $t$ from the left. There are finitely many paths, so at least two of their extinction times $T_i=\inf\{u:L_i(u)=0\}$ coincide at $t$.

If the common extinction law has no atoms, such a coincidence has probability zero. Otherwise with positive probability every path becomes extinct at the same deterministic atom. On that event equality would require $t$ to be that atom, yet all left limits there are zero almost surely by absence of fixed jumps. This contradicts $d>0$. Consequently equality cannot hold almost surely. At $d=0$ the paths $L_i(u)=x_i(1-u)$ do attain the formula. At $p=0$ the result is trivial.

## What can be attained on the upper side?

The fixed-start bound gives $\mathbb E H\le\mathbb E\min(K,d+1)$, with the zero-count case automatic. Independent uniform drop times for unit-height active paths give $H=\min(K,m)$ by descending rank. This is the exact maximum for binary paths without simultaneous jumps since $H$ is integer. It attains the real-valued bound when $d$ is integral. The same value is approached by smooth ramps as above.

For **fractional** $d$ the binary answer can be strictly suboptimal for real losses. For $N=3$, $p=1/2$, $d=9/10$, linear paths $x_i(1-u)$ give $H=1$ for $K=1$ and $H=Kd/(K-1)$ for $K\ge2$. Thus $\mathbb E H=39/32$ compared with $7/8$ for binary ranks.

When $m=N-1$ even fractional $d$ permits the fixed-start upper bound under i.i.d. sampling. Put $\delta=d-(m-1)$. Each active path drops independently from one to $\delta$ at a uniform time in $[1/4,1/2]$, holds to time $3/4$, then fades continuously to zero. Only $K=m+1$ needs checking. The first drop makes all $m$ other paths pay one, since each sees $(m-1)+\delta=d$. The first path pays $\delta$ since its own threshold is reached after its drop and by the end of all drops, when the other total is $m\delta\le d$. Smooth ramps again give the same supremum. We leave the general fractional i.i.d. upper optimization open for $m<N-1$.

## Checks

Run **python3 check_extrema.py** with assertions enabled. The standard-library script computes threshold crossings by rational interpolation. It checks 4,548 paired fixed-start constructions, 960 active-count cases and the strict comparison above. The finite path checks use ordered disjoint drops, with permutation symmetry removing the need to permute labels. The limiting and nonattainment arguments are mathematical, beyond the scope of the enumeration.
