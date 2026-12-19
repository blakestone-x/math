---
title: "A uniform power bound for directional transport with independent probes"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** With one mode at each external
lead, any finite number of floating Fermi probes of any finite capacities,
and no transmission between distinct probes, one has

$$
 \boxed{\displaystyle
 \limsup_{\delta\downarrow0}
 \sup_{\text{finite probe counts and capacities}}
 \frac{P_{\max}(\delta)}{K_*\delta^2}\le\frac{18}{5}.}
$$

Here the two lead temperatures $T_H>T_C>0$ are fixed.
$P_{\max}(\delta)$ is the power supremum at positive hot heat and
efficiency at least $1-\delta$ times Carnot. All scattering may be
directional. In fact arbitrary nonnegative measurable transmissions
with the row and column sums imposed by unitarity are allowed.
There is no restriction on how fast the finite probe systems may
grow with decreasing deficit.

We develop the project's earlier circulation argument and include
its reduction to single-leg rewards and treatment of escaping bias.
The main changes are a compactly supported polynomial envelope,
a choice of affine prices adapted to both contact crossings, and a
tighter bound for Fermi distributions on a logit segment. The last
step uses a rational interval certificate. No numerical interpolation
of the prices is needed. The separate slope-dependent analysis improves this bound
to $7/2$. Optimality remains open.

# Currents and prices

Use $h_{\rm Planck}=k_B=1$ and the entire real energy line. Each
reservoir has $\beta_i=1/T_i>0$ and real chemical potential $\mu_i$.
By translation and particle-hole reflection take
$\mu_H=0,\ \mu_C=V>0$. Write

$$
 \begin{aligned}
 v&=V/(T_H-T_C),\quad U=T_Hv,\quad c=\beta_C-\beta_H,\quad
 L=\frac32\frac{\delta U}{1-\delta},\\
 x_i&=\beta_i(E-\mu_i),\quad f_i=F(x_i),\quad
 F(x)=1/(1+e^x),\quad g=-F',\\
 K(v)&=\frac98 V c U^2 g(v),\qquad K_*=\max_{v>0}K(v).
 \end{aligned}
$$

At each energy the transmission graph is a circulation. On a unit
arrow $k\to i$ assign current $f_i-f_k$ to vertex $i$, giving
emitted occupation minus returned occupation after summing.
Denote total current density at $i$ by $j_i$. Each probe has
$\int(1,E)j_i\,dE=0$. At the hot lead the same moments are $I,Q_H$.
Power is $VI$. Put $D_H=Q_H-UI$. The efficiency condition is
$D_H\le(2/3)LI$.

Successively removing the minimum weight on each simple cycle
decomposes a circulation into weighted simple cycles. A deterministic
order on the finite graph gives a measurable decomposition. Loops
have no effect. Each cycle either exchanges a lead and a probe or
traverses both leads. In the latter case each of the two legs has
at most one intermediate probe. A swap consumes one unit of its
lead capacity and a mixed cycle consumes one unit of each.

On a cycle let $S=-\sum_i x_i j_i$. The identity

$$
 x_i(f_k-f_i)=d_{\rm KL}(f_k\Vert f_i)+s(f_k)-s(f_i)
$$

uses Bernoulli relative entropy and binary entropy $s$. Summing
around the cycle shows $S\ge0$. By charge and energy conservation,
the two balances at each probe and $x_C-x_H=c(E-U)$, total integrated
entropy is $cD_H$. In particular $D_H\ge0$.

First take any sequence of bounded $v$ with $\delta\to0$.
Use $t=(E-U)/L$, $p=1-t$, and denote the polynomial $tp/2$ by $D$.
With prices $0,p$ on the external leads and any affine prices
$w_i(E)$ at the probes, the integrated reward
$-\int\sum_i w_i j_i\,dE$ is $I-D_H/L\ge I/3$. For a single probe put

$$
 u=(x_i-x_H)/(cL)=s t+A,\quad d=t-u,\quad
 J=f_H-f_C,\quad X=f_H-f_i,\quad Y=f_i-f_C .
$$

