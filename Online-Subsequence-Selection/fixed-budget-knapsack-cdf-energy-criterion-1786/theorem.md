# When is reoptimization within a constant? A local CDF criterion at the fixed-budget boundary

**Abstract.** For one-resource stochastic knapsack with a fixed capacity and many iid offers, we characterize bounded optimality gaps of the reoptimized fluid policy when the small-cost density is comparable to a power. No smoothness beyond these two-sided bounds is required. The criterion measures how well the distribution function near the active threshold is fitted by straight lines, squared and added across scales. We give two-sided bounds on the gap, an expansion for reoptimization with bounded error, and logarithmic regret of the optimal online policy against clairvoyance. The main steps are a noisy local approximation proved by Bellman comparisons, exponential bounds for a Gaussian averaging process, and an elementary equivalence between its error and the local affine-fit test.

## 1. Statement

In the unit-reward case there are $n$ iid positive item sizes of cdf $F$, presented sequentially. Each must be accepted or rejected immediately on observation, without knowledge of future items. Accepted sizes sum to at most one almost surely. Let $V_n$ be the optimal expected count and $D_n$ the expected count for the policy which, with $k$ periods left including the current one and unspent capacity $x$, accepts precisely the sizes no greater than both $x$ and the fluid cutoff $m^{-1}(x/k)$, where $m(t)=\int_0^t r\,dF(r)$. Only small positive loads require an inverse: otherwise use any fixed feasible continuation. For example one may use the generalized cutoff $\sup\{t:m(t)\le x/k\}$ of [Arlotto and Xie (2020), (18)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=9). This convention affects boundedly many final periods. At zero capacity take nothing.

Assume $F$ is absolutely continuous near zero and
$$
             c\,t^{d-1}\le f(t)\le C\,t^{d-1}\qquad
                \text{a.e. on } (0,t_0),\quad d>0,\quad 0<c\le C<\infty.       \tag{1}
$$
For large $n$ define
$$
 s=m^{-1}(1/n),\qquad F_s(v)=F(s(1+v))/F(s),\qquad
 \beta_f(h)^2=h^{-3}\inf_{a,b\in\mathbb R}\int_{-h}^{h}|f(v)-a-bv|^2\,dv ,
$$
where the subscript of $\beta$ denotes any function, not necessarily a density. Our test is
$$
                        E_n=\int_{\sqrt{s}}^{1/2}\beta_{F_s}(h)^2\,\frac{dh}{h}.      \tag{2}
$$

**Theorem.** There are positive constants independent of the horizon such that, for all sufficiently large $n$,
$$
               c_1 E_n-C_1\ \le\ V_n-D_n\ \le\ C_1 E_n+C_1 .                        \tag{3}
$$
Consequently $V_n-D_n=O(1)$ **if and only if** $E_n=O(1)$. Also, writing $P_n$ for the expected offline optimum with full knowledge of all offers and $H_n=nF(s)$ for the fluid bound,
$$
 0\le H_n-P_n=O(1),\qquad
                 P_n-V_n\asymp P_n-D_n\asymp\log n.                                 \tag{4}
$$
The reoptimized mean has the bounded-error expansion (20) below.

**More general model.** These same conclusions hold for iid periods with either no offer or a revealed pair $(R,W)$ of reward and size, $0<R\le M$, $W>0$, with a fixed joint law; all values then count rewards. Use the cost per unit reward $T=W/R$ for the threshold and require $W\le x$ as well. Use (1) for the *reward-weighted* distribution function
$$
 F(t)=\mathbb E[R\,1_{T\le t}],\qquad m(t)=\mathbb E[W\,1_{T\le t}],
$$
and assume $\mathbb E[W^2\,1_{T\le t}]\gtrsim t m(t)$ for all small $t$. This last condition holds automatically for unit reward or rewards bounded below away from zero, by (1) on $[t/2,t]$. Empty periods contribute zero. An arbitrary fixed positive capacity can be reduced to one by rescaling sizes. No regularity is required away from the lower tail. All constants below may depend on these fixed hypotheses. No part of (3) is an equivalence for laws outside the stated class.

For example, the *pointwise* rate
$$
                 f(t)=A t^{d-1}\Big(1+O((\log(1/t))^{-1/2})\Big)
                  \qquad(A>0)                                                     \tag{5}
