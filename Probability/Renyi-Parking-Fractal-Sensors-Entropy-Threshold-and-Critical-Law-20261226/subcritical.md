# A second transition below the entropy threshold

Independent proposed result for review, 26 December 2026. Consider the Poisson last-identity experiment with independent fair Cantor bits in fixed base $3<B<B_*=2^{11/4}$. This note determines the exponential decay in the number of digits for every exponentially growing list budget, including a single guess. A second transition occurs at $B\simeq3.42346829$. The reason is that two of the seven digit pairs permit no earlier competing correction in the coordinatewise partial order.

## The exponent

Let $H=(11/4)\log2$, $n=\lfloor\log_B\lambda\rfloor$, and let $S_K(\lambda)$ be the optimal probability of including the winning point in a list of at most $K$ names. Suppose $\log K/n\to R\ge0$. Use natural logarithms and put

$$
 \chi(t)=-\log\left(\tfrac14(B/4)^t+\tfrac34(B/8)^t\right)
       =t\log(8/B)+\log4-\log(3+2^t).
$$

**Theorem.** Uniformly in the fractional phase in the sense of arbitrary sequences,

$$
 \lim_{\lambda\to\infty}-\frac1n\log S_K(\lambda)
 =\beta_R(B):=\max_{t\ge0}
      \frac{\min\{\chi(t),\log4\}-tR}{1+t}. \tag{1}
$$

This is positive exactly when $R<H-\log B$. For one name, $\beta_0$ is continuously differentiable with a change of second derivative at

$$
 B_c=\frac8{(3+2^{t_c})^{1/t_c}}\simeq3.4234682940,\qquad
 \log(3+2^{t_c})-\frac{t_c2^{t_c}\log2}{3+2^{t_c}}
       =\frac{t_c\log4}{1+t_c},
 \quad t_c\simeq2.59309448.
$$

Above $B_c$ the usual tilted digit frequencies attain the exponent. Below it the matching lower bound begins with a positive fraction of digits restricted to $(-1,0)$ and $(0,-1)$ before tilting the remaining frequencies. The decoder itself uses a posterior score.

## Proof

Write $\nu$ for the law of $D=\sum_{j\ge1}B^{-j}v_j$ where $v_j$ ranges independently over

$$
 A=(-1,0),\quad C=(-1,1),\quad A'=(0,-1),\quad C'=(1,-1),
 \quad (0,0),\quad (1,0),\quad (0,1).
$$

Zero has probability $1/4$ and each other digit $1/8$. An overall fixed positive multiplier on $D$ only rescales $\lambda$. For a rate $r$ of intensity $dr$, independent uniform split $V$, and independent exponential clock of rate $r$, put $\zeta=r(V,1-V)$ and $Y=D+\zeta/\lambda$. Let

$$
 F_u(y)=\int_{z_i<y_i,\ i=1,2}
       \frac{\exp(-\lambda u\|y-z\|_1)}{\|y-z\|_1}\nu(dz),\qquad
 f_u=F_u/F_0 .
$$

The observed intensity is $\lambda F_0(y)\,dy$ and $f_u$ is the conditional chance of exceeding time $u$. For the point winning the clock competition the independent split and noise retain their laws, and its rate has density $\int_0^\infty r e^{-rx-1/x}dx\le 2e^{-\sqrt{2r}}$, also bounded by one. The rate law of a point under the intensity restricted to times above one is $e^{-r}dr$, a probability measure. Denote these two single-point laws by $\Pr_{\rm win}$ and $\Pr_1$.

We use two decision bounds valid for $b\in(0,1)$ and $u>0$.

$$
 \begin{aligned}
 S_K &\le Kb+e^{-1/u}+\Pr_{\rm win}(f_u(Y)>b),\\
 S_K &\ge (4e)^{-1}\min\{Kb,\Pr_1(f_1(Y)\ge b)\}.
 \end{aligned} \tag{2}
$$

For the upper bound a listed winner at score $\le b$ has either exceeded $u$ or all times are at most $u$. Condition on all observed marks and use a union bound for the listed exceedances. For the lower bound take $F=\{f_1\ge b\}$, of intensity $M<\infty$, with $p=\Pr_1(F)\ge bM$. Independently keep each point in $F$ with probability $a=\min(1,K/(2M))$, with the zero case immediate. List all kept points if at most $K$ are kept. By insertion the expected number of kept points with clock above one, no other clock above one and fewer than $K$ other kept points is at least $a p e^{-1}/2$. Indeed the remaining process below time one has expected kept count at most $K/2$. At most one point contributes, giving (2). Randomization is allowed in a lower bound since some deterministic choice does as well.

### Upper estimate for the probability of finding a convincing mark

For the sampled digits put $P_j=\prod_{i=1}^j p_{v_i}$ with $P_0=1$ and