Here $s$ is now the probe slope. Write $w=w_i$, $z=p-w$.
The two swap rewards are $w X,z Y$. A mixed cycle has total
reward $pJ-z_i X_i-w_j Y_j$, where $i$ lies on the hot-to-cold
leg and $j$ on the cold-to-hot one. Omit a correction on a direct
leg. Allocate $pJ/2$ to each leg before corrections.
For bounded $t,u$ the swap and leg rewards divided by $cL g(v)$
are, up to uniform $o(1)$ for the bounded prices used there,

$$
 H=w u,\quad C=z d,\quad P=D-z u,\quad Q=D-w d . \tag{1}
$$

The direct leg gives $D$. We first bound these local expressions,
then justify localization uniformly over the probes.


# The envelope

Take $1/2<a<1$, $b=1/a$. Write

$$
 R=1/(1-a),\qquad N=1/(b-1),\qquad
 \ell=1/(1+b),\qquad r=1/(1+a),\qquad
 M_j=1+(j-1)t .
$$

Thus $\ell+r=1$, $N=a R$, $r=R/(R+N)$.
The envelope is

$$
 W(t)=
 \begin{cases}
 [M_b]_+^2/(4b),&t\le\ell,\\
 tp,&\ell\le t\le r,\\
 [M_a]_+^2/(4a),&t\ge r .
 \end{cases} \tag{2}
$$

It vanishes outside $[-N,R]$. The junction formulas agree.
It dominates $0,tp,D$. For example
$M_j^2/(4j)-tp=[1-(1+j)t]^2/(4j)$.
Direct integration gives

$$
 12\int W(t)\,dt=\frac{2(1+a^2)}{1-a^2}. \tag{3}
$$

We record four elementary comparisons, valid for all real $t$.

* $(M_a-a x)x\le W$ for $0\le x\le t$.
* $(M_b-b x)x\le W$ for $x\ge\max(t,0)$.
* $D+a t^2/4\le W$.
* $D+p^2/(4b)\le W$.

For the first two use the vertex of the concave quadratic and its
value $tp$ at $x=t$. For the third use $tp$ on $[0,r]$, and for
$t\ge r$ subtract from $M_a^2/(4a)$ to get $(1-t)^2/(4a)$.
For $t\ge R$ the left side is nonpositive. For the last comparison
use $tp$ on $[\ell,1]$, and on the left subtract from $M_b^2/(4b)$
to get $b t^2/4$. For $t\le-N$ the left side is nonpositive.
The other exterior signs follow directly.

# Choosing the prices

It suffices to consider $A\ge0$. For $A<0$ exchange $u,d$, use
the rule with slope $1-s$ and offset $-A$, and exchange the prices
$w,z$ back. This permutes the four expressions in (1). We use

$$
 w=\lambda-h u,\quad z=\nu-l d,\quad
 h=1-(1-s)k,\quad l=1+s k,\quad \lambda+\nu=1-kA . \tag{4}
$$

The coefficient $l$ differs in notation from the breakpoint $\ell$.
Then $w+z=p$ identically. The following five cases cover all $s,A$ with $A\ge0$.
At shared boundaries the rules agree. Put $e=(1-a)(b-1)$.

1. For $A\ge\max\{sN,(1-s)R\}$ take $k=1/A$, $\lambda=\nu=0$.
2. For $0\le s\le r$ and $sN\le A\le(1-s)R$ take
   $k=1/((1-s)R)$ and $\lambda=0$, so $w=-a u$.
3. For $s\ge r$ and $\max(0,(1-s)R)\le A\le sN$ take
   $k=1/(sN)$ and $\nu=0$, so $z=-b d$.
4. For $0\le s\le1$ and $A\le\min(sN,(1-s)R)$ take

$$
 w=s p-(1+e p)A . \tag{5}
$$

5. For $s<0$, $A<(1-s)R$, put $T=A/(-s)$,
   $\gamma=\min\{b,\max(a,1/T-1)\}$ and take
   $k=(1-\gamma)/(1-s)$, $\lambda=0$, so $w=-\gamma u$.
   Use $1/0=+\infty$.

