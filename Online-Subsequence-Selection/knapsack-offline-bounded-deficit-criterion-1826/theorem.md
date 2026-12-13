# When is the offline smallest-fit bound within a constant?

**Abstract.** Take iid positive sizes with unit rewards and a fixed budget. The deficit between the deterministic expected-budget upper bound and the expected offline optimum is bounded for all horizons if and only if the inverse size-weighted CDF passes a one-sided width test at its own fluctuation scale. The criterion allows atoms and gaps. A dyadic version compares growth rates even when the deficit spikes at exceptional horizons. Under a one-sided decay condition on the ordinary CDF the test reduces to a lower mass bound on intervals of length proportional to $t^{3/2}$. The general proof also permits iid random packets of dependent offers with bounded total reward.

## 1. The scalar test

There are $n$ iid strictly positive sizes $W$ and capacity one, after a fixed rescaling. Absence is allowed, contributing zero; all CDFs and truncated moments below count only present offers. Every packed item earns one. Let $P_n$ be the largest feasible count after seeing all sizes and $P_{f,n}$ its fractional relaxation. Let $H_n$ be the optimal expected count subject only to an **expected** size constraint of one: each offer of size $t$ can be selected with any probability $b(t)\in[0,1]$. Equivalently, maximize $n\mathbb E b(W)$ subject to $n\mathbb E[W b(W)]\le1$. This is a deterministic upper bound, not an online algorithm. Set
$$
                      \Delta_n=H_n-\mathbb E P_n .
$$
If sizes are bounded away from zero the question is trivial, so assume $F(t)=\Pr(W\le t)>0$ for every $t>0$.

Use the weighted CDF $m(t)=\mathbb E[W1_{\{W\le t\}}]$. For $0<v\le m(1)$ define
$$
 y(v)=\inf\{t:m(t)\ge v\},\qquad
 g(v)=\frac1{y(v)},\qquad Q(v)=\int_0^v y(w)\,dw,\qquad
 A(v)=\sqrt{Q(v)/v}.                                                   \tag{1}
$$
Here $Q$ is the second size moment accumulated up to weighted mass $v$, with linear interpolation across an atom. Indeed $y$ maps Lebesgue measure on $(0,m(1)]$ to the weighted size measure restricted to $(0,1]$, by the inverse relation. For $n$ sufficiently large,
$$
                  H_n=n\int_0^{1/n} g(w)\,dw .
$$
The fluid rule takes sizes below $y(1/n)$ and splits any boundary atom to fill the expected budget. In particular $H_n=nF(y(1/n))$ for continuous $F$, but this unsplit formula need not hold for atoms.

For small positive $v$ put
$$
                   \Xi(v)=A(v)\big[g(v)-g(v(1+A(v)))\big].             \tag{2}
$$

**Theorem 1.** The following are equivalent:
$$
                 \sup_n\Delta_n<\infty
                  \quad\Longleftrightarrow\quad
                 \limsup_{v\downarrow0}\Xi(v)<\infty.                  \tag{3}
$$
More precisely, for every sufficiently large positive integer $N$,
$$
 \sup_{1/(2N)\le v\le 1/N}\Xi(v)
       \ \lesssim\ 1+\max_{N\le n\le2N}\Delta_n
       \ \lesssim\ 1+\sup_{1/(4N)\le v\le2/N}\Xi(v).                     \tag{4}
$$
The constants in (4) are absolute; how large $N$ must be can depend on the fixed law. Both statements hold with $P_{f,n}$ in place of $P_n$. In (3) one may replace the inner multiplier $1+A(v)$ by $1+c A(v)$ for any fixed $c>0$.

In particular, if $b(x)\ge1$ has bounded ratios on pairs of large arguments within a factor of two, $\Delta_n=O(b(n))$ is equivalent to $\Xi(v)=O(b(1/v))$. This follows by taking blocks in (4), using the ratio condition a bounded number of times. There is no claim that the two quantities at a **single** specified horizon and mass must be comparable.

**Corollary 2.** Assume for some $\theta,q\in(0,1)$ that
$$
                      F(\theta t)\le q F(t)                           \tag{5}
