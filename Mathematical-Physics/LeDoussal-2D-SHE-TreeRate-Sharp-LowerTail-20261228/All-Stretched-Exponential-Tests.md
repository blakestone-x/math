# Two-dimensional deterministic tree rate with stretched-exponential test tails: exact full phase diagram

Independently internally audited theorem. Extension of compact-test Eq(2.104) candidate. No stochastic LDP, KPZ/SHE probability-tail, pointwise stochastic observable, physical or experimental claim.

## Exact source and prior

P. Le Doussal, arXiv:2612.36338v1 (22 Dec 2026), Weak noise large deviations of the 2d stochastic heat equation, https://arxiv.org/abs/2612.36338 and https://arxiv.org/pdf/2612.36338v1. Deterministic tree variational problem Eq(2.34), (2.37), PDF p14, L² potential definition by approximation in Appendix B. Section 2.6.5 Eq(2.103) gives compact-test upper and Eq(2.104) conjectures exact compact-test lower tail. It explicitly cautions unbounded-support test might change the asymptotic. Section 3.3 PDF p34 lines3513–3523 specifically expects the leading lower asymptotics to be unaffected by Gaussian mollifier tails after acknowledging the compact-support result does not directly apply. Below the exact deterministic rate in fact has cubic order and a different coefficient for Gaussian test, so that expectation is false in the same variational definition (not an assertion about a stochastic LDP). Separate from parent compact-test conjecture proof.

Prior: author's compact-trial upper and Eq(2.100) inviscid parabolic shape; Lin–Tsai arXiv:2009.10787v2 §4.2.3, https://arxiv.org/pdf/2009.10787v2, Cameron–Martin/Jensen averaging over deterministic shifts with a parabolic shape in one-dimensional weak-noise variational lower bound; Kolokolov–Korshunov PRB78 (2008)024206 arXiv0805.0402 and PRE80 (2009)031107 earlier dimensional optimal-fluctuation physics; classical Schilder and bounded-continuous Varadhan Laplace principle. These mechanisms explicitly credited. Direct source-ID and conventional related queries in parent proof found no same exact 2d deterministic Gaussian or all-p result; live user repo source ID absent before parent derivation. Specialty indexed source-ID checks negative. Parent manuscript /agent_notes/LeDoussal-2D-WeakNoise-SHE-TreeRate-Conjecture-2-104-Exact-Matching-LowerTail-4PiOver3-Brownian-Entropy-Parabolic-Dilation-Universal-NearMinimizer-L2-Review-20261228.md gives direct full lower compact case; also notes source Eq(A.26) harmless cutoff derivative slip with repair used below. Further independent priority review required.

## 1. Exact theorem

Fix T>0, a>0, p>0, dimension d=2 and normalized final test
\[
 f_{a,p}(x)=C_{a,p}e^{-a|x|^p},\quad C_{a,p}^{-1}=\int e^{-a|x|^p}dx .
\]
For real \rho∈L²([0,T]×R²), let Z solve \partial_t Z=\frac12\Delta Z+\rho Z, Z(0)=1, using source Appendix B approximation. Write F_\rho=\int f_{a,p}(x)Z(T,x)dx and \phi_{a,p}(H)=\inf\{\frac12\|\rho\|_2^2:\log F_\rho=H\}. Then as h→∞:
\[
 \boxed{
 \phi_{a,p}(-h)\sim
 \begin{cases}
 \displaystyle\frac{\pi p^2}{2T(p+1)(p+2)}a^{-2/p}h^{\,2+2/p}, &0<p<2,\\[6pt]
 \displaystyle\frac{\pi}{3\,\operatorname{artanh}^2\sqrt{2aT/(1+2aT)}}h^3,&p=2,\\[6pt]
 \displaystyle\frac{4\pi}{3(1-2/p)^2}\frac{h^3}{(\log h)^2},&p>2 .
 \end{cases}}\tag{1}
\]
Each statement for fixed a,p,T. In particular source heat-kernel test f=k_\delta has a=1/(2δ), θ²=T/(T+δ), so its critical exact coefficient is π/[3 artanh²√(T/(T+δ))], with no logarithmic denominator in h. Compact-test coefficient 4π/3 is recovered by p→∞ in coefficients of last line only; no simultaneous limit asserted.

## 2. Common bounded-control and lower-bound tools

