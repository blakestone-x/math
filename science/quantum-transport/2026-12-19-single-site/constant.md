# Sharp cost of repeating one resonance

Consider a rational inner scatterer whose determinant poles must all coincide. Their common location can be optimized. The degree counts poles with multiplicity. We give leading constants for optimizing an interior point of the direct heat frontier and for approximating a normalized four-port switch. We also separate one location from unrestricted locations under a pure delay budget.

## 1. Statements

**Direct engine.** Use the [direct frontier](../2026-12-19-direct/direct.md) at fixed temperature ratio $0<r<1$ and an interior heat budget $0<q<q_*$. Take one mode per terminal. Require reciprocal probabilities, automatic in two ports. The amplitudes may have arbitrary phases. Allow either an exact heat constraint or a cap. Set $s=1-r$, $c=p'(q)$, let $v=v(c)$ be the optimal bias parameter and put
$$
 B=(s/c-1)v,\qquad H(v,x)=f(v+x)-f(v+x/r),\qquad f(t)=(1+e^t)^{-1}.
$$
The absolute slopes of the score at the two changes are
$$
 \lambda_0=(s-c)v\,\partial_x H(v,0),\qquad
 \lambda_B=c H(v,B).
$$
Both are positive. Write $\ell_d$ for the infimum of the power shortfall from the ideal frontier at determinant degree at most $d$, optimizing the voltage as well. In the direct paper's dimensionless units, we propose
$$
 \boxed{\displaystyle\lim_{d\to\infty}d^2\ell_d
            =\frac{\pi^2 B^2}{6}\sqrt{\lambda_0\lambda_B}.}        \tag{1}
$$
The optimal pole in the coordinate $x=E/T_H-v$ is asymptotically unique up to particle-hole reflection. It approaches $a-i\gamma$ where
$$
 a=\frac{B\sqrt{\lambda_B}}{\sqrt{\lambda_0}+\sqrt{\lambda_B}},
               \qquad \gamma=\sqrt{a(B-a)}.
$$
This fixed-cap result is not uniform when $q$ varies toward an endpoint.

**Normalized switch.** Use the [two-pair four-port](../2026-12-19-delay/delay.md). There are two off-diagonal $2\times2$ unitary blocks with transmission probability $P$ and complement $1-P$. The upper constructions make them transposes, so the full amplitudes are symmetric. The lower bounds permit the more general case of reciprocal probabilities. Center $P$ and scale the variable to give standard deviation $1/\sqrt3$ under the probability density $P/\int P$. Then $R=\int P/2$ is the fraction of the ideal switch coefficient. Let $R_d$ be the supremum at determinant degree at most $d$. Our proposed result is
$$
                \boxed{\lim_{d\to\infty}d^2(1-R_d)=4\pi^2.}         \tag{2}
$$
The optimal common pole approaches $-i$ in this coordinate. The result applies also to the one-location [near-Carnot coefficient at fixed budgets](../2026-12-19-moving-edge/direct-location.md) with the thermodynamic limit taken first.

**Peak delay.** Let $\mathcal R_1(D)$ denote the switch supremum with the sole resource restrictions of a single determinant pole location and peak proper delay at most $D$ in the normalized coordinate. We obtain
$$
 \boxed{
 \frac{(\pi+z_0/h)^2}{4}
 < \liminf_{D\to\infty}D^2(1-\mathcal R_1(D))
 \le \limsup_{D\to\infty}D^2(1-\mathcal R_1(D))
 \le \pi^2 .}                                                      \tag{3}
$$
Here $z_0=141/200$, $h=(11/2-6\sin z_0)^{-1/2}$ and the first constant is $4.073608\ldots$. Unrestricted locations allow an [upper bound below $2.24267$](../2026-12-19-overhead/grid.md). Thus restricting to one location forces a strictly higher asymptotic loss even if multiplicity is free. We do not determine the sharp delay constant. The upper bound of (3) uses a choice of spectral factors described in [the phase argument](phases.md). It simultaneously attains (2).

## 2. A sharp local estimate for bounded trigonometric polynomials

Use the Fourier convention $e^{-2\pi i t\xi}$. The following elementary passband inequality is a form of the classical one-sided entire-function approximation problem. We include a proof and construct equality using the classical Beurling function. We make no novelty claim for the entire-function approximation itself.

Suppose $0\le F(t)\le1$ has distributional Fourier support in $[-1,1]$. Then
$$
               \int_{\mathbb R}|t|\,|F(t)-\mathbf1_{\{t>0\}}|\,dt
                    \ \ge\ 1/12 .                                 \tag{4}
