# Removing both logarithmic losses from the two-dimensional SHE tree-rate upper tail

Blake Stone — January 1, 2027

## Abstract

We prove that the deterministic tree-rate variational function in Le Doussal's two-dimensional weak-noise stochastic heat equation theory obeys
\[
 \phi_0(H)=c_{\mathrm{gd}}H+O(1),\qquad H\to+\infty,
\]
where \(c_{\mathrm{gd}}\) is the mass of the two-dimensional Townes ground state in the source's normalization. This removes both logarithmic errors in the published bounds (2.86), proving the absence of a logarithmic correction predicted in (2.89), and establishes finiteness at the previously undecided critical positive conjugate parameter \(\chi_0(c_{\mathrm{gd}})\). We do not prove convergence of the order-one term or the conjectured \(O(1/H)\) remainder.

Two distinct mechanisms give the two bounds. A sharper inhomogeneous Gronwall estimate uses the exact exponential damping of the source term to remove its artificial \(\sqrt{S}\) prefactor. For the other direction, a time-dependent concentrating Townes potential is tested against a ground-state-transformed diffusion with changing spatial scale. An exact scalar gauge identity cancels the leading entropy terms and leaves only bounded endpoint contributions and a nonnegative scale-curvature term. This constructs an admissible family attaining the sharp linear cost to within a constant, without assuming existence of an optimal control or solving the formal modulation equations. The theorem holds for any fixed nonzero bounded nonnegative initial function and any fixed nonzero nonnegative integrable square-integrable final test function, even when the source's positivity-overlap condition is absent.

## 1. Exact problem and scope

Fix \(T>0\), a bounded measurable nonnegative initial function \(f_{\mathrm{i}}\) on \(\mathbb R^2\), nonzero as an \(L^\infty\) element, and a nonnegative \(f_{\mathrm{f}}\in L^1\cap L^2(\mathbb R^2)\), nonzero as an \(L^1\) element. Let \(\rho\) be a real spacetime control in \(L^2([0,T]\times\mathbb R^2)\). Write \(Z_\rho(t,x)\) for the controlled deterministic heat evolution
\[
 \partial_t Z_\rho=\tfrac12\Delta Z_\rho+\rho Z_\rho,\qquad
 Z_\rho(0,x)=f_{\mathrm{i}}(x),
\]
and
\[
 \mathcal Z(\rho)=\int_{\mathbb R^2} f_{\mathrm{f}}(x)Z_\rho(T,x)\,dx,\qquad
 S(\rho)=\tfrac12\int_0^T\int_{\mathbb R^2}\rho(t,x)^2\,dx\,dt .
 \tag{1}
\]
For general critical \(L^2\) controls the solution is understood in exactly the source's approximation and Feynman–Kac sense: bounded clipped controls first, followed by the limit described in [1, Appendix B, equation (B.1)]. Define the source's variational functions
\[
 \phi_0(H)=\inf\{S(\rho):\mathcal Z(\rho)=e^H\},
 \qquad
 \chi_0(s)=\sup_\rho\{s\log\mathcal Z(\rho)-S(\rho)\}.
 \tag{2}
\]
The tested value is positive even for signed finite-action controls: under Brownian motion with initial density \(f_{\mathrm f}/\|f_{\mathrm f}\|_1\), the time marginals have uniformly bounded \(L^2\) norm, so the expected path integral of the absolute value of the reversed control is finite by spacetime Cauchy--Schwarz. The source's bounded-clipping Feynman--Kac limit is therefore a finite positive weight almost surely, with an integrable positive upper envelope from Appendix B. The terminal event where \(f_{\mathrm i}>0\) has positive probability by the positive free heat kernel. The free height \(H_c=\log\mathcal Z(0)\) is finite because \(f_{\mathrm{i}}\) is bounded, \(f_{\mathrm{f}}\) integrable, and the heat kernel is strictly positive for \(T>0\): its convolution with a nonzero nonnegative \(f_{\mathrm{i}}\) is positive everywhere.

