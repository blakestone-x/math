# Which information predicts realized regret?

Use the [common-input theorem and notation](theorem.md), including its steep-tail assumptions and exact parameters. Write $R_D=P-D$, $R_V=P-V$. Let $d_W$ denote Wasserstein distance of order one (infimum mean absolute difference; on pairs, sum of coordinate costs), and $d_T$ total variation distance (supremum over events). On integer vectors $d_T\le d_W$ since every disagreement costs at least one. Conditional approximation below is in **expectation** over the conditioning data, not a uniform estimate for every possible sample.

For a standard normal $Z$ and an independent uniform $U$ on $[0,1]$, put
$$
 Q_t=\mathcal L(\lceil\lambda+\sigma Z-t\rceil),\quad 0\le t\le1,
 \qquad Q=\int_0^1 Q_t\,dt=\mathcal L(\lfloor\lambda+\sigma Z+U\rfloor).
 \tag{1}
$$
The last equality in law uses $U\mapsto1-U$ and null ties. For a law $q$ on integers let $\Delta q$ be the law of two copies of the **same** draw, not two independent draws. All these approximations are at the original integer scale.

## 1. Conditioning on the sample and on its prophet count

**Theorem.** Both statements below hold for $d=d_W$ and for $d=d_T$:
$$
 \begin{aligned}
 \mathbb E\,d\big(\mathcal L((R_D,R_V)\mid\mathcal S),\Delta Q_{\{B\}}\big)&=o(1),\\
 \mathbb E\,d\big(\mathcal L((R_D,R_V)\mid P),\Delta Q\big)&=o(1).
 \end{aligned}                                                       \tag{2}
$$
Consequently the joint law of $(P,R_D,R_V)$ is within $o(1)$ in either distance of the product $\mathcal L(P)\otimes\Delta Q$, with no rescaling. The integer count $P$ alone loses the phase information that the unordered sample retains.

**Proof.** The identity $\lfloor x\rfloor-\lfloor x-y\rfloor=\lceil y-\{x\}\rceil$ is exact. For the first assertion use $P=\lfloor B\rfloor+o_{L^1}(1)$ and the second approximation in (2) of the common-input theorem. Its $Z_2$ is independent of the entire unordered sample, so the comparison variable has the stated conditional law. Conditioning the mean absolute errors proves the assertion for $d_W$.

For the second assertion work first along $b\to\infty$. With $G=h+bZ_1$, $J=\lfloor G\rfloor$ and $T_*=\{G\}$, the same theorem compares the actual pair in mean absolute distance to two copies of $\lceil\lambda+\sigma Z_2-T_*\rceil$. Since $P$ is $\mathcal S$-measurable, $Z_2$ is independent of $(T_*,P)$. For the Gaussian density $g$ of $G$,
$$
 d_T(\mathcal L(J,T_*),\mathcal L(J)\otimes\mathrm{Unif}[0,1])
 =\frac12\sum_{j\in\mathbb Z}\int_0^1
 \left|g(j+t)-\int_0^1g(j+u)\,du\right|dt
 \le\frac12\int_{\mathbb R}|g'|=O(1/b).
$$
Replacing $J$ by the actual $P$ on both sides of this distance costs at most $2\Pr(J\ne P)=o(1)$. For integer $P$ the resulting total variation is exactly the average of the conditional total variations of $T_*$ from uniform. Conditional on $P$, couple $T_*$ maximally to a uniform variable using randomness independent of $Z_2$, for example by retaining the common part of the two measures and coupling the residuals. This does not change $P$ or the independence of $Z_2$ from the two phases jointly. Changing the phase in $[0,1]$ changes the rounded count by at most one, so the second assertion follows, including in $d_W$.

