# One transverse switch under a unit total-variation constraint

Continue the direct-frontier notation $s=1-r$, $Y=s/c-1$, $L(v)=\log(1+e^{-v})$, $D(v)=\int_v^\infty L$ and $f(v)=1/(1+e^v)$. For a one-mode filter with $0\le\tau\le1$ and total variation at most one on the real line, there is exactly one price where support passes between the full step and the half-height boxcar. It is transverse for every $0<r<1$.

The normalized switch coordinate $m_*=Y_*/(1+r)$ is **strictly decreasing in $r$** and lies in $(0.36,0.48)$. At the switch price $c_*=s/(1+(1+r)m_*)$, the full step uses strictly more heat. At higher prices the half-height boxcar wins. At lower prices the full step wins.

## Support

For a fixed bias $v>0$, write $W$ for the priced integrand, with signs negative, positive, negative on the three successive intervals separated by $0,Yv$. Let $A=\int_0^{Yv}W$, $B=-\int_{Yv}^\infty W$ and $C=-\int_{-\infty}^0 W$. Since $W=[(s-c)v-cx]H(v,x)$ and $xH\ge0$, integration up to $Yv$ gives $A-C<0$ from $\int_\mathbb R H=-sv$. Thus $C>A$.

Take the essential supremum $a$ of $\tau$ on the middle interval and the essential infima $l,h$ on the left and right tails. Clipping $l,h$ down to $a$ only weakens the upper bound. Variation gives $u+w\le1$ for $u=a-l$ and $w=a-h$ after clipping. The reward is at most

$$
 Aa-Cl-Bh=Cu+Bw-(C+B-A)a.
$$

Since $a\ge\max(u,w)$, if $u\ge w$ this is at most $(u-w)(A-B)+2w(A/2)$. Otherwise it is at most $(w-u)(A-C)+2u(A/2)$. Both cases bound the reward by $\max(A-B,A/2)$, attained by a unit step or half-height boxcar. Equality forces constant values almost everywhere on each of the three intervals. Global optimization over $v$ now gives the larger of the two separate supports.

## A normalized comparison that removes the temperature ratio

Put $m=Y/(1+r)$. Divide both supports by $c(1-r^2)$, omitting the half-height factor in the boxcar definition. At bias $v$, direct integration as in the direct-frontier paper gives

$$
 g(v,m)=m vL(v)-D(v),\quad
 h_r(v,m)=g(v,m)+\frac{D(a)-r^2D(b)}{1-r^2},
$$
where
$$
 a=(1+(1+r)m)v,\quad b=(1+(1+r)m/r)v.
$$

Write $G=\max_v g$, $B_r=\max_v h_r$. The switch equation is $B_r=2G$. The step term has no $r$ dependence. At fixed $v,m>0$,

$$
 (1-r^2)^2\partial_r h_r=
 2r\left[\int_a^b L(x)\,dx-\frac{b-a}{2}(L(a)+L(b))\right]<0
$$

by strict convexity of $L$. Consequently $B_r$ strictly decreases with $r$, using the actual maximizing bias at the larger $r$. The endpoint formulas are

$$
 h_0=g+D((1+m)v),\qquad
 h_1=g+D((1+2m)v)+mvL((1+2m)v).
$$

The last formula follows from l'Hôpital's rule. The auxiliary $h_0$ is the triangular integral $\int_0^{mv}(mv-x)f(v+x)\,dx$. Its logarithm is strictly concave in $v$ by exactly the direct-paper marginal argument. The logarithms of the affine weight and the Fermi factor have independent curvature directions $(m,-1)$ and $(1,1)$ on the wedge. The maximizers of $g,h_0,h_r$ are unique interior points and vary smoothly with $m$.

## Two elementary moment bounds

At either maximizing bias define $\mu$ to be the mean of $x/(Yv)$ with density proportional to $H(v,x)$ on the transmitted interval. At $r=0$ take $Y=m$, $H=f(v+x)$ on the positive side. Differentiating the supports in $m$ gives

