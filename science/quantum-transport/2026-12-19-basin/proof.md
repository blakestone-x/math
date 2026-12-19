# Extending the local maximum across changes in band order

**Proposed computer-assisted theorem.** In the [local problem](../2026-12-19-local/frontier.md) the strict maximum persists throughout the closed sup-norm ball of radius **0.006**, two hundred times the previous certified radius. Specifically,
$$
 P\le P_0-0.010\,\|y-y_0\|_2^2\qquad(\|y-y_0\|_\infty\le0.006).
$$
The five coordinates are $y=(v,a,b,d,e)$ with $x=E-2v$, logits $v+x/2,v+x,a+bx,d+ex$ for hot, cold, A, B. The lead temperatures are 2 and 1. The chemical potentials of the leads are 0 and $v$. Each terminal has one mode. Use the whole energy line with $k_B=h=1$, reciprocal scattering and separate integrated zero particle and energy currents at the probes. The hot heat input is at most $Q_*=1.520925068455\ldots$, that of the maximum-power direct engine. The exact state and value $P_0=0.37038077406153\ldots$ are given by the stationary root of the local paper.

The earlier proof controls the Hessian along paths through nearby state and switch positions, with a fixed order of the switch endpoints. Here an occupation crossing can pass through a price crossing. We compare with the old routing at the new state, bounding the additional gain from moving the switches separately. Only the Hessian for a **fixed** schedule at the original state is needed.

## 1. Fixed schedule and prices

Take $h=y-y_0$ in the rest of this note and $\rho=.006$. Use prices
$$
 p_H=v-\lambda(2v+x),\quad p_C=0,\quad p_A=A+Bx,\quad p_B=C+Dx ,
 \qquad (A,B,C,D,\lambda)^\top=k_0+K h.
$$
Here $k_0$ is the stationary price and $K$ is the [new rational matrix](map.txt). Write $u_i$ for a logit, $F(u)=1/(1+e^u)$, $f_i=F(u_i)$ and $g_{ij}=(p_i-p_j)(f_i-f_j)$.

The [projection theorem](../2026-12-19-current-projection/README.md) and $\lambda>0$ bound power by $\lambda Q_*$ plus the integral of the maximum over the three pairings $HB+AC, HC+AB, HA+BC$, taking each edge's positive part. Let $J(h)$ instead add to $\lambda Q_*$ only the unmodified gains on the original selected bands, keeping every endpoint fixed. The root proof gives
$$
 J(0)=P_0,\quad J'(0)=0 .
$$
Indeed each moving-boundary term in the original first derivative vanishes at a tie. This holds for any choice of the price matrix. Compute $J''(0)$ by the [independent primitive formulas](../2026-12-19-local/review.md) on these fixed bands. We give matrix upper bounds on **twice** the Taylor remainder and **twice** the integrated gain from changing bands. Thus the final matrix bound applies to twice the power difference.

## 2. Fixed-band remainder

For an edge and either of its occupations, write the price difference as $p+r+k$ with $p$ its nominal value, $r$ linear in $h$, and $k$ quadratic, all evaluated at energy coordinate $x$. Here $k$ vanishes except on a hot edge, where $|k|=2|h_v K_5 h|$ and $K_5$ denotes the last row. Write the logit as $u+w$ with $u$ nominal and $w$ linear. For bounds $M_j$ on $|F^{(j)}|$ throughout the logit change, twice the absolute remainder past second order for this product is at most
$$
 \left(|p|M_3\delta/3 + \rho\|\nabla r\|_1 M_2\right)w^2
  + 4 M_1\delta\left(h_v^2/6+3(K_5 h)^2/2\right)\mathbf1_{\rm hot},
 \tag{1}
$$
where $\delta=\rho\|\nabla w\|_1$. Apply Taylor's theorem separately to each of the three price terms, using $|ab|\le a^2/6+3b^2/2$ on the last.

On cells of length at most $.1$ truncated to $[-120,120]$ the checker uses $g=F(1-F)$, with derivative bounds given by maxima or product bounds on $g,g|1-2F|,g|1-6g|$. It integrates $w^2$ exactly for that constant coefficient bound. Intervals are extended outwards at endpoints. The integrands in (1) are nonnegative.

For $s=|x|\ge120$, use $M_j\le e^{2-s/2}$ since every logit on the box has slope at least $1/2$ and intercept of magnitude at most two. The displayed data give $|p|,\|\nabla r\|_1\le10(1+s)$, $\|K_5\|_1<1$, $\delta\le1+s$ and $|w|\le(1+s)\|h\|_2$. Thus summing all four possible edges of the fixed schedule, both occupations and both tails, the extra matrix is bounded by $10^{-12}I$. Indeed $1000\int_{120}^\infty (1+s)^4 e^{2-s/2}ds<10^{-12}$ by integration by parts.

## 3. Which changes are possible?

Enclose the five prices independently with radii $\rho\|K_j\|_1$ on row $j$. For each edge the gain has its two possible roots at the price crossing and logit crossing. Its sign in both tails is the negative of the sign of the product of the slope differences. The [checker](basin.py) verifies these facts about the crossings on the entire enlarged box.

