---
title: "The cold endpoint forces voltage to escape"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use [the general maximum-power model](global.md), with $r=T_C/T_H$, $0<r<1$, energy scaled by $T_H$ and power by $T_H^2$. All temperatures in an actual device are strictly positive. A zero-temperature step appears only in the limiting support.

**Proposed computer-assisted theorem.** For every $0<r\le10^{-5}$ the global reciprocal maximum-power supremum is **exactly** the zero-charge scalar value
$$
 P_*(r)=P_\infty(r)=\min_{a>0}\frac{A(a-1,0)+rA(ra-1,0)}a .
$$
Every optimizing sequence at fixed such $r$ sends $V\to\infty$. Both the cutoff and the intermediate numerical margins are conservative. They do not locate the transition to finite optimizing voltage.

Let $L(u)$ be the positive solution of $L e^L=e^{-1-u}$, and put $C=L(0)(2+L(0))$. Write $a_0$ for the unique minimizer in
$$
 \boxed{\displaystyle
 P_0=\min_{a>0}\left(\frac{A(a-1,0)}a+\frac C{a^2}\right),
 \qquad .378240719<P_0<.378240720 .}                                \tag{1}
$$
Then as $r\downarrow0$,
$$
 P_*(r)=P_0-\frac{2r}{a_0}\int_0^\infty
       \left[L(0)-\Psi(F(x),0)\right]dx+O(r^2).                      \tag{2}
$$
The integral is positive. For comparison, the limits of direct and unrestricted directional power in these units are $.316346711\ldots$ and $\pi^2/12$.

## 1. The thermal step

The contact value $\Psi(f,u)=\max_z(u-z)(f-F(z))$ extends continuously to $f=0,1$, where it equals $L(u)$ and $L(-u)$ respectively. At $f=0$ the optimizer is $z=u+1+L(u)$ by stationarity. The other endpoint follows by reflection. At intermediate $f$ the optimizer lies between those two logit choices, since the stationarity equation is increasing in $f$ and in $z$. Thus
$$
 |\Psi_f|=|u-z|\le2+|u|,\qquad
 |\Psi_{fu}|=|1-z_u|\le1 .
$$
The bounds follow also at the endpoints by continuity, using $0<z_u\le1$.

Replace the cold occupation by the filled step at $E=V$. In $y=E-V$ the integrated cold contact value becomes
$$
 \int_{\mathbb R}\Psi(\mathbf1_{y<0},ay+e)\,dy
 =\frac{J(e)+J(-e)}a,\qquad J(u)=L(u)+L(u)^2/2.
$$
Indeed $J'=-L$. For $e=0$ denote the total separate support by $S_0(a)=A(a-1,0)+C/a$. The function $a S_0'-S_0$ is strictly increasing since $S_0''\ge2C/a^3$. At $a=1$ it is negative. The [integer checker](cold.py) shows that at $a_b=1.6286366375$ its absolute value is below $10^{-8}$ and $C>.6$. Thus its zero $a_0$ is in $(1,2)$, proving uniqueness. By convexity the tangent at $a_b$ gives
$$
 S_0'(a_b)+\min(0,S_0(a_b)-a_b S_0'(a_b))
 \le P_0\le S_0(a_b)/a_b .
$$
This uses $a_0\ge1$. The evaluation in Section 4 proves (1).

For $r>0$ put $S_r(a)=A(a-1,0)+rA(ra-1,0)$. The difference in cold terms is
$$
 S_r(a)-S_0(a)=r\int_{\mathbb R}
 [\Psi(F(x),arx)-\Psi(\mathbf1_{x<0},arx)]\,dx.
$$
Consequently $|S_r(a)-S_0(a)|/a\le4r$ for $a\ge1$ and $0<r\le10^{-5}$ by the derivative bound and the two integrals of $F(|x|),|x|F(|x|)$, respectively $2\log2,\pi^2/6$. The positive-temperature minimizer $a_r>1$ from [the general proof](global.md) therefore satisfies $P_\infty(r)>.378$. It is also below 2. Indeed $S_0(2)/2-P_0>.003$ by integrating $S_0''>.15$ on $[a_0,2]$ and using the near-root bound at $a_b$. The quotient increases thereafter.

