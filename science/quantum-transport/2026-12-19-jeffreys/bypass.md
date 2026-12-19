# A certified heat interval at temperatures 2 and 1

The phrase “sufficiently small” in the [reciprocal frontier](frontier.md) can be made quantitative. The following is a sufficient interval. Its endpoint is not claimed optimal.

**Proposed computer-assisted theorem.** Take $T_H=2$, $T_C=1$, one mode at each lead, and unrestricted finite balanced reciprocal probes as in the frontier theorem. For every $0<q\le 3/4$ the power supremum at either heat $q$ or cap $q$ is the unique root $p_0\in(.4005q,q/2)$ of
$$
 q/2-p_0=2J(q/4)+J(p_0-q).
$$
The root increases strictly in $q$. For any finite voltage $v=V>0$, a device operating at heat $q$ with power $p\ge .4005q$ satisfies
$$
 p_0-p\ \ge\ \frac{.00165\,q^2}{v(1+v)} .
$$
In particular, approaching the frontier at any fixed such heat requires the voltage to diverge. The lower construction can use any two prescribed distinct positive probe temperatures and the rational reciprocal scattering class of the frontier theorem.

The proof prices charge at **both** contacts and accounts for the two lead capacities consumed by a direct swap. A direct swap must compete against the reward those same modes could earn separately. This reduces the bound on the shortcut, especially near the crossing of the lead occupations. The [checker](bypass.py) uses only integer and rational operations for all comparisons.

## 1. Bounding the prices on the candidate frontier

Write $F(x)=1/(1+e^x)$, $g=-F'$, $M=\int x^2g(x)\,dx=\pi^2/3$. Use the [one-contact functions](contact.md)
$$
 H(x,b)=\max_z (b+x-z)(F(x)-F(z)),\qquad
 A(t,d)=\int H(x,tx+d)\,dx,\qquad A_0(t)=A(t,0).
$$
We use $u(t)=A_0'(t)$, $J'(u(t))=t$ and $J(u(t))=t u(t)-A_0(t)$ for $-1<t<\infty$. The same differentiation by dominated convergence as in the frontier theorem permits bounded offsets $d$ on compact subintervals of $t>-1$. Indeed the optimizer is between $x$ and $(1+t)x+d$.

A trial profile $z=kx$ with $k=(1-2u/M)^{-1/2}$ gives $J(u)\le(k-1)u$. Write $\xi=q/(2M)$ and
$$
 D(q)=\frac{\xi+\sqrt{1-\xi+\xi^2}}{2(1-\xi)} .
$$
This is the positive root of $4D^2(1-\xi)=1+4\xi D$ and increases with $q$. The two trial profiles give equality in the frontier equation with the trial costs at $p=(1-D)q$. The actual costs are no greater. Since $J'>-1$, the left side minus the right side decreases strictly with $p$ and is negative at $q/2$. Hence the unique root exists and $p_0\ge(1-D)q>.4005q$, with the last inequality checked at $q=3/4$ using $M>3.2898$.

Set
$$
 a=J'(q/4),\qquad c=-J'(p_0-q).
$$
The bounds used below are
$$
 .15q\le a\le .175q,\qquad 0<c\le C(q) q,\qquad
 C(q)=\begin{cases}
 .304 & q<.60,\\
 .288 & .60\le q<.70,\\
 .285 & .70\le q\le .75 .
 \end{cases}                                                    \tag{1}
$$

For $x>0$ and $t>0$ the positive displacement $s=z-x$ satisfies
$$
 tx=s+(1-F(x))(e^s-1)+F(x)(1-e^{-s}).
$$
The right side is convex in $s\ge0$ with initial slope two. Therefore $s/t$ decreases and $s\le tx/2$. The ratio $(F(x)-F(x+s))/s$ also decreases with $s$ because $g$ decreases on $x>0$. By reflection $u(t)/t$ decreases and is at most $M/2$, giving $a\ge q/(2M)>.15q$. The checker proves $4u(.175\cdot .75)>.75$. Monotonicity of the ratio gives the upper bound on $a$ at all smaller heats.

For $t=-b$, $0<b\le .25$, write $s=x-z>0$. The analogous equation is
$$
 bx=s+(1-F(x))(1-e^{-s})+F(x)(e^s-1).
