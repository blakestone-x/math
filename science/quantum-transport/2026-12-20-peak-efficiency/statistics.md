# Sharp efficiency at stationary power from Bose to Fermi occupations

Consider the [fixed-spectrum efficiency problem](efficiency.md) with the same occupations in both reservoirs, chosen from
$$
       F_\rho(x)=\frac{1}{e^x+\rho},\qquad -1\le\rho\le1.
$$
The endpoints give Bose–Einstein and Fermi–Dirac statistics. The midpoint is Maxwell–Boltzmann. The interpolation here is a family of occupation laws. No claim of a particular microscopic realization for intermediate $\rho$ is needed.

Use the hot temperature as energy unit. Write $r=T_C/T_H\in(0,1)$, $s=1-r$, $t=s/r$, $w=(\mu_C-\mu_H)/s$ and
$$
   x=E-\mu_H,\quad y=(x-sw)/r,\quad \phi=F_\rho(x)-F_\rho(y).
$$
Assume a fixed nonzero nonnegative transmission measure $\sigma$, with absolute integrability and differentiability under the integral for the indicated currents and power. Take both chemical potentials strictly below the bottom of the support, as appropriate for Bose statistics. The estimates also apply for $\rho\ge0$ without this support condition at stationary points with $w>0$. For $\rho=1$ either polarity is covered by reflection as in the original proof. In the below-support problem positive power requires $w>0$, because $w\le0$ implies $y>x$.

**Proposed theorem.** At every interior positive-power stationary point with both chemical potentials free, the efficiency is bounded above by a sharp value $\eta_\rho(r)$, continuous and strictly increasing in $\rho$ for every fixed $r$. In particular
$$
 \begin{aligned}
    \eta_{-1}(r)&=1-\sqrt r,\\
    \eta_0(r)&=\frac{s^2}{s+r\log(1/r)},\\
    \eta_1(r)&=\frac{s w_0}{x_*}
 \end{aligned}
$$
with the single-line Fermi data of [the voltage theorem](../2026-12-20-optimal-bias/voltage.md). For $\rho>-1$ equality requires a single line and is attained there. For the Bose law the bound is strict. In every case it is the supremum at global maximum power for a single full-transmission interval with the potentials below the support. Thus the Bose result gives the Curzon–Ahlborn value, without an assumption of endoreversible dynamics.

## 1. The line and the ordering of the bounds

Write $g=-F_\rho'$ and $A=(e^x-\rho)/(e^x+\rho)$. Then
$$
           g'=-Ag,\qquad A'=2\rho g=(1-A^2)/2.
$$
For a single line at a positive stationary point put $a=A(x)$ and $b=A(y)$. The particle current $I=\int\phi\,d\sigma$ gives power $P=swI$. Differentiating in both potentials gives, for general spectra,
$$
             sw\int g(x)\,d\sigma=I=(sw/r)\int g(y)\,d\sigma.    \tag{1}
$$
For a single unit line, $y>x>w>0$. For $\rho\ne0$, $A(y)-A(x)=2\rho\phi$ and $g(y)=r g(x)$ yield
$$
         b=\sqrt{s+r a^2},\qquad w=\frac2{a+b},\qquad
                        x-w=\frac{y-x}{t}.                       \tag{2}
$$
For $\rho=0$ the same formulas hold with $a=b=1$, $y-x=\log(1/r)$ by (1).

For $\rho\ne0$ set $q=-\log|\rho|$, $m=x+q$, $n=y+q$. On $m>0$ put $a=\tanh(m/2)$ for $\rho>0$ or $a=\coth(m/2)$ for $\rho<0$. Define $n>m$ from $b$ by the same hyperbolic function. The equation for $m$ is
$$
              R(m)=\frac{m-r n}{s}-\frac{2}{a+b}=q.
$$
In each branch,
$$
                \frac{dn}{dm}=\frac{a}{b},\qquad
                R'(m)=\frac{2}{b(a+b)}>0 ,
$$
by (2) and $da/dm=(1-a^2)/2$. The residual tends to infinity with $m$, since
$$
              \Delta=n-m=2\operatorname{atanh}\frac{s}{b+ra},     \tag{3}
