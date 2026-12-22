# The stationary mass law from terminal arrivals

Use the two 4311 twins and the [proved stationary sine profile](../4320-stationary-sine-profile/theorem.md), [mass tightness](../4321-stationary-maximum-and-mass/mass-and-phase.md) on scale \(L^2\) (in both directions), and original-frame mass ratio \(R_t\to c_b=e^{-\kappa b}\) in probability for \(t/L^2\to b>0\), \(L=\log_2 N\), \(\kappa=\pi^2/2\). Initial relative positions are all of even parity in the stationary reachable chain. The limiting phase of \(\log_2(W/L^2)\bmod 2\) is uniform. The following proof uses finite-time terminal maxima separately from first hits.

**Theorem.** For each law there is a deterministic \(D_i>0\) such that the stationary rescaled mass \(Q_N=W/L^2\) converges in distribution to \(E_i 2^U\), where \(E_i\sim\operatorname{Exp}(\kappa D_i)\) and \(U\sim\operatorname{Unif}[0,2]\) are independent. Moreover, for any \(t/L^2\to b>0\) with even \(t\) and each fixed even integer \(K\), conditional on the starting stationary cloud,
\[
 \Pr(F_t<K\mid\mathrm{cloud})
 = \exp[-\kappa D_i c_b Q_N 2^{-K}]+o_P(1).
\tag{1}
\]
Moreover \(D_A>D_B\), so the two limiting normalized mass laws have different scales. No limiting stationary speed correction is claimed.

## Existence of the microscopic terminal constant

