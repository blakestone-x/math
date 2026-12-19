---
title: "Slope-dependent prices give a universal directional ceiling of seven halves"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Under the assumptions of *A uniform power bound for directional
transport with independent probes*, its $18/5$ can be reduced to

$$
 \boxed{\displaystyle
 \limsup_{\delta\downarrow0}
 \sup_{\text{finite probe systems}}
 \frac{P_{\max}(\delta)}{K_*\delta^2}\le\frac72 .}
$$

There is one mode at each of two external leads at fixed positive
temperatures $T_H>T_C$. The floating Fermi probes balance separately
in particles and energy. Transmission between distinct probes is
forbidden. Directional scattering with nonnegative transmissions and
the row and column sums imposed by unitarity is allowed. Finite probe
counts and capacities may grow without bound. Power is optimized
at positive hot heat and relative Carnot deficit at most $\delta$.

This supplement uses the notation and numbered formulas of the
$18/5$ proof. It changes the price parameter according to the
probe slope. The benefit is that the local maxima of the swap and
path rewards need not occur at the slopes most constrained by the
nonlocal Fermi chord. The proof uses a rational interval certificate.

# Prices and bias intervals

The reduction to the local polynomials, localization strategy and
escaping-bias proof are the same. Recall that $v=V/(T_H-T_C)$,
$U=T_H v$, $L=3\delta U/[2(1-\delta)]$, $t=(E-U)/L$,
$p=1-t$, $D=tp/2$. For a probe write $u=st+A$, $d=t-u$ and
$w+z=p$. The local expressions to be bounded are

$$
 H=w u,\qquad C=z d,\qquad P=D-z u,\qquad Q=D-w d .
$$

We use $H,C,P,Q$ for local rewards in the rest of the argument.
The two prices are affine in energy. First exchange $u,d$ and
$s,1-s$ if $A<0$, as in the original proof, and exchange the prices
back at the end. The slope tests below apply **after** this exchange.

For $v\le7$ take consecutive intervals open at the lower end and
closed at the upper end with endpoints

$$
 0,\ 3.40,\ 3.45,\ldots,\ 4.20,\ 4.30,\ 4.40,\ 4.60,\ 4.80,\ 5,\ 6,\ 7.
$$

For the upper endpoint $v_+$ take
$$
 a=2/5+v_+/25,\qquad
 a_-=
 \begin{cases}
 \max(0.5001,a-0.04),&v_+\le4.15,\\
 a,&v_+>4.15 .
 \end{cases}
$$

Set $l_0=0.534$, $h_0=0.846$. Use all five original price
rules with parameter $a$ when $l_0\le s\le h_0$ and with $a_-$
otherwise. Both parameters exceed $1/2$. Write $W_j$ for the
original compact envelope (2) at parameter $j$. It increases
weakly with $j$ since the squared branches have nonnegative
parameter derivative on their respective domains and meet $tp$
continuously. Thus $W_a$ always works locally. We improve it on
two subintervals when $a_-<a$.

# Bounding the rewards for interior slopes

In the rest of this section assume $a_-<a$ and set

$$
 b=1/a,\quad R=1/(1-a),\quad N=aR,\quad
 e=(1-a)(b-1),\quad Z=1+ep,\quad B=1+etp .
$$

In particular $l_0<1/(1+a)<h_0$. On the two intervals below,
$-N<t<R$, so $Z,B>0$. For $s$ outside $[l_0,h_0]$ use
$W_{a_-}$. For the remaining slopes the following comparisons
reduce the maximum to a few explicit terms.

In case 4, at fixed $u,t$ all four expressions are affine in $s$.
Cutting the feasible interval by $[l_0,h_0]$ adds at most the two
boundary tests $s=l_0,h_0$ to the original comparisons with $A=0$
and cases 2 and 3. At either new boundary (5) becomes

$$
 w=sB-Zu,\qquad z=(1-s)B-Zd .
$$

Hence
$$
 H\le\frac{h_0^2 B^2}{4Z},\qquad
 C\le\frac{(1-l_0)^2 B^2}{4Z},\qquad
 Q\le D+\max_{j\in\{l_0,h_0\}}\frac{[(1-j)B-p]^2}{4Z}.
 \tag{A}