$$
The right side is concave up to $s=x/2$, since $F(x)/(1-F(x))=e^{-x}$. We have $s\le bx<x/2$, hence $s\ge bx/2$ and $s/b$ increases. Now $(F(x-s)-F(x))/s$ increases too. It follows that $|u(-b)|/b$ increases, and the affine comparison gives
$$
 |u(-b)|\ge\frac M2\left((1-b/2)^{-2}-1\right).
$$
At $b=q/M=2\xi$ this is at least $Dq$. In fact $(1+4\xi D)^{-1/2}=\sqrt{1-\xi}/(\xi+\sqrt{1-\xi+\xi^2})\ge1-\xi$, equivalent to $2\sqrt{1-\xi}\le2-\xi$. Thus $c\le q/M<.304q$. For each interval $[l,h]=[.60,.65],[.65,.70],[.70,.75]$ the checker proves $|u(-C(l)l)|/l>D(h)$. The increasing ratio proves the remaining bounds in (1).

Here is the quadrature used for these four scalar checks. Restrict the nonnegative heat magnitude to $0\le x\le12$, double it, and use a mesh of width .001. On a cell $[L,U]$ choose a lower displacement $s$ by requiring the corresponding right side to be at most $|t|L$. Bound that side from above using $F(U)$ in the positive case and $F(L)$ in the negative case, with directed rounding. A binary search finds such a displacement. Only its checked inequality matters. Since $s\le L$, the occupation difference at this displacement is smallest at $U$. Multiply its lower bound by $U^2-L^2$, which includes the reflection factor.

In particular differentiation of the frontier equation gives
$$
 p_0'(q)=\frac{1/2-a/2-c}{1-c}>0.
$$

## 2. Charging for the particle current

Let $\beta=1.10$, $\alpha=.39$, $\gamma=.61$, and $b=\beta q/(1+v)$. The hot price is $a x_H+\alpha b$ and the cold price $-c x_C-\gamma b$. Write $d_H=\alpha b$, $d_C=\gamma b$. The increase in the total contact price integral due to the offsets is
$$
 L=2(A(a,d_H)-A_0(a))+(A(-c,-d_C)-A_0(-c)).
$$
The following bound takes advantage of the integrated susceptibility, instead of imposing a global pointwise curvature constant.

For the maximizing profile $z(x)$ of $A(t,d)$ put $r=1+t>0$. The first-order equation gives
$$
 r x+d=z+\frac{F(x)-F(z)}{g(z)},\qquad
 z_x=\left(r+\frac{g(x)}{g(z)}\right)z_d>0.
$$
Since $z$ tends to the corresponding infinity at both ends, a change of variable gives
$$
 A_{dd}(t,d)=\int\frac{g(z)}{r+g(x)/g(z)}\,dz .
$$
Write $\delta=(|x|-|z|)_+$ and $w=|t|\,|z|+|d|$. When $|x|>|z|$, multiply the first equation by the sign of $x$. The absolute Fermi gap divided by $g(z)$ is at least $1-e^{-\delta}$, by integrating $g$ from $|z|$ to $|x|$ and using $|(\log g)'|\le1$. Thus $r\delta+1-e^{-\delta}\le w$ when $t\le0$. For $t\ge0$ we may even use $w=|d|$ since $(1-r)|z|\le0$. Using $1-e^{-\delta}\ge\delta/(1+\delta)$ and $\delta\le w/r$ gives
$$
 \delta\le\frac{w}{r+1/(1+w/r)}
 \le\frac{w}{r+1}+\frac{w^2}{r(r+1)^2}.
$$
Also $g(x)/g(z)\ge e^{-\delta}$ and $1/(r+e^{-\delta})\le1/(r+1)+\delta/(4r)$ by the derivative bound. These estimates include $\delta=0$.

In the Taylor formula for $A(t,d)-A_0(t)$ the linear term is zero by reflection. Factor out $d^2/2$ and average the second derivative along the segment with density $2(1-s)$ on $0\le s\le1$. The first two moments of $s$ are $1/3,1/6$. Using $\int |z|g(z)\,dz=2\log 2<1.4$ and $M<3.3$, set
$$
 \begin{aligned}
 U&=.304\cdot .75,\qquad r_*=1-U,\\
 m_1&=1.4U+d_C/3,\qquad
 m_2=3.3 U^2+2.8 U d_C/3+d_C^2/6,\\
 H_*&=\frac{2}{2+.15q}+\frac{d_H}{12}+\frac{d_H^2}{48},\\
 K_*&=\frac1{1+r_*}+\frac1{4r_*}
       \left(\frac{m_1}{1+r_*}+\frac{m_2}{r_*(1+r_*)^2}\right).
 \end{aligned}
