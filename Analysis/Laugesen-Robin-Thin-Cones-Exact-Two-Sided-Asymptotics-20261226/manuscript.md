# Exact two-sided thin-cone asymptotics for perimeter-normalized Robin ground eigenvalues

26 December 2026. Companion to the Laugesen Conjecture D disproof, exact main manuscript SHA256 a660361cdc9a45fbc363ae9c095465845fa96d63e22147b50891530789287047. Independent mathematical and prior review required. This strengthens its two cone upper bounds to exact limits, without relying on any fixed-domain large-coupling asymptotics or perturbation premise.

## Statements

Let d≥2, ω_{d−1} denote unit-ball volume in R^{d−1}, and
\[
C_L=\{(x,y)\in\mathbb R\times\mathbb R^{d-1}:0<x<L,\ \|y\|<t_Lx\},\quad
t_L^{d-1}\omega_{d-1}L^d=d.
\]
Then |C_L|=1, t=t_L→0, surface S=S_L satisfies St=d(√(1+t²)+t)/L. For each fixed α∈R set β_L=α/S, so the scale-invariant functional under consideration equals λ₁(C_L;β_L). We prove
\[
\boxed{\begin{split}
\lim_{L\to∞}\frac{\lambda_1(C_L;β_L)}{L^2}&=-\frac{α^2}{d^2}, &&α<0,\\
\lambda_1(C_L;0)&=0, &&α=0,\\
\lim_{L\to∞}\lambda_1(C_L;β_L)&=\frac{d-1}{d}α, &&α>0 .
\end{split}}
\]
The negative regime is an exact leading singular asymptotic along a fixed total scaled coupling and vanishing cone angle, not fixed-domain β→−∞. The positive regime describes exact nonzero limit despite degeneracy of the domains. The main disproof and its explicit planar positive α interval remain unchanged.

## 1. Calibration identity

For a bounded Lipschitz domain D, a C¹ bounded real vector field F on its closure and u∈H¹(D), the divergence theorem (first for smooth u, then density and trace continuity) gives
\[
\begin{aligned}
q_β[u]&=\int_D |\nabla u-Fu|^2
-\int_D (\operatorname{div}F+|F|^2)|u|^2\\
&\quad+\int_{\partial D}(F\cdot\nu+β)|u|^2.
\end{aligned}
\]
For complex u the same identity uses the real-part cross term. In particular F·ν+β≥0 surface-a.e. yields
\[
q_β[u]\ge -\int_D (\operatorname{div}F+|F|^2)|u|^2.
\]
This is a standard completion-of-square / ground-state integration technique; originality not asserted for it.

## 2. Negative α: uniform lower calibration

Let α<0, b=|β_L| and k=b√(1+t²)/t. The main explicit trial e^{−kx} proved λ₁(C_L;β_L)≤−k², and k/L→|α|/d. We construct a lower test field matching this exactly to bounded additive error.

Choose any fixed C∞ cutoff χ:[0,1]→[0,1] with χ=0 on [0,1/2] and χ(1)=1, constant in neighborhoods of the two endpoints. In axial/transverse coordinates define
\[
F_x(x,y)=-k+(k+b)χ(x/L),\qquad
F_y(x,y)=(k+b)χ(x/L)\,y/x.
\]
Interpret the second component as zero for x≤L/2, smoothly across the cutoff; this avoids all singularity at apex. Each L gives a C¹ bounded vector field on closure, and on a neighborhood after trivial extension if desired.

On lateral boundary ||y||=t x the outward unit normal is ν=(-t,y/||y||)/√(1+t²). Substitution gives
\[
F\cdotν=\frac{-t[-k+(k+b)χ]+(k+b)χ t}{\sqrt{1+t²}}
=\frac{kt}{\sqrt{1+t²}}=b.
\]
On base x=L outward ν=(1,0), F·ν=−k+(k+b)=b. The apex and seam are surface-null. Thus F·ν+β_L=0 exactly.

