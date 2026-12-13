# A sharp additive converse for the smallest-fit bound

**Abstract.** For $n$ independent positive sizes with a unit reward per item, let $H$ be the fluid upper bound on the expected number that fit and set $k=\min(H,n/2)$. The maximum possible difference between this bound and the expected offline optimum is $\sqrt{k(1-k/n)/(2\pi)}+O(1)$, uniformly in $n,H$. We characterize all arrays attaining the leading term. A single fixed strictly positive smooth density, flat at zero, attains the envelope to bounded error along a subsequence. These are offline statements; there is no online decision rule in the result.

## 1. Model and statements

Normalize capacity to one. Offer $i$ has a positive random size $W_i$ or is absent, with absence represented by $+\infty$. The offers are independent, not necessarily identically distributed. No density, upper-tail moment or lower bound on finite sizes is required. Let $P$ be the maximum feasible count after all offers are known and $P_f$ its fractional relaxation, allowing an item to be divided in proportion to its size and reward. Both discard absent offers. Define the **fluid bound** $H$ by choosing measurable acceptance probabilities $b_i(w)\in[0,1]$ to maximize
$$
  \sum_{i=1}^n\mathbb E b_i(W_i)
  \quad\text{subject to}\quad \sum_{i=1}^n\mathbb E[W_i b_i(W_i)]\le1 .
$$
Require $b_i(+\infty)=0$, with zero contribution to the constraint. This is an expected-budget relaxation, not a policy subject to the realized capacity constraint. In the iid continuous case with $n\mathbb E[W1_{\{W\le s\}}]=1$, it gives $H=nF(s)$, the classical smallest-fit upper bound.

For price $z>0$ put
$$
 S(z)=\sum_i W_i 1_{\{W_i\le1/z\}},\qquad p(z)=\mathbb E S(z)
$$
again with zero contribution from absent offers. Write
$$
 k=\min(H,n/2),\qquad B=\sqrt{k(1-k/n)/(2\pi)} .
$$

**Theorem 1 (uniform envelope).** With an absolute constant $C$,
$$
                    0\le H-\mathbb E P\le B+C .                          \tag{1}
$$
For every integer $n\ge1$ and every real $H\in[0,n]$, iid offers with this fluid bound achieve $H-\mathbb E P\ge B-C$. Both conclusions hold also with $P_f$ instead of $P$.

**Theorem 2 (all asymptotically extremal arrays).** Along any sequence of such instances with $H\to\infty$ (the laws may vary), the following equivalence holds:
$$
 \frac{H-\mathbb E P}{B}\longrightarrow1
 \quad\Longleftrightarrow\quad
 \begin{cases}
 \sqrt k\,[p(uk)-1]\to0,\\
 k\,\operatorname{Var}S(uk)-(1-k/n)\to0
 \end{cases}
 \quad\text{for every fixed }0<u<1.                                    \tag{2}
$$
It is equivalent to replace $P$ by $P_f$. In particular $H/n$ need not converge. The moment tests in (2) use **all** offers, without choosing a fluid optimizer.

**Theorem 3 (one smooth iid law).** There is one fixed probability density, $C^\infty$ and strictly positive on $(0,\infty)$, extending smoothly by zero across the origin, such that along a sequence of integer horizons with $H\to\infty$,
$$
                     H-\mathbb E P=\sqrt{H/(2\pi)}+O(1)=B+O(1).           \tag{3}
$$
This is separate from the two- or three-size laws chosen for the finite-parameter lower bound.

## 2. Price profiles and independent thinning

For each realization,
$$
 P_f=\int_0^\infty \min(1,S(z))\,dz,\qquad
 H=\int_0^\infty \min(1,p(z))\,dz.                                      \tag{4}
$$
Indeed an item of size $w$ yields one unit of reward by integrating $w$ over prices $0<z\le1/w$. The part of any feasible selection contributing at a price is bounded by both capacity and the available mass at that price. Taking items in increasing size order, splitting the last if necessary, attains these bounds simultaneously. For the fluid formula use the same argument on the sum of the size laws, multiplying by the acceptance probabilities. Explicitly, if the total expected available mass is at most one take every finite offer; otherwise take all below a common size threshold and a suitable fraction at that size to have total expected mass one. The threshold exists by monotonicity and one-sided limits, even for infinite total expectation. Thus an optimizer exists. The integral of $p$ is at most $n$ by Tonelli. Jensen gives $\mathbb E P_f\le H$, and $P=\lfloor P_f\rfloor$ by the order rule.

