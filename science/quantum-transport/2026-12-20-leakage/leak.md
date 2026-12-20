# How a weak extra contact arrests heating

## 1. The question and the scales

The [existence threshold](../2026-12-20-existence/index.md) shows that a three-pole network can heat a probe indefinitely, yet a transmission tail as small as a positive constant times $E^{-2}$ suffices to restore a steady state. How hot does it get? What can one see before it settles? We compare two additional contacts, then allow both at once. They give very different answers at the same peak transmission.

Use the [single-probe model](../2026-12-20-existence/inversion.md) before adding the new channels. The original incoming transmission $p$ is bounded, positive almost everywhere, with finite second moment. Its integral is $B$, its mean energy $\tau$. Write $x=E-\tau$, $D=\int x^2p$, and let $l$ be the sum of the original incoming transmissions times the corresponding lead occupations. Define
$$
 m=B^{-1}\int l,\quad A=\int x l,\quad
 C=m(1-m)D,\quad \alpha=\log((1-m)/m),\quad
 c=\pi^2/3,\qquad r=(\alpha^2+c)^{-1/2}.
$$
The probe density of states $a$ is constant and positive. Keep the energy unit fixed. Connect two extra independent modes of the same probe to a fixed positive-temperature lead $L$, possibly one of the original leads. The added transmissions are
$$
                        \frac{\eta}{1+x^2},\qquad \beta ,
               \qquad 0\le\eta,\beta\le1,\qquad\eta+\beta>0 .
$$
Use reciprocal two-ports. For the first take $I-2i vv^t/(x+i)$ with $v$ a real unit vector and $4v_1^2v_2^2=\eta$. For the second use an orthogonal reflection with off-diagonal entry $\sqrt\beta$. Omit any zero channel. Thus these perturbations cost at most one extra determinant pole in total and explicitly use additional terminal modes.

Put $F(z)=1/(1+e^z)$,
$$
 \begin{aligned}
    U(z,y)&=F(z+y)+F(-z+y),\\
    K(T,z)&=\int_0^\infty \frac{x}{1+x^2}U(z,x/T)\,dx,\\
    k(z)&=\int_0^\infty
             [U(z,y)-\mathbf1_{y<1}]\,\frac{dy}{y},\qquad
    K_L=K(T_L,(\tau-\mu_L)/T_L).
 \end{aligned}
$$

**Proposed theorem.** At every positive total leakage a unique positive-temperature equilibrium attracts every finite positive-temperature initial condition. Take any joint limit $\eta,\beta\to0$ with the original device fixed at $A\ge0$, or with the original data converging as specified below and $A\to0$ from either side. The unique positive root $M$ of
$$
 \boxed{\quad A+\frac C M+\eta(K_L-k(\alpha)-\log M)
              -\frac{\beta M^2}{2r^2}=0\quad}                       \tag{1}
$$
diverges. The actual equilibrium temperature $T_*$ satisfies $T_*/M\to1$. The slow linear decay rate in magnitude satisfies
$$
 \boxed{\quad \gamma_{\rm slow}\sim
        \frac{r^2}{aM^2}\left(\frac C M+\eta+\frac{\beta M^2}{r^2}\right).\quad}   \tag{2}
$$
All inputs in (1) are those of the original device and the leakage lead at the current parameter values. In the variable case assume $p$ converges in the norm $\int(1+E^2)|p|$ to a density satisfying the same hypotheses, $m$ converges to an interior value, and the leakage lead is fixed. These assumptions include tuning the [three-pole width](../2026-12-20-existence/drift.md) through its critical value.

For fixed original data with a single added path the equivalents for $T_*$ simplify.

| Original moment | Resonant tail only | Constant transmission only |
|---|---|---|
| $A>0$ | $\exp(A/\eta+K_L-k(\alpha))$ | $\sqrt{2r^2 A/\beta}$ |
| $A=0$ | $C/(\eta\log(1/\eta))$ | $(2r^2 C/\beta)^{1/3}$ |

At fixed $A>0$ the relaxation time is asymptotic to $a\exp(2A/\eta+2K_L-2k(\alpha))/(r^2\eta)$ with only the resonant tail and to $a/\beta$ with only the constant transmission. This comparison matches the peak and allows the bandwidths to differ.

Even an exponentially small constant background matters. For fixed $A>0$ and $\eta>0$ let $M_0=\exp(A/\eta+K_L-k(\alpha))$. If $\beta M_0^2/(2r^2\eta)\to d$ finite, then $T_*/M_0\to z_d$ where
$$
                    -\log z_d=d z_d^2,\qquad 0<z_d\le1.
$$
Indeed substitute $M=zM_0$ in (1), divide by $\eta$ and bracket the unique zero by fixed comparison points. The same monotonicity argument gives the table. At $A=0$ with only the resonant path multiply (1) by $M$ and use $M\log M\sim C/\eta$.

## 2. Stationary proof

