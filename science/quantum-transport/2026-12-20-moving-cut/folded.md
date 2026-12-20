# A folded temperature price removes the temperature ratio restriction

Use the model and notation of [the finite efficiency bound](cut.md). The proof below works for all temperature ratios in a single argument. It builds on the Möbius price and the covariance estimate of [the all-efficiency comparison](all_efficiency.md).

**Proposed theorem.** For $h=T_C/(T_H-T_C)>0$ and **all** $q\ge0$,
$$
                  P/\Delta-q\Sigma\le C\max_{X>0} A_q(X).          \tag{1}
$$
Consequently the comparison $P\le C D(\delta)$ holds for every pair of temperatures and the full interval $0<\delta<1$, by the deficit argument below. The power on the right is the actual optimal direct power at that efficiency. Both proofs use the same subsequential averaging, entropy primitive and mode capacities.

## 1. Fold on the hotter side

Use inverse temperature slopes $x=\beta/g$. The two leads have slopes $h,h+1$. Put
$$
 \xi(x)=
 \begin{cases}
     h+\min((h-x)/3,1/6)&0<x<h,\\
     x&h\le x\le h+1,\\
     h+1&x>h+1,
 \end{cases}
 \qquad
 p(x)=\frac{(q+h)(q+h+1)}{q+\xi(x)}.
$$
The range of $\xi$ is $[h,h+1]$ since $h+1/6<h+1$. The price is continuous, bounded and depends only on each terminal's own temperature. Its lead values are $q+h+1$ and $q+h$, respectively. Thus the average priced current is $P/\Delta-q\Sigma$ by the entropy primitive. For the cut argument using a uniform threshold on $[q+h,q+h+1]$, it suffices to bound the integrated positive part for every pair per unit price difference by $\max A_q$.

Order the actual slopes $x\le y$. Equal prices have no positive reward. Otherwise $x<y$. With $t=g(E-E_{\rm cross})$ the logits have form $X+xt,X+yt$. Reflection changes both signs of the crossing value and displacement while preserving the reward. We will first treat pairs with $p(x)>p(y)$, then handle the reversed prices created by the fold.

## 2. An estimate at the optimal crossing

For $p(x)>p(y)$ put $\xi=\xi(x)$, $\eta=\xi(y)$ and define
$$
 Q=\frac{p(y)y-p(x)x}{p(x)-p(y)}
       =\frac{(q+\xi)y-(q+\eta)x}{\eta-\xi}.
$$
Here $Q\ge q\ge0$ since $x\le\xi<\eta\le y$. In this note $Q$ denotes this coefficient. Take $X\ge0$. The priced logit difference per unit price difference is $X-Qt$, while the occupation difference has the sign of $t$. The integrated positive part per unit price difference is $G(X;x,y,Q)/g$, where
$$
     G=\int_0^\infty (X-Qt)_+ D(t)\,dt,\qquad
     D(t)=F(X+xt)-F(X+yt).
$$
Zero crossing gives zero. If both slopes lie in $[h,h+1]$, $Q=q$ and $G/g\le A_q(X)$ by enlarging the occupation difference to the lead interval.

We estimate how $\max_X G$ changes when a slope is exterior. By the strict marginal log concavity argument in [the finite comparison](cut.md), the maximizer $X$ is unique. The bound $G\le X e^{-X}/x$ and continuity imply existence and continuity also at $Q=0$. For $Q>0$ derivatives of the maximum are the partial derivatives at the optimal crossing, by comparing values at the two nearby maximizers. The moving endpoint contributes zero. Write $w=-F'$, $w_1=w(X+xt)$, $w_2=w(X+yt)$ and
$$
 I=-G_Q=\int tD\,dt,\qquad J_1=-G_x,\qquad J_2=G_y,\qquad
 J_i=\int t(X-Qt) w_i\,dt,
$$
where the integrals are over $0<t<X/Q$ with the convention $X/0=\infty$.

**Claim.** At the maximizing crossing,
$$
             R=\frac{J_1-J_2}{I}<\frac43 .