For a single unselected seed, let \(M_n\) be the terminal maximum at generation \(n\) in integer units and put \(g_{r,n}=2^r\Pr(M_n\ge r)\). Define the parity-aligned sum
\[
 V_r=\sum_{\substack{n\ge0\\n\equiv r\bmod2}}g_{r,n}\qquad(r\ge1).
\]
[Mallein arXiv:1605.08292](https://arxiv.org/abs/1605.08292), Lemma 4.2 at terminal time, gives \(g_{r,n}\le C(1+r+\log(n+1))(n+1)^{-3/2}\), \(n\ge1\), by setting \(y=dr+(3/2)\log(n+1)\). The twins satisfy its assumptions: mean offspring \(5/4>1\), expected weight one, centered tilted increments and finite tilted variance. Theorem 4.1 of the same paper also gives the corresponding lower bound for \(n\) in \([B r^2,2B r^2]\) for \(r\) large and fixed large \(B\), using \(y=dr+(3/2)\log n\le\sqrt n\); its additional integrability holds by bounded offspring and increments. Both references apply to lattice laws. In particular \(\liminf_r V_r>0\) after summing over allowed parity in that generation window.

By many-to-one at the terminal time also \(g_{r,n}\le\Pr(S_n\ge r)\le e^{-r^2/(2n)}\) for simple symmetric \(S\); the first inequality uses \(2^{r-S_n}\le1\) on \(S_n\ge r\). Summing this estimate to \(r^2/(C_0\log r)\) with \(C_0\) fixed large makes the early contribution \(o(1)\). Summing Mallein's bound thereafter gives \(V_r=O(\sqrt{\log r})\), hence \(o(r)\). For \(r\ge2\), the same scaled independent-child recursion as in the first-hit proof yields
\[
 g_{r,n}=\tfrac12(g_{r-1,n-1}+g_{r+1,n-1})-e_{r,n},\qquad
 0\le e_{r,n}\le C2^{-r}\bigl(g_{r-1,n-1}+g_{r+1,n-1}\bigr).
\]
Indeed a child's unscaled probability is \(2^{-(r\pm1)}g_{r\pm1,n-1}\), and \(g_{\ell,s}\le1\) for \(\ell\ge0\); use the pair bound as before, putting one factor at its unconditional upper bound. Summing over the matching parity recovers the appropriate parity at \(r\pm1\) because time decreases by one, and the possible initial terms at time zero vanish for \(r\pm1\ge1\). Thus \(\Delta^2 V_r=2E_r\ge0\) with \(E_r=\sum_{n\equiv r}e_{r,n}=O((r+1)2^{-r})\). Convexity and \(V_r=o(r)\) force the increasing first differences to tend to zero. They are therefore nonpositive, so \(D_i=\lim_r V_r\) exists finite; the earlier lower bound gives \(D_i>0\). Also, for \(m\gg r^2\) with \((r+\log m)/\sqrt m\to0\), \(\sum_{n>m}g_{r,n}=o(1)\) by the terminal tail bound.

## Terminal max in a lower-killed wide strip

Take \(K\) fixed even, \(t/L^2\to b>0\) even, and integer \(a/L\to1\). Work first with the unselected forest killed on contact with \(-a\). Set \(r\) the nearest even integer to \(4\log_2 L\) and seam \(u=K-r\). Initial seeds below the seam are split at their first seam hits before time \(t\); use a single seed at \(-j\), with \(j/L\) in a compact subset of \((0,1)\) and even \(j\). At any seam particle reached at \(s\), its final descendants exceed or equal \(K\) at time \(t\) with unselected probability \(\Pr(M_{t-s}\ge r)\) if \(t-s\le m_0=\lfloor L^{1/2}\rfloor\), because the lower wall cannot physically be reached in that many steps from \(u\); for later delays this is an upper bound. Daughters at different stopped seam particles branch independently, conditionally on the stopped genealogy. The expected count at seam at exactly \(s\), by the tilt, is \(2^{-j-u}\) times tilted simple-walk first-upper-exit probability at time \(s\) in \((-a,u)\). On successful parity, \(s\equiv u+j\bmod2\), so \(t-s\equiv r\bmod2\).

For such a bulk start, the tilted first-upper-exit point probability is at most \(C/L^2\) at every time, even ignoring the lower wall. Indeed the usual reflection/ballot identity at distance \(\ell\) gives \((\ell/s)\Pr(S_s=\ell)\le C\ell s^{-3/2}e^{-c\ell^2/s}\le C/\ell^2\), and here \(\ell=u+j\asymp L\); the local Gaussian upper bound follows from the binomial mass formula. At times \(s=t-n\) with \(0\le n\le m_0\) and correct parity, the exit probability is
\[
   \frac{2}{L^2}\bigl(\mathcal J_b(j/L)+o(1)\bigr),
\]
uniformly for those bulk starts and times, where \(\mathcal J_b(x)\) is the Brownian upper-exit density at time \(b\) on \((0,1)\) for the side corresponding to zero offset. To verify the factor \(2\), put \(M=a+u\), \(q=u+j\); exit is \(\tfrac12 (P_M^{s-1})(q,1)\). In the sine kernel, modes \(v\) and \(M-v\) add on correct parity, and for each fixed low \(v\) the combined coefficient, including the factor \(1/2\), is \(2\pi v/L^2\) times \(\sin(v\pi j/L)\). The high modes after folding have Gaussian damping for \(s/L^2\to b>0\), with summable bound \(C v e^{-c_b v^2}\) after multiplying by \(L^2\). The Brownian flux has coefficients \(\pi v \sin(v\pi x)\) with the same exponential factors, by differentiating the Dirichlet heat kernel with half the normal derivative.

The mean sum of success marks at the seam is therefore
\[
 2^{-j-K}L^{-2}\bigl(2D_i\mathcal J_b(j/L)+o(1)\bigr).
\tag{2}
\]
For delays \(n>m_0\) use the all-time pointwise exit bound and the vanishing tail of \(V_r\). For the independent marks, the union correction is at most \(O(2^{-j-u}2^{-2r})\): the second factorial moment of the seam stopping-line count is \(O(2^{-j-u})\) by the spatial Green pair argument (the same stopping-line estimate used in deriving the [time law](../4323-stationary-excursion-time/theorem.md)) (first common ancestor at gap \(z\), tilted visit bound \(2z\) and pair factor \(2^{-2z}\)); each marked success probability is at most \(2^{-r}\) by the additive martingale. Since \(L^2 2^{-r}\to0\), (2) also gives the single-root terminal hit chance. Uniformity holds on every fixed compact bulk set.

For initial seeds outside the bulk, including above the seam, use Mallein's direct terminal bound at threshold \(K+j\), giving probability at most
\[
 C_b\,2^{-K-j}L^{-2}\left(\frac{j+O(\log L+|K|+1)}{L}\right)
\]
with the \(O\) term chosen positive. Indeed \(y=d(K+j)+(3/2)\log(t+1)\ge0\) for large \(N\), and \(t\asymp L^2\). Under the convergent sine profile the weighted average of the displayed parenthesis over offsets outside compact bulk tends to zero as the compact set expands to \((0,1)\), since limit endpoint masses vanish and \(\sum_{j>ML}p_j(j/L)\le(M+o(1))N^{1-M}\) for each fixed \(M>1\). These estimates also imply that the maximum individual terminal hit probability is \(o(1)\): uniformly in \(j\ge0\), \((j+O(\log L))2^{-j}/L^3=o(1)\) for bounded \(K\). Thus independence across initial roots and (2) give the no-hit probability for all roots as the exponential of minus the sum of root hit probabilities plus \(o_P(1)\), using \(Q_N\) tight. Integrating \(\mathcal J_b\) against the normalized sine density gives \((\kappa/2)e^{-\kappa b}\): total absorption rate is \(\kappa e^{-\kappa b}\), evenly split by symmetry. This yields (1) in the lower-killed forest for any \(a/L\to1\).

To transfer to the selected process, take \(a_-=\lfloor L-8\log_2 L\rfloor\) for the lower bound and use ordinary rank coupling; the overload bound \(W2^{a_-}/N=o_P(1)\) follows from \(W/L^2\) tight. For the upper bound take \(a_+=\lceil L+8\log_2 L\rceil\). A selected terminal success with ancestry touching the lower wall at or before \(t\) is charged to its selected first crossing; there are at most \(N\) per generation, and each has future hit probability at most \(2^{-a_+-K}\) by the unrestricted additive martingale. Hence the total error is at most \((t+1)N2^{-a_+-K}=o(1)\). All other selected terminal successes are contained within the killed forest at generation \(t\), proving (1).

## Extracting the stationary one-time mass law

Fix \(x>0\) and any \(b>0\), and take even \(t/L^2\to b\). Write \(s_N=\log_2(c_b Q_N/x)\), \(K_N=2\lceil s_N/2\rceil\). Since \(Q_N\) and \(1/Q_N\) are tight, \(K_N\) takes values in a fixed finite even range with arbitrarily high probability. Thus (1) holds for the initial-measurable random \(K_N\), by applying the fixed-threshold estimates to that range. The event \(c_b Q_N2^{-F_t}>x\) equals \(F_t<s_N\), equivalently \(F_t<K_N\) by even parity. Replacing \(c_b\) by \(R_t\) is negligible in probability: for fixed small \(\varepsilon\), an event difference entails either \(|\log_2(R_t/c_b)|>\varepsilon\) (probability \(o(1)\)), or \(s_N\) within \(\varepsilon\) of an even integer (limsup at most \(\varepsilon\) by the phase law). Let \(\varepsilon\downarrow0\).

Stationarity and \(W_t/L^2=R_t Q_N2^{-F_t}\) give
\[
 \Pr(Q_N>x)=\mathbb E\exp[-\kappa D_i\,x\,2^{s_N-K_N}]+o(1).
\]
By Haar phase, \(K_N-s_N\) tends in distribution to uniform on \([0,2]\); the grid discontinuity has limiting mass zero. The limit survival probability is therefore \(\frac12\int_0^2 e^{-\kappa D_i x2^{-u}}\,du\), exactly the survival function of the proposed independent product.

**Scope and dependencies.** This uses the leading stationary profile, diffusive original-frame ratio, sharp stationary mass tightness, Haar phase, and Mallein's terminal BRW tail upper and lower estimates. The microscopic terminal constant \(D_i\) differs between the twins, as proved next, and is not identified with the first-hit constant \(C_i\). No fine speed coefficient is identified.

## Terminal constants strictly differ between the twins

In fact \(D_A>D_B\). Use the exact [4311 family-operator order](https://github.com/blakestone-x/math/blob/3085eff215298e0b3bb1b9ef9a64874cdce4bff5/science/computational-time/audits/4311-finite-height-boundary-barrier/theorem.md): on common bright/dark child failure inputs \(u,z\), \(F_A-F_B=(u-z^4)^2/56\ge0\) for the success operators. Iterating from the same terminal data gives \(g^A_{r,n}\ge g^B_{r,n}\). At \(n=r=B\) the bright continuation can reach the threshold (positive probability of an all-bright path), while the dark continuation cannot, so \(z=1\), \(u<1\), and the difference is strictly positive. Therefore \(\Delta_B:=V_B^A-V_B^B>0\) for every positive \(B\).

For \(r>B\), compare \(F_A\) across the two sets of success inputs and then use \(F_A\ge F_B\) at the B inputs. For each partial derivative in a child type, the child-product formula gives at least the expected number of children of that type times \(1-14\,2^{-r}\): all other children (at most seven) have success probabilities at most \(2^{-(r-1)}\) by the additive martingale, and \(\prod(1-q)\ge1-\sum q\). This bound holds on the entire line segment between inputs. The mean counts \((1/4,1)\) become equal \(1/2\) coefficients after scaling by \(2^r\). Hence the scaled differences obey
\[
 g^A_{r,n}-g^B_{r,n}\ \ge (1-14\,2^{-r})\,
 \frac{(g^A_{r-1,n-1}-g^B_{r-1,n-1})+(g^A_{r+1,n-1}-g^B_{r+1,n-1})}{2}.
\]
Summing along the matching parity yields the same spatial inequality for \(\Delta_r=V_r^A-V_r^B\). Take \(B\) fixed large enough that all factors are nonnegative and \(56\,2^{-B}<1\). Iterate the inequality to the simple-walk hitting time \(\tau_B\), using nonnegativity of \(\Delta_r\) and almost-sure absorption. This gives
\[
 \Delta_r \ge \Delta_B\,\mathbb E_r\prod_{s<\tau_B}(1-14\,2^{-X_s}).
\]
The expected visit count at \(z>B\) before absorption is at most \(2(z-B)\), uniformly in the start (the exact half-line Green bound). Thus the product expectation is at least \(1-28\sum_{z>B}(z-B)2^{-z}=1-56\,2^{-B}\), by the product-versus-sum bound applied along the finite path and then expectation. Letting \(r\to\infty\) proves the strict inequality for the terminal constants. Consequently the two limiting stationary mass laws are strictly stochastically ordered: with common unit exponential and uniform \(U\), the A limiting mass is smaller than the B limiting mass by the deterministic multiplicative factor \(D_B/D_A<1\). This gives no stationary speed separation.
**Internal audit.** Independently checked the terminal versus first-hit distinction, parity factor in the killed walk, summability of the nonlinear source, late seam marks, lower-wall charging, and rounding against the invariant logarithmic phase. No external peer review or priority claim.
