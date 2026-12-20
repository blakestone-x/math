# Two passive poles suffice to force the full thermal response

Use the [periodic source test](source_obstruction.md) with chemical phase covariance, exact static Fermi occupation at $(0,1)$ and the instantaneous local currents. Fix any ordinary drive frequency $q>0$. Write $a=q/2$ and
$$
    w(y)=\frac{F(y-a)-F(y+a)}q,\qquad
    C_1(y)=m w(y)+b r(y)
$$
for the harmonic of the incident covariance from frequency $y-a$ to $y+a$. The potential and temperature amplitudes $m,b$ are arbitrary complex numbers. Assume $\int(1+|y|)|r(y)|\,dy<\infty$, and the flux differentiation and mean energy assumptions of that test.

**Proposed bounded-order theorem.** It suffices to require nonnegative quadratic Clausius coefficient for each of the following scalar filters, with every real center $R$ and every $\gamma>0$,
$$
    L_R(E)=\frac{E-R-i\gamma}{E-R+i\gamma},
    \qquad S_1=L_R,\qquad S_2=L_{R-a} L_{R+a} .
$$
Then
$$
                   r(y)=y w(y)\quad\text{a.e.}                   \tag{1}
$$
The same conclusion holds if the widths just approach zero along a sequence. If $r$ is real, or if $r$ has finite absolute moments of all orders, $S_1$ alone suffices. In all cases the full profile follows. Conversely (1) passes the quadratic tests for every scalar inner filter.

Thus the chemical-phase version of [source rigidity](source_rigidity.md) and its low-frequency continuation require no filters of growing order. This argument uses exact sign tests, freely adjustable centers and arbitrarily small widths. No claim about finite sampling or measurement precision follows.

## 1. A matrix inequality from the sign tests

For $n=1,2$ put $d=n a$. Taking the ratio of filter values at $y+a$ and $y-a$ cancels the middle factor when $n=2$. In both cases
$$
   \frac{1-S_n(y+a)\overline{S_n(y-a)}}{\gamma}
           =K_{d,\gamma}(R-y),\qquad
   K_{d,\gamma}(x)=\frac{-4i d}{x^2-(d+i\gamma)^2}.
$$
Write $K=K_{d,\gamma}$ and $P=\Re K\ge0$. Here $K$ belongs to $L^1$ at every fixed positive width. In the transform convention $\hat f(\xi)=\int e^{-i\xi x} f(x)\,dx$, integration at the upper or lower pole gives
$$
    \widehat K(\xi)=\frac{4\pi d}{d+i\gamma}
                    e^{(id-\gamma)|\xi|}.                       \tag{2}
$$
In particular $|\int K|\le4\pi$.

Set $k=r-yw$ and use convolution in $R$. The quadratic test is
$$
        \Re\int K(R-y)(\bar m+y\bar b)(m w(y)+b r(y))\,dy\ge0 .
$$
Taking diagonal and mixed coefficients of the Hermitian form yields
$$
 \begin{split}
    A&=P*w\ge0,\qquad C=\Re[K*(yr)]\ge0,\\
    |K*k+2P*(yw)|&\le2\sqrt{AC}.
 \end{split}                                                     \tag{3}
$$
The important feature of $C$ is positivity. Fubini at each fixed width gives
$$
        \int C=\Re\left[(\textstyle\int K)(\textstyle\int yr)\right]
                         \le4\pi\int|yr| .
$$
This estimate is uniform although $\int|K|$ need not be. Moreover $|P*(yw)|^2\le A [P*(y^2w)]$ and the last convolution has integral at most $4\pi\int y^2 w$. For any smooth compactly supported test function $\phi$, Cauchy–Schwarz now gives
$$
 \left|\int\phi(K*k)\right|\le
    C_0\left(\int|\phi|^2 A\right)^{1/2},                          \tag{4}
$$
with $C_0=2\sqrt{4\pi}\big[(\int|yr|)^{1/2}+(\int y^2 w)^{1/2}\big]$ independent of the width.

## 2. Exponential decay of the limiting transforms

Let $\gamma$ decrease to zero. By (2) and Fourier inversion against test functions,
$$
   A\ \longrightarrow\ A_d=2\pi[w(R-d)+w(R+d)],
   \qquad K*k\ \longrightarrow\ D_d,\qquad
       \widehat D_d(\xi)=4\pi e^{id|\xi|}\hat k(\xi).
$$
These are initially tempered distribution limits. Indeed the Fourier multipliers are uniformly bounded and converge pointwise. For $P$ the limiting multiplier is $4\pi\cos(d\xi)$ by evenness of $K$.

Passing to the limit in (4), the distribution $D_d$ defines a bounded functional on $L^2(A_d\,dR)$ by density. The Riesz representation therefore gives $D_d=f_d A_d$ with $\int|f_d|^2 A_d\le C_0^2$. Now $w$ has exponential tails at rate one. Thus
$$
     \int e^{\sigma|R|}|D_d(R)|\,dR
             \le C_0\left(\int e^{2\sigma|R|}A_d(R)\,dR\right)^{1/2}
             <\infty\qquad(0<\sigma<1/2).
$$
In particular $Z_d=\widehat D_d$ is analytic in the strip $|\Im \xi|<1/2$, with the stated transform identity pointwise on the real axis by continuity.

## 3. Incompatible analytic continuations

For positive real $\xi$, $Z_{2a}(\xi)=e^{ia\xi} Z_a(\xi)$. For negative real $\xi$ the same equation holds with the exponent negated. Each identity continues analytically to the whole strip. Subtracting gives $\sin(a\xi)Z_a(\xi)=0$, hence $Z_a\equiv0$. By Fourier uniqueness $k=0$ almost everywhere. Conversely (1) makes the integrand of the real sign test $P(R-y)|m+yb|^2 w(y)\ge0$, with the same argument using $\Re(1-U_q)$ for arbitrary scalar inner filters.

Two useful cases require only one pole.

* If $r$ is real, then $k$ is real. The analytic function $Z_a^\#(\xi)=\overline{Z_a(-\bar\xi)}$ equals $4\pi e^{-ia|\xi|}\hat k(\xi)$ for real $\xi$. Thus $Z_a=e^{2ia|\xi|}Z_a^\#$ on the real axis and the same continuation argument applies.
* If $r$ has finite absolute moments of all orders, $\hat k$ is smooth on the real line. The restrictions of $e^{-ia\xi}Z_a$ on the positive side and $e^{ia\xi}Z_a$ on the negative side then have the same derivatives of every order at zero. Their Taylor series coincide and again $Z_a=0$.

The required harmonic response is consequently that of the thermal clock. With the causal boundary continuity conditions in [the interval argument](source_rigidity.md), these tests on any open interval of drive frequencies force the entire coupled linearized response in the open right half-plane. The [growing mode](thermal_clock.md) and [passive storage obstruction](passive.md) follow under their stated coupling and storage assumptions.
