# Sharp transition bounds for the exponential walk in a strip

Let $K(s,dt)=e^{-(1+t-s)}\mathbf1_{\{t\ge s-1\}}dt$ be the step kernel of the centered walk with increments distributed as a rate-one exponential minus one. Put $\kappa=\pi^2/2$ and $\gamma=\kappa/w^2$. For the walk killed on leaving $[0,w]$ define the discounted kernels $K_h=e^{\gamma h}P^h$ including $K_0(s,dt)=\delta_s(dt)$. We write $K_h(s,t)$ for a density when $h\ge1$. All estimates are uniform as $w\to\infty$ up to $Cw^3$ steps, for each fixed $C$ such as 5. Constants in inequalities may change from line to line.

## 1. Survival and density bounds

Write $P$ for one step of $K$ killed outside $[0,w]$. Let $D(s)=1+\min(s,w-s)$ there. Define
$$
 f_m=(1+\min(m,w^2))^{-3/2}.
$$
With constants uniform for $m\le Cw^3$,
$$
 P^m\mathbf1(s)\le C_1 e^{-\gamma m},\qquad
 P^m(s,t)\le C_1 e^{-\gamma m} D(s)D(t) f_m\quad(m\ge1),            \tag{4}
$$
where $P^m(s,t)$ is the density. These estimates are also valid for the adjoint walk, since its kernel is obtained by reflecting the interval.

Here are details of a short proof. For $d=0,1$ put
$$
 r_d=\frac{\pi}{w+2d},\quad u_d=1-r_d\cot r_d,\quad
 g_d(s)=e^{u_ds}\sin(r_d(s+d)),\quad
 \lambda_d=e^{-u_d}\frac{\sin r_d}{r_d}.
$$
Then
$$
           P g_0\ge\lambda_0 g_0,\qquad
           P g_1\le\lambda_1 g_1,\qquad
           \log\lambda_d=-\gamma+O(w^{-3}).                       \tag{5}
$$
In fact the unrestricted exponential integral gives $\lambda_d g_d$ because $(1-u_d-\mathrm i r_d)^{-1}=(\sin r_d/r_d)e^{\mathrm i r_d}$. The removed part below zero is supported in $[-1,0]$, with sign nonpositive for $d=0$ and nonnegative for $d=1$. The removed upper tail has the sign of $\sin(r_d(w+d+1))$, negative for $d=0$ and zero for $d=1$. Taylor expansion proves the last estimate. In particular $g_1(s)\asymp D(s)/w$ and $g_0(s)\asymp\min(s,w-s)/w$.

For either the centered walk or its negative, the probability that its maximum over $m$ steps stays below $h\ge0$ is at most $C_2(1+h)/\sqrt m$. For completeness, stop a walk $Y$ from zero when it exits $[-b,h]$, with $b=\sqrt m$, at time $\tau$. On either exit side the conditional overshoot is bounded by one or is exponential by memorylessness. Stopping $(b+Y_i)(h-Y_i)+i$ at $\tau\wedge m$ gives $\mathbb E(\tau\wedge m)\le bh+b+h+2$. Stopping $Y_i$ there bounds the probability of a lower exit by time $m$ by $(h+1)/(b+h+1)$, since on all other outcomes the conditional mean is at most $h+1$. Add $\Pr(\tau>m)$.

Apply this estimate at the nearer wall for $\lfloor w^2\rfloor$ steps. The survival probability is at most $C_3 g_1(s)$. Iterating the upper inequality of (5) on the remaining steps gives the first bound of (4). More precisely, for each fixed $\eta>0$ and $m\ge\eta w^2$,
$$
                  P^m\mathbf1(s)\le C_\eta g_1(s)e^{-\gamma m}.    \tag{6}
$$
For durations between $\eta w^2$ and $w^2$ the nearer-wall estimate alone suffices.

To prove the density bound, for $m\ge4$ reserve $\lfloor\min(m,w^2)/4\rfloor$ steps at each end and as many steps just before the final reserve. Use the flat survival estimate forward and backward on the end pieces, the unrestricted gamma density bound $C_4/\sqrt{\min(m,w^2)}$ on the third piece, and the first bound of (4) on the remaining time. The gamma bound follows by maximizing the gamma density and applying Stirling's formula. The three reserved pieces lose only a constant in the exponential. For smaller $m$ the unrestricted density is bounded by one.

We also use the following variations, in which the corridor changes from $[0,w]$ to $[a,a+w]$ at a single index. Survival is still bounded by $C_5e^{-\gamma m}$ by dropping the constraint on the switching step, integrating its probability kernel between the two surviving portions. In a density bound over $m\ge \eta w^2$ steps reserve end pieces of length $\lfloor\min(1,\eta)w^2/4\rfloor$ and use the same argument, so the bound is
$$
         C_\eta e^{-\gamma m}w^{-3}(1+s)(1+t).