Let \(R\) be the positive radial Townes ground state in the source's normalization
\[
 \tfrac12\Delta R=R-R^3,\qquad
 c=\int_{\mathbb R^2}R^2=c_{\mathrm{gd}}.
 \tag{3}
\]

**Theorem 1.** There exist finite constants \(C_-,C_+\), depending on the fixed data and \(T\), such that
\[
 cH-C_-\le \phi_0(H)\le cH+C_+,\qquad H\to+\infty .
 \tag{4}
\]
More precisely the lower bound holds for every admissible \(H\), and the upper bound holds for all sufficiently large real \(H\). Furthermore
\[
 \chi_0(c)<\infty,\qquad
 \chi_0(s)<\infty\ \ (0\le s<c),\qquad
 \chi_0(s)=+\infty\ \ (s>c).
 \tag{5}
\]
In fact there is the explicit uniform estimate
\[
 \mathcal Z(\rho)
 \le \|f_{\mathrm{i}}\|_\infty
  \left[\|f_{\mathrm{f}}\|_1
       +\sqrt{cT}\|f_{\mathrm{f}}\|_2
             \sqrt{e^{2S(\rho)/c}-1}\right].
 \tag{6}
\]

Le Doussal [1, arXiv:2612.36338v1] defines exactly (1)–(2) in equations (2.34)–(2.37), with the half-Laplacian convention in dimension two. For flat initial data and appropriate final data, the source proves its upper-tail bounds (2.73), (2.85)–(2.86) with losses \(O(\log H)\), then conjectures in (2.89) a stronger \(cH+B+O(1/H)\) expansion. In the paragraph after (2.90) it explicitly leaves the borderline \(s=c\) undecided. The contribution here is to prove both bounded-error sides of this conjectural picture and decide the critical conjugate-domain endpoint. The existence of a limiting intercept \(B\), a \(1/H\) remainder, and the source's predicted optimal modulation shape are not established.

This is a theorem about the deterministic control problem (2). None of the source's proposed stochastic weak-noise large-deviation principles, diagrammatic reductions or physical interpretations is assumed or asserted to follow unconditionally from it.

## 2. Sharp lower bound by a weighted Gronwall inequality

We first strengthen the source's upper estimate on the controlled heat value. For bounded \(L^2\) control and flat initial data \(1\), write \(w(t)=Z_\rho(t)-1\). It has zero initial condition and solves
\[
 \partial_t w=\tfrac12\Delta w+\rho w+\rho.
 \tag{7}
\]
The sharp two-dimensional Gagliardo–Nirenberg inequality in the normalization (3) is
\[
 \|v\|_4^4\le c^{-1}\|v\|_2^2\|\nabla v\|_2^2 .
\]
As in [1, equations (2.74)–(2.75)], completing the square gives for arbitrary real \(q\in L^2(\mathbb R^2)\)
\[
 \langle v,(\tfrac12\Delta+q)v\rangle
 \le \frac{\|q\|_2^2}{2c}\|v\|_2^2.
 \tag{8}
\]
The usual \(L^2\) energy inequality applied to (7), or its regularized norm \((\|w\|_2^2+\epsilon^2)^{1/2}\) followed by \(\epsilon\downarrow0\), yields the source's scalar inequality
\[
 r'(t)\le a(t)r(t)+b(t),\quad r(0)=0,\quad
 r(t)=\|w(t)\|_2,\quad b(t)=\|\rho(t)\|_2,\quad a(t)=b(t)^2/(2c).
 \tag{9}
\]
These energy manipulations can first be performed for smooth compactly supported spacetime controls and passed to bounded \(L^2\) controls by standard mild-solution approximation, or one may directly use the source's derived inequality (2.79). No additional regularity of a general finite-action control is required in the final estimate.