$$
Take the probability density proportional to $f=(X-Qt)D$ on its positive interval. The first-order condition reads
$$
 \mathbb E A=0,\qquad A=\frac1{X-Qt}-L,\qquad
 L=\frac{w_1-w_2}{D}=1-F(X+xt)-F(X+yt).
$$
The possible endpoint singularity is integrable against $f$, also after multiplication by $t$. Then
$$
 R=1-\frac{G}{I}\operatorname{Cov}(t,A)
 \ \le\ 1+\frac{G}{I}\frac{\operatorname{sd}(t)}{1+e^X}.
$$
Indeed $1/(X-Qt)$ is nondecreasing in $t$, and the standard deviation of $L$ is at most half its range, hence at most $F(X)$.

For this nonnegative log concave density, $\operatorname{sd}(t)\le\mathbb E t$. To see this, for $s\ge0$ the ratio $f(t+s)/f(t)$ is nonincreasing on the positive interval, setting the numerator zero outside. Hence
$\Pr(t>u+s)\le\Pr(t>u)\Pr(t>s)$ by integrating that ratio against the density conditioned on $t>u$. Integrate over the positive quadrant in $u,s$ to get $\mathbb E t^2/2\le(\mathbb E t)^2$. Now $G\mathbb E t\le XI$. The claim follows from $X/(1+e^X)<1/3$, since $1+e^X>2+X+X^2/2\ge3X$.

Integration of $(tf)'$ gives $G=QI+xJ_1-yJ_2$. Consequently
$$
   \frac{(y-x)J_1}{I}=Q+yR-G/I < Q+4y/3,\qquad
   \frac{(y-x)J_2}{I}=Q+xR-G/I \le \frac{Q+xR}{2}< Q+x.          \tag{2}
$$
The second estimate uses $G\ge(y-x)J_2$ because $D\ge(y-x)t w_2$ by monotonicity on the positive half-line.

## 3. The two exterior moves

In the case $\xi<\eta$, necessarily $y>h$ and $x<h+1$. If $y>h+1$, lower $y$ to $h+1$ with $x$ fixed. Then $\eta$ is constant and
$$
                Q_y=\frac{Q+x}{y-x}.
$$
The derivative of the optimized value in $y$ is $J_2-I Q_y<0$ by (2), so the move increases this value.

If $x<h$, raise $x$ to $h$ with $y$ fixed. After the preceding move we have $y\le h+1$. In the range $h-1/2<x<h$ the derivative is $\xi'(x)=-1/3$, so
$$
          -Q_x=(Q+y)\left[\frac1{y-x}+\frac1{3(\eta-\xi)}\right]
                       \ge \frac{4(Q+y)}{3(y-x)} .
$$
The derivative in $x$ is $-J_1-I Q_x>0$ by (2).

For $0<x<h-1/2$, the folded price is constant in $x$. We have
$$
       Q=q+\frac{(q+y)(\xi-x)}{y-\xi}\ge 2y/3
$$
because $\eta=y$, $\xi-x\ge2/3$ and $y-\xi\le1$. Now use the support bound $\operatorname{sd}(t)\le X/(2Q)$ in the covariance estimate, giving
$$
     R\le 1+\frac{G}{I}\frac{X}{2Q(1+e^X)} < 1+\frac{G}{Iy}.
$$
Thus $(y-x)J_1/I=Q+yR-G/I <Q+y=-(y-x)Q_x$ even on the constant part. Again the derivative in $x$ is positive.

Both moves preserve $\xi<\eta$. They have $Q>0$ in their interiors, and continuity covers the endpoints, including $q=0$. The interior lead comparison therefore bounds the optimized value before either move.

## 4. Reversed prices

If $\xi>\eta$, then $x<h$ and $y<\min(4h/3,h+1/6)$. With
$$
    Q=\frac{p(y)y-p(x)x}{p(y)-p(x)}
      =y+\frac{(q+\eta)(y-x)}{\xi-\eta}