$$
Write the integrand as $E(t)=t_+-tF(t)$. Assume it is integrable, as otherwise the assertion is immediate. Multiplication by $t$ differentiates the transform up to a constant. Since $t_+''=\delta_0$, for $|\xi|>1$ one has
$$
                         \widehat E(\xi)=-1/(4\pi^2\xi^2).
$$
This holds at $\pm1$ by continuity. Periodize $E$ to period one. Its nonnegative $L^1$ periodization has Fourier coefficients $\widehat E(k)$, absolutely summable. Its continuous representative is therefore nonnegative everywhere. At zero this gives $0\le\int E-1/12$.

For a positive integer $n$ and any trigonometric polynomial $P_n$ with frequencies $-n,\ldots,n$ and range $[0,1]$, the local rescaling $F_n(t)=P_n(\theta_n+2\pi t/n)$ has Fourier support within $[-1,1]$. Along subsequences one can pass to a locally uniform limit $F$ by the trigonometric Bernstein inequality and Arzelà–Ascoli. The limit has the same Fourier support by testing against Schwartz functions and using dominated convergence. Thus every such limit obeys (4). For a falling change replace $P_n$ by $1-P_n$.

## 3. An extremal periodic window

Put $K(t)=(\sin(\pi t)/(\pi t))^2$ with its continuous value at zero. Consider
$$
       H_*(t)=\sum_{j\in\mathbb Z}\operatorname{sgn}(j)K(t-j)+2tK(t).
$$
This is Beurling's odd approximation to the sign function. For context see J. D. Vaaler, *Some extremal functions in Fourier analysis*, Bull. Amer. Math. Soc. **12** (1985), 183–216. The transform of $K$ is the triangle on $[-1,1]$. Hence $\sum_j K(t-j)=1$ by Fourier series, with locally uniform convergence. The signed series converges in tempered distributions and has the same bandwidth bound, as does $2tK(t)$. At integers $H_*$ equals the sign. For $t>0$ it is nonnegative by pairing positive and negative indices. Also
$$
 1-H_*(t)=\left(\frac{\sin\pi t}{\pi}\right)^2
        \int_0^\infty e^{-tu}\big(u\coth(u/2)-2\big)\,du .           \tag{5}
$$
Indeed the integral equals $t^{-2}+2\sum_{j\ge1}(t+j)^{-2}-2/t$, as seen by expanding the hyperbolic cotangent. Its integrand is nonnegative because $\tanh y\le y$, and $u\coth(u/2)-2=O(u^2)$ on the positive half-line. Consequently $0\le H_*(t)\le1$ there and the error is $O((1+t)^{-3})$. The function $F=(1+H_*)/2$ attains (4) since $E$ is continuous, zero at all integers, and decays as $O((1+|t|)^{-2})$, so its periodization vanishes at zero.

For even $n$ put $m=n/2$ and define the $n$-periodic window
$$
             V_n(t)=\frac12\sum_{j\in\mathbb Z}
               [H_*(t-jn)-H_*(t-m-jn)] .                           \tag{6}
$$
Each summand is nonnegative. On opposite sides of zero this follows by signs. At arguments of the same sign it follows from (5) and oddness, since the squared sines agree for arguments differing by an integer and the Laplace integral decreases. The series converges locally uniformly by the decay above. Telescoping gives $V_n(t)+V_n(t-m)=1$. Thus it lies in $[0,1]$, and $V_n(m-t)=V_n(t)$ by oddness and reindexing. The function periodized in (6) is integrable and has Fourier support in $[-1,1]$. The Fourier coefficients of its periodization therefore vanish for $|k|>n$, so $V_n(n\theta/(2\pi))$ is a trigonometric polynomial of degree at most $n$.

Near the rising edge, $|t|\le n/4$, (6) gives
$$
 V_n(t)=F(t)+O(n^{-3}),\qquad
 |V_n(t)-\mathbf1_{\{t>0\}}|\le C(1+|t|)^{-3}\quad(t\ne0).
$$
The other edge follows by translation and complementation. The signed error of $F$ about the step is odd almost everywhere. Hence on a symmetric interval about an edge the unweighted signed integral in the angular coordinate is $O(n^{-3})$, while the weighted absolute integral against angular distance has the leading value $(2\pi/n)^2/12$ by dominated convergence. A fixed smooth weight therefore gives signed error $O(n^{-2})$ across each change. Outside fixed neighborhoods the uniform error is $O(n^{-3})$.

## 4. Transferring the local estimate to the energy axis