$$
Here the factor two for the hot temperature is already included. We obtain
$$
 L\le\frac{b^2}{2}(\alpha^2H_*+\gamma^2K_*).                      \tag{2}
$$

## 3. Subtracting the contacts displaced by a direct path

Use $t=x_C-x_H$, $h=x_H=v+t$, $x=x_C=v+2t$, $dE=2\,dt$. Put $D_f=F(h)-F(x)$ and
$$
 W_H=ah+d_H,\qquad W_C=cx+d_C .
$$
The contact reward, after subtracting contact entropy, is bounded per unit available capacity by $H(h,W_H)$ at the hot lead and $H(x,-W_C)$ at the cold lead. A direct swap uses a unit at **both**. The integrated correction is therefore at most
$$
 B=2\int\left[(W_H+W_C-t)D_f-H(h,W_H)-H(x,-W_C)\right]_+dt .
$$
Internal exchanges have nonnegative entropy and no price reward. As $1-a-2c>0$, direct reward is positive only for $t>0$ and $t<W_H+W_C$. Hence restrict the following estimates to $t>0$.

First, use the same trial occupation $(F(h)+F(x))/2$ at both contacts. The sum of those contact rewards is exactly half the direct reward. This gives the upper bound $D_f[W_H+W_C-t]_+/2$ on the integrand before the factor two.

For a second bound choose trial contact logits $h+mt$ and $x-nt$ with $0\le m,n\le1$. Put
$$
 p_H=\frac{F(h)-F(h+mt)}{D_f},\qquad
 p_C=\frac{F(x-nt)-F(x)}{D_f}.
$$
The bracket before taking its positive part is at most
$$
 D_f\big[(1-p_H)W_H+(1-p_C)W_C+t(mp_H+np_C-1)\big].            \tag{3}
$$
In particular we can increase either $W$ to any known upper bound, since both fractions are at most one. This permits a uniform computation without solving the contact equations at each heat.

## 4. Rational comparison on the voltage half-line

We prove
$$
 \frac{v(1+v)}{\beta q^2}(L+B)<.399 .                            \tag{4}
$$
For the $L$ term the bound in (2), after normalization, is $\beta v(\alpha^2H_*+\gamma^2K_*)/[2(1+v)]$. On a voltage and heat rectangle use its upper voltage for $v/(1+v)$, its lower voltage and heat .75 in $d_H,d_C$, and the lower heat in the first term of $H_*$.

For $v\ge10$, $D_f\le e^{-v}/4$. Indeed
$$
 D_f=\frac{e^{-v}k(1-k)}{(1+e^{-v}k)(1+e^{-v}k^2)},\qquad k=e^{-t}.
$$
Integrating the half-reward bound and using (1) gives
$$
 \frac{B}{q^2}\le
 \frac{e^{-v}v^2(.175+.304+\beta/(v(1+v)))^2}
 {8(1-(.175+2\cdot .304)\cdot .75)} .
$$
The resulting bound on the normalized bypass term decreases for $v\ge10$. Evaluate there with the charge bound using $v/(1+v)\le1$.

For $0\le v\le10$ write $t=q y$. On each cell $v\in[l,u]$, $q\in[q_-,q_+]$ and $y\in[y_-,y_+]$, put $t_-=q_-y_-$ and $t_+=q_+y_+$. Take
$$
 \begin{aligned}
 B_H&=\max_{z\in\{l,u\}}\left(.175z+\frac{\alpha\beta}{1+z}\right)+.175 t_+,\\
 B_C&=\max_{z\in\{l,u\}}\left(C(q_-)z+\frac{\gamma\beta}{1+z}\right)+2C(q_-)t_+ .
 \end{aligned}
$$
By convexity in voltage these bound $W_H/q,W_C/q$. No cell with $y_-\ge B_H+B_C$ contributes. The integration stops once $y$ reaches the sum of the two voltage maxima divided by $1-(.175+2C(q_-))q_+$.

