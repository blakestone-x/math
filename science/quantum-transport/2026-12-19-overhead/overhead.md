---
title: "A linear pole overhead is necessary for inverse-square delay loss"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use the [normalized lossless rational switch class](../2026-12-19-delay/delay.md). Write $D$ for the peak proper delay, $d=2n$ for the determinant pole count with multiplicity, and $R$ for the achieved power fraction. Let $d_{\min}(\varepsilon)$ be the least count allowing $R\ge1-\varepsilon$ without a delay ceiling. Put
$$
 L=\log(1/\varepsilon),\qquad
 m=d-d_{\min}(\varepsilon),\qquad
 A=\frac{3(\pi^2-8)}8=0.70110165\ldots .
$$

**Proposed theorem.** Along any family with $R\ge1-\varepsilon$ and $\varepsilon\downarrow0$, a uniform bound $D\sqrt\varepsilon\le C+o(1)$ with $C^2>A$ requires
$$
 \boxed{\displaystyle
 \liminf \frac{m}{L}\ \ge\ \frac{2}{\pi^2}
       \log\frac{1}{1-A/C^2}>0.} \tag{1}
$$
If $C^2=A$, then $m/L\to\infty$. Smaller $C^2$ is impossible. Thus a bounded or even sublogarithmic number of extra poles cannot achieve the free-order delay rate. The [joint construction](../2026-12-19-delay/joint.md) makes $O(L)$ extra poles sufficient.

More precisely, whenever $m\to\infty$,
$$
 \boxed{\displaystyle
 \liminf\ \varepsilon D^2\big(1-e^{-\pi^2m/(2L)}\big)\ \ge\ A.} \tag{2}
$$
This includes $m=o(L)$, where it gives $D\gtrsim\sqrt{L/(\varepsilon m)}$. Without any divergence assumption,
$$
 D\gtrsim\frac{1}{\sqrt\varepsilon}
              \max\left\{1,\sqrt{\frac{L}{m+1}}\right\}. \tag{3}
$$
In particular at any bounded overhead the optimal delay has order $\sqrt{L/\varepsilon}$ even if one is free to change the fixed-order maximizing shape. For the matching upper bound there, use the maximizer at the minimum permissible count, whose [peak delay is known](../2026-12-19-delay/delay.md).

The argument quantifies the additional loss that a transition of finite speed forces **on top of** the unconstrained best loss at nearly the same order. Merely taking the larger of two separate loss bounds would miss (1).

## 1. A scalar improvement costing one order

