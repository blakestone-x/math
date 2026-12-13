# What recall saves in quickest scalar selection

## 1. Mean gap and common fluctuations

Inspect independent copies of a nonnegative finite cost $Y$ until $n$ can be selected with total cost at most $b>0$. Let $R_n$ be the smallest prefix length where this is possible, allowing recall. Write $M_n=\mathbb E R_n$ and $V_n$ for the optimal expected number of inspections under irrevocable decisions when each cost is observed. An online completion must be feasible almost surely, with noncompletion costing infinity.

Use fixed $d,\lambda>0$ and $\eta\in\mathbb R$. For the recall calculation alone assume the CDF has the expansion
$$
 F(y)=\lambda y^d\left(1+\frac{d\eta}{d+1}y+o(y)\right)
       \quad (y\downarrow0).
$$
For the online comparison impose the scalar assumptions (1), (4) of [the vector-budget theorem](https://github.com/blakestone-x/math/blob/d3da51eb96575ccd990c6120880c160bc0014272/Online-Subsequence-Selection/quickest-vector-budget-volume-1707/theorem.md), which imply this expansion: a density $\lambda d y^{d-1}r(y)$ on $[0,b]$ with $|r(y)-1|\le Cy$ and $r(y)=1+\eta y+o(y)$ uniformly near zero, up to null sets. Costs beyond $b$ are arbitrary. Set
$$
 B=\frac{(d/(d+1))^d}{\lambda b^d},\qquad
 \sigma^2=\frac{2(d+1)}{d+2}B^2.
$$

**Claim.** Under the recall assumptions,
$$
 M_n=B\left[n^{d+1}+\frac{d+1}{d+2}(3/2-\eta b)n^d+o(n^d)\right],
 \qquad
 \frac{R_n-Bn^{d+1}}{n^{d+1/2}}\Longrightarrow N(0,\sigma^2),    \tag{1}
$$
with convergence of all fixed positive absolute moments in the limit law; in particular $\operatorname{Var}(R_n)\sim \sigma^2 n^{2d+1}$.

Under the additional online hypotheses,
$$
 V_n-M_n=B n^d\left[
 \frac{d+1}{2(d+2)}\log n+C_{(d)}-\frac{3(d+1)}{2(d+2)}
     +o(1)\right],                                               \tag{2}
$$
where $C_{(d)}$ is the homogeneous scalar constant in (12) of the vector-budget theorem. In particular the relative-density slope cancels. For any online policies on the same cost stream with completion times $T_n$ satisfying $\mathbb E T_n=V_n+o(n^{d+1/2})$,
$$
 \left(\frac{R_n-Bn^{d+1}}{n^{d+1/2}},
       \frac{T_n-Bn^{d+1}}{n^{d+1/2}}\right)
       \Longrightarrow (Z,Z),\qquad Z\sim N(0,\sigma^2).
$$
At optimality $(T_n-R_n)/n^{d+1/2}$ converges to zero in every fixed positive absolute moment. The joint statement concerns the same observations, not two independent streams.

[Coffman, Flatto and Weber (1987), §§5–6, notably (39)–(41), (46) and Theorem 9](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=12) give the uniform order-statistic comparison by exponential spacings and the common first-order asymptotic under power behavior. [Boshuizen and Kertz (1999)](https://doi.org/10.1239/aap/1029954272) study joint online and offline **counts** at prescribed observation horizons. Here the target count is fixed in each experiment and we compare the stopping times. See also the [nonregular comparison](https://github.com/blakestone-x/math/blob/757e9ed1175b6c6beacb27590946315d94877792/Online-Subsequence-Selection/quickest-knapsack-online-recall-1713/theorem.md) for a limitation of common first-order behavior. No priority claim is made.

## 2. Exact negative-binomial mixture

Use independent uniform ranks and the lower quantile $Q$ of $F$. Let $U_1,\ldots,U_{n-1}$ be fresh independent uniforms on $(0,1)$ and put $U_n=1$. Define
$$
 P_n=\sup\left\{0<p<1:\sum_{i=1}^n Q(pU_i)\le b\right\},
$$
taking zero for an empty set. If $F(b/n)>0$, then $P_n\ge F(b/n)>0$. This holds here. The distribution of $R_n$ is exactly that of a sum of $n$ variables which, **conditional on $P_n$**, are independent geometric variables of success probability $P_n$, each counting its success.

Indeed for any prefix length $k\ge n$, the $n$th smallest rank $t$ has a continuous law. Given $t$, the $n-1$ lower ranks are in distribution the order statistics of $n-1$ independent uniforms on $(0,t)$, by the ordered joint density. Thus feasibility has probability $\Pr(t\le P_n)$ using an independent copy of $t$; the endpoint convention is immaterial. This equals $\mathbb E\Pr(\mathrm{Bin}(k,P_n)\ge n\mid P_n)$, giving the claimed mixture for every $k$. This is a distribution identity, not a coupling between that auxiliary sample and the original stream.

For $F(y)=\lambda y^d$ throughout $[0,b]$,
$$
 P_n=\lambda b^d \left(\sum_{i=1}^n U_i^{1/d}\right)^{-d}.
$$
For $d=1$ there is also an equivalent sum of **independent** geometrics with deterministic respective success probabilities $\lambda b/j$, $1\le j\le n$. Indeed put $p=\lambda b\le1$. Using the uniform spacings representation as in Coffman–Flatto–Weber (39)–(41), feasibility by $k$ is the event in law
$$
 \sum_{j=1}^n(j/p-1)E_j\le \sum_{j=n+1}^{k+1}E_j
$$
with independent mean-one exponential $E_j$ (reverse the first $n$ spacings). Conditional on the left side, the independent Poisson count up to that time must be at most $k-n$. It is a sum of independent mixed Poisson counts with respective exponential mixing means $j/p-1$, each distributed as a geometric of parameter $p/j$ minus one by integrating its generating function. Zero mixing mean gives zero deterministically. This is a restatement of the uniform spacings calculation, not a claim to the original formula. For $p=1$ it yields $M_n=n(n+1)/2$, $\operatorname{Var}(R_n)=n(n+1)(n-1)/3$.

## 3. Expansion of the random parameter

Put $X_i=U_i^{1/d}$, $H=\sum_i X_i$, $J=\sum_i X_i^2$, $\mu=d/(d+1)$ and $\nu=d/(d+2)$. The first $n-1$ variables $X_i$ are iid with first two moments $\mu,\nu$, and $X_n=1$. With exponentially high probability $H\ge n\mu/2$ by bounded independent concentration. On that event put $p_0=\lambda(b/H)^d$, so $p_0=O(n^{-d})$.

For $u\downarrow0$ one has, with $s=(u/\lambda)^{1/d}$,
$$
 Q(u)=s-\frac{\eta}{d+1}s^2+o(s^2).
$$
To see this even at possible jumps, insert $s+(-\eta/(d+1)\pm\epsilon)s^2$ in $F$ and bracket $u$ for every fixed $\epsilon>0$. Uniformly for $p=p_0(1+\delta)$ with $|\delta|\le C/n$ for any fixed $C$ we obtain
$$
 \sum_i Q(pU_i)
 =b+\frac b d\,\delta -\frac{\eta b^2}{d+1}\frac{J}{H^2}
      +o(n^{-1}).
$$
All the leading arguments $bX_i/H$ are $O(1/n)$ and their squared sum is $O(1/n)$, giving uniformity of the summed error. Since $J/H^2=O(1/n)$ on this event, two choices $\delta=d\eta b J/((d+1)H^2)\pm\epsilon/n$ bracket the threshold by monotonicity. Thus
$$
 \frac{1/P_n}{Bn^d}
   =\left(\frac{H}{n\mu}\right)^d
     \left[1-\frac{d\eta b}{d+1}\frac{J}{H^2}+o(n^{-1})\right]. \tag{3}
$$
On the complementary event $1/P_n\le1/F(b/n)=O(n^d)$, so the left side stays bounded there as well. Since $nJ/H^2$ on the good event is uniformly bounded and converges in probability to $\nu/\mu^2$, the mean correction from the second factor in (3) equals $-\eta b(d+1)/((d+2)n)+o(n^{-1})$.

For $A=H/(n\mu)-1$, we have
$$
 \mathbb E A=\frac{1-\mu}{n\mu},\qquad
 \mathbb E A^2=\frac{\nu-\mu^2}{n\mu^2}+O(n^{-2}),\qquad
 \mathbb E|A|^q=O_q(n^{-q/2})
$$
for every fixed $q>0$; the last estimate follows by integrating the bounded-sum concentration tails, including the deterministic shift. Taylor expansion on the good event (the third derivative is bounded on $[1/2,1/\mu]$) therefore gives
$$
 \mathbb E(1+A)^d
 =1+\frac1n\left[
       \frac{d(1-\mu)}{\mu}
       +\frac{d(d-1)(\nu-\mu^2)}{2\mu^2}
         \right]+o(n^{-1})
 =1+\frac{3(d+1)}{2(d+2)n}+o(n^{-1}).
$$
The mixture has mean $n\mathbb E(1/P_n)$, so (3) proves the mean formula in (1).

## 4. Fluctuations and loss of recall

Write $C_n=(1/P_n)/(Bn^d)$. The ordinary bounded-iid central limit theorem and (3) give
$$
 \sqrt n(C_n-1)\Longrightarrow N(0,d/(d+2)),
$$
since $d^2(\nu-\mu^2)/\mu^2=d/(d+2)$. All fixed absolute moments are bounded at this scale by the bounds above, using the exponentially unlikely exception.

In the auxiliary mixture let $G_i$ be the geometric variables and put $L_n=n^{-1/2}\sum_{i=1}^n(P_nG_i-1)$. Conditional on $P_n=p$, each summand before normalization has mean zero, variance $1-p$, and uniformly bounded absolute moments of every order, because $\Pr(pG_i>t\mid p)\le e^{1-t}$ for $t\ge0$. Its characteristic function at $s/\sqrt n$ is $1-s^2(1-p)/(2n)+O_s(n^{-3/2})$ uniformly in $p$. Since $P_n\to0$ in probability, the conditional characteristic function of $L_n$ tends to $e^{-s^2/2}$ in probability and in mean absolute error. Testing also against the bounded complex phases of $\sqrt n(C_n-1)$ proves joint convergence to independent Gaussians. The even moments of $L_n$ are bounded uniformly: in each expansion every index appearing exactly once gives zero, leaving $O_j(n^j)$ terms for order $2j$, each uniformly bounded before normalization.

Now the normalized recall time in (1) is in law
$$
 B\,[\sqrt n(C_n-1)+C_n L_n].
$$
This proves its Gaussian limit and all fixed positive absolute moment limits by uniform integrability, and hence the variance. The auxiliary Gaussian summands being independent does **not** imply independence of recall and online times from the same observations.

Finally, substitution of the scalar case of (5) in the vector-budget theorem and subtraction of (1) give (2). On the same observations $0\le T_n-R_n$ pathwise, and the mean difference is $o(n^{d+1/2})$. Markov's inequality proves the joint limit. At optimality the vector-budget theorem also gives bounded absolute moments of every fixed order for the normalized online variable; together with (1) this gives uniform integrability of all fixed powers of the normalized difference. This last inference would not follow from mean closeness alone.

## 5. Checks

Run **python3 -IB verify.py** and compare **replay.txt**. The checker compares literal finite prefixes with the integrated negative-binomial mixture for several atomic laws, tests the uniform geometric moments, compares coefficients from the independent cumulative-exponential and bounded-iid calculations, and recovers the two leading terms of the exact power-case mean polynomial for the indicated integer exponents. These checks do not establish the asymptotic estimates.