Let
$$
 D(z)=\min(1,p(z))-\mathbb E\min(1,S(z))
 =\begin{cases}
  \mathbb E(S(z)-1)_+,&p(z)\le1,\\
  \mathbb E(1-S(z))_+,&p(z)\ge1 .
 \end{cases}                                                          \tag{5}
$$
The two formulas agree at equality. Sample the fluid threshold optimizer just described, using independent auxiliary uniforms at its boundary. Let $X_i=W_i$ if chosen and zero otherwise. The $X_i$ are independent; $\sum\Pr(X_i>0)=H$, $\sum\mathbb E X_i\le1$. For $z>0$ put
$$
 X_i(z)=X_i1_{\{X_i\le1/z\}},\quad
 S_0(z)=\sum_i X_i(z),\quad p_0(z)=\mathbb E S_0(z),\quad
 q(z)=\sum_i\mathbb E X_i(z)^2,\quad K(z)=\mathbb E(S_0(z)-1)_+ .
$$
Then
$$
 0\le D(z)\le K(z),\qquad
 \int_0^\infty p_0(z)\,dz=H,\qquad
 p_0(z)^2/H\le q(z)\le p_0(z)/z\le1/z .                                \tag{6}
$$
The first inequality is pointwise: either the thresholded offers at price $z$ are unchanged, or the entire thinned set qualifies there and has mean mass one, with $S(z)\ge S_0(z)$. In the second case use the second line of (5). The identity follows by integration, and the lower bound for $q$ by Cauchy–Schwarz with the indicators of positive $X_i$. The case $H=0$ is immediate throughout and omitted below.

Two elementary estimates will be used. First,
$$
 K(z)\le z^{-1/2}\exp[-z(1-p_0(z))^2/8] .                              \tag{7}
$$
For $r=1-p_0(z)$, take $t=zr/2$. Each centered summand of $S_0$ has absolute value at most $1/z$, so $e^x\le1+x+x^2$ for $|x|\le1/2$ gives a joint centered exponential moment at most $\exp(t^2 q(z))$. Markov at level $r$ and Cauchy–Schwarz on the centered excess give (7).

Second, for independent centered $U_i$ of total variance $v>0$ and any 1-Lipschitz function $g$,
$$
 \left|\mathbb E g\Big(\sum U_i\Big)-\mathbb E g(\sqrt v Z)\right|
              \lesssim v^{-1}\sum_i\mathbb E|U_i|^3                     \tag{8}