In backward time t∈[0,T] let P be standard Brownian motion started with probability density f_{a,p}. For Q≪P with finite relative entropy E(Q|P) and densities q_t, B_Q=\int_0^T\|q_t\|₂²dt finite, Gibbs/Feynman–Kac gives for any admissible H=-h
\[
 -\langle\rho(T-\cdot),q\rangle\ge h-E(Q|P),
 \quad \tfrac12\|\rho\|²\ge\frac{(h-E(Q|P))^2}{2B_Q}\quad\text{if }h>E(Q|P). \tag{2}
\]
For arbitrary L² potentials apply to bounded clips, then source Appendix B limit and L² inner products; all f_{a,p} are bounded and L¹∩L². A reference Brownian tilt specified by a new start density and deterministic Cameron–Martin shift depending on its start has entropy at most start KL plus mean \frac12\int |\dot\gamma|², by conditional entropy chain rule; same follows directly by conditional Cameron–Martin/Jensen. All shifts at fixed h are finite-energy. No assumption that objective minimizers exist.

For upper bounds it suffices to construct bounded controls with H≤−h and stated cost asymptotic. If H<−h, bounded-control Feynman–Kac gives continuity in scalar scaling s∈[0,1] of \log F_{s\rho} (dominated by e^{T\|\rho\|_\infty}), with H(0)=0. Some s gives exact H=-h by intermediate value and no larger norm, even if trial control signed.

## 3. Slow spatial test tails, 0<p<2

Put w_h(x)=(h-a|x|^p)_+, I_1=\int w_h, I_2=\int w_h², and use Q with start density q_h=w_h/I_1 and unchanged Brownian dynamics. Start KL
\[
 E(Q|P)=\int q_h\log q_h+a\int |x|^p q_h-\log C_{a,p}.
\]
The first integral O(\log h) by dilation (fixed scaled compact profile, entropy finite), hence h-E(Q|P)=\int q_h w_h+O(\log h)=I_2/I_1+O(\log h). Quotient is a positive constant times h by scaling. Young B_Q≤T\|q_h\|²=T I_2/I_1². Eq(2) yields \phi(-h)≥(1+o(1))I_2/(2T). Direct polar integration
\[
 I_2=2\pi a^{-2/p}h^{2+2/p}\int_0^1(1-u^p)^2u\,du
 =\frac{\pi p^2}{(p+1)(p+2)}a^{-2/p}h^{2+2/p}. \tag{3}
\]

Matching upper fix ε>0, h'=(1+ε)h, R=(h'/a)^{1/p}, time-independent trial \rho(t,x)=-w_{h'}(x)/T. Cost I_2(h')/(2T). Let G(y)=(1-|y|^p)_+, bounded uniformly continuous, ω(δ) its modulus. On Brownian increment event sup_{t≤T}|W_t|≤δ R, w_{h'}(X_0+W_t)≥w_{h'}(X_0)-h'ω(δ). Thus
\[
 F_\rho\le e^{h'\omega(\delta)}\int f_{a,p}e^{-w_{h'}}dx+
 \mathbb P(\sup_{t≤T}|W_t|>\delta R).
