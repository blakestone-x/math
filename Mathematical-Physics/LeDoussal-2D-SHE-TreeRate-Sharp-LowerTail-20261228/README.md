# Exact matching lower bound for Le Doussal's two-dimensional tree-rate conjecture, and asymptotically optimal control profile

Independently internally audited deterministic mathematical theorem. The result is about the deterministic variational definition (2.37) of the tree-rate function. No stochastic weak-noise LDP, diagrammatic resummation, physical device, experimental, or stochastic tail theorem is inferred.

## 1. Exact source and prior

Pierre Le Doussal, *Weak noise large deviations of the 2d stochastic heat equation*, current arXiv:2612.36338v1 (22 December 2026), https://arxiv.org/abs/2612.36338 and https://arxiv.org/pdf/2612.36338v1. Exact deterministic rate definition Eq(2.37), PDF p14, with heat equation Eq(2.34), L² controls approximated via Appendix B. Section 2.6.5 PDF pp26–27 considers flat initial data and nonnegative compactly supported test function. Eq(2.103) is the author's proved sharp-direction upper bound via explicit trial in Appendix A, and Eq(2.104) explicitly conjectures saturation:
\[
 \phi_0(H)\sim \frac{4\pi}{3}\frac{|H|^3}{(\log|H|)^2},\qquad H\to-\infty .
\]
The source states that the matching variational lower bound remains open, and repeats it in the discussion PDF p35. We prove that matching lower bound independently below, and obtain global relative L² closeness for all asymptotically near-optimal controls. The author's leading constant, upper-direction construction and inviscid parabolic-profile prediction Eq(2.100) are explicitly credited.

Important methodological prior, not claimed new: Y. Lin, L.-C. Tsai, *Short time large deviations of the KPZ equation*, arXiv:2009.10787v2 (2021), https://arxiv.org/pdf/2009.10787v2 , CMP DOI10.1007/s00220-021-04050-w. Section 4.2.3 Eq(4.29)–(4.31) explicitly uses Cameron–Martin–Girsanov and Jensen, averaging over a family of deterministic path shifts with parabolic weight, to prove their one-dimensional narrow-wedge sharp lower variational bound. The present proof is a two-dimensional, flat-initial, fixed macroscopic test version with different one-sided marginal dilation law and logarithmic normalization. The exact entropy inequality used here is classical (see also Boué–Dupuis, Ann. Probab. 26 (1998), DOI10.1214/aop/1022855876). We do not claim either general method as new. I.V. Kolokolov, S.E. Korshunov, arXiv:0805.0402v2, Phys. Rev. B78 (2008) 024206, https://arxiv.org/abs/0805.0402 and PRE80 (2009) 031107, https://doi.org/10.1103/PhysRevE.80.031107, are earlier optimal-fluctuation computations; source explicitly credits its refs [40–42,49] for earlier inviscid theories and d=2 logarithmic divergence. Do not claim the first physics prediction of a marginal logarithm.

Direct live repository code search 2612.36338 returned zero before derivation. Source current unversioned page and v1 PDF directly checked; conventional exact source-ID/lower-bound and related variational prior searches plus indexed WRS/Hexagon/AI Proof Watch/LeftToSolve/Diderot/certXiv source-ID searches did not identify an intervening proof. The most directly relevant older rigorous method is Lin–Tsai cited above. This provisional search is not an exhaustive priority guarantee.

## 2. Setting and theorem

