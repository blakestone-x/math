# The entire efficiency frontier at peak power for Bose occupations

Use the one-channel [Bose problem](bose-power.md), with hot temperature and common Landauer prefactor one. The transmission is measurable, bounded between zero and one, and has a finite lower support edge. Both chemical potentials vary freely and independently **strictly below** that edge. Fix $r\in(0,1)$ and set $s=1-r,\ q=\sqrt r$.

**Proposed theorem.** Let $P$ be the power of a device at its global maximum over the chemical potentials. Every power
$$
                    0<P<P_d=s^2\log^2 2
$$
has a sharp efficiency supremum specified by the one-dimensional interval construction below. The supremum is continuous and strictly decreasing in $P$, strictly below $1-q$, and is never attained on this open range. At each exact power, two disjoint full-transmission intervals approach it. The same answer holds if arbitrary interior positive-power stationary settings are admitted as competitors.

At $P_d$ itself the perfect step attains the endpoint, uniquely up to translation and null sets. No greater power is possible. At the other end the asymptotic expansion in [the small-power result](bose-power.md) applies. In particular the linear initial efficiency loss there extends to a frontier controlled by the same mechanism at every power. The main interval operates with a bound on the cold potential. A second interval of arbitrarily small width enforces this bound in the free optimization.

## 1. A family of supporting costs

Use the notation of the small-power proof. At positive voltage $V=sw$ write
$$
   x=E-\mu_H=w(1+u),\, y=(x-V)/r=w(1+u/r),\,
   \phi=F(x)-F(y),\, F(x)=1/(e^x-1),\, g=-F'.
$$
The domain is $u>-r$. Put
$$
           A=sw^2\phi,\qquad H=Vg(x)/\phi,\qquad M=sQ-P
$$
where $Q$ is the hot heat. With $f$ the transmission in $u$ coordinates, hot stationarity means
$$
        \int A(H-1) f\,du=0,\qquad P=\int A f\,du,\qquad
                     M=\int u A f\,du.                          \tag{1}
$$
Use continuous values for products at $u=0$. As in Section 1 of the small-power result, (1) implies $M/P\ge q$ and approaching equality requires $w\to0$. In fact equality is impossible by the strict hot inequality there.

For each $b>q$ consider the scalar minimization
$$
    \mathcal J_b(\beta)=\max_{w>0} J_b(w,\beta),\qquad
    J_b(w,\beta)=\int_{0}^{\infty} A[b-u-\beta(H-1)]_+\,du,
                     \qquad \beta\ge0 .                          \tag{2}
$$
This uses a positive support slope $b$ in the $(P,M)$ plane. For $-r<u<0$ the untruncated product is negative by signs. Thus
$$
           bP-M\le\inf_{\beta\ge0}\mathcal J_b(\beta)
$$
for every hot-stationary transmission. We shall show the minimizer $\beta_b$ and maximizing voltage $w_b$ there are unique, and the interval
$$
          I_b=\{u>0:b-u-\beta_b(H-1)>0\}
$$
at $w_b$ satisfies (1). Denote its moments by $P_b,M_b$. The sharp envelope at $P_b$ is
$$
                      \eta_{\rm sup}(P_b)=\frac{s}{1+M_b/P_b}.     \tag{3}
$$
As $b$ increases from $q$ to infinity the powers $P_b$ cover the entire open range in the theorem.

## 2. Strict concavity in logarithmic coordinates

For $u>0$ the product $A$ is positive, and
$$
  H=\frac{sw}{2}\left[\coth(twu/2)+\coth(w(1+u)/2)\right],
       \qquad t=s/r,\qquad
               A=s^2 w^3\,g(x)/H .
$$
In the two coordinates
$$
                 T=\log w,\qquad \xi=\log(1+u)>0
