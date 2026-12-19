# A single simple pole with and without balanced probes

**Proposed computer-assisted theorem.** With hot and cold temperatures $2$ and $1$, one mode in each lead, and rational scattering with one simple matrix pole of arbitrary center, linewidth and constant background, the maximum gross elastic power lies strictly between
$$
                        0.21799281600\quad\text{and}\quad0.21799281601 .
$$
This holds both without a heat constraint and at the [reference heat cap](../2026-12-19-two-poles/paper.md) $Q_*=1.520925068455\ldots$. A reciprocal switch with one simple matrix pole, determinant degree two and two balanced Fermi probes delivers **over 12.67% more power** at that cap. A second switch delivers **over 12.59% more power while using less heat than every maximizing elastic one-pole design**.

The comparison fixes the external modes and maximum matrix pole order one. It allows the probes extra internal ports and uses two determinant factors where the direct elastic extremizer needs one. The unrestricted direct optimum $P_*=0.316346711370\ldots$ lies well above both examples. The [general-background question](../2026-12-19-two-poles/paper.md) of beating this larger value with a single simple matrix pole and probes remains open here.

## 1. Direct spectral optimization

Use $k_B=h=1$ and the entire real energy axis. Choose $\mu_H=0,\ \mu_C=v>0$. Negative $v$ gives the same optimization by reflection and particle-hole exchange. Put
$$
 f_i(E)=\frac1{1+\exp((E-\mu_i)/T_i)},\qquad f=f_H-f_C.
$$
For an elastic transmission $0\le\tau\le1$ the power is $P=v\int\tau f$ and incoming heat is $Q=\int E\tau f$. With pole $a-ib$ and $b>0$, every bounded rational scattering amplitude with only this simple pole is affine in
$$
                        z(E)=\frac{E-a-ib}{E-a+ib}.
$$
Thus its squared modulus is a first harmonic
$$
      \tau=m+\rho\Re(cz),\qquad |c|=1,\quad 0\le\rho\le m\le1-\rho,
$$
where the bounds follow since $z$ sweeps the unit circle including its limit at infinity. The proof also covers any such transmission without imposing amplitude realizability.

Write $I=\int zf$. Since $\int f=-v$, fixed $(v,a,b)$ have
$$
 P=v[-vm+\rho\Re(cI)]\le 2\rho\,D,\qquad
                        D=\tfrac12(v|I|-v^2).                       \tag{1}
$$
If $D>0$ the best choice is $m=\rho=1/2$ and $c=\bar I/|I|$. It is attained by the symmetric unitary
$$
       J=\frac12\begin{pmatrix}cz-1&cz+1\\cz+1&cz-1\end{pmatrix}
$$
with through probability $|cz+1|^2/4$. Its eigenvalues are $cz,-1$ in constant orthonormal directions, so it is passive in the upper half-plane with determinant degree one. Nonpositive $D$ cannot give positive power. We maximize (1) without using a heat constraint.

## 2. Cutting off unbounded parameters

The sign of $f$ is the sign of $E-2v$. Its positive part has mass $\log(1+e^{-v})$ by elementary integration. Hence
$$
 P\le v\log(1+e^{-v}),\qquad \int |f|\le v+2\log 2.
$$
For $v\le1/4$ or $v\ge2.5$ the upper bound is strictly below $L=0.21799281600$, using $\log2<0.7$ or the decreasing function $v e^{-v}$. Also
$$
   \int |E-2v|\,|f|=\int(E-2v) f=\pi^2/2+3v^2/2,
$$
by the Fermi difference moments. These follow by representing $f_i$ as the survival function of $\mu_i+T_i Z$ with standard logistic variable $Z$ of variance $\pi^2/3$, as in [the narrow-line estimate](narrow.md).

Put $R^2=(2v-a)^2+b^2$. The identity
$$
 |z(E)-z(2v)|=\frac{2b|E-2v|}{R\sqrt{(E-a)^2+b^2}}
                \le\frac{2|E-2v|}{R}
$$
gives $|I|\le v+2(\pi^2/2+3v^2/2)/R$. A necessary condition for $D\ge L$ is therefore
$$
                        LR\le v(\pi^2/2+3v^2/2).                    \tag{2}
$$
The right side is less than $170L$ on our bias range. It suffices to consider $|a|\le175,\ 0\le b\le175$, extending to $b=0$ by continuity. There $I=-v$ by dominated convergence.

## 3. Evaluating $I$ and bounding curvature

Let $\psi$ be the logarithmic derivative of the gamma function and set
$$
  w_i=\tfrac12+\frac{b+i(a-\mu_i)}{2\pi T_i},\qquad
  H=\log 2+\psi(w_H)-\psi(w_C).
$$
Here the imaginary unit in a formula is distinguished from a terminal subscript. Then
$$
                         I=-v-2ib H .                              \tag{3}
