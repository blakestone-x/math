# Uniform upper bounds outside a compact crossing problem

**Proposed analytic reduction.** For two balanced Fermi probes of at most $N$ modes each, only a bounded, dimensionless four-line problem remains for the bound
$\limsup P/\delta^2\le(1+\max(2,N))K_*$. This note handles every sequence outside that problem, including coalescing and escaping states. No existence of a smooth maximizer is assumed. All estimates use only symmetric nonnegative transmissions and the incident mode constraints.

## Notation and two dual estimates

Set $\beta_i=1/T_i$, $c=\beta_C-\beta_H$, $v=V/(T_H-T_C)$, $U=T_H v$, $y=E-U$, $x_i=\beta_i(E-\mu_i)$ and $g(x)=1/(4\cosh^2(x/2))$. Write $M=\max_{x>0}x^3g(x)$ and $K_*=(9/8) (T_H/T_C)(T_H-T_C)^2 M$. Parameterize the four logits by $x_i=x_H+c z_i$ with

$$
z_H=0,\qquad z_A=a y+u,\qquad z_B=b y-w,\qquad z_C=y.
$$

Relabel so $a\le b$ and put $p=1-a$, $q=1-b$. In this note $u,w$ are unscaled energy offsets. Write $s_i=0,a,b,1$ in order $H,A,B,C$ and orient the six edges forward in this order. Put $d_{ij}=z_j-z_i$, $j_{ij}=t_{ij}(f_i-f_j)$, $I_{ij}=\int j_{ij}$ and $D_{ij}=\int d_{ij}j_{ij}\ge0$. Let $I=\int j_H$ and $D=\sum D_{ij}$. Summing the edge contributions against the affine potentials $z_i$, using both balances at each probe and conservation at every energy, gives

$$
D=Q-UI,\qquad 0\le D\le (2/3) L I,\qquad L=\frac32\frac{\delta}{1-\delta}U.
$$

Work along arbitrary feasible sequences with $\delta\downarrow0$, passing to subsequences for limits including infinite ones. In particular fix the limits of $a,b$. Whenever a formula uses a limiting parameter, its denominators must have nonzero limit unless the corresponding term is explicitly omitted.

Choose fixed $\chi_i\in[0,1]$ with $\chi_H=0,\chi_C=1$. Set $\lambda=cL/v$. The affine potentials $\chi_i x_i$ give

$$
\sum_{ij}\int [\lambda (\chi_j x_j-\chi_i x_i)-(x_j-x_i)]j_{ij}
=\lambda(vI+\beta_C D)-c D\ge \lambda vI/3.
$$

Call a pair inactive when its positive contribution is $o(\lambda^3)$. For equal prices the contribution is nonpositive. For distinct prices and $|s_j-s_i|$ bounded away from zero, with at least one of $\beta_i,\beta_j$ bounded, its positive part is at most

$$
(1+o(1))\frac{\lambda^3 m_{ij}|\chi_j-\chi_i|^3}{6 c |s_j-s_i|} M,
$$

where $m_{AB}=N$ and all other $m_{ij}=1$. To see this, exchange labels if needed so $\beta_i$ is bounded. Use $d=x_j-x_i$ as coordinate and denote the common logit at $d=0$ by $X$. Write $x_i=X+k d$ with $k$ bounded. The bracket equals $\lambda(\chi_j-\chi_i)X-(1-O(\lambda))d$ exactly, with the coefficient of $d$ independent of $d$. The current has the sign of $d$ and magnitude at most $m_{ij}|d|\sup g$ on the segment between the two logits. The positive interval is bounded by zero and $\lambda(\chi_j-\chi_i) X/(1-O(\lambda))$. There each logit is $X(1+O(\lambda))$, so $|X|^3\sup g\le(1+O(\lambda))M$. Integrating the triangular quadratic proves the claim. If $X\to0$ or $|X|\to\infty$ the pair is inactive.