\]
Integral exp(−h'+O(\log h')): inside |x|≤R integrand C e^{-h'}, outside C e^{-a|x|^p}; polar substitution yields incomplete gamma tail O(e^{-h'} (h')^{2/p-1}) for large h'. Brownian sup probability ≤C_d exp(−c_d δ² R²/T) by coordinate reflection/Gaussian tail. Because p<2, R²/h→∞, so negative log of bad contribution divided by h→∞. Pick δ fixed small with (1+ε)(1−ω(δ))>1, hence H<-h for large h. Exact admissible by scalar adjustment §2; cost ≤I_2(h')/(2T). Send ε↓0, first line of (1).

## 4. Critical Gaussian spatial test tails, p=2

Define
\[
 \theta=\sqrt{\frac{2aT}{1+2aT}}\in(0,1),\quad L=\operatorname{artanh}\theta,\quad
 R^2=\frac{2T}{\theta L},\quad
 r(t)^2=R^2[1-\theta^2(1-t/T)^2],\quad 0≤t≤T.
\]
Positive smooth nondecreasing radius satisfies
\[
 r''=-K/r^3,\quad K=R^4\theta^2/T^2,\quad r'(0)=2a r(0),\quad r'(T)=0 .
\]
Differentiate r², using θ²/[T(1−θ²)]=2a. Set I=\int_0^T r(t)^{-2}dt=T L/(R²θ)=L²/2. Integration of (rr')'=(r')²−K/r² gives
\[
 A:=a r(0)^2+\tfrac12\int_0^T r'(t)^2dt=KI/2=1 \tag{4}
\]
by chosen R².

Use the same parabolic density η(y)=2/\pi(1-|y|²)_+, M=\mathbb E|Y|²=1/3, J=\|\eta\|²=4/(3π). Define Q_h path X_t=\sqrt h\,r(t)Y+W_t, Y∼η independent standard Brownian. Start density q_{0,h}=\eta_{\sqrt h r(0)}, notation η_u(x)=u^{-2}η(x/u), AC wrt Gaussian. Conditional on start, label Y determined, shift \sqrt h(r(t)-r(0))Y. Initial KL and Cameron–Martin give E(Q_h|P)≤hMA+O(\log h)=h/3+O(\log h). Indeed start entropy −log h+O(1), −log f=a|x|²−log C. At t, density \eta_{\sqrt h r(t)}*k_t gives B≤J I/h. Eq(2) yields
\[
 \phi_{a,2}(-h)\ge(1+o(1))\frac{2}{9JI}h³=(1+o(1))\frac{\pi}{3L²}h³. \tag{5}
\]

Matching upper define bounded continuous scaled trial
\[
 q(t,x)=r(t)^{-2}\eta(x/r(t)),\quad
 \lambda=\pi K/4=\pi/(2I),\quad V(t,x)=-\lambda q(t,x),
 \quad \rho_h(T-t,x)=h V(t,x/\sqrt h).
\]
Cost exactly \frac12 h³\lambda² J I=[π/(3L²)]h³. Show H(\rho_h)/h→−1: reference X_0 Gaussian density Ce^{-a|x|²}, scaled path X_t/\sqrt h has standard product LDP (Gaussian initial rate a|x|² and independent Schilder Brownian speed h) and continuous addition map. Good action a|\gamma(0)|²+\frac12\int|\dot\gamma|²dt for absolutely continuous finite-energy path, infinite otherwise. Because r positive bounded away0, η continuous bounded, functional \int V(t,\gamma(t))dt bounded continuous in uniform path topology. Bounded-continuous Varadhan Laplace principle yields
\[
 \lim h^{-1}\log F_{\rho_h}
 =-\inf_\gamma\left[a|\gamma(0)|²+\int_0^T(\tfrac12|\dot\gamma|²+\lambda q(t,\gamma(t)))dt\right]. \tag{6}
\]
This LDP is solely ordinary reference Brownian paths, not the source stochastic SHE.

Truncation gives
\[
 \lambda q(t,x)=\frac K{2r(t)^2}(1-|x|²/r(t)^2)_+
 \ge\frac K{2r(t)^2}-\frac K{2r(t)^4}|x|² .
\]
Completion square, using r''/r=−K/r⁴ and boundary r'(0)/r(0)=2a,r'(T)/r(T)=0:
\[
 a|\gamma(0)|²+\tfrac12\int_0^T (|\dot\gamma|²-K r^{-4}|\gamma|²)dt
 =\tfrac12\int_0^T|\dot\gamma-(r'/r)\gamma|²dt\ge0 .
\]
Expand squared norm and integrate by parts, valid for every finite-action path. Thus action in (6)≥KI/2=1. Equality attained for \gamma(t)=r(t)y with |y|≤1: truncation inequality and square exact. Infimum1. Replace h by h'=(1+ε)h to make H<-h eventually, scalar adjustment §2, cost ≤π/(3L²)(1+ε)³ h³. Send ε↓0, matching (5).

Coefficient fixed positive for a,T>0; in source Gaussian mollifier a=1/(2δ), different from compact-test h³/log²h prediction for every fixed δ>0. No statement δ→0 along h or stochastic probability.

## 5. Fast but unbounded test tails, p>2

Let κ=1−2/p>0, M=1/3, J=4/(3π). Define
\[
 R_{0,h}=(h/\log h)^{1/p},\quad c_h=\frac{4h}{\kappa\log h},\quad
 r_h(t)=\sqrt{R_{0,h}^2+2c_ht},\quad
 \Lambda_h=\log(1+2c_hT/R_{0,h}^2)\sim\kappa\log h .
\]
Take Q_h path X_t=r_h(t)Y+W_t, Y∼η independent Brownian. Start density η_{R_{0,h}} and deterministic shift conditional start. Initial KL O(R_{0,h}^p+\log h)=O(h/\log h+\log h)=o(h), since Y compact finite p-moment and entropy. Cameron–Martin cost M c_hΛ_h/4∼h/3. Occupation via Young
\[
 E(Q_h|P)\le h/3+o(h),\quad
 B_{Q_h}\le J\int_0^T r_h(t)^{-2}dt
 =\frac{J\Lambda_h}{2c_h}\sim\frac{\kappa²(\log h)^2}{6\pi h}.
\]
Eq(2) gives lower (4π/(3κ²)+o(1))h³/log²h.

Matching upper uses source Appendix A compact-trial profile with growing terminal radius, and uniformity checked explicitly. Fix ε>0, choose
\[
 A_h=2[((1+\varepsilon)h)/a]^{1/p},\quad
 b_h^2=\frac{8(1+2\varepsilon)h}{\kappa\log h},\quad
 \tau_1=A_h^2/b_h^2,\quad 0<\tau_0<T\ \text{fixed}.
\]
Then A_h=o(b_h), A_h→∞, τ1→0, L_b=log(τ0/τ1)∼κ log h. Construct source h_b(t,x) with actual A=A_h and b=b_h, with Θ cutoff as corrected in parent (§6): smooth nondecreasing equal to s below −1 and 0 above0, bounded first two derivatives (source impossible cap ≤1 not needed). Full history ≤0 and compactly supported in disk radius O(b), initial h_b=0, control \rho_b=\partial_t h_b-\frac12\Delta h_b-\frac12|\nabla h_b|² for Z=e^{h_b}. Time junctions continuous piecewise smooth, no singular temporal derivative. For fixed h bounded, compact spatial support; bounded-potential heat equation identifies Z by uniqueness.

Uniform action: source bulk similarity construction, inner (A.3) exact \rho, matching/outer continuation (A.8)–(A.25) depend on A only through lower time cutoff τ1; spatial integrals in z=radial radius/(b√τ) independent of A. Leading bulk π b^6 L_b/384 and errors O(b⁴L_b)+O(b²L_b log b)+O(b⁴). Last term remains uniform: corrected Θ transition −1≤h_b^♯≤0 has zero-level radius comparable b and slope comparable b, since outer G_out(z)=\frac14\log z+O(1) at large z and near-cusp bounded z forces τ comparable τ0. Thus area O(1), potential, gradient square and cutoff terms O(b²), squared cost O(b⁴), as detailed parent. Initial layer at fixed τ0 independent A, support area O(b²), h=O(b²), gradient O(b), Laplacian O(b²), cost O(b⁶).

Terminal layer freezes at τ1 for duration τ1. Before spatial cutoff at radius ~b, |\nabla h|≤C b²/A for radius≤A or matching shell and ≤C b²/radial radius for radius≥A. Hence ∫|\nabla h|⁴=O(b⁸/A²). Inner Δh=O(b²/A²) over area O(A²), matching/outer estimate (A.20)–(A.25) at fixed time gives ∫|Δh|²=O(b⁴ A^{-2}\log b): similarity Δh=τ1^{-1}(p'+p/z), area b²τ1, integral O(log b), so b²/τ1=b⁴/A². Θ transition contributes at most O(b⁴) to either integral: area O1, gradient O(b), Δ composition O(b²). Thus terminal action
\[
 O\left(\frac{A²}{b²}\left[\frac{b^8}{A²}+\frac{b^4\log b}{A²}+b^4\right]\right)
 =O(b^6+b²\log b+b²A²)=O(b^6+b²\log b)
\]
since A=o(b). All errors o(b⁶ L_b), L_b∼κ log h→∞. Leading total cost therefore
\[
 \tfrac12\|\rho_b\|²=(1+o(1))\frac{\pi b^6L_b}{384}
 =\left(\frac{4\pi(1+2\varepsilon)^3}{3\kappa^2}+o(1)\right)\frac{h³}{(\log h)^2}. \tag{7}
\]

Output: on final |x|≤A/2, source exact inner height (A.44)
\(h_b(T,x)=-b²L_b/8+b²(-1/4+|x|²/(4A²))≤-b²L_b/8\).
Outside ball Z≤1 since history ≤0. Thus
\[
 F_{\rho_b}\le e^{-b²L_b/8}+\int_{|x|>A/2}f_{a,p}(x)dx
 \le e^{-(1+2ε+o(1))h}+\exp(-(1+ε)h+O(\log h))<e^{-h}
\]
eventually by polar tail estimate. Scalar adjustment §2, send ε↓0 in (7), matching lower. This is why terminal patch radius must increase with h and changes logarithmic coefficient. Full all-p theorem follows.

## Scope

The Gaussian critical formula requires a different two-sided reference-path action, not compact-test expression with logarithm. p>2 coefficient reflects shorter logarithmic dilation interval from growing radius; p<2 from initial-test entropy and nearly static control at spatial scale larger than Brownian rare-displacement scale √h. Exact radial f_{a,p}, fixed T and f_i=1 only; no arbitrary tail-equivalent or anisotropic class asserted. Classical Schilder/Varadhan in §4 used only for Gaussian start and ordinary reference Brownian path, not stochastic SHE field. No device/physical claims. Independent mathematical/source audits passed; external priority remains provisional.