$$
 m(\log B_r)'=\frac1{1-\mu_{\rm box}},\qquad
 m(\log G)'=\frac1{1-\mu_{\rm step}}.
$$

The moving upper boundary has zero reward. For $r>0$, $H(v,x)/x=\int_1^{1/r} f(v+tx)(1-f(v+tx))\,dt$ strictly decreases for $x>0$. Hence $\mu_{\rm box}<2/3$ by comparison to density proportional to $x$. For $r=0$ the positive-side density itself decreases, giving $\mu_{\rm box}<1/2$.

At the step optimum $d$,

$$
 d=(1+1/m)L(d)/f(d),\qquad
 \mu_{\rm step}=\frac{D(d) f(d)}{(1+m)L(d)^2}
 >\frac{1-e^{-d}/4}{1+m}.
$$

Indeed for $z=e^{-d}$ the inequality $(1+z)\log^2(1+z)\le z^2$ follows from $2\sinh(t/2)\ge t$ at $t=\log(1+z)$. Also $D(d)>z-z^2/4$ by its alternating series.

* For $m\le0.48$ one has $d>1+1/m>3$, so $e^{-d}<1/20$ and $\mu_{\rm step}>2/3$.
* For $m\le0.94$ one has $d>2.14$. Otherwise $z>1/9$ and $L/f\ge 2(1+z)/(2+z)>20/19$, forcing $d>(97/47)(20/19)>2.14$. The logarithm bound follows by differentiation. Hence $z<0.12$ and $\mu_{\rm step}>1/2$.

It follows that $B_r/G$ decreases with strictly negative derivative on $(0,0.48]$ for every $r$, and $B_0/G$ does so on $(0,0.94]$.

## Checking three rational points

Only small elementary scalar inequalities are needed. The accompanying **width_check.py** checks them by alternating rational series.

1. At $m=0.36$ one has $h_1(2.5,m)>0.01619$ and $G<0.008022$. For the latter bound, $0<g_v(3.81,m)<0.00008$, $g_v(3.82,m)<0$ and $g(3.81,m)<0.008021$. On the increasing side of the maximum, $g_v$ decreases since both $f$ and $g_v/f=(1+m)L/f-mv$ decrease. Thus $B_r>2G$.
2. At $m=0.48$ set $h=h_0(\cdot,m)$. Here $h'(1.9)>0$, $-0.00008<h'(1.95)<0$ and $0.042<h(1.95)<0.04204$. Log concavity puts the maximum in $(1.9,1.95)$ and bounds it by $0.04204\exp(0.05\cdot0.00008/0.042)<0.04205$. But $2g(3.15,m)>0.04208$. Hence $B_r<B_0<2G$ at this point and throughout $0.48\le m\le0.94$ by the ratio result.
3. For $m\ge0.94$ the actual boxcar bias $v$ exceeds $v_*>1.14$ by the direct-frontier proof. Thus $B_r=h_r(v,m)\le G+D(1.94\cdot1.14)<G+0.107<2G$, using $g(2,0.94)>0.107$.

There is therefore one switch, with $0.36<m_*<0.48$. The normalized ratio has strictly negative derivative in $m$ at equality. Since $dm/dc<0$, the derivative in $c$ of the half-height boxcar support minus step support is strictly positive there. By the envelope theorem this derivative is $Q_{\rm step}-Q_{\rm half}$. Strict decrease in $r$ of $B_r$ at fixed $m$ also makes $m_*(r)$ strictly decreasing, indeed with negative derivative by implicit differentiation.

## Equality and time sharing

The two optimum biases at the switch are different. The price ratio $m$ is fixed, and $\partial_v(h_r-g)=[-\alpha L(\alpha v)+r^2\beta L(\beta v)]/(1-r^2)<0$ with $\alpha=1+(1+r)m$, $\beta=1+(1+r)m/r$ and $r^2\beta<\alpha<\beta$. Thus the boxcar bias lies strictly below the step bias. At either optimum the other pattern is strictly inferior at that same bias. The variation bound therefore forces exactly one of the two optimum transmissions almost everywhere, up to reflection. There is no equality case interpolating at a single bias.

