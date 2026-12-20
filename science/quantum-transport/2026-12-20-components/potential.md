# The exact cost in probe potential of leaving inverse-square loss

## 1. A uniform crossover

Use [the autonomous matched-heat model](active.md) with contact temperatures 2 and 1 and one mode per lead. Allow at most $N$ probes and at most $M$ total probe modes. Set $x$ equal to energy relative to the cold potential $v$. Restrict all probe potentials on the support of the invariant law by
$$
                             |\mu_i-v|\le K .
$$
There is no additional restriction on the positive probe temperatures. We treat $M\ge N^3$, the range in which extra modes can improve on inverse-square loss. Take either exact heat or the positive heat cap $Q_*$.

Let $Z(x)$ be the matched optimal hot return logit at $v=v_m$, analytically continued along the positive tail. For every sufficiently large $K$ let $R=R(K)$ be the unique large positive solution of
$$
                       Z(R)/Z'(R)-R=K .
$$
Define
$$
                      H(K)=R^{-4}e^{-R/2}.
$$
For $K=\infty$ take $H=0$.

**Proposed theorem.** Uniformly for $M\ge N^3$, $K\ge K_0$ with $K_0$ an absolute constant, as $N\to\infty$,
$$
 \boxed{\quad
      \inf(P_m-P)\asymp
       \max\left\{N^{-4},(NM)^{-1/2},N^{-2} H(K)\right\}.
 \quad}                                                         \tag{1}
$$
The upper bounds use steady operation with $1<T_i<2$. The lower bounds include autonomous motion. The third term alone holds regardless of mode budget, up to the universal $N^{-4}$ floor.

In particular a fixed power improvement $P_m-P=O(N^{-2-\epsilon})$, $\epsilon>0$, requires
$$
                          K\ge 2\log\log N-O_\epsilon(1).
$$
Conversely $K=2\log\log N+C$ for some fixed $C$ suffices even for $O(N^{-4})$ loss with $M\ge N^7$. The implicit definition of $R$ is important for a uniform estimate, since an additive constant in $K$ changes the effective exponential rate in the tail. The mode count is for ideal scattering with no bound on internal link count, band count or rational order.

## 2. Hot tail estimates

Use the fixed matched prices $t,d$ and put $a=(x+v)/2$, $w=ta+d$. For nearby $v$ write $Z_v$ for the hot optimum at these same prices. Write $Y_\sigma(u)=\sigma Z_v(\sigma u)$ for $u>0$ and $\sigma=\pm1$. The [displacement asymptotics](../2026-12-19-resource-rates/resources.md), Section 4, give
$$
 \begin{split}
 Y_\sigma(u)&=u/2+\sigma v/2+\log u+\log(t/2)+o(1),\\
 Y_\sigma'(u)&=1/2+(1+o(1))/u,\qquad
 Y_\sigma''(u)=-(1+o(1))/u^2 .
 \end{split}                                                    \tag{2}
$$
Indeed the exponential of the optimizing displacement in the reflected positive coordinate is asymptotic to $tu/2$. The estimates are uniform since varying $v$ simply translates the argument of the hot profile by $v-v_m$. Put
$$
      L_\sigma(u)=Y_\sigma(u)/Y_\sigma'(u)-u.
$$
This is the absolute tangent potential for large $u$. Then
$$
 \begin{split}
 L_\sigma(u)&=2\log u+\sigma v+2\log(t/2)-2+o(1),\\
 L_\sigma'(u)&=-Y_\sigma(u)Y_\sigma''(u)/(Y_\sigma'(u))^2
                  \sim 2/u .
 \end{split}                                                    \tag{3}
$$
The two inverse functions $R_\sigma(K)$ at $v_m$ thus exist for large $K$, and $R_-(K)>R_+(K)=R(K)$. Both are comparable to $e^{K/2}$.

For the hot separate score
$$
                  D(x,z)=(a+w-z)(F(a)-F(z))