$$
we have $Q\ge4\max(h,y)+3q$. Indeed $\xi-\eta\le(y-x)/3$ by the slope bound on the fold. For $y<h$ we must have $\eta=h+(h-y)/3$, giving $Q\ge4h+3q$, while $y\ge h$ gives $\eta=y$. In particular $Q>y$. Choose crossing value $-X\le0$. The priced logit difference divided by $p(y)-p(x)$ is $X-Qt$. The integrated positive part per unit price difference, multiplied by $g$, becomes
$$
     G_-=\int_0^{X/Q}(X-Qt)[F(X-yt)-F(X-xt)]\,dt .
$$
On this interval the smaller argument is at least $X(1-y/Q)$. Thus
$$
   G_-\le\frac{(y-x)X^3}{6Q^2}w(X(1-y/Q))
             \le\frac{(y-x)Q}{4(Q-y)^3},
$$
using $\max_{z>0} z^3w(z)/6\le 27/(6e^3)<1/4$.

A single direct crossing suffices to beat this bound. Since $w(2+zt)\ge w(2)e^{-zt}$ for $z,t\ge0$,
$$
 \begin{aligned}
   g A_q(2)
   &\ge 2w(2)\int_h^{h+1}\int_0^\infty
                   t(1-qt/2)_+ e^{-zt}\,dt\,dz\\
   &\ge\frac{2w(2)}{(h+3q/2)(h+1+3q/2)}
    >\frac{1/5}{(h+3q/2)(h+1+3q/2)} .
 \end{aligned}
$$
For the second step $q=0$ is immediate. Otherwise put $s=qt/2$. Replacing $(1-s)_+$ by $e^{-3s}$ can only reduce the weighted integral. Indeed $s[(1-s)_+-e^{-3s}]$ changes sign once from positive to negative on $s>0$ by strict concavity of $1-s-e^{-3s}$ on $(0,1)$, and has integral $1/6-1/9>0$. Multiplication by a decreasing exponential preserves this inequality.

Finally $\xi-\eta\le\lambda=\min(h/3,1/6)$ by the range of the fold. Thus
$$
   \frac{y-x}{Q-y}\le\frac{\lambda}{q+h},\qquad
   \frac Q{Q-y}\le\frac43,\qquad Q-y\ge3(h+q).
$$
Consequently $G_-\le\lambda/[9(q+h)^2]$ and
$$
    \frac{G_-}{g A_q(2)}
    \le\frac{5\lambda}{9}\frac32\left(\frac32+\frac1h\right)
    \le\frac56\left(\frac14+\frac13\right)=\frac{35}{72}<1 .
$$
This completes all pair estimates. The threshold and entropy arguments give (1).

## 5. Every efficiency

At $q=0$, $A_0(X)=\Delta X\log(1+e^{-X})$. The maximizing direct crossing $X(q)$ for $q\ge0$ is unique and continuous by Section 2. Use bias $\mu_C-\mu_H=\Delta X(q)$ and the direct transmission window $0<t<X(q)/q$, unbounded to the right at zero. Its heat and power are continuous by domination, and its relative Carnot deficit $\delta(q)$ belongs to $(0,1)$ since power and entropy production are both strictly positive. For $q>0$, as in [the finite comparison](cut.md),
$$
       \delta(q)=\frac{h\bar t}{X(q)+h\bar t},\qquad
       0<\bar t<X(q)/q
$$
with $\bar t$ the particle-weighted mean displacement. Thus $\delta(q)\to0$ as $q\to\infty$.

For a required deficit $0<\delta<\delta(0)$ choose any $q>0$ with $\delta(q)=\delta$. Every eligible engine satisfies
$$
 \frac{P}{\Delta}\left(1-\frac{q\delta}{h(1-\delta)}\right)
       \le P/\Delta-q\Sigma\le C A_q(X(q)).
$$
The first factor in parentheses is positive. For one direct mode the selected window attains both equalities with $C=1$, giving $P\le C D(\delta)$. At any $\delta\ge\delta(0)$ the unrestricted direct optimum is eligible and (1) at zero suffices.

This is an AI-assisted mathematical derivation for independent review.
