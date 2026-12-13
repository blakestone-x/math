# From a bridge measure to explicit periodic curves

Fix $I=[l,u]$, $C$ and $B$ as in the [statement](theorem.md). We show that every probability $\rho$ of mean $C$ passing (2)–(3) is a probability mixture of normalized time distributions of periodic curves in $I$. Each curve begins and ends at its minimum with zero one-sided slope, has mean $C$, and satisfies (7) of [Profiles and time changes](profiles.md) with a common bound depending only on $I,C,B$. No upper bound on the periods is asserted. For $\rho=\delta_C$ simply take the constant period one. Otherwise $m>0$ and $l<C<u$.

## 1. Reserving time for transitions

Fix $\epsilon>0$ independent of $\rho$ with
$$
          \epsilon B\le1,\qquad 2\epsilon(u-l)^{3/2}\le1/2.
$$
Given the witness $\Lambda$, the measure $\rho^0=\rho-\epsilon\mathcal B_\Lambda$ is nonnegative. For $x<C<w$ define
$$
 b_\pm(x,w)=\epsilon\int_x^w\frac{(\pm(v-C))_+}{\sqrt{v-x}}\,dv,\qquad
                              A_\pm=(1-b_\pm)\Lambda .
$$
Each $b_\pm$ lies in $[0,1/2]$. Write $\rho^0_\pm(dv)=(\pm(v-C))_+\rho^0(dv)$. By integrating the cost, the total mass of $A_\pm$ equals that of $\rho^0_\pm$ separately. The two totals need not be equal to one another.

For $l\le t<C$,
$$
                       A_-\{x\le t\}\ge\rho^0_-([l,t]).
$$
Indeed, if $\Lambda\{x\le t\}<m$, the left side is at least half this tail of $\Lambda$, which by (2) is enough even for $\rho_-([l,t])$. Otherwise use the full mass of $A_-$. The same proof gives
$$
                       A_+\{w\ge t\}\ge\rho^0_+([t,u])
                       \qquad(C<t\le u).
$$

We can therefore extend $\Lambda$ to a measure $\Gamma$ of mass $m$ on tuples satisfying
$$
                   l\le x\le y<C<z\le w\le u
$$
such that the $(x,w)$ marginal is $\Lambda$, and the following are weighted pushforwards:
$$
   (y)_\#\big[(1-b_-)\Gamma\big]=\rho^0_-,
   \qquad
   (z)_\#\big[(1-b_+)\Gamma\big]=\rho^0_+.                            \tag{12}
$$
Here is the coupling including ties. Normalize $A_-$ and $\rho^0_-$ by their common mass. Let $F_-$ be the cumulative distribution of $x$ under the first and $G_-$ that of the second. Given $x,w$, use an independent uniform $U$ on $(0,1)$ and set
$$
      r=F_-(x-)+U[F_-(x)-F_-(x-)],\qquad y=G_-^{-1}(r).
$$
Use the left quantile $\inf\{v:G_-(v)\ge r\}$. Under normalized $A_-$ the rank $r$ is uniform and $F_-^{-1}(r)=x$ almost surely: equivalently generate $x$ by its quantile from a uniform rank, which conditional on an atom is uniform on its rank interval and otherwise is the unique rank almost surely. Since $F_-\ge G_-$, this gives $y\ge x$. Likewise use $-w$ and the reflection of $\rho^0_+$ with an independent rank randomizer to obtain $z\le w$. Perform the two choices conditionally on $(x,w)$ under $\Lambda$. Weighting by $1-b_\pm$ recovers the corresponding $A_\pm$ before drawing the extra coordinates, proving (12). Both weights are at least $1/2$, so both constraints and the strict exclusions of $C$ hold jointly almost everywhere.

## 2. Three caps and two stops

For a tuple as in (12), start at $x$. Make three successive trips from $x$ up to a cap and back to $x$, with caps $y,z,w$ in that order. Count multiplicities, including when $z=w$. Put
$$
                N(v)=1_{\{y>v\}}+1_{\{z>v\}}+1_{\{w>v\}}.
$$
At every moving passage through $x<v<w$ away from cap levels prescribe absolute speed
$$
                        \frac{2N(v)}{\epsilon}\sqrt{v-x}.
$$
This is defined by integrating reciprocal speed on each nonempty interval between levels and inverting; the singularity of reciprocal speed at $x$ is integrable. Equivalently $\sqrt{v-x}$ changes at constant speed $N(v)/\epsilon$ on each such piece. At the first and second cap, respectively, hold the value for times
$$
               t_-=\frac{1-b_-}{C-y},\qquad
               t_+=\frac{1-b_+}{z-C}.
$$
The third cap requires no stop. For $y=x$ the first trip is just a stop at $x$. If $z=w$, the second trip includes its own stop and the third trip still takes place.

There are $2N(v)$ moving passages through almost every $v\in(x,w)$. The unnormalized occupation measure of one period is consequently
$$
                  \nu_{x,y,z,w}(dv)
          =\epsilon\,\frac{1_{\{x<v<w\}}}{\sqrt{v-x}}\,dv
                                   +t_-\delta_y(dv)+t_+\delta_z(dv).  \tag{13}
$$
Its negative and positive areas about $C$ are exactly $b_-+(1-b_-)=1$ and $b_++(1-b_+)=1$. Each period has finite length $T=2\epsilon\sqrt{w-x}+t_-+t_+>0$, exact average $C$, and its periodic repetition has absolute signed integral about $C$ at most one on **any** interval. For the last assertion discard whole periods; the residual interval has length less than one period, so each area there is at most one.

The speed is bounded by $6\sqrt{u-l}/\epsilon$, and on moving arcs the second derivative is $2N(v)^2/\epsilon^2\le18/\epsilon^2$. Every nonzero jump of the velocity is downward: $N$ drops when moving upward across an intermediate level, and increases on descent when the velocity is negative. At the top, velocity changes from positive to negative, possibly via a stop. At the trough both one-sided velocities are zero. These statements cover repeated and zero-height caps as well. Thus the upper curvature bound holds as a measure, uniformly over all tuples.

## 3. Mixture weights

The measures in (13) and their lengths depend measurably on the tuple, as is clear by testing continuous functions. Integrating (13) against $\Gamma$, the first term gives $\epsilon\mathcal B_\Lambda$. By (12), the two stop terms recover $\rho^0$ below and above $C$ respectively: divide the weighted marginals by $C-y$ and $z-C$ on the corresponding open sides, using monotone convergence if necessary. The bridge has no atom at $C$, so
$$
                \int \nu_{x,y,z,w}\,d\Gamma+\rho\{C\}\delta_C=\rho,
       \qquad   \int T\,d\Gamma=1-\rho\{C\}.
$$
Therefore the normalized occupations $\nu_{x,y,z,w}/T$ are mixed with weights $T\,d\Gamma$, not $d\Gamma$. Give the remaining weight $\rho\{C\}$ to the constant curve. This proves the assertion without a bound on the individual holding times.
