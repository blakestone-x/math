# A cut bound at every efficiency up to a twofold temperature ratio

Use the model, notation and entropy argument of [the finite efficiency comparison](cut.md). For
$$
               1<T_H/T_C\le2,\qquad h=T_C/\Delta\ge1,
$$
the comparison holds for **all** deficits $0<\delta<1$,
$$
                              P\le C D(\delta).
$$
In particular this covers $T_H=2,T_C=1$. The mode counts and lead potentials remain arbitrary. We will prove the stronger family of inequalities
$$
               P/\Delta-q\Sigma\le C\max_{X>0} A_q(X)
                                 \quad(q\ge0),                    \tag{1}
$$
including the unrestricted power bound at $q=0$.

## 1. Temperature as a price

For each terminal set $u_i=T_i/\Delta$ and $\bar u_i=[u_i]_h^{h+1}$, clipping to the lead interval. Use
$$
                       p_i=q+\bar u_i .
$$
The two lead prices are as before. Each probe price is still a bounded continuous function of its entropy, so the same entropy primitive gives
$$
           \left\langle\int\sum_i p_i x_i j_i\,dE\right\rangle
                                      =P/\Delta-q\Sigma .
$$
Again apply the directional projection, bounding each pair by its individual mode capacity times the integral of the positive part of
$$
            (p_i x_i-p_j x_j)(F(x_i)-F(x_j)).
$$
Orient the pair with $u=u_i\ge v=u_j$. The case $k=\bar u-\bar v=0$ has no positive reward. Otherwise put
$$
      H=h(h+1),\qquad
      \rho=\frac{u-v}{k},\qquad
      d=\frac{u\bar v-v\bar u}{u-v}.
$$
Since $u>h$ and $v<h+1$, one has $u\ge\bar u$, $v\le\bar v$ and $0\le d<\bar v$. Also
$$
               u/\rho=\bar u-d,\qquad v/\rho=\bar v-d.
$$

Take common crossing logit $X>0$, by reflection if needed. The zero case has no positive reward by the formulas below. In terms of the new displacement
$$
              t=\frac{\rho H g}{uv}(E-E_{\rm cross}),
$$
the logits are $X+(\bar v-d)t$ and $X+(\bar u-d)t$, respectively. This uses $\beta_i/g=H/u$. Their priced difference is $k[X-(q+d)t]$, while the occupation difference has the sign of $t$. Thus the integrated positive part divided by $k$ is
$$
 \frac{uv}{\rho H g}G_d(X)\le\frac{\bar v(\bar u-d)}{H g}G_d(X),
$$
where
$$
 G_d(X)=\int_0^\infty (X-(q+d)t)_+
           \left[F(X+(\bar v-d)t)-F(X+(\bar u-d)t)\right]dt .
$$

The key estimate is
$$
          (\bar u-d)\max_X G_d(X)\le\bar u\max_X G_0(X) .        \tag{2}
$$
We prove it below. For $G_0$ the occupation difference is
$t\int_{\bar v}^{\bar u}w(X+yt)\,dy$ where $w=-F'$. By monotonicity this is at most $h+1-\bar v$ times the corresponding difference on the whole lead interval $[h,h+1]$. Moreover
$$
         \frac{\bar u\bar v}{H}(h+1-\bar v)
               \le\frac{\bar v(h+1-\bar v)}h\le1
$$
since $(\bar v-h)(\bar v-1)\ge0$ for $h\ge1$. Consequently the pair costs at most $k\max_X A_q(X)$ per mode. A uniform threshold in $[h,h+1]$ separates this pair with probability $k$. Summing as in the finite efficiency comparison gives (1).

## 2. Moving the slopes to the lead interval

Fix $\bar u,\bar v$ and vary $0\le d<\bar v$. Write
$$
            U=\bar u-d,\qquad V=\bar v-d,\qquad Q=q+d .
$$
For this proof alone $Q$ denotes this coefficient. The integrand of $G_d$ on its positive support is
$$
           f(X,t)=(X-Qt)[F(X+Vt)-F(X+Ut)] .
