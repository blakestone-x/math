# Quantitative rejection of the anti-periodic lattice phase error in the leading rare Jensen candidate

Use the critical twins, the terminal tip-occupation packet law \(\mu\) from 4351, and the [exact pointwise dyadic entropy identity](../4355-terminal-entropy-normalization/dyadic-identity.md). Write \(j(P,x)=\ln(x+Z)-E[\ln(x+\widetilde Z)\mid P]\), where \(Z=\sum_{d\ge0}2^{-d}P(d)\in[1,\infty)\), and \(\widetilde Z\) is the fresh unrestricted offspring weight relative to the old tip, with \(E\widetilde Z=Z\), \(\widetilde Z/Z\in[1/2,4]\). Define a two-periodic mesh sum for real u,
\[
 \mathcal F(u)=\sum_{k\in\mathbb Z}2^{u-2k}\,E_\mu j(P,2^{u-2k}).
\]
Its ordinary one-spacing counterpart from the entropy identity is exactly constant \(4/(3D)\), with D the microscopic terminal occupancy constant. Accordingly
\[
 \mathcal F(u)+\mathcal F(u+1)=4/(3D).
\tag{1}
\]
Let \(Q_N=W_{\rm rel}/L^2\) be the normalized actual stationary additive mass relative to the tip in either selected law, and \(\Theta_N=\log_2 Q_N\bmod2\). Then
\[
\boxed{\ \sup_{\phi\in\mathbb R}\left|E\,\mathcal F(\Theta_N+\phi)-2/(3D)\right|=O(L^{-2}).\ }
\tag{2}
\]
Thus the expected *nominal leading Palm grid term*, \((3\kappa D/4)E\mathcal F(\Theta_N+\phi)\), equals \(\kappa/2+O(L^{-2})\), uniformly in grid translation. No quantitative total-variation or Wasserstein convergence of the full phase law to Haar is needed. The conclusion concerns the nominal limiting packet functional averaged on the exact finite-N stationary phase. In particular a finite-N Palm approximation with quantitative error is still necessary for a fine-speed coefficient; (2) does not assert such an approximation.

## Smoothness of the geometric mesh sum

Write \(\Delta_Z=\widetilde Z-Z\). Taylor's integral identity and its zero conditional mean give
\[
j(P,x)=E\left[\Delta_Z^2\int_0^1\frac{1-t}{(x+Z+t\Delta_Z)^2}\,dt\,\middle|\,P\right].
\]
This is a nonnegative formula. Put \(y=Z+t\Delta_Z\in[Z/2,4Z]\), and \(p=x/(x+y)\in(0,1)\). The kernel \(k=x/(x+y)^2\) has logarithmic derivatives
\[
 (x\partial_x)k=k(1-2p),\qquad
 (x\partial_x)^2 k=k[(1-2p)^2-2p(1-p)].
\]
Both derivative factors are bounded in absolute value by an absolute constant, uniformly in all variables. Hence for \(m=0,1,2\),
\[
 \left|(x\partial_x)^m[x\,j(P,x)]\right|\le C_m xj(P,x).
\]
The differentiation of conditional expectations follows by bounded domination on compact positive x intervals using the same expression and the uniform bound \(xj\le C\). The latter follows from \(j(P,x)\le C Z/(x+Z)^2\), by bounded curvature and \(\operatorname{Var}(\widetilde Z\mid P)=(3/2)\sum_d4^{-d}P(d)\le(3/2)Z\).

The terminal-occupation entropy proof established \(\Pr_\mu(Z>y)\le C(1+\ln y)y^{-1/3}\) for \(y\ge2\) (also uniformly for finite exact-tip occupation packets). Its interpolation with the preceding Jensen bound gives, for \(x\ge2\), \(xE j(P,x)\le C(1+\ln x)x^{-1/6}\): split into \(Z\le\sqrt x\), using \(xj\le C/\sqrt x\), and its complement, using \(xj\le C\). For small x, \(xE j(P,x)\le Cx\) since the logarithmic ratio is between 1/2 and 4. These envelopes are uniformly summable over the geometric meshes \(x=2^{u-2k}\) for \(u\in[0,2]\), and also dominate both derivative series. Thus the series for \(\mathcal F\) and its first two u-derivatives converge uniformly by comparison (the u-derivatives include factors \((\ln2)^m\)); \(\mathcal F\) is a bounded \(C^2\) function on the phase circle. Set \(f=\mathcal F-2/(3D)\). Equation (1) makes \(f(u+1)=-f(u)\) exactly.

## Finite-population phase dynamics and stationarity