For bounded positive inverse temperatures bounded away from zero, diverging $|\mu_i-\mu_j|$ also implies inactivity even when $s_j-s_i\to0$. The same conclusion holds when the slope gap tends to zero and $|\mu_i-\mu_j|$ stays bounded below by a positive constant. Indeed let $m=|\mu_i-\mu_j|$ and $h=|\beta_j-\beta_i|$. Positivity requires $|d|\le C\lambda |x_i|$ and hence $|x_i|\ge c_0 m/(h+\lambda)$ for a fixed $c_0>0$. If $h\le\lambda$, the integral is bounded by a constant times $\lambda^2\int_{|x|\ge c_0 m/(2\lambda)}x^2 e^{-|x|/2}dx=o(\lambda^3)$. If $h>\lambda$, partition the support into shells $n\le|x_i|<n+1$. In a shell the available range of $d$ has length $O(\lambda(n+1))$, so its integral is $O(\lambda^3(n+1)^3e^{-n/2}/h)$. The tail from $n\ge c_0 m/(2h)-1$ gives $o(\lambda^3)$ in both cases.

Thus for prices with all coalescent or jointly divergent slopes either equally priced or inactive,

$$
\limsup\frac{P}{\delta^2 K_*}\le
\sum_{ij}\frac{m_{ij}|\chi_j-\chi_i|^3}{|s_j-s_i|},
\tag{1}
$$

using limiting slopes and omitting equal-price and inactive pairs.

A second estimate concerns individual edges of slope gap bounded away from zero, when $v$ has a finite positive limit. By (1) with prices equal on each cluster of equal limiting slopes, $I=O(\delta^2)$ and $D=O(\delta^3)$. Each such edge has $\int |j_{ij}|=O(\delta^2)$ by bounding directly on $|d_{ij}|\le\delta$ and by $D_{ij}/\delta$ off it. For bounded slopes and a finite limiting crossing logit $X_{ij}$,

$$
\liminf\frac{D_{ij}}{\delta^3}\ge
\frac{2\sqrt2}{3\sqrt c}\sqrt{\frac{|s_j-s_i|}{m_{ij}}}
\, H(X_{ij})\, |i_{ij}|^{3/2},
\qquad H(x)=g(x)^{-1/2}=2\cosh(x/2),
\tag{2}
$$

where $i_{ij}=\lim I_{ij}/\delta^2$ on a subsequence. In fact for each fixed real $R$, the integral of $(\delta R-d_{ij}) j_{ij}$ is at most $\delta^3(c m_{ij} g(X_{ij})|R|^3/(6|s_j-s_i|)+o(1))$ by the same elementary integration. Take the supremum over $R$ after passing to the limit. No absence of reverse currents is assumed.

## Reducing the slope domain

If either slope diverges, take both probe prices equal to the remaining finite slope clamped to $[0,1]$, or zero if both diverge. The probe contributions to (1) are at most one. For finite limits put $l=|a|$, $n=|q|$, $s=l+n$. If $s\ge1$, one can choose $t\in[0,1]$ with $t\le\min(|a|,|b|)$ and $1-t\le\min(|1-a|,|1-b|)$. Indeed each sum of one bound of each kind is at least one by the triangle inequality, $s\ge1$, or $a\le b$. Setting $\chi_A=\chi_B=t$ costs at most $2(t^2+(1-t)^2)\le2$ beyond the direct edge.

For $0<s<1$, replacing $a,b$ by $l,1-n$ can only decrease each slope distance. At $N=2$ choose $\chi_A=t l/s$, $\chi_B=1-t n/s$ for $0\le t\le1$. The four exterior probe terms are bounded by $F(l)+F(n)$ where

$$
F(z)=(t z/s)^3/z+(1-t z/s)^3/(1-z)
$$

with continuous extension at zero. This function is convex on $[0,s]$ because $x^3/y$ is convex on $x\ge0$, $y>0$ (its Hessian is positive semidefinite). Hence the five terms are bounded by

$$
F(0)+F(s)+2(1-t)^3/(1-s)
=1+t^3/s+3(1-t)^3/(1-s).
$$