$$
for all sufficiently small $t>0$. Then $\sup_n\Delta_n<\infty$ if and only if there are constants $C,c>0$ such that for all sufficiently small $t>0$,
$$
                  F(t+C t^{3/2})-F(t)\ \ge\ c\sqrt t\,F(t).             \tag{6}
$$
There is no smoothness or absolute-continuity assumption. In particular the left endpoint of this increment is excluded even for an atom.

## 2. More general model and definitions

Theorem 1, including (4) and the change of multiplier in (3), also holds in the following model. Each of $n$ independent copies of the same packet contains almost surely finitely many pairs $(W_j,R_j)$ of positive size and reward, with total packet reward at most one. Empty packets are allowed. The number and contents within a packet can be arbitrarily dependent. There is no constraint of choosing at most one offer per packet. All offers in all packets are available against the single total capacity one. A different fixed positive bound on total packet reward is handled by normalizing rewards.

Now $P_n$ and $P_{f,n}$ denote optimal integral and fractional offline **rewards**, and $H_n$ maximizes the expected total reward subject only to expected size at most one. Selection probabilities may depend on the packet. Conditional averaging makes information from other packets unnecessary for this relaxation. Define the size per unit reward $T_j=W_j/R_j$, and
$$
                 Y(t)=\sum_{j:T_j\le t} W_j,\qquad m(t)=\mathbb E Y(t).
$$
As before assume $m(t)>0$ for every positive $t$, since if all ratios are bounded away from zero the fluid reward is bounded. Notice $Y(t)\le t$.

Define $y,g$ by (1) using this $m$. To specify $Q$ for packets, for $v\in(0,m(1)]$ put $t=y(v)$ and let $Y_v$ include all sizes at ratios below $t$. Add **all** sizes tied at $t$ if a uniform auxiliary mark for this packet is at most
$$
             \frac{v-m(t-)}{m(t)-m(t-)}
$$
when the denominator is positive. At zero denominator the tie contributes zero almost surely. The mark is independent of the packet, common to all ranks $v$ in that packet and independent across packets. Set $Y_0=0$. Then
$$
        \mathbb E Y_v=v,\qquad Q(v)=\mathbb E Y_v^2,\qquad
        A(v)=\sqrt{Q(v)/v}.                                             \tag{7}
$$
For a single offer with unit reward (7) agrees with (1); in the general model it includes the cross terms within a packet and replaces the integral formula for $Q$. Use (2) unchanged. The tie splitting defines an interpolation for analysis, not extra randomness in the actual offline optimization.

Here are elementary facts used below. The interpolation is nondecreasing in $v$ and $Y_v\le y(v)$. At any fixed $t\le1$, $Y_{m(t)}=Y(t)$ almost surely, since the left side is at most the right side and their expectations agree. For $0\le v\le w\le m(1)$,
$$
 0\le Q(w)-Q(v)\le 2y(w)(w-v)\quad(w>0).
$$
In particular $Q$ is continuous and nondecreasing. Also
$$
 A(v)^2\le y(v)\to0,\qquad
 \frac{v}{A(v)^2}=\frac{v^2}{Q(v)}\le\Pr(Y_v>0)\to0 .                   \tag{8}
$$
The probability tends to zero because almost surely a finite packet has no ratios arbitrarily near zero. Finally for $v\le w\le 2v$, $A(w)\ge A(v)/\sqrt2$ by monotonicity of $Q$. No monotonicity of $A$ itself is required.

