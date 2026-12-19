# Locating the first change of voltage to within a millionth of heat

**Proposed computer-assisted theorem.** Use the [reciprocal model](../2026-12-19-jeffreys/frontier.md) with $T_H=2$, $T_C=1$, one mode on each lead and unrestricted finite balanced probes. Let $p_\infty(q)$ be the zero-charge curve and $q_c$ the [first onset](../2026-12-19-jeffreys/change.md) of strict improvement over it at exact heat. Then
$$
 \boxed{1.065979<q_c<1.065980.}
$$
The zero-charge frontier remains exact through heat $1.065979$ for either exact heat or the heat cap. The finite limiting voltages of optimizing sequences at the first onset must be in $(3.106,3.114)$. There is no claim that the winning voltage is unique.

The proof uses a supporting inequality on voltage intervals, lower bounds on the competing curve at seven heats, and a finite-voltage witness. The compact-domain comparisons use [fourteen fixed price vectors](quadrants.txt). There is no need to locate every crossing of two competing rewards, or to recover a continuously varying optimizer.

## 1. The exclusion test

Write $v=V$, $y=x_C-x_H$, $h=x_H=v+y$, $x=x_C=v+2y$, so $dE=2\,dy$. At hot and cold prices $th+d$ and $sx+e$ put
$$
 \begin{aligned}
 a&=1-t+2s,\qquad b=(t-s)v+d-e,\\
 R(v,y)&=(b-ay)(F(h)-F(x))-H(h,th+d)-H(x,sx+e),\\
 D(v)&=2\int_{\mathbb R}[R(v,y)]_+\,dy .
 \end{aligned}
$$
Here $F(x)=(1+\exp x)^{-1}$, $g=-F'$ and the [one-contact functions](../2026-12-19-jeffreys/contact.md) are
$$
 H(x,B)=\max_z(B+x-z)(F(x)-F(z)),\qquad
 A(t,d)=\int_{\mathbb R}H(x,tx+d)\,dx.
$$
The lead price reward is $tq/2+s(p-q)+(d-e)p/v$. Subtract the entropy $q/2-p$ and upper bound each available lead contact by its support $H$. A direct swap displaces both lead contacts simultaneously, while internal exchanges contribute nonpositively. As in the [lower-heat calculation](../2026-12-19-jeffreys/bypass.md), every feasible power satisfies
$$
 0\le G(q,p,v)=q(1/2-t/2+s)-p(1+s+(d-e)/v)
             +2A(t,d)+A(s,e)+D(v).                                  \tag{1}
$$
All prices used in the finite comparison have $0<t\le.2$, $0<d\le.2$, $-.3\le s<0$, $-.2\le e<0$, $d-e\ge.1$. Hence $G$ decreases in $p$, $a\ge.2$, $b>0$ and the positive part vanishes outside $0<y<b/a$.

The [rational exclusion](continuation.py) proves strict negativity of (1) at $p=p_\infty(q)$ in the following domains.

| Heat $q$ | Excluded voltage $v$ |
|---|---|
| $[.75,1.065979]$ | Every $v>0$ |
| $[1.065979,1.065980]$ | $(0,3.106]\cup[3.114,\infty)$ |
| $[1.065980,1.066]$ | $(0,3.095]\cup[3.125,\infty)$ |

For $v\ge10$ use instead the supporting heat slopes at $p_\infty(q)$ and offsets $d=.10/v$, $e=-.15/v$. Throughout the table, $p_\infty(q)>.33q$, $0<t<.20$ and $-.30<s<0$ for those slopes, by [the finite-witness bounds](../2026-12-19-jeffreys/transition.md). The heat prices alone, without $D$, give equality in (1) at the reference. Since $A_{dd}(t,d)\le1/(1+t)$ by the [integrated susceptibility identity](../2026-12-19-jeffreys/bypass.md), the extra contact cost is at most $(.10^2+.15^2/1.4)/v^2$. The additional particle reward is $.25 p_\infty(q)/v^2$. Further,
$$
 D(v)\le 2b e^{-v}\int_0^\infty (e^{-y}-e^{-2y})\,dy
 \le(.5v+.25/v)e^{-v}.