$$
There is a unique positive maximizer $X$ of $G_d$, continuous in $d$. Indeed the same strict marginal log concavity proof as in the finite comparison applies with numerator $\sinh((U-V)t/2)$ in the occupation difference. Also $G_d(X)\le X e^{-X}/V$ uniformly on compact $d$ intervals. For $d>0$ both partial derivatives in $X,d$ follow by differentiating under the integral since the boundary term vanishes. They are continuous. The derivative of the maximum with respect to $d$ is its partial derivative at this $X$, by comparing values at the two nearby maximizers and using their continuity.

Normalize $f$ to a probability density in $t$ at the maximizing $X$. Write $\mathbb E$ and $\operatorname{Cov}$ for expectation and covariance with respect to this density. On the open support put
$$
   A=\partial_X\log f=\frac1{X-Qt}-L(t),\qquad
   L(t)=\frac12\left[\tanh\frac{X+Vt}{2}+
                             \tanh\frac{X+Ut}{2}\right].
$$
Then $\mathbb E A=0$ and $\partial_d\log f=-t A$. In particular $X\ge1$ since $L(t)\le1$ and $1/(X-Qt)\ge1/X$. We obtain
$$
   \frac{d}{dd}\log\max_X G_d(X)
        =-\operatorname{Cov}(t,A)
        \le\operatorname{Cov}(t,L(t))
        \le\frac{\operatorname{sd}(t)}{e^X+1}.                  \tag{3}
$$
Indeed $1/(X-Qt)$ increases in $t$ and is integrable against $f$. For the last inequality apply Cauchy–Schwarz and bound the standard deviation of $L$ by half its range, using $\tanh(X/2)\le L\le1$.

If $Q\ge U/5$, then $\operatorname{sd}(t)\le X/(2Q)$ by the support. So (3) is at most $1/(2eQ)<1/U$ by $X e^{-X}\le 1/e$.

If $Q<U/5$, then $\bar v\ge\bar u/2$ by $h\ge1$, so
$$
                V\ge(U-d)/2>2U/5 .
$$
In this case use the variance estimate
$$
          \operatorname{sd}(t)\le
               (1+e^{-X})\sqrt{U^{-2}+V^{-2}}.                  \tag{4}
$$
Then (3) is bounded by
$$
           e^{-X}\sqrt{U^{-2}+V^{-2}}
                \le\frac{\sqrt{29}}{2e U}<\frac1U .
$$
This proves that $(\bar u-d)\max_X G_d(X)$ decreases, giving (2) by continuity at zero.

## 3. The variance estimate

The integrand $f$ equals
$$
 \frac{e^{-X}(X-Qt)_+(e^{-Vt}-e^{-Ut})}
      {(1+e^{-X-Vt})(1+e^{-X-Ut})}.
$$
Consider first the probability density proportional to the numerator alone. It is the law of $t=r+s$ for independent exponential variables of rates $V,U$ after weighting their joint density by $(X-Q(r+s))_+$ and renormalizing. This follows by convolution. We claim that under this new law
$$
                  \operatorname{Var}(r+s)\le V^{-2}+U^{-2}.
$$

First the $r$ marginal is proportional to $e^{-Vr}$ times a nonincreasing function. Therefore $\Pr(r>x+y)\le e^{-Vy}\Pr(r>x)$ for $x,y\ge0$. Integrating over the positive quadrant gives $\mathbb E r^2/2\le\mathbb E r/V$. Subtracting the squared mean yields $\operatorname{Var}(r)\le V^{-2}$. The same argument bounds $\operatorname{Var}(s)\le U^{-2}$.

Also the conditional mean of $s$ is nonincreasing in $r$. Indeed for $r_2>r_1$ in the marginal support, the ratio of the conditional densities at $r_2$ and $r_1$ is proportional on the latter support to
$$
               \frac{(X-Q(r_2+s))_+}{X-Q(r_1+s)} ,
