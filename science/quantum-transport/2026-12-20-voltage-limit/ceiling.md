# How large can the voltage excess actually be?

## 1. A bound uniform over every temperature ratio and spectrum

Use the [two-terminal problem](../2026-12-20-optimal-bias/voltage.md) with both lead potentials optimized for global maximum power. Consider any fixed nonnegative transmission measure with $\int e^{-|x|}\,d\sigma(x)<\infty$ in hot-temperature energy units. This includes all single-channel filters $0\le f\le1$, all finite positive measures and the infinite arrays of the [voltage ceiling analysis](../2026-12-20-voltage-array/chain.md). Put $r=T_C/T_H\in(0,1)$, and let $w_0(r)$ denote the normalized voltage at the single-line optimum.

**Theorem.** At every positive global maximum of every such device,
$$
        \frac{|\mu_C-\mu_H|}{T_H-T_C}-w_0(r)<3.69\cdot10^{-8}.
$$
The proof uses outward integer intervals on a compact two-variable rectangle, with analytic bounds on both unbounded tails. Combining with the [two-line lower bound](pair.md), the supremum over all ratios and all spectra lies in
$$
                   [3.6593409348,3.69]\cdot10^{-8}.
$$
The same bracket applies using only **two full intervals** and a unique power maximum. Thus the upper bound is within one percent of the sharp universal constant. The theorem measures the absolute change in normalized voltage. The temperature and filter transitions in the earlier results can coexist with an extremely small improvement over the single-line voltage.

The argument uses just one competitor in addition to stationarity. This competitor translates both potentials by a fixed offset and sets the voltage to the single-line value for the given ratio.


## 2. Reduction to a pointwise sign

We need only $r>r_c$ by the threshold theorem. Put $s=1-r$, $t=s/r<.163$. Choose positive voltage by reflection, take the hot potential as energy origin and use
$$
       y=x+t(x-w),\qquad F(x)=(1+e^x)^{-1},\qquad
       g=F(1-F),\qquad \phi_w(x)=F(x)-F(y).
$$
Use the isolated data of the threshold theorem, in particular $d=2a/(1+ab)$ where $a=\tanh(x_*/2)$, $b=\sqrt{(a^2+t)/(1+t)}$, $w_0=2/(a+b)$. Define
$$
     J_w(x)=\frac{\phi_w(x)}{s g(x)},\qquad
     A_w(x)=w-d-[1-d+d(F(x)+F(y))]\,J_w(x).
$$
The stationarity equations imply
$$
         \int A_w(x)g(x)\,d\sigma=0,\qquad
         P=s^2 w^2\int g\,d\sigma
$$
by $g(x)-g(y)=\phi_w(x)(1-F(x)-F(y))$. We also have
$$
     \partial_w A_w(x)=1+\alpha_w(x),\qquad
     \alpha_w(x)=(1+t)\frac{g(y)}{g(x)}[1-d(1-2F(y))]>0.
$$

Use the exact decimals
$$
        D=13.026,\qquad \lambda=3.611\cdot10^{-8},\qquad
                       E=3.69\cdot10^{-8}.
$$
Define $N(x)=\phi_{w_0}(x-D)/(s g(x))$. Testing the device at hot potential $D$ and cold potential $D+s w_0$ gives
$$
                  \int [N(x)-w^2/w_0]g(x)\,d\sigma\le0 .
$$


Suppose $w\ge w_0+E$. The normalized voltage is below two by the threshold theorem. Thus $A_w+\lambda(N-w^2/w_0)$ increases with $w$ throughout the range, since $w_0>1$. The two integral identities give a contradiction once we establish strict positivity everywhere at $w=w_0+E$. A lower bound for that expression is
$$
   L(x)=P_0(x)+\lambda N(x)+E-\lambda(w_0+E)^2/w_0,\qquad
                      P_0(x)=A_{w_0}(x).                         \tag{1}
$$
Only near $x_*$ will we need the sharper lower bound $L(x)+E\inf_{w_0\le v\le w_0+E}\alpha_v(x)$.

## 3. The unbounded tails