$$
After multiplication by $v^2$ this upper bound decreases beyond 10. The checker verifies that the particle reward dominates both costs at 10, uniformly in the given heat range.

For the remaining compact interval use the strict upper bounds below, including uniform slack as $v\downarrow0$. The first row of the table together with the [small-heat certificate](../2026-12-19-jeffreys/bypass.md) rules out any earlier strict improvement. If the onset equaled the upper endpoint of that row, the [coexistence argument](../2026-12-19-jeffreys/change.md) would give a sequence at that heat tending to the zero-charge power with a finite positive limiting voltage. Each comparison is strict with slack uniform locally on the positive voltage axis. Since the coefficient of $p$ is bounded on compact subsets there, such a sequence is impossible. This proves the strict lower endpoint of the theorem. The same reasoning confines finite positive limiting voltages at the onset to the stated open interval once the upper endpoint is proved. The return-moment bound excludes a zero limiting voltage. Monotonicity of $p_\infty$ on these heats gives the heat-cap claim.

## 2. Replacing a continuum of heats by chords

For each of the following rows the checker establishes $p_\infty(q)>p_-$.

| $q$ | $p_-$ |
|---:|---:|
| .75 | .3006746093 |
| .87 | .3325007325 |
| .97 | .3549239467 |
| 1.06 | .3717279263 |
| 1.065979 | .3727267041 |
| 1.065980 | .3727268699 |
| 1.066 | .3727301858 |

To verify an entry, show $q/2-p_->2J(q/4)+J(p_--q)$. At either argument $u$, the true maximizing heat slope $\lambda=J'(u)$ is in $[-.30,.20]$. Indeed the checker gives $A_t(.20,0)>.269$, $A_t(-.30,0)<-.760$, and the arguments are strictly intermediate. For any proposed slope $w$, convexity gives
$$
 J(u)\le w u-A(w,0)+(\lambda-w)(u-A_t(w,0)).
$$
Use the largest product at the four interval corners of the last term. The trial slopes are decimals in the checker. No numerical inverse is assumed exact.

By concavity the entire reference curve lies above the chords of these lower points. For fixed prices and voltage, (1) is affine in heat and power, with strictly negative power coefficient. Thus it suffices to prove $G(q,p_-,v)<0$ at both ends of each relevant chord. The first column of the price table specifies one of three groups. Group 0 uses the first two heats, group 1 the next consecutive pair starting at .87, and group 2 all the heats starting at .97. A heat endpoint at 1.065980 or 1.066 is skipped only on voltage cells strictly inside its respective permitted window. Since the narrower window is contained in the wider one, every claimed chord comparison retains both required endpoints.

## 3. Integrating the direct excess without finding its zeros

Write $K(X)=H(X,\tau X+\delta)$ and $z=X+\ell$ for its maximizing logit. For $X\ge0$ put $r=1+\tau$, $\rho=g(X)/g(z)$ and $m_0=(1-F(X))e^\ell+F(X)e^{-\ell}$. The contact equation gives
$$
 z'=\frac{r+\rho}{1+m_0},\qquad
 m_0-\rho=g(X)(e^\ell+e^{-\ell}-2)\ge0 .
$$
Thus $0<z'\le1+\max(0,\tau)$. Differentiation of the optimized reward yields
$$
 K''=-2r g(X)+(\tau X+\delta-\ell)F''(X)
       +(r g(z)+g(X))z' .
$$
For the hot price, $z\ge X$ and $0\le tX+d-\ell\le tX+d$. For the cold price, $z\ge(1+s)X+e$, $sX+e-\ell\le0$, and $1-2(1+s)\le0$. Using $0\le F''(X)\le g(X)\le e^{-X}$ we obtain
$$
 K_H''(X)\le[t(1+t)+tX+d]e^{-X},\qquad
 K_C''(X)\le(1+s)e^{-e-(1+s)X}.
$$

