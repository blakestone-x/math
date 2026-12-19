---
title: "Temperature-dependent ceilings for directional transport with independent probes"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed refinement.** Under the hypotheses of *A uniform power
bound for directional transport with independent probes*, the
normalized limiting power supremum is at most the following values.
The bounds allow both the finite probe count and the individual
capacities to grow as the relative Carnot deficit vanishes. There
is one mode at each lead and transmission between distinct probes is
forbidden.

| Upper limit on $T_H/T_C$ | Upper limit on $\limsup P_{\max}/(K_*\delta^2)$ |
|---|---:|
| $3/2$ | 2.88 |
| $2$ | 2.94 |
| $5/2$ | 3 |
| $3$ | 3.08 |
| $4$ | 3.18 |
| $6$ | 3.30 |
| $10$ | 3.40 |
| Any fixed finite ratio | 3.50 |

Here $P_{\max}$ includes the supremum over all allowed probe systems.
The final row uses the separate slope-dependent refinement in
*Slope-dependent prices give a universal directional ceiling of
seven halves*. All displayed decimal bounds
are exact upper bounds. A consequence for $T_H/T_C\le2$ is a strict
separation from the achievable coefficient three of the reciprocal
two-probe network with a link between those probes.

The extra information is that, at a fixed logit separation between
the external reservoirs, the hot logit used in the chord estimate
has a temperature-dependent upper bound. To exploit this, we extend
the polynomial envelope argument to smaller values of its parameter.
A second interval certificate checks only scalar Fermi inequalities.
This note uses the notation and equation numbers of the preceding
paper.

# Extending the envelope

Keep all five price rules unchanged, now allowing

$$
 \sqrt2-1\le a<1,\qquad b=1/a,\qquad
 r=1/(1+a)\le1/\sqrt2 .
$$

Use $N=a/(1-a)$, $R=1/(1-a)>1$, $D=t(1-t)/2$.
The four elementary comparisons following (3) hold as stated.
For example $D+a t^2/4$ is nonpositive from $2/(2-a)\le R$
onward, and $D+p^2/(4b)$ is nonpositive to the left of $-N$.
The bounds on price coefficients and on $kA$ are unchanged.

The original proof used $b\le2$ or $a\ge1/2$ in several quadratic
estimates. We give explicit replacements here. All involve the
forward-leg expression $P=D-zu$ in (1).

## Two negative-side inequalities

For $t=-q<0$ and $0\le y\le q$ define

$$
 B_1=D+(1+q)y-a y^2,\qquad B_2=D+b y(q-y).
$$

When $0\le y\le r(q-N)$ we have $B_1\le0$. Indeed $B_1$ increases
on that interval since $2ar<1$, and at $r(q-N)$ it equals

$$
 (r^2-1/2)q(q+1)-rN-a r^2N^2\le0 .
$$

When $y\ge r(q-N)$ we have $B_2\le0$. If $q/2\le r(q-N)$
then $B_2$ decreases from this threshold, and $B_2=B_1$ there
by direct substitution. Otherwise $q\le2rN/(2r-1)$, and
$D+b q^2/4\le0$. To see the latter for $b>2$, use

$$
 \frac{2rN}{2r-1}=\frac{2a}{(1-a)^2}
 \le\frac{2a}{1-2a}=\frac2{b-2}.
$$

For $b\le2$ it holds for every $q>0$.

## Two positive-side inequalities

For $t\ge1$ and $u\ge0$ let $d=t-u$ and

$$
 C_1=D+(t-1)u-a u^2,\qquad C_2=D+b u d .
$$

If $u\le r t+(1-r)R$ then $C_1\le0$.
Indeed $D+(t-1)^2/(4a)\le0$ for all $a\ge1/2$, and for
$a<1/2$ through $t=1/(1-2a)$. Above this threshold, which is
greater than $R$, the vertex $(t-1)/(2a)$ exceeds $t$.
The maximum on the indicated interval is at $u=r t+(1-r)R$,
where direct substitution gives

$$
 C_1=C_2=(r^2-1/2)t(t-1)-r(1-r)R^2\le0 .
$$

If $t\ge R$ and $d\le(1-r)(t-R)$ then $C_2\le0$ as well.
This follows by maximizing $d(t-d)$ on the indicated range up to
$(1-r)(t-R)<t/2$, giving the same endpoint identity.

## Applying these replacements

* In case 1 the two prices are $w=-h u,z=-l d$ with
  $a\le h\le l\le b$. When $ud>0$ the larger path is $P$.
  At $t=-q<0$ take $y=-u\in[0,q]$ and use
  $P\le\min(B_1,B_2)$. At positive $t$ the condition $u,d>0$
  forces $t\ge R$ by the saturation threshold. Use
  $P\le\min(C_1,C_2)$. At least one of the corresponding
  inequalities applies to each point.
* Case 2 retains the negative-side estimate by $B_1$.
  For $t>1$, $u=s t+A\le s t+(1-s)R$.
  At $t\ge R$ this gives $u\le r t+(1-r)R$, since $s\le r$.
  For $1<t<R$ the unconstrained quadratic estimate for $C_1$
  already applies. Thus $P=C_1\le0$ for all $t>1$.
* In case 3, for $t=-q<0$ with $ud>0$, set $y=-u$.
  Here $A\le sN$ and $s\ge r$, so
  $y\ge s(q-N)\ge r(q-N)$ when $q\ge N$. If $q<N$ the
  required inequality $y\ge r(q-N)$ is automatic. Use $P=B_2$.
  For $t>0$ with $ud>0$ we have $t\ge R$ and
  $d\le(1-r)(t-R)$, giving $P=C_2\le0$.