At $t=\sqrt{3s}/(\sqrt{3s}+\sqrt{1-s})$ the bound is $1+3/(\sqrt{3s}+\sqrt{1-s})^2\le2$ for $1/4\le s<1$. Since the five terms increase with $N$ and their ratio to $N$ decreases, this proves the desired bound for all $N\ge1$ in the same region. The remaining cases have $l+n\le1/4$, so $p,b,b-a\ge3/4$.

## Escapes

If $v\to\infty$, the direct edge is inactive. When both probe inverse temperatures have positive limits, take a further subsequence so each chemical potential difference is bounded or diverges in absolute value. Bounded difference is an equivalence relation. Give the class of $H$ price zero and all other classes price one. All separating pairs are inactive. If $\beta_A\to0$, then $a<0$ in the limit, $p>1$, and $\beta_B$ stays bounded below. Either $BC$ or $HB$ is inactive by diverging chemical potential difference. If $BC$ is inactive use $\chi_A=\chi_B=0$, at cost at most $1/p$. If $HB$ is inactive take $\chi_A=0$ and optimize $\chi_B$ on the two edges $AB,BC$, taking $\chi_B=1$ when $q=0$. Their total cost is

$$
\frac{N}{(\sqrt{b-a}+\sqrt{N|q|})^2}\le\frac{N}{p}.
$$

The only other cost is at most $1/p$ on $AC$. These bounds allow arbitrary chemical potentials at the probe whose inverse temperature vanishes.

For bounded $v$, if $|u|\to\infty$ then $HA$ is inactive by its escaping crossing or by the small slope estimate. Use $\chi_A=\chi_B=1$, costing at most $1+1/b$. If $|w|\to\infty$, use the symmetric bound $1+1/p$.

## Separated offsets and the entropy paid by the two contacts

Let $J=I-I_{HC}$ and $D'=D-D_{HC}$. The hot and cold moment equations give the exact identities