Use one generation of actual selected reproduction, with absolute additive mass ratio \(S=W_{\rm next}/W_{\rm now}\), normalized preselection ratio \(U\), and actual trimmed additive mass fraction \(R\), so \(S=U-R\). The actual top shifts by \(+1\) or \(-1\), because every top particle produces at least one child within one integer unit, all displacements are \(\pm1\), all current positions share parity, and rightmost selection retains an actual maximal child. Call that shift \(d_{\max}\) (an odd integer). Put \(\delta=\log_2 S\). Then the finite-N phase exactly satisfies \(\Theta'_N=\Theta_N+\delta-d_{\max}\pmod2\). By stationarity and antiperiodicity,
\[
 E f(\Theta_N+\phi)=E f(\Theta'_N+\phi)
 =-E f(\Theta_N+\phi+\delta)
\]
for each deterministic shift \(\phi\). Rearranging and Taylor-expanding the \(C^2\) function,
\[
 2\left|Ef(\Theta_N+\phi)\right|
 \le \left|E[f'(\Theta_N+\phi)\delta]\right|
       +\tfrac12\|f''\|_\infty E\delta^2.
\]
The initial phase is measurable in the current cloud, and \(E[\delta\mid{\rm cloud}]\le0\) since selected reproduction is a supermartingale in additive mass and logarithm is concave. The leading stationary log-speed identity gives \(E[-\delta]=O(L^{-2})\) in these integer logarithmic units. Hence the first term is at most \(\|f'\|_\infty O(L^{-2})\), not merely \(O(L^{-1})\).

For the second term, \(S\in[1/2,4]\) by nonempty families and bounded marked offspring mass; also \(0\le R\le4\). The logarithm is Lipschitz on this interval, so
\[
 E\delta^2\le C E(S-1)^2
 \le C'\{E(U-1)^2+E R^2\}
 \le C''\{E P_2+ E R\}=O(L^{-2}),
\]
where \(P_2\) is the cloud's sum of squared normalized additive weight fractions, conditional \(\operatorname{Var}(U)=(3/2)P_2\), and the stationary bounds \(EP_2=O(L^{-2})\), \(ER=O(L^{-2})\) follow from the uniform drift reduction and exact leading split (4345, 4350). (The estimate also follows from the uniform conditional drift lower bound in 4345.) Constants are independent of \(\phi\) by periodicity. This proves (2).

**Scope.** The exact dyadic identity and terminal packet tail are the key analytic inputs. This argument controls the anti-periodic component that specifically appears in the even-grid leading Jensen sum. It does not provide a rate for the full phase distribution, the microscopic trim correction, or the rare Jensen Palm approximation itself. It is a conditional-input refinement towards finer asymptotics, not a third-order speed theorem.

## Piecewise-smooth left-trim phase proxy

The same phase argument controls the nominal typical trim proxy of the exact stationary wave law. Put \(t=\log_2 Q_N-L\), \(c=\lfloor t\rfloor\), \(\xi=2^{t-c}\), \(C=4\pi^2/3\), \(m=\lfloor\log_2(C\xi)\rfloor\), and \(b=2\pi^2\xi\,2^{-m}\in[3/2,3)\). The smaller translated support minimum is \(c+m\); its parity chooses the even-to-odd or odd-to-even deterministic phase since the actual tip-relative lattice is even. Define the function of real t
\[
Y(t)=
\begin{cases}
 \kappa(1-1/b),&c+m\text{ even},\\
 \kappa/b,&c+m\text{ odd}.
\end{cases}
\]
Then \(Y(t+1)=\kappa-Y(t)\), \(Y(t+2)=Y(t)\), and \(Y\) is continuous, globally Lipschitz, and piecewise \(C^2\) with finitely many corners per period and uniformly bounded derivatives on its smooth pieces. Indeed at a change of m, b resets from 3 to \(3/2\) and the parity changes, preserving each limiting value since \(1-1/3=1/(3/2)\) and \(1/3=1-1/(3/2)\). At a change of c, \(\xi\) resets from 2 to 1 and m decreases by one, leaving b and \(c+m\) unchanged. Between these sites all formulas are smooth with b bounded above and below.

The centered proxy \(Y-\kappa/2\) is thus anti-periodic, and stationarity gives the same sign-flip identity as for f. Although \(Y\) need not be \(C^2\) globally, choose its derivative on each smooth interval and any bounded derivative value at the finite set of corners. For any increment \(\delta\) with \(|\delta|\) bounded (as here) the Taylor remainder is bounded by
\[
C\delta^2+C|\delta|\,1_{\{\text{the segment from }t\text{ to }t+\delta\text{ meets a corner}\}} .
\]
For \(t=\Theta_N+\phi\), the latter event has probability at most \(P(|\delta|>\eta)+\sup_\phi P(\Theta_N+\phi\text{ lies within }\eta\text{ of a corner on the phase circle})\). Weak convergence of \(\Theta_N\) to Haar on its compact phase circle makes this last limsup tend to zero as \(\eta\downarrow0\), uniformly in the translating shift: for example cover all corner centers by a finite mesh of spacing \(\eta\) and bound probabilities of the resulting slightly enlarged closed intervals using weak convergence. The first probability tends to zero for fixed \(\eta>0\) by \(E\delta^2=O(L^{-2})\). Consequently Cauchy–Schwarz gives \(E[|\delta|1_{\mathrm{cross}}]=o(L^{-1})\) uniformly in \(\phi\). The first Taylor term has expectation \(O(L^{-2})\) just as above, since the chosen bounded derivative is measurable in the initial cloud. The sign-flip identity therefore implies
\[
\sup_{\phi\in\mathbb R}\big|E Y(\Theta_N+\phi)-\kappa/2\big|=o(L^{-1}).
\]
In particular this holds for \(\phi=-L\). No rate in the Haar convergence is required. This is only a statement about the deterministic local-wave proxy evaluated on actual finite-N mass phases; the error between this proxy and the realized finite-N trim still has to be controlled at the corresponding finer order.


The smooth mesh derivatives, exact finite-N parity sign flip, conditional Taylor expectation and corner-crossing remainder were independently checked. The statement isolates a finite-population phase error below the first fine order, not the full microscopic-law approximation error.