# Exact coefficient for moving probes on shrinking spectra

Adopt the reciprocal, one-mode moving-probe model and notation of [the strict comparison](strict.md). For each device require all **five probe-involving transmissions** to vanish outside $|E-U|\le\rho$, where $\rho\to0$ as $\delta\to0$. There is no restriction on the direct transmission or on the rate of shrinking.

**Proposed theorem.** Every such sequence of engines satisfies
$$
                 \limsup P/(K_*\delta^2)\le3.
$$
There is such a family attaining the limit three. The support condition describes a class of sequences. For a prescribed faster shrinking rate the coefficient need not be attainable. All allowed invariant probabilities have compact support in positive-temperature states individually. No uniform support bound, fixed storage ratio, time-scale separation or stability assumption is needed.

## 1. Two anchors in a putative counterexample

Suppose $P/(K_*\delta^2)>3+\epsilon$ for some fixed $\epsilon>0$ along a sequence. Use the instantaneous priced pair gains in Section 1 of the strict comparison with the clamped prices $\chi_i$. Their sum in expectation is at least
$$
    \lambda v I/3
      >(3+\epsilon)(1-\delta)^2\,\frac{\lambda^3 M}{6c},
$$
where $I=P/V$. Normalize each gain by $\lambda^3 M/(6c)$. Relabel at each state so $\chi_A\le\chi_B$. By the pair estimate each normalized gain is bounded above by $(1+O(\delta))|\chi_j-\chi_i|^2$. Upon omitting **any one** edge of $HC,AC,HB,AB$, the remaining sum of squares is at most three. Indeed the sum is convex on the triangle $0\le\chi_A\le\chi_B\le1$ and is at most three at all vertices. There is a state where the normalized sum exceeds $3+\epsilon/2$. Fix such a state per device and keep its labels. Each of those four edges has normalized gain bounded below by $\epsilon/3$ for large indices.

The direct edge therefore forces $v$ into a compact subinterval of $(0,\infty)$ by the crossing logit estimate. In particular $L\asymp\delta$. The universal bound four gives $I=O(\delta^2)$ and $D=O(\delta^3)$. For $AC,HB$ at the chosen state the slope gaps are bounded above and away from zero by the sharper $k^3/b$ bound. The crossing logits are bounded, and the profitable part lies within $O(\delta)$ of each crossing and has density at most $C\delta^2t_{ij}$. Consequently each of these two **fixed** spectra has transmission mass at least $c_1\delta$ on an interval of length $O(\delta)$ inside $|y|\le\rho$.

On either interval the lead logit stays bounded. With $d=x_j-x_i$ the entropy density dominates a constant times $t_{ij}\min(1,d^2)$. Thus each interval contains two deterministic points at distance at least $c_2\delta$ with $\mathbb E\min(1,d^2)=O(\delta^2)$ at both. Indeed the subset satisfying this estimate with sufficiently large constant retains half the mass, and $t_{ij}\le1$. By affine subtraction and truncation,
$$
              \mathbb E\min(1,\delta\beta_i)^2=O(\delta^2)
               \qquad (i=A,B).
$$
Select a set $G$ of states on which the four endpoint errors are at most $\sqrt\delta$ and both inverse temperatures are at most $(\rho+\delta)^{-1/2}$. Its probability tends to one. On $G$ all four logits are uniformly $v+o(1)$ throughout $|y|\le\rho$. Moreover $\mathbb E[\mathbf1_G\beta_i^2]=O(1)$, so the conditional means
$$
             \bar x_i=\mathbb E[x_i\mid G],\qquad
             z_i=(\bar x_i-x_H)/c
$$
are affine with bounded slopes. In particular $z_H=0,z_C=y$.

## 2. A linear problem with fixed mean logits

Write $d^*_{ij}=z_j-z_i$. On each probe-involving pair the mean value theorem on $G$ and Jensen's inequality give
$$
                   \int t_{ij}(d^*_{ij})^2=O(\delta^3).
$$
Denote the transmission mass by $W$ and the absolute slope of $d^*_{ij}$ by $r$. A centered interval of length $W$ about the zero minimizes the second moment under $0\le t_{ij}\le1$ when $r>0$. Thus $r^2W^3=O(\delta^3)$ also when $r=0$.