Put \(A(t)=\int_0^t a(u)\,du\). The key is not to discard the early-time damping in the inhomogeneous Gronwall estimate from (9). Keep it exactly:
\[
 r(T)\le e^{A(T)}\int_0^T b(t)e^{-A(t)}\,dt .
\]
Cauchy–Schwarz now gives
\[
 \left(\int_0^T b(t)e^{-A(t)}\,dt\right)^2
 \le T\int_0^T b(t)^2e^{-2A(t)}dt
 = cT(1-e^{-2A(T)}),
 \tag{10}
\]
because \(b^2=2ca\). Since \(A(T)=S(\rho)/c\),
\[
 \|Z_\rho(T)-1\|_2
 \le \sqrt{cT}\sqrt{e^{2S(\rho)/c}-1}.
 \tag{11}
\]
This replaces the source's estimate (2.80), whose prefactor \(\sqrt{2TS(\rho)}\) produced the lower logarithmic loss in (2.85).

For general \(\rho\in L^2\), clip it at \(\pm n\); its clipped action is at most \(S(\rho)\), and the tested heat values converge in the source's definition [1, Appendix B]. Estimate (11) for the bounded controls and the Cauchy–Schwarz estimate against \(f_{\mathrm{f}}\in L^2\) pass to the limit. For general bounded nonnegative \(f_{\mathrm{i}}\), positive Feynman–Kac weights give
\(
 Z_\rho[f_{\mathrm{i}}]\le\|f_{\mathrm{i}}\|_\infty Z_\rho[1]
\),
also by clipping. Combining this with (11) proves (6).

Define \(C_0=\|f_{\mathrm{i}}\|_\infty(\|f_{\mathrm{f}}\|_1+\sqrt{cT}\|f_{\mathrm{f}}\|_2)>0\). From (6),
\[
 \log\mathcal Z(\rho)\le S(\rho)/c+\log C_0 .
 \tag{12}
\]
Thus every control at exact height \(H\) has \(S(\rho)\ge cH-c\log C_0\), proving the lower bound of (4). Also
\(\chi_0(c)\le c\log C_0<\infty\), and more generally \(\chi_0(s)\le s\log C_0\) for \(0\le s\le c\), since \(S\ge0\). The supremum is bounded below by its free-control value \(sH_c\). This resolves the endpoint finiteness question without any asymptotic expansion of optimal controls.

## 3. Townes diffusion and its scaled trajectories

We next prove the matching bounded-error upper bound. The Townes properties used here are precisely those behind (8), as credited in [1, Section 2.6.2]. The positive radial solution \(R\) of (3) is smooth, bounded, exponentially decaying, and achieves the sharp interpolation inequality. The Pohozaev identity gives
\[
 \int R^4=2c .
 \tag{13}
\]
In particular all polynomial moments of \(R^2\) are finite. We also use that \(\nabla\log R\) is bounded on \(\mathbb R^2\), a standard consequence of the positive elliptic ground-state equation: \(R\) solves \(\Delta R=2(1-R^2)R\) with uniformly bounded coefficient. The local Harnack inequality on translates of a fixed ball bounds \(R\)'s local supremum by a constant times its value at the center; the interior elliptic \(W^{2,p}\) estimate with \(p>2\) then bounds the center gradient by that same local supremum. The constants are uniform under translation. This gives \(|\nabla\log R|\le C\). Consequently
\[
 |\log R(y)|\le C(1+|y|)
 \tag{14}
\]
by integrating the log-gradient from the origin. These facts suffice for every integrability claim below.