$$

For $0\le s\le1$ the original proof also gives $P\le\max(0,D)$.
For $0\le t\le1$ the correction in cases 1–3 has nonpositive
sign. Outside $[0,1]$ their path comparisons give $P\le0$.
The same holds at $A=0$ and hence by the original unrestricted
interpolation in case 4.

## Left interval

Take $-0.70\le t\le0.34<1/(1+b)$. Cases 1 and 2 contribute
at most $W_{a_-}$ here. In case 2, $C\le\max(0,tp)$ by the
first elementary comparison with the vertex beyond $t$ if $t\ge0$,
and the sign test for negative $t$. Also
$Q\le D+a t^2/4\le\max(0,tp)$.
In case 3 we have $C\le0$ and

$$
 d\le-(1-h_0)(R-t)=-q,\quad
 u\ge t+q,\quad H=(p+b t-b u)u,\quad Q=D-pd-bd^2.
$$

Writing $M=p+b t$, the bounds are

$$
 H\le\frac{M^2}{4b}-b[t+q-M/(2b)]_+^2,\qquad
 Q\le D+\frac{p^2}{4b}-b[q-p/(2b)]_+^2 . \tag{B}
$$

In case 4, $C\le\max(0,tp)$ by unrestricted interpolation since
this holds on all the original boundaries. For $H,Q$ use the
corresponding bounds in (A) and (B). This covers every endpoint
of the truncated slope interval.

## Right interval

Take $1/(1+a)<0.66\le t\le2$. Cases 1 and 3 contribute at
most $W_{a_-}$. In case 3, $H\le\max(0,tp)$ from $u\ge t$,
while $Q\le D+p^2/(4b)\le\max(0,tp)$. Case 2 has $H\le0$ and

$$
 d\le(1-l_0)t-l_0 N,\quad
 C=(p+a t-a d)d,\quad Q=D+a d(t-d).
$$

Put $m=[(1-l_0)t-l_0 N]_+$ and $M=p+a t$. If $d<0$ we
have $C\le0$ and $Q\le D$. Maximizing over $0\le d\le m$
therefore gives valid bounds for both signs,

$$
 C\le\frac{M^2}{4a}-a[M/(2a)-m]_+^2,\qquad
 Q\le D+\frac{a t^2}{4}-a[t/2-m]_+^2. \tag{C}
$$

Case 4 has $H\le\max(0,tp)$ by unrestricted interpolation.
For $C,Q$ use the corresponding bounds in (A) and (C).

In each interval we can now replace $W_a$ by the smaller of
$W_a$ and the maximum of five terms. These are $W_{a_-}$, the
two applicable terms of (A) and the two terms of (B) or (C).
Denote the resulting envelope by $\widetilde W$. Outside
the two intervals, or when $a_-=a$, use $W_a$.

# Nonlocal correction

The original localization uses $V_j(x)=\min(1-jx,(1-x)/j)$.
Here use

$$
 V(x)=
 \begin{cases}
 V_{a_-}(x),&x\le0.535\ \text{or}\ x\ge0.845,\\
 V_a(x),&0.535<x<0.845 .
 \end{cases}
$$

The extra $0.001$ on each side allows the slope $s$ to differ
from the chord fraction $\theta=u/t$. We verify the analogue of
the original (7) for $0\le\theta\le1$, namely

$$
 l(1-\theta)\le V(\theta)+O(1/|t|),\qquad
 h\theta\le V(1-\theta)+O(1/|t|).
$$

For $A\ge0$ the original argument already gives
$h\theta\le\theta+O(1/|t|)$ and the first bound with the
parameter used for that probe. If it is $a$, or if $\theta$
lies in an outer range, this suffices. Otherwise the probe uses
$a_-$ and $|s-\theta|\ge0.001$. We have
$A=|s-\theta|\,|t|$ and $|kA|$ uniformly bounded in the price
rules. Hence $|l-1|=|sk|\le C(1+1/0.001)/|t|$. This proves
the remaining comparison because $V(\theta)\ge1-\theta$.
Negative offsets exchange the two inequalities.

