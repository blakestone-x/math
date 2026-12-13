# Sampling a fixed-budget offline deficit: the compact two-coordinate region

A cap on the square-root error of the size distribution changes both edges of the region of sample and whole-sequence limsups. We give the exact closed region for an arbitrary infinite set of sample sizes, allowing arbitrarily long holes. Only positive measures of a prescribed interval discrepancy and local translates of the sample set occur in the formulas. The [large-budget companion](frontier.md) identifies the upper edge explicitly for a fixed finite positive gap radius and any fixed sampled value at least the mean, once the budget is large enough.

## 1. Model and answer

For $n$ iid positive sizes with fixed CDF $F$, unit rewards and capacity one, let $P_{f,n}$ be the fractional optimum after seeing the sample, with proportional sizes and rewards. Let $P_n$ be the integral optimum. Put
$$
 H_n=\sup_{0\le b\le1}\{n\mathbb E b(W): n\mathbb E[Wb(W)]\le1\},
 \qquad D_n=H_n-\mathbb E P_{f,n},
$$
where $W$ has law $F$ and $b$ is measurable. Fix $d>0$, a finite $B\ge0$, and an infinite set $E\subset\mathbb N$ of positive integers. We impose
$$
 \limsup_{x\downarrow0}\left|\frac{F(x)-x^d}{x^{d+1/2}}\right|\le B,
 \qquad L=\limsup_{\substack{n\to\infty\\n\in E}}D_n,\quad
 U=\limsup_{n\to\infty}D_n.