* Only $HB,AC$ have positive tails. Both of their roots are negative. Either order is allowed.
* The $HC$ logit crossing is zero and its price crossing is in $(20.3,26)$. Both roots of each of $HA,BC,AB$ are in $(.24,13.6)$ with the logit crossing first.
* On $[0,.13]$ and $[20.3,26]$ the first pairing strictly wins. On $[.24,13.6]$ the second strictly wins. These comparisons use 2,275 interval cells, comparing the sums of positive parts.

Outside $[0,26]$ all choices reduce to taking any positive gains of $HB,AC$. Within each remaining transition interval only $HB,AC,HC$ are positive. We can therefore charge individual edge changes for $HB,AC,AB$ and the two switches governed by $R=g_{HB}+g_{AC}-g_{HC}$ separately.

## 4. Single-edge change

At nominal logit crossing $c$ and price crossing $p$ on one of these three edges let $U$ and $V$ be the respective linear coefficient vectors of the logit difference at $c$ and the price difference at $p$. Let $\beta,\sigma$ be the actual differences of logit slopes and price slopes, both bounded away from zero. Let $C,H$ be the signed shifts in the two roots. Then
$$
 C=-U h/\beta,\qquad H=-(Vh+k)/\sigma .
$$
Use $X,Y$ for uniform bounds on $|C|,|H|$ obtained by the triangle inequality, row one-norms and $|k|\le2\rho^2\|K_5\|_1$ on the hot edge.

The set where a sign changes lies in the union of the two root displacement intervals. This remains true when the roots exchange order. Over either displacement interval bound the entire magnitude of the actual reward, allowing overlaps to be charged twice.

Over the first interval, let $G$ bound $g$ throughout the range of both actual logits and all intermediate logits on $[c-X,c+X]$. At displacement $s$ from $c$ towards the new crossing the occupation gap is at most $G|\beta|(|C|-s)$. The price gap is at most $L+|\sigma|s$ with $L$ a bound on the absolute price difference at $c$. Integrating from $0$ to $|C|$ shows that twice this gain is at most
$$
                 \frac{G}{|\beta|}(L+|\sigma|X/3)(Uh)^2.          \tag{2}
$$
Take $L$ from the nominal gap, the one-norm of the price gradient at $c$ times $\rho$, and the possible quadratic term.

Over the second interval use $G'$ analogously on $[p-Y,p+Y]$, $L'$ bounding the magnitude of the actual logit difference at $p$, and $D'$ bounding the absolute occupation difference throughout this interval. Doubling the integral with the factors exchanged gives the upper bound
$$
         \frac{\min(D',G'(L'+|\beta|Y/3))}{|\sigma|}(Vh+k)^2 .     \tag{3}
$$
The first alternative directly integrates the price triangle. For $HB$ bound the last square by $1.05(Vh)^2+21(2\rho\|K_5\|_1)^2h_v^2$. The other two edges have $k=0$.

## 5. Pairing changes and the final matrix

In $[.13,.24]$ take $W=R$ and in $[13.6,20.3]$ take $W=e^{x/2}R$. The checker verifies opposite signs at each pair of endpoints and a strictly signed derivative throughout, with absolute value bounded below by $m>0$ in each interval. At the later change it first collects the coefficients of $(f_H,f_C,f_A,f_B)$ in $R$ as
$$
              (-p_B,p_H-p_A,p_A,p_B-p_H).
$$
It differentiates the scaled occupations as
$$
 (e^{x/2}f_i)'=e^{x/2}f_i\left(1/2-\beta_i+\beta_i f_i\right).
$$
This avoids a subtraction of individually much larger slopes.

Let $u$ be the original cut in the interval. At fixed $u$ bound the gradient of the unscaled $R$ in the five coordinates over the state box, including the affine price change. Since $R$ vanishes at the original state, the mean value theorem gives $R(u)=B h$ at the new state for some row $B$ in that enclosure. Put $S=1$ or $e^{u/2}$ according to the interval. The actual cut moves by at most $d=S\rho\|B\|_1/m$, using an upper bound on the norm.
Between the two cuts $|W|$ is bounded by the triangle starting at $S|Bh|$ and falling at rate $m$. Multiply its area by an upper bound on the inverse scaling. Twice the gain is at most
$$
 \frac{S}{m}(Bh)^2
    \begin{cases}1 &\text{first change},\\ e^{d/2}&\text{last change}.\end{cases}       \tag{4}
$$

Add (1) through (4) as quadratic forms to $J''(0)$, including the tail allowance. The interval outer products for $B$ in (4) enclose the required matrices even when the gradient components are correlated. For each sign pattern of $h$, take the upper endpoint of a matrix entry when $h_i h_j\ge0$ and the lower endpoint otherwise. This can only increase the quadratic form on that orthant. Overall sign reversal leaves 16 cases. After negation and subtraction of $0.020 I$, the checker certifies positive definiteness by successive positive pivots in each case. The diagonal assertion follows even when some coordinates are zero. This proves the claimed penalty.

The code uses the [original Decimal intervals and automatic differentiation](../2026-12-19-local/independent.py), including the $10^{-19}$ root enclosure verified in the [independent proof](../2026-12-19-local/review.md). Arithmetic is outward rounded and decisions use interval endpoints. The printed values in the [log](basin.txt) are diagnostics. Nothing in the argument excludes another maximum outside this enlarged neighborhood.