The [checker](ceiling.py) encloses
$$
       1.19<w_0<1.201,\qquad .95<d<.99,\qquad 2.3<x_*<2.41
                                                                    \tag{2}
$$
over the entire $t$ range. Write
$$
      B(z)=\frac{1-e^{-tz}}t,
$$
using the limit at $t=0$. This is increasing with $B(v+z)=B(v)+e^{-tv}B(z)$.

For $x\le w_0$ we have $-J_{w_0}(x)\ge (1+t)B(w_0-x)$ by expressing the Fermi difference in terms of $e^x$. Also
$$
 \begin{aligned}
    P_0(x)&\ge w_0-d+.2[-J_{w_0}(x)],\\
    0\le -N(x)&\le e^{-D}(1+e^x)^2 (1+t) B(w_0+D-x)\\
      &\le25 e^{-D}[-J_{w_0}(x)+(1+t)D].
 \end{aligned}
$$
The first inequality uses $1-d+dF(x)>.2$ by $e^{1.201}<4$. These bounds give $L>0$.


For $x\ge22$ put
$$
      B_*=(1-d+2d e^{-22})(1+e^{-22}),\qquad
      R_*=\frac{\lambda e^D}{(1+e^{D-22})^2}-B_*e^{-tD} .
$$
With $u=e^{-x},z=x-w_0$ the exact currents are
$$
 \begin{aligned}
     J_{w_0}(x)&=(1+t)B(z)\frac{1+u}{1+u e^{-tz}},\\
     N(x)&=(1+t)e^D B(z-D)
        \frac{(1+u)^2}{(1+u e^D)(1+u e^D e^{-t(z-D)})}.
 \end{aligned}                                                     \tag{3}
$$
Bounding the denominators and using $B(z)=B(D)+e^{-tD} B(z-D)$ gives
$$
        P_0+\lambda N\ge w_0-d+(1+t)[R_*B(z-D)-B_*B(D)].
$$
The one-variable check verifies $R_*>0$ and positivity of (1) with this lower bound at $x=22$. Monotonicity of $B$ then proves the right tail.

## 4. At the single-line maximum