In case 4 use $k=eA/[s(1-s)]$ for $0<s<1$, with $\lambda$
determined by (5) at $t=0$. This is consistent with (4) because
$-hs=-s+e A$. At $s=0$ or $1$ case 4 has $A=0$ and the
corresponding adjacent rule applies. In the first four cases
$0\le kA\le1$, $k\ge0$ and $a\le h,l\le b$.
For example in case 4 use
$A^2\le s(1-s)NR=s(1-s)/e$,
$e A/s\le eN=1-a$, and $eA/(1-s)\le eR=b-1$.
In case 5, $h=\gamma$ and $l=(1-s\gamma)/(1-s)$ are again in
$[a,b]$, and $|kA|\le |1-\gamma|R$.
The intercepts $\lambda,\nu$ are bounded uniformly as long as
$a$ stays in a compact subset of $(1/2,1)$.

# Verification of the local polynomials

## Case 1

Both swaps are nonpositive. The paths are $D+l u d$ and
$D+h u d$. For $t<0$ use $D+b t^2/4\le0$. For $t\ge0$ the
only case needing attention has $u,d>0$. This requires $s<1$ and
$t>A/(1-s)\ge R>2$. Since $h\le l$ and $w=-h u$,

$$
 Q\le P=D-pu-hu^2\le D+p^2/(4a)\le0 .
$$

This argument includes negative $s$.

## Case 2

We have $w=-a u$ and $z=p+a u$. Then $H\le0$ and
$Q=D+a u d\le W$. For $t\ge0$ we have $u\ge0,d\le t$.
Thus $C=(M_a-a d)d\le W$ if $d\ge0$. If $d<0$ then
$t<A/(1-s)\le R$ so $M_a>0$ and $C\le0$.
For $P=D-pu-a u^2$ use $D$ until $t=1$, then
$D+p^2/(4a)\le0$.

For $t<0$ we have $d<0$ and $z\ge1-(1-a s)t>0$. Only $P$
needs checking. If $u\ge0$ it is nonpositive. Otherwise
$t=-q<-N$ and $0<-u\le r(q-N)$ by $A\ge sN$.
The quadratic $D+(1+q)x-a x^2$ increases up to $r(q-N)$ since
$2ar<1$. Substitution gives

$$
 P\le (r^2-1/2)q(q+1)-rN-a r^2 N^2\le0 ,
$$

using $r<2/3$.

## Case 3

Now $z=-b d$ and $w=p+b d$. Thus $C\le0$ and
$Q=D-pd-b d^2\le W$. For $P=D+b u d$ use
$D+b t^2/4\le0$ when $t<0$. For $t\ge0$ a positive
product $u d$ requires $s<1$ and $t>R$. Then
$0<d\le(1-r)(t-R)<t/2$. Maximizing $d(t-d)$ on this range gives

$$
 P\le (r^2-1/2)t(t-1)-r(1-r)R^2\le0,
$$

using $b(1-r)=r$.

For $H=(M_b-b u)u$, when $0\le t\le R$ we have $u\ge t$
and the second elementary comparison applies. For $t>R$,
$b d\le t-R$ if $d>0$, so $w\le0$. For $t<0$ use
$M_b^2/(4b)$ when $t\ge-N$. When $t<-N$, $A\le s N$
gives $u\le s(t+N)$ and hence
$M_b-bu\ge(b-1-b s)(t+N)\ge0$, so $H\le0$.

## Case 4

At $A=0$ the swaps are $s^2 tp,(1-s)^2 tp$ and both paths
equal $(1/2-s(1-s))tp$, all bounded by $W$.
At the other two boundaries $A=sN$ and $A=(1-s)R$, the price
in (5) equals $-a u$ or $p+b d$ respectively, exactly the ones
checked in cases 2 and 3.

Fix $u,t$ and substitute $A=u-st$. The feasible slopes form a
closed interval defined by linear inequalities, and (5) becomes

$$
 w=s(1+e tp)-(1+e p)u .
$$

Thus all four expressions are affine in $s$ at fixed $u,t$.
Their maxima occur at the boundaries already checked. This is
why the offset-dependent slope in (5) is useful.

## Case 5


Take $s<0$, $A<(1-s)R$. The price is $w=-\gamma u$ and
$z=p+\gamma u$. For $t<0$ we have $u>0,d<0,w<0,z>0$,
so all four expressions are nonpositive. For $t\ge0$ the hot
swap is nonpositive and

$$
 C=(M_\gamma-\gamma d)d,\qquad
 P=D-pu-\gamma u^2,\qquad Q=D+\gamma ud .