At any heat cap strictly between $Q_{\rm half}$ and $Q_{\rm step}$ the straight line segment joining the two support points is attainable by mixing their static settings. No single setting attains that segment in its interior. There is in fact a strict gap to the single-setting supremum at each such cap. Otherwise a sequence approaching equality in the supporting line would have biases confined to a compact subset of $(0,\infty)$ by the positive optimized support and the bound $s^2vL(v)$. After reflection and passage to a subsequence, the biases converge, and Helly selection on compact intervals followed by a diagonal argument gives almost everywhere convergence of transmissions to a function still of variation at most one. Exponential tails dominate the currents uniformly for bounded biases. The limit would be an impossible single-setting equality case.

## A uniform lower bound on the width of the heat interval

In fact $Q_{\rm step}>1.2\,Q_{\rm half}$ at every switch. First $v>1.7$ for the boxcar at any switch. Indeed $Y<0.96<1.1$. The direct-paper monotonicities at fixed $Y$ and at fixed $r$ reduce this to the limit $Y=1.1$, $r\downarrow0$. The limiting bias derivative of $F/c$ at 1.7 is $2.1(L(1.7)-L(3.57))-1.87 f(1.7)>0$. Thus $v\tanh(v/2)>1.7\cdot0.69>1.17$.

Set $u=1.17m$ and $a=1.17/v$. On the box's scaled interval $z=x/(Yv)\in(0,1)$, the box density is proportional to
$$
 H(v,x)=\int_x^{x/r}\rho(v+w)\,dw,\qquad \rho=f(1-f).
$$
Since $a<\tanh(v/2)$, $\rho(v+w)e^{aw}$ decreases in $w$. The ratio of this integral to $\int_x^{x/r}e^{-aw}\,dw$ is therefore decreasing in $x$ by conditioning the same exponential density on an interval with both endpoints moving upward. Hence the box mean is bounded above by the mean with density
$$
 e^{-(1+r)uz}-e^{-(1+1/r)uz}.
$$

The latter density divided by $z e^{-2uz}$ decreases on $(0,1)$. To check this, set $t=(1-r)uz$, $d=t/r$. The derivative of $(e^t-e^{-d})/z$ is nonpositive precisely when $(1+d)e^{-d}\le(1-t)e^t$. Since $u<1$, $t<1-r$ and $d>t/(1-t)$. The left side decreases with $d$, and the required inequality at $d=t/(1-t)$ follows from
$$
 t/(1-t)+t+2\log(1-t)\ge0
$$
whose derivative is $t^2/(1-t)^2$. By covariance of opposite monotone functions, $\mu_{\rm box}$ is at most the mean $M(2u)$ with density proportional to $z e^{-2uz}$. In general
$$
 M(l)=\frac{2-(2+2l+l^2)e^{-l}}{l(1-(1+l)e^{-l})}
$$
decreases with $l$ since its derivative is minus a variance.

At equality of the two supports the heat ratio is
$$
 \frac{Q_{\rm step}}{Q_{\rm half}}=
 \frac{1-\mu_{\rm box}}{1-\mu_{\rm step}}\,
 \frac{1+Y\mu_{\rm step}}{1+Y\mu_{\rm box}} .
$$

For $m\le0.44$, $2u>0.84$ and $\mu_{\rm box}<M(0.84)<0.618$, while $\mu_{\rm step}>0.9875/1.44>0.685$. Thus even the first factor exceeds $0.382/0.315>1.2$. For $m\ge0.44$, $2u>1.02$, $\mu_{\rm box}<M(1.02)<0.607$, $\mu_{\rm step}>2/3$ and $Y>0.44$. Hence the ratio exceeds
$$
 3(0.393)\frac{1+0.44\,(2/3)}{1+0.44\,(0.607)}>1.2.
$$

For a smaller positive variation budget $\gamma\le1$, the support and both switch heats simply scale by $\gamma$. Replace $u+w\le1$ in the support argument by $u+w\le\gamma$ and scale the two extremizing filters. All the conclusions above apply, including the same price, normalized coordinate, heat ratio and strict time-sharing advantage.