$$
the function $H$ is strictly log-convex. Indeed $z\mapsto\log\coth(e^z)$ is strictly decreasing and strictly convex by its derivative $-2e^z/\sinh(2e^z)$. Its argument for the first term is $T+\log(e^\xi-1)$ plus a constant, concave and strictly so in $\xi$. Thus the first summand of $H$ has strictly convex logarithm, also along constant $\xi$ by dependence on $T$. The second has convex logarithm since the corresponding argument is affine. The sum retains strict log-convexity by Hölder. Also $z\mapsto\log g(e^z)$ is concave by the decreasing derivative $-e^z\coth(e^z/2)$.

Consequently $A e^\xi$ is strictly log-concave jointly. The bracket in (2) before truncation is concave. Its positive region is convex and the positive part is log-concave, interpreting zero values off the positive region. Thus the integrand including the Jacobian $e^\xi$ is strictly log-concave between any two distinct points with positive values.

Integration in $\xi$ preserves strict log-concavity here. To see this directly, take two different $T$ with positive integrals $J_i$ and let $\xi_i(v)$, $0<v<1$, be the quantile functions for the corresponding normalized positive densities. Each is smooth with positive derivative on this open range because the positive section is an interval. The unnormalized integrand at $\xi_i(v)$ equals $J_i/\xi_i'(v)$. At the interpolated $T$ with weights $1-\theta,\theta$ in $(0,1)$, integrate along the interpolated coordinate $(1-\theta)\xi_1+\theta\xi_2$. Its derivative is at least $(\xi_1')^{1-\theta}(\xi_2')^\theta$ by the weighted arithmetic-geometric mean inequality. Strict log-concavity therefore gives an integral strictly greater than $J_1^{1-\theta}J_2^\theta$.

For each $\beta\ge0$ there is a positive value of $J_b$ by taking $w$ small and $u$ near $q$, where $H$ tends to one at $u=q$. The integral tends to zero for $w\to0$ or $w\to\infty$, uniformly on compact parameter ranges, since
$$
     J_b\le (b+\beta)\int_0^\infty A\,du
              =(b+\beta)S(w),\qquad S(w)=-s^2w\log(1-e^{-w}).
$$
The equality uses direct integration. Thus (2) has a unique maximizing voltage and it varies continuously in $b,\beta$ by compactness and continuity. The latter follows locally by the bounded positive support $u<b+\beta$ and boundedness of $A,AH$ up to $u=0$ for positive $w$.

## 3. Selecting the multiplier

The function $\mathcal J_b$ is convex in $\beta$ by (2). It diverges as $\beta\to\infty$ since at some fixed small $w$ we have $H<1$ on a compact interval of positive length in $u>q$. Its derivative, one-sided at zero, is
$$
       -\int_{\{b-u-\beta(H-1)>0,\ u>0\}} A(H-1)\,du
$$
evaluated at the maximizing voltage. Indeed the section has only finitely many boundary points since $H$ is strictly convex in $u>0$. Differentiate under the integral by domination and use continuity of the maximizing voltage, bounding the difference quotient above and below by those at its new and old values.

At $\beta=0$ the derivative is strictly negative. In fact differentiating $A$ at fixed $u$ gives
$$
          \partial_T A=A(1-H)+\partial_u[(r+u)A].
$$
At the maximizing voltage $\partial_T J_b=0$, so integration by parts on $(0,b)$ gives
$$
                  \int_0^b (b-u)AH\,du=(b+r)\int_0^b A\,du .
$$
This implies $\int_0^b AH>\int_0^b A$. Thus any minimizer is strictly positive. Its bracket is positive on a nonempty bounded interval with two distinct positive endpoints by strict convexity of $H$ and its divergence at zero. By the zero derivative this interval satisfies (1), so it attains the upper bound on $bP-M$ for the relaxed problem.

The multiplier is unique. If there were two, take their midpoint, also a minimizer, and its maximizing voltage. The bracket at the lower endpoint of this midpoint interval vanishes with $H>1$ since $H$ decreases strictly in $u$ and has average one against $A$. The two endpoint multipliers therefore give opposite bracket signs there and on an open subinterval. The positive-part convexity inequality is strict after integration at this voltage, contradicting equality of the three minimum values. Continuity of the multiplier in $b$ follows from uniqueness and the locally uniform coercivity shown above. Both interval endpoints then vary continuously by strict concavity in $u$ and the nonempty positive section.

We have established
$$
                  bP-M\le bP_b-M_b>0,                           \tag{4}
$$
with the second inequality stating positivity of the common bound. Equality in the first requires the same voltage and precisely this interval up to null sets. As $b\downarrow q$ we get $M_b/P_b\to q$, hence $w_b\to0$ and $P_b\to0$ by $P_b\le S(w_b)$.

For large $b$, use the step $u>0$ at $w_d=\log 2$ as competitor. It gives peak power $P_d=S(w_d)$ since $S$ has its unique maximum there. Indeed the sign of $S'$ is the sign of $p\log p-(1-p)\log(1-p)$ at $p=e^{-w}$, negative for $0<p<1/2$ by strict convexity and zero endpoint values, and positive for $1/2<p<1$ by reflection. The step maximum is interior in the controls and therefore stationary. Denote its moment by $M_d$. Then $P_b\le P_d$ and $b(P_d-P_b)\le M_d-M_b\le M_d$, giving $P_b\to P_d$.

Comparison of (4) at any two supporting slopes implies that $P_b$ is nondecreasing in $b$. Equal powers would give equal moments and hence equal optimizing voltages and intervals by the equality condition. The two zero bracket equations at distinct endpoints determine $\beta,b$ uniquely since $H$ decreases strictly there. Thus $P_b$ is strictly increasing. For $P>P_b$, (4) gives $M/P>M_b/P_b$ because $bP_b-M_b>0$. This proves strict decrease of the candidate efficiency, and continuity follows from the parameterization. At $P_d$ equality in the step upper bound forces exactly the step and $w=w_d$. Also the interval moments converge to the step moments as $P_b\to P_d$. Indeed $w_b\to w_d$ and the interval endpoints must tend to zero and infinity by the vanishing omitted positive power. Apply dominated convergence by exponential tails.

## 4. Free optimization of a single Bose interval

For later use, take any interval $[0,h]$ with $h>0$. Write $B=-\mu_C>0$ and $V=\mu_C-\mu_H>0$, so $x=E+B+V,\ y=(E+B)/r$. Put
$$
        G_H=\int_0^h g(x)\,dE,\qquad
        G_C=\int_0^h g(y)\,dE/r,\qquad I=\int_0^h\phi\,dE .
$$
At fixed $B$, the function $P=VI$ has a unique maximum in $V>0$ and no other stationary point there. Indeed it increases initially and becomes negative at large $V$. At a stationary point $I=V G_H>0$. Writing $f=F(B+V),\ l=F(B+V+h)$, we have
$$
        \partial_{VV}P=G_H[V(1+f+l)-2]<0.
$$
Here $\int(-g'(x))\,dE/G_H=1+f+l$ follows from $g=F(1+F)$. Also $I<\int F(x)\,dE\le G_H/(1+l)$ and $f<1/V$. These give the strict sign. Hence the maximizing voltage at fixed $B$ is unique and smooth in $B$.

**Interval identity.** The joint maximum is the unique positive stationary point in $(B,V)$ and satisfies
$$
                          G_H=G_C=1.                              \tag{5}
$$
To prove this, at a joint stationary point $G_H=G_C=G$ by (1) and cold stationarity. Conversely, for any $G>0$ and any length $d>0$ define $X_d(G)>0$ uniquely by $F(X)-F(X+d)=G$. It decreases strictly from infinity to zero. Put
$$
 \begin{aligned}
 c_d&=\coth(d/2),\qquad
 W_d(G)=(1+G^2+2c_d G)^{-1/2},\\
 J_d(G)&=\int_0^G W_d(z)\,dz.
 \end{aligned}
$$
The identity
$$
       1+F(X)+F(X+d)=1/W_d(G)
$$
follows by squaring and using $F(X)+F(X+d)+2F(X)F(X+d)=c_d G$. Therefore
$$
        X_d'(G)=-W_d(G)/G,\qquad
        X_d(G)=J_d(1/G),\qquad
        \int_0^d F(X_d(G)+E)\,dE=J_d(G).
$$
For the second identity use $W_d(1/G)=G W_d(G)$ and integrate from infinity. For the third, differentiate the integral in $G$ and use vanishing at zero.

Now $B+V=X_h(G),\ B=r X_{h/r}(G)$, so $V=I/G$ requires
$$
            R_h(G)-r R_{h/r}(G)=0,\qquad
           R_d(G)=J_d(1/G)-J_d(G)/G .
$$
At $G>1$ the quantities $R_d(G)$ are negative. Indeed
$$
 -R_d(G)=\int_0^1\left[
      \frac1{\sqrt{1+2c_d G u+G^2u^2}}-
      \frac1{\sqrt{G^2+2c_d G u+u^2}}
      \right]du>0 .
$$
Moreover $-c_d R_d(G)$ increases strictly with $c_d$. Substitute $v=c_d u$. The upper limit increases and the integrand increases on the retained domain since the difference of inverse square roots decreases strictly with $(v/c_d)^2$ at fixed $v$. As $c_h>c_{h/r}>r c_h$ by strict increase of $a\coth a$, we obtain $-R_h(G)>-rR_{h/r}(G)$. This excludes $G>1$, and $R_d(1/G)=-G R_d(G)$ excludes $G<1$.

The maximizing profile in $B$ tends to zero at both ends. At infinity use exponential decay. At $B\downarrow0$ the integrated cold occupation diverges, so any positive-power setting must have $V\to0$ and $P\le V\int_0^h F(E+V)\,dE\to0$. Thus an interior maximum exists and the preceding uniqueness proves (5). The smooth profile is strictly increasing before the maximizing $B$ and strictly decreasing afterwards, since nowhere else can its derivative vanish.

## 5. The cold derivative cannot vanish

Take the optimizing interval of (2), translate it to $[0,h]$ and use the controls $B,V$ of Section 4. These are positive and vary continuously with $b$, as does the physical width $h=w_b |I_b|$. Put $I_H=V^2G_H-P$. At this setting the gradient of
$$
                   bP-M-\beta_b I_H
$$
vanishes in both control directions, with the interval fixed in energy. Indeed in $u$ coordinates this quantity integrates the untruncated bracket times $A$ between the interval endpoints. Both moving-endpoint terms vanish because the bracket is zero there. The only remaining variation is through $w$, and its integral vanishes by maximization in (2).

Suppose cold stationarity also holds, so $G_H=G_C=G$ and $I=VG$. The endpoint values of $\phi$ agree at some $\phi_0>0$. Write $\bar x_H,\bar x_C$ for the means of $x$ against the hot and cold densities $g(x)/G$ and $g(y)/(rG)$ respectively. Define
$$
        D=g(B+V)-g(B+V+h),\qquad
        \bar A_H=D/G=\frac{\int g(x)\coth(x/2)\,dE}{G}.
$$
The integrals in this section are over the interval, and $\bar A_H$ is a mean logarithmic derivative unrelated to the kernel $A$ of Section 1.

Differentiate in $B$ at fixed $V$ and then in $\log V$ at fixed $B$. At the assumed joint stationarity one obtains
$$
 \begin{aligned}
       \partial_B M&=h V\phi_0/w,&
             \partial_B I_H&=-V^2D,\\
       \partial_{\log V} M&=-P(\bar x_H-V)/w,&
             \partial_{\log V}I_H&=P(2-V\bar A_H).
 \end{aligned}
$$
The first is the difference of endpoint values of $uV\phi$ under translation. For the third use $M=\int uV\phi\,dE$, $\partial_{\log V}u=-(u+r)$ and $\partial_{\log V}\phi=-Vg(x)$. The zero gradient above therefore implies
$$
      \beta_b=\frac{h\phi_0}{w V D},\qquad
           w\beta_b(2-V\bar A_H)=\bar x_H-V.
$$
But integration by parts of $(x-V)\partial_E\phi$ gives
$$
                \frac{h\phi_0}{G}=V+\bar x_C-\bar x_H .
$$
Combining these three equations gives $2h\phi_0=V D\bar x_C$.

This equality is impossible. Indeed $\bar x_C<\bar x_H$ since $g(y)/g(x)$ decreases strictly with energy. Its log derivative is $\coth(x/2)-\coth(y/2)/r<0$ by $y<x/r$ and strict increase of $a\coth a$. A decreasing likelihood ratio strictly lowers the mean, as follows by symmetrizing the covariance with the increasing function $x$. Also $\bar A_H>2/\bar x_H$ by $\coth(x/2)>2/x$ and Jensen. Since $\bar x_H>V$,
$$
     \frac{h\phi_0}{VG}=1-\frac{\bar x_H-\bar x_C}{V}
             <\frac{\bar x_C}{\bar x_H}
             <\frac{\bar A_H\bar x_C}{2},
$$
a contradiction.

By hot stationarity $\partial_V P=0$ at fixed $B$, and we just proved $\partial_B P$ cannot vanish there. Its sign is constant as $b$ varies by continuity. The sign is negative at the intervals constructed in Sections 2–4 of [the small-power proof](bose-power.md). To check that these are included in the present parameterization, take their supporting slope $b_d$ and multiplier $\beta_d$. Their negative support value implies $b_d>M_d/P_d\ge q$. Their equations (4)–(5) give a positive integral in (2) stationary in voltage, with interval endpoints at the bracket zeros. Strict log-concavity from Section 2 forces the maximum in voltage there. Their hot balance then gives the minimizing multiplier by Section 3. Hence the sign is negative throughout.

Consequently the chosen $B$ lies strictly above the unconstrained maximizing value in Section 4. For this interval it is the unique power optimum under the constraint that the cold potential lie at or below its chosen value. Also equality in (4) cannot occur at a stationary point in both controls.

## 6. Exact peak power with a second interval

Fix any $P=P_b$ in the open range. As in Section 5 of [the small-power proof](bose-power.md), for the interval $[0,h]$ at cold distance $B$, add a full interval $[-B,-B+\xi]$. Its width $\xi>0$ tends to zero and its lower edge requires the optimized cold distance to exceed $B$. The estimates in that argument apply uniformly on a small closed neighborhood of the selected $b$.

For clarity, the main-interval parameters are continuous on this compact neighborhood and $B$ stays strictly positive. The new peak power exceeds the constrained optimum minus $o(1)$ by testing a cold distance larger by $\sqrt{\xi}$ at the same voltage. The added interval earns at most $(1-q)^2\xi$ at any setting by the Bose scalar bound. Maximizing settings therefore stay bounded with voltage bounded away from zero. The cold integral on the added interval diverges at the open lower boundary for fixed $\xi>0$, so maxima exist in the interior and peak power is continuous in $b$. As $\xi\to0$ the constrained optimum of the main interval is unique, giving convergence of maximizing controls. The added heat vanishes as well, since the absolute added power tends to zero in integral and $x/V$ stays bounded on the added interval.

By strict increase of $P_b$, nearby supporting slopes on either side bracket the target power. Continuity gives perturbed spectra of exactly this peak power with slopes tending to $b$ as $\xi\to0$. The limiting efficiency is (3), proving the assertion for the full power range.