Let $u=(\tau-\mu)/T$, $R=\sqrt{(\mu-\tau)^2+cT^2}$, $R_L$ the corresponding quantity at the extra lead, $X=a(\mu-\tau)$ and $Y=aR^2/2$. Write $f=F(u+x/T)$ and $f_L$ for the lead occupation. With $I=-\int xp f$ the inventory laws are
$$
 \begin{aligned}
 \dot X &= Bm-\int p f+\eta\int\frac{f_L-f}{1+x^2}\,dx+\beta(\mu_L-\mu),\\
 \dot Y &= A+I+\eta(K_L-K(T,u))+\frac{\beta}{2}(R_L^2-R^2).
 \end{aligned}                                                     \tag{3}
$$
These equations follow by subtracting a sea filled below $\tau$ and pairing the two half-lines. With any fixed positive leakage the outward energy moment against that sea diverges at large $R$, by Fatou's lemma on a subsequence where $f$ tends pointwise to a constant. The [one-probe cut and temperature barriers](../2026-12-20-existence/index.md) therefore give global existence and an equilibrium. The proof needs only bounded probabilities, the tail bound, and strictly positive transmission almost everywhere. One may add enough self-reflection to obtain constant total mode count for the scalar balance equations. The [quadratic dissipation argument](../2026-12-20-existence/inversion.md) against that equilibrium gives uniqueness and exponential attraction, since the additional integrals of occupation differences and their local derivatives have exponential tails.

For bounded $z$, locally uniformly,
$$
                     K(T,z)=\log T+k(z)+o(1).
$$
Indeed subtract $\mathbf1_{x<T}$ inside the integral. Its integral is $\frac12\log(1+T^2)$, and after changing variables the remainder converges by domination since $U(z,0)=1$ and the large-$y$ tail is exponential. For arbitrary $u$ one also has $0\le K(T,u)\le O(1)+\log(1+R)$ by splitting at $2R$ and using the Fermi tail beyond it.

At equilibrium $R_*\to\infty$ because $I$ is uniformly bounded below by a positive constant on each compact inventory range including zero temperature. This uses strict negative covariance, which persists under the stated norm convergence. By (3) and boundedness of $I$, $\beta R_*^2+\eta K(T_*,u_*)$ stays bounded. In particular $\beta R_*\to0$. The particle balance then gives $u_*-\alpha\to0$ by the constant-occupation subsequence argument of [the inversion proof](../2026-12-20-existence/inversion.md). Thus $T_*\sim rR_*$, $I T_*=C+o(1)$ by dominated convergence, and the left side of (1) evaluated at $T_*$ instead of $M$ is
$$
                  o\left(C/T_*+\eta+\beta T_*^2\right).
$$
The expression in (1) is strictly decreasing from positive to negative infinity. Rescaling $T_*$ by any fixed factor on either side of one changes this expression in magnitude by at least a fixed positive multiple of $C/T_*+\eta+\beta T_*^2$, proving the equivalent.

For the rate use the generalized eigenvalue problem in [the inversion proof](../2026-12-20-existence/inversion.md), Section 3, with
$$
 G=a T_*\begin{pmatrix}
 1&-u_* T_*\\-u_*T_*&(u_*^2+c)T_*^2
 \end{pmatrix},\qquad
 H=\int (p+\eta/(1+x^2)+\beta) f_*(1-f_*)
                  \begin{pmatrix}1&x\\x&x^2\end{pmatrix}dx .
$$
Here $H_{11}=Bm(1-m)+o(1)$, $H_{12}=o(1)+O(\beta T_*^2)$ and
$$
               H_{22}=C+o(1)+(1+o(1))\left(\eta T_*+
                                         \beta T_*^3/r^2\right).
$$
For the resonant part of $H_{22}$ scale by $T_*$ and use the integral one of $F(1-F)$. For its off-diagonal term pair the two half-lines, then use the Lipschitz bound on $F(1-F)$ up to $|x|=T_*$ and its exponential tails thereafter to give $O(\eta)$. The constant part is exactly $\beta G/a$ by differentiating the inventory moments. Thus $H_{22}=O(1+T_*)$ and $H_{12}^2=o(H_{22})$, since the squared constant contribution divided by $H_{22}$ is $O(\beta T_*)$. The trace of $G^{-1}H$ is asymptotic to $H_{11}/(ac r^2 T_*)$ and its determinant to $H_{11}H_{22}/(a^2cT_*^4)$. The determinant is negligible compared with the squared trace. Dividing by the trace gives (2).

## 3. The whole transient on the approach time scale

Put
$$
 S=C/M+\eta+\beta M^2/(2r^2),\qquad t_0=a M^2/(r^2 S).
$$
Take any sequence for which the shares of the three terms in $S$ converge to $i,j,k$ respectively. These letters are scalar weights, with $k$ here distinct from the function $k(z)$ above. Start with arbitrary bounded initial potentials and bounded positive temperatures. Then
$$
 \boxed{\quad \frac{T(t_0 s)}{M}\ \longrightarrow\ q(s),\qquad
      s=\int_0^{q(s)}\frac{z\,dz}{i(1/z-1)-j\log z+k(1-z^2)} .\quad}       \tag{4}