On this compact range of $a$, the bound on $\Psi_{fu}$ permits replacing $arx$ by zero in the difference integral at cost $O(r^2)$ after multiplication by $r$. Moreover $S_r'-S_0'=O(r^2)$ by the same bound. Strict growth of $a S_0'-S_0$ gives $a_r-a_0=O(r)$. Substitution proves (2) for $P_\infty$. The integrand there is positive since $\Psi(f,0)$ decreases strictly on $0<f<1/2$.

## 2. The voltage tails

At $0<V\le.2$ the hot particle bound in the general proof gives $p\le.2\pi/\sqrt3<.378$. At $V\ge12$ use $a=a_r$, $d=.37/V$, $e=0$. By [the charge susceptibility identity](../2026-12-19-jeffreys/bypass.md), $A_{dd}(a-1,d)\le1/a$. The argument is valid for all $a>0$ by the increasing optimal logit and its infinite limits. Thus the extra hot cost over zero offset is at most $d^2/2$. The direct excess is at most $(aV+d)e^{-V}$ since it pays only above $v=V/(1-r)\ge V$. Comparing the total with $(a+d/V)P_\infty$, we need
$$
 .37^2/2+V^2(2V+.37/V)e^{-V}<.37\cdot.378 .
$$
The left side decreases for $V\ge12$, and the inequality holds at 12. Both voltage tails therefore have strict gaps at each finite bias.

## 3. Compact voltages

For $.2\le V\le12$ first use the thermal step. With $b=aV+d-e$ its direct excess is
$$
 D_0=\int_0^\infty
 \big[b F(V+y)-H(V+y)-L(ay+e)\big]_+\,dy,\qquad
 H(x)=\Psi(F(x),ax+d).
$$
At $y<0$ the direct occupation difference is negative. The [checker](cold.py) bounds
$$
 A(a-1,d)+\frac{J(e)+J(-e)}a+D_0-.377\,b/V<-.00079                 \tag{3}
$$
on the following intervals. Each row uses constant prices throughout.

| Voltage interval | $a$ | $d$ | $e$ | Voltage mesh |
|---|---:|---:|---:|---:|
| .2 to 2 | 1.45 | .43 | -1.08 | .05 |
| 2 to 3.2 | 1.52 | .39 | -.74 | .10 |
| 3.2 to 12 | 1.629 | .12 | -.15 | .10 |

It is useful to restore positive temperature **before** separating the two contact terms from the direct excess. The full integrand is the maximum of the direct and the joint separate scores. Changing the cold occupation at $y=rx$ changes this maximum by at most
$$
 (b+2+|e|+ar|x|) F(|x|).
$$
With $b<21$, $|e|\le1.08$, $a<2$ the integrated change is below $40r$. This is smaller than the margin in (3), so $P_r(V)<.377$ throughout these compact cells. Together with Section 2 and the limit at infinity this proves the theorem, including (2).

## 4. Error analysis and replay

Run **python3 -B cold.py** with assertions enabled. The [output](cold.txt) is diagnostic. Every acceptance test uses integer arithmetic and exact rational constants. Floating point only proposes roots and formats the output.

### Pointwise bounds

Integer intervals at scale $10^{34}$ use outward rounding. For $0\le x\le64$ compute $e^{x/128}$ by the positive Taylor series through degree 32 with tail $<2/(33!\,2^{33})<10^{-34}$, then square seven times. For negative arguments use reciprocals. Enclose $L$ by opposite signs of $z-e^{-1-u-z}$ and the hot optimizer's displacement by opposite signs of
$$
 \ell+(1-F(x))(e^\ell-1)+F(x)(1-e^{-\ell})-w,\qquad w=(a-1)x+d .