Let \(\pi(dy)=c^{-1}R(y)^2dy\) and consider the diffusion
\[
 dY_\tau=dB_\tau+\nabla\log R(Y_\tau)\,d\tau .
 \tag{15}
\]
Its drift is smooth locally Lipschitz and bounded, so its solution is globally nonexplosive. It has reversible invariant law \(\pi\). For an explicit verification including the ergodicity used below, let \(L_R=\frac12\Delta+R^2\) on \(L^2(dy)\). Equation (3) says \(L_R R=R\); its bounded potential gives the ordinary positive Feynman–Kac semigroup. The ground-state transform
\[
 P_\tau g(y)=e^{-\tau}R(y)^{-1}\big[e^{\tau L_R}(Rg)\big](y)
 \tag{16}
\]
is conservative, positive, and symmetric on \(L^2(\pi)\), with generator \(\frac12\Delta+\nabla\log R\cdot\nabla\). It is the semigroup of (15), by the ground-state generator calculation and uniqueness for the smooth bounded drift. Symmetry and \(P_\tau1=1\) show that \(\pi\) is invariant. The heat Feynman–Kac kernel is strictly positive and so is the kernel of (16) for every \(\tau>0\). The only invariant functions in \(L^2(\pi)\) are constants: if \(P_1g=g\), then
\(\frac12\iint (g(y)-g(z))^2\pi(dy)P_1(y,dz)=\|g\|_2^2-\langle g,P_1g\rangle=0\);
strict kernel positivity forces \(g\) to be constant almost everywhere (use real and imaginary parts for complex \(g\)). By the spectral theorem for the symmetric Markov semigroup,
\[
 P_\tau g\longrightarrow\int g\,d\pi\quad\text{in }L^2(\pi),\qquad
 \tau\to\infty.
 \tag{17}
\]
No quantitative spectral gap or mixing rate is needed.

Fix once and for all a positive constant \(\beta\). For \(0<a\le1\) define on reverse time \(0\le s\le T\)
\[
 r_a(s)=\sqrt{a+\beta(s-T/2)^2},\quad
 \lambda_a(s)=r_a(s)^{-2},\qquad
 \tau_a(s)=\int_0^s\lambda_a(u)\,du .
 \tag{18}
\]
The endpoints satisfy
\(r_a(0)=r_a(T)\in [\sqrt\beta T/2,\sqrt{1+\beta T^2/4}]\).
Also \(r_a r_a'=\beta(s-T/2)\) and \(r_a r_a''=a\beta/r_a^2\ge0\). In particular the endpoint values of \(r_a r_a'\) are uniformly bounded, while
\[
 \Lambda_a:=\tau_a(T)=\frac{2}{\sqrt{a\beta}}
       \arctan\!\left(\frac{\sqrt\beta T}{2\sqrt a}\right)
 \longrightarrow\infty\qquad(a\downarrow0).
 \tag{19}
\]
This is continuous and strictly decreasing in \(a\), so all sufficiently large values of \(\Lambda_a\) are obtained.

Define a nonnegative spacetime potential in reverse time by
\[
 q_a(s,x)=r_a(s)^{-2}R(x/r_a(s))^2 ,
\]
and the forward control by \(\rho_a(t,x)=q_a(T-t,x)\). Each is bounded and square-integrable for fixed \(a>0\), and (13) gives exactly
\[
 S(\rho_a)= c\Lambda_a .
 \tag{20}
\]
We show that this concentrating potential yields height at least \(\Lambda_a-O(1)\) for the original data. In particular the chosen width law is a trial history, not an assertion that it is the optimizer.

## 4. Path entropy with bounded endpoint weights

Let \(m_{\mathrm f}=\|f_{\mathrm f}\|_1>0\), and let \(P\) be the law of standard two-dimensional Brownian motion of length \(T\) with starting density \(f_{\mathrm f}/m_{\mathrm f}\). The reverse Feynman–Kac formula for the forward controlled heat equation is exactly
\[
 \mathcal Z(\rho_a)=m_{\mathrm f}\,
 E_P\left[f_{\mathrm i}(X_T)\exp\left(\int_0^T q_a(s,X_s)\,ds\right)\right].
 \tag{21}
\]
The time reversal in \(\rho_a\) is important for the order of the initial and final weights. Here \(f_{\mathrm i}\) is evaluated at the terminal point of this reference Brownian path.