$$
Here $s,t$ are the start and end in the original walk coordinates. If the last reserved piece, including its initial point, is all in the raised corridor one may use $1+t-a$ in place of $1+t$ by reversing from that wall. The choice of reserve can be decreased by any fixed factor. Only the lower wall matters in these variants.

## 2. A matching lower estimate for the walk

Let $cw^2\le j\le Cw^3$ for any fixed $0<c<C<\infty$. Start at zero. Write $a=3\log w$ or $a=0$. Require the walk to stay in $[0,w]$ through $\lfloor j/2\rfloor$, in $[a,a+w]$ thereafter, and end in $[a+1/2,a+1]$. Its probability is at least
$$
                     c_1 w^{-3}e^{-\gamma j}.                     \tag{7}
$$
In particular $K_j(0,[0,1])\ge c_1 w^{-3}$ for the discounted kernel defined above, by taking $a=0$. The same unweighted estimate (7) holds for a fixed strip $[0,w]$ starting at $w-1$ and ending in $[1/2,1]$, without any floor change. This second case will handle paths free to choose their first vertex.

First, for a walk starting at distance between $1/2$ and $2$ from either boundary and run for $\eta w^2\le m\le Cw^3$, the probability of surviving and reaching $[\delta w,(1-\delta)w]$ is at least $c_\eta w^{-1}e^{-\gamma m}$ for some fixed small $\delta>0$. Indeed (5) bounds the integral of $g_0$ below by this order. The contribution outside this central interval is at most $C_\eta\delta w^{-1}e^{-\gamma m}$ by (6). Choose $\delta$ small and use boundedness of $g_0$. The same proof works for the reversed walk.

For the walk from zero force the first step into $[1,2]$, an event of constant positive probability. Reserve a bridge of $\lfloor\tau w^2\rfloor$ steps centered on the change of corridor, with fixed $\tau$ sufficiently small. Apply the preceding estimate forwards from the first step and backwards from each terminal value in $[a+1/2,a+1]$, translating the last corridor. Both side lengths exceed $cw^2/4$ for large $w$, so $\delta$ is chosen before $\tau$. For the fixed strip variant no first step restriction is needed.

The bridge density between any two of these central points is bounded below by $c_{\tau,\delta}/w$ while staying in the intersection of the two strips. For $m=\lfloor\tau w^2\rfloor$ the required sum of the exponential increments is $m+O(w)$, with gamma density at least $c_\tau/w$ by Stirling's formula. The proportions of independent exponentials are independent of their sum by the change to simplex coordinates. The maximal inequality for centered partial sums gives probability at least $1/2$ that every deviation from the mean is at most $\delta w/64$ for small enough $\tau$. On this event the deviations about linear interpolation are at most $\delta w/32$ and the total is $m+O(w)$. Rescaling the proportions to the prescribed total multiplies the deviations by at most two for large $w$. This proves the required conditional bound since $a=o(w)$ and the interpolating segment stays at least $\delta w/2$ inside both strips. Multiply the two mass bounds and bridge density, then integrate the terminal interval, to obtain (7).

## 3. Crossing from near one wall to the other

For $x\le w/4$, $y\ge w/2$, uniformly in $1\le h\le C w^3$,
$$
                K_h(x,y)\le C_7 D(x)D(y)w^{-3}.                   \tag{8}
$$
For $h\ge w^2$ this is (4). For $h<w^2$ the discount is bounded. The contribution from paths with any jump larger than $w/48$ is at most $h e^{-w/48}$ in density. Indeed replace the restricted kernel of a designated large jump by its supremum density, then integrate the portions before and after that step forwards and backwards, respectively. Negative jumps are bounded by one.

For the remaining paths, go forward from $x$ until first reaching $w/3$ from below, and backwards from $y$ until reaching $5w/12$ from above. These records occur in that chronological order and their positions are separated by at least $w/24$. Indeed the forward landing lies at most $w/48$ above $w/3$ and the backwards landing at most $w/48$ below $5w/12$. Their time segments are disjoint since all positions before the first forward hitting time are below $w/3$. The forward hitting probability before leaving the interval is at most $C(1+x)/w$, by stopping the centered walk at exit from $[0,w/3)$ and using the lower overshoot bound one. One can stop at time $h$ if necessary. Reflection of the reversed walk gives the same estimate $C(1+w-y)/w$ from the other side.

For $d\ge w/24$ the unrestricted density of a positive displacement $d$ over any $m\ge1$ steps is at most $C/w$. To see this, use the gamma density with Stirling's bound,
$$
 \frac{e^{-(m+d)}(m+d)^{m-1}}{(m-1)!}
 \le C m^{-1/2}\exp[-c\min(d^2/m,d)] \le C'/w.