$$
we need a two-sided curvature estimate. Uniformly for $|x|$ large and $|z-Z_v(x)|\le1$,
$$
                        -D_{zz}(x,z)\asymp e^{-|x|/2}.          \tag{4}
$$
In fact $-D_{zz}=g(z)[2+(a+w-z)(1-2F(z))]$, where $g=F(1-F)$. The bracket is comparable to $|x|$ and $g(z)$ to $e^{-|x|/2}/|x|$ by (2). The derivative $D_z$ has the sign of the displacement residual with reversed orientation, hence is positive below the unique maximum and negative above it. This follows directly by dividing by $g(z)>0$ and using the strictly increasing stationarity equation. Thus any error of magnitude at least $\eta$ for $0<\eta\le1$ costs at least $c e^{-|x|/2}\eta^2$ in separate score. On the far positive tail unused hot capacity incurs at least this shortfall as well by taking $z=a$ in the comparison. A direct swap has nonpositive score there since its affine reward coefficient has strictly negative slope and $F(a)>F(x)$.

## 3. The lower bound

The [moving-probe resource theorem](four.md) gives the first two terms of (1) for $M\ge N^3$, and the $N^{-4}$ term for every $M$. We need only consider $R\le4\log N$, since otherwise $H(K)\le N^{-2}$. We may also assume $\Delta=P_m-P\le N^{-2}$. Then $|v-v_m|=O(\sqrt\Delta)=O(1/N)$, by (1) of [the averaged argument](active.md) and the negative quadratic bound on its matched residual $\mathcal E$ from strict voltage concavity near $v_m$.

On $R+1\le x\le R+2$ we have
$$
                      Z_v(x)/Z_v'(x)-x\ge K+c/R .
$$
Indeed the limiting gap follows by (3), and translation changes the left side by $O(1/N)$ uniformly. The inverse temperature $B$ of any admissible line $B(x-\nu)$, $|\nu|\le K$, must therefore satisfy
$$
       B-Z_v'(x)\ge c'/R^2
       \quad\text{if}\quad |B(x-\nu)-Z_v(x)|\le\eta ,
       \qquad \eta=\frac{c_0}{N R^2}.
$$
This follows by bounding $B$ below by $(Z_v(x)-\eta)/(x+K)$ and using $K=O(\log R)$. As in [the bounded-potential obstruction](box.md), Section 2, each line can stay in that strip on length at most $2\eta R^2/c'$. Take $c_0$ sufficiently small. At least half the unit interval remains uncovered by all lines at every instant. By (4) its expected exterior shortfall is at least $c e^{-R/2}/(N^2R^4)$. This proves the third lower bound.

## 4. Approximation with a constrained tangent

Use the mesh, four controls and matched voltage of [the resource construction](../2026-12-19-resource-rates/resources.md), Sections 4 and 6, with $k$ a small constant times $N$. Take the reserve $k^{-4}\le\rho\le k^{-2}$, to be chosen below. We modify only the mesh on the hot tails and the approximating lines there. Write $U_k=10\log(k)/\kappa$ for the cutoff with the same small fixed $\kappa$ as in that construction.

Use a working potential bound
$$
                       K'=K-C_1(\log k)/k
$$
with $C_1$ sufficiently large and $K_0$ chosen so that all the large-tail estimates apply to $K'$ for large $k$. At infinite $K$ simply use the original tangent approximation. Denote $R_\sigma(K')$ by $R_\sigma'$, where the prime on $R$ in this section is a label. For $R_\sigma'\le U_k$ one has
$$
                       0\le R_\sigma(K)-R_\sigma'
                                      \le C(\log k)^2/k .       \tag{5}
$$
Indeed the inverse has logarithmic derivative bounded above by a constant by (3). Thus replacing $R_\sigma(K)$ by $R_\sigma'$ in the weight $R^{-4}e^{-R/2}$ costs a bounded factor whenever a constrained tail is used.