$$

If $t\le T$, then $u\ge0,d\le t$. When $d<0$ we have
$t<A/(1-s)<R$, so $M_\gamma\ge M_a>0$ and $C\le0$.
For $0\le d\le t$ use the first comparison if $\gamma=a$.
Otherwise $t\le T\le1/(1+\gamma)$ and $C\le tp$ by maximizing
over $0\le d\le t$. Similarly $Q\le D+\gamma t^2/4$ is bounded
by $W$ if $\gamma=a$ and by $tp$ when $t\le1/(1+\gamma)$.
For $P$ use $D$ until $t=1$, then $D+p^2/(4\gamma)\le0$.

If $t\ge T$, then $u\le0,d\ge t$. Now $Q\le D$.
For $\gamma=b$ use the second and fourth comparisons on $C,P$.
Otherwise $t\ge T\ge1/(1+\gamma)$, so $C\le tp$ by maximizing
over $d\ge t$, and $P\le D+p^2/(4\gamma)$ is bounded by $tp$
up to $t=1$ and by zero above it. This completes the proof of (2)
as an upper envelope for (1).

# Uniform localization

With bounded bias, positive swap rewards are confined exactly to
$[-N,R]$, since their signs agree with those of the local expressions.
For either positive swap the relevant $u$ or $d$ is bounded by (4).
On any fixed compact $t$ interval, a positive path correction also
requires bounded $u,d$ by (4), since both $h,l$ stay positive.
Thus the Taylor errors for all terms needed for local upper bounds
are uniform. Corrections of negative sign can be dropped whenever
their argument is unbounded, using $D\le W$. To treat all cycles
we must still exclude positive mixed rewards at $|t|\to\infty$.

For $x_C\ne x_H$ use the chord distribution

$$
 G(x)=\frac{f_H-F(x_H+x(x_C-x_H))}{J},\qquad
 F(z)=(1+e^z)^{-1},\quad 0\le x\le1 .
$$


Write $V_a(x)=\min(1-a x,b(1-x))$. We will certify a choice of
$a$ in each bias range and a uniform $\tau>0$ on bounded ranges
such that for all $\xi,\zeta\in[0,1]$,

$$
 \begin{aligned}
 &1-V_a(\xi)G(\xi)-V_a(1-\zeta)(1-G(\zeta))\\
 &\quad\ge\tau[1-(1-\xi)G(\xi)-\zeta(1-G(\zeta))]\\
 &\quad\ge\tau\,\frac{\tanh(|x_C-x_H|/4)}{|x_C-x_H|}.
 \end{aligned} \tag{6}
$$

For the last step consider a formal unit cycle with intermediate
logits at fractions $\xi,\zeta$ from hot to cold on the forward
and reverse legs. Its entropy equals $(x_C-x_H)J$ times the
bracket in the middle line. Relative entropy bounds the squared
distance between square-root probability vectors by Jensen's
inequality for $-\log$. Two consecutive arrows cost at least
half the squared distance between their endpoint vectors. The
entire cycle therefore costs at least the squared distance between
the external vectors. With probabilities $f_H,f_C$ this distance
is at least one minus their squared inner product, equal to
$|J|\tanh(|x_C-x_H|/4)$ by direct substitution.

For a probe put $\theta=u/t$. When $0\le\theta\le1$ we have

$$
 l(1-\theta)\le V_a(\theta)+O(1/|t|),\qquad
 h\theta\le V_a(1-\theta)+O(1/|t|) . \tag{7}
$$

For $A\ge0,k\ge0$ use $l\le b$ and
$l(1-\theta)=1-h\theta-k A/t\le1-a\theta+1/|t|$.
Also $h\theta\le\theta$ when $s\le1$, and for $s>1$ use
$(s-1)\theta\le s-\theta$ to get $h\theta\le\theta+1/|t|$.
Here $V_a(1-\theta)\ge\theta$. In the only case with $k<0$,
$s<0$ and $\gamma>1$ force $T<1/2$, so $\theta<0$ for
$|t|>1$. Negative offsets follow by reflection, which interchanges
the two inequalities.

