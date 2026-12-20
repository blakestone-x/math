# A uniform steady power bound for the six probe bands

Keep the [case A](../2026-12-20-engine-cycle/engine.md) centers $x,p,a,y$, temperatures $2,1$, and let $h,v$ be arbitrary real lead potentials. Use the following widths, all full widths. On the two flanks the given width is their sum.

| Direction | Center | Width | Value | Current |
|---|---|---|---:|---|
| $A\to B$ | $x$ | $w_x$ | $8.9069\cdot10^{-7}$ | $U$ |
| $A\to B$ | $p$ | $w_p$ | $1.4161\cdot10^{-9}$ | $L$ |
| $A\to C$ | $a$ | $w_a$ | $5.4782\cdot10^{-9}$ | $W$ |
| $B\to C$ | $y$ | $w_y$ | $.004$ | $Y$ |
| $H\to B$ | flanking $x$ | $w_H$ | $4.7967\cdot10^{-5}$ | $X$ |

**Claim.** The bare electrical power $P_X=VX$, $V=v-h$, is less than $1.6\cdot10^{-6}$ at every equilibrium with positive probe temperatures. This bound also applies to the bare contribution when disjoint direct hot-to-cold bands are added.

## Moment estimates

For each tabulated current $Z$ write $e_Z$ for its energy moment about the center. Set $b_H=(w_H+w_x)/2<.000025$ and $r=x-h$. The elementary bounds are $|e_X|\le b_H w_H<1.18\cdot10^{-9}$ and $|e_Z|\le w_Z^2/2$ on an ordinary band of width $w_Z$. Particle and energy conservation give
$$
 \begin{aligned}
 Y&=X-W,\qquad L=-W-U,\\
 (y-a)W&=(y-x)X+e_Y+e_W-e_X,\\
 (x-p)U&=-(a-p)W-e_U-e_L-e_W.
 \end{aligned}
$$
The last identity gives $U=-\eta W+\epsilon$ with $\eta=(a-p)/(x-p)<.093$ and $|\epsilon|<6\cdot10^{-14}$. Since $|L|\le w_p$,
$$
             |W|\le\frac{w_p+6\cdot10^{-14}}{.907}<1.562\cdot10^{-9}.
$$
The stronger bound on $W$ will limit both signs of the power.

## Large offsets and voltages

Summing the nonnegative entropy productions of the six swaps and using probe balance gives
$$
             2VX\le rX+e_X.
$$
Also, each incident hot pair contributes a heat density bounded above by $|E-h|\exp(-|E-h|/2)$ when one drops the incoming occupation or its complement as appropriate. Thus for $|r|\ge15$,
$$
         P_X\le w_H\cdot14.99\exp(-14.99/2)/2<3\cdot10^{-7},
$$
since this upper heat density decreases for offsets exceeding two. For $|r|\le15$, $|V|\ge8$ the entropy inequality gives
$$
 P_X\le\frac{|V|\cdot 1.18\cdot10^{-9}}{2|V|-15}
       \le 8\cdot1.18\cdot10^{-9}.
$$
It remains to assume $|V|\le8$.

## Bounding the centered cold-contact moment

On the $y$ band write $e_Y$ as the centered moment of $f_B-f_C$. Subtract the center values and use the mean value theorem. The derivative of each occupation is nonpositive. The cold derivative has modulus at most $1/4$, so $e_Y\le w_y^3/48$. For $X\le0$ the total energy balance gives
$$
 |X|\le\frac{(y-a)|W|+w_y^3/48+w_a^2/2+1.18\cdot10^{-9}}{y-x}
       <1.91\cdot10^{-7}.
$$
Even after multiplying by eight this suffices.

The only remaining nontrivial case has $V>0$ and $X>w_a$. Then $Y>0$. The average $B$ occupation on the flanks is below the maximum hot occupation there. Its average on the $y$ band is above the minimum cold occupation there. Each average occurs at some point of its energy hull. Since $f_B$ is decreasing and its logit is affine with slope $\beta_B=1/T_B$, we obtain
$$
 \max_y f_B\le e^{.00002-r/2},\qquad
 0<\beta_B\le
 \frac{y+w_y/2-v-(x-b_H-h)/2}{y-w_y/2-x-b_H}
 \le\frac{.066+r/2-V}{.061}.
$$
Hence
$$
  -V e_Y\le \frac{w_y^3}{12}V\beta_B\max_y f_B
       \le\frac{w_y^3}{12}\frac{.58}{4\cdot.061}
       <1.28\cdot10^{-8}.
$$
Indeed $V(.066+r/2-V)\le(.066+r/2)^2/4$ and the maximum of $(.066+u)^2 e^{.00002-u}$ for $u\ge-.066$ occurs at $u=1.934$, with value below $.58$. Substitution in the energy balance gives
$$
 VX\le\frac{8[(y-a)|W|+w_a^2/2+1.18\cdot10^{-9}]+1.28\cdot10^{-8}}{y-x}
       <1.6\cdot10^{-6}.
$$
This proves the claim.