$$
nonincreasing in $s$. Thus the mean cannot increase, by the nonpositive covariance of $s$ with this ratio. It follows that $\operatorname{Cov}(r,s)\le0$ by conditioning, which proves the claim.

Finally the density proportional to the full integrand is at most $(1+e^{-X})^2$ times the probability density just analyzed, by the bounds on its denominator. Compute the mean squared deviation about the mean for the numerator density and use the minimizing property of the actual mean. This proves (4).

## 4. The full deficit interval

For $q=0$ the direct window runs to infinity and $A_0(X)=\Delta X\log(1+e^{-X})$. More generally, the maximizing direct bias $X(q)$ is unique and continuous on $q\ge0$ by the same marginal argument and exponential bound used for $G_d$. Its power and heat are continuous, including at zero by domination. Let $\delta(0)$ denote the relative Carnot deficit of that unrestricted direct maximizer. Then $0<\delta(0)<1$ by its positive particle and entropy currents.

For $0<\delta<\delta(0)$ use continuity and $\delta(q)\to0$ at infinity to choose a positive $q$ attaining that deficit. The efficiency argument of the finite comparison gives $P\le C D(\delta)$ by (1). For $\delta\ge\delta(0)$ the direct optimum is already the unrestricted one. Apply (1) at $q=0$.



## 5. Arbitrary temperature ratios at smaller deficits

A different price extends (1) to **all $h>0$ whenever $q\ge(h+1)/5$**. Thus for these ratios the conclusion $P\le C D(\delta)$ holds on $0<\delta\le\delta((h+1)/5)$ by the finite comparison argument. Here is the modification.

Retain the same $u,v,\bar u,\bar v,H,d,\rho$ as in Section 1. Use the clipped price $p_i=p(\bar u_i)$ with
$$
         p(x)=\frac{x(1+q/h)(1+q/(h+1))}{1+qx/H}.
$$
This function is strictly increasing, with $p(h)=q+h$ and $p(h+1)=q+h+1$. The entropy argument is unchanged. Now set $k=p(\bar u)-p(\bar v)$ and keep $\rho=(u-v)/(\bar u-\bar v)$ on pairs with positive $k$. Then
$$
       \frac{\bar u p(\bar v)-\bar v p(\bar u)}{k}
                              =q'=\frac{q\bar u\bar v}{H}.
$$
Thus in the same displacement $t$ the priced logit difference becomes $k[X-(q'+d)t]$. Section 1 gives the same bound by $\bar v(\bar u-d)G_d(X)/(H g)$ per unit of price difference, using $q'$ throughout $G_d$. Since $q'\ge\bar u/5$, the first case in Section 2 proves (2) without a restriction on $h$.

It remains to compare the interior pair with the leads. Write $u,v$ now for the clipped values in $[h,h+1]$. The bound after Section 2 uses the maximum over $X$ of
$$
                 \frac{u v}{H g}\int_0^\infty(X-q't)_+
                               [F(X+vt)-F(X+ut)]\,dt .
$$

Expand the occupation difference by integrating $w(X+z)$ for $vt\le z\le ut$. Substitute $z=r+s,\ t=r/v+s/u$. This gives exactly
$$
      \frac{u-v}{H g}\int_{r,s\ge0}
               \left(X-\frac{qu}{H} r-\frac{qv}{H} s\right)_+
                                    w(X+r+s)\,dr\,ds .
$$
For the direct pair $(u,v)=(h+1,h)$ this equals $A_q(X)$. For any interior pair substitute $r=(h+1)r'/u$. The weight $w$ can only decrease, the coefficient of $r'$ is now the direct one and the coefficient of $s$ is at least the direct one. Finally
$$
                 (u-v)\frac{h+1}{u}\le1
$$
because $v\ge h,\ u\le h+1$. This proves the same direct upper bound per unit price difference. Threshold the new prices uniformly between their two lead values to conclude (1).

This is an AI-assisted mathematical derivation for independent review.