$$
 W_k=\log(B^kP_n/P_{n-k}),\qquad 0\le k\le n.
$$

The reversed increments $X=\log(Bp_v)$ satisfy $\mathbb E e^{tX}=e^{-\chi(t)}$. For fixed $0<t\le3$ we claim

$$
 \limsup_{n\to\infty}\frac1n\log
   \mathbb E_{\rm win} f_{1/n^2}(Y)^t
       \le -\min\{\chi(t),\log4\}. \tag{3}
$$

First control the numerator conditionally on the entire digit sequence. We may discard $r>n^4$ in (3) at superexponentially small cost, since $f\le1$. Uniformly,

$$
 \mathbb E_{\rm win}\left[
 \left(\frac{F_{1/n^2}(Y)}{\lambda P_n}\right)^3
 \mathbf1_{\{r\le n^4\}}\ \middle|\ D\right]\le n^{O(1)} . \tag{4}
$$

For candidates first differing after $n-k$ matching digits, $\lambda\|z-D\|_\infty$ is between positive constant multiples of $B^k$. This follows from $1-2/(B-1)>0$. For $k>l=\lceil 7\log_B n\rceil$ the normalized contribution is bounded by $C (8/B)^k e^{-cB^k/n^2}$, summable uniformly. The remaining cylinder, in coordinates $\lambda(z-D)$ and with masses divided by $P_n$, gives a measure $\eta$ of total mass at most $8^l$. At radii $0<s\le1$ it satisfies

$$
 \sup_x \eta(B(x,s))\le n^{O(1)}s^{8/11}.
$$

Indeed under scaling the cylinder is a translate and dilation by at least one of the original measure, times its total mass. Strong separation and maximum digit mass $1/4$ give the power $\log_B4\ge8/11$. The density of $\zeta$ is bounded by $C/\|\zeta\|_1$. Thus for $0<s\le1$

$$
 \mathbb E\eta(B(\zeta,s))\le
 C s^2\int\frac{\eta(dz)}{s+\|z\|_1}
 \le n^{O(1)} s^{1+8/11}
$$

by splitting the integral into dyadic annuli. Combining the expectation and uniform bounds gives

$$
 \mathbb E\!\left[(s^{-1}\eta(B(\zeta,s)))^3\right]
 \le n^{O(1)}s^{2/11}.
$$

Summing over dyadic $s$ by the triangle inequality in $L^3$ controls the local reciprocal potential. Distances above one contribute at most the total mass. This proves (4).

For the denominator fix a block length $L_0\ge2$. A block has a witness if its digit word admits an alternative block strictly smaller in both coordinates, in the lexicographic order separately on the two coordinate strings. Every tail of such an alternative remains strictly smaller by separation. The probability $q_{L_0}$ of no witness satisfies

$$
 q_{L_0}\le (L_0+3)4^{-L_0}. \tag{5}
$$

Indeed $(1,0)$ or $(0,1)$ has a strictly smaller digit $(0,-1)$ or $(-1,0)$. A zero digit before the end of a block also suffices. Choose $A$ or $A'$ to make one coordinate strictly smaller, with the tied coordinate made smaller subsequently by choosing its minimum value $-1$ where the actual next coordinate exceeds $-1$. At least one coordinate permits this. If $C$ occurs, its competitor $A$ forces all subsequent actual first coordinates to equal $-1$ to avoid a witness. Hence the remaining digits must lie in $\{A,C\}$. The case of $C'$ is reflected. For the first $C$ or $C'$ at position $i<L_0$ there are at most $2^{L_0}$ possible all-nonzero words. The remaining case begins with $L_0-1$ digits in $\{A,A'\}$. This proves (5).

If the first witnessed block ends at position $jL_0$, with $jL_0\le n-l$, a competitor cylinder has mass at least $c_{L_0}P_{jL_0}$ and lies below $Y$ at distance at most $C_{L_0}B^{-jL_0}$ on $r\le n^4$. Consequently

$$
 \frac{F_0(Y)}{\lambda P_n}\ge c_{L_0}e^{-W_{n-jL_0}}.
$$

Apply (4) and independence of the suffix beyond the block. With $J=\lfloor(n-l)/L_0\rfloor$ the moment in (3) is at most a superexponentially small error plus

$$
 q_{L_0}^J+
 C_{L_0}n^{O(1)}\sum_{j=1}^J q_{L_0}^{j-1}e^{-(n-jL_0)\chi(t)} .
$$

First take exponential rates in $n$, then let $L_0\to\infty$. Equation (5) gives (3).

### Matching lower estimate

Suppose $R<H-\log B$. Put $\beta=\beta_R(B)$. Let $t$ be the first maximizer in (1). Then $0<t<3$, $\chi(t)\le\log4$, and