The [scalar reduction](../2026-12-19-resonances/exact-switch.md) uses real rational probabilities $0\le W\le1$ of degrees at most $2n$, with positive mass $M$ and finite second moment. For clarity, the determinant of the switch is $(\det T)^2$ with $T$ its two-by-two unitary transmission block. The identity $T^{-1}=(T^\#)^{\mathsf T}$ by reflection shows that at each lower pole, the pole order of an entry of $T$ is at most the pole order of $\det T$, since the entries of $T^{-1}$ are analytic below and $T=(\det T)\operatorname{adj}(T^{-1})$. Thus a transmission probability $W$ has degrees at most $2n$. Denote by $R_n$ the scalar optimum of $R(W)=M/(2\sqrt3\,\sigma)$, with standard deviation $\sigma$ under $W/M$. Use the exact [fixed-order law](../2026-12-19-elliptic/optimum.md).

Set $H=\mathbf1_{[-1,1]}$ and
$$
 \mathcal E(W)=\int |x^2-1|\,|W-H|\,dx
    =\frac43-M+M\big(\sigma^2+\mu^2\big)
    \ \ge\ \frac43(1-R(W)), \tag{4}
$$
where $\mu$ is the mean under $W/M$. Indeed $\sigma^2=M^2/(12R(W)^2)$ and the minimum at fixed $R(W)$ occurs at $\mu=0$, $M=2R(W)$. These are exactly our switch normalization conditions, so equality holds for the original $W$.

Write $W=N/(N+P)$ with $N,P$ real nonnegative polynomials. For $0<a<1$ and $s=\pm1$, make the substitution
$$
 (N,P)\longmapsto
 \big((1-asx)^2N,\ (sx-a)^2P\big). \tag{5}
$$
Each use adds at most one scalar order. The result after cancellation remains between zero and one and has finite second moment since the ratio of the multipliers tends to $a^2>0$ at infinity. By
$$
 (sx-a)^2-(1-asx)^2=(1-a^2)(x^2-1),
$$
the error $e=|W-H|$ decreases pointwise almost everywhere. More precisely the error odds $e/(1-e)$ are multiplied by
$$
 v=\frac{\min\{(sx-a)^2,(1-asx)^2\}}
          {\max\{(sx-a)^2,(1-asx)^2\}}\le1 .
$$
After $k$ copies of the substitution, the gain in error is
$$
 e-e_k=\frac{e(1-e)(1-v^k)}{1-e+e v^k}. \tag{6}
$$
Exceptional points with zero denominators have measure zero. Further substitutions with either sign can only increase this gain. If a modified probability $W'$ uses $j$ substitutions, (4) yields
$$
 R_{n+j}-R(W)\ \ge \frac34\int |x^2-1|\big(|W-H|-|W'-H|\big)\,dx. \tag{7}
$$
The modified profile is only a scalar test function. It need satisfy no delay bound.

## 2. Speed at the two transitions

The [unitary column bound](../2026-12-19-delay/free.md) gives $|W'|\le D\sqrt{W(1-W)}$, hence $\arccos(2W-1)$ is $D$-Lipschitz. For each sign $s$, select $x_s\to 1$ positive with $W(s x_s)=1/2$ along our family. Such points exist by (4) with equality and $R\to1$. Indeed intervals on either side of $s$ arbitrarily close to it must contain values above and below $1/2$, respectively on the inner and outer intervals. The same observations and the speed bound imply $D\to\infty$, by testing values above $3/4$ and below $1/4$.

Put $\ell=\pi/2$, $b_s=D(x_s-1)$ and in the $s$ transition write
$$
 sx=x_s+u/D,\qquad |u|\le\ell.
$$
There, for either choice of $H$,
$$
 g(u)=\frac{1-\sin|u|}{2}\le e\le1-g(u),\qquad
 e(1-e)\ge\tfrac14\cos^2 u. \tag{8}
$$
Choose the parameter in (5) separately for each sign by
$$
 h_s=(|b_s|+\ell)/D,\qquad a_s=1-h_s .
$$
We have $h_s\to0$ so $0<a_s<1$ eventually. On this interval $|sx-1|\le h_s$, hence both factors $|sx-a_s|,|1-a_s sx|$ are at most $2h_s$. It follows that
$$
 1-v\ge\frac{(1-a_s^2)|x^2-1|}{4 h_s^2}
 \ge(1-o(1))\frac{|b_s+u|}{|b_s|+\ell},\qquad
 |x^2-1|=(2+o(1))\frac{|b_s+u|}{D}. \tag{9}
$$
The estimates are uniform even if $b_s$ is unbounded.

## 3. Finite and growing order increments

One substitution at the positive edge in (6)–(9) gives, with $b=b_+$,
$$
 D^2(R_{n+1}-R(W))\ge
 (1-o(1))\frac38\frac{\int_{-\ell}^\ell (b+u)^2\cos^2u\,du}{|b|+\ell}.
$$
The numerator integral is $\ell (b^2+\ell^2/3-1/2)$. Minimizing in $|b|$ proves
$$
 \boxed{\displaystyle
 \liminf D^2(R_{n+1}-R(W))\ge
 c_1=\frac{3\ell}{4}\left(\sqrt{4\ell^2/3-1/2}-\ell\right)
     =0.117213\ldots .} \tag{10}
$$
The same estimate holds separately at the negative edge. In particular a divergent $|b_s|$ forces divergence of this product.

For any integer increments $j\to\infty$, use $k=\lfloor j/2\rfloor$ copies at each edge. We show
$$
 \boxed{\displaystyle
 \liminf D^2(R_{n+j}-R(W))\ge A.} \tag{11}
$$
Take a subsequence approaching a finite lower limit. By (10) and its preceding estimate at either edge, both $b_s$ stay bounded. Pass to a further subsequence with $b_s\to B_s$. For almost every $|u|<\ell$, (9) gives $v^k\to0$ on the corresponding interval. By (8), $1-e\ge g(u)>0$, so (6) gives $e-e_k\ge g(u)-o(1)$ pointwise there. The intervals are disjoint eventually, and additions at the other edge can only improve the error. Fatou's lemma in (7) now gives the lower limit
$$
 \ge\frac32\sum_{s=\pm1}\int_{-\ell}^\ell |B_s+u|g(u)\,du
 \ge 3\int_{-\ell}^\ell |u|g(u)\,du
 =3\left(\frac{\pi^2}8-1\right)=A .
$$
The minimum of each integral is at $B_s=0$ by convexity and evenness. This proves (11) without any assumption on the growth rate of $j$.

## 4. Conversion to the overhead law

Write $d_0=d_{\min}(\varepsilon)$ and $\delta(t)=1-R_{t/2}$ for even $t$. The exact formula gives
$$
 \delta(t)=24(1+\pi\sqrt t)e^{-\pi\sqrt t}
                  \big(1+O(e^{-\pi\sqrt t})\big),\qquad
 X_0=\pi\sqrt{d_0}=L+\log L+\log24+o(1).
$$
Since $\delta(d_0)\le\varepsilon<\delta(d_0-2)$, one has $\log(\delta(d_0)/\varepsilon)=O(1/L)$. For $0\le p=O(L)$ even, Taylor expansion yields
$$
 \log\frac{\delta(d_0+p)}{\varepsilon}
 =-\frac{\pi^2 p}{2L}
   +O\!\left(\frac1L+\frac{p\log L}{L^2}+\frac{p^2}{L^3}\right).
 \tag{12}
$$
In particular $R_{n+1}-R(W)\le\varepsilon-\delta(d+2)\lesssim
 \varepsilon\min\{1,(m+1)/L\}$, using the trivial bound $\varepsilon$ if $m>L$. This proves (3) by (10).

If $m\to\infty$, choose $j\to\infty$ with $j=o(m)$. For $m=O(L)$, (12) gives
$$
 \varepsilon-\delta(d+2j)\sim\varepsilon\big(1-e^{-\pi^2m/(2L)}\big).
$$
For $m/L\to\infty$ both sides are asymptotic to $\varepsilon$ by monotonicity and testing (12) at arbitrarily large fixed multiples of $L$, rounded to even integers. Subsequence selection covers all $m\to\infty$. Now $R_{n+j}-R(W)\le\varepsilon-\delta(d+2j)$, proving (2) via (11). A bounded $D\sqrt\varepsilon$ already forces $m\to\infty$ by (3). Rearranging (2) proves (1).

One more quantitative form at bounded overhead follows by referencing $d_0-2$ directly. For fixed nonnegative even $m$,
$$
 \liminf\frac{\varepsilon D^2}{L}\ \ge\
 \frac{2 c_1}{\pi^2(m+4)} .
$$
Indeed $\varepsilon-\delta(d+2)\le\delta(d_0-2)-\delta(d_0+m+2)
\sim\varepsilon\pi^2(m+4)/(2L)$. The constants in the lower bounds have not been shown sharp.

## 5. The stronger entropy constant also transfers

Using the companion [boundary entropy argument](lower.md), (1), (2) and (11) hold with $A$ increased to **1.226**. The same reasoning transfers any lower bound on the cost of one local transition under that paper's compactness conditions.

Indeed, take the finite-lower-limit subsequence used for (11), including $b_s\to B_s$. Use coordinates $sx=1+t/D$. The rescaled profiles converge along a further subsequence locally uniformly to functions $W_s(t)$ with one-Lipschitz angles, by the speed bound. At $t=B_s$ their values are $1/2$ by the crossing condition. For each sign the integrated boundary entropy inequality of the companion proof passes to the limit on every fixed interval in $u$. This passage uses only the uniform speed and proper delay bounds, independently of the total scaled power loss. In particular
$$
 \int_{-c}^c\!\int_{\mathbb R}
   \frac{d(W_s(u)\Vert W_s(t))}{(t-u)^2}\,dt\,du<\infty
$$
for every fixed $c>0$, where $d$ is binary relative entropy. Choosing $c>|B_s|+1$ and using continuity near $B_s$ forces $0<W_s(t)<1$ for almost every real $t$.

At any fixed $t\ne0$ formula (5) gives
$$
 1-v\longrightarrow
 \frac{4(|B_s|+\ell)|t|}{(|B_s|+\ell+|t|)^2}>0 .
$$
Thus (6) removes the full limiting error almost everywhere, including outside the intervals used for (8). Apply (7) on $|t|\le T$ at both edges, then let $T\to\infty$. By Fatou's lemma the lower limit in (11) is at least
$$
 \frac32\sum_{s=\pm1}
 \int_0^\infty t[W_s(t)+1-W_s(-t)]\,dt .
$$
Each integral satisfies the local entropy lower bound in the companion proof after symmetrizing that limiting edge as there. In particular the symmetrized inequality follows directly from the two original finite-order inequalities by joint convexity and passage to the limit. This proves the transfer. Formula (10) is unchanged.