$$
Indeed $H=\int f(E)/(E-a+ib)\,dE$. To see this, insert the Laplace integral for the rational factor and use the logistic transform [computed separately](kurtosis.md). For $t>0$, integration by parts gives
$$
        it\int e^{itE} f(E)\,dE
             =\sum_{j=H,C}\sigma_j e^{it\mu_j}
                               \frac{\pi T_jt}{\sinh(\pi T_j t)}
$$
with signs $+,-$. Hence the claimed Cauchy integral equals
$$
        -\sum_j \sigma_j\int_{0}^\infty
        \frac{2\pi T_j e^{-2\pi T_j w_j t}}{1-e^{-2\pi T_j t}}\,dt
$$
with a common lower cutoff sent to zero. The initial transform exchange is absolutely convergent for $b>0$ and the difference is bounded at $t=0$. Changing to $s=2\pi T_jt$ leaves the cutoff correction $\log(T_H/T_C)$ from $1/s$. With common lower endpoint the remaining difference is $\psi(w_H)-\psi(w_C)$, by the geometric series or the defining digamma difference. This proves (3), including its continuous limit.

On a box, let $M_v,M_a,M_b$ bound the absolute unmixed second derivatives of $vI$ plus those of $v^2$. Pointwise sufficient bounds, to be maximized coordinatewise, are
$$
 \begin{aligned}
 M_v&=4+v/2,\\
 M_a&=v\min\{3/4,\ 4(v+2\log 2)/b^2\},\\
 M_b&=v\min\{5+1.1 b,\ 2(v+2\log2)/b^2\}.
 \end{aligned}                                                     \tag{4}
$$
For $v$ use $|I_v|\le1$ and $|I_{vv}|\le1/2$ by the cold Fermi derivative and its total variation. Differentiating twice with respect to $a$ can be transferred onto $f$ by integration by parts, giving $|I_{aa}|\le1/4+1/2$. Directly differentiating $z$ twice in $a$ or $b$ gives bounds $4/b^2,2/b^2$, respectively. Finally from $\psi'(w)=\sum_{k\ge0}(w+k)^{-2}$ and $\Re w\ge1/2$,
$$
 |\partial_b\psi(w_j)|\le\frac{\pi}{4T_j},\qquad
 |\partial_{bb}\psi(w_j)|\le\frac{14\zeta(3)}{(2\pi T_j)^2}.
$$
Thus $|I_{bb}|\le4|H_b|+2b|H_{bb}|\le5+1.1b$. This bound also holds at zero by (3).

## 4. Global interval certificate

For a box with side lengths $s_v,s_a,s_b$, the maximum of $D$ is at most
$$
             \max_{\rm vertices}D+
                (M_v s_v^2+M_a s_a^2+M_b s_b^2)/16 .               \tag{5}
$$
Indeed choose any unit complex multiplier and replace $|I|$ by the corresponding real projection. A scalar function differs from its linear endpoint interpolation by at most the second derivative bound times the squared side length divided by eight. Apply this successively to three coordinates, noting that interpolation is a positive average. Use the factor $1/2$ in (1), then take the supremum over projections. This avoids differentiating the modulus near its zeros.

The [checker](elastic.cpp) discards a box if (2) fails throughout it or (5) is below $L$. Otherwise it accepts only if (5) is below $U=0.21799281601$ and the entire box lies within $0.00005$ in each coordinate of
$$
            (v_0,a_0,b_0)=(0.92668968,3.09491169,2.76090448).       \tag{6}
$$
If neither applies it bisects a coordinate at a shared binary point and requires both children to pass. Subdivision order, the threshold to defer vertex calculation and vertex caching have no bearing on the proof. [The transcript](elastic.txt) records the successful full cover and the enclosure of surviving boxes. Every design of power at least $L$ therefore lies within the specified neighborhood, and $P<U$ globally.

The [interval layer](interval.hpp) uses the arithmetic assumptions and outward guard of Section 6 of [the pressure proof](pressure.md). For the digamma function shift by 12 using $\psi(w+1)=\psi(w)+1/w$. At $W=w+12$ use
$$
           \psi(W)=\log W-\frac1{2W}
                    -\sum_{j=1}^7\frac{B_{2j}}{2j W^{2j}}
                    +\mathcal R .
$$
Section 3 of the same proof bounds the derivative remainder by $|B_{16}|/(\Re W)^{17}$. Integrate horizontally to positive infinity, where $\psi(W)-\log W\to0$ by Stirling's formula, giving $|\mathcal R|\le |B_{16}|/(16\cdot12^{16})<3\cdot10^{-18}$.

