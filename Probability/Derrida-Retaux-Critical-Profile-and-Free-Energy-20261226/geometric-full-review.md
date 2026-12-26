# Review of the geometric-tree phase extension

26 December 2026. I checked the extension in geometricwindow-full.tex and compared it with my unit-spacing calculation and the alternative finite-depth generating function argument in geom-phase.tex. This is an analytic review, with no formalization or claim of literature priority.

## Recursion, compactness and identification

For $d>0$ the scaled conditional variable has pgf $(d/s)z/(1-(1-d/s)z)$ in units of $d$. Substitution in the geometric offspring pgf gives a conditional mean $s'=s+(m-1)u$ before the decrement, with ordinary mean $mu$. A surviving input exceeds $1/d$ grid steps with conditional probability $(1-d/s')^{1/d}$. For $d=0$ the Laplace transform gives the same update with the exponential survival factor. This verifies the extension to $s_0=d$ when $d>0$. The first positive update has $s'>d$ and all later formulas are internal.

If $s_0\ge\sigma$, every strictly positive mean puts the orbit above $\sigma$ in one step, and geometric growth of $u$ then gives positive energy. Thus interior criticality necessarily gives $s_0<\sigma$, enough for the finite-tilt argument. The sufficient range in the statement works for every admissible spacing. The argument at a critical point with conditional mean strictly below $\sigma$ uses an intermediate $s_*$ strictly above the limiting conditional mean and the resulting convergent geometric series. This rules out such a critical trajectory. The right-endpoint identity also bounds $s_j$ by a constant plus a constant times $u_j$ for each fixed $m,d$, so the fourth-moment hypothesis holds. The ordering of complete trajectories follows from the strict amplification of opposite coordinate gaps in backward time and the strict increase of the ratio of ordered means in forward time.

## Derivatives and variance

The joint law of one child pair reweighted by $\exp(-r W/m)$ has normalizer $(1+r/m)^{-1}$. For a geometric number of children the reweighted mean number is therefore $(m+r)/(1+r)$. The conditional mean under this tilt can be recovered from the ordinary first and second moments by $s=(d+\mathbb E X^2/\mathbb E X)/2$ at positive mean. This identity also handles possible atoms at zero in the continuous family. At $r=0$, differentiating the tilted mean gives $\dot U_i=U_i-\mathbb E[WB_i]$. Since $\operatorname{Var}(W)=1$, the variance of $B_i-f_iW$ is exactly
$$
 (2C_i-d)f_i+(U_i-f_i)(2(S_i-U_i)+U_i-f_i-d).
$$

Direct differentiation of $m(r)U_i(r/m)$ gives $C_i-S_{i+1}$ and differentiating the conditional mean gives $E_{i+1}=(E_i+(m-1)C_i)/m$. Together these verify both lines of the recurrence. In backward time, the ratio of successive means tends to one and the estimate $|\dot S_i|=O(U_i^{-1/2})$ is sufficient to eliminate the homogeneous term for $E_i$. In forward time let $s=S_{i+1}$ and $e_i=S_i-U_i$. Then $mU_i=s-e_i$, and
$$
 s(1-\psi(s)-(s-e_i)\psi'(s))=O((1+e_i)/s)
$$
uniformly in $d$ for $s\ge2$, by the two Taylor expansions in the proof. Together with $0\le e_{i+1}-e_i\le1$, this verifies the claimed summable bound and the variance formula.

For $d=1$, $\psi(s)=1-1/s$ and the last term of the recurrence for $C_{i+1}$ is $e_i/S_{i+1}$. This agrees exactly with the earlier unit-grid calculation. The separate finite-depth argument using $s^{Z_i}$ gives the same covariance because $\mathbb E[W\mid X_i,Z_i]=Z_i/m^i$ for independent leaf inputs and future tree growth. The finite-depth variance using $FZ_i$ instead of $Fm^i W$ differs after normalization by exactly $F$, which vanishes here.

## Uniformity across spacings

The set $\{0\}\cup\{1/b:b\in\mathbb N\}$ is compact. The estimates $\sigma-d\le1/\log m$ and $\psi(2)\ge1/2$ hold uniformly, the latter by the Bernoulli inequality. At $0<d\le1/2$, $\psi'(s)\le e^{-1/(2s)}/s^2$ handles the corner $d,s\to0$. At positive limiting spacing a convergent sequence of spacings is eventually constant. In particular the passage to the derivative limit at $s=\bar d+y$ for fixed $f>0$ is internal. When $f=m^{-1/2}$ the derivative term vanishes by its uniform bound and $y=0$.

The area bound gives uniform boundedness of $S_0$, hence $U_{-1}=O(1/m)$. A strict positive gap between $S_{-1}$ and $\bar d$ would make the integral lower bound for $U_{-1}$ bounded below by a positive constant, since the integrand is bounded below on a compact subinterval above $\bar d$. This proves $S_{-1}\to\bar d$. For earlier steps $mU_i=o(1)$ uniformly. The recursion and the averaging relation for $E$ now give $C_{-1},E_0\to\bar d$. At the transition $mU_{-1}\to y$ with $y\psi_{\bar d}(\bar d+y)=\lim f$. Inserting these values gives
$$
 C_0\longrightarrow \bar d+y(1-\psi_{\bar d}(\bar d+y))-y^2\psi_{\bar d}'(\bar d+y)
$$
when $y>0$. The remaining increment bound is summable uniformly because $mf\to\infty$ in both regimes. Thus the stated uniform phase limits follow. In particular at $d=1$ the excess above one is $2y/(1+y)^2$ with $f=y^2/(1+y)$, matching both previous arguments. For fixed $f>0$ the displayed excess in the general formula is continuous in the allowed $d$ and everywhere strictly positive, so its compact minimum is positive.

I found no mathematical gap in the extension. The hypotheses remain sufficient for the subsequent phase-aligned parameter correction proof since $s_0<\sigma$ and the limiting orbit is strictly interior.