Consider a voltage interval $[L,U]$. Use $m=1$ for differentiation in $v$ and $m=2$ for differentiation in $y$, the respective slopes of the cold logit. In the latter calculation voltage is fixed and $L=U=v$. Write
$$
 W=(t-s)U+d-e,\qquad J_m=|(1+t)-m(1+s)|.
$$
When interpolating an interval that contains a positive reward, $|b-ay|\le W$ over it. For voltage interpolation, the value can drop below zero by at most $(t-s)(U-L)\le W$. For energy interpolation, a mesh no larger than .05 suffices since $0<a\le1$ and $W\ge.1$. If the reward is everywhere nonpositive there is nothing to bound.

The negative of the second derivative of the **unclipped** reward is therefore bounded above by
$$
 \begin{aligned}
 M_m(y)={}&[2J_m+W+t(1+t)+t(U+y)+d]e^{-L-y}\\
 &+(2mJ_m+m^2W)e^{-L-2y}
 +m^2(1+s)e^{-e-(1+s)(L+2y)} .
 \end{aligned}
$$
This follows by the product rule for the direct term and the two contact estimates. Its integral over $y\ge0$ is
$$
 \mathcal M_m=
 \left[2J_m+W+t(1+t)+t(U+1)+d+\frac{2mJ_m+m^2W}{2}\right]e^{-L}
 +\frac{m^2}{2}e^{-e-(1+s)L}.
$$

A function with second derivative at least $-M$ lies below its linear interpolant plus $M$ times the squared width divided by eight. At each positive point apply this to the unclipped reward and enlarge both endpoint values to their positive parts. At each other point the inequality already holds. This handles every possible change of sign without counting zeros.

* **Energy step.** At an endpoint voltage integrate the piecewise linear interpolant of the positive parts on a mesh of size $h\le.05$. The upward error allowance for $D$ is $h^2\mathcal M_2/[4(1-2h)]$. Indeed the largest value of $M_2$ on a cell is bounded by $e^{2h}\le1/(1-2h)$ times its value at any point of that cell. The factor two in $D$ is included. The integrand vanishes at zero and at or beyond $b/a$, so the trapezoid sum only needs mesh points strictly between them.
* **Voltage step.** Between endpoint voltages use the two bounds just computed, linearly interpolated, plus $(U-L)^2\mathcal M_1/4$. Add $p_-(d-e)(U-L)^2/(4L^3)$ for the concave term $-p_-(d-e)/v$ if $L>0$. If $L=0$, replace that term throughout by its upper value at $U$, requiring no derivative estimate.

The maximum of the resulting affine part occurs at an endpoint. When either heat endpoint fails the strict comparison, bisect the voltage interval and try again. The checker chooses the first mesh $h=.05/2^k$ with $h\le(U-L)/2$. The final comparisons are exact rationals for every covered voltage, including interval boundaries.

## 4. Exact comparisons and analytic errors

Run **python3 -B continuation.py** with assertions enabled. The [output](continuation.txt) records 235 final voltage cells, 2,293,135 evaluations of the direct excess across those panels and their refinements, and a largest accepted upper residual below $-2.76\cdot10^{-9}$. Floating-point Newton steps only propose trial displacements. Printed diagnostics use floating point. Every acceptance test uses integer or rational arithmetic.

### Arithmetic

The node and logit scale is $S=10^{16}$ and the exponential table scale is $E_*=10^{32}$. For an integer $0\le X<100S$, factor $\exp(-X/S)$ using five base-10000 digits. Each digit position uses a step exponential with argument in $[-1,0]$, bounded below by its degree-39 Taylor sum rounded down at scale $E_*$. The degree-40 term is less than one unit on that scale. Each multiplication to the next power loses less than three units including rounding, since the factors are nonnegative and at most one. Multiplying all five lower bounds and rounding down again therefore loses fewer than $5\cdot9999\cdot3+1<160000$ units. This also leaves room for one further unit of rounding in $u/(1+u)$ because this map has derivative at most one for $u\ge0$. Positive exponentials use reciprocal enclosures when needed.