For deterministic affine prices $p_H=0,p_C=L-y,p_A,p_B$, averaged current balance at the probes gives
$$
   \mathbb E\sum_{i<j}\int(p_j-p_i)j_{ij}=L I-D/c\ \ge L I/3 .
$$
We will choose prices with
$$
              \int t_{ij}(p_j-p_i)^2=O(\delta^3)                   \tag{1}
$$
on each probe-involving pair. On every such pair,
$$
  \mathbb E\int (p_j-p_i)j_{ij}
     =c g(v)\int t_{ij}(p_j-p_i)d^*_{ij}+o(\delta^3).              \tag{2}
$$
Indeed on $G$ replace the Fermi quotient by $g(v)$ with uniform error $o(1)$. The integrated error is $o(\delta^3)$ by Cauchy–Schwarz, (1) and the entropy bound. The exceptional contribution obeys the same estimate by
$|F(x_i)-F(x_j)|^2\le d(F(x_i)-F(x_j))/4$, (1), Cauchy–Schwarz and $\Pr(G^c)=o(1)$. The factor $\Pr(G)$ on the main term can then be removed by (1) and the bound on $d^*_{ij}$.

On the direct edge retain just the positive part, lying in $0<y<L$. Its corresponding upper bound is $c g(v)\int t_{HC}[(L-y)y]_++o(\delta^3)$. To prove the theorem it suffices to bound the sum of the positive linear products $\int t_{ij}[(p_j-p_i)d^*_{ij}]_+$ on all six pairs by $3L^3/6$. Indeed this yields $I\le 3 c g(v)L^2/2+o(\delta^2)$, contradicting the assumed power bound by $v^3g(v)\le M$.

## 3. Prices obeying the square bound

Relabel using **conditional mean** slopes, writing
$$
      z_A=a y+u,\qquad z_B=b y-w,\qquad
      a\le b,\quad \ell=|a|,\quad n=|1-b|,\quad s=\ell+n .
$$
These slopes can differ from those of the high-gain state. We use the [steady one-mode prices](../2026-12-19-two-probes/README.md) and show (1) despite nearly coincident slopes and widely displaced crossings.

### Case $s\ge1/8$

Choose $p_i=L\theta_i-z_i$, with $\theta_H=0,\theta_C=1$. If $s\ge1$ use $\theta_A=\theta_B=t$ with
$t\le\min(|a|,|b|)$ and $1-t\le\min(|1-a|,|1-b|)$ as in [the outer proof](../2026-12-19-two-probes/outer.md). For $1/8\le s<1$ use
$$
    t=\frac{\sqrt{2s}}{\sqrt{2s}+\sqrt{1-s}},\qquad
    \theta_A=t\ell/s,\qquad\theta_B=1-tn/s .
$$
Then $|\theta_j-\theta_i|^2=O(r)$ on every pair. For the second choice use $1-t\le C\sqrt{1-s}$ on $AB$, and on $AC$ use $1-t\ell/s=(1-t)+tn/s\le C\sqrt{1-\ell}$, with the corresponding estimate on $HB$. Since $r$ is bounded, $rW=O(\delta)$ by the second moment estimate. Thus (1) holds.

Changing variables to $d^*_{ij}$ gives an integral upper bound of $L^3|\theta_j-\theta_i|^3/(6r)$ per pair, interpreted as zero for $r=0$. In units $L^3/6$ the direct cost is one. For $s\ge1$ the other costs sum to at most $2(t^2+(1-t)^2)\le2$. For $1/8\le s<1$ replace $a,b$ by $\ell,1-n$ to decrease slope gaps weakly. The four exterior probe costs are bounded by $F_0(\ell)+F_0(n)\le F_0(0)+F_0(s)$ for the convex function
$$
     F_0(x)=\frac{(t x/s)^3}{x}+\frac{(1-t x/s)^3}{1-x},
$$
extended continuously at zero. Including $AB$ gives at most
$$
  1+\frac{t^3}s+\frac{2(1-t)^3}{1-s}
    =1+\frac{2}{(\sqrt{2s}+\sqrt{1-s})^2}\le2.
$$

### Case $s<1/8$

Set $D_A=z_A,\ D_B=y-z_B$. Use
$$
       p_A=-C_A D_A,\qquad p_B=L-y+C_B D_B