$$
where $Z$ is a standard normal. This standard normal approximation is also proved directly in [the rapid-tail note, §3](https://github.com/blakestone-x/math/blob/fc049ecee737461c6f5ef94d21629da5d99572e9/Online-Subsequence-Selection/fixed-budget-knapsack-steep-tail-rounding-1818/theorem.md). For clarity, normalize $v=1$ and solve $f'-xf=g-\mathbb E g(Z)$ by the Gaussian integrating factor. For $x\ge1$ one has $f(x)=-\int_0^\infty(g(x+t)-\mathbb E g(Z))e^{-xt-t^2/2}dt$. Subtracting $g(x)$ inside the integral and using $\int_0^\infty te^{-xt-t^2/2}dt\le x^{-2}$ shows $|f|+|xf'|\lesssim1$; use reflection for $x\le-1$ and direct bounds on the compact interval. Thus $f'$ is Lipschitz by the equation. Expand $f$ at $\sum_{j\ne i}U_j$ to obtain $\mathbb E[U_i f(\sum U_j)]=\mathbb E U_i^2\,\mathbb E f'(\sum U_j)+O(\mathbb E|U_i|^3)$ using independence and Hölder. Summation and rescaling give (8).

## 3. The absolute-error upper bound

We may assume $H$ larger than any fixed absolute constant by increasing the final additive constant. Fix $\eta=1/100$, and choose a large absolute $C_1$ before this lower cutoff on $H$. Let $z_0$ be the largest price with $p_0(z_0)\ge1-C_1/\sqrt H$, or zero if the set is empty. The positive endpoint is included by left continuity, and then $z_0\le 2H$ by (6). Notice $H/2\le k\le H$ and $B\ge\sqrt{H/(8\pi)}$.

**Prices after the endpoint.** The set on which $p_0(z)\le1/2$ costs $O(1)$ on integration of (7). Elsewhere for $z>z_0$ and $z\ge\eta H$,
$$
                   K(z)\le \tau/\sqrt H,\qquad
 \tau=\eta^{-1/2}\exp(-\eta C_1^2/8).
$$
If $z_0<\eta H$, the prices up to $\eta H$ cost at most $\sqrt{\eta H}$ by
$K(z)\le\mathbb E(S_0-p_0)_+\le1/(2\sqrt z)$. The remaining set with $p_0>1/2$ has length at most $2H$. Choosing $C_1$ large makes the sum at most $B-c\sqrt H+O(1)$ for absolute $c>0$.

Suppose now $z_0\ge\eta H$. Abbreviate $p_*=p_0(z_0)$, $q_*=q(z_0)$ and put
$$
 K_*=\frac{p_*^2}{q_*},\qquad
 e=1-\frac{z_0 q_*}{p_*}\in[0,1].
$$
Thus $z_0p_*\le K_*\le H$ by (6). For $z>z_0$,
$$
                   e p_* \ge (1-z_0/z)p_0(z),
$$
by summing the mass $X_i(1-z_0 X_i)$ at $X_i\le1/z_0$ and restricting to $X_i\le1/z$. If $e\le1/4$, every $z>z_0$ with $p_0(z)>1/2$ therefore satisfies $z-z_0\le4 e z_0$. If $e>1/4$, use the total length bound $2H$. Consequently
$$
                \int_{z_0}^\infty K(z)\,dz\le 8\tau e\sqrt H+O(1).       \tag{9}
$$

**Prices up to the endpoint.** Truncate $X_i(z)$ further at $X_i\le1/\sqrt H$, meaning that larger items are deleted, and denote these truncated variables by $\widetilde X_i(z)$ with associated $\widetilde p(z),\widetilde q(z)$. For large $H$, $z_0\ge\sqrt H$. The discarded contribution to the integral of $K$ is at most
$$
 \sum_i \Pr(X_i>1/\sqrt H)\le \sqrt H(1-p_*)\le C_1 ,
$$
using the Lipschitz property of positive part and integrating the deleted mass. Moreover,
$$
 \begin{split}
 0\le\int_0^{z_0}(\widetilde q(z)-q_*)\,dz&\le1-p_*,\\
 \int_0^{z_0}\sum_i\mathbb E\widetilde X_i(z)^3\,dz
          &\le q_*+(1-p_*)/\sqrt H=O(1/H).                               \tag{10}
 \end{split}
$$
In the first line each size $w>1/z_0$ contributes at most $w^2/w=w$, and smaller ones cancel. In the second it contributes at most $w^3/w=w^2$, and one splits at $1/z_0$.

For $z\le z_0$ the total variance $v(z)$ of the truncated sum satisfies
$$
 v(z)\le\widetilde q(z)-\widetilde p(z)^2/n
 \le V_*+\widetilde q(z)-q_*,\qquad
 V_*=\max(q_*-p_*^2/n,10^{-4}/H).
$$
The small floor is useful even if the actual variance is zero. The expected positive excess of this sum above one is bounded by
$$
 \frac{\sqrt{V_*+\widetilde q(z)-q_*}}{\sqrt{2\pi}}
           + C H \sum_i\mathbb E\widetilde X_i(z)^3.                      \tag{11}
$$
Indeed its mean is at most one. When $v(z)\ge10^{-5}/H$, apply (8) to the centered sum and positive part; the absolute centered third moments are bounded by eight times their raw counterparts. Otherwise the centered positive part has expectation at most $\sqrt{v(z)}/2$, below the first term of (11).

Integrating (11), using concavity of the square root at $V_*$ and (10), and adding the discarded contribution gives
$$
                   \int_0^{z_0} K(z)\,dz\le z_0\sqrt{V_*/(2\pi)}+O(1).    \tag{12}
$$
This step avoids an accumulated logarithmic normal-approximation error. If the floor determines $V_*$ the main term of (12) is at most $0.02\sqrt{H/(2\pi)}$, which together with (9) leaves an absolute multiple of $\sqrt H$ in slack for large $C_1$. Otherwise the main term is
$$
                 (1-e)\sqrt{K_*(1-K_*/n)/(2\pi)} .
$$
The square root without $1-e$ is at most $B$, since $k$ maximizes $v(1-v/n)$ over $0\le v\le H$. Choose $C_1$ so that $8\tau\sqrt H\le B/2$ and the earlier small-case requirements hold. This proves $\int K\le B+O(1)$, hence (1) by (4)–(6) and rounding.

## 4. Rigidity of the envelope

Assume the left side of (2). Rounding changes the numerator by less than one. By the slack in §3, neither the small-$z_0$ case nor the variance-floor case can hold on an infinite subsequence. Equations (9), (12) imply
$$
 e\to0,\qquad \frac{K_*(1-K_*/n)}{k(1-k/n)}\to1,\qquad
 K_*/k\to1 .
$$
For the last assertion, take convergent subsequences of $H/n$ and $K_*/H$ in $[0,1]$. For each limiting $r=H/n$ the function $v(1-rv)$ has a unique maximizer on $[0,1]$, namely $\min(1,1/(2r))$ with value of the argument one when $r=0$. Consequently $z_0/k\to1$, $p_*\to1$, $kq_*\to1$.

Fix a nondegenerate compact interval $I\subset(0,1)$. At $z=uk$ for $u\in I$, eventually $z<z_0$ and
$$
 p_*\le p_0(z)\le1,\qquad 0\le q(z)-q_*\le (1-p_*)/z,\qquad
 k\operatorname{Var} S_0(z)\le kq(z)-kp_0(z)^2/n\le 1-k/n+o(1).
$$
With $a=\sqrt{(1-k/n)/(2\pi)}$, this implies, uniformly on $I$,
$$
                  \sqrt k\,D(uk)\le\sqrt k\,K(uk)\le a+o(1).             \tag{13}
$$
Indeed for the centered excess the error after scaling in (8) is $O(\sqrt k/z)$, since each centered summand is bounded by $1/z$ in absolute value. At zero variance the excess vanishes.

There cannot be a fixed $\delta>0$ and such an $I$ on which $\sqrt kD(uk)\le a-\delta$ everywhere along a subsequence. By (9) the region $z>z_0$ contributes $o(\sqrt k)$, and (13) holds on every larger compact subinterval of $(0,1)$. The ends $0<z<\epsilon k$ and $(1-\epsilon)k<z\le z_0$ contribute at most $O(\sqrt{\epsilon k})+o(\sqrt k)$ by $1/(2\sqrt z)$. Taking $\epsilon$ sufficiently small would contradict $\int D=B+o(\sqrt k)$.

Now suppose $|\sqrt k(p(uk)-1)|\ge c>0$ at some fixed $u\in(0,1)$ along a subsequence. Passing to a further subsequence and using monotonicity of $p$, this holds throughout a fixed nondegenerate compact interval there, with constant sign. For $z=uk$ in this interval and $|p(z)-1|\ge k^{-1/4}$, (5) gives
$$
 D(z)\le\frac{\operatorname{Var}S(z)}{|p(z)-1|}
        \le\frac{p(z)}{z|p(z)-1|}=o(k^{-1/2}) .
$$
For $|p(z)-1|<k^{-1/4}$, the additional raw second moment relative to the thinned sum is at most $(p(z)-p_0(z))/z$, so
$$
                 k\operatorname{Var} S(z)\le 1-k/n+o(1).                \tag{14}
$$
From (5), (8), the scaled deficit is bounded above by
$\mathbb E(\sqrt{1-k/n}\,Z-c)_++o(1)$, uniformly: in either direction use the symmetry of $Z$, the scaled error $O(\sqrt k/z)$, and monotonicity of the Gaussian positive part in its standard deviation for nonnegative offset. This is strictly below $a$ by a uniform margin, since $1-k/n\in[1/2,1]$. This contradiction proves the first test of (2), uniformly on compact intervals by monotonicity.

Equation (14) now holds throughout each compact interval. For $u,v$ there,
$$
 k\operatorname{Var}(S(uk)-S(vk))\le
       \frac{|p(uk)-p(vk)|}{\min(u,v)}=o(1)
$$
by independence and the bound on each summand in the strip of intervening sizes. By the triangle inequality for centered $L^2$ norms, the scaled standard deviations on the interval differ by $o(1)$. If the second test failed, this and (14) would again force a uniform deficit in (13) on a fixed interval by (5), (8). This proves necessity.

Conversely, under the two tests, (5) and (8) give $\sqrt kD(uk)/a\to1$ at each $0<u<1$. Since $B=\sqrt k\,a$, Fatou's lemma on that interval and Theorem 1 imply the left side of (2).

## 5. Two different lower constructions

**Finite arrays with prescribed fluid value.** For $0<H\le n/2$ take size $1/H$ with probability $H/n$, otherwise absence. The expected total mass is one, the fluid value is $H$, and $P_f=\min(X,H)$ for $X\sim\operatorname{Bin}(n,H/n)$. By (8),
$$
                \mathbb E(H-X)_+=B+O(1),                               \tag{15}
$$
since the sum of centered third absolute moments is bounded by the variance. For $H=0$ take all offers absent.

For $H>n/2$ put $k=n/2$, $\epsilon=n^{-3}$, and take the following iid offers:
$$
 \epsilon\ \text{with probability } (H-k)/n,\qquad
 w=(1-(H-k)\epsilon)/k\ \text{with probability }k/n,\qquad
 \text{otherwise absence}.
$$
All finite offers are taken by the fluid rule and fill its budget in expectation. With $X$ the number of size-$w$ labels and $Y$ the number of size-$\epsilon$ labels, $P_f\le Y+\min(X,1/w)$. Since $1/w=k+O(1/n)$ and $\mathbb E Y=H-k$, (15) with $k$ instead of $H$ gives the lower bound in Theorem 1. Coincident sizes cause no issue: the construction can retain the labels for this comparison.

**A fixed density at infinitely many horizons.** Let $s_j=2^{-3^j}$, $r_j=2^{-9^j}$, $M_j=1/s_j$ for $j\ge2$. Fix an even, nonnegative, smooth probability density $\varphi$ supported on $[-1,1]$. On $t>0$ take
$$
 f(t)=A\left(e^{-1/t-t}+\sum_{j\ge2}r_j s_j^{-2}
                         \varphi\left(\frac{t-s_j}{s_j^2}\right)\right), \tag{16}
$$
where $A>0$ normalizes the integral. This is strictly positive and extends smoothly by zero: supports of the bumps are disjoint, and for each fixed derivative order $l$ and each $b>0$, $r_j s_j^{-2(l+1)}=o(s_j^b)$.

At $n_j=\lfloor1/(A r_j s_j)\rfloor$ use independent mixture labels. The number $X$ from bump $j$ is binomial with mean $M_j+o(1)$. Among the remaining offers let $N$ count those below $s_{j-1}/2$ (use $j\ge3$). We have $\mathbb E N=o(1)$: the smaller bumps contribute at most $n_j A\sum_{i>j}r_i=o(1)$ and the background at most $n_j A e^{-2/s_{j-1}}=o(1)$, whereas larger bumps are outside this range. The fluid program can select bump $j$ alone, using its conditional label probability given size, since its mean size is $s_j$. Conversely all but the exceptions cost at least $w_0=s_j(1-s_j)$. Thus
$$
            \mathbb E X\le H\le1/w_0+\mathbb E N=M_j+O(1).
$$
For the realized fractional count, relax the costs of the $N$ exceptions to zero, bump $j$ to $w_0$ and remaining offers to $s_{j-1}/2$. The sorted rule yields
$$
         P_f\le N+\min(X,1/w_0)+2(1-w_0 X)_+/s_{j-1}.
$$
The last term is $o(1)$ in expectation: $\mathbb E(1-w_0 X)_+=O(\sqrt{s_j})$ by the binomial variance, and $s_{j-1}=s_j^{1/3}$. Since $1/w_0=M_j+O(1)$, (8) applied to $X$ gives
$$
 H-\mathbb E P_f\ge \sqrt{M_j/(2\pi)}-O(1)
$$
using $\sqrt{M_j}r_j=o(1)$. Also $H/n_j=O(r_j)$, so Theorem 1 finishes (3).


## 6. Extension to arbitrary bounded rewards

**Corollary 4.** Suppose the independent offers are now size–reward pairs $(W_i,R_i)$, with $W_i>0$, $0<R_i\le M$ on presence, allowing any dependence within a pair and any $M>0$ common to the instance. Let $H_R$ be the analogous fluid optimum maximizing $\sum_i\mathbb E[R_i b_i(W_i,R_i)]$, with the same expected-budget constraint; let $P_R,P_{R,f}$ be the actual and fractional offline rewards. Set
$$
 H=H_R/M,\quad k=\min(H,n/2),\quad B=\sqrt{k(1-k/n)/(2\pi)},\qquad
 S_R(z)=\sum_i W_i1_{\{MW_i/R_i\le 1/z\}},\quad p_R(z)=\mathbb E S_R(z)
$$
with absent terms zero. Then
$$
            0\le (H_R-\mathbb E P_R)/M\le B+C .
$$
The envelope is sharp up to an absolute constant in these normalized units, for every $n,H$, already with $R_i=M$ on presence. Along any arrays with $H\to\infty$, the normalized deficit divided by $B$ tends to one if and only if the two tests of (2) hold with $p_R,S_R$. Both statements also hold for the fractional problem.

**Proof.** The fractional and fluid formulas (4), in units of $M$, use $S_R,p_R$ by ordering offers by increasing $MW_i/R_i$. Rounding down the single split offer loses at most $M$, which suffices without any claim that greedy sorting is integer-optimal.

Conditionally independently retain each present offer with probability $R_i/M$, assigning the retained offer unit reward and size $MW_i/R_i$; otherwise make it absent. The new unit-reward process $S'(z)$ has conditional mean $S_R(z)$ given all original pairs. In particular the two fluid values agree in normalized units, and Jensen's inequality gives
$$
 D_R(z):=\min(1,p_R(z))-\mathbb E\min(1,S_R(z))\le D'(z),\qquad
 \operatorname{Var}S_R(z)\le\operatorname{Var}S'(z)
$$
where $D'$ is the unit-reward deficit profile. This gives the upper bound. To have extremality, the new unit-reward process must also be extremal, so the first test and the variance upper test for the original pairs follow. The interval argument of §4 applies unchanged: each summand in $S_R(z)$ is at most $1/z$, the strip bound holds, and any fixed loss in the variance test creates a fixed scaled deficit on a nondegenerate compact interval by (5), (8) for these profiles. On that interval $\sqrt k D'(uk)=a+o(1)$ uniformly by the unit-reward tests, their compact uniformity in §4, and (8), so this would contradict $\int(D'-D_R)=o(\sqrt k)$. Conversely the stated tests imply extremality by (8) and Fatou as before. Constant rewards give both attainments by scaling.

## 7. Scope, prior work and reproduction

* The upper benchmark is classical. See [Bruss–Robertson (1991)](https://doi.org/10.2307/1427625), [Steele's extensions](https://arxiv.org/abs/1510.00843), [Bruss's survey](https://arxiv.org/abs/2007.05358) and [Rogers's pathwise explanation](https://doi.org/10.1017/jpr.2022.122). The inequality in the direction $\mathbb E P\le H$ does **not** require independence; the converse bounds here do use it. For example perfectly coupled offers of size $2/n$ all present or all absent with equal probability give a fractional deficit $n/4$.
* The equal-size example is the classical binomial truncation mechanism, closely related to the uniform-matroid correlation gap; see [On the correlation gap of matroids, §3, Proposition 3.5](https://arxiv.org/pdf/2209.09896#page=13). No originality is asserted for that example or the common-size normal coefficient. The question here is the additive extremum over **all** independent size laws at fixed $n,H$, together with rigidity and a fixed-law realization.
* [Arlotto–Xie (2020), p. 190, §9 following (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) raise the bounded difference between the deterministic threshold bound and the expected offline solution for “most” continuous laws. Theorem 3 rules out a universal assertion even for positive smooth densities on the open half-line; it does not interpret “most,” address their separate online question, or contradict [the bounded result for their 2020 Definition 1, Theorem B (6)](https://github.com/blakestone-x/math/blob/67b946e367d990eb3e4ad7edbc4bce047acf1213/Online-Subsequence-Selection/fixed-budget-knapsack-logarithmic-boundary-1774/theorem.md). For adjacent asymptotic distributional work see [Boshuizen–Kertz](https://doi.org/10.1239/aap/1029954272).
* Searches through 2026-12-13 covered the Bruss–Robertson–Steele inequality, smallest-fit moment comparisons, stochastic-knapsack fluid bounds, binomial truncation and correlation-gap formulations. I did not locate the full envelope and equivalence in the sources checked. Access to some older texts was limited; this is not a claim of priority.
* Run `python3 verify.py` and compare stdout with `replay.txt` for exact rational diagnostics. They are finite independent checks of identities and reductions, not a proof of the asymptotics.