$$
suffices, with no derivative assumptions. The exponent $1/2$ cannot be decreased; see §9. This identifies a class for the online question of [Arlotto and Xie, §9, (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) and a test within the larger class (1). It does not interpret the word “most” as a specified measure on distributions.

## 2. Two rough bounds

We prove the general version. Write $H(k,x)=k h(x/k)$, with $h(u)=F(m^{-1}(u))$ near zero and $h(0)=0$. For small $u>0$, $y=m^{-1}(u)$,
$$
 h(u)\asymp u^p,\quad p=\frac{d}{d+1},\qquad
 h'(u)=1/y,\qquad -h''(u)=1/(y^3f(y))\asymp u^{p-2}\quad\text{a.e.}                \tag{6}
$$
Indeed $m(y)\asymp y^{d+1}$, and the change of variable by $m$ is locally bi-Lipschitz at positive arguments. Integrating its derivative formula gives the continuous first derivative and locally absolutely continuous slope in (6). The price $1/y$ gives the deterministic expected dual bound $H(k,x)=x/y+k\mathbb E(R-W/y)_+$ for all policies including the prophet.

For sufficiently small initial $u=x/k$ and $0<x\le1$, the reoptimized continuation value $D(k,x)$ satisfies
$$
                0\le H(k,x)-D(k,x)\lesssim 1+\log^+(k u^p).                         \tag{7}
$$
At every sufficiently large horizon $i$, write $v$ for current load (remaining capacity divided by $i$), $Y$ for size used, $v'=(iv-Y)/(i-1)$. The one-step loss in $H$, including reward, splits into lost immediate net reward at price $1/m^{-1}(v)$ due to infeasibility, plus
$$
       (i-1)\mathbb E[h(v)+h'(v)(v'-v)-h(v')].
$$
The first is zero unless $iv<M m^{-1}(v)$, and then at most $h(v)=O(1/i)$. The bracket is $O(v^{p-2}(v'-v)^2)$ on $0\le v'\le 2v$ by (6) for $v'\ge v/2$ and by size otherwise. Since $\mathbb E Y^2\le M m^{-1}(v)v\lesssim v^{2-p}$, this step costs $O(1/i)$ as well. At zero load there is no loss. Stop at $i_*=\lceil u^{-p}\rceil$ periods left (or immediately if $k\le i_*$). Choose the small-load range so all earlier steps have the stated bounds. Conditional mean increase of load equals $(v-\mathbb E Y)/(i-1)$, zero except when feasibility clips the cutoff, then at most $C i^{-1/p}/(i-1)$. Thus expected terminal load is $O(u)$, and the remaining expected fluid value is $O(1)$ by Jensen on the power $p$. Summing until then proves (7).

For the offline bound use the sample dual at price $v/s$:
$$
 B_n(v)=v/s+\sum_i(R_i-vW_i/s)_+,\qquad S(v)=\sum_i W_i1_{T_i\le s/v}.
$$
The minimum equals the fractional optimum by sorting on $T$ and splitting at most one offer; rounding it down loses at most $M$. Integrating the slopes of this convex function shows
$$
 B_n(1)-\min_{v\ge0}B_n(v)=s^{-1}
       \left(\int_0^1(1-S(v))_+\,dv+\int_1^\infty(S(v)-1)_+\,dv\right).
$$
On $[1/2,2]$, $|\mathbb E S(v)-1|\gtrsim |1-v|$ on the correct side by (1); summands are bounded by $2Ms$ and total variance is $O(s)$. Bernstein and Cauchy–Schwarz bound the corresponding expected positive part by $C\sqrt{s}\exp(-c(v-1)^2/s)$. Use monotonicity below $1/2$. The tail integral after division by $s$ above 2 is at most $1_{\{S(2)\ge1\}}\sum_i R_i1_{T_i\le s/2}$; the event has exponentially small probability in $1/s$, and the sum has second moment $O(s^{-2})$. Since $\mathbb E B_n(1)=H_n$, the first part of (4) follows.

## 3. A static anchor and the exact convex cost

Fix the initial threshold $s$, so $q=m(s)=1/n$, and set
$$
 a=q/s\asymp s^d,\quad T_0=T/s,\quad
 \sigma^2=\mathbb E[W^2 1_{T\le s}]/(qs)\asymp1.
$$
Let $L=ka$, $\ell=\log L$, $z=(x/s-L)/\sqrt L$. At $(n,1)$, $L=1/s$ and $z=0$. Always $L\le1/s$, hence $a\lesssim L^{-d}$ when $L\ge1$. Relative to the static dual
$$
                     \mathcal H(k,x)=x/s+k\,\mathbb E[R(1-T_0)_+]
$$
the Bellman equation for a regret $\mathcal H-V$ or $\mathcal H-D$ adds the nonnegative loss $J$ to the successor regret and takes expectation, minimizing pointwise for $V$. With feasible acceptance indicator $I$, put
$$
 J=R[(1-T_0)_+-(1-T_0)I],\quad Y=RT_0 I,\quad
 L'=L-a,\quad z'=(\sqrt L z+a-Y)/\sqrt{L-a}.                                         \tag{8}
$$
This follows by subtracting the static duals. The maximization in the original problem allows arbitrary adaptive randomized rules; conditioning on the past gives exactly the pointwise recursion.

On a fixed neighborhood of $v=0$ define
$$
 t(v)=m^{-1}(q(1+v))/s,\quad
 g(v)=1+v+\mathbb E[R(1-T_0)_+]/a-F(st(v))/a .
$$
Then $g(0)=g'(0)=0$ and $\phi(v)=g'(v)=1-1/t(v)$. By (1) and (6), $\phi$ is increasing bi-Lipschitz with uniform positive lower and upper slopes. Extend it linearly at each end with slope one on the rest of the line and define $g$ by integration. Thus almost everywhere $0<c_0\le g''\le C_0$ globally; the particular extension will not enter (2). Write
$$
 G_\ell(z)=L g(z/\sqrt L),\qquad G_\ell^*(p)=\sup_w(pw-G_\ell(w)).
$$
In the band $|z|\le 2\varepsilon\sqrt L$ with $\varepsilon$ small and $L$ large,
$$
                G_\ell(z)=\mathcal H(k,x)-H(k,x).                                     \tag{9}
$$
The cutoff $t(z/\sqrt L)$ in $T_0$ units is then feasible because $x/s\asymp L$. Under it $\mathbb E Y/a=1+z/\sqrt L$ and $k\mathbb E J=G_\ell(z)$. More generally the minimum over feasible decisions of
$$
                  k\mathbb E J+p\sqrt L(1-\mathbb E Y/a)                              \tag{10}
$$
is exactly $-G_\ell^*(p)$ when $|p|/\sqrt L$ is sufficiently small. The minimizer takes $T_0\le(1-p/\sqrt L)^{-1}$, which is the same as the cutoff $t(w/\sqrt L)$ at $G_\ell'(w)=p$ and is feasible at the original state. Applying the preceding identities at $w$ proves the claim. In particular the gain from this minimization instead of reoptimizing is
$$
 \mathcal C_\ell(z,p)=G_\ell(z)+G_\ell^*(p)-zp,\qquad
       c_2 |p-G_\ell'(z)|^2\le\mathcal C_\ell(z,p)\le C_2 |p-G_\ell'(z)|^2            \tag{11}
$$
by the two slope bounds or by integrating the inverse derivative of $G_\ell$.

## 4. Gaussian comparison functions

Let $X_r=e^{-r/2}(z+\sigma B_{e^r-1})$, with standard Brownian motion $B$. This is an Ornstein–Uhlenbeck process starting at $z$; $P_r$ denotes its averaging operator, a Gaussian convolution of variance $\sigma^2(1-e^{-r})$ at $e^{-r/2} z$. Write $\pi=N(0,\sigma^2)$. This process defines **test functions**; we do not assume any convergence of the controlled state to a diffusion.

For $\ell\ge0$ put
$$
 A_\ell=P_\ell g+\int_0^\ell P_r G_{\ell-r}\,dr,\qquad
 b_\ell=A_\ell'-G_\ell',\qquad Q_\ell=b_\ell^2,\qquad
 \mu_\ell=\int Q_\ell\,d\pi ,
$$
using primes for space derivatives of these functions. We record uniform estimates:
$$
 |A_\ell(z)-G_\ell(z)|\lesssim1+\ell,\qquad
 |b_\ell|\lesssim1,\quad\operatorname{Lip}(b_\ell)\lesssim1.                            \tag{12}
$$
Indeed $P_r G_{\ell-r}(z)$ differs from $e^{-r}G_\ell(z)$ by $O(1)$ by the uniform Lipschitz derivative and zero-mean noise. The analogous first-derivative error is $O(e^{-r/2})$. The term $P_\ell g$ supplies the missing weight $e^{-\ell}$ and has the same bounds. Second derivatives are bounded by integrating the factor $e^{-r}$. For $\ell\ge1$ the second derivative of $A_\ell$ is uniformly Lipschitz: differentiating the Gaussian convolution of $G_{\ell-r}''$ once costs at most $C e^{-3r/2}/\sqrt{1-e^{-r}}$ for the third derivative of $P_r G_{\ell-r}$. This is integrable. The same reasoning works for weak second derivatives of the uniformly $C^{1,1}$ functions, by integration by parts against the Gaussian.

For $0\le\tau\le\min(1,\ell)$,
$$
 A_\ell=P_\tau A_{\ell-\tau}+\int_0^\tau P_r G_{\ell-r}\,dr,\qquad
 |A_\ell'(z)-A_{\ell-\tau}'(z)|+|b_\ell(z)-b_{\ell-\tau}(z)|
        \lesssim\sqrt\tau+(1+|z|)\tau .                                              \tag{13}
$$
Use the semigroup identity, its differentiated form with factor $e^{-\tau/2}$, and the slope bounds; for $G_\ell'$ use its explicit dilation. Thus $Q$ is bounded, uniformly Lipschitz in space, and has the same time modulus.

For constants $\theta>0$, $\kappa\ne0$ to be chosen define
$$
 F_\ell^\circ(z)=\mathbb E_z\exp\left\{\kappa\theta
                   \int_0^\ell Q_{\ell-r}(X_r)\,dr\right\},\qquad
 S_\ell=\kappa^{-1}\log F_\ell^\circ.
$$
In particular $0\le S_\ell\lesssim\ell$. The derivatives $S_\ell'$ are uniformly bounded, by coupling two starting points with the same Brownian path: their distance decreases as $e^{-r/2}$, giving a uniform Lipschitz bound on the logarithm. For $\ell\ge1$, $S_\ell''$ is uniformly bounded and $1/2$-Hölder. Here are details to justify these regularity claims without assuming differentiability of $Q$.

With $F^\circ$ abbreviated to $B$, expansion of the exponential from the initial interval by the fundamental theorem of calculus and the Markov property gives
$$
 B_\ell=P_1 B_{\ell-1}+\int_0^1 P_r[\kappa\theta Q_{\ell-r}B_{\ell-r}]\,dr
                        \qquad(\ell\ge1).
$$
For $0<r\le1$, $P_r B_{\ell-r}$ and $B_\ell$ are comparable by boundedness of the potential. For $f=B_{\ell-r}$ or $Q_{\ell-r} B_{\ell-r}$,
$$
                |\partial_z^j P_r f(z)|\lesssim r^{(1-j)/2} B_\ell(z),
                       \quad j=1,2,3.
$$
To see this, subtract $f$ at the Gaussian center in the integral of the differentiated Gaussian kernel. Its change at displacement $w$ is at most $C B_{\ell-r}(\text{center}) |w|\exp(C|w|)$ by log-Lipschitz continuity of $B$ and the bounds on $Q$. The Gaussian integrates this times a fixed polynomial in standard normal coordinates and the scale factor $O(r^{-j/2})$. The center value of $B$ is comparable to its Gaussian average by the same log bound. This proves the estimate. The first two derivative bounds integrate directly. For a spatial shift $|w|\le1$, split the second-derivative integral at $w^2$, using the second bound below and the third bound times $|w|$ above. The result, divided by $B_\ell(z)$, is $O(|w|(1+|\log |w||))$. Passing to $\log B_\ell$ proves the stated Hölder bound. For large shifts boundedness suffices.

For $0<\tau\le1,\ \ell-\tau\ge1$ and $B_z=1+|z|$ with $B_z\sqrt\tau\le C$, the short-time identity we need is
$$
 S_\ell(z)-P_\tau S_{\ell-\tau}(z)
   =\tau\left[\theta Q_\ell(z)+\frac{\kappa\sigma^2}2
                     (S_{\ell-\tau}'(z))^2\right]+O(\tau^{3/2}).                     \tag{14}
$$
By the Markov property the left side is $\kappa^{-1}$ times the log moment generating function at $\kappa$ of
$$
 S_{\ell-\tau}(X_\tau)-P_\tau S_{\ell-\tau}(z)
                    +\theta\int_0^\tau Q_{\ell-r}(X_r)\,dr .
$$
The integral has mean $\tau Q_\ell(z)+O(\tau^{3/2})$ by (13), with the factor $\theta$ outside. It is bounded by a constant times $\tau$. The centered first term has variance $\sigma^2\tau (S_{\ell-\tau}'(z))^2+O(\tau^{3/2})$ by Taylor with bounded second derivative and Gaussian increments. Its third absolute moment weighted by any fixed exponential of its absolute value is $O(\tau^{3/2})$ by the Lipschitz bound. Expanding the exponential and logarithm proves (14).

## 5. Exponential comparison at the center

For fixed $\theta,\kappa$ the following one-sided bounds hold, with constants depending on them:
$$
 \begin{array}{ll}
 S_\ell(0)\le C\left(1+\int_0^\ell\mu_r\,dr\right)&(\kappa>0),\\[2mm]
 S_\ell(0)\ge c\int_0^\ell\mu_r\,dr-C&(\kappa<0).
 \end{array}                                                                        \tag{15}
$$
We give the proof since a bound based on the supremum of $Q_r$ would not give necessity.

All norms in this paragraph use $\pi$. For $0\le q_0\le M_0$ and $\mu=\int q_0\,d\pi$, with $M_0$ fixed, and any smooth bounded test $v$ with bounded derivative,
$$
 \begin{split}
  \mu\|v\|_2^2&\lesssim \int q_0 v^2\,d\pi+\|v'\|_2^2,\\
  \int q_0 v^2\,d\pi&\le C_\delta\mu\|v\|_2^2+\delta\|v'\|_2^2
                                      \quad(\delta>0).
 \end{split}                                                                        \tag{16}
$$
Put $w=v-v(0)$. Then $\|w\|_2^2\le \sigma^2\|v'\|_2^2$ by Cauchy–Schwarz on each interval from zero and integration in the other order, using $\int_t^\infty z\,d\pi(z)=\sigma^2\pi_{\rm dens}(t)$ for $t\ge0$. The first inequality follows by bounding $\mu v(0)^2$ by twice each of $\int q_0 v^2$ and $M_0\|w\|_2^2$ added together. For the second, Gaussian integration by parts gives $\int z^2 w^2\,d\pi\lesssim \|v'\|_2^2$ by absorbing the cross term, whereas on $[-R,R]$, $\sup |w|^2\le C_R\|v'\|_2^2$. Hence $\int q_0 w^2\le(C/R^2+C_R\mu)\|v'\|_2^2$. Take $R$ large, then $\mu$ sufficiently small, also using $v(0)^2\le 2\|v\|_2^2+2\|w\|_2^2$. When $\mu$ is larger the trivial bound by $M_0\|v\|_2^2$ suffices. The argument applies directly to $C^1$ tests as well.

For $\ell\ge1$, the right derivative of $B_\ell=F^\circ_\ell$ with respect to duration is
$$
 \partial_\ell^+B_\ell=\tfrac{\sigma^2}{2} B_\ell''-\tfrac z2 B_\ell'
                               +\kappa\theta Q_\ell B_\ell .
$$
Indeed peel off the first time increment using the Markov property. Taylor expansion of the Gaussian step gives the first two terms and bounded continuity gives the last. On every finite time interval the functions and their first two spatial derivatives are bounded by the preceding estimates, so difference quotients after Gaussian averaging are dominated by $C(1+z^2)$ there. Consequently
$$
 \tfrac12\partial_\ell^+\|B_\ell\|_2^2
       =-\tfrac{\sigma^2}{2}\|B_\ell'\|_2^2+\kappa\theta\int Q_\ell B_\ell^2\,d\pi.
$$
For positive $\kappa$ the right side is at most $C\mu_\ell\|B_\ell\|_2^2$ by (16) with small $\delta$; for negative $\kappa$ it is at most $-c\mu_\ell\|B_\ell\|_2^2$. Integrate these scalar inequalities (equivalently use right-derivative comparison on the continuous functions after multiplication by the integrating factor). Log-Lipschitz continuity gives $B_\ell(0)\le C\|B_\ell\|_2$. Taking logs and accounting for the sign of $\kappa$ proves (15). All constants are uniform for $\sigma$ in a compact positive interval.

## 6. Transferring the Gaussian functions to every feasible decision

Write $\gamma=\min(d,1/4)>0$ and $B=1+|z|$. In this section $L$ is large, $|z|\le\varepsilon\sqrt L$, $\varepsilon>0$ small and fixed. Then $a\lesssim L^{-\gamma}$, $\tau=\ell-\log L'=-\log(1-1/k)$ satisfies $k\tau=1+O(1/k)$, and $B\sqrt\tau$ is bounded.

We compare trial regrets $f_\ell(z)=A_\ell(z)$ for reoptimization, and $f_\ell(z)=A_\ell(z)-S_\ell(z)$ for optimization. Define the scaled residual to be
$$
        k\,\mathbb E[J+f_{\ell-\tau}(z')-f_\ell(z)] .
$$
In the optimal comparison first minimize over actions with $|z'|\le2\varepsilon\sqrt{L'}$; rejection is always available. Other successors will be handled in the induction.

### Localized actions

We will also use trials perturbed by
$$
         \eta K L^{-\gamma}(P(z)-C_3),\qquad
         P(z)=(1+z^2)^{1+\gamma},\qquad \eta=\pm1.                                  \tag{17}
$$
Fix $C_3,K\ge1$ first, then choose $\varepsilon$ small and $L$ large so that $K (B/\sqrt L)^{2\gamma}$ is sufficiently small throughout the doubled band. There the unperturbed and perturbed spatial derivatives have size at most $C_4 B$, second derivatives are bounded, and second derivatives have a uniform Hölder bound of exponent $2\gamma$. For the perturbation use $P'=O(B^{1+2\gamma})$, $P''=O(B^{2\gamma})$, $P'''=O(B^{2\gamma-1})$, reducing $\varepsilon$ and increasing $L$ if needed. Constants in these derivative bounds can be taken independent of $K$.

For the restricted minimum, no offer with $T_0>2$ is accepted: the extra immediate loss is $R(T_0-1)$ and the spatial derivative divided by $\sqrt{L'}$ is at most $1/4$ throughout the enlarged band. For $T_0\le2$ either action is feasible, stays in that band, and the change in successor trial relative to rejection is bounded by $C R T_0 B/\sqrt L$. Thus the minimizing action agrees with $1_{\{T_0\le1\}}$ outside a strip $|T_0-1|\le C_5 B/\sqrt L$. This localization holds also for the prescribed reoptimized rule and the minimizer of (10) for any slope $|p|\le C_4 B$, by increasing $C_5$.

For every such localized action,
$$
\begin{split}
 &\mathbb E Y=O(a),\qquad \mathbb E Y^2/a=\sigma^2+O(B/\sqrt L),
      \qquad\mathbb E Y^{2+2\gamma}=O(a),\\
 & k\mathbb E(z'-z)=z/2+\sqrt L(1-\mathbb E Y/a)+O((B+\sqrt L)/k),\\
 & k\mathbb E(z'-z)^2=\sigma^2+O(B/\sqrt L+a),\qquad
       k\mathbb E|z'-z|^{2+2\gamma}\lesssim L^{-\gamma}.
\end{split}                                                                         \tag{18}
$$
The changed region has reward-weighted mass $O(a B/\sqrt L)$ by (1), and rewards are bounded. Substitute $z'-z=((1-1/k)^{-1/2}-1)z+(a-Y)/\sqrt{L-a}$; terms from the first summand in the second moment cost $O(B^2/k+B a/\sqrt L)$. Also $|z'-z|\lesssim L^{-1/2}$.

### Unperturbed residual

Put $p=f'_{\ell-\tau}(z)$ and $v=S_{\ell-\tau}'(z)$, taking $S=0$ for reoptimization. For the Gaussian move from $z$ at time $\tau$, the corresponding scaled first two moments are $-z/2+O(B/k)$ and $\sigma^2+O(B^2/k)$; the scaled absolute $(2+2\gamma)$-moment is $O(k^{-\gamma})$. Therefore Taylor expansion using (18) and the Hölder bounds gives
$$
 k\big(\mathbb E f_{\ell-\tau}(z')-P_\tau f_{\ell-\tau}(z)\big)
       =p\big[z+\sqrt L(1-\mathbb E Y/a)\big]+O(L^{-\gamma} B^{2+2\gamma}).
$$
In (13), $k\int_0^\tau P_r G_{\ell-r}(z)\,dr=G_\ell(z)+O(B^2/k)$: the center gives $e^{-r}G_\ell(z)$ exactly and the smoothing error is $O(r)$. Apply (14) as well. It follows that the unperturbed residual under reoptimization is $O(L^{-\gamma} B^{2+2\gamma})$, by its exact identities following (9). For optimization the restricted minimum is
$$
 \theta Q_\ell(z)+\frac{\kappa\sigma^2}{2}v^2
       -\mathcal C_\ell(z,p)+O(L^{-\gamma}B^{2+2\gamma}).                            \tag{19}
$$
Both the actual minimizer and that of (10) were localized, so taking this minimum of the expansion is justified. By (13),
$$
                 p-G_\ell'(z)=b_\ell(z)-v+O(\sqrt\tau+B\tau).
$$
In particular this difference is bounded. By (11), choosing $\theta_+>0$ and $\kappa_+>0$ sufficiently large (uniformly for the allowed $\sigma$), the main part of (19) is nonnegative up to the same error. Indeed $|b-v|^2\le2 b^2+2 v^2$. For $\theta_->0$ small enough and $\kappa_-<0$ sufficiently negative it is nonpositive up to that error by $|b-v|^2\ge b^2/2-v^2$. Denote the two resulting corrections by $S^+$ and $S^-$, respectively.

### Sign of the barrier

For clarity we detail the effect of (17). Its space derivative at the old scale changes the slope in the action term (10) by $\eta K L^{-\gamma}P'(z)$. Taylor expansion of (17) directly in (8), using (18), adds the scale term $\eta K L^{-\gamma}\gamma(P-C_3)$ and the drift and variance terms $\eta K L^{-\gamma}(zP'/2+\sigma^2 P''/2)$ beyond that action term. All errors here are $o(1) K L^{-\gamma} B^{2+2\gamma}$ as $L\to\infty$ for fixed $K,C_3$, uniformly in the band. In detail: the scaled third absolute moment is $O(L^{-1/2})$ by (18) and the pointwise jump bound; $P'''$ is bounded. The second-moment error after division by $B^{2+2\gamma}$ is $O((B/\sqrt L+a)/B^2)$ and the first-moment error $O((B+\sqrt L)/(k B))$. The scale factor changes by $L^{-\gamma}(\gamma/k+O(k^{-2}))$; replacing $P(z')$ by $P(z)$ there uses the $O(1/\sqrt L)$ jump. These estimates give the asserted uniformity.

For optimization, now minimize (10) with the changed slope; both minimizers are still localized. The change in $-G_\ell^*$ has first derivative $-(G_\ell^*)'(p)$ and error at most $C K^2 L^{-2\gamma} B^{2+4\gamma}$ by uniform Lipschitz continuity of that derivative. For reoptimization the action term is linear with slope $-z$. Thus, up to these errors, the added residual is
$$
 \eta K L^{-\gamma}\left[\gamma(P-C_3)+b_0P'+\sigma^2P''/2\right],
$$
where $b_0=z/2-(G_\ell^*)'(p)=-z/2+O(1)$ by the bounded difference above, or $-z/2$ for reoptimization. Before subtracting $\gamma C_3$, the bracket is $-|z|^{2+2\gamma}+O(B^{1+2\gamma})$. Choose $C_3$ so it is at most $-c_3 B^{2+2\gamma}$ after subtraction. Choose $K$ large to dominate the original error in (19) and its reoptimized analogue. Take $\varepsilon$ small and $L$ large to absorb the quadratic error, whose ratio to $K L^{-\gamma} B^{2+2\gamma}$ is $O(K(B/\sqrt L)^{2\gamma})$, and the other errors. Thus the **lower** trial $A-S^+$ with $\eta=-1$ has nonnegative residual; the **upper** trial $A-S^-$ with $\eta=1$ has nonpositive residual. For reoptimization the analogous two signs hold with $S=0$.

One extra lower comparison will be useful. Use the trial $c_0 z^2/2+c_0\sigma^2\ell/2$ in place of $A-S^+$, where $c_0$ is the lower slope in §3. Its unperturbed minimum residual is bounded below, up to the same error, by
$$
      -c_0\sigma^2/2+c_0\sigma^2/2+z(c_0z)/2-(c_0 z)^2/(2c_0)=0,
$$
using (18) directly and $G_\ell^*(p)\le p^2/(2c_0)$. Apply this last quadratic bound also at the changed slope in (17): its derivative at $c_0 z$ is $z$, giving the same bracket with $b_0=-z/2$. Hence the extra lower trial has nonnegative minimum residual with $\eta=-1$.

## 7. Boundary comparison and accumulated loss

For $\varepsilon\sqrt L\le |z|\le2\varepsilon\sqrt L$, the actual regrets in (9) differ from $G_\ell(z)$ by at most $O(1+\ell)$ by (7), since the current load is $q(1+z/\sqrt L)$ and $kq^{d/(d+1)}\asymp L$. By (12) and the boundedness of the potential $Q$ in the exponential, the unperturbed trials differ from $G_\ell(z)$ by at most the same order, with a one-sided upper bound for the extra lower trial since $c_0 z^2/2\le G_\ell(z)$. On that band the absolute barrier in (17) is at least a constant times $K\varepsilon^{2+2\gamma} L$ for sufficiently large $L$, so the trial comparisons hold there.

Choose $L_0$ sufficiently large, independent of $s$, for all these estimates. On $L_0\le L\le2L_0$ in the doubled band all comparisons hold with an additional fixed negative constant on lower trials and positive constant on upper trials: the actual regret is between zero and $\mathcal H(k,x)=O(L)$ and every trial is bounded there. Constants leave the residual unchanged. Induct in $k$ over $L>2L_0$ throughout the band, using the signed residuals in the interior. For upper comparisons the minimizing restricted action is available, or the prescribed reoptimization action stays in the enlarged band. For lower comparisons, an offer leaving that band on acceptance must have $Y\ge\varepsilon L/2$ by (8); that action alone loses at least $\varepsilon L/2-M$, plus nonnegative continuation regret. The rejection successor lower bound is at most $C\varepsilon^2 L+O_K(1+\ell)$ by (9), (12), (17) and $S\ge0$, with $C$ independent of $\varepsilon$. Reducing $\varepsilon$ and then increasing $L_0$ if necessary, the outside action cannot lower the bound given by rejection. This justifies the restricted minimization for the lower comparisons as well. States of zero capacity are never needed in the interior comparison, and the nonnegativity used outside includes those states.

At unit initial capacity $\ell_*=\log(1/s)$, $z=0$ and $\mathcal H=H_n$. Barrier contributions are bounded there. The result for reoptimization is
$$
 H_n-D_n=A_{\ell_*}(0)+O(1)
       =\int_0^{\ell_*}\mathbb E_{Z\sim\pi}G_u(Z)\,du+O(1).                          \tag{20}
$$
Indeed $P_{\ell_*}g(0)$ is bounded, and replacing $P_r G_{\ell_*-r}(0)$ by the stationary expectation costs $O(e^{-r})$ by scaling one common standard Gaussian and using the uniform linear bound on spatial slopes. This also gives the $O(\log n)$ upper bound. The extra lower trial proves $H_n-V_n\gtrsim\log n$, since $\sigma^2\asymp1$ and $\ell_*=(\log n)/(d+1)+O(1)$. Combining with the offline estimate proves (4).

The other comparisons give
$$
 S^-_{\ell_*}(0)-O(1)\le V_n-D_n\le S^+_{\ell_*}(0)+O(1).
$$
By (15) this proves
$$
       c\int_0^{\ell_*}\mu_\ell\,d\ell-C
        \le V_n-D_n\le C\int_0^{\ell_*}\mu_\ell\,d\ell+C.                            \tag{21}
$$

## 8. Removing the Gaussian test functions

Write $X\preceq Y$ for $X\le C(1+Y)$ with a uniform constant and $X\sim_c Y$ for both directions. All functions used in this section have uniform Lipschitz bounds on their domains.

### The convolution kernel

Set $h=e^{-\ell/2}$ in this section and let $K$ be the density of the mixture of centered normals of variance $\sigma^2 u$ with mixing law $(1+u)^{-2}du$ on $u>0$. Set $K_h(t)=h^{-1}K(t/h)$ and
$$
 M(h)=h^{-2}\,\mathbb E_{Z\sim\pi}|(K_h*\phi)(hZ)-\phi(hZ)|^2 .
$$
Differentiation in §4 shows
$$
 b_\ell(z)=h^{-1}\big((K_h*\phi)(hz)-\phi(hz)\big)+O(h)
$$
uniformly in $z$. In fact the integral term in $A_\ell'$ uses the displacements $\sigma h\sqrt{e^r-1}\,G$ for standard normal $G$ at $hz$, with measure $h^{-1}e^{-r}\,dr$; substitute $u=e^r-1$. Beyond $r=\ell$ the formula for $A_\ell'$ places the missing mass at the displacement for $r=\ell$, through $P_\ell g$. Restoring the full mixture costs at most $C\int_\ell^\infty e^{-r}\sqrt{e^r-1}\,dr=O(h)$ by the Lipschitz bound. Thus
$$
            \int_0^{\ell_*}\mu_\ell\,d\ell\sim_c
                        \int_{\sqrt{s}}^1 M(h)\,\frac{dh}{h}.                         \tag{22}
$$

We show the last integral is equivalent in the same sense to that of $\beta_\phi(h)^2$. For $p_u$ the centered normal density of variance $\sigma^2 u$,
$$
       K(w)\lesssim(1+|w|)^{-3},\qquad
       K''=\frac{2}{\sigma^2}\left[-\delta_0+
                      2\int_0^\infty p_u(1+u)^{-3}du\right].                        \tag{23}
$$
The identity is distributional, by $\partial_u p_u=\sigma^2 p_u''/2$ and integration by parts. Both mixture densities in (23) are bounded at zero by integration against $u^{-1/2}$ and have the stated tail bound by substituting $u=w^2 v$ for $|w|\ge1$. Therefore convolution with a function of at most linear growth is legitimate, as is convolution with $K''$ (also by truncation against compact test functions). Both $K_h$ and the other normalized mixture reproduce affine functions.

### Two elementary local inequalities

Let $\beta_j=\beta_\phi(2^j h)$ and $L_j$ be a minimizing affine fit on $[-2^j h,2^j h]$. Then $\beta_j\le C$ by Lipschitz continuity. Put $D_j=\sum_{i=0}^j\beta_i$. For $I_j=[-2^j h,2^j h]$,
$$
       \|\phi-L_0\|_{L^2(I_j)}\lesssim (2^j h)^{3/2}D_j .
$$
Indeed $L_i-L_{i+1}$ has $L^2(I_i)$ norm at most $C(2^i h)^{3/2}(\beta_i+\beta_{i+1})$. The affine norm formula bounds its slope by $C(\beta_i+\beta_{i+1})$ and its intercept by this times $2^i h$. Sum these estimates on each larger interval.

Subtract $L_0$. The convolution of the remainder with either scaled mixture at $hx$ is bounded by
$$
            C h(1+|x|)^3\sum_{j\ge0}2^{-j}D_j .
$$
To check, in scaled coordinates use $(1+|x-y|)^{-3}\le(1+|x|)^3(1+|y|)^{-3}$ and sum over $|y|\le1$ and $2^{j-1}<|y|\le2^j$. On the latter the integral of $|\phi(hy)-L_0(hy)|$ is at most $C h 2^{2j}D_j$ by Cauchy–Schwarz. The direct (unconvolved) remainder at $hZ$ has second moment at most $C h^2\sum 2^{-j}D_j^2$, using the Gaussian density on the same annuli. Since $\sum 2^{-j}D_j^2\lesssim\sum 2^{-j}\beta_j^2$ by geometric convolution (multiply $D_j$ by $2^{-j/2}$), we have shown
$$
    M(h)\lesssim\sum_{j\ge0}2^{-j}\beta_j^2,\qquad
    h\|(K_h*\phi)''\|_{L^2([-h,h])}^2\lesssim\sum_{j\ge0}2^{-j}\beta_j^2 .            \tag{24}
$$
For the second inequality use (23), which contributes $h^{-2}$ times a difference of the direct and smoothed remainders.

Conversely, $\|\phi-K_h*\phi\|_{L^2([-h,h])}^2\lesssim h^3 M(h)$ by the positive lower density of $\pi$ on $[-1,1]$. On $[-\delta h,\delta h]$ the squared $L^2$ error of fitting the smooth part by its tangent at zero is at most $C(\delta h)^4 \|(K_h*\phi)''\|_{L^2([-h,h])}^2$, by integrating twice and applying Cauchy–Schwarz. For $0<\delta<1$ this yields
$$
          \beta_\phi(\delta h)^2\lesssim
           \delta^{-3}M(h)+\delta\sum_{j\ge0}2^{-j}\beta_\phi(2^j h)^2.                 \tag{25}
$$
Integrate (24)–(25) with $dh/h$ from $\sqrt s$ to 1. A fixed shift by $\delta$ changes the integral of bounded $\beta^2$ by at most $O(|\log\delta|)$; shifts by $2^j$ change it by $O(j)$, summable with the geometric weights. Choose $\delta$ fixed small enough to absorb the last term of (25). This proves the asserted integral equivalence.

### Back to the CDF

On a fixed neighborhood of zero the inverse of $\phi$ is
$$
                     \psi(w)=m(s/(1-w))/m(s)-1 .
$$
The optimal affine fit of any uniformly increasing bi-Lipschitz function on a centered interval has slope between the lower and upper slope bounds: its slope is the covariance with the input divided by the variance of the input, or equivalently a weighted average of secant slopes using two independent uniform arguments. Consequently $\beta_\psi(h)\lesssim\beta_\phi(C h)$ for sufficiently small $h$: invert the best fit to $\phi$ on $[-Ch,Ch]$ and change variables $w=\phi(v)$, taking $C$ large enough to cover the smaller interval under inversion. The reverse estimate follows identically. The fixed shifts and bounded upper intervals cost $O(1)$ after integration, as above; all comparisons can be restricted to small intervals inside the common domains.

Replacing $1/(1-w)$ by $1+w$ changes $\psi$ by $O(w^2)$ by the normalized slope bounds. Further,
$$
 \frac{m(s(1+w))}{m(s)}-1
   =\frac{sF(s)}{m(s)}(F_s(w)-1)+O(w^2),
$$
because the remaining integrand is $t-s$ against $dF(t)/m(s)$ on the oriented size interval. The prefactor is uniformly bounded above and below. Each $O(w^2)$ term changes $\beta$ by $O(h)$, square integrable in $dh/h$. The CDF profiles are uniformly Lipschitz on $[-1/2,1/2]$ by (1), so changing the fixed upper endpoint to $1/2$ costs only $O(1)$. This completes (3) by (21)–(25). The constants in (3) do not depend on $n$, so the criterion applies to the entire sequence or to any chosen subsequence without changing constants.

## 9. A sharp pointwise rate and an all-horizon family

Under (5), the derivative of $F_s$ on $[-h,h]$ differs a.e. from $A s^d/F(s)$ by $O(h+(\log(1/s))^{-1/2})$, uniformly for $0<h\le1/2$. Integrate once and fit the resulting line; (2) stays bounded. In the same way, a relative density modulus $|f(s(1+v))/f(s)-1|\le C[\omega(|v|)+\omega(s)]$ with nondecreasing $\omega$ and $\int_0^1\omega(t)^2dt/t<\infty$ suffices when a positive representative is available. In fact $\omega(s)^2\log(1/s)$ is then bounded. Only the square of the modulus is required.

For the converse consider the regularly varying examples used for thin transitions in [the 2020-class counterexample, §8](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/theorem.md). We give a self-contained scale check. Let $d\ge2$, $s_j=2^{-j}$, $j\ge1$, and let $\theta$ be a smooth nondecreasing step, zero on $(-\infty,0]$ and one on $[1,\infty)$. For $s_j\le t<2s_j$ take the unit-reward density
$$
 f(t)=A t^{d-1}\left[1+\delta_j\theta((t-s_j)/s_j^2)
                                    \theta(4(7/4-t/s_j))\right],
$$
extend to $t\ge1$ by $A t^{d-1}(1-\theta(t-1))$, and normalize. Let $\delta_j\ge0$ tend to zero and be bounded by $1/(32(1+\|\theta'\|_\infty))$. The density is continuous, and nondecreasing near zero since the rising term helps and the falling derivative costs at most $8\delta_j\|\theta'\|_\infty$ in units of $A t^{d-2}$.

**For this family, bounded gaps over all horizons hold exactly when $\sup_j j\delta_j^2<\infty$.** Sufficiency is (5). Conversely suppose the displayed supremum is infinite. Take $n_j=\lfloor1/m(s_j)\rfloor$ along a subsequence on which $j\delta_j^2\to\infty$. At these horizons $s/s_j=1+O(s_j^{d+1})$ by (1) and the floor. For $|v|\le h\le1/16$,
$$
        F_s(v)=1+\frac{A s^d}{F(s)}(v+\delta_j v_+)
                       + O(h^2+\delta_j s).
$$
Indeed the preceding bump has ended before this neighborhood and the current bump is at its plateau on the right except for a scaled strip of width $O(s)$ where the relative height error is at most $\delta_j$. The factor $(1+v)^{d-1}$ contributes $O(h^2)$ after integration. The hinge $v_+$ has $\beta$ equal to $1/\sqrt{24}$ on every symmetric interval: its even part is $|v|/2$ and its odd part already linear. Hence $\beta_{F_s}(h)\gtrsim\delta_j$ on $\sqrt s\le h\le c\delta_j$ with $c$ fixed sufficiently small. This interval has logarithmic length comparable to $j$ since $\delta_j\ge j^{-1/2}$ along the chosen subsequence for large $j$. Thus $E_{n_j}\gtrsim j\delta_j^2$ and the gaps are unbounded.

In particular $\delta_j$ proportional to $j^{-\alpha}$ for $0<\alpha<1/2$ gives $f(t)=A t^{d-1}(1+O((\log(1/t))^{-\alpha}))$, yet $V_{n_j}-D_{n_j}\asymp j^{1-2\alpha}$: the matching upper estimate follows from the same line fit with modulus $O(h+j^{-\alpha})$. This is sharpness of a sufficient rate, not a necessity of that rate for every distribution.

## 10. Context and diagnostics

Primary sources checked 13 December 2026. [Arlotto and Xie, 2020](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) obtain logarithmic upper bounds under their typical conditions and pose the bounded online and offline questions in §9. [Arlotto, Kuo and Xie, 2026, §4](https://arxiv.org/pdf/2611.37827#page=9) concern fluctuations under quantitative inverse elasticity control. [Jiang and Zhang](https://arxiv.org/abs/2012.07933) treat more general resource models and heterogeneous rewards. [Chen, Chen, Wang and Zhang, 30 November 2026, Theorem 4.1](https://cc8029.github.io/papers/chen_chen_wang_zhang_resource_allocation_26.pdf#page=15) give a common logarithmic expansion on compact interior load sets; the fixed budget here forces load to the boundary. The preceding repository results on regular tails and thin transitions motivate this comparison. Formula (20) is a bounded-error expansion, not a claim of an exact limiting constant, and (3) compares orders up to additive constants, not a leading coefficient. The thin-transition packet gives sharper constants in its special setting. This proof requires neither of those results as an analytic input. No priority claim, formal verification or external review is implied.

Run **python3 -IB verify.py** and compare **replay.txt** for exact finite checks. These cannot verify the asymptotic comparison on their own.