$$
\begin{aligned}
D_{HA}&=uJ-(u+a w/b)I_{HB}+a(D'-D_{HB}/b),\\
D_{BC}&=wJ-(w+q u/p)I_{AC}+q(D'-D_{AC}/p).
\end{aligned}
\tag{3}
$$

For example, the $y$-moment on $HA$ is $D'-(D_{HB}+w I_{HB})/b$. The cold identity uses the corresponding incoming moment.

Assume $\max(|u|,|w|)/L\to\infty$. If $v\to0$, (3) bounds $|J|$ by a constant times $|I_{HB}|+|I_{AC}|$ plus $o(I)$ by dividing the equation with larger offset by that offset. Each of $HC,HB,AC$ has $\int |j_{ij}|\le C(RL)^2 + D_{ij}/(RL)$ for fixed $R>0$, splitting at $|d_{ij}|=RL$ and using $g\le1/4$. Take $R$ large enough to absorb the tail terms into $I$, giving $I=O(L^2)$ and $P/\delta^2\to0$. If instead $v\to0$ and both offsets are $O(L)$, the cut $\{H,A\}\mid\{B,C\}$ has every crossing logit tending to zero, so (1) suffices.

It remains here to consider bounded offsets and $v\to v_0\in(0,\infty)$ with $\max(|u|,|w|)/L\to\infty$. By the escape arguments one may assume that $a\to0$ implies $u\to0$, and that $q\to0$ implies $w\to0$. Indeed otherwise $HA$ or $BC$ is inactive by the estimate for collapsing slopes with nonzero chemical potential separation. Take limits of the bounded offsets and of $k=|w/u|$ in the extended half-line, using $+\infty$ for zero denominator. Take subsequential limits $i=\lim I/\delta^2$, $j=\lim J/\delta^2$ and of each edge current divided by $\delta^2$. These are bounded for $HC,HB,AC,AB$ by (2) and the preceding estimates, and for $HA,BC$ by particle balance. We need only consider $j\ne0$ since the direct edge alone suffices otherwise.

Suppose first that $k\le4$ in the limit. Dividing the hot identity in (3) by $u\delta^2$ gives $|i_{HA}|=r |i_{HB}|$ with $r=l k/b$. If $l>0$, both hot contacts have finite limiting crossing logits, and

$$
X_{HA} i_{HA}+X_{HB} i_{HB}=v_0 j.
$$

This follows from the exact moment balance since replacing $x_H$ by its crossing value on each edge costs at most $\beta_H D_{ij}/|s_j-s_i|$ in the integrated moment. Use (2) for these edges. The dimensionless cost excluding its common factor $2\sqrt2/(3\sqrt c)$ is at least

$$
|i_{HB}|^{3/2}\left[\sqrt b H(X_{HB})+\sqrt l\,r^{3/2}H(X_{HA})\right]
\ \ge\ \frac{|v_0 j|^{3/2}}{\sqrt M}\,
A,\qquad
A=\sqrt{\frac{b}{1+r}}\left(\frac{lr}{b}\right)^{r/(2(1+r))}.
\tag{4}
$$

For $r>0$, take the weighted arithmetic-geometric mean with weights $1,r$ applied to $\sqrt b H(X_{HB})$ and $\sqrt{l r}H(X_{HA})$. The even function $H$ is log-convex, so the geometric mean of its two values is at least $H(v_0 j/((1+r)|i_{HB}|))$, assigning each argument the sign of its edge current. Now use $H(x)\ge |x|^{3/2}/\sqrt M$. When $r=0$ omit the first contact and use $A=\sqrt b$. This also works when $l=0$ because then $u,w\to0$, $i_{HB}=j$ and $X_{HB}=v_0$.

For $k\ge1/4$ the cold argument is identical with $s'=n/(pk)$ replacing $r$, and $n,p$ replacing $l,b$. Call its bound $B$. The hot and cold contact sets are disjoint. We may discard the nonnegative $AB$ entropy entirely.

* For $k\le1/4$, $r\le1/16$ since $l/b\le1/4$. Then $A\ge\sqrt{12/17}\,(1/16)^{1/17}>1/\sqrt2$. Here $l/b\ge r$, and $r^{r/(1+r)}$ decreases for $0<r\le1/16$. The strict numerical inequality follows by $24^{17}>256\cdot17^{17}$. For $k\ge4$ use the cold bound.
* For $1/4\le k\le4$, put $t=r/(1+r)$. As $l/b\ge r/4$, one has
  $$
  A\ge\sqrt b\,t^t(1-t)^{1/2-t}2^{-t}
  \ge\frac{\sqrt b}{2\sqrt{1-t}(1+t)}
  \ge\frac12\sqrt{\frac34\frac{27}{32}}.
  $$
  The middle inequality uses $t^t(1-t)^{1-t}\ge1/2$ and $2^t\le1+t$, with endpoint values by continuity. The last uses $\max(1-t)(1+t)^2=32/27$. The same holds for $B$, giving $A+B>1/\sqrt2$.

Thus by (2) for the direct edge as well, the total satisfies

$$
\liminf D/\delta^3\ge\frac{2\sqrt2}{3\sqrt{c M}}v_0^{3/2}
\left(|i-j|^{3/2}+\frac{|j|^{3/2}}{\sqrt2}\right)
\ge\frac{2\sqrt2}{3\sqrt{3 c M}}(v_0 i)^{3/2}.
$$

The last step is convexity on three summands $i-j,j/2,j/2$. Since $D\le(2/3)LI$, this gives $\limsup P/\delta^2\le3K_*$. In particular the possibility of currents in both directions at the same contact causes no problem.

## Remaining domain

All unhandled sequences have a finite nonzero bias limit, $|a|+|1-b|\le1/4$ in the limit, and $u,w=O(L)$. They require a simultaneous mode estimate around $y=O(L)$. The separated-offset argument does not allow taking $u$ comparable to $L$ in (3), since its discarded entropy terms can then be of leading order.