$$
with nonnegative multipliers. Both $HA$ and $BC$ give nonpositive products. On the four remaining pairs $r\ge7/8$. Use the [one-mode calculation](../2026-12-19-two-probes/one-mode.md), with its shifts denoted here by $A_0=u/L,\ B_0=w/L$, its slopes by $a,1-b$, and its variable by $y/L$. Its weights are $(L-y-p_i)/L$, so its matching and separate-integral estimates apply directly to our positive products after division by $L^3$. The matching bound applies to positive parts because the maximum over partial matchings may drop any negative edge.

We detail the choices to ensure bounded multipliers. In the small-shift case there use $C_A=C_B=0$. Otherwise exchange the two shifts and corresponding slopes if needed as in that proof, set $C_B=1$ and take $C_A=1-q/A_0$.
- If a positive shift dominates in absolute value and is at least $.42$, use it as $A_0$ and put $q=.42$.
- Otherwise $\max(0,-A_0)+\max(0,-B_0)>.21$. Choose the negative shift maximizing the ratio of modulus to absolute slope as in that proof, and put $q=.8$. If the selected shift has modulus below $.01$, exchange the shifts and slopes once more. Then both shifts are negative, $|A_0|>.20$, $|B_0|<.01$.

The cited estimates give total cost below $2.93$ in units $L^3/6$ unless this final exchange is used. In that case $|a/A_0|\le(1/8)/.20$ and $|a B_0/A_0|\le|a|/20$. Writing $d=b-a$, the two numerators before cubing in that proof are bounded by
$$
   |1-a-.8|\le.325,\qquad
   |d-.8(b+a B_0/A_0)|\le .2+1.04/8=.33.
$$
Both weight slopes are at least $7/8-.8(1/8)/.20=3/8$. Thus the sum is at most
$$
       1+8/7+2(.33)^3/[(7/8)^2(3/8)^2]<2.93.
$$

Finally $C_A,C_B$ are uniformly bounded, so (1) holds on $HA,BC$. On each remaining probe edge we claim $|p_j-p_i|\le C(L+|d^*_{ij}|)$. This proves (1) since $W=O(\delta)$ there. In the small-shift case both offsets are $O(L)$ and the claim follows by the slope gap. Otherwise work in the exchanged notation as necessary. The $HB$ price difference is $L-d^*_{HB}$. The $AC,AB$ differences are $L-d^*_{ij}+(C_A-1)D_A$. Here
$$
        |a B_0/A_0|\le C,\qquad |1/A_0|\le100 ,
$$
by the choices above, using the maximizing ratio if both shifts are negative and no final exchange is made. When $B_0\ge0>A_0$ we have $B_0\le2|A_0|$. Since $|y|\le C(|d^*_{ij}|+|u|+|w|)$, we get $|(C_A-1)D_A|\le C(L+|d^*_{ij}|)$ as claimed. This finishes the upper bound.

## 4. Attaining three with shrinking support

In the [six-band family](../2026-12-19-six-bands/sequence.md) retain the first five bands, and start the $BA$ band at $E-U=U t^{1/2}$ with width $R t^{15/2} L_{BA}$, now using $R=D_0^2/(4U)$ where $D_0=3U/2$ denotes the width parameter in that construction. The constant affinity is still $2U t^4$. Replace $t^2 y$ in all five target particle currents there by $t^{3/2} y$ (here $y$ denotes their auxiliary variable). The new $BA$ occupation quotient tends to $g(v)$, so its current divided by $J t^{3/2}$ again has limiting value $L_{BA}$, with $J=cg(v)D_0^2 t^{10}/2$.

Using the parameter $\sqrt t$ the same five rescaled width equations extend analytically, with unchanged limits and invertible width derivative. The two rescaled moment equations extend analytically with unchanged limits as well, since the $BA$ moment divided by $Ut^2 J$ tends to the auxiliary variable $y$. The original two implicit function steps therefore give exact balances, with all width factors $1+O(\sqrt t)$. The bands remain disjoint and lie inside $|E-U|\le 2U\sqrt t$ for small $t$. The $BA$ contribution to $Q-UI$ is $O(t^{31/2})$. Thus the relative deficit is $t^5(1+O(\sqrt t))$ while $I/J\to3$. Set $\delta=t^5(1+t^{1/4})$ and $v=v_*$ to attain the claimed limit using the stationary point mass as invariant law.

This is an AI-assisted mathematical derivation for independent review.