$$
 c=\chi'(t)\ge R+\beta>0,\qquad
 c=R+\beta\quad\text{unless }\chi(t)=\log4 .
$$

Indeed the derivative of the uncapped objective has numerator $(1+t)\chi'(t)-\chi(t)-R$, strictly decreasing, positive at zero and negative at three, even at $B=3$ and $R=0$. The capped objective is strictly decreasing where the cap applies. The optimizer is therefore the earlier of the uncapped maximum and the first encounter with the cap, if any.

In (2) choose $b=\exp[-n(R+\beta)]$, $u=1/n^2$. Markov's inequality and (3) show $\liminf -n^{-1}\log S_K\ge\beta$.

For the opposite bound set $x=1-(R+\beta)/c\in[0,1)$, $j=\lfloor xn\rfloor$. Force the first $j$ digits to lie in $\{A,A'\}$ at probability cost $4^{-j}$. Every vertex in this prefix is coordinatewise minimal. A competitor differing there is larger in at least one coordinate by at least a constant times $B^{-j}$. Hence on a fixed compact region of strictly positive $\zeta$ it cannot contribute to the denominator for large $n$, since $n-j$ grows linearly.

On the remaining $n-j$ digits use the tilted probabilities proportional to $p_v e^{t\log(Bp_v)}$. Then the walk increments have mean $-c$. By the law of large numbers, with probability tending to one under this tilt,

$$
 W_{n-j}=-c(n-j)+o(n),\qquad
 \max_{k\le n-j}(-W_k)\le c(n-j)+o(n).
$$

The $o(n)$ bounds can for instance be taken of order $n^{2/3}$ by the maximal variance inequality. On a fixed compact region $\rho\le\zeta_i\le1/\rho$ of positive probability under the second test law, a fixed number of additional matching digits beyond $n$ gives $F_1(Y)/(\lambda P_n)\ge c_\rho>0$. For the normalized denominator, all scales beyond a fixed number cost at most $C_\rho\sum_{k\le n-j}e^{-W_k}$. The innermost fixed cylinder has bounded conditional expected contribution on this compact region by local integrability in $\zeta$ and bounded normalized mass. Thus with probability bounded below over the independent test point, $f_1(Y)\ge\exp[-n(R+\beta+\epsilon)]$ for any fixed $\epsilon>0$ and all large $n$.

Undoing the tilt and including the forced prefix costs

$$
 x\log4+(1-x)(\chi(t)-tc)=\beta
$$

in the exponential rate. Indeed $x>0$ only at the cap. Apply the lower bound of (2) with the last displayed score threshold and then let $\epsilon\downarrow0$. This proves (1) below the list threshold. Above and at that threshold use monotonicity in the list size and continuity from below, where the exponent decreases to zero.

### The second transition

For $R=0$ the uncapped maximizer and first contact with the cap agree when $\chi(t)=\log4$ and $(1+t)\chi'(t)=\log4$. Eliminating $\log(8/B)$ gives the equation for $t_c$ in the statement. Its left side decreases strictly from $\log4$ to zero and its right side increases strictly from zero. Direct substitution brackets $t_c$ between $2.59$ and $2.60$, with $3<B_c<4$. In the variable $a=\log(8/B)$ the uncapped maximizing $t$ increases strictly with finite positive derivative. The first cap contact decreases strictly near the crossing, with derivative $-t/\chi'(t)$. Thus the cap is active on the smaller-base side. Values and first derivatives match at the crossing because the uncapped objective is stationary there. Its second derivative in $t$ is strictly negative at stationarity, so Taylor expansion shows that restricting it to the cap-contact curve loses a nonzero quadratic term. The second derivatives in $a$ and hence in $B$ differ on the two sides.

## Finite checks

The accompanying [Python check](checks/verify_subcritical.py) uses the standard library. It enumerates all block words through length seven, compares the maximizing expression with a numerical grid, and cross-checks the exponential cost of the lower bound. The [output](checks/verify_subcritical.txt) records the results. These checks are separate from the proof.

The enumerations show $(L_0+2)4^{-L_0}$ for the probability in (5). In fact the words counted there can be classified exactly. If the first $C$ or $C'$ occurs at any position from one through $L_0$, the earlier digits lie in $\{A,A'\}$ and all later digits have the same minimal coordinate as that $C$ or $C'$. Such a word has no witness. Indeed, at the first change strictly decreasing either coordinate without increasing the other, the tied coordinate must still be decreased later, and it is already minimal at every later digit. This contributes $4^{-L_0}$ per possible first position. The remaining words have $L_0-1$ digits from $\{A,A'\}$ followed by one of $A,A',(0,0)$, contributing $2\cdot4^{-L_0}$. The upper bound in (5) is sufficient for the exponential asymptotic.