Choose a bounded measurable subset \(E_{\mathrm f}\subset\mathbb R^2\) of positive finite Lebesgue measure on which \(f_{\mathrm f}\ge\epsilon_{\mathrm f}>0\) almost everywhere. Such a set exists by nonnegativity and nonzero integral: some superlevel set has positive measure, and its intersection with a sufficiently large ball has positive finite measure. Let \(q_0\) be the uniform probability density on this set. Then
\[
 D(q_0\,dx\,\|\, f_{\mathrm f}\,dx/m_{\mathrm f})<\infty ,
\quad
 \log(q_0/(f_{\mathrm f}/m_{\mathrm f}))\le C
             \quad\text{on }E_{\mathrm f}\text{ a.e.}
 \tag{22}
\]
This holds even if \(f_{\mathrm f}\) has no positive open ball.

For each \(a\), choose the diffusion (15) with the starting law giving \(X_0=r_a(0)Y_0\) density \(q_0\). This means \(Y_0\) has Lebesgue density \(r_a(0)^2 q_0(r_a(0)y)\). These starting laws are all dominated by one fixed finite multiple \(C_2\pi\): their supports lie in a common bounded set, their densities are uniformly bounded, and \(R\) is continuous strictly positive there. By invariance, the same domination holds at every scaled time \(\tau\):
\[
 \operatorname{Law}(Y_\tau)\le C_2\pi .
 \tag{23}
\]
In particular all polynomial moments and the expectation of \(|\log R(Y_\tau)|\) are bounded uniformly in \(a,\tau\), by (14).