Consequently $-z X/(tJ)$ is at most
$V_a(\theta)G(\theta)+O(1/|t|)$ and $-wY/(tJ)$ is at most
$V_a(1-\theta)(1-G(\theta))+O(1/|t|)$. For exterior $\theta$
either correction, when positive, is $O(|J|)$ before division.
For example $dX\le0$ outside the segment, so $-zX>0$ requires
$|d|\le C$ by bounded $\nu$ and $l\ge a$.
Then $|Y|\le g(x_C)(e^{C c L}-1)$ while
$|J|\ge g(x_C)(1-e^{-c L|t|})$ by the bound on the logarithmic
derivative of $g$. Hence $|X|\le C'|J|$ as $|t|\to\infty$.
Interchange the endpoints for the other correction. Direct or
exterior legs can therefore use $\xi=0$ or $\zeta=1$ in (6).
Adding the two corrections to $pJ$ gives a full mixed reward
at most

$$
 C|J|-\tau |J|\,\frac{\tanh(cL|t|/4)}{cL}.
$$

It is negative whenever $L\to0$ and $|t|\to\infty$. Thus (6)
implies uniform localization independently of the number of probes.

# The Fermi chord certificate

We first show

$$
 V_a(\xi)G(\xi)+V_a(1-\zeta)(1-G(\zeta))\le1 . \tag{8}
$$

We prove it with a strict margin in the parameter, meaning the
same assertion holds after slightly decreasing $a$ and setting
$b$ equal to its new reciprocal. This gives the first step of
(6), since

$$
 V_a(x)-(1-x)=\min\{(1-a)x,(b-1)(1-x)\}.
$$

Both coefficients increase strictly under the change. Thus for
some $\tau>0$, $V_a\le\tau V_1+(1-\tau)V_{\rm changed}$ with
$V_1(x)=1-x$.

The case $\xi\le\zeta$ of (8) follows from monotonicity and
$V_a\le1$ for every allowed parameter. Take $\xi>\zeta$.
After reflecting logits through zero if necessary to make the
hot logit larger, the hot logit $X_0$ is at most $v$ and $G$
is unchanged. Indeed $x_H=v+\beta_H(E-U)$ and
$x_C-x_H=c(E-U)$. Define

$$
 p_0=1/\xi,\quad x=\zeta/\xi,\quad
 m=\xi|x_C-x_H|,\quad E_0=e^{X_0},\quad
 A_0=e^{-xm},\quad B_0=e^{-m},\quad C_0=e^{-p_0 m}.
$$

In this section $p_0$ and $E_0$ are dimensionless auxiliary
variables. Dividing the difference of right and left sides in
(8) by $\xi G(\xi)$ gives exactly

$$
 \mathcal A-\mathcal B\,\frac{(A_0-B_0)(1+E_0)}
                            {(1-B_0)(1+E_0 A_0)}
 +\mathcal D\,\frac{(B_0-C_0)(1+E_0)}
                       {(1-B_0)(1+E_0 C_0)},                 \tag{9}
$$

where

$$
 \begin{aligned}
 \mathcal A&=\max(a,b-(b-1)p_0),\\
 \mathcal B&=\min(b x,(1-a)p_0+a x),\\
 \mathcal D&=p_0-\mathcal B .
 \end{aligned}
$$

Indeed the first fraction is $1-G(\zeta)/G(\xi)$, and the second
is $(1-G(\xi))/G(\xi)$. Every coefficient and fraction is
nonnegative.

## Analytic reductions

A useful sufficient condition uses a number $B$ such that
$z G'(z)/G(z)\le B$ on $0<z\le\xi$. Then
$G(\zeta)/G(\xi)\ge x^B$ by integration, and (9) is at least

$$
 a-b\max_{0\le x\le1} x(1-x^B)
 =a-b\,\omega(B),\qquad \omega(B)=B/(B+1)^{1+1/B}. \tag{10}
$$

By direct differentiation the logarithmic derivative above equals

$$
 \frac{q}{e^q-1}+\frac{q}{1+e^{q-X_0}},
 \qquad q=z|x_C-x_H| .
$$

For $v>7$ choose $B=v+1$ and $a^2=B/(B+3)$. The two terms
are at most one and $v$ respectively. For the latter bound one
may split at $q=v$ and use $q e^{v-q}\le v$ above it.
Also $\omega(B)\le B/(B+1+\log(B+1))<B/(B+3)$ by
$e^x\ge1+x$ and $\log 9>2$. This proves (8) with the required
parameter margin, uniform on bounded subsets of this bias range.