To bound $D_f$, its expression in $k$ decreases in $v\ge0$ at fixed $t$, since the derivative with respect to $e^{-v}$ has the sign of $1-e^{-2v}k^3$. Set $v=l$, maximize $k(1-k)$ on $[e^{-t_+},e^{-t_-}]$ and bound the denominator below at $t_+$. Denote this upper bound by $D_+$.

Choose $m,n$ by rounding down $\min(1,B_H/(2y_+))$ and $\min(1,B_C/(2y_+))$. Thus $B_H-my,B_C-ny\ge0$. In (3) with the enlarged prices one can replace $p_H,p_C$ by their lower bounds
$$
 \begin{aligned}
 L_H&=\max\left\{m,\
 \frac{1-e^{-mt_-}}{1-e^{-t_-}}
 \frac{1+e^{-l-2t_+}}{1+e^{-l-(1+m)t_-}}\right\},\\
 L_C&=\frac{e^{-(1-n)t_+}-e^{-t_+}}{1-e^{-t_+}} .
 \end{aligned}
$$
At $t_-=0$ use $L_H=m$. Indeed $g$ decreases for nonnegative arguments, so $p_H\ge m$. The exact hot ratio is the displayed product at the actual $v,t$. The first factor increases in $t$ and the second increases in $v$. The exact cold ratio is $(e^{nt}-1)/(e^t-1)$ times $(1+e^{-h})/(1+e^{-x+nt})\ge1$. Its first factor decreases in $t$. These first-factor monotonicities also follow by expressing the ratios as the mass of $[0,m]$ or $[0,n]$ under density proportional to $e^{-ts}$ or $e^{ts}$ on the unit interval.

With the Jacobian of $t=qy$, the integrand for $B/q^2$ is bounded by
$$
 2D_+\left[\min\left\{
 \frac{B_H+B_C-y_-}{2},
 (1-L_H)B_H+(1-L_C)B_C+
 \max_{z\in\{y_-,y_+\}}z(mL_H+nL_C-1)\right\}\right]_+ .
$$
Sum times the cell widths, multiply by $u(1+u)/\beta$ and add the normalized charge allowance. The checker starts with voltage cells of width .1, $y$ cells of width .05 and heat endpoints $0,.30,.45,.55,.60,.65,.70,.75$. It subdivides when needed. Each accepted rectangle is checked against .399 by exact comparison.

The program rounds spatial quantities and probabilities outward with scale $10^9$. Exponential arguments are rounded outward to millionths. Three base-1000 digits suffice for the resulting nonnegative indices. In each position the step exponential $e^{-s}$, $0<s\le1$, is enclosed by alternating Taylor sums of orders 23 and 22. Products through exponent 999 use outward rounding at scale $10^{18}$. Multiplication of the three enclosures and directed integer division give the final bounds. The checks on $M$ use Machin's formula and alternating arctangent bounds. The [replay record](bypass.txt) uses floating point only to display rational diagnostics.

## 5. Conclusion

Support the hot heat at $q$ and the cold heat at $p_0-q$, even if the observed power is $p\ne p_0$. Since the cold particle current equals $-p/v$, the price difference adds $bp/v$ to the entropy bound. Combining (2)–(4),
$$
 \begin{aligned}
 q/2-p&\ge 2J(q/4)+J(p_0-q)-c(p-p_0)+bp/v-L-B,\\
 (1-c)(p_0-p)&\ge
 \frac{\beta q^2}{v(1+v)}\left(\frac pq-.399\right).
 \end{aligned}
$$
This yields the stated gap for $p\ge .4005 q$. Smaller powers already lie strictly below the root. Monotonicity gives the same upper bound for the heat cap.

For the reverse inequality use the [high-voltage construction](voltage.md) at fixed $q$ and any power sufficiently close to $p_0$ from below. Its local moment inversion applies here since the Hessian of $A$ at either $(t,0)$ is positive definite for every $t>-1$. Indeed it is the integral of $(x,1)^{\mathsf T}(x,1)$ against the strictly positive density $g(z)z_d$. The scalar residual has derivative $-(1-c)<0$ at the root, leaving positive reserve just below it. The finite-band approximation, four exact controls and internal completion require only this strict reserve and the two nonzero contact profiles. These hold for every $0<q\le .75$. The same applies to the optional fixed-temperature rational realization. This proves equality of the supremum with the root throughout the interval.