Along any subsequence where $b$ stays bounded, $\lambda+\sigma\to0$ since $b\sim\sqrt{2L}/\rho$. By [1818, (3)](https://github.com/blakestone-x/math/blob/fc049ecee737461c6f5ef94d21629da5d99572e9/Online-Subsequence-Selection/fixed-budget-knapsack-steep-tail-rounding-1818/theorem.md) both actual regrets are nonnegative with expectation tending to zero. Also $\mathbb E|\lfloor y+U\rfloor|=|y|$ for all real $y$ by direct integration, so $Q$ has absolute first moment tending to zero. Compare each law to the origin. This does **not** require the phase to become uniform. Subsequences now give (2) in general; the product estimate follows by keeping $P$ unchanged in the conditional couplings. The same conclusions apply to either marginal.

The model in (1) can assign negative integers; this is harmless. The absolute first moment of its negative part is $\mathbb E(-\lambda-\sigma Z)_+\le \sigma\varphi(\lambda/\sigma)=o(1)$ since $\lambda/\sigma=\sqrt{\log L}/2$ and $\sigma=O(\sqrt{\log L})$, where $\varphi$ denotes the standard normal density.

## 2. Fluctuation regimes and a sharp threshold for the common deterministic shift

For either actual regret $R$, its law is $o(1)$ from $Q$ in $d_W$ and $d_T$. This gives the following alternatives, interpreted subsequentially.

* If $\sigma\to0$, the law is $o(1)$ from $\lfloor\lambda\rfloor+\mathrm{Bernoulli}(\{\lambda\})$ in both distances, even for divergent $\lambda$.
* If $\sigma\to c\in(0,\infty)$ and $\{\lambda\}\to\alpha\in[0,1]$, then $R-\lfloor\lambda\rfloor$ converges in both distances to $\lfloor\alpha+cZ+U\rfloor$.
* If $\sigma\to\infty$, then $(R-\lambda)/\sigma$ converges to a standard normal in $d_W$, and $\mathcal L(R)$ is $o(1)$ in **total variation** from the Gaussian bin law assigning to integer $j$ mass
$$
 \Phi((j+1-\lambda)/\sigma)-\Phi((j-\lambda)/\sigma).
$$
Here $\Phi$ is the standard normal CDF. This is not a relative point-probability estimate.

Indeed common uniform rounding gives expected absolute difference $|x-y|$ between $\lfloor x+U\rfloor$ and $\lfloor y+U\rfloor$ by monotonicity and the mean. This proves the first two comparisons. The rounding error itself is at most one. For the final bin comparison, translating the normal by any $u\in[0,1]$ costs $O(1/\sigma)$ in total variation by the integrated absolute density derivative, and flooring cannot increase it.

In particular the following condition is **necessary and sufficient** for a standard normal $Z_*$ on an extension to give both
$$
 P=\lfloor h+bZ_*\rfloor+o_{L^1}(1),\qquad
 D=\lfloor h+bZ_*-\lambda\rfloor+o_{L^1}(1)
 \tag{3}
$$
on the same input (equally for $V$, or for both):
$$
 \sigma\to0\qquad\Longleftrightarrow\qquad
 \rho/\sqrt{\log L}\to\infty .
 \tag{4}
$$
Sufficiency is 1818 (4)–(5). For necessity the difference of the two floors in (3) lies in $\{\lfloor\lambda\rfloor,\lfloor\lambda\rfloor+1\}$ for every input. If $\sigma\ge c_0>0$ along a subsequence, $Z>2/c_0$ gives positive probability bounded away from zero that the model in (1) exceeds both integers. By (2) this contradicts the required joint approximation. The claim concerns a **shared** deterministic shift, not separately approximated marginal laws.

For instance if $F(t)=\exp[-(\log(1/t))^\beta]$ near zero with $\beta>1$, then $\sigma\sim(\log L)^{3/2-\beta}/\beta$. The threshold for (3) is $\beta>3/2$, distinct from the exponent $2$ for bounded expected regret. The spread at $\beta=3/2$ tends to $2/3$; the exact centering in (1) should still be used.

## 3. The price of discarding the sample phase

For either single regret $R$, how far is its sample-conditional law from its unconditional law? For $d=d_W,d_T$, define
$$
 \mathcal D_d(\alpha,v)=\int_0^1 d(q_t,q)\,dt,\qquad
 q_t=\mathcal L(\lceil\alpha+vZ-t\rceil),\qquad q=\int_0^1q_t\,dt .
 \tag{5}
$$
The formula uses $\alpha$ modulo one since a common integer translation does not change distance. In particular it can be evaluated directly: for $v>0$ let $G_j(t)=\Phi((j+t-\alpha)/v)$ and $\bar G_j=\int_0^1 G_j(u)\,du$. The integrands for $d_W$ and $d_T$ are respectively
$$
 \sum_{j\in\mathbb Z}|G_j(t)-\bar G_j|,\qquad
 \frac12\sum_{j\in\mathbb Z}
 |(G_j(t)-\bar G_j)-(G_{j-1}(t)-\bar G_{j-1})|.
$$
These are the integer CDF and mass formulas, respectively.

**Theorem.** With no assumption that either parameter converges,
$$
 \mathbb E\,d\big(\mathcal L(R\mid\mathcal S),\mathcal L(R)\big)
 =\mathcal D_d(\{\lambda\},\sigma)+o(1).
 \tag{6}
$$
Both functions in (5) are continuous on the circle times $[0,\infty)$, strictly positive for $0<v<\infty$, and have the following endpoint behavior, uniform in $\alpha\in[0,1]$:
$$
 \mathcal D_{d_W}(\alpha,0)=\mathcal D_{d_T}(\alpha,0)=2\alpha(1-\alpha),\qquad
 \lim_{v\to\infty}\mathcal D_{d_W}(\alpha,v)=\tfrac14,\quad
 \lim_{v\to\infty}\mathcal D_{d_T}(\alpha,v)=0 .
 \tag{7}
$$
Thus for large spread, sample conditioning disappears in total variation but still matters in unscaled absolute count error.

**Proof.** By (2) and the triangle inequality it suffices to integrate $d(Q_{\{B\}},Q)$. For $s<t$, under the same normal draw the two counts with phases $s,t$ are ordered. Their expected difference is their Wasserstein distance, and bounds their total variation distance. Along any increasing phase partition the successive expected differences telescope, summing to at most one by the common rounding identity at endpoints. Consequently $t\mapsto d(Q_t,Q)$ has variation at most one and is bounded by one. Along $b\to\infty$, $\{B\}$ tends to uniform by 1818 §3, hence its CDF converges uniformly. The error integrating any of these functions against that phase instead of uniform tends to zero, by integration by parts for bounded variation (the functions are continuous since $\sigma>0$ at every sufficiently large finite $n$). Along bounded $b$, the left side of (6) is bounded by $2\mathbb E R=o(1)$, and the right main term by twice the absolute first moment of $Q$, also $o(1)$. This proves (6).

Continuity, including at zero spread, follows by comparing two parameter pairs with the same phase and normal: the integrated Wasserstein cost is at most $\mathbb E|(\alpha-\alpha')+(v-v')Z|$ by common uniform rounding, which also bounds the mixture cost. At zero spread, for $0\le\alpha\le1$ the conditional law is a point mass at one for $t<\alpha$ and zero for $t>\alpha$ up to null endpoints. Its mixture is Bernoulli with mean $\alpha$, giving (7). For finite positive spread any fixed $G_j(t)$ is strictly increasing in $t$, precluding a.e. equality with its mean.

As $v\to\infty$, comparing normal translates at distance at most one gives $\mathcal D_{d_T}=O(1/v)$. Write $g_v(x)=\varphi((x-\alpha)/v)/v$. On $[j,j+1]$ one has
$$
 G_j(t)-\bar G_j=(t-\tfrac12)g_v(j)
    +O\left(\int_j^{j+1}|g_v'(x)|\,dx\right)
$$
by integrating the derivative difference and subtracting the mean. Also $\sum_j g_v(j)=1+O(1/v)$, by the same comparison to the integral. The summed absolute CDF differences are therefore $|t-1/2|+O(1/v)$ uniformly, proving the remaining endpoint in (7).

For additional interpretation, if $\sigma\to\infty$ then
$$
 \mathbb E[R\mid\mathcal S]-\lambda
   =\tfrac12-\{B\}+o_{L^1}(1).
$$
Indeed (2) transfers conditional means, and the fractional part of a normal of standard deviation $\sigma$ differs from uniform by $O(1/\sigma)$ in total variation by the translated-density calculation. In this regime $b\to\infty$, so the conditional mean fluctuation tends in distribution to uniform on $[-1/2,1/2]$. No convergence of second moments is required or implied.

**Dependencies.** These conclusions use the common-input theorem and 1818 only. The uniform variable in (1) is part of the comparison law, not an assumption about the lattice phase of any bounded-$b$ sample. There is no assertion of independent orderings conditional on an arbitrary deterministic sample.