Compute the real part of the logarithm from half the log of the squared norm. For a positive real value, extract powers of two exactly and reduce to $1\le x\le2$. Sum the first 18 terms of twice the inverse hyperbolic tangent series at $(x-1)/(x+1)\le1/3$, also for $\log2$. For the argument in the right half-plane use arctangent with a possible complement by $\pi/2$, halving the angle by $t=y/(1+\sqrt{1+y^2})$. The checker confirms $|t|<0.42$ up to binary representation of the threshold. Twice the first 22 terms of the arctangent series suffice. Both truncation errors are below $10^{-17}$ by geometric and alternating bounds. [The rational check](witness.py) verifies these constants and the bias, distance and trigamma estimates. [The pressure check](pressure.py) bounds $\pi$.

## 5. Explicit designs

Use $x=E-2v,\ u=a-2v$, and put $c=(1-ir)/(1+ir)$ for real $r$. Define
$$
 t=\left|\frac{cz+1}{2}\right|^2
   =\frac{(x-u-rb)^2}{(1+r^2)((x-u)^2+b^2)},\qquad
 1-t=\frac{(b+r(x-u))^2}{(1+r^2)((x-u)^2+b^2)} .
$$
The following inputs are exact decimals. The bounds use rational arithmetic after a uniform quadrature estimate.

| Design | $v$ | $u$ | $b$ | $r$ | Power above | Heat below |
|:--|---:|---:|---:|---:|---:|---:|
| Elastic | 0.92668968 | 1.24153233 | 2.76090448 | $-1.70936864$ | 0.21799281600 | 1.493 |
| Switch | 1.09 | 2.41 | 1.98 | $-3$ | 0.2456197 | 1.520019 |
| Cooler switch | 1.11 | 2.41 | 1.93 | $-3.1$ | 0.2454409 | 1.488244 |

The elastic row uses $J$ from Section 1. For either switch use the terminal order $(H,B)\mid(C,A)$ and
$$
 J_s=\frac12\begin{pmatrix}cz+1&cz-1\\cz-1&cz+1\end{pmatrix},
 \qquad S=\begin{pmatrix}0&J_s\\J_s&0\end{pmatrix}.
$$
The two eigenvalues of $J_s$ are $cz,1$. This proves reciprocity, real-axis unitarity, upper half-plane contractivity and $\det S=(cz)^2$. Every entry has at most one simple pole. The probabilities are $t_{HC}=t_{AB}=t$ and $t_{HA}=t_{BC}=1-t$ with the other pairs disconnected. The switch can be formed from a fixed equal splitter and its inverse with a single delayed eigenchannel between them in each traversal.

For each terminal write $f_i=(1+\exp(a_i+b_i x))^{-1}$. The leads have $(a_H,b_H)=(v,1/2)$, $(a_C,b_C)=(v,1)$. Compute
$$
    F_i=\sum_j\int_{\mathbb R}(1,x)^{\mathsf T} t_{ij}(f_i-f_j)\,dx.
$$
The probes satisfy $F_A=F_B=0$, with no heat links. The power and heat are $P=v F_{H,0}$, $Q=F_{H,1}+2P$. Each switch has an exact balanced state unique within distance $10^{-10}$ in maximum norm of the following point in $(a_A,b_A,a_B,b_B)$. The points follow the table order.
$$
\begin{aligned}
 &(1.20968684428740,\ 0.53053897463616,\\
 &\qquad 0.81768582968798,\ 0.84754488767377),\\
 &(1.22830359719218,\ 0.52980883228056,\\
 &\qquad 0.83955658277152,\ 0.85038011472937).
\end{aligned}
$$
The temperatures are strictly between the lead temperatures. No global uniqueness is needed.

## 6. Verification of operating points

[The integer checker](witness.py) adapts the quadrature and contraction argument in Section 4 of [the two-pole paper](../2026-12-19-two-poles/paper.md). We restate the bounds since the linewidths differ. At each displayed center evaluate the trapezoidal rule of spacing $1/8$ including full weights at $-96,96$. Every component of $F_i$ and of the probe residual Jacobian at that center has error below $\epsilon=10^{-12}$.

Indeed for $|\Im x|\le1$ we have $1/4\le |z|\le4$ since $b>1.9$. Each analytically continued probability is bounded by 16 using the product of the corresponding amplitude with its reflected conjugate. On the strip with $s=\Re x$, the lead and probe logits have imaginary part of magnitude at most one, intercept between zero and two, and slope in $[1/2,1]$. Thus $|f_i|,|1-f_i|\le1$, and using the decaying side of each gives
$$
           |f_i-f_j|\le16e^{-|s|/2},\qquad
           |f_i(1-f_i)|\le8 e^{-|s|/2}.
$$
The integral of $(1+|s|)^2 e^{-|s|/2}$ is 52. On either boundary each absolute moment integrand has integral at most $M=3\cdot16\cdot16\cdot52$. In the Poisson summation formula shift the contour by one toward exponential decay at each nonzero frequency $16\pi n$. The infinite trapezoidal error is at most $2M/(e^{16\pi}-1)$. On the real tails use probability at most one and monotonicity of the exponential majorant to bound omitted grid terms by
$$
                   2\cdot3\cdot16(2\cdot97^2+8\cdot97+16)e^{-48}.