Keep the original mesh, splitting at $\sigma R_\sigma'$ inside the cutoff. On each outer part $R_\sigma'\le u=\sigma x\le U_k$ refine by an additional mesh of step $1/k$ in the coordinate of derivative $\exp[-\kappa(u-R_\sigma')/50]$. This still uses $O(k)$ cells. The maximum physical cell length tends to zero and a cell centered at $\sigma u$ there has length at most
$$
                     h\le C k^{-1}e^{\kappa(u-R_\sigma')/50}.
$$
Use tangents on the cold contacts and on the inner hot parts. Beyond the two thresholds use the boundary line through the optimal point, namely in reflected coordinates
$$
          B(u)(v_1+K'),\qquad B(u)=Y_\sigma(u)/(u+K')
$$
at argument $v_1=\sigma x$, with the reflected logit multiplied back by $\sigma$. Its slope error at the center is nonnegative and satisfies
$$
       0\le B(u)-Y_\sigma'(u)
        =Y_\sigma'(u)\frac{L_\sigma(u)-K'}{u+K'}
        \le C\frac{u-R_\sigma'}{(R_\sigma')^2},                 \tag{6}
$$
by (3). The actual contact slopes receive extra perturbations $O(1/k)$ through the center, specified in Section 5. Only the four fixed compact control intervals receive additional intercept shifts. Choose these well inside the unconstrained parts.

The potential bound is respected. The cold tangent potentials are bounded since the cold profile has an affine tail plus exponentially decaying errors with their derivatives, as in [the compact construction](box.md). All fixed compact tangent potentials are bounded as well. On the remaining unconstrained hot parts the tangent potential magnitude is at most $K'$ by (3). The slopes before perturbation are bounded above and away from zero. The perturbations through a center cost at most $C(1+U_k)/k$ in potential, covered by the choice of $C_1$. The constants in the perturbation bounds depend only on the uniform mesh counts, independent of $C_1$. The small control shifts are confined to the fixed compact region. The auxiliary probes below have bounded potentials. Enlarge $K_0$ once to include these fixed bounds. The slopes remain in $(.5,1)$ since the original hot derivatives exceed $.5$ by at least $c/(1+U_k)$ by (2) and the strict compact bounds, and the boundary slopes lie between these derivatives and $.75$ for large $K_0$.

### Moment correction and loss

Let $\delta Z_l$ denote logit error before correction. It is $O(h^2+h/k)$ plus $O(h(u-R_\sigma')/(R_\sigma')^2)$ on the constrained parts by (6), tending uniformly to zero. With $W_H(x)=e^{-|x|/2}$ and a sufficiently slowly decaying exponential $W_C$,
$$
 \sum_l\int_{\rm retained\ contacts}W_l|\delta Z_l|^2dx
                  \le C(k^{-4}+k^{-2}H(K))=:D_k .
$$
For the tangent terms use the original mesh bound $h\le C k^{-1}e^{\kappa|x|/50}$. For each constrained tail the additional term costs at most a constant times
$$
      k^{-2}(R_\sigma')^{-4}e^{-R_\sigma'/2}
             \int_0^\infty s^2 e^{-s/2+2\kappa s/50}\,ds .
$$
Apply (5) and $R_-\ge R_+$. All four moment integrands have logit derivatives bounded by a polynomial times $W_l$ over the error range by (2) and cold exponential tails. Thus the four errors are $O(\sqrt{D_k})$ by Cauchy–Schwarz, including the omitted tails $O(k^{-10})$ and target reserve $\rho\le k^{-2}$. The same independent control columns in the limit give correcting shifts $O(\sqrt{D_k})$ restoring all four targets with exact heat $Q_*$ and keeping the squared error $O(D_k)$. Stationarity, (4) and the corresponding cold derivative bound imply exterior score loss $O(D_k)$. The matched score identity then gives power loss $O(D_k+\rho)$ after completion.

## 5. Separating crossings for internal transfers

Use the six auxiliary groups in [the tangent construction](../2026-12-19-resource-rates/resources.md), Section 6, with slopes in $(.95,1)$ as in [the thermal proof](../2026-12-19-thermal/thermal.md), Section 6. Split contact lists at zero, curvature zeros, control boundaries and both thresholds. A contact at center $t_i$ meets auxiliaries with intercepts sufficiently large positive for $t_i>0$, sufficiently negative for $t_i<0$. The contact logit agrees at the center with the optimal one up to the small control shift, so the original crossing clearance $\operatorname{sgn}(t_i)(t_i-X_i)\ge c>0$ holds for the crossing $X_i$ with any fixed partner. The slope gap stays bounded below. The contact intercept is $O(\log(2+|t_i|))$ by (2)–(3) and $K'\le L_\sigma(|t_i|)$ on outer parts. Thus $|X_i|\le C\log(2+|t_i|)$ as before.

On tangent lists keep the original slope perturbations $d_i=\operatorname{sgn}(t_i)\operatorname{sgn}(Z_l'') j/k^2$ through the center, of rank $j$ in order of increasing $|t_i|$. The original proof gives monotone crossing spacing at least $c/k^2$. On each constrained list instead use **positive** $d_i=j/k^2$. In reflected coordinates with $u_i=|t_i|$ these lines are
$$
                   B(u_i)(v_1+K')+d_i(v_1-u_i).
$$
The reflected crossing $X_i^*=\sigma X_i$ satisfies $-K'<X_i^*\le u_i-c$. The lower inequality follows by evaluating at $-K'$. The contact value is $-d_i(K'+u_i)=o(1)$ since $K'=O(\log u_i)$, whereas the reflected auxiliary value is below $-1$ for large $K_0$. At $X_i^*$ the next contact line minus the current one is
$$
 \begin{split}
 &[B(u_{i+1})-B(u_i)] (X_i^*+K')\\
 &\qquad +(d_{i+1}-d_i)(X_i^*-u_{i+1})-d_i(u_{i+1}-u_i).
 \end{split}
$$
The first term is nonpositive by $B'(u)=(Y_\sigma'(u)-B(u))/(u+K')\le0$. The second is at most $-c/k^2$ and the last nonpositive. Division by the slope difference proves the same monotone spacing. Spacings $c/k$ against one auxiliary list for a fixed contact follow from equally spaced auxiliary intercepts as before.

All hypotheses of the internal construction in Section 6 of the resource proof are now available. Each demand is $O_L(k^{-1}(1+|t_i|)^{-L})$ for every fixed $L$ by the original mesh bound and exponential tails. The signature pairing equals $\rho$ and total demand is zero. Thus those perpendicular corrections give currents bounded by $C w_i/k^2$ on contact edges, with entropy amounts comparable to $\rho w_i/k^2$ and $w_i=(1+|t_i|)^{-L}$ for sufficiently large $L$. Between auxiliary groups use $w_i=1$. The two windows at distance of order $\rho$ on opposite sides of each crossing fit by the spacings just proved. The logarithmic crossing bound ensures $g$ is bounded below by a constant times $w_i$ there. Hence $O(1/(k^2\rho^2))$ channels per probe suffice for exact balances with $O(k)$ probes and $O(1/(k\rho^2))$ total modes.

Take $k=\lfloor c_2 N\rfloor$ and
$$
                   \rho=\max\{k^{-4},C_2/\sqrt{kM}\}.
$$
Take $C_2$ sufficiently large for the mode budget, then $c_2$ sufficiently small for the probe count and $\rho\le k^{-2}$ since $M\ge N^3$. This proves (1). Finally $R(K)\asymp e^{K/2}$ by (3), and $H(K)=O(N^{-\epsilon})$ requires $R(K)\gtrsim_\epsilon\log N$. Conversely $R(K)\ge4\log N$ suffices for $H(K)\le N^{-2}$. This gives the double-logarithmic threshold.

This is an AI-assisted mathematical derivation for independent review.