At location $a-i\gamma$, $\gamma>0$, let
$$
 z=e^{i\theta}=\frac{x-a-i\gamma}{x-a+i\gamma},\qquad
                \omega(x)=\theta'(x)=\frac{2\gamma}{(x-a)^2+\gamma^2}.
$$
A unitary rational inner two-port block with determinant degree at most $n$ at this location has entries polynomial in $z$ of degree at most $n$. Indeed the inverse is the coefficient-conjugate transpose reflected across the real axis, analytic below. The adjugate identity therefore bounds all lower pole orders by those of the determinant. Boundedness at infinity gives the polynomial representation. The transmission probability is a trigonometric polynomial in $\theta$ of degree at most $n$. Conversely every such probability in $[0,1]$ is realizable. Factor it and its complement as $|A|^2,|C|^2$ on the circle by scalar Fejér–Riesz factorization and form
$$
 T(z)=\begin{pmatrix}A&-C^\sharp\\ C&A^\sharp\end{pmatrix},
 \qquad A^\sharp(z)=z^n\overline{A(1/\bar z)}
$$
with the analogous definition for $C^\sharp$. This polynomial matrix is unitary on the circle, has determinant $z^n$, and is contractive inside by the maximum principle. One may permute rows to put the transmitted probability on the desired entry.

Let $N\to\infty$ be a resource scale and $p_N$ a moving change converging to $p$. Suppose the angular degree is at most $n$, possibly depending on $N$. Assume $\gamma$ is bounded below and $n\omega(p_N)/N\to t_0\in(0,\infty)$. On a fixed small neighborhood of $p_N$ take a nonnegative continuous weight $w_N(x)$ which has the form $(\lambda+o(1))|x-p_N|$ as $N\to\infty$ and $x-p_N\to0$, where $\lambda>0$. Let $I_N$ be the appropriate rising or falling step at $p_N$. Then
$$
 \liminf N^2\int_{\rm neighborhood} w_N |P-I_N|\,dx
             \ge \frac{\pi^2\lambda}{3 t_0^2}.                      \tag{7}
$$
Indeed $\omega'/\omega$ is bounded by $1/\gamma$. For bounded $t$ the angular rescaling of Section 2 corresponds to
$$
 x=p_N+\frac{2\pi t}{N t_0}+o(1/N),\qquad
 \frac{dx}{dt}=\frac{2\pi}{N t_0}+o(1/N)
$$
uniformly, as one sees by integrating $\omega$ on intervals of length $O(1/N)$. Use local uniform convergence along a subsequence attaining the lower limit, apply (4) on increasing intervals by monotone convergence of the limiting integral, and discard the nonnegative loss elsewhere. For fixed nondegenerate limiting $a,\gamma$ and $n=N+o(N)$, the windows (6) attain equality in (7) at two angularly antipodal cuts, using dominated convergence on fixed angular neighborhoods and the cubic decay. Here the weights in the upper applications are smooth apart from the change of sign and uniformly bounded on these neighborhoods.

The following compactness observation will ensure the hypotheses. If a weighted loss at each of two separated simple changes is $O(N^{-2})$, then on either side of each cut at distances between $C/N$ and $2C/N$ the mean wrong probability is $O(C^{-2})$. Take $C$ large. There is a point within $2C/N$ of each cut with $|P'|\gtrsim N$ by the mean value theorem. Hence by Bernstein $n\omega\gtrsim N$ at those points. For degree bounds $n\le N$, this forces $\gamma$ bounded above and below and $a$ bounded by the separation. In this case $n$ may simply be taken as the available degree bound for the lower estimate.

## 5. Optimizing the location

For positive weights $\lambda_1,\lambda_2$ and changes $p_1<p_2$ separated by $b=p_2-p_1$, one has
$$
 \frac{\lambda_1}{\omega(p_1)^2}+\frac{\lambda_2}{\omega(p_2)^2}
 \ge \frac{2\sqrt{\lambda_1\lambda_2}}{\omega(p_1)\omega(p_2)}
 \ge \frac{b^2}{2}\sqrt{\lambda_1\lambda_2}.                          \tag{8}
$$
The second bound follows by expanding
$$
 \big((p_1-a)^2+\gamma^2\big)\big((p_2-a)^2+\gamma^2\big)
   = b^2\gamma^2+\big((p_1-a)(p_2-a)+\gamma^2\big)^2.
$$
Equality throughout holds precisely when
$$
      a=p_1+b\frac{\sqrt{\lambda_2}}{\sqrt{\lambda_1}+\sqrt{\lambda_2}},
                   \qquad \gamma^2=(a-p_1)(p_2-a).