$$
The sum of both bounds is below $3\cdot10^{-14}$ using $e^{48}>10^{20}$.

With $S_0=10^{30}$ each rational probability is floored at step $1/S_0$. For real logit $d$ evaluate $e^{-|d|/128}$ by the alternating sum through degree 33. The argument magnitude is at most one. At step $j$ the term incurs at most $j$ grid units of cumulative rounding error by multiplying the preceding magnitude by $|d|/(128j)$ and flooring. The series tail is below one unit since $34!>S_0$. The resulting error of at most 562 units grows to below $10^5$ units by seven squarings with floors on $[0,1]$. Forming the Fermi function and its density uses unit Lipschitz maps and floors. Each probability times a Fermi difference or density costs less than $10^6$ units in error, and the integrated rounding error is below $3\cdot193\cdot96^2\cdot10^6/S_0<10^{-15}$. This proves the allowance.

For the probe residual $F=(F_A,F_B)$ the induced maximum norm of the Jacobian variation across displacement $\delta=10^{-10}$ from the center is at most
$$
  16\delta\int_{\mathbb R}(1+|x|)^3 e^{-|x|/2}\,dx<10000\delta .
$$
Use the same bound for the second logit derivative as for its first, a logit change at most $(1+|x|)\delta$, row probability sums one and both endpoints of each edge. Each hot moment changes by at most $8\cdot52\delta<1000\delta$. For computed residual and Jacobian $\widehat F,\widehat J$ and rational preconditioner $Y$ in the checker, put
$$
 d_*=\|Y\widehat F\|_\infty+\epsilon\|Y\|_\infty,\qquad
 c_*=\|I_4-Y\widehat J\|_\infty+
                       (4\epsilon+10000\delta)\|Y\|_\infty .
$$
The [replay](witness.txt) verifies $c_*<0.01,\ d_*+c_*\delta<\delta$. Thus $y\mapsto y-YF(y)$ contracts the box into itself. The derivative estimate makes $YDF$ invertible, hence $Y$ invertible. The unique fixed point is the required balanced state. The power and heat checks enlarge the hot moments by $\epsilon+1000\delta$ for the switches and $\epsilon$ for the direct example.

## 7. Heat at the elastic maximum

The preceding bounds imply an actual elastic maximum since all designs of power at least $L$ lie in a compact neighborhood away from $b=0$, and (1) attains its positive optimum by a physical two-port. We show every such near-optimal elastic design obeys
$$
                         1.4909<Q<1.495 .
$$
In particular all elastic maximizers satisfy the cap $Q_*$ and consume more heat than the cooler switch. This compares independently optimized power at a common cap. There is no requirement that the heat inputs be identical.

Write a subscript zero for the elastic design of Section 5. Every design with $P\ge L$ has $0.92<v<0.93,\ b>2.7$ and $|I|\ge v+2L/v>1.38$. From (1),
$$
 D-P=(1-2\rho)D+v^2(m-\rho)
               +\frac{v\rho|I|}{2}|c-\bar I/|I||^2 .
$$
Every term is nonnegative and the sum is below $10^{-11}$. Thus $1-2\rho<5\cdot10^{-11}$ and $|c-\bar I/|I||<10^{-5}$ for both the general and reference designs.

Using (6) and $|\partial_a z|\le2/b,\ |\partial_b z|\le1/b$ gives $\sup|z-z_0|<0.000056$. Also $\int |f|\le2.33$ and $\int |f-f_0|=|v-v_0|<0.00005$, so $|I-I_0|<0.000181$. Normalization changes unit directions by at most $2|I-I_0|/1.38<0.000263$. Consequently
$$
 \|\tau-\tau_0\|_\infty
 <10^{-10}+\tfrac12(2\cdot10^{-5}+0.000263+0.000056)<0.00017.
$$
Finally $\int|E||f|\le\pi^2/2+3v^2/2+2v\cdot2.33<11$, while $\int|E||f-f_0|\le2.33|v-v_0|$ by integrating the derivative of the cold occupation with respect to bias. Its absolute first energy moment is bounded by $v+\mathbb E|Z|=v+2\log 2$. These estimates give $|Q-Q_0|<0.002$. Since $1.4929<Q_0<1.493$ by [the checker](witness.py), the claim follows.

The [numerical search](search.md) also explores general backgrounds and a relaxation. Its outputs play no role in these proofs. The designs assume an ideal stationary, noninteracting scatterer with independently equilibrating Fermi probes. Parasitic heat flow, dephasing, fabrication tolerances and external probe-control costs are outside this comparison.