$$
Convergence is uniform on compact intervals of $s\ge0$. The integral increases from zero to infinity for $0\le q<1$. Thus each limiting curve starts at zero and rises toward one. Its approach exponent $i+j+2k$ agrees with (2) in rescaled time. In the pure resonant limit at fixed $A>0$, the integral reduces to $\int_0^q z/(-\log z)\,dz$. In the constant case at fixed $A>0$ one gets $q(s)=\sqrt{1-e^{-2s}}$.

Here are details of the entrance from bounded physical temperatures. Equation (1) gives $\eta\log M+\beta M^2/(2r^2)=O(1)$, so $S=O(1)$ and $t_0$ diverges. Stop provisionally at the first time $rR/M=2$. Before and at this time $|\dot Y|$ is uniformly bounded by (3) and the general bound on $K$. On each fixed bounded $R$ interval, $\dot Y$ is eventually bounded below by a strictly positive number. Consequently $R\to\infty$ along every joint limit of vanishing leakage and diverging physical time before or at the stop.

Along those joint limits also $u-\alpha\to0$. Indeed with $v=(\mu-\tau)/R$ the identity
$$
             a R \dot v=\dot X-(v/R)\dot Y
$$
has right side $B(m-g(v))+o(1)$, where $g(v)=F(-\sqrt c\,v/\sqrt{1-v^2})$ extended continuously to the endpoints. This follows as for the stationary estimate, since $\beta R=o(1)$ uniformly in the stopped region. Outside any fixed neighborhood of the limiting root the signs are strictly inward after a fixed sufficiently large physical time for all sufficiently late members. Integration of $1/R$ diverges uniformly along the indicated sequences by $R\le O(\sqrt{1+t})$. Thus the neighborhood is reached and retained. The stop itself cannot occur at bounded physical times.

For $z=rR/M$ use $T\sim rR$ in this joint limit and subtract (1) from (3). With $i_M,j_M,k_M$ the three current shares one obtains
$$
 \frac{\dot Y}{S}=i_M(1/z-1)-j_M\log z+k_M(1-z^2)
              +o(i_M/z+j_M+k_M).
$$
For the last error one can use $z\le2$, $\beta/S=O(M^{-2})$, and $\log(T/(rR))\to0$. At $z=2$ the expression is strictly negative for all large indices. Thus the provisional stop is impossible. On each interval $0<z\le b<1$ the displayed leading expression dominates $i_M/z+j_M+k_M$ by a positive constant depending only on $b$. This gives a relative estimate uniform up to $b$ after an arbitrarily small initial fraction of the approach time. More precisely, start at physical time $M$ which is $o(t_0)$ and has $z=O(M^{-1/2})$ by the upper energy bound. From there up to $b$, $z$ increases strictly and reaches $b$ in finite time. In scaled time $s$, $z\,dz/ds=\dot Y/S$. Inverting and integrating, the hitting times through $b$ converge uniformly to the integral in (4), by dominated convergence with integrable bound $\mathrm{const}_b z$ and the uniform relative estimate. Inversion of the strictly increasing limit gives convergence on every compact scaled time interval by taking $b\uparrow1$. Prior to time $M$ both $z$ and $T/M$ are uniformly small, and thereafter $T/M-z\to0$. This proves (4).

## 4. Uniform prediction from startup to infinite time

In fact use the **current** shares $i_M,j_M,k_M$ directly in (4) to define $q_M$. No convergence of these shares is required. In the same joint limits,
$$
 \sup_{s\ge0}\left(
 \left|T(t_0s)/M-q_M(s)\right|+
 \left|(\mu(t_0s)-\tau)/M+\alpha q_M(s)\right|
 \right)\to0.                                                       \tag{5}
$$
On any $s\ge s_0>0$, the derivative of $z^2/2$ in scaled time converges uniformly to the derivative of $q_M^2/2$ in the sense that their difference tends to zero.

Indeed pass along any subsequence to convergent shares by compactness. The same integral inversion as above gives compact convergence of $q_M$ to $q$. Given $0<\delta<1/2$, the vector field in the final estimate of Section 3 points strictly inward at $1\pm\delta$ uniformly for large indices. The limiting signs are strict even at each vertex of the simplex of shares. Once $z$ reaches $1-\delta$ after time $M$, it stays in this band. Both $q$ and $q_M$ increase toward one. Thus compact convergence extends uniformly through the entire tail. The potential statement follows from $u-\alpha\to0$ there and on all times after $M$, with the same bounded-inventory estimate as before up to $M$. For the derivative, $z$ and $q_M$ stay away from zero on $s\ge s_0$ for all large indices. Substitution in the uniform drift estimate proves the claim by continuity. This argument holds on a further subsequence of every sequence, giving the unconditional limits.

The result is specific to the stated additive channels and the flat, unbounded probe model. It describes the limit of small contact probabilities, with arbitrarily large inventory and observation time allowed. In a finite-band material these extrapolations can fail well before the predicted equilibrium is reached.