$$
Decompose the walk integral at the two hitting records, dropping all restrictions in the intervening positive number of steps. For each pair of hitting times the middle density is bounded by $C/w$, independently of the two positions. Summing over the times costs at most the product of the two hitting probabilities. Since $D(y)=1+w-y$ here, this proves (8).

Two immediate consequences used in the overlap argument are
$$
 \sum_{h=0}^{\lfloor Cw^3\rfloor}K_h(x,dy)
       \le\delta_x(dy)+C_8 D(x)D(y)\,dy,\qquad
 K_h(x,y)\le C_8 w^{-3}(1+x)^3(1+w-y)^3\quad(h\ge1).             \tag{9}
$$
The first follows by summing (4). For the second use (8) when applicable. Otherwise $x>w/4$ or $w-y>w/2$. Then the bound follows by increasing the constant, since $K_h(x,y)$ is uniformly bounded by the unrestricted gamma bound for $h\le w^2$ and by (4) for larger $h$.

## 4. Raising only the lower wall at the end

Another useful variant keeps the upper wall at $w$ throughout. For $2w^2\le j\le 5w^3$, let $a=3\log w$, $m=\lfloor w^2\rfloor$, and $b=j-m$. Require $S_i\in[0,w]$ through $b$, $S_i\in[a,w]$ at $b<i\le j$ and $S_j\in[a,a+1]$, starting from $S_0=0$. Under the centered walk,
$$
                e^{\gamma j}\Pr(\text{these conditions})\ge c_2 w^{-3}.       \tag{10}
$$
In fact the same holds for any $c w^2\le j\le Cw^3$ if the number $m$ of final steps satisfies $m\asymp w^2$ and $j-m\ge c'w^2$ with fixed positive constants.

For the proof center the short bridge of Section 2 at $b$. In the last part use the width $w-a$, still comparable to $w$, and a terminal value in $[a+1/2,a+1]$. Replacing $\kappa/(w-a)^2$ by $\gamma$ over this portion changes the exponent by $O(m a/w^3)=o(1)$. The central portions in both strips still have distance at least $\delta w/2$ from the walls of their intersection for large $w$. The same product of forward mass, bridge density and backward mass proves (10).

For upper bounds in this setting write $\widehat K_{r,s}$ for the constrained kernel between indices $r,s$, including $e^{\gamma(s-r)}$. It is bounded by $K_{s-r}$ since its restrictions are stronger. When $s>b$ and $s-b$ is at least a fixed positive multiple of $w^2$, the terminal factor $D(y)$ in (4) may be replaced by $1+\min(y-a,w-y)$ for $s-r$ at least a fixed positive multiple of $w^2$. Reserve a sufficiently short but fixed fraction of $w^2$ steps at the end and reverse from the nearer of the actual two walls. If $r>b$ the entire kernel is in the narrow strip, with the same comparison of exponents. In particular (4), (8) and (9) hold there after translating coordinates and replacing $w$ by $w-a$ in the width, since the discount for the larger width is smaller.

## 5. Crossings in the decreasing direction

If $x-y\ge \alpha w$ for fixed $\alpha>0$, then
$$
                  K_h(x,y)\le C_\alpha D(x)D(y)w^{-3}
                  \quad (1\le h\le Cw^3).                        \tag{11}
$$
Only $h<w^2$ needs proof. Use the first time from $x$ moving down to $x-(x-y)/3$ or less, and backwards from $y$ moving up to $y+(x-y)/3$ or more. The forward downward and reverse upward overshoots are bounded by one. The two records occur in the required order and leave a decreasing displacement of magnitude at least $\alpha w/4$ between them for large $w$. Before leaving $[0,w]$, the forward hitting probability is at most $C_\alpha(1+w-x)/w$, by stopping at the lower target or at an upper exit. The mean upper overshoot is one. Reflection of the reversed walk bounds the other probability by $C_\alpha(1+y)/w$. These are at most $C'_\alpha D(x)/w$ and $C'_\alpha D(y)/w$, respectively, since $x\ge\alpha w$ and $w-y\ge\alpha w$. For a displacement $-d$ with $d\ge\alpha w/4$, the gamma density over $k$ steps is zero for $k\le d$ and otherwise at most
$$
 C k^{-1/2}\exp\{(k-1)\log(1-d/k)+d\}
       \le C' k^{-1/2}\exp(-d^2/(4k))\le C''_\alpha/w.
$$
This uses $\log(1-t)\le -t-t^2/2$ and $k\ge2$. The same two-record integration as in Section 3 proves (11). In particular this covers $x\ge w/2$, $y\le w/4$ with $\alpha=1/4$.