$$
Both residuals are strictly increasing in the proposed unknown. Tiny $L$ values can use zero as the lower endpoint. The checker verifies all brackets.

### Zero-offset integral at the reference price

For the two integrands defining $A(a_b-1,0)$ and its slope derivative, take the whole-line trapezoid of mesh $.01$ truncated at $|x|\le32$, using evenness. The error allowance is $2\cdot10^{-11}$ per integral. Here are details justifying it for this price.

In the [strip proof](../2026-12-19-jeffreys/transition.md) use disks of radius $.05$ about real $x$ and $.30$ about the corresponding real displacement. The normalized initial residual is below $.053+.05$ and the derivative of the fixed-point map has magnitude below $e^{.351}-1<.421$. Indeed the logistic factors and complements change relatively by at most $e^{.051}-1<.053$, and the slope is below one. Since $.103+.421\cdot.30<.30$, this is a contraction into the disk. In the strip choose the real base point at $\operatorname{Re}x$. At that point the displacement has the sign of the coordinate and magnitude at most $(a_b-1)|\operatorname{Re}x|$. Thus the complex occupation difference is bounded by $3e^{-|\operatorname{Re}x|}$ by the exponential tails and complements, since $|\operatorname{Im}(x+\ell)|\le.35$. Both integrands are bounded by $8(1+|\operatorname{Re}x|)e^{-|\operatorname{Re}x|}$. The Fourier trapezoid bound is $64/(e^{10\pi}-1)$ and the truncation is below $16(34)e^{-32}$. Their sum is inside the allowance.

### Trapezoids at the three compact-voltage prices

Write $t=a-1>0$ and $z=x+\ell$. The [contact curvature identity](../2026-12-19-corner/continuation.md) is
$$
 H''=-2a g(x)+(ax+d-z)F''(x)+(a g(z)+g(x))z',\qquad 0<z'\le a .
$$
For all $x$, $-H''\le(2a+t|x|+d)e^{-|x|}$. Its majorant has integral $2(2a+t+d)$. On a mesh cell of width $h=.01$ the supremum of the majorant is at most $1/(1-h)$ times its value anywhere in the cell, by the logarithmic derivative bound 1 on either half-line. Hence the hot contact trapezoid on $[-26,26]$ has upwards allowance $h^2 2(2a+t+d)/(8(1-h))$. Add $10^{-8}$ for the two tails by $H(x)\le (t|x|+d)^2e^{d-|x|}/4$ there.

On $x\ge0$, $\ell\ge0$ and $H''\le[ta+tx+d]e^{-x}$. This follows from the same identity and $g(z)\le g(x)$. Since $L''(u)=L(u)/(1+L(u))^3\le e^{-1-u}$, the negative second derivative in $y$ of the unclipped excess at fixed $V$ is bounded by
$$
 [ta+t(V+y)+d]e^{-V-y}+a^2e^{-1-ay-e}.
$$
The integral is $M=[ta+t(V+1)+d]e^{-V}+ae^{-1-e}$. The trapezoid on $[0,26]$ with mesh $h_y=.02$ uses allowance $h_y^2 M/(8(1-2h_y))$, by the logarithmic derivative bound 2 for the majorant. The omitted tail is at most $21e^{-26}<10^{-8}$. Taking positive parts preserves this upper interpolation bound because the clipped endpoint chord is nonnegative and dominates the unclipped endpoint chord.

Finally on a voltage cell $[l,u]$, the integrated negative second derivative majorant of the same unclipped reward in voltage is at most $[2a+ta+t(u+1)+d]e^{-l}$. Add $2(.377)(d-e)/l^3$ for the term $-.377\,b/V$. As above the positive part is bounded by its clipped endpoint chord plus the curvature allowance. Multiplying the combined majorant by $(u-l)^2/8$ and adding the larger of the endpoint residuals proves (3). This check has no assumption on how many direct intervals occur.