For a fixed $c>0$ define $\Xi_c$ as in (2) with the inner multiplier $1+cA(v)$. If $\Xi_c$ is bounded, so is $\Xi_{c'}$ for any other $c'>0$: start at $v$, advance from each rank $w$ to $w(1+cA(w))$ until reaching or passing $v(1+c'A(v))$. For small $v$ each starting rank is in $[v,2v]$; each step is at least $cvA(v)/\sqrt2$, and the corresponding drop of $g$ is $O(1/A(v))$. Only boundedly many steps are needed. This proves the last variant of (3) once (4) is shown.

## 3. Exact deficits in price space

For price $z>0$ set $p(z)=m(1/z)$ and $S(z)=\sum_{i=1}^n Y^{(i)}(1/z)$ for iid packets. A fixed offer of reward $R$ and size $W$ contributes its size to the price integral up to $z=R/W$, giving total reward $R$. Sorting by increasing size per reward and splitting the last offer if necessary gives
$$
 P_{f,n}=\int_0^\infty\min(1,S(z))\,dz,\qquad
 H_n=\int_0^\infty\min(1,n p(z))\,dz .                                \tag{9}
$$
Indeed any feasible fractional solution contributes at most the displayed integrand at each price, and sorting attains it simultaneously. The expected-budget case uses the same argument on the expected mass measure, splitting a tie in the needed proportion; if all offers fit in expectation, take all. All integrals are finite since the total reward is at most $n$. When $1/n\le m(1)$, integrating the inverse relation gives $H_n=n\int_0^{1/n}g(v)\,dv$, also for packets. Rounding down the one split offer in the fractional solution gives $0\le P_{f,n}-P_n\le1$.

Write
$$
 D(z)=\min(1,n p(z))-\mathbb E\min(1,S(z))
     =\begin{cases}
       \mathbb E(S(z)-1)_+,&np(z)\le1,\\
       \mathbb E(1-S(z))_+,&np(z)\ge1 .
       \end{cases}                                                     \tag{10}
$$
Thus $0\le\Delta_n-\int D\le1$. The prices $z<1$ cost at most one. For $z\ge1$ with $p=p(z)$, $S(z)$ is a sum of independent copies of $Y_p$, each at most $1/z$. Also, for $0<v<w\le m(1)$,
$$
 \operatorname{Leb}\{z\ge1:v\le p(z)<w\}=g(v)-g(w).                       \tag{11}
$$
This exact half-open convention keeps the full length of any flat part at the lower rank, not the upper.

## 4. Necessity: an inverse interval forces a gap

Let $v\downarrow0$, $A=A(v)$ and $n=\lceil1/v\rceil$. Consider prices in (11) for $w=v(1+A)$, discarding those below $128/A$. For each remaining price $z$,
$$
      1\le np\le1+2A,\qquad A^2/2\le\operatorname{Var}S(z)\le2A^2.       \tag{12}
$$
In fact $1\le nv<1+v$ and $v=o(A^2)$ by (8). The variance is $nQ(p)-np^2$, with $nQ(p)\ge nQ(v)\ge A^2$ and $np^2=O(v)$. For the upper bound $Q(p)-Q(v)\le 2(p-v)/z$ since $y(p)\le1/z$.

Here is an elementary uniform lower-tail argument, avoiding any continuity assumption. Write $Z=(np-S(z))/A=\sum Z_i$ with independent centered summands bounded by $1/128$ in absolute value. Then
$$
                   \mathbb E e^{64Z}\ge e^{256},\qquad
                   \mathbb E e^{128Z}\le e^{32768}.
$$
Indeed $e^x\ge1+x+x^2/4$ for $|x|\le1/2$. Using $\log(1+s)\ge s/2$ on $[0,1]$ gives the first bound from $64^2\operatorname{Var}(Z)/8\ge256$; for the second use $e^x\le1+x+x^2$ for $|x|\le1$. By Cauchy–Schwarz on $Z\ge3$,
$$
        \Pr(Z\ge3)\ge (e^{256}-e^{192})^2e^{-32768}=:c_0>0 .
$$
On this event $1-S(z)\ge A$. Thus $D(z)\ge c_0 A$ throughout the retained interval. The discarded length was at most $128/A$, so (11) gives
$$
                        \Delta_{\lceil1/v\rceil}
                         \ge c_0(\Xi(v)-128).                           \tag{13}
$$
For $v\in[1/(2N),1/N]$ the indicated horizon is in $[N,2N]$. This proves the first half of (4).

## 5. Sufficiency: cover at a self-consistent scale

Set $u=1/n$ for $n$ large and write
$$
              X=\sup_{u/2\le v\le2u}\Xi(v).
$$
The following covering fact is useful. Let $I\subseteq[u/2,2u]$ be an interval of length at most $\delta u$, possibly a singleton, on which $A(v)\ge b>0$. Then
$$
  \operatorname{Leb}\{z\ge1:p(z)\in I\}
                 \le C\frac{X}{b}\left(1+\frac{\delta}{b}\right).        \tag{14}
$$
Indeed close the interval first, using continuity of $A$. Starting from its left endpoint, advance from $v$ to $v(1+A(v))$ until strictly past the closed right endpoint. Every start is inside the interval and steps are at least $ub/2$; by (11) each half-open step costs at most $X/b$. Going strictly past the endpoint covers any plateau there.

Choose $\delta\in(0,1)$ by
$$
               p_0=u(1-\delta),\qquad nQ(p_0)=\delta^2 .                 \tag{15}
$$
Existence and uniqueness follow from continuity, monotonicity of $Q$, $Q(0)=0$, $Q(u)>0$ and strict increase of $\delta^2$. We have $\delta\le A(u)\to0$. The sum of $n$ copies of $Y_{p_0}$ has mean $1-\delta$ and standard deviation at most $\delta$. Hence both expected positive excess and expected shortage relative to one are at most $2\delta$. By the monotone coupling this bounds $D(z)$ for **every** $z\ge1$: below rank $p_0$ use excess, above rank $u$ use shortage, and in between use excess at rank $u$, which equals shortage there. Thus all prices up to $16/\delta$ together cost $O(1)$, including $z<1$.

It remains to consider $z>16/\delta$. Write $p=p(z)$ and $q=nQ(p)$. Each summand in $S(z)$ belongs to $[0,1/z]$, so $q\le np/z$. Ranks $p=0$ contribute zero.

### 5.1. Ranks at or above $p_0$

For $np\ge1$, writing $r=np-1$, we have
$$
 \Pr(S(z)\le1)\le e^{-r^2/(2q)},\qquad
 D(z)\le\sqrt q\,e^{-r^2/(4q)}.                                         \tag{16}
$$
Use $e^{-x}\le1-x+x^2/2$ for $x\ge0$, independence and the exponential Markov inequality at parameter $r/q$. The second bound follows by Cauchy–Schwarz with the centered sum. For $p\ge2u$ the first already gives $D(z)\le e^{-z/4}$, with bounded integral.

For $p_0\le p<2u$ group the ranks by
$$
                   1+(j-1)\delta\le np<1+j\delta,\qquad j\ge0 .
$$
On each nonempty group $A(p)^2=q/(np)\ge\delta^2/2$. Each group thus costs $O(X/\delta)$ in price length by (14). Further,
$$
         q\le\delta^2+2n(p-p_0)/z\le\delta^2(1+(j+1)/8).
$$
For $j\ge2$, (16) gives $D(z)\lesssim\delta e^{-c j}$ for an absolute $c>0$, absorbing a square-root factor by decreasing $c$. For $j=0,1$ use $2\delta$. After summation the contribution is $O(X)$.

### 5.2. Ranks below $p_0$

Here $r=1-np>\delta$, and each summand in $S(z)$ is at most $b_0=r/16$. We use the power tail
$$
                     D(z)\le\sqrt q\left(1+\frac{r^2}{16q}\right)^{-4}. \tag{17}
$$
For $t>0$ the log moment generating function of the centered sum is at most
$$
                    \frac q{b_0^2}(e^{t b_0}-1-t b_0)
$$
by the positive Taylor coefficients of orders two and higher and $\log(1+x)\le x$. With $x=b_0r/q$ and $t b_0=\log(1+x)$, the exponent in the resulting upper-tail bound is
$$
 -\frac q{b_0^2}((1+x)\log(1+x)-x)\le -8\log(1+x),
$$
using $(1+x/2)\log(1+x)\ge x$ by differentiation. Cauchy–Schwarz now gives (17). If $p\le u/2$, then $r\ge1/2$ and $q\le1/(2z)$, so (17) is $O(z^{-9/2})$ and integrable.

On the remaining range $u/2<p<p_0$, split by $i\ge0$, $j\ge1$ into
$$
 b_i=\delta\,2^{-i},\qquad b_i^2/4<q\le b_i^2,\qquad
                         j\delta\le r<(j+1)\delta .
$$
Every rank group is an interval since $Q$ is nondecreasing. There $A(p)\ge b_i/2$, so its price length is $O(X\delta/b_i^2)$ by (14). Multiplying by (17) gives the summable majorant
$$
             C X\,2^i(1+j^2 4^i/16)^{-4}.
$$
This completes $\int D\lesssim1+X$, hence the second half of (4), because $[u/2,2u]\subseteq[1/(4N),2/N]$ for $N\le n\le2N$. This also proves (3).

## 6. Scalar CDF form

Assume unit rewards and (5). For $t=y(v)$,
$$
                        A(v)^2\asymp t.                                \tag{18}
$$
Indeed take $\theta_0=\theta/2$. Applying (5) just below $t$ gives $F(\theta_0t)\le q F(t-)$. Weighting by size cannot increase the fraction of mass in the lower segment, so $m(\theta_0t)\le q m(t-)\le qv$. At least $(1-q)v$ of weighted rank $v$ therefore has size at least $\theta_0t$, giving the lower bound in (18); the upper is (8).

If (6) holds, then for $t=y(v)$,
$$
   m(t+C t^{3/2})-m(t)\ge c t^{3/2}F(t)\ge c v A(v).
$$
Thus $y(v(1+cA(v)))\le t+C t^{3/2}$, and $\Xi_c(v)\le C$ by $A(v)\le\sqrt t$. This direction does not need (5).

Conversely suppose $\Xi(v)$ is bounded. At an arbitrary small $t>0$ take $v=m(t)$. Condition (5) gives
$$
  \theta t\le y(v)\le t,\qquad v\ge\theta(1-q)t F(t).
$$
By (18), $A(v)\gtrsim\sqrt t$, hence
$$
      1/y(v)-1/y(v(1+A(v)))\lesssim1/\sqrt t .
$$
Inverting gives $y(v(1+A(v)))\le t+C t^{3/2}$ for some fixed $C$. Therefore $m(t+C t^{3/2})-m(t)\ge v A(v)\gtrsim t^{3/2}F(t)$, which implies (6) since the weights in this increment are at most $2t$ for small $t$. This proves Corollary 2.

**Example: a full family of atomic laws.** Let $\alpha,d>0$, $t_j=j^{-\alpha}$ and $\Pr(W=t_j)=j^{-\alpha d}-(j+1)^{-\alpha d}$ for $j\ge1$. Then
$$
 F(t)=t^d(1+O(t^{1/\alpha})),\qquad
              \sup_n\Delta_n<\infty\ \Longleftrightarrow\ \alpha\le2 .
$$
The CDF estimate follows by enclosing $t$ between successive sites, and implies (5). For $\alpha\le2$, expand $(t+C t^{3/2})^d/t^d=1+d C\sqrt t+O_C(t)$ and take $C$ large to dominate the two relative $O(\sqrt t)$ errors. This gives (6). For $\alpha>2$ the gap $t_{j-1}-t_j\sim\alpha t_j/j$ is much larger than $t_j^{3/2}$, so (6) fails at $t_j$.

## 7. Comparison and limits

* The expected-budget upper bound is the classical [Bruss–Robertson](https://doi.org/10.2307/1427625) benchmark in the continuous scalar case. See [Steele](https://arxiv.org/abs/1510.00843), [Bruss's survey](https://arxiv.org/abs/2007.05358), and [Rogers](https://doi.org/10.1017/jpr.2022.122) for extensions and the pathwise linear-program viewpoint. The criterion above concerns the **additive converse**, not that upper inequality.
* [Arlotto–Xie (2020), p. 190, §9 after (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) ask about a bounded gap between the expected offline solution and its deterministic upper bound for “most” continuous laws. Theorem 1 gives an iff test rather than a meaning of “most.” In their 2020 typical class, boundedness also follows from [the earlier Theorem B (6)](https://github.com/blakestone-x/math/blob/67b946e367d990eb3e4ad7edbc4bce047acf1213/Online-Subsequence-Selection/fixed-budget-knapsack-logarithmic-boundary-1774/theorem.md). Neither the present deficit nor its boundedness is a comparison of the prophet with an online policy.
* The model here is one fixed law repeated independently across periods. The auxiliary uniform marks are only a way to define nested partial masses and their moments; resampling ties independently for each price is not used. No priority claim is made. Searches on 2026-12-13 included smallest-fit moment comparisons, stochastic knapsack, weighted quantiles and converses to the Bruss–Robertson–Steele inequality; the literature search was not exhaustive.
* Run `python3 -IB verify.py` and compare with `replay.txt` for finite rational checks on atomic and dependent-packet examples. They do not substitute for the analytical bounds.