Let T>0 be fixed, f=f_f a nonnegative nonzero compactly supported test with finite positive integral F=\int f. Use the source class of tests (in particular the Appendix B L² testing convention for critical potentials; the proof's lower bound applies whenever the same Feynman–Kac approximation defines the observable). Let the initial datum f_i=1. For a real potential \rho∈L²([0,T]×R²), let Z_\rho solve
\[
 \partial_t Z=\tfrac12\Delta Z+\rho Z,\quad Z(0,x)=1
\]
in the source approximation convention and set H(\rho)=\log\int_{\mathbb R^2} f(x)Z_\rho(T,x)dx. Define
\[
 \phi_0(H)=\inf_{\rho:H(\rho)=H}\tfrac12\|\rho\|_2^2.
\]
For h→∞,
\[
 \boxed{\quad \lim_{h\to\infty}\frac{(\log h)^2}{h^3}\phi_0(-h)=\frac{4\pi}{3}.\quad}\tag{T}
\]
The upper direction is the author's Eq(2.103)/Appendix A; a harmless literal smoothing-cutoff repair is described in §7 below. The lower direction is new candidate mathematics.

Moreover if \rho_h is any family of admissible potentials at H=-h with costs (4π/3+o(1))h³/(\log h)², define
\[
 c_h=\frac{4h}{\log h},\qquad
 \eta(y)=\frac2\pi(1-|y|^2)_+,\qquad
 R_h(t)=\sqrt{2c_ht},
\]
and in backward elapsed time t∈[0,T] use
\[
 D_h(t,x)=\mathbf1_{\{t\ge1/c_h\}}R_h(t)^{-2}\eta(x/R_h(t)).
\]
Then every such near-optimal family satisfies
\[
 \boxed{\quad
 \left\|\rho_h(T-\cdot,\cdot)+\frac{4\pi h^2}{(\log h)^2}\,D_h\right\|_{L^2([0,T]\times\mathbb R^2)}
 =o\!\left(\frac{h^{3/2}}{\log h}\right).\quad}\tag{S}
\]
This is a relative L² statement for the whole control on spacetime. It proves leading-L² rigidity toward the collapsing parabolic profile of the source in this specific marginal setting; no pointwise-in-time profile, pointwise density convergence, NLS minimizer existence, or stochastic optimal history is claimed. The artificial small-time cutoff 1/c_h may be replaced by any fixed positive multiple of 1/c_h with unchanged error order, by an O(1/c_h) squared-norm difference before scaling. The profile need not match the small final boundary layer in pointwise or microscopic sense.

## 3. Classical entropy lower bound, valid for arbitrary controls

Work backward from the test function, with reference law P of a d=2 standard Brownian path X_t, 0≤t≤T, starting with normalized density f/F, generator (1/2)Δ. For bounded measurable potential \rho, Feynman–Kac and flat initial condition give
\[
 H(\rho)=\log F+\log\mathbb E_P\exp\!\left(\int_0^T\rho(T-t,X_t)dt\right).
\]
If a path law Q has finite relative entropy E(Q|P) and time marginals q_t(x)dx, the standard Gibbs/Jensen inequality gives
\[
 H(\rho)\ge \log F+\int_0^T\!\!\int_{\mathbb R^2}\rho(T-t,x)q_t(x)\,dx\,dt-E(Q|P). \tag{3.1}
\]
Proof for bounded \rho: write Y=\int \rho(T-t,X_t)dt. Then \mathbb E_P e^Y≥\mathbb E_Q[e^Y/(dQ/dP)] and log Jensen yields \mathbb E_Q Y-E(Q|P). The RN derivative is positive Q-a.s. and finite relative entropy makes the log integrable under Q (its negative part bounded in integral by the standard x log x estimate). If Q is characterized with q∈L² spacetime, the same inequality holds for the source arbitrary real L² controls: use clipped bounded potentials \rho_k=(\rho∧k)∨(-k), converging strongly in L²; the RHS converges by Cauchy–Schwarz, and the source Appendix B defines the observable by limit of exactly those clips, finite when the constraint is satisfied. The log converges because its target is positive e^{-h}. No assumption of sign, smoothness, Euler–Lagrange stationarity or existence of a minimizer is needed.

Let B_Q=\int_0^T\|q_t\|_2²dt. Then for any admissible H=-h, (3.1) implies
\[
 -\langle \rho(T-\cdot),q\rangle \ge h+\log F-E(Q|P).
\]
Whenever the right side is positive,
\[
 \tfrac12\|\rho\|_2^2\ge
 \frac{(h+\log F-E(Q|P))^2}{2B_Q}. \tag{3.2}
\]
This reduces the conjectured lower asymptotic to a suitable freely chosen family Q.

## 4. An explicit reference-path tilt at the logarithmic scale

Choose once a bounded probability density q_0 with bounded support, q_0≪f/F, and D_0=E(q_0|f/F)<∞. For example choose a bounded region on which f is finite, positive and bounded above and below, with positive f-mass (exists by partitioning a positive-integral measurable f into such sets), and condition the normalized f/F on it. Then q_0 is bounded and D_0 simply the negative logarithm of that set's reference probability. This does not assume any open positivity region or smoothness of f.

Independently choose a fixed random label Y in R² with probability density
\[
 \eta(y)=\frac2\pi(1-|y|^2)_+ .
\]
Direct polar integration gives its second moment M and squared L² norm J:
\[
 M=\int |y|^2\eta(y)dy=\frac13,\qquad J=\int \eta(y)^2dy=\frac{4}{3\pi},\qquad MJ=\frac4{9\pi}. \tag{4.1}
\]
The product is the sharp shape product among densities with finite moment (one may show by projection onto nonnegative quadratic truncations), but no optimal-shape variational result is needed here: this single explicit density suffices. It is not required to have finite Fisher information, because the construction uses a random deterministic shift rather than score drift.

For c>0 set
\[
 r_c(t)=\sqrt{1+2ct},\quad u_c(t)=r_c(t)-1 .
\]
Define Q_c as the law of
\[
 X_t=X_0+W_t+u_c(t)Y ,
\]
where X_0∼q_0, W standard independent Brownian motion starting at zero and independent Y∼η. Thus the drift conditional on Y is the deterministic Cameron–Martin derivative u_c'(t)Y; it is square-integrable for every fixed c. To justify relative entropy, augment the reference space by the independent Y with law η. Change the initial X_0 density from f/F to q_0 and conditionally tilt Brownian paths by the deterministic shift u_c(t)Y. On the augmented space relative entropy equals D_0+(1/2)M\int u_c'(t)^2dt by the Cameron–Martin formula and the chain rule. Projection to the path space cannot increase relative entropy, giving
\[
 E(Q_c|P)\le E_c:=D_0+\frac{Mc}{4}\log(1+2cT). \tag{4.2}
\]
One may alternatively apply the Cameron–Martin/Jensen inequality separately for each label and average, exactly the general strategy already used in Lin–Tsai §4.2.3. There is no stochastic differential equation with singular drift, no unproved change of filtration, and no approximation of the parabolic cutoff.

For t>0 the path density is
\[
 q_{c,t}=q_0*k_t*\eta_{u_c(t)},\quad 
 k_t(x)=(2\pi t)^{-1}e^{-|x|²/(2t)},\quad
 \eta_u(x)=u^{-2}\eta(x/u).
\]
Since all convolution factors have mass one, Young's inequalities give
\[
 \|q_{c,t}\|_2²\le\min(\|q_0\|_2²,J/u_c(t)^2).
\]
Change variable u=u_c(t), so dt=(u+1)du/c, upper limit U_c=√(1+2cT)−1. For c large U_c>1. On 0≤u≤1 integrate the first bound and on 1≤u≤U_c the second:
\[
 B_c:=\int_0^T\|q_{c,t}\|_2²dt
 \le\frac{3\|q_0\|_2²}{2c}+
 \frac Jc(\log U_c+1-U_c^{-1})
 =\frac{J}{2c}\log c+O_{q_0,T}(1/c). \tag{4.3}
\]
Every step is exact for fixed c and joint start/diffusion; the leading term results from the broad interval of dilations, not a singular endpoint approximation.

Set c=c_h=4h/(\log h) (h>1). By (4.1)–(4.3),
\[
 E_{c_h}=(1+o(1))h/3,\qquad
 B_{c_h}\le(1+o(1))\frac{(\log h)^2}{6\pi h}. \tag{4.4}
\]
Since log F is fixed, substitute the *upper bounds* for entropy and B into (3.2); the numerator is positive for large h, so the directions are correct:
\[
 \tfrac12\|\rho\|_2^2
 \ge \frac{(2h/3+o(h))^2}{2(1+o(1))(\log h)^2/(6\pi h)}
 =\left(\frac{4\pi}{3}+o(1)\right)\frac{h^3}{(\log h)^2}.
\]
The error is independent of the tested admissible potential \rho, because Q_{c_h} was chosen without \rho. Taking infimum proves the exact matching lower direction of (T). This is the full Eq(2.104) asymptotic when combined with the author's upper (2.103), not the stochastic PDE LDP the author separately leaves conjectural.

## 5. Tight occupation asymptotics and near-minimizer rigidity

For the control profile theorem strengthen (4.3) to
\[
 B_c\sim \frac J{2c}\log c. \tag{5.1}
\]
The distribution \mu_t of X_0+W_t is uniformly tight for 0≤t≤T, indeed has bounded second moment by bounded support of q_0. For u>0, \|q_0*k_t*\eta_u-\eta_u\|₂ equals u^{-1}\|\mu_{t,u}*\eta-\eta\|₂, where \mu_{t,u} is the law of (X_0+W_t)/u. By Minkowski and continuity of translations in L², \sup_{t≤T,u≥M}\|\mu_{t,u}*\eta-\eta\|₂→0 as M→∞: split the expectation on small shifts, and bound large shifts by 2\|\eta\|₂ times their uniformly vanishing probability. Hence for u≥M the scaled density has L² norm ≥u^{-1}(\sqrt J-\epsilon_M), with \epsilon_M→0. Integrating on M≤u≤U_c gives liminf B_c/(log c/(2c))≥(\sqrt J-\epsilon_M)², then M→∞ and (4.3) gives (5.1).

Let q_h be the time-space function q_{c_h,t}(x). If admissible \rho_h has cost (4π/3+o(1))h³/(log h)², then
\[
 \|\rho_h\|_2²=(8\pi/3+o(1))h³/(\log h)^2,\quad
 B_{c_h}=(1+o(1))(\log h)^2/(6\pi h).
\]
By (3.1), (4.2), \(-\langle\rho_h(T-\cdot),q_h\rangle\ge 2h/3+o(h)\); by Cauchy–Schwarz it is ≤\|\rho_h\|₂\sqrt{B_{c_h}}=2h/3+o(h). Thus equality holds at leading order in the Hilbert-space estimate. Define a_h=(2h/3)/B_{c_h}∼4π h²/(\log h)^2. Expanding the squared norm gives
\[
 \|\rho_h(T-\cdot)+a_hq_h\|_2²
 =\|\rho_h\|_2²+a_h²B_{c_h}+2a_h\langle\rho_h(T-\cdot),q_h\rangle
 =o(h^3/(\log h)^2).
 \tag{5.2}
\]
For the simpler similarity shape D_h from §2, we have
\[
 \int_0^T\|q_{c,t}-\mathbf1_{\{t\ge1/c\}}\eta_{\sqrt{2ct}}\|_2²dt
 =o(\log c/c). \tag{5.3}
\]
To verify, fix M≥2. The part u_c(t)≤M has t≤[(M+1)^2−1]/(2c). Its q_c squared integral is O_M(1/c) by bounded q_0 density; the truncated similarity squared integral is at most J/(2c)\int_{1/c}^{C_M/c}dt/t=O_M(1/c). On u≥M, the convolution error relative to u^{-1} is ≤\epsilon_M as just proved, while
\[
 \frac{\sqrt{2ct}}{u}=\sqrt{1+2/u}\to1
\]
uniformly as M→∞. Strong L² continuity of the dilation map about scale 1 (by approximation by continuous compact functions, or directly for η) gives \|\eta_u-\eta_{\sqrt{2ct}}\|₂≤u^{-1}\epsilon'_M with \epsilon'_M→0. Squaring and integrating this upper bound over u≥M costs ≤(\epsilon_M+\epsilon'_M)^2(\log c/(2c)+O_M(1/c)). Send first c→∞ then M→∞. This proves (5.3). In particular \|D_h\|₂²∼B_{c_h}. Combine (5.2), (5.3), and a_h∼4π h²/(\log h)^2 to obtain (S).

In the inner t-range t≫1/c_h the displayed comparison template for negative control reads
\[
 -\frac{4\pi h^2}{(\log h)^2}D_h(t,x)
 =-\frac{h}{t\log h}
 \left(1-\frac{|x|^2}{8ht/\log h}\right)_+
\]
for t≥1/c_h, exactly the source parabolic scale in Eq(2.100) with b²∼8h/\log h. The proven norm is the natural L² action norm, not an assertion of equality at each t,x.

## 6. Source upper direction and literal cutoff detail

The author's Appendix A explicitly constructs \rho_b with H_b continuous ranging through every sufficiently negative H and asymptotics
\[
 H_b=-(b²/8)L_b+O(b²),\quad
 \tfrac12\|\rho_b\|₂²=(\pi b^6/384)L_b(1+o(1)),\quad
 L_b=\log b²+O(1)\sim\log|H_b|.
\]
Substitution gives its (2.103), exactly 4π/3. Direct Appendix A pp37–42 checked: inner formula (A.3)–(A.5), outer HJ continuation and smoothing (A.8)–(A.25), compact cutoff (A.26)–(A.31), initial/terminal layers (A.32)–(A.43), height formula (A.44)–(A.52).

One literal technical slip in (A.26): no smooth Θ can satisfy Θ(s)=s for s≤−1, Θ(s)=0 for s≥0 and 0≤Θ'≤1, since integrating derivative over [−1,0] yields 1 on a length-one interval, forcing Θ' identically1 there, incompatible with smooth endpoint at 0. It is harmless: choose instead any smooth nondecreasing Θ with those same exterior values and uniformly bounded derivative and second derivative, allowing Θ' to exceed 1 in the transition. Such function follows by integrating a smooth nonnegative derivative on [−1,0] equal to1 near −1, 0 near0 and increasing its interior bump to make integral1; extend by s and 0. This leaves the height unchanged on source final-test support (inner h≪−1), source initial/terminal regularity, and all leading costs unchanged. To see the one extra possible term, in the transition annulus −1≤h_b^♯≤0, derivative Θ' merely bounded by a fixed C, not1; (A.29) already shows the added term bounded by C|\nabla h|²=O(b²) there. The original \rho_b^♯ in the same transition is O(b²) uniformly: the source level geometry gives r comparable b (not just bounded above), because for outer z≥1, G_out(z)=\frac14\log(2z)+O(1) at large z and on the near-cusp compact z region the level relation forces τ comparable τ0; the inner possibility requires τ near τ0 and z near1. At r comparable b and z≥2 the outer Hamilton–Jacobi part cancels and (A.20) has remaining \tau^{-1}(p'_-(z)+p_-(z)/z)=O(\tau^{-1} z^{-2})=O(1). On z≤2 the level relation bounds τ away from zero, the regularized (A.21) gives p'_b=O(b) in the matching strip δ_b=b^{-2}, and other derivatives are O(b²) or smaller. Thus the altered multiplication by Θ' contributes at most O(b⁴) to squared cost, since the transition area is O(1) uniformly (r∼b, radial height slope ∼b there, as in (A.29)–(A.30)). Cauchy–Schwarz cross terms on this *same* transition region are also O(b⁴). Off that region Θ' is exactly 1 or0, so no leading coefficient change. If cutoff clips the tiny inner boundary strip at initial time, the lost cost is bounded by the same O(b⁴). All other author estimates remain because only a fixed bounded smooth composition is changed; terminal height exact formula remains, hence continuity and every sufficiently negative H still follow from (A.46). The typo correction is not a claim that the source upper directional estimate is false.

Combining corrected author upper with our bound proves (T). For every h where source trial produces H=-h, its cost has leading optimum so (S) also describes it in the natural relative norm.

## 7. Limits and exclusions

The new lower proof relies only on deterministic Feynman–Kac and classical entropy / Cameron–Martin plus an explicitly chosen expanding parabolic-label law, at fixed T and fixed macroscopic f. It is insensitive to f in the allowed class because initial conditioning costs O(1); the **upper** direction explicitly uses compact support as in the source. We do not extend total equality to arbitrary unbounded-support tests, pointwise testing, simultaneous T or mollifier limits, nonflat initial data, any chaos-tree reduction, the process LDP at criticality, or actual probabilities of the stochastic SHE/KPZ. No optimizer existence is needed or proven. The strong rigidity is only for sequences whose costs attain the leading asymptotic rate. Independent mathematical/source audit passed, with specialist prior screening; external priority remains provisional.


## 8. Sharp second logarithmic term
The same independently checked lower bound gives a slightly sharper two-sided asymptotic. Let L=log h−loglog h and choose c=4h/L instead of 4h/log h. Then log c=L+O(1), so equations (4.2)–(4.3) imply E_c≤h/3+O(h/L) and B_c≤L²/(6πh)(1+O(1/L)). Equation (3.2) therefore gives the lower bound (4π/3)h³/L²(1−O(1/L)). The source A.43, A.49–A.50 explicitly give L_b=L+O(1), b²=8h/L_b(1+O(1/L_b)) and relative cost remainder O(1/L_b); the cutoff correction above is smaller. Hence the upper matches and

phi_0(−h)=(4π/3) h³/(log h−loglog h+O(1))².

Equivalently, the normalized action is 1+2 loglog h/log h+O(1/log h). No limit for the bounded denominator shift is claimed. This refinement is also confined to the deterministic compact-test class.
