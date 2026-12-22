# Compact-start shrinking-dust terminal sine Palm law

Use the high-threshold compact-start actual terminal Palm theorem of this checkpoint. This result strengthens its winning-root projection statement at the specific height relevant for a possible next-order eigenprojection correction. It still concerns compact typical **initial starts**, not the unconditional stationary shrinking-dust measure.

Let \(L=\log_2N\), \(l=\log_2 L\). Fix \(b>0\), \(\alpha>2\), and even \(T/L^2\to b\), even
\[
 K_N=3l-\log_2 l+O(1),\qquad \theta_N=\frac{\pi}{L+\alpha l},
 \qquad \epsilon_N=\frac{\pi(\alpha-2)l}{L}.
\]
Assume the same reciprocal compact typical initial conditions as in actual terminal Palm: \(F_0=0\), \(W/L^2=Q_N\) compact bounded away from zero, sine-weighted profile convergence, and typical quenched fixed diffusive-time raw/weighted-profile estimates. Set \(S=W2^{-K}/L^2\asymp l/L^3\). On actual terminal high event \(\mathcal A=\{F_T\ge K\}\), let J be a winning initial root and \(P_N\) its actual whole-root terminal packet with gaps \(d=K-X\). Write \(W_T\) for total actual raw additive mass and use the linear current mass reference \(h_T=\log_2[(4\pi^2/3)W_T/(NL^2)]\). A bounded shift of this mass reference, such as the canonical affine zero, yields the same limits below.

**Theorem.** Conditional on \(\mathcal A\), with the same rare intensity \((\kappa D_i e^{-\kappa b}+o(1))S\), jointly
\[
 \frac{\sum_{\rm terminal,\ root=J}2^X\sin[\theta_N(X-h_T)]}
      {\epsilon_N 2^{K_N}}
   -\sum_{d\in\mathbb Z}2^{-d}P_N(d)
       \ \xrightarrow{\ P\ }\ 0,
\tag{1}
\]
\[
 P_N\Rightarrow P_i^{\rm term},\qquad
 \frac{\sum_{\rm terminal,\ root\ne J}2^X\sin[\theta_N(X-h_T)]}{W}
   \xrightarrow{\ P\ } \frac{\pi}{4} e^{-\kappa b}.
\tag{2}
\]
Thus along \(2^{K_N}l/L^3\to\tau\in(0,\infty)\), \(Q_N\to q\), the actual total terminal sine projection divided by old W has conditional limit
\[
 \frac{\pi}{4}e^{-\kappa b}
       +\frac{\pi(\alpha-2)\tau}{q}\sum_{d\in\mathbb Z}2^{-d}P_i^{\rm term}(d).
\tag{3}
\]
Unlike the leading weighted-packet convergence alone, (1) controls the shrinking sine factor at the actual terminal tip. It requires a slowly growing seam distance and a terminal-weighted distance bound. It gives no unconditional shrinking-dust measure or next-order stationary speed correction.

## 1. Growing seam and short terminal marks

Use the extended submacroscopic terminal Palm setup with narrow/wide lower walls
\[
 a_\pm=\lfloor L\pm(2K+B\log_2L)\rfloor
\]
for fixed B>7, so global safety and deep-low terminal errors are \(o(S)\). First restrict initial roots to a fixed bulk \(\delta\le j/L\le1-\delta\). Choose even seam distance \(r_N\) nearest \(3\log_2 l\) and short delay cutoff \(M_N=\lfloor\sqrt l\rfloor\). Thus \(r_N\to\infty,\ 2^{-r_N}=O(l^{-3})\), and \(r_N+M_N=o(l)\). Seam \(u=K-r_N\) lies strictly above initial roots for large N. Mark first ancestral seam vertices in the narrow killed tree whose unrestricted fresh subtrees succeed terminally at time T, with delays n≤M_N. Exactly as before the uniform point exit bound from bulk seeds is \(C_\delta/L^2\); the compatible-parity spectral asymptotic is uniform for this moving seam and all delays \(n\le M_N\) because \(r_N=o(L)\) and \(M_N=o(L^2)\). The discarded occupation expectation of longer marks, divided by rare scale S, is bounded by
\[
 C_\delta\sum_{n>M_N}2^{r_N}p_{r_N,n}
     \le C_\delta(1+r_N+\ln(M_N+1))/\sqrt{M_N+1}=o(1)
\]
by the same terminal Mallein bound as 4324. Total marked rate before delay cutoff is accordingly \(S(2I_\delta V_{r_N}+o(1))\). Bulk narrow terminal success rate is \(S(2I_\delta D_i+o(1))\); their difference bounds excess counts from multiple marks, hence negligible since \(V_{r_N}\to D_i\). Distinct root success events, long marks, global narrow safety, and missing wide/bulk paths are controlled as in the high-threshold compact-start theorem; the bulk-exhaustion error vanishes on sending \(\delta\downarrow0\) after N.