On $2.15\le x\le2.6$ we certify $P_0''(x)>.04$. We give details of the curvature formula to make the interval check reproducible. Here $y=x+t(x-w_0)$, $p=F(x),q=F(y)$, $A=1-2p$, $B_1=1-2q$, $J=J_{w_0}(x)$ and $u,z$ are as in (3). Define
$$
 R=\frac{g(y)}{g(x)}=e^{-tz}\left(\frac{1+u}{1+u e^{-tz}}\right)^2,\qquad
 H=\frac{\phi_{w_0}'(x)}{s g(x)}=(1+t)\left[R-B(z)\frac{1-u^2 e^{-tz}}{(1+u e^{-tz})^2}\right].
$$


By differentiating,
$$
 \begin{aligned}
      J'&=H+AJ,\qquad
      J''=(A-B_1)H-(1+t)^2 R B_1+A J',\\
      P_0''&=-d[A g(x)+(1+t)^2 B_1g(y)] J
         +2d[g(x)+(1+t)g(y)]J'
                             -(1-d+d(p+q))J'' .
 \end{aligned}
$$
In the second derivative of $J$, the term from $A'=2g(x)$ cancels $(A-B_1)/s=-2g(x)J$.

At $x=x_*$ we have $P_0=P_0'=0$ since $P_0$ is the double-zero density $D_{w_0}$ of the threshold theorem divided by $s g(x)$. Thus $P_0\ge .02(x-x_*)^2$ on this interval. For $|x-x_*|\ge.001$ it gives at least $2\cdot10^{-8}$. Here $-N(x)<.1$ by the first bound on $-N$ in Section 3, which holds whenever $x\le D+w_0$, using $e^{2.6}<14$, $e^D>10^5$ and $B(v)\le v$ for $v\ge0$. This proves $L>0$ on this part of the interval. For $|x-x_*|\le.001$ the one-variable test verifies
$$
              E(1+\alpha_v(x))+\lambda N(x)
                   -\lambda(w_0+E)^2/w_0>0
$$
uniformly over $w_0\le v\le w_0+E$ and the indicated range about $x_*$. Using $P_0\ge0$ proves the needed stronger bound.


## 5. Exact subdivision and replay

It remains to verify $L>0$ on $1.19\le x\le2.15$ and $2.6\le x\le22$. These signs along with the previous interval claims use exactly the following arithmetic.

**Enclosure of the single line.** As in Section 2 of the threshold proof, the equation for $a=\tanh(x_*/2)$ has strictly increasing residual in $a$. For $0\le t\le.163$ put
$$
      Z=\frac{1-a^2}{(1+t)(a+b)(1-ab)},\qquad
      R(a,t)=\log\frac{1+a}{1-a}-2Z\,\mathcal A(t^2 Z^2)-\frac2{a+b},
$$
where $b=\sqrt{(a^2+t)/(1+t)}$ and $\mathcal A(u)=\operatorname{atanh}(\sqrt u)/\sqrt u$ with $\mathcal A(0)=1$. The middle term being subtracted is $(y_*-x_*)/t$ since $(b-a)/(1-ab)=tZ$. For fixed $a$ this term decreases with $t$ since it is the average over $[0,t]$ of
$$
                   \frac1{\sqrt{(1+v)(a^2+v)}} .
$$
This follows by differentiating $2\operatorname{atanh} b$ in $t$. Also $2/(a+b)$ decreases with $t$. Hence $R$ increases in $t$ and the root $a(t)$ decreases. At $t=0$ use the continuous limit. The checker uses ordinary bisection in floating point only to propose endpoints for the root at each end of a $t$ box. It then certifies the opposite signs of $R$ with integer interval operations, and uses monotonicity to enclose $a$ over the whole box.


**Arithmetic.** The script imports [frontier.py](../2026-12-20-optimal-bias/frontier.py) for $10^{-20}$ outward integer intervals, logarithms, the $\mathcal A$ series and its derivative, and value-plus-derivative arithmetic. The derivative series is used only on $[0,.05]$, checked in code. For the exponential at $|x|\le24$, evaluate the Taylor polynomial of degree 21 at $|x|/32$, add $[0,10^{-20}]$, square five times and invert for negative $x$. The remainder before squaring is below $3(.75)^{22}/22!<10^{-20}$.

Set $f(x)=(e^x-1)/x$ with $f(0)=1$, so $B(z)=z f(-tz)$. Both $f$ and $f'$ are increasing by $f(x)=\int_0^1 e^{sx}ds$, allowing endpoint evaluation. For $|x|\le1/8$, use $\sum_{j=0}^{15} x^j/(j+1)!$ for $f$ and $\sum_{j=1}^{17} j x^{j-1}/(j+1)!$ for $f'$. Both absolute errors are below $2(1/8)^{16}/17!<10^{-20}$. At larger arguments use the exponential and $x f'(x)=e^x-f(x)$.


**Box tests.** Recursively bisect the closed $t$ interval $[0,.163]$ for the simultaneous assertions in (2), the right tail and the neighborhood $x_*\pm.001$. For the curvature check use ordinary two-variable interval evaluation on $x\in[2.15,2.6]$ and the same $t$ interval, subdividing either coordinate when necessary. For the remaining rectangles in $x,t$ use (1), (3) directly or use the mean value enclosure on a box $X\times T$ about a grid point $(x_m,t_m)$ within it,
$$
        L(x_m,t_m)+L_x(X,T)(X-x_m)+L_t(X,T)(T-t_m).
$$
Here $L$ is viewed as a function of both variables and $L_t$ includes the variation of the single-line data. To enclose that derivative use $a'(t)=-R_t/R_a$ with the residual above and differentiate the formulas for $w_0,d$ and (1), (3) by the chain rule.

Run in this folder using Python 3 with assertions enabled.

~~~sh
python3 -B ceiling.py
~~~

The [replay](ceiling.txt) uses 299 one-variable box tests, 507 curvature tests and 1,665 tests on the remaining rectangles, counting the subdivided parent boxes as well. Each leaf passes a strict sign test. This proves the required pointwise inequality and the theorem.