* Case 4 is unchanged because its affine interpolation uses
  only the already proved boundaries.
* In case 5, if $t>1$ and $u\le0$ then
  $P=D+(t-1)u-\gamma u^2\le0$. If $u>0$ use
  $P\le C_1$. For $1<t<R$ the unconstrained estimate applies,
  while for $t\ge R$ we have $u\le s t+(1-s)R\le R$
  since $s<0$.

All other comparisons are unchanged. In particular the reverse path
in case 3 uses $D+p^2/(4b)$, which is valid because $b\ge1$.
This proves the same envelope (2) and integrated cost (3) throughout
the enlarged parameter range.


# The temperature-dependent chord bound

Let $\Gamma$ be the upper limit on $T_H/T_C$ in the chosen row
and set $\sigma=1/(\Gamma-1)$. Then
$\beta_H/c=T_C/(T_H-T_C)\ge\sigma$. After reflecting the external
logits as in the preceding paper, the hot logit obeys

$$
 X_0\le v-\sigma|x_C-x_H|=v-\sigma p_0 m .
$$

In fact for $E<U$ it is $v-\beta_H |E-U|$ and for $E>U$ it is
$-v-\beta_H|E-U|$. In the notation of (9), this restricts the
last box coordinate to

$$
 0\le E_0\le \exp(v_{\max}-\sigma p_0 m). \tag{12}
$$

The reductions below cover $0<v\le8$ and $a\ge0.424$.
For $v>8$ use the original large-bias choice
$B=v+1,\ a^2=B/(B+3)$. Its weighted bound is at most
$14 K(8)/K(13/4)<2.88$ by the same monotonicity calculation.
The escape-to-infinity proof therefore needs no change.

* For $x\le1/8$ use $b x<a$ since $a^2>1/8$. For
  $x\ge1/8,\ m\ge96$ the first fraction in (9) is bounded by
  $2(1+e^8)e^{-12}<1/8$. These give strict positivity of (9).
* For $p_0\ge4$ one has $\mathcal A=a$,
  $\mathcal B=bx$ and $\mathcal D=p_0-bx$ increasing.
  The remaining positive fraction also increases in $p_0$.
  The upper bound in (12) decreases, so it suffices to check
  $p_0=4$ at the same $E_0$.
* For $1\le p_0\le4$ and $m\le10^{-4}$ use a linear chord
  comparison. In the linear case $G(z)=z$,
  $zV_a(z)\le r^2$ on $[0,1]$. Indeed $z(1-a z)$ increases
  on $[0,r]$ while $b z(1-z)$ decreases on $[r,1]$.
  Thus the difference between the right and left of (8) is
  at least $1-2r^2$. The normalized expression in (9) is at
  least as large since the divisor $\xi G(\xi)$ is at most one.
  In that expression the linear values of the two fractions are
  $1-x$ and $p_0-1$. For the actual Fermi chord they are bounded
  above by $(1-x)e^m$ and below by $(p_0-1)e^{-p_0m}$,
  respectively. This follows by integrating $g$ over the
  respective logit segments and using $|(\log g)'|\le1$.
  Since $\mathcal B\le b<2.5$ and $\mathcal D\le4$, the change
  costs at most $2.5(2m)+4(3)(4m)=53m$. This is strictly less
  than $1-2/(1+0.424)^2$ in the stated range.

It remains to certify (9) on
$1\le p_0\le4,\ 1/8\le x\le1,\ 10^{-4}\le m\le96$ with (12).
Use the same directed-rounding bounds and quadratic test as in
the preceding proof. For each box take the lower endpoints of
$p_0,m$ in the exponential in (12), rounding its result upward.
All arguments of negative exponentials lie in $[-768,0]$.
The previous repeated squaring enclosure remains valid, since
$768<2^{28}$. For positive exponents through eight the same
degree-60 series and twice the next term suffice.
As before, strict comparisons on compact sets and strict margins
in the analytic reductions imply (6).

# Exact bias partition and replays

For each row use consecutive bias intervals with endpoints

$$
 0,\ 3.45,\ 3.55,\ 3.65,\ 3.8,\ 4,\ 4.5,\ 5,\ 6,\ 8.
$$

For the target coefficient $C$ of that row and the upper bound
$k_0$ on $K(v)/K_*$ computed as in the preceding paper, take
the largest multiple of $10^{-5}$ at most

$$
 \sqrt{\frac{C-2k_0}{C+2k_0}} .
$$

All resulting values are at least $0.424$. The integrated bound
(3) is then at most $C$ after bias weighting. Each interval is
certified at its upper bias in (12), with the lower bias used for
power weighting once above the first interval. The first interval
simply uses $k_0=1$.

Run `python3 thermal_check.py` for all rational checks. The script
verifies 357,589 terminal boxes across the seven additional
temperature ranges. The output in `thermal.txt` lists the choices
and box counts. The optional `stress.py` uses NumPy to probe the
enlarged envelope domain. Its floating-point checks are independent
of the proof.

The result concerns limiting power coefficients at fixed external
temperatures. The temperature limits in the table are sufficient
for the indicated bounds. No claim is made that they are optimal
transition values, or that the asymptotic bounds apply at a specified
finite deficit.