$$
These locations make the two cuts antipodal in the circle coordinate, so they also permit the construction (6).

For the direct engine an approaching sequence of positive biases tends to the unique optimizer by the [direct support theorem](../2026-12-19-direct/direct.md). The weight in the integrated loss test is $|((s-c)v-cx)H(v,x)|$ at the chosen bias, with changes $0,(s/c-1)v$ and limiting slopes in Section 1. Heat slack and bias loss are nonnegative. Applying (7) with $N=n=d$ and adding by (8) proves the lower estimate in (1). Passing to subsequences of locations is justified by the compactness observation. Equality requires the stated common pole in every convergent subsequence.

For the upper bound hold $v$ fixed at the optimum. Use the largest even $n\le d$ and the window (6), starting at the angular image of zero and ending at that of $B$. The score loss attains the constant from (7) and (8), since the weights are integrable away from the changes. To meet the heat exactly let the upper cut $B'$ vary by $O(n^{-2})$ about $B$, scaling $a,\gamma$ proportionally to $B'/B$ so the antipodal rule persists. The integrated heat error relative to the shifted ideal is $O(n^{-2})$ uniformly by the signed error estimate in Section 3 and the integrable tails. The ideal derivative in the upper cut is $(v+B)H(v,B)>0$. A sufficiently large fixed multiple of $n^{-2}$ therefore brackets the desired heat. The heat depends continuously on the cut, so equality follows by the intermediate value theorem.

The power loss at equality is the score loss. The ideal cut displacement costs $O(n^{-4})$ by the tie at $B$. In the smoothed region the center shift $O(n^{-2})$ vanishes in the local scaling of (7). More explicitly, near $B'$ the rescaled weight is bounded by a constant times $|t|+1$ and the probability error by $C(1+|t|)^{-3}$. Thus the leading score integral is unchanged by dominated convergence. This proves (1).

## 6. A finite-moment switch

For a normalized switch one has
$$
 \int |x^2-1|\,|P-\mathbf1_{[-1,1]}|\,dx=\frac43(1-R).
$$
Take $n=N=\lfloor d/2\rfloor$ for the lower bound. One of the two off-diagonal blocks has degree at most $n$ since their determinant pole orders add. Apply (7)–(8) with slopes both two and separation two. The integrated score loss is at least $(4\pi^2/3+o(1))/n^2$ along any sequence of bounded rescaled loss. Multiplication by $3/4$ and conversion to $d$ prove the lower estimate of (2). Equality requires $a\to0,\gamma\to1$.

For the upper estimate take even $n$, pole $-i$ and use (6) for the interval $[-1,1]$. Denote the resulting even probability by $P_0(x)$. Multiply by the following notch at infinity as in the [delay construction](../2026-12-19-delay/free.md),
$$
 P(x)=P_0(x)\left(1-\left(\frac{x^2}{1+x^2}\right)^l\right)^2,
 \qquad l=\lceil n^{1/3}\rceil,\qquad M=n+2l.
$$
This lies in $[0,1]$ and has angular degree at most $M$ since $x^2/(1+x^2)$ is affine in $\cos\theta$. On $|x|\le2$ the multiplier differs from one by $O((4/5)^l)$. On $|x|>2$ it is at most $\min(1,l/(1+x^2))^2$, while $P_0=O(n^{-3})$. Thus the outside integral of $(1+x^2)P$ is $O(n^{-3}l^{3/2})=o(n^{-2})$. In particular the second moment is finite.

Write $I_j=\int x^j P(x)\,dx$. The signed estimate gives $I_0=2+O(n^{-2})$, $I_2=2/3+O(n^{-2})$. By attainment of (7) at both cuts,
$$
 (I_2-2/3)-(I_0-2)=\frac{4\pi^2/3+o(1)}{n^2}.
$$
The normalized profile is $P(\sqrt{3I_2/I_0}\,x)$, whose ratio $R=I_0^{3/2}/(2\sqrt{3 I_2})$ satisfies
$$
           1-R=\tfrac34[(I_2-2/3)-(I_0-2)]+O(n^{-4})
               \sim \pi^2/n^2 .
$$
Realize the probability at degree $M$ by the polynomial block of Section 4 and use its transpose for the opposite direction. The common coordinate change scales the pole by $1+O(n^{-2})$. Taking the largest even $n$ with $2M\le d$ proves (2).

## 7. Delay alone at one location