$$
by the difference identity $(b-a)/(1-ab)=s/(b+ra)$. The right side has a finite limit as $a\to1$. For the positive branch $R(0)<0$ by continuity. For the negative branch $R(0+)=0$ since $a,b\to\infty$ and $n\to0$. Thus for $\rho>-1$ there is a unique solution, yielding $x_*=m-q>w_0=2/(a+b)$ and $y_*=n-q$. For $\rho=-1$ there is no positive interior stationary point of a single line.

Define
$$
         u_*=\frac{x_*}{w_0}-1=\frac{(a+b)\Delta}{2t},
          \qquad \eta_\rho=\frac{s}{1+u_*}
$$
for $\rho>-1$ with the stated $\Delta=y_*-x_*$ at zero. At $\rho=-1$ use the limit $u_*=\sqrt r$ as $m\downarrow0$, obtained directly from (3).
The limits from both sides at $\rho=0$ agree by $m\to\infty$, $a,b\to1$. Differentiating,
$$
 \frac{d}{dm}[(a+b)\Delta]
        =\frac{1-a^2}{2b}\big[(b+ra)\Delta-2s\big].
$$
The bracket is positive since $\operatorname{atanh} z>z$ on $(0,1)$. As $dm/d\rho=-1/(\rho R')$, $u_*$ is strictly decreasing in $\rho$ on both open branches. This proves the claimed ordering and continuity.

## 2. Tangent inequalities

Use the signed coordinate $u=x/w-1$, so $y=w(1+u/r)$ and $\phi$ has the sign of $u$. For $u>0$ put $z=twu$ and
$$
 \begin{aligned}
 H_w(u)&=\frac{swg(x)}{\phi}
     =\frac{sw}{2}[\coth(z/2)+A(x)],\\
 C_w(u)&=\frac{swg(y)}{r\phi}
     =\frac{sw}{2r}[\coth(z/2)-A(y)].
 \end{aligned}
$$
These follow by substitution, and both ratios equal one at $w_0,u_*$ for $\rho>-1$.

At fixed $u>0$, $H_w$ increases strictly with $w$. Indeed $w\coth(cw)$ does so for $c>0$, and so do $w\tanh(cw+q/2)$ and $w\coth(cw+q/2)$ for $q\ge0$. Meanwhile $C_w$ decreases strictly. To see this, write $\alpha=tu/2$, $\beta=(1+u/r)/2>\alpha$. For $\rho\ne0$ the cold ratio is a positive multiple independent of $w$ of
$$
       \frac{w}{\sinh(\alpha w)}
       \frac{D((\beta-\alpha)w+q/2)}{D(\beta w+q/2)}
$$
with $D=\cosh$ for $\rho>0$ and $D=\sinh$ for $\rho<0$. Both factors decrease strictly by logarithmic differentiation and strict increase of $cD'(cw+q/2)/D(cw+q/2)$ in $c>0$. At $\rho=0$ use $C_w=tw/(e^{twu}-1)$.

At fixed $w>0$, $C_w$ is strictly decreasing and strictly convex in $u>0$. For $\rho\ge0$ this follows directly from $\coth$ and the constant or negative hyperbolic tangent term. For $\rho<0$ it follows from the same properties of
$$
        \coth(cu)-\coth(du+e),\qquad 0<c<d,\ e>0.
$$
Indeed $c/\sinh(cu)$ decreases in $c$, as does $[c/\sinh(cu)]^2\coth(cu)$. Compare first and second derivatives, using also the strict decrease of the hyperbolic factors in their arguments.

For $\rho\le0$ the hot ratio too is strictly decreasing and strictly convex in $u>0$. For $\rho>0$ we need a supporting tangent at $u_*$ for each $w\le w_0$. The [Fermi argument](efficiency.md) extends with the shift. Put $K=t/(4\sinh^2(z/2))$. Then
$$
       H_w'=sw^2[\rho g(x)-K],\qquad
       H_w''=sw^3[t\coth(z/2)K-A(x)\rho g(x)] .
$$
Here $\rho g(x)/K=\sinh^2(z/2)/(t\cosh^2((x+q)/2))$. For $t\le1$ this is strictly below $t$ by $\sinh(tv)\le t\sinh(v)$, $v>0$. Thus $H_w'<0<H_w''$. For $t>1$ the ratio is increasing, with logarithmic derivative $w[t\coth(z/2)-A(x)]>0$. At $u_*$ it is strictly below one since $z\le\Delta$ and
$$
      \sinh^2(\Delta/2)
        =\frac{(b-a)^2}{(1-a^2)(1-b^2)}
        =\frac{s^2}{r(a+b)^2}<t
$$
by $b>\sqrt s$. Until the ratio reaches one, $H_w'<0<H_w''$. Afterwards $H_w'\ge0$. Thus in all cases with $\rho>-1$ and $w\le w_0$ the tangent at $u_*$ lies strictly below $H_w$ elsewhere and has negative slope.

## 3. The efficiency comparison

For $\rho>-1$ and $w\le w_0$ take a convex combination of $H_w,C_w$ equal to one at $u_*$ by their opposite monotonicities in $w$. For $w>w_0$ use $H_w>H_{w_0}$ and the supporting tangent of $H_{w_0}$. In either case there are $\theta\in[0,1]$ and $\kappa>0$ such that
$$
          \theta H_w+(1-\theta)C_w\ge 1-\kappa(u-u_*)
$$
for $u>0$, strictly away from $u_*$.

For $\rho=-1$ take $\theta=1$. The strict inequality $\coth v>1/v$ for $v>0$ gives
$$
         H_w(u)>\frac r u+\frac{s}{1+u}.
$$
The right side decreases strictly, is strictly convex, and equals one at $u_*=\sqrt r$. Its tangent yields the same inequality with strictness everywhere.

Multiply by $\phi$. This yields
$$
  \theta swg(x)+(1-\theta)(sw/r)g(y)\ge[1-\kappa(u-u_*)]\phi.
$$
The inequality also holds strictly at $u\le0$ by the sign of $\phi$. Integration and (1) imply $\int(u-u_*)\phi\,d\sigma\ge0$ and thus
$$
      Q=\int x\phi\,d\sigma\ge w I(1+u_*),\qquad
      \frac P Q\le\eta_\rho .
$$
The Bose inequality is strict. Otherwise equality forces a single energy at $u_*$ and $w=w_0$ by (1) and strict monotonicity of $H_w(u_*)$.

## 4. Sharpness for a single interval

Take full transmission on $[0,h]$. Write $A_0=-\mu_H$, $V=\mu_C-\mu_H$, so $0<V<A_0$ in the positive-power problem. Normalize each current by $h$. First suppose $\rho>-1$. At a single line of energy zero, positive power vanishes or becomes negative at $V=0$ or $V=A_0$ and goes uniformly to zero from above or lower as $A_0\to\infty$, by the exponential hot tail. The power is positive somewhere, hence has an interior maximum. By Section 1 this maximum is unique. For shrinking intervals the same tail bound is uniform, and the normalized powers and heats converge uniformly on compact subsets of the closed control triangle to the line values. Thus maxima exist in the interior for sufficiently small $h$, all maximizing settings converge to the line optimum, and efficiency tends to $\eta_\rho$.

For the Bose law at fixed $h>0$ the power again has a positive interior maximum. In fact as $A_0\to0$ the normalized power is bounded above by
$$
            \frac{A_0}h\log(1+h/A_0)\to0
$$
by $F_{-1}(x)\le1/x$. At $V\uparrow A_0$ with $A_0$ bounded and bounded away from zero, the cold integral diverges, and the other boundaries are as before.

At a single energy in the interval write $a_0=V/x\in(0,1)$, and let $p=V\phi$, $j=x\phi$ denote its power and heat. On positive contributions,
$$
        p < V(1/x-1/y)=a_0[1-r/(1-a_0)]
                              \le (1-\sqrt r)^2 ,
$$
since $g(z)=1/(4\sinh^2(z/2))<1/z^2$. The last function of $a_0$ has unique maximum at $a_c=1-\sqrt r$. The trial $A_0=\sqrt h,\ V=a_c A_0$ yields $p\to a_c^2$ uniformly on the interval by $F_{-1}(z)\sim1/z$. Hence at maximizing settings the mean of $p$ tends to $a_c^2$. Since $p\le a_c^2$ everywhere this gives $L^1$ convergence in the uniform interval probability, and $a_0\to a_c$ in probability by the strict scalar maximum. Consequently $j=p/a_0\to a_c$ in probability. Its positive part is bounded by one, and on negative contributions $a_0>s$ gives $|j|\le |p|/s$, with vanishing negative-part mean. Thus the normalized heat tends to $a_c$, proving sharpness at global maximum power also in the Bose case.