For $v\le7$ the certificate uses $a\ge0.5345$. The following
reductions have strict margins.

* If $m\le1/8$, use $B=9/8$ in (10) and
  $\omega(9/8)<0.5345^2$.
* If $x\le1/4$, use $\mathcal B\le b/4<a$ in (9).
* If $m\ge64$ and $x\ge1/4$, the first fraction in (9) is at
  most $2(1+e^7)e^{-16}<1/4$.
* If $p_0\ge3$, then $\mathcal A=a$, $\mathcal B=b x$ and
  $\mathcal D=p_0-bx$ is increasing. The second fraction in (9)
  also increases in $p_0$. It suffices to check $p_0=3$.


## Rational interval proof

It remains to prove positivity of (9) on the compact box

$$
 1\le p_0\le3,\quad 1/4\le x\le1,\quad 1/8\le m\le64,\quad
 0\le E_0\le e^{v_{\max}}
$$

for each row of the bias partition below. The first three variables
are subdivided. On each box use lower bounds
$\underline{\mathcal A},\underline{\mathcal D}$ and an upper
bound $\overline{\mathcal B}$ by monotonicity in the separate
variables, using
$\mathcal D=\max(p_0-bx,a(p_0-x))$.
Take $A^+,C^+$ as upper bounds on $A_0,C_0$ and $B^-$ as a lower
bound on $B_0$. The fraction subtracted in (9) increases with
$A_0$ and decreases with $B_0$. The fraction added increases with
$B_0$ and decreases with $C_0$, and is always nonnegative. Thus
after clearing positive factors a sufficient test is strict
positivity on the entire $E_0$ interval of the quadratic

$$
 \begin{aligned}
 &\underline{\mathcal A}(1-B^-)(1+E_0 A^+)(1+E_0 C^+)\\
 &-\overline{\mathcal B}(A^+-B^-)(1+E_0)(1+E_0 C^+)\\
 &+\underline{\mathcal D}(B^--C^+)_+(1+E_0)(1+E_0 A^+).
 \end{aligned}
$$

Check both endpoints and the vertex if it is an interior minimum.
Otherwise subdivide the box until the test succeeds. The finite
certificate checks 317,476 terminal boxes. Strict positivity of the
continuous expression on this compact set gives a positive margin
under small changes in $a$. Combined with the analytic reductions,
this proves (6).

The script `chord_check.py` implements these comparisons with fixed-point
integers at scale $10^{24}$, using outward rounding. For $0\le u\le192$
use

$$
 (1-u/n)^n\le e^{-u}\le(1+u/n)^{-n},\qquad n=2^{28},
$$

and 28 repeated squarings. For positive arguments at most seven use
the exponential series through term 60 with twice the next term
bounding the remainder. All mathematical comparisons are rational.
The printed decimals in `chord.txt` are diagnostic.

# Integrating and selecting the bias prices

Each external capacity pays for one swap or one leg of a mixed cycle
per unit weight. By localization and (1)–(2), integrated reward is at
most $2 c L^2g(v)\int W+o(L^2)$ for bounded bias. Since the reward
is at least $I/3$, multiplying by $V$ gives

$$
 \frac{VI}{K_*\delta^2}\le
 \frac{K(v)}{K_*}\frac{2(1+a^2)}{1-a^2}+o(1).
$$

This includes $v\to0$. The logarithmic derivative of $K(v)$ is
$3/v-\tanh(v/2)$, negative past $17/5$. For $v>7$ our choice
gives $2(1+a^2)/(1-a^2)=(4v+10)/3$ whose logarithmic derivative
is bounded by $1/v$. Hence the product decreases past seven and
is less than $18/5$ in normalized units even using
$K_*\ge K(13/4)$.

For $v\le7$ use consecutive endpoints in the list

$$
 0,\quad \frac{136}{40},\frac{137}{40},\ldots,\frac{152}{40},
 \quad \frac{154}{40},\frac{156}{40},\frac{158}{40},\frac{160}{40},
 \quad \frac{168}{40},\frac{176}{40},5,7 .
$$