Set
\[
 X_s=r_a(s)Y_{\tau_a(s)} .
\]
The time-change identity \(\tau_a'=r_a^{-2}\) makes its diffusion coefficient exactly one. Its drift is
\[
 b_a(s,x)=r_a(s)^{-1}\nabla\log R(x/r_a(s))
                 +\frac{r_a'(s)}{r_a(s)}x .
 \tag{24}
\]
Write \(Q_a\) for its path law. For each fixed \(a>0\), this drift is smooth locally Lipschitz and has at most linear growth in \(x\), uniformly over the compact time interval (not uniformly as \(a\to0\), which is unnecessary for the next identity).

Let
\[
 F_a(s,x)=\log\!\big[r_a(s)^{-1}R(x/r_a(s))\big]
                          +\frac{r_a'(s)}{2r_a(s)}|x|^2 .
 \tag{25}
\]
Then \(b_a=\nabla_x F_a\). The precise Radon–Nikodym identity of the trial law relative to the Brownian reference is, under \(Q_a\),
\[
 \log\frac{dQ_a}{dP}
   =\log\frac{q_0(X_0)}{f_{\mathrm f}(X_0)/m_{\mathrm f}}
       +F_a(T,X_T)-F_a(0,X_0)
       -\int_0^T
        \big(\partial_sF_a+\tfrac12\Delta_xF_a+
                         \tfrac12|\nabla_xF_a|^2\big)(s,X_s)\,ds .
 \tag{26}
\]
To justify it without a global bounded-drift assumption, first compare to Brownian paths with the same \(q_0\) initial density. Stop the drift (24) at the exit from a ball of radius \(n\), so its Girsanov exponential is a true martingale by boundedness; the stopped law agrees with \(Q_a\) up to that exit by uniqueness. If \(Z_n\) denotes its terminal stochastic exponential under Brownian motion, \(E[Z_n\mathbf1_{\{\text{no exit by }T\}}]=Q_a(\text{no exit by }T)\to1\) as \(n\to\infty\), by nonexplosion. On each no-exit event the stopped exponential equals the un-stopped exponential, and these events increase to the whole Brownian path space, since paths on finite intervals are bounded. Thus the latter exponential has mean one and is the density of \(Q_a\) with initial \(q_0\) relative to that Brownian reference; equality of laws follows by the same no-exit localization. Combining with the initial density ratio (22) gives the first term of (26); the stochastic integral in the Girsanov log density is
\(\int b_a(s,X_s)\cdot dX_s-\frac12\int|b_a(s,X_s)|^2ds\), under the trial law or the equivalent same-start reference. Itô's formula for (25) gives (26). The identity is valid \(Q_a\)-almost surely. All terms that we estimate in expectation below are integrable, by (23), (14), bounded log-gradient and the fact that \(r_a\) and its derivatives are finite for fixed \(a>0\); if needed Itô's formula itself follows by stopping and then removing the stopping. The path measure may have smaller initial support than \(P\), so we only use the change of measure on \(Q_a\)'s support. This gives a lower bound for an integral of a nonnegative function under \(P\).

### 4.1. Exact scale-gauge identity

Put \(y=x/r_a(s)\) and \(g(y)=\nabla\log R(y)\); abbreviate \(r=r_a(s)\). A direct computation from (25) gives
\[
 \partial_sF_a=-r'/r-(r'/r)y\cdot g
                    +(rr''-r'^2)|y|^2/2 ,
\]
\[
 \tfrac12\Delta_xF_a=\tfrac1{2r^2}\Delta_y\log R+r'/r,
 \qquad
 \tfrac12|\nabla_xF_a|^2=\tfrac1{2r^2}|g|^2
                    +(r'/r)y\cdot g+\tfrac12r'^2|y|^2.
\]
The constant terms \(r'/r\) cancel in dimension two, as do the mixed terms. By (3),
\(\frac12(\Delta\log R+|\nabla\log R|^2)=1-R^2\).
It follows that the exact identity, not a formal expansion in the focusing scale, is
\[
 \partial_sF_a+\tfrac12\Delta_xF_a+\tfrac12|\nabla_xF_a|^2
   =\lambda_a(s)-q_a(s,x)
                   +\tfrac12r_a(s)r_a''(s)|x/r_a(s)|^2 .
 \tag{27}
\]
The final term is nonnegative by (18). Substituting (27) into (26) cancels the full potential integral:
\[
 \int_0^T q_a(s,X_s)\,ds-\log\frac{dQ_a}{dP}
 =\Lambda_a
    -\log\frac{q_0(X_0)}{f_{\mathrm f}(X_0)/m_{\mathrm f}}
    -F_a(T,X_T)+F_a(0,X_0)
    +\tfrac12\int_0^T r_a r_a''|Y_{\tau_a(s)}|^2ds .
 \tag{28}
\]
This formula is the essential new mechanism. The potentially divergent contributions to the action are accounted for exactly by \(\Lambda_a\); the remaining scale-curvature term has a favorable sign. In contrast, directly inserting a dilation derivative into a pointwise Townes ansatz on all of space produces additional terms whose unweighted finite-action justification is delicate. The potential here is exactly the square of the scaled Townes profile, and (28) is a path-measure comparison for that valid finite-action control.

At \(s=0,T\), \(r_a(s)\) stays in a fixed compact positive interval, while \(r_a r_a'\) is uniformly bounded. Thus (25) and (23) imply
\[
 \sup_{0<a\le1}E_{Q_a}\big[|F_a(T,X_T)|+|F_a(0,X_0)|\big]<\infty .
 \tag{29}
\]
Indeed in terms of \(Y\) at either endpoint, \(F_a=-\log r_a+\log R(Y)+\frac12r_ar_a'|Y|^2\), and the required moments follow from (23)–(14). In particular we do not require any bound on the boundary quantities uniform pointwise over the whole plane.

### 4.2. A uniformly positive endpoint event for arbitrary initial data

The final factor \(f_{\mathrm i}(X_T)\) in (21) may vanish on most of space, and it need not overlap the region where \(f_{\mathrm f}\) is positive. We handle it without an extra logarithmic cost.

Choose a bounded measurable set \(E_{\mathrm i}\) of positive finite Lebesgue measure on which \(f_{\mathrm i}\ge\epsilon_{\mathrm i}>0\) almost everywhere; this exists as \(f_{\mathrm i}\) is a nonzero bounded nonnegative function. Let
\[
 \mathcal A_a=\{X_T\in E_{\mathrm i}\}.
\]
The endpoint scale \(r_a(T)\to r_*=\sqrt\beta T/2>0\) as \(a\downarrow0\), while the elapsed diffusion time \(\tau_a(T)=\Lambda_a\to\infty\). Thus
\[
 \lim_{a\downarrow0}Q_a(\mathcal A_a)
 =\pi\big(\{y:r_*y\in E_{\mathrm i}\}\big)>0 .
 \tag{30}
\]
Here is a justification for measurable sets and varying initial law. Let \(g_a\) be the initial \(Y\) density with respect to \(\pi\); by (23), \(0\le g_a\le C_2\), \(\int g_a\,d\pi=1\), so the \(L^2(\pi)\) norms are uniformly bounded. Let \(h_a(y)=\mathbf1_{E_{\mathrm i}}(r_a(T)y)\), \(h_*(y)=\mathbf1_{E_{\mathrm i}}(r_*y)\). Then \(h_a\to h_*\) in \(L^2(\pi)\). This follows from continuity of spatial dilation in Lebesgue \(L^1\) for finite-measure indicators, proved by approximating by continuous compactly supported functions and changing variables; the bounded density of \(\pi\) gives convergence of the squared difference of indicators. Symmetry of (16) and its \(L^2\) contractivity ensure
\[
 \big|\langle g_a,P_{\Lambda_a}h_a\rangle_\pi-\pi(h_*)\big|
 \le \|g_a\|_2\left(\|h_a-h_*\|_2+
                    \|P_{\Lambda_a}h_*-\pi(h_*)\|_2\right)\to0
\]
by (17). This is (30); its limit is strictly positive since \(R\) is positive and the set has positive Lebesgue measure. In particular \(Q_a(\mathcal A_a)\ge p_*>0\) for small \(a\).

On this event \(f_{\mathrm i}(X_T)\ge\epsilon_{\mathrm i}\) almost surely. All endpoint distributions of \(X_T\) are absolutely continuous (indeed by (23)), so exceptional Lebesgue null subsets of the selected initial-weight set do not matter. From (29) and the probability lower bound,
\[
 \sup_{a\text{ small}}E_{Q_a}[|F_a(T,X_T)|+|F_a(0,X_0)|
                       \mid\mathcal A_a]<\infty .
 \tag{31}
\]
The same upper bound for the log initial density ratio on this event follows immediately from (22).

Use the nonnegative Feynman–Kac expectation (21), restrict to the trial-law support and to \(\mathcal A_a\), and change measure:
\[
 \mathcal Z(\rho_a)\ge m_{\mathrm f} Q_a(\mathcal A_a)\epsilon_{\mathrm i}
 E_{Q_a}\left[\exp\left(\int_0^Tq_a(s,X_s)ds
                                 -\log(dQ_a/dP)\right)
                       \mid \mathcal A_a\right].
 \tag{32}
\]
Equation (28), the nonnegativity of the last term, (22), and (31) imply by Jensen that the right side is at least
\[
 C_3\exp(\Lambda_a-C_4)
\]
with fixed \(C_3>0,C_4<\infty\) independent of small \(a\). The Jensen step may simply drop the nonnegative last term first; the remaining endpoint and log-ratio terms are integrable under the conditioned law. In particular
\[
 \log\mathcal Z(\rho_a)\ge \Lambda_a-C_5 .
 \tag{33}
\]
For flat initial data the endpoint event and ergodicity argument are unnecessary: one can take the whole path space in (32). They show that the same cost estimate extends beyond the original continuity/positive-overlap assumption.

## 5. Exact target heights and critical conjugate domain

For any sufficiently large real \(H\), choose a small \(a>0\) such that \(\Lambda_a=H+C_6\), where \(C_6\ge\max(C_5,0)\) is fixed. This is possible by (19). By (33), \(\log\mathcal Z(\rho_a)\ge H\), and by (20), \(S(\rho_a)=c(H+C_6)\).

Since \(\rho_a\ge0\) and is bounded for this fixed \(a>0\), the function \(0\le \theta\le1\mapsto\mathcal Z(\theta\rho_a)\) is continuous and increasing by (21) and dominated convergence; its value at \(\theta=0\) is \(e^{H_c}\) and its value at \(\theta=1\) is at least \(e^H\). Thus some \(\theta\in[0,1]\) attains the exact constraint \(\mathcal Z(\theta\rho_a)=e^H\), with cost \(\theta^2 S(\rho_a)\le c(H+C_6)\). This proves the upper bound in (4) for every sufficiently large height, not merely a subsequence. It also avoids any appeal to existence or continuity of a minimizer of the source's constrained variational problem.

For \(s>c\), insert these exact-level controls in (2):
\[
 \chi_0(s)\ge sH-cH-cC_6=(s-c)H-cC_6\longrightarrow+\infty .
\]
Combined with Section 2, this proves (5). The positive-slope threshold is therefore included in the finite conjugate domain, not merely its boundary as a closure.

We emphasize that the bounded-error statement (4) is strictly weaker than the full conjectured intercept and \(O(1/H)\) expansion in [1, (2.89)]. But it resolves the explicit logarithmic-loss question on both sides and the previously undecided borderline parameter in [1, (2.90)]. It also removes the source's assumption that initial and final data be jointly positive near a point, since the nondegenerate reverse Brownian endpoint construction only needs the stated nontrivial measure-theoretic hypotheses.

## 6. Antecedents and precise claims

[1] Pierre Le Doussal, *Weak noise large deviations of the 2d stochastic heat equation*, arXiv:2612.36338v1, December 22, 2026, https://arxiv.org/html/2612.36338v1. Equations (2.34)–(2.37) define the deterministic tree variational problem, Appendix B handles the critical \(L^2\) control class, (2.58)–(2.60) describe the Townes soliton and Pohozaev identity, (2.74)–(2.80) give the exact spectral and Gronwall estimates underlying our refinement, (2.86) states the earlier two-sided logarithmic errors, (2.88) identifies the width-parabola heuristic, (2.89) states the stronger conjecture, and the text following (2.90) explicitly leaves the critical conjugate parameter undecided. Appendix G.5 explores time-dependent Townes scaling formally. We credit these antecedents and do not claim the parabola width ansatz, the leading coefficient, the spectral inequality, or generic ground-state transforms as new.

[2] Michael I. Weinstein, *Nonlinear Schrödinger equations and sharp interpolation estimates*, Comm. Math. Phys. 87 (1983), 567–576. The sharp interpolation inequality (8), normalized as in [1], and Townes extremizer structure are classical. The ground-state transform and Girsanov/Itô formulas used here are also standard; the proof constructs a specific scaled path measure with its exact cancellation and controls the full finite-action variational problem.

The earlier lower-tail conjecture (2.104) of [1] is already treated in a distinct December 28 companion in this research series, *Le Doussal 2D SHE tree-rate sharp lower tail*; it is not re-claimed here. The current result concerns the positive tail, (2.89)'s absence of logarithmic loss, and critical positive conjugate-domain finiteness.

No stochastic probability large-deviation theorem, stochastic moment threshold at finite noise, experimental observation, or actual NLS optimal critical history is implied by the deterministic result proved above. The bounded correction need not have a limit by anything shown here.