The program's occupation lower value at scale $S$ is within two units of the true value, with complements used on the negative side. Thus the difference of two stored occupations is within two units of their true difference. At direct-excess nodes the program evaluates the contact objective at any proposed logit to get a lower bound on the support, subtracting two units of occupation error times the absolute price gap. Zero is another valid lower bound. The direct term uses the opposite rounding.

### Whole-line integrals

The [strip argument](../2026-12-19-jeffreys/transition.md) for $|t|\le.30$, $|d|\le.20$ gives analyticity for $|\operatorname{Im}x|\le.1$ and an integrable majorant $10(1+|\operatorname{Re}x|)e^{-.7|\operatorname{Re}x|}$ for both $A$ and $A_t$. Our mesh .02 gives infinite trapezoid error at most $140/(e^{10\pi}-1)<3.3\cdot10^{-12}$, with truncation outside $[-64,64]$ below $10^{-16}$. Negative nodes can equivalently be evaluated at the positive argument with offset of opposite sign.

The real optimizer equation for the displacement is
$$
 G_0(\ell)=\ell+(1-F(x))(e^\ell-1)+F(x)(1-e^{-\ell})-tx-d=0.
$$
At the trial displacement the checker verifies $|G_0|<10^{-11}$ with the higher-precision exponential enclosures. Hence the displacement error is below $10^{-11}$ by $G_0'\ge1$. The derivative of the objective in $\ell$ is $-g(x+\ell)G_0(\ell)$. Thus the error in the objective value is below $10^{-22}$ per node. For the $A_t$ integrand, the displacement contributes at most $10^{-11}|x|e^{.21-.7|x|}$, since the true $x+\ell$ lies between $x$ and $(1+t)x+d$. Its mesh sum times the step is below $6\cdot10^{-11}$ using $\sum_{k\ge1}kz^k=z/(1-z)^2$ for $z=e^{-.014}$. The occupation rounding adds at most $2\cdot10^{-16}$ times 64 per node before multiplication by the step, using the checked $|\ell|\le21$. These bounds fit the allowance $10^{-10}$ per whole-line integral.

## 5. A strict upper endpoint

Run **python3 -B upper_heat.py** with [transition.py](../2026-12-19-jeffreys/transition.py) on PYTHONPATH. The [second witness](upper_heat.py) uses the same quadrature and exact moment restoration as the [finite witness at 1.066](../2026-12-19-jeffreys/transition.md). It gives
$$
 q=1.065980,\quad v=3.109922,\quad
 p=.372726873912>.372726871912>p_\infty(q).
$$
The supporting reference slopes are $.19727311931637673,-.28238240878859605$. The [upper residual test](upper_heat.txt) at the intermediate power is below $-7.17\cdot10^{-10}$ before the quadrature allowance, which is at most $3\cdot10^{-14}$.

Use the direct interval
$$
 .3360210161232717<y<3.6158972193818157
$$
and separate contacts elsewhere with
$$
 \begin{aligned}
 (t,d)&=(.1586534108062926,.11158771579811089),\\
 (s,e)&=(-.2597759481324215,-.17779311882804327).
 \end{aligned}
$$
The range and strip bounds in the finite witness apply unchanged. Before allowing for quadrature error each dimensionless moment error is below $10^{-12}$ and the entropy reserve exceeds $4.6\cdot10^{-9}$. With the $10^{-14}$ allowance on each integral, the four errors remain below $2\cdot10^{-12}$ and the reserve exceeds $4.5\cdot10^{-9}$. Use the same two unit-length intervals of means $-1,1$ on each contact. Each corrective occupation change has magnitude at most $2\cdot10^{-12}$ and total cost is at most $3\cdot10^{-10}$ by the same derivative bound of 25. Strict reserve therefore remains for the finite completion. This witness proves strict improvement, which persists under sufficiently small dilution by continuity of the reference. Hence the onset lies strictly below 1.065980.

The bracket is dimensionless with $k_B=h_{\rm Planck}=1$. Physical calibration uncertainty is outside these bounds. Neither estimate gives a useful upper bound on internal resources.