On the first interval take $k_0=1$. On each subsequent interval
take $k_0$ equal to the rational upper bound for
$K(v_{\min})/K(13/4)$ from the series enclosures. In each case
use the largest multiple of $10^{-5}$ no greater than

$$
 \sqrt{\frac{18/5-2k_0}{18/5+2k_0}} .
$$

This is the parameter $a$ used in the chord certificate. It is
at least $0.5345$ in every row, and the claimed power bound follows.

# Bias tending to infinity

For completeness we give the uniform escape argument, so the
bounded-bias result applies to the supremum over all probe systems.
Set $\varepsilon=cL/v$ and $B_*=\log(1/\varepsilon)$.
Here $\varepsilon$ is a fixed temperature factor times
$\delta/(1-\delta)$. Treat two ranges separately.

## Slow escape

Suppose $v\to\infty$, $v\le B_*^2$. The above prices for $v>7$
still work, with $R,N=O(v)$. We record the growth bounds explicitly.
In cases 1–4 all price intercepts in (4) stay bounded. For case 4,
$\lambda=s-e A-eA^2/s$ and
$\nu=1-s+e A-e A^2/(1-s)$ lie in $[0,1]$, as follows from
$A\le sN,(1-s)R$ and the bounds on $kA$.
In case 5, $|kA|\le(b-1)R=1/a$, also uniformly bounded.

In (6) one can use $\tau$ bounded below by a fixed positive constant
times $1/v$. To see this take $B=v+1$ sufficiently large.
Then $\omega(B)\le B/(B+1+\log(B+1))\le B/(B+4)$.
Decreasing $a$ to $a'=\sqrt{B/(B+7/2)}$ still gives (8).
Both coefficients $1-a'$ and $1/a'-1$ in the envelope comparison
exceed the original ones by a factor tending to $7/6$ as
$B\to\infty$. Thus even a fixed small $\tau>0$ works eventually.

It follows that for $|t|\ge v^8$ a positive mixed reward is
impossible eventually. Indeed $Lv^8\to0$, so the negative term in
the mixed bound, divided by $|J|$, grows at least as a constant times
$\tau v^8$. The constants in (7) and in the exterior-leg estimate
are uniform by the intercept bounds and $h,l\in[1/2,2]$.
The swaps already have compact support inside this range.

For $|t|\le v^8$, every positive correction or swap requires the
relevant normalized probe gap to be $O(1+|t|)$ by (4). Hence
its participating logits are $v+o(1)$ and the total positive
reward density is at most $C cL(1+|t|)^2 e^{-v}$ by capacity and
the mean value theorem. Thus $I=O(cL^2 v^{24}e^{-v})$ and
$VI/\delta^2\to0$.


## Fast escape

Suppose $v\ge B_*^2$. Use a second family of affine prices $W_i$
with $W_H=0,\ W_C=x_C$. Score a cycle by

$$
 \mathcal R=-\varepsilon\sum_i W_i j_i-S .
$$

Since integrated entropy is $cD_H$, total integrated score is

$$
 \varepsilon(vI+\beta_C D_H)-cD_H\ge\varepsilon v I/3 .
$$

It suffices to bound integrated positive scores by
$o(\varepsilon^3)$ uniformly.

### Swap scores

Put $R_*=B_*^{3/2}=o(V)$. Call a probe close to a lead $j$ when
there exists an energy at which
$|x_j|\le R_*$ and $|x_i-x_j|\le |x_j|$.
If close to at most one lead, use $W_i=x_i$ if close only to cold,
and zero otherwise. A swap with both prices zero or both prices
equal to their own logits has nonpositive score. For the remaining
swaps positivity requires
$|x_i-x_j|\le2\varepsilon |x_j|$, by the formula

$$
 [\varepsilon(W_i-W_j)-(x_i-x_j)]\,(f_j-f_i).
$$

Such a pair is not close, so $|x_j|>R_*$. The score is bounded by
$C\varepsilon^2 x_j^2 e^{-|x_j|/2}$ by the mean value theorem.
This common envelope on those tails integrates to
$o(\varepsilon^3)$ for either lead.