Since k≥b and 0≤χ≤1, |F_x|≤k; also |F_y|≤(k+b)t≤2kt. Consequently |F|²≤k²+4k²t²=k²+4b²(1+t²). Direct divergence is
\[
\operatorname{div}F=(k+b)χ'(x/L)/L
+(d-1)(k+b)χ(x/L)/x.
\]
The second term vanishes before L/2, so the divergence is bounded above by C_d,χ(k+b)/L. By exact St, k/L=b√/(tL)=|α|√/[d(√+t)]≤|α|/d, and b≤k. For large L, t≤1 and β_L→0 (S∼const·L^{1/(d−1)}), hence divF+|F|²≤k²+C_{d,χ,α} uniformly. The calibration identity gives λ₁≥−k²−C_{d,χ,α}. Joined to the upper bound and k/L→|α|/d this proves the negative limit.

## 3. Positive α: positive slice bound

Let α>0, β=β_L>0 and g=β√(1+t²)>0. For a.e. x, the transverse slice is the (d−1)-ball B_{t x}; a smooth restriction of u satisfies the Robin bound there. We prove a simple fully explicit lower bound, avoiding any uniform perturbation or Bessel estimate. On the m-dimensional ball B_r for r>0 and g≥0, calibrate with W(y)=−(g/r)y. Its boundary normal product is W·ν=−g, its divergence is −m g/r, and |W|²≤g². Thus 
\[
\int_{B_r}|\nabla_y v|²+g\int_{\partial B_r}|v|²
\ge (m g/r-g²)\int_{B_r}|v|²
\]
by the calibration identity, for v∈H¹(B_r). The same holds for m=1 where boundary measure counts the two endpoints and W is scalar.

For smooth u on C_L, lateral surface integral exactly equals √(1+t²)∫₀ᴸ dx ∫_{∂B_{t x}} |u(x,y)|² dH^{d−2}(y) by the explicit cone parametrization. Base contribution is nonnegative; axial gradient term is nonnegative. Apply displayed slice inequality m=d−1 and r=t x≤tL, then integrate in x. This is justified for smooth u by Fubini and bounded integrands at each x>0; any singular lower coefficient can be replaced immediately by the finite uniform lower m g/(tL)−g². We obtain
\[
q_{β_L}[u]\ge \left(\frac{(d-1) g}{tL}-g²\right)\int_{C_L}|u|².
\]
By density of smooth functions on bounded Lipschitz cones and continuity of trace, this inequality extends to all H¹, so it is a genuine spectral lower bound. Since StL=d(√+t), and g→0, it gives liminf λ₁≥α(d−1)/d. Main manuscript's slow trial localized near the widest base gave limsup≤same. At α=0 the constant ground state is immediate. This proves all assertions.

## 4. Prior scope

Primary Laugesen arXiv:1905.07658 p9 Conj D is planar area-normalized first Robin eigenvalue with perimeter-scaled α. See directly Krejčiřík–Lotoreichik–Vu arXiv:2204.03235, §5.2 pp15–16, https://arxiv.org/pdf/2204.03235, DOI10.1007/s00245-023-10033-1: uses truncated attractive-sector ground states as trials for an equilateral **maximization** at fixed negative Robin parameter and area. Their Remark3.4 credits fixed-triangle large-negative-parameter corner asymptotics. This is important prior for the sector trial mechanism; our evolving-slope, vanishing β_L, fixed total scaled α regime is not a direct use of fixed-shape β→−∞. Our matching lower calibration applies globally to the whole truncated cone and both signs, with no asymptotic sector theorem needed. Bucur et al arXiv:2612.34539 Theorem A and Corollary B are fixed-perimeter maximization and fixed-volume weak unscaled negative parameter, different questions. Conventional exact title/ID/degenerate thin-cone and perimeter-scaled triangle searches found no matching two-sided limit. No settled priority or external acceptance. No claim that these limits are optimal positive-α infimum over all domains.