On the good unique short-mark event, the entire mark subtree at time T survives genuine selection: its root is at u and bounded jumps over \(M_N=o(l)\) stay well above the narrow lower cutoff, which lies order L below. Every particle in this subtree has gap \(d=K-X\) satisfying \(|d|\le r_N+M_N=o(l)\).

## 2. Weighted distance of outside same-root terminal siblings

We strengthen the earlier omitted raw-weight bound to a first absolute gap moment. On a unique short-mark event, any actual terminal sibling of its winning initial root outside the mark subtree splits from a chosen successful terminal path at a parent strictly below the seam, \(x=u-z,\ z\ge1\). This parent is in the narrow seam-stopped tree. At its generation s choose two distinct child subtrees from the bounded offspring family: the first has an unrestricted terminal success ≥K, while the second is charged its entire unrestricted future weighted distance from K. If that second child's position is \(x'\in\{x-1,x+1\}\) and remaining delay is n=T−s−1, its expected scaled terminal weighted distance is exactly
\[
 E\sum_{\rm child\ descendants}
       2^{X-K}|X-K|
    =2^{x'-K}E|x'-K+S_n|
    \le 2^{x+1-K}(1+K-x+\sqrt n)
\]
by tilted simple walk many-to-one and \(E|S_n|\le\sqrt n\). In the first child's future, success has probability \(p_{\lambda,n}\) with \(\lambda=K-x\pm1\in\{r+z-1,r+z+1\}\); the two future trees are independent. Besides the earlier summed success bound \(\sum_{n\equiv\lambda}p_{\lambda,n}\le C2^{-\lambda}\), Mallein gives
\[
 \sum_{n\le T,\ n\equiv\lambda}\sqrt n\,p_{\lambda,n}
 \le C2^{-\lambda}\left[(1+\lambda)\ln(L+1)+\ln^2(L+1)\right],
\]
by multiplying \(2^\lambda p_{\lambda,n}\le C(1+\lambda+\ln(n+1))(n+1)^{-3/2}\) by \(\sqrt n\) and summing the harmonic series to \(T=O(L^2)\).

Use the same parent-visit pointwise kernel bound as the earlier packet transfer: bulk seed parent expectation at x,s equals \(2^{-j-x}p_s^{\rm strip}(-j,x)\), with \(\sup_s p_s^{\rm strip}(-j,u-z)\le C_\delta z/L^2\) for \(1\le z\le\delta L/4\); at deeper z use probability≤1 and the exponential factor \(2^{-z}\). Summing ordered-child charges and all times gives, for the total omitted actual weights multiplied by absolute gap,
\[
 E\left[1_{\{\text{good unique short mark}\}}
     \sum_{\rm omitted}2^{X-K}|X-K|\right]
 \le C_\delta S\,2^{-r_N}
       \left[(1+r_N)\ln L+(\ln L)^2\right]+o(S).
\tag{4}
\]
The deep-z term is exponentially small even multiplied by the displayed polynomial time and gap factors. The same calculation without the distance factor gives raw omitted-weight bound \(O_\delta(S2^{-r_N})\). The change from \(\ln L\) in (4) to \(l=\log_2 L\) is only a constant factor. In particular
\[
 S^{-1}E[1_{\rm good}\sum_{\rm omitted}2^{X-K}|X-K|/l]
   =O_\delta(2^{-r_N}(1+r_N+l))+o(1)\to0 .
\]
As in the earlier packet comparison, only the successful child's *event* probability is charged; on a unique successful mark every omitted sibling is covered by its most recent common ancestor with one chosen successful terminal path. The sibling tree may contain earlier overshoots, and we use its unrestricted future expected weighted distance, not a killed-path assertion about it.

## 3. Convert packet scale to the shrinking sine coefficient

The general high-threshold actual terminal Palm theorem already gives, conditional on \(\mathcal A\), tight overshoot \(J_{\max}=F_T-K\) and
\(W_{\rm rel}(T)=W_T2^{-F_T}\Rightarrow\widehat A_i\ge1\), since \(2^K/L^2\to\infty\), while the full packet raw norm is tight. Therefore \(\log_2[(4\pi^2/3)W_{\rm rel}(T)]\) and \(J_{\max}\) are tight. At a terminal particle with gap d from K,
\[
 X-h_T
   =L+2l-\log_2[(4\pi^2/3)W_{\rm rel}(T)]-J_{\max}-d ,
\]
exactly, since \(h_T=F_T-L-2l+\log_2[(4\pi^2/3)W_{\rm rel}(T)]\).
Accordingly
\[
 \frac{\sin[\theta_N(X-h_T)]}{\epsilon_N}
 =
 \frac{\sin\!\left(
 \theta_N[(\alpha-2)l+\log_2((4\pi^2/3)W_{\rm rel}(T))+J_{\max}+d]\right)}
      {\pi(\alpha-2)l/L}.
\]
On the short marked subtree this ratio tends to 1 uniformly in its particle sites in probability under the conditional law: \(|d|=o(l)\), the random other offsets are tight, and \(\theta_N l\to0\). The entire subtree normalized raw mass is tight because it is a subset of the true tight full-root packet. For the omitted siblings, use \(|\sin y|\le|y|\) to bound the absolute ratio by
\[
 C\left(1+\frac{|d|+|\log_2((4\pi^2/3)W_{\rm rel}(T))|+J_{\max}}{l}\right).
\]
By the raw and first-distance omitted estimates, Markov conditional on the rare event, and tightness of the additional offsets, their entire normalized sine contribution tends to zero in probability; so does their omitted raw packet mass. This proves (1) after bulk exhaustion. Notice that weighted-\(\ell^1\) convergence by itself would not justify dividing the sine test by \(\epsilon_N\to0\); estimate (4) is what repairs this.

## 4. Ordinary background sine projection

The fixed-time root-deleted and same-label wide/narrow brackets already established for the general high-threshold compact Palm also control additive-weighted total variation of the other-root terminal empirical measures. For the ordinary nominal stationary cloud, the sine test in the old mass frame \(c_0\) has normalized expectation/in-probability value \((\pi/4)e^{-\kappa b}\) at T by the sine profile and raw mass theorem: ordinary relative front displacement is \(O_P(1)\), and \(F_0-c_0=L+O_P(1)\), so the scaled sine test converges to \(\sin(\pi y)\), whose integral against the sine density is \(\pi/4\). Its bounded-test same-label comparison transfers it to other-root labels under the rare event by root independence and relative error estimates exactly as for the raw comparison. Under the high-terminal Palm, \(W_T/2^K\) has tight finite positive limiting law (the full packet norm) plus \(o_P(1)\) from the ordinary raw background (W/2^K→0). Thus
\[
 h_T-c_0=\log_2(W_T/W)+O(1)=l-\log_2 l+O_P(1)
\]
on compact starts and the specified high scale. Changing old mass frame to the actual current linear frame shifts sine angle only by \(O_P(l/L)=o_P(1)\); ordinary background raw/W stays tight. Its sine projection divided by old W therefore retains the limit \((\pi/4)e^{-\kappa b}\), proving (2). Equation (3) follows by adding (1),(2), and \(\epsilon_N 2^K/W\to\pi(\alpha-2)\tau/q\).

This is a genuine conditional law on the \(l/L^3\)-probability scale, including the vanishing microscopic sine coefficient of the terminal winner. The exact full stationary leading rare measure derived earlier is only at the \(L^{-2}\) scale; its saturation does not justify discarding atypical initial starts at this finer scale. Moreover (3) supplies a leading background sine value, not a rate for its angular correction. These remain necessary for an unconditional fine-speed computation.


Independent cold reconstruction checked the growing seam and delay truncation, weighted-distance sibling charge, rare-scale normalizations and current-frame sine projection.