# The entire efficiency frontier at maximum power in linear response

## 1. The frontier

Take the linear-response limit of the [two-terminal problem](efficiency.md). Use $T_H=1$, $r=T_C/T_H$, $s=1-r$, $w=(\mu_C-\mu_H)/s$, $x=E-\mu_H$ and
$$
       F(x)=(1+e^x)^{-1},\qquad
       g=F(1-F),\qquad A(x)=\tanh(x/2).
$$
Choose positive voltage by reflection. When $s\downarrow0$ the power divided by $s^2$ and hot heat divided by $s$ have the limits
$$
   P=w\int (x-w)g(x) f(x)\,dx,\qquad
   Q=\int x(x-w)g(x) f(x)\,dx .
$$
The transmission $f$ in these coordinates is a translate of a fixed measurable spectrum taking values in $[0,1]$. These formulas follow by differentiating the current kernel, with exponentially integrable bounds on compact control sets. The efficiency divided by Carnot efficiency is $P/Q$ in this limit. The theorem concerns this limiting model, with both voltage and translation independently optimized.

**Theorem.** At **every prescribed positive peak power** the best efficiency is that of a single full interval. At the highest possible power this becomes a half-line. The winner is unique up to translation, reflection and null sets. This comparison holds even against arbitrary positive stationary points of arbitrary transmissions. In particular it gives a full frontier between the endpoint regimes of the [small-power](efficiency-power.md) and [large-power](efficiency-step.md) results, in linear response.

The best normalized efficiency decreases strictly from $1/2$ at vanishing power to the step's value at greatest power. To evaluate it, optimize a full interval $[a,b]$ in translation and normalized voltage $W$. For each finite width $b-a$ the maximizing pair can be found from
$$
 \begin{aligned}
      (a-W)g(a)&=(b-W)g(b),\qquad b>a>W>0,\\
     \int_a^b (x-2W)g(x)\,dx&=0 .
 \end{aligned}                                                     \tag{1}
$$
Then
$$
       P=W^2\,[F(a)-F(b)],\qquad
       \frac P Q=\frac{P}{\int_a^b x^2 g(x)\,dx-2P}.
$$
The power increases strictly with width, up to
$$
       P_d=w_d\log(1+e^{-w_d}),\qquad
       \log(1+e^{-w_d})=w_d F(w_d).
$$

The proof matches moments at each candidate voltage using an auxiliary interval. This interval need not itself be at stationary power. A signed moment measures its stationarity error and controls the cost of differing from the optimal voltage. A harmonic-mean inequality plays a key role on the lower-voltage side.

## 2. Stationarity and the reference interval

Write $M_j=\int x^j g(x) f(x)\,dx$. Voltage stationarity, then translation stationarity using $g'=-Ag$, give
$$
      M_1=2w M_0,\qquad \int R_w(x)g(x) f(x)\,dx=0,\qquad
                    R_w(x)=(x-w)A(x)-1 .
$$
Hence $P=w^2 M_0$ and $Q=M_2-2P$. We minimize $M_2$ at fixed $P$. All such settings have $w<1.3$. Indeed
$$
      (x-w)A(x)\ge x-w-2e^{-w-1}
$$
by $(x-w)F(x)\le e^{-w-1}$, so integration gives $w\le1+2 e^{-w-1}$.

At fixed $w>0$ the step $x>w$ uniquely maximizes power, giving $w\log(1+e^{-w})$. This function increases then decreases, with the sole maximum $P_d$ given above since $\log(1+e^{-w})/F(w)$ decreases strictly. This settles the largest-power case.

For each finite positive width a full interval has a positive global power maximum. Indeed the step bound confines near-maximizing $w$ to compact subsets of $(0,\infty)$, and then translation to infinity gives zero power. Its two equations are (1), since equality of endpoint power densities and positive power imply both endpoint densities are positive. The solution is unique. The power kernel $w(x-w)g(x)$ is strictly log concave on $x>w>0$, so its interval integral is strictly log concave in the left endpoint and $w$ on $a>w>0$ by the quantile proof in [Section 2 of the fixed-voltage frontier](../2026-12-20-optimal-bias/frontier.md). Reflection about the center gives the other polarity. The optimum is continuous in width by the same compactness, and strictly increasing by extending the interval at the upper end. It tends to $P_d$ as width increases without bound, by comparison with the truncated optimal step. At vanishing width it tends to zero by boundedness of the positive part of the kernel.

Thus for each $0<P<P_d$ there is a unique reference interval and voltage $W$ giving that peak power.


## 3. Matching the mass and first moment

Fix $0<P<P_d$. For every $w>0$ consider the two requirements
$$
            M_0=P/w^2=:m,\qquad M_1=2wm.                         \tag{2}
$$
The feasible $w$ form a closed interval. In its interior (2) can be matched by a unique finite interval $[a(w),b(w)]$ filled at unit transmission. At either endpoint (2) forces a half-line.

Indeed $0<m<1$, since the full line has zero first moment. At fixed $m$, the largest first moment is attained only by the top tail $x>c$, $F(c)=m$, by integrating the sign of $x-c$. It equals
$$
               J(c)=c F(c)+\log(1+e^{-c}).
$$
The least is its negative. Sliding a fixed mass interval from the bottom tail to the top tail in the cumulative distribution of $g$ gives every intermediate moment once, strictly increasingly. Thus feasibility is exactly
$$
                    \frac{J(c)}{\sqrt{F(c)}}\ge2\sqrt P.
$$
This function tends to zero at both infinities, and its derivative has sign of $J(c)-2cF(c)$, changing from positive to negative at $w_d$. Since $w=\sqrt{P/F(c)}$ increases strictly, this proves the claims. The interval moments extend continuously to the tail endpoints by the sliding construction and integrability. The reference $W$ is in the interior.

Within the feasible range put
$$
 \begin{aligned}
       B(w)&=\int_a^b x^2 g(x)\,dx,\qquad
       T(w)=\int_a^b R_w(x)g(x)\,dx=(a-w)g(a)-(b-w)g(b),\\
       D&=ab-w(a+b),\qquad \bar A=1-F(a)-F(b),\\
       Z&=1-\frac{w\bar A}{2}+(a-w)(b-w)\frac{A(b)-A(a)}{b-a}.
 \end{aligned}
$$
In particular $T(W)=0$.

In the interior, (2) determines smooth endpoints since $b>a$. Differentiation gives
$$
       g(a)a'=\frac{2m}w\frac{b-w}{b-a},\qquad
       g(b)b'=\frac{2m}w\frac{a-w}{b-a},
$$
and hence
$$
       B'=\frac{2m}w D,\qquad T'=\frac{2m}w Z.                    \tag{3}
$$
For the latter use $\int_a^b A g=m\bar A$.

On the range $0<w\le1.3$, at every zero of $T$ we have $a>w$ since $b>2w$. Therefore $Z>0$ there, so every zero in this range is crossed upwards. Consequently $T<0$ below $W$, and $T>0$ above it through $1.3$ or the end of feasibility, in the interior. In particular $a>w$ throughout the latter range.

## 4. A harmonic-mean test on the lower-voltage side

**Lemma.** For a finite interval as in (2), $T\le0$ implies $D<0$.

**Proof.** This is immediate for $a\le w$ since $D=(a-w)(b-w)-w^2$. Suppose $a>w$ and $D\ge0$. Then $2w\le H:=2ab/(a+b)$, the harmonic mean. In addition
$$
        \frac{g(b)}{g(a)}\ge\frac{a-w}{b-w}\ge\frac{a^2}{b^2},
$$
using $T\le0$ and $w\le ab/(a+b)$. We show $b^2 g(b)\ge a^2 g(a)$ forces the $g$-weighted mean of the interval to be strictly greater than $H$, contradicting (2).

Put $h(z)=x A(x)$ for $x=e^z$. This function increases strictly and is strictly convex since
$$
          h''(z)=x[A(x)+2xg(x)(3-xA(x))]>0 .
$$
Indeed for $x\le3$ the bracket is positive, and for $x>3$ it exceeds $A(x)(1-2x^2 e^{-x})>0$.

Consider pairs
$$
     a_v=(1/H+v)^{-1},\qquad b_v=(1/H-v)^{-1},
      \qquad 0<v\le (1/a-1/b)/2.
$$
As $v$ increases, both the length and center of $[\log a_v,\log b_v]$ strictly increase. Therefore the average of $h$ on this interval increases, by monotonicity for moving the center and convexity for expanding about the center. The latter follows, for example, by pairing points equidistant from the center. At the outermost pair, that average is at most two since
$$
       \log\frac{b^2g(b)}{a^2g(a)}
                     =\int_{\log a}^{\log b} (2-h(z))\,dz\ge0 .
$$
Thus $b_v^2g(b_v)\ge a_v^2g(a_v)$ on every such pair. Changing variables to $1/x$ and pairing about $1/H$ now gives
$$
   \int_a^b(x-H)g(x)\,dx
     =H\int_0^{(1/a-1/b)/2}
               v[b_v^3g(b_v)-a_v^3g(a_v)]\,dv>0.
$$
This proves the lemma. $\square$


## 5. Convex comparison and conclusion

A finite interval matching (2) minimizes $\int L(x)g(x) f(x)\,dx$ uniquely for every strictly convex $L$ with finite moments here. Subtract the affine function interpolating $L$ at $a,b$. The remainder is negative between the endpoints and positive outside, and the subtracted integral is fixed by (2). At an endpoint of the feasible range there is only the forced half-line.

For $w\le W$, take $L=x^2$. By the lemma and (3), $B(w)$ is strictly decreasing up to $W$, so $M_2\ge B(w)\ge B(W)$. For $W\le w\le1.3$ use
$$
                          L=x^2+5R_w(x).
$$
It is strictly convex since
$$
     L''=2+10g(x)[2-(x-w)A(x)]
       \ \ge\ 2-10(|x|-.7)_+ e^{-|x|}
       \ \ge\ 2-10 e^{-1.7}>0.
$$
By stationarity, the corresponding integral for the competitor is just $M_2$. For the matching interval it is $B+5T$. In the interior above $W$, $a>w$ by Section 3, so
$$
              D+5Z>-w^2+5(1-w/2)>0 .
$$
Thus $B+5T$ is strictly increasing by (3). Since $T(W)=0$, this proves $M_2\ge B(W)$ also on the upper-voltage side, including any feasible endpoints by continuity. Equality requires $w=W$ and precisely the reference interval.

Strict decrease of the best normalized efficiency with peak power follows by scaling down a higher-power optimizer. Scaling the transmission by a factor in $(0,1)$ leaves the maximizing controls and efficiency unchanged and cannot be optimal at the smaller power by uniqueness of full transmission on the winning interval. Finally
$$
      Q=2P+\int (x-2w)^2g(x) f(x)\,dx .
$$
For shrinking intervals the variance divided by $P$ tends to zero. Indeed their mean is $2W$ and $W$ stays bounded away from zero since peak power divided by width is bounded below by testing any fixed positive-power line setting, whereas $g\le1/4$. As width grows without bound the maximizing voltage tends to $w_d$ by the step bound, and the interval approaches the step by vanishing missed positive power. Its heat converges by dominated convergence. This proves both endpoint claims.