Consider a sequence with $D\to\infty$ and $1-R=O(D^{-2})$. Choose one transmission block and let $n$ be its actual degree. Its two proper delays are nonnegative, each at most $D$, with sum $n\omega(x)$ by differentiating the determinant phase. In particular $n\le D\gamma$ from evaluation at $a$. By the compactness observation with $N=D$, there are points $O(1/D)$ from both cuts with
$$
              0<c\le n\omega(x)/D
                     \le 2\gamma^2/((x-a)^2+\gamma^2).
$$
This forces $\gamma$ bounded below. After a subsequence the two traces divided by $D$ at the cuts tend to $t_i\in(0,2]$. They converge to the same respective limits uniformly on bounded intervals in the rescaled local coordinate $u=D(x-p_i)$ by the uniform bound on $\omega'/\omega$.

Take a subsequence attaining the lower limit. At both edges extract locally uniform limits in the bandwidth coordinate $\tau=t_i u/(2\pi)$ as in (7). At a falling edge use the complement. Exhaust each edge integral by bounded $u$ intervals before sending their lengths to infinity. Thus the local weighted integral against $|u|$ costs at least $(2\pi/t_i)^2\int E$ with $E$ computed from the corresponding limit as in (4). Each local integral enters the normalized loss with a factor $3/2$ from the absolute slope two and normalization in Section 6. We improve (4) in this setting using the bound on the second proper delay. The column speed calculation of the [free-order proof](../2026-12-19-delay/free.md) gives
$$
                 |P'(x)|\le (2D-n\omega(x))\sqrt{P(x)(1-P(x))}.
$$
Indeed the eigenvalue difference is at most $2D-n\omega(x)$, and the speed estimate centers the Hermitian delay generator at the midpoint of its eigenvalues. Thus in $u$ the angle $\arccos(1-2P)$ has local Lipschitz bound $2-t_i+o(1)$, by integration between isolated zeros and ones. For a falling edge use $1-P$ instead. A locally uniform limit exists on a subsequence. A constant limit would give infinite integrated error, so $t_i<2$.

Write $F$ for one of the extracted limits. The angle $\arccos(1-2F)$ has Lipschitz constant $q=2\pi(2-t_i)/t_i$ in $\tau$. Put $A=\int E$, $E(\tau)=\tau_+-\tau F(\tau)$.

For any $0<h\le1$, periodize $E$ with spacing $h$. Its continuous representative at $h/2$ has value $A/h+h/24$, using the Fourier coefficients at $k/h$ from Section 2. This value is at least $E(h/2)+E(-h/2)$, since the representative dominates every continuous finite partial sum almost everywhere, hence everywhere. When $hq\le\pi$, the angle bound gives $F(h/2)-F(-h/2)\le\sin(hq/2)$. Consequently
$$
 A\ge h^2 f(hq/2),\qquad f(z)=11/24-\sin(z)/2 .
$$
Also $A\ge1/12$ by the original period-one bound at zero.

Take $z_0=.705$, $h=(12 f(z_0))^{-1/2}$ and $q_0=2z_0/h$. For $q\le q_0$ the shifted bound is at least $1/12$, with equality at $q_0$. It implies
$$
 (\pi+q/2)^2 A\ge (\pi+q_0/2)^2/12 .
$$
Indeed $(\pi+q/2)^2 f(hq/2)$ decreases on this range, since its derivative divided by $\pi+q/2$ is at most $11/24-h\pi\cos(z_0)/4<0$. The sign and final decimal comparison are checked by [rational inequalities](phase-lower.py) using alternating series for sine, cosine and the arctangents in Machin’s formula. The same inequality follows immediately from the unshifted bound for $q\ge q_0$.

Each edge contributes at least $(3/2)(2\pi/t_i)^2 A=(3/2)(\pi+q/2)^2 A$. Summing gives
$$
 \liminf D^2(1-\mathcal R_1(D))\ge
     \frac{(\pi+q_0/2)^2}{4}>4.07360 .
$$
In fact the first inequality is strict. If equality were approached, take convergent trace and profile subsequences at both edges, as above. Both edges must have $q=q_0$, and equality must hold in the two-point angle bound. That forces the angle to be affine of slope $q_0$ throughout $[-h/2,h/2]$. A continuous bandlimited function extends to an entire function by Fourier inversion of its compactly supported distributional transform. Therefore $F$ would coincide globally with that trigonometric profile, contradicting $A<\infty$.

The [phase argument](phases.md) completes the upper estimate.

All constants concern the stated ideal passive class. They do not quantify fabrication error, equilibration times or costs of high multiplicity.