$$
Both coordinates are **fractional** deficits. For $H_n-\mathbb E P_n$ add $1/2$ to each coordinate by [the critical budget theorem, §1](https://github.com/blakestone-x/math/blob/ce5d679fc57d73fb0d038d090da7e706806e1db7/Online-Subsequence-Selection/knapsack-critical-cdf-discrepancy-budget-1924/theorem.md). These are not online regrets.

Set
$$
 \gamma=\frac1{d+1},\quad a=\frac\gamma2,\quad c=\frac{d+1}{d+2},\quad
 C=\frac{\gamma c}{2},\quad M=\frac{2B}{d},\quad
 t_n=\frac{(d\gamma n)^a}a,\qquad \mathcal E=\{t_n:n\in E\}.
$$
Use the kernel $K(x)=\mathbb E(\sqrt c\, Z-|x|)_+$ for a standard normal $Z$, with $K(\infty)=0$. Define
$$
 \begin{split}
 \mathcal M_M&=\left\{\mu\ge0:\sup_{u<v}|\mu((u,v])-\gamma(v-u)|\le M\right\},\\
 P_\mu(x)&=\int K(x-y)\,d\mu(y),\quad
 Q_M=C+MK(0),\quad
 R=\limsup_{x\to+\infty}\operatorname{dist}(x,\mathcal E).
 \end{split}                                                        \tag{1}
$$
The measures are locally finite Borel measures on $\mathbb R$. The radius $R$ is half the upper limit of the successive gaps of $\mathcal E$.

Let $\mathcal T$ consist of all local closed-set limits $\Sigma$ of translates $\mathcal E-x_j$ as $x_j\to+\infty$, with real centers. Use locally uniform convergence of distance functions clipped at one; the empty set has clipped function one. Put $s_\Sigma(\mu)=\sup_{x\in\Sigma}P_\mu(x)$ (zero for the empty set), and $f(\mu)=\sup_{\mathbb R}P_\mu$. Write
$$
 \begin{split}
 \ell_M&=\sup_{\Sigma\in\mathcal T}\min_{\mu\in\mathcal M_M}s_\Sigma(\mu),\\
 H_M(L)&=\sup_{\Sigma\in\mathcal T}
       \min_{\substack{\mu\in\mathcal M_M\\s_\Sigma(\mu)\le L}}f(\mu),\\
 \Psi_M(L)&=\max_{\substack{\Sigma\in\mathcal T,\;\mu\in\mathcal M_M\\s_\Sigma(\mu)\le L}}P_\mu(0).
 \end{split}                                                        \tag{2}
$$
The last two expressions are used for $\ell_M\le L\le Q_M$.

**Theorem.** The exact region is
$$
 \boxed{\qquad \ell_M\le L\le Q_M,\qquad
         \max(L,H_M(L))\le U\le\Psi_M(L).\qquad}                    \tag{3}
$$
All vertical slices in this range are nonempty. The same region is obtained separately by smooth strictly positive densities, by purely atomic laws, and by atomless singular laws of full support on $(0,\infty)$. In each case we can prescribe the **exact** cluster interval $[-B,B]$ of the normalized CDF error. More generally any fixed signed interval of width $2B$ in place of $[-B,B]$ gives the same region.

Here $0<\ell_M\le C$, and $H_M$ is continuous, convex and nonincreasing, with $H_M\ge C$ and $H_M(L)=C$ for $L\ge C$. The upper frontier $\Psi_M$ is continuous and nondecreasing, and
$$
        \Psi_M(L)=Q_M\quad\Longleftrightarrow\quad L\ge C+M K(R).     \tag{4}
$$
When $R=0$ the region is exactly the diagonal from $(C,C)$ to $(Q_M,Q_M)$; when $R=\infty$ only the condition $L\ge C$ is needed for the full ceiling $Q_M$. No periodicity or positive asymptotic density of the sampling indices is assumed.

## 2. Compactness, mean and ceiling

The [budget equivalence, Theorem 1](https://github.com/blakestone-x/math/blob/ce5d679fc57d73fb0d038d090da7e706806e1db7/Online-Subsequence-Selection/knapsack-critical-cdf-discrepancy-budget-1924/theorem.md) gives the exact profiles $D_n=P_\mu(t_n)+o(1)$ for $\mu\in\mathcal M_M$, in both directions with the stated choices of law. The mesh $t_{n+1}-t_n$ tends to zero, so we may compute the full limsup on the real ray instead.

The space $\mathcal M_M$ is compact for vague convergence by the uniform bounds on unit-interval mass. Indeed extract on increasing compact sets and test intervals with endpoints of zero limiting mass. Approximating arbitrary endpoints from the appropriate sides preserves the bound, including for closed and open intervals, and gives atom masses at most $M$. The potentials converge locally uniformly by truncation, the Gaussian tails, and a common Lipschitz bound obtained by summing the Gaussian derivative tails over unit intervals. Since $\int K=c/2$, integration against its translates gives
$$
       \left|\int_s^t P_\mu(x)\,dx-C(t-s)\right|\le Mc/2 .             \tag{5}
$$
This follows by writing the integral as $\int K(z)\mu((s-z,t-z])\,dz$. In particular $f(\mu)\ge C$. Also $\inf_{\mu,x}P_\mu(x)>0$: center an interval of fixed length greater than $M/\gamma$ at $x$.

At any origin,
$$
       P_\mu(0)=\int_0^\infty (-K'(t))\mu([-t,t])\,dt
             \le\int_0^\infty (-K'(t))(2\gamma t+M)\,dt=Q_M.          \tag{6}
$$
Here $-K'(t)>0$ for $t>0$. Equality requires every centered closed interval to saturate, by right continuity in its radius. There is then an atom of mass $M$ at zero. Each half of the interval, excluding the atom, has mass at most $\gamma t$ by including that atom in its own upper bound. Thus both halves are exact, and the **only** maximizing measure is $\gamma\,dx+M\delta_0$. The same reasoning works at $M=0$.

The translate limits are compact: the clipped functions are uniformly bounded and 1-Lipschitz. Every local uniform limit is the clipped distance to its closed zero set; indeed if the value is below one, a sequence of nearest points stays bounded and has a limit in the zero set, and the reverse inequality follows by the Lipschitz bound. A diagonal argument ensures closure of $\mathcal T$ under further limits, and translating by any fixed real number preserves membership. Equivalently, on each fixed compact interval every point of either of two converging sets is within $o(1)$ of the other set (the approximating point need not lie in that interval). Thus $s_\Sigma(\mu)$ is jointly lower semicontinuous, as is $f(\mu)$. The minima and maximum in (2) exist by compactness and lower semicontinuity of the constraints. There is a limit set containing zero, and $\gamma\,dx$ always gives $C$, proving the asserted bounds on $\ell_M$. The largest distance of zero from a member of $\mathcal T$ is precisely $R$: take a maximizing subsequence of real centers, with the empty limit if the distances diverge. Conversely a strict distance excess at a limiting set would persist on fixed compact intervals.

For any actual pair, translate a representing measure by the centers of a sequence realizing any $\Sigma\in\mathcal T$. A subsequence converges, giving a measure with $s_\Sigma\le L$ and $f\le U$. Translating instead at a sequence of full peaks gives a limit with $P(0)=U$. These facts prove necessity in (3). Formula (6) and the largest-distance description prove (4) directly for (2). At $R=0$ the only limit set is $\mathbb R$.

Convex mixing for each fixed $\Sigma$ shows its constrained minimum defining $H_M$ is convex in $L$; it is lower semicontinuous by compactness. The supremum is convex and lower semicontinuous as well, and (5) and the constant example give $H_M=C$ for $L\ge C$. These facts give continuity including both endpoints (at a nondegenerate endpoint use convex interpolation toward an interior value). The nondecreasing $\Psi_M$ is upper semicontinuous by compactness of the jointly constrained pairs. At any $L>\ell_M$, mix an optimizer with a measure for that **same** set having sampled supremum at most $\ell_M$. Letting the weight of the latter tend to zero gives left continuity; upper semicontinuity gives right continuity. Hence the region in (3) is compact.

## 3. Building the two required peak profiles

Fix $L$ in the indicated interval. For every $\Sigma$ choose a measure with sampled bound $L$ and full bound $H_M(L)$. Since any translate of a feasible pair of set and measure is feasible, its full supremum is at most $\Psi_M(L)$. This shows $H_M(L)\le\Psi_M(L)$.

There is a feasible pair attaining the sampled height $L$ **at zero**, with full supremum at most $\max(L,H_M(L))$. Take a limit set containing zero. If $L\le C$, mix its chosen measure with $\gamma\,dx$ until its **sampled supremum** is $L$. This supremum interpolates linearly because the latter potential is constant on the whole line. Even if the supremum is not attained, translate both set and measure to a sequence of sample points approaching it and take limits. The new set still lies in $\mathcal T$, and the new measure respects both bounds and attains $L$ at zero. If $L\ge C$ instead use $\gamma\,dx+[(L-C)/K(0)]\delta_0$. Thus $\Psi_M(L)\ge L$.

For a desired $U$ in (3), take an optimizer of $\Psi_M(L)$ and the chosen lower measure for its same set. Interpolating gives a measure with full supremum $U$, since the full supremum varies continuously with the mixing coefficient by uniform boundedness. Translate to near maximizers and extract again. This gives another feasible pair attaining $U$ at zero, with sampled bound $L$ and full bound $U$.

## 4. One global measure, with no budget loss

We explain the simultaneous realization because joining measures by adding masses could violate the discrepancy bound. Represent each candidate by a right-continuous primitive $w$ with $dw=\mu-\gamma\,dx$ and $|w|\le M/2$, obtained by centering its range. Then $P_\mu=C+K'*w$ by integration by parts. The following rule is used twice:

* Blend primitives by continuous piecewise linear weights in $[0,1]$ summing to one, at most two active at a time, with slopes uniformly tending to zero on the late ray and locally finite breakpoints and pieces. The participating primitives are defined on the whole line and may be translated. The result has $|w|\le M/2$ and $dw\ge-(\gamma+o(1))\,dx$, by the product rule and the uniform bound. At any late $x$ its convolution equals the mixture at $x$ of the individual convolutions up to $o(1)$ uniformly. Indeed on each fixed window the sum of absolute weight changes is bounded by twice the largest slope there times the window length, and the remaining convolution tail is controlled by boundedness and $K'\in L^1$. The rule holds also when a previous blend is one of the inputs with the same asymptotic derivative allowance.
* At the end apply [1924, §3](https://github.com/blakestone-x/math/blob/ce5d679fc57d73fb0d038d090da7e706806e1db7/Online-Subsequence-Selection/knapsack-critical-cdf-discrepancy-budget-1924/theorem.md): the resulting primitive on a late ray can be corrected by $o(1)$ uniformly there to one on the whole line with $|w|\le M/2$ and $dw\ge-\gamma\,dx$. Such correction changes the convolution by $o(1)$ at infinity. This includes $M=0$.

First, for each positive integer $j$, every sufficiently late center $x$ has some measure in $\mathcal M_M$ with full bound $U$ and sampled bound $L+1/j$ on $(\mathcal E-x)\cap[-3j,3j]$. Otherwise extract a failing sequence of centers with a limiting sample set and use the chosen measure for that limit, the common Lipschitz bound and local set convergence, a contradiction. Choose successive nodes $x_i\to\infty$ with gaps $j_i=x_{i+1}-x_i$ positive integers increasing to infinity, nondecreasing with increments at most one, slowly enough for the preceding property at $x_i$ with $j=j_i$. This can be done by retaining each gap until beyond the threshold for the next one. At each node take its measure and shift its primitive to the physical window about that node. Blend by linear interpolation in the weights between successive nodes. Both candidate bounds apply throughout each joining interval, at samples for the sampled bound, so this gives full and sampled upper limits at most $U,L$.

Now install alternately the two peak profiles of §3. For each stage $j$ choose a center so late that the translated sample set on $[-3j,3j]$ matches the corresponding limiting set to within $1/j$ in both directions, with the windows mutually disjoint. For the sampled peak take in particular an actual sample within $1/j$ of the chosen center. Blend the shifted profile into the previous construction with weight one on the central interval of radius $j$, zero outside radius $2j$, linear between. The estimates above and the common Lipschitz bound preserve the two upper limits. At the centers the peak heights are attained up to $o(1)$, at actual nearby sample points for $L$, and at nearby $t_n$ for $U$ by the vanishing mesh. Correct the primitive as described. The resulting positive measure of discrepancy at most $M$ gives the desired pair. The budget equivalence then realizes it by each kind of fixed law. This proves (3).

## 5. Context

This refines the positive-measure sampling description in [1885](https://github.com/blakestone-x/math/blob/6a7b3af86710682b2afb44654a6e7cc71529624d/Online-Subsequence-Selection/knapsack-sharp-sampling-amplification-1885/theorem.md) and the critical finite-limsup comparison in [1900](https://github.com/blakestone-x/math/blob/969d2ac827ff4fbfc3f144afca7caa620df391bc/Online-Subsequence-Selection/knapsack-critical-sampling-pairs-1900/theorem.md). Here the numerical CDF budget is fixed in advance, rather than merely finite. Only 1924 is needed as a mathematical input to this file. See [the separate upper-edge calculation](frontier.md) for the exact large-budget optimizer and rate. No priority or external review is claimed.

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt) for exact diagnostics on interval clipping, extremal mass and primitive joining. Neither the compactness arguments nor the Gaussian tails are inferred from numerical optimization.