For a probe close to both, its logits at the witnessing energies
$O(R_*)$ and $V+O(R_*)$ have magnitude at most $2R_*$. Hence
$\beta_i=O(R_*/V)=o(1)$. Its logit crosses the two lead logits
at unique energies $E_H=O(R_*)$, $E_C=V+O(R_*)$ by the uniform
slope gaps. Choose $W_i$ affine through $W_i(E_H)=0$,
$W_i(E_C)=x_C(E_C)$. Its slope is $O(R_*/V)$. On each swap the
price difference is thus a bounded multiple of the logit difference,
since the zeros coincide. Both scores are nonpositive for small
$\varepsilon$. Each price is now either its own logit or bounded by
$C R_*(1+|E|/V)$.

### Mixed cycles

Put $q=\max_i f_i-\min_i f_i$ on a single cycle, and
$m_H=\min(f_H,1-f_H)$. Zero range gives zero score. Otherwise

$$
 S\ge c_1 q^2/(m_H+q)
$$

with a universal $c_1>0$. Indeed consider the probability of the
outcome less frequent at the hot lead. Its extrema differ by $q$
and are at most $m_H+q$. Apply the square-root distance lower
bound for entropy along the path of at most three arrows between
the extrema.

Write $\gamma=\varepsilon R_*$. If $q\le m_H/2$ then all logits
are within $C q/m_H$ of $x_H$ by the mean value theorem applied
to the inverse Fermi function. Every price has magnitude at most
$C R_*(1+|x_H|)$. Positive score implies

$$
 q\le C\gamma(1+|x_H|)m_H,\qquad
 c|E-U|\le C\gamma(1+|x_H|).
$$

Thus $|E-U|\le C\gamma(1+v)$ and $x_H\ge v/2$ eventually.
The score is at most $C\gamma^2(1+v)^2 e^{-v/2}$ on an interval
of length $O(\gamma(1+v))$. The integral is $o(\varepsilon^3)$
uniformly for $v\ge B_*^2$.

For $q>m_H/2$ we have $S\ge c_2 q$. Put
$d_E=\operatorname{dist}(E,[0,V])$. We claim

$$
 \beta_H q d_E\le S+q(1-\log q). \tag{11}
$$

Outside the bias interval take the outcome with small probabilities
at both leads, at most $e^{-\beta_H d_E}$. Its largest probability
$M$ in the cycle is at least $q$. If attained at a lead, (11)
follows directly. If attained at a probe, its outgoing arrow goes
to a lead, so $S\ge M\beta_H d_E-s(M)$ by relative entropy.
Multiply by $q/M$ and use $s(M)\le M(1-\log M)$.
Inside the interval the claim is automatic.

For any two probabilities differing by at most $q$ the binary
entropy difference has magnitude at most $q(1-\log q)$.
This follows from concavity and symmetry at their actual difference
and monotonicity of $x(1-\log x)$.
Thus a price equal to its own logit contributes in absolute value,
before multiplication by $\varepsilon$, at most the corresponding
arrow relative entropy plus $q(1-\log q)$.
The other prices contribute at most $C R_*(1+d_E)q$ each.
Using (11),

$$
 \mathcal R\le C\gamma[S+q(1-\log q)]-S .
$$

Positivity forces $S\le C\gamma q(1-\log q)$ and then
$q\le e^{-c_3/\gamma}$ since $S\ge c_2q$. Inside $[0,V]$
this is impossible for large $V$ because $|f_H-f_C|$ is bounded
below there, by splitting at $V/2$. On the exterior rays (11)
also gives $q\le C e^{-c_4 d_E}$. Hence positive scores obey the
common envelope $C\gamma\exp[-c_3/(4\gamma)-c_4 d_E/4]$ by
$q(1-\log q)\le C\sqrt q$. Its integral over the two rays is
$o(\varepsilon^3)$ independently of the length of the interval.

The capacity bounds on mixed cycles and on swaps at either lead
give the required integrated bound. Thus $VI/\delta^2\to0$
in both escaping-bias cases. Every sequence has a subsequence in
one of the analyzed regimes. This proves the theorem.

# Reproduction and scope

Run `python3 chord_check.py` with the standard library for the exact
interval certificate. The optional NumPy script `stress.py` checks
sampled local polynomials, including equality boundaries. It has
no role in the proof. The coefficient is a limiting upper bound.
The proof supplies no finite-deficit performance estimate, practical
pole budget or extension to networks with transmission between
different probes.