It remains to check (8) of the preceding paper with $V$ in
place of $V_a$, with a strict parameter margin. Its proof for
$\xi\le\zeta$ is unchanged. For $\xi>\zeta$ the original
normalized formula (9) still holds, now with $a_1$ the parameter
at $\xi=1/p_0$ and $a_2$ the parameter at
$1-\zeta=1-x/p_0$. Use $a_1$ and its reciprocal in
$\mathcal A$, and $a_2$ and its reciprocal in $\mathcal B$ and
$\mathcal D$. These are pointwise statements. No derivative of
$V$ or monotonicity across its two jumps is needed.

* For $x\le1/4$, or for $x\ge1/4$ and $m\ge64$, use the
  original reductions with $a_i\ge0.5001$.
* At $p_0\ge7$ both arguments of $V$ are in the outer ranges.
  Thus $\mathcal A=a_-$ and $\mathcal B=x/a_-$.
  The remaining positive term increases with $p_0$ as before.
  It suffices to check $p_0=7$.
* For $1\le p_0\le7$ and $m\le10^{-4}$ compare to the linear
  chord $G(z)=z$. Since $zV(z)\le zV_{1/2}(z)\le4/9$,
  the normalized expression (9) is then at least $1/9$.
  The two fractions in that formula have linear values $1-x$
  and $p_0-1$. By integrating the Fermi derivative $g$ on the
  relevant logit segments and using $|(\log g)'|\le1$, the
  first fraction is at most $(1-x)e^m$ and the second at least
  $(p_0-1)e^{-p_0m}$. Since $\mathcal B\le2$ and
  $\mathcal D\le7$, the loss is at most
  $2(2m)+7(6)(7m)=298m<1/9$.

On the remaining compact box use the rational quadratic test of the
original proof. A box intersecting an outer range uses the smaller
parameter for the corresponding argument. This lowers the bound,
since $V_j$ is nonincreasing in $j$. The two arguments are tested
separately. All negative exponential arguments have magnitude at
most $448$. Strict comparisons on the finite collection of boxes,
with the strict analytic reductions above, allow both parameters
to be decreased slightly with all cut points held fixed. The
convex comparison with $V_1$ now gives the needed positive slack
in (6) of the original proof. The exterior-leg estimates, local
Taylor bounds and capacity argument are unchanged.

# Integrating the bound

Run `python3 verify_seven.py` with standard-library Python 3.9+
and assertions enabled. The chord check uses 1,055,681 terminal
boxes. The script also checks the integrals and bias weights using
exact rational arithmetic. Printed decimals in `seven.txt` are
diagnostic.

For clarity, the integral check starts from
$12\int W_a=2(1+a^2)/(1-a^2)$ and subtracts a lower bound on
$12\int(W_a-\widetilde W)$. Each of the two improved intervals
is split into cells of length $10^{-3}$. On each cell use the
endpoint farther from $1/2$ for a lower bound on $W_a$ and the
closer endpoint for upper bounds on $W_{a_-}$ and $D$.
In (A)–(C) take upper endpoints of the ranges of positive terms
and lower endpoints for the subtracted squares of positive parts.
In (A) use the smaller $Z$, bound $B$ by its endpoint values
and maximize the squared numerator in $Q$ over the enclosing
interval. Subtract the largest of the five upper bounds from
the lower bound on $W_a$. Its positive part, rounded down on
a grid of spacing $10^{-24}$, gives the cell saving per unit
length.

As in the preceding proof, use $K(v)/K_*\le1$ in the first bias
interval and $K(v)/K_*\le K(v_-)/K(13/4)$ thereafter, with
$v_-$ the lower endpoint. The certificate checks that the
weighted upper bound is at most $7/2$ in every row. For $v>7$
the original parameter $a^2=(v+1)/(v+4)$ gives a decreasing
weighted upper bound starting at no more than
$(38/3)K(7)/K(13/4)<7/2$. The original proof for $v\to\infty$
requires no change. This proves the stated ceiling. It does
not establish sharpness or provide a finite-deficit estimate.
