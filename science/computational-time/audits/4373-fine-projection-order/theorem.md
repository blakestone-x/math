# Positive uncut sine projection and polynomial improvement of actual projected Jensen gap

Dec22. Use the two bounded critical marked-family lattice twins of 4311, stationarity of relative cloud and \(L=\log_2 N,\ l=\log_2 L,\ \kappa=\pi^2/2\). 4285 gives in physical natural-log units \(v_N=-\kappa/L^2+O(l/L^3)\) and 4350 gives \(E P_2=O(L^{-2})\), where \(p_i=2^{X_i}/W,\ W=\sum2^{X_i},\ P_2=\sum p_i^2\). No stationary shape rate is needed for the main estimate.

**Theorem.** For fixed \(\alpha>2\) set \(h_n(W)=\log_2[C_0 W/(NL^2)]\), \(C_0=4\pi^2/3\), \(\theta_n=\pi/(L+\alpha l)\). Define the actual uncut signed sine normalized projection
\[
G_n=\sum_i p_i\sin[\theta_n(X_i-h_n(W))].
\]
For all sufficiently large N (depending on α), \(G_n\ge c_\alpha l/L\) for every cloud. If \(U_n\) is the ratio of the **unselected candidate** weighted sine sum to the old weighted sine sum, in the old fixed h_n frame, then \(U_n\in[c_\alpha,C_\alpha]\) deterministically, \(E[U_n|cloud]=\cos\theta_n\), and its genuine conditional logarithmic Jensen gap satisfies
\[
D_n=\ln\cos\theta_n-E[\ln U_n\mid cloud]\ge0,\qquad E_{\rm stat}D_n=O_\alpha(L^{-8/3}).
\tag{1}
\]
In particular this is a polynomial improvement at the actual near-critical log-projection scale, stronger than a leading \(o(L^{-2})\) cancellation, and not the full \(O(l/L^3)\) estimate needed for the fine speed.

## 1. Deterministic positivity and ratio stability

Use either (n) above or a broader symmetric padded pair with deterministic \(P=L^{1/3}\), \(h_P(W)=\log_2 W-L-P\), \(\theta_P=\pi/(L+2P)\). Write h,θ,G accordingly and \(S=WG\) for the raw sine sum.

For n, the weighted mass below \(h_n+l\) is at most \(N2^{h_n+l}/W=C_0/L\). All other positions satisfy \(h_n+l\le X_i\le\log_2W\); their angle is within \((0,\pi)\) with lower/upper distance to angle endpoints at least \(c_\alpha l/L\), since the upper position slack is \((\alpha-2)l+\log_2 C_0\). The negative sine tail (which can occur only below h_n) has absolute weighted mass of the sine at most \(CN2^{h_n}\theta_n/W\le CL^{-3}\), using \(|\sin(\theta(x-h))|\le\theta|x-h|\) and \(\sup_{z\le0}2^z|z|<\infty\). Thus \(G_n\ge c_\alpha l/L\). For P the mass below \(h_P+P/2\) is ≤\(2^{-P/2}\), and all other positions have both margins ≥P/2, giving \(G_P\ge cP/L\); corresponding negative tail ≤\(C\theta_P2^{-P}\). The same argument works for a selected cloud of N or a candidate cloud of ≤8N, in its own frame, with the constant 8 in these negligible tail bounds.

All candidate locations are ≤\(\log_2 W+1\). On their relevant upper range the function \(2^x\sin[\theta(x-h)]\) truncated to zero below h is nondecreasing: where x≥h its derivative is \(2^x[(\ln2)\sin+\theta\cos]\); for angle ≤π/2 nonnegative, and in the upper half the distance to π is at least \(c l/L\) (n) or \(cP/L\) (P), much larger than θ. Hence top-N selection maximizes this nonnegative truncated sum relative to any one-child-per-parent subset, which exists since families are nonempty. Every chosen child at x±1 contributes at least \(\frac12 2^x(s_+(x)-\theta)\), where \(s_+(x)\) is sine at x for x≥h and zero below h. Summing, then subtracting possible low negative contribution of selected particles, bounds selected fixed-old-frame sine sum below by \(\frac12 W(G-\theta)-CN2^h\theta\ge c WG\). The unselected sum has the same lower bound (subtract at most eight times the negative-tail allowance). A parent has total candidate raw multiplier at most 4, and \(s_+(x\pm1)\le s_+(x)+\theta\) on the relevant support, so unselected and selected sine sums are at most \(4W(G+\theta+CN2^h\theta/W)\le C WG\). Thus both fixed-old-frame ratios lie in a deterministic compact positive interval. The actual candidate and selected raw mass ratios \(U,R\in[1/2,4]\), so either own center differs by ≤2 from h. The shift changes either raw sine sum by at most \(C W\theta=o(WG)\). Therefore both own-frame ratios also lie in a compact positive interval.

Let \(V_s,V_c\) denote candidate old sine and cosine sums divided by old W. Then \(U_\theta=V_s/G\) is the positive candidate projected ratio and, by exact tilted symmetric walk, \(E[V_s|cloud]=\cos\theta\,G,\ E[V_c|cloud]=\cos\theta\,C\), with \(C=\sum p_i\cos(\theta(X_i-h))\). Taylor of negative log on the compact ratio interval, whose curvature is bounded above and below by positive constants, yields
\[
D_\theta\asymp \operatorname{Var}(U_\theta\mid cloud).
\tag{2}
\]
The ratios need not be independent.

## 2. Actual moving-frame log identity and one-sided trim control

Let \(S_U^{new}\) be the candidate raw sine sum at its own center \(h(WU)\), \(S_T^{new}\) the actual next selected raw sine sum at its own center \(h(WR)\), and \(S_U^{old}=WV_s\). Put
\[
M_\theta=\log(S_U^{new}/S_U^{old}),\qquad Q_\theta=\log(S_U^{new}/S_T^{new}).
\]
Since selected shape is stationary and \(\log G\) bounded at each fixed N, the exact log identity is
\[
v_N=\ln\cos\theta-E D_\theta+E M_\theta-E Q_\theta .
\tag{3}
\]
Neither \(Q_\theta\) nor \(M_\theta\) has an assumed sign.

The potential negative trim term is controlled by the derivative of the actual moving projection. Continuously remove the candidate weights of discarded particles, holding every position x fixed, so intermediate total mass \(W_*\in[W/2,4W]\) and all positions remain ≤\(\log_2W+1\). With \(S_*=\sum w_x\sin[\theta(x-h(W_*))]\) and \(C_*=\sum (w_x/W_*)\cos[\theta(x-h(W_*))]\), differentiation gives exactly
\[
\frac{\partial S_*}{\partial w_x}=\sin[\theta(x-h(W_*))]-(\theta/\ln2)C_* .
\]
For \(x\ge h(W_*)+3\) this derivative is nonnegative for large N: the lower angle margin is \(3\theta\), upper angle slack is ≫θ as in §1, and \(\sin(3\theta)>\theta/\ln2\). Otherwise its negative part is bounded by \(C\theta(1+|x-h(W)|)\), because \(h(W_*)-h(W)\) is uniformly bounded and |sin z|≤|z|. Such negative-derivative positions have \(x\le h(W)+5\). Thus summing the total increase in projection from all such removed weights (≤8N) bounds
\[
(S_T^{new}-S_U^{new})_+\le C N2^{h(W)}\theta ,
\]
by \(\sup_{z\le5}2^z(1+|z|)<\infty\). As both endpoint projections are at least \(cWG\) by §1, the negative part of log trim satisfies
\[
(Q_\theta)_-\le C\,\theta N2^{h(W)}/(WG).
\tag{4}
\]
For the broad symmetric P frame this is exponentially small uniformly, \(O(2^{-P}/P)\). This proves the needed **one-sided** bound even though moving trim need not be positive state by state. It avoids a crude \(r/P\) penalty and is stronger than bounding low sine trim in a fixed frame only.

## 3. Signed candidate frame motion and the broad projection gap

Let \(u=\ln U\). Candidate center shift is \(u/\ln2\); since G≫θ, sine rotation and log Taylor yield, with uniform remainder,
\[
M_\theta=-\frac{\theta u}{\ln2}\frac{V_c}{V_s}
     +O(\theta^2 u^2/G^2).
\tag{5}
\]
Indeed V_s≥cG and |V_c|≤4, so relative change is O(θ|u|/G)=o(1). Raw log additive conditional moments satisfy \(|E[u|cloud]|\le C P_2,\ E[u^2|cloud]\le C P_2\) by bounded ratios, conditional E U=1, Var U=(3/2)P2. Independent bounded families also give \(\operatorname{Var}(V_c|cloud)\le C P_2\). Since \(V_s/G=U_\theta\), use (2) and
\[
|V_c/V_s-C/G|\le C G^{-1}(|V_c-\cos\theta C|+|U_\theta-\cos\theta|)
\]
to bound conditional absolute signed mean of \(u\,V_c/V_s\) by \(C G^{-1}(P_2+\sqrt{P_2D_\theta})\). Thus
\[
|E M_\theta|\le C\theta E[(P_2+\sqrt{P_2D_\theta})/G]+C\theta^2 E[P_2/G^2].
\tag{6}
\]

For the broad P pair put \(V_P=\sum p_i^2\sin^2(\theta_P(X_i-h_P))/G_P^2\). Let \(Y_i=\sum_{\rm family}2^\delta\), \(Z_i=\sum_{\rm family}\delta2^\delta\), where jumps δ=±1. The mark identity \(E[Z_i|Y_i]=Y_i-1\) holds in both twins (4358), with Var Y_i=3/2. A parent's sine mark is \(Y_i\sin_i\cos\theta + Z_i\cos_i\sin\theta\), hence conditional variance is at least \((3/2)(\sin_i\cos\theta+\cos_i\sin\theta)^2\). For all x≥h_P+P/2, sine≥c P/L≫θ, so this is ≥c sin_i². For parents below this threshold, \(p_i\le2^{-P/2}/N\), so their P2 sum is ≤\(2^{-P/2}/N\), negligible even after division by \(G_P^2\ge c P^2/L^2\). Using independent-parent variance and (2), this proves
\[
V_P\le C D_P+\eta_N,\qquad
P_2/G_P^2\le C(L/P)^2(D_P+\eta_N)
\tag{7}
\]
where \(\eta_N\) is exponentially small (a polynomial in L times \(2^{-P/2}/N\) suffices). Now for the first term of (6),
\(\theta E[P_2/G_P]\le C P^{-1} E\sqrt{P_2(D_P+\eta_N)}\), and for the second \(\theta E[\sqrt{P_2D_P}/G_P]\le C P^{-1} E[D_P+\eta_N]\). Remainder bounded by \(C P^{-2}E[D_P+\eta_N]\). Using \(E P_2=O(L^{-2})\),
\[
|E M_P|\le C/(PL)\sqrt{E D_P+\eta_N}+C/P\,(E D_P+\eta_N).
\]
By (3), (4), known bounded-width speed and \(\ln\cos\theta_P=-\kappa/(L+2P)^2+O(L^{-4})\),
\[
E D_P\le C P/L^3+C/(PL)\sqrt{E D_P+\eta_N}+C/P\,(E D_P+\eta_N)+C2^{-P}/P .
\]
Absorb C/P term and use Young inequality on the square root. This gives \(E D_P=O(P/L^3+1/(P^2L^2))=O(L^{-8/3})\) at P=L^{1/3}. The loss estimate uses actual stationary selected process, not just a killed-forest eigenprojection.

## 4. Transfer to narrow near-critical projection with same polynomial rate

Write \(s_n(x),s_P(x)\) for the two sine functions in their respective old frames and keep their actual normalized sums \(G_n,G_P\). On \(h_n+l\le x\le\log_2W\), the narrow sine≥c_\alpha l/L, both angles in [0,π], and their arguments differ by O(P/L), since centers differ O(P) and widths differ O(P). Therefore \(s_P(x)\le s_n(x)+C P/L\le C(P/l)s_n(x)\). Weighted mass below h_n+l is ≤C_0/L; its contribution to G_P is bounded in absolute value by C_0/L=o(G_P), since G_P≥cP/L. The narrow negative tail is O(L^-3); hence
\[
G_n\ge c_\alpha(l/P)G_P .
\tag{8}
\]
On the very high coordinate set \(x\ge\log_2 W-Kl\), for fixed K≥6, \(s_n(x)\le C_{\alpha,K} l/L\) and \(s_P(x)\ge c P/L\) by the upper endpoint margins. Thus \(s_n/G_n\le C_{\alpha,K}s_P/G_P\) there. On the complement each p_i≤\(2^{-Kl}=L^{-K}\), yielding \(\sum p_i^2\le L^{-K}\) on that region and contribution ≤\(C L^{2-K}/l^2\) to \(V_n=\sum p_i^2s_n^2/G_n^2\). Consequently
\[
V_n\le C_{\alpha,K} V_P+C L^{2-K}/l^2.
\]
The candidate mark variance is bounded above by \(C(s_n^2+\theta_n^2)\) per independently weighted parent, so
\(\operatorname{Var}(U_n|cloud)\le C(V_n+\theta_n^2 P_2/G_n^2)\).
On the high region above, \(s_n\ge c_\alpha l/L\) as well, and on its complement use the same tiny P2 bound; hence the extra θ term is at most \(C l^{-2}V_n+C L^{-K}/l^2\). By (2), (7), and broad Jensen upper bound, this proves (1).

## 5. Scope and implications

This is genuinely stronger than leading regularized complex-projection cancellation: the projection is **uncut** (ordinary sine sign far left allowed), strictly positive on every actual state, and its actual unselected log Jensen gap controlled without conditioning. It is not a bound on the sum of all moving near-critical residuals at order \(l/L^3\), so not a full fine-speed comparison. Broad frame width \(L+2L^{1/3}\) is a device for the upper proof only. Next: use the established unconditional two-time shrinking-dust law and rare packet projection to obtain a matching-order lower bound for \(D_n\) at \(l/L^3\); upper bound at that order still needs more than (1).

Prior-art check Dec22: previously searched Mallein arXiv:1503.03762 and Brunet–Derrida–Mueller–Munier 2007 correction framework. No claim of independent novelty or externally verified proof; the analytic proof was independently reconstructed.

## 6. Matching fine-scale lower order and explicit universal liminf coefficient

The unconditional adaptive shrinking-dust law (the audited 4361 extension in /agent_notes/branching-unconditional-adaptive-shrinking-palm-0852.md) now implies
\[
\boxed{\ \liminf_N \frac{L^3}{l}\,E D_n \ \ge\ 2\kappa(\alpha-2)\ }.
\tag{9}
\]
This identifies a positive universal fine-order contribution to the actual uncut logarithmic projection, not a fine-order upper bound or exact stationary speed.

Use deterministic even \(T/L^2\to b>0\), initial maximum zero, old raw mass W. Put \(a=l/L,\ \epsilon=\pi(\alpha-2)a\), \(U_N^{(a)}=W2^{-F_T}/a\). On exact terminal high height \(F_T=K=3l-\log_2l+O(1)\) for reciprocal compact typical starts, \(u= W2^{-K}/a\) is in a compact positive interval. By 4361 and its growing seam estimate, all true terminal winner particles together, in units \(2^K\), obey not only weighted packet convergence to the tip-centered \(P\sim\mu_i\) but
\[
\sum_{\rm winner}2^{X-K}\left|\sin[\theta_n(X-h_n(W_T))]/\epsilon-1\right|\ \xrightarrow{P}\ 0.
\tag{10}
\]
Indeed in the short marked subtree the ratio converges uniformly to 1, and the omitted-sibling absolute sine projection and omitted raw mass each tend to zero by the absolute weighted-gap bound and omitted norm estimate in §2–3 of 4361. Its equation (1) records the corresponding signed consequence; (10) follows directly from that proof. The current normalized raw projection in units \(\epsilon2^K\) is consequently \(A+v+o_P(1)\), \(A=Z(P)\ge1,\ v=e^{-\kappa b}u/[4(\alpha-2)]>0\), with limits in joint distribution. The other-root raw total is \((e^{-\kappa b}+o_P(1))W\), and its sine in units \(\epsilon2^K\) converges to v.

Enrich with independent fresh one-step families at time T. For the winner, in units \(\epsilon2^K\), the fresh candidate sine numerator equals
\[
\sum_{\rm winner}2^{X-K}
[Y_i \cos\theta_n\,s_i/\epsilon+Z_i\sin\theta_n\,\cos_i/\epsilon],
\]
where s_i,cos_i are the old current-frame sine/cosine and Y_i,Z_i the bounded raw and signed marks as in §3. By (10) and \(\theta_n/\epsilon=O(1/l)\), this differs in probability from the freshly marked packet total by o(1), uniformly bounded marks and tight packet raw norm. Weighted packet convergence transfers the independent marked sums to \(\widetilde A=\sum_{d,j}2^{-d}Y_{d,j}\) (truncate finitely many tip gaps and use the weighted tail tightness; marks bounded).

For the other roots, their maximal individual raw mass divided by the **old raw W** vanishes in probability in this conditional law, not just their maximum divided by \(2^K\). This follows from the same-label additive-weight total variation bracket with the ordinary nominal process on the W scale in 4361 §4 of submacroscopic-palm.md and §4 of shrinking-sine-palm.md: ordinary nominal max raw/W vanishes by ordinary \(W_{\rm rel}/L^2\) reciprocal tightness and raw ratio convergence. More formally the ordinary quenched probability of max raw/W ≥δ tends to zero in stationary probability for each δ>0; its unconditional convergence follows from terminal stationarity and raw ratio tightness. Include this among the compact typical-start tests. The root-deleted wide/narrow weighted comparison transfers this bounded test via independence of designated winning root, as for the raw and sine background. A terminal other-root individual of weight ≥δ W would occupy a position with at least that weighted mass; if nominal max raw/W<δ, there is no nominal particle at such a position, hence a weighted-TV discrepancy ≥δ. This makes the asserted implication independent of any atom-count convergence premise.

The fresh other-root sine expectation in units \(\epsilon2^K\) is the current such sine times \(\cos\theta_n\); its conditional variance is at most
\[
C(\epsilon2^K)^{-2}\sum_{\rm other}2^{2X}
 \le C (W/(\epsilon2^K))^2
 [\max_{\rm other}2^X/W]\,[\sum_{\rm other}2^X/W]=o_P(1),
\]
since W/(\epsilon2^K)=u/[\pi(\alpha-2)] is compact and both other-root bounds hold. Thus fresh background sine remains v in conditional probability. The actual unselected normalized sine ratio \(U_n\) therefore tends in joint law on these compact high events to \((\widetilde A+v)/(A+v)\). Uniform positive bounded interval for \(U_n\) from §1 allows taking bounded log tests; the deterministic conditional gap \(D_n(C_T)\) is the expectation over these independent fresh marks minus the deterministic mean term exactly as defined, with \(\ln\cos\theta_n\to0\). It follows, by the adaptive compact-start mixture and uniform rare event bound (the proof of unconditional adaptive theorem A, with this bounded freshly marked test appended), that for every continuous compact-positive u-window \(0\le\chi\le1\),
\[
\frac{L^3}{l} E[\chi(U_N^{(a)})D_n(C_T)]
\longrightarrow c_i e^{-\kappa b}\int_0^\infty
\chi(u)\,E_{\mu_i}j\!\left(P,\frac{e^{-\kappa b}u}{4(\alpha-2)}\right)du,
\]
where \(j(P,v)=\ln(A+v)-E_Y\ln(\widetilde A+v)\ge0\). Here D_n is uniformly bounded because U_n in compact positive range, so exceptional old starts and tails transfer exactly as in theorem A; no need to assert distributional continuity of D_n as a stand-alone function of static state. Since C_T is stationary and D_n≥0, remove χ monotonically for a lower bound. Substitution \(v=e^{-\kappa b}u/[4(\alpha-2)]\), and the entropy normalization of 4355, give \(4(\alpha-2)c_i E H(P)=2\kappa(\alpha-2)\), proving (9). Thus the shrinking-dust law controls a genuine lower contribution at the targeted log-projection scale. As with the static lower measure, complementary states could contribute additional terms; no upper assertion at this scale follows.

## 7. Sharper inverse projected-mass tail and unconditional ordinary smoothing (candidate consequence)

For symmetric broad P=L^{1/3}, the previous proof actually gives a diffusive-block concentration of the **raw moving sine projection**. From (3), (4), (6)–(7) and \(ED_P=O(L^{-8/3})\), we also have \(|EM_P|=O(L^{-8/3})\), \(E|Q_P|=O(L^{-8/3})\) (negative part exponentially small). For a time block \(T=\lfloor bL^2\rfloor\), telescope the exact realized identity
\[
\log(S_T/S_0)=T\ln\cos\theta_P+\sum_{t<T}
[(\log U_{\theta_P,t}-\ln\cos\theta_P)+M_{P,t}-Q_{P,t}].
\]
The conditional mean of the first summand is \(-D_{P,t}\), conditional variance ≤C D_{P,t} by compact positive ratios and (2). Its summed nonnegative mean loss expectation is O(L^-2/3) by stationarity; summed martingale variance is same order. The frame term's **conditional** signed mean bound in §3, after taking expectation of its absolute value, is O(L^-8/3) as well (all §3 conditional Taylor inequalities were pointwise before expectation). Its conditional second moment is \( \le C E[u^2|cloud]/P^2\le C P_2/P^2\) by uniform shift comparison, so its summed martingale variance is O(P^-2)=O(L^-2/3). The trim absolute sum expectation is O(L^-2/3). Thus Chebyshev and Markov give
\[
P\{S_T/S_0<e^{-\kappa b}/2\}=O_b(L^{-2/3})
\tag{11}
\]
because \(T\ln\cos\theta_P=-\kappa b+O(P/L)\). No bound on total raw mass ratio is needed for the concentration of this moving projection.

On the event no full unselected label reaches \(H=\lceil\log_2 W+P\rceil\) (probability failure≤2^-P), compare the actual terminal **raw** mass to the killed forest on (b0,H), \(b0=\lfloor\log_2 W-L-P\rfloor\), plus low ancestry overcount with mean≤(T+1)W2^-P. Initial uncut broad G_P differs from the clipped Dirichlet principal sine of this strip by O(1/L)+O(2^-P), from bounded wall rounding, trivial negative tail and comparing angles for x within strip. Since \(G_P\ge cP/L\), the expected killed terminal raw mass is ≤C_b W G_P via the same fixed-time sine survival bound as unconditional smoothing §3. Therefore \(E[(W_T/W)/G_P(C_0); \text{no upper hit}]\le C_b\). On (11)'s good complement this ratio is ≥\(e^{-\kappa b}/(2G_P(C_T))\) by the exact identity \(S_T/S_0=(W_T/W)G_P(C_T)/G_P(C_0)\). Markov and stationarity give
\[
P(G_P<\delta)\le C_b(\delta+L^{-2/3}),\qquad \delta>0.
\tag{12}
\]
Difference of broad and ordinary unpadded sine tests is O(P/L)=O(L^-2/3) uniformly, by restricting x≥h_P-P (mass below ≤2^-{2P}) and comparing angles on interval width L+O(P); same holds for narrow θ_n. Thus (12) holds also for either ordinary unpadded or narrow G (with larger constants). For narrow \(G_n\ge c_\alpha l/L\), layer cake gives \(E G_n^{-1}\le C_\alpha(\ln L+L^{1/3}/l)\), improving one-sided negative moving trim bound via (4) to \(E(Q_n)_-=O_\alpha(L^{-8/3}/l+L^{-3}\ln L)\). For ordinary unpadded sine J, cut at e0=C L^-2/3, bad probability O(L^-2/3), truncated inverse moment E[J^-1 1_good]≤C ln L. Apply the existing compact-start smoothing bound with δ=3/5, κc=1/5 exactly as integrated inverse-tail proof in unconditional smoothing §5, now with cutoff e0 instead of \(L^{-1/2}\). Initial conditional projection J_D≥J/2 still holds because l/L=o(e0); conditional recentering shift O(l) unchanged. Integrating the same error terms proves unconditional stationary ordinary profile mean absolute error \(O(L^{-3/5}(\ln L)^{3/2})\), and signed bias at most that. These refinements require independent audit and are not a fine-speed result.

## 8. Self-consistent projected-tail bootstrap: matching fine-order actual upper bound

**Stronger theorem (supersedes §§3–4 upper exponent and §7 tail rate).** For each fixed α>2, in the actual narrow moving frame,
\[
E D_n=\Theta_\alpha(l/L^3),\qquad
|E M_n|=O_\alpha(l/L^3),\qquad E|Q_n|=O_\alpha(l/L^3).
\tag{13}
\]
The lower bound is the explicit liminf (9); the upper bound here is matching in order. In addition,
\[
P_{\rm stat}(G_n<\delta)\le C_\alpha(\delta+l/L),\qquad E G_n^{-1}=O_\alpha(l).
\tag{14}
\]
No fine coefficient or comparison of full speeds follows from this order estimate; cancellation of fine coefficients is a further problem. This is actual log projection at the desired physical scale, rather than a nominal limiting law.

### Uniform broad inequalities over a deterministic family of pads

Let \(P=tL\) with \(t\in[a_0,1]\), \(a_0=A_0 l/L\), for a fixed sufficiently large constant \(A_0\) chosen below. For large N this interval is nonempty. Keep symmetric \(h_P=\log_2W-L-P,\ \theta_P=\pi/(L+2P)\). All constants in §§1–3 may be taken independent of P in this range and independent of \(A_0\) once \(A_0\) exceeds a fixed threshold depending on α:
* All angular widths are \(L\le L+2P\le3L\), so \(\theta_P\asymp L^{-1}\). Initial weights below \(h_P+P/2\) have total ≤\(2^{-P/2}\) and remaining positive sine≥c P/L=c t. Thus \(G_P\ge c t\). Candidate/selected ratio bounds, log Taylor constants, and own-frame positive ratios are uniform since \(G_P/\theta_P\ge cP\to\infty\), and candidate max has right margin P−1.
* The derivative argument bounding negative moving trim gives \((Q_P)_-\le C2^{-P}/P\le C L^{-A_0}/P\), since l=log₂L. Take \(A_0\ge10\) so it is smaller than every polynomial error needed below.
* The large-sine mark variance calculation (7) remains uniform:
\[
V_P\le C(D_P+\eta_N),\qquad P_2/G_P^2\le C t^{-2}(D_P+\eta_N),
\tag{15}
\]
where \(\eta_N\le C L^2/N\) suffices uniformly. Indeed for \(x\ge h_P+P/2\) sine≥ct, while below it each p≤2^{-P/2}/N. The compact ratio D comparison uses the same constants.
* Uniformly for arbitrary initial/current cloud,
\[
|G_P-G_n|\le C_\alpha t .
\tag{16}
\]
On \(x\ge h_P-P,\ x\le\log_2W\), the linear angle arguments differ by O(P/L): both widths are of order L, h_P−h_n=O_\alpha(P) when P≥A_0 l, and the position range is at most L+2P≤3L. Sine is globally Lipschitz, even below its zero. The excluded weighted mass is at most \(N2^{h_P-P}/W=2^{-2P}\). This yields (16) with uniform constant. In particular \(G_P\ge c_\alpha(G_n+t)\), since \(t\le G_P/c\) and \(G_n\le G_P+C_\alpha t\).
* \(|\ln\cos\theta_P-v_N|\le C P/L^3\) by fixed bounded-width speed and P≥A_0l, using \(1/L^2-1/(L+2P)^2\le C P/L^3\). Constant independent of \(A_0\ge1\).

Use (6) in the actual exact equation (3). Its mixed square-root term is bounded by \(C P^{-1}E(D_P+\eta_N)\) using (15), and its quadratic term by \(C P^{-2}E(D_P+\eta_N)\). Retain the first term as \(\theta_P E(P_2/G_P)\), not the coarser Young bound of §3. Absorb the O(1/P) multiples of \(ED_P\) for large N. The one-sided negative trim bound is negligible. Therefore uniformly for all P in this range
\[
E D_P\le C_\alpha\left(\frac{t}{L^2}
    +\frac1L E\frac{P_2}{G_n+t}\right)+O(L^{-5}).
\tag{17}
\]
The error O(L^-5) follows from \(A_0\ge10\) and η_N exponential in N; it may be absorbed in the first term \(t/L^2\). Uniformity of these pointwise conditional estimates permits using a continuum of deterministic P values, no union probability argument is needed.

### Stieltjes self-consistency

Define the nondecreasing bounded function
\[
F(s)=L^2E[P_2\,1_{\{G_n\le s\}}],\qquad 0\le s\le1.
\]
We have \(F(0)=0\) by strict positivity and \(F(1)=O(1)\) by 4350. On the event \(G_n\le t\), (16) gives \(G_P\le C_\alpha t\); then (15) implies pointwise \(P_2\le C_\alpha(D_P+\eta_N)\). Consequently (17) gives
\[
F(t)\le C_\alpha t+\frac{C_\alpha}{L}\int_{[0,1]}\frac{dF(s)}{s+t},
\qquad a_0\le t\le1 .
\tag{18}
\]
Let \(M_N=\sup_{t\in[a_0,1]}F(t)/t\), finite since \(a_0>0\) and F bounded. For t≥a0, integration by parts for the positive finite measure dF gives
\[
\int_{[0,1]}\frac{dF(s)}{s+t}
=\frac{F(1)}{1+t}+\int_0^1\frac{F(s)}{(s+t)^2}ds
\le C M_N(1+\ln L).
\]
For the last inequality use \(F(s)\le M_N a_0\) on \(0\le s<a_0\), giving ≤\(M_N a_0^2/t^2\le M_N\), and \(F(s)\le M_N s\) on \([a_0,1]\), giving ≤\(M_N\int_{a_0}^1 ds/(s+t)\le M_N \ln(2/a_0)\). The boundary F(1)≤M_N. Divide (18) by t and take supremum:
\[
M_N\le C_\alpha+\frac{C'_\alpha(1+\ln L)}{L a_0}M_N .
\]
Constants do not depend on A0 once above its fixed preliminary threshold. Since \(La_0=A_0 l=A_0(\ln L)/\ln2\), choose fixed \(A_0\) sufficiently large that the coefficient of \(M_N\) is ≤1/2 for all sufficiently large N. This proves \(M_N\le2C_\alpha\). In particular we have the **weighted lower-tail bound**
\[
\boxed{\ L^2 E[P_2 1_{\{G_n\le t\}}]\le C_\alpha t\quad (A_0 l/L\le t\le1).\ }
\tag{19}
\]
It is stronger than ordinary unweighted profile tail control for this purpose. It was obtained by absorbing a single fixed constant, not by accumulating dyadic estimate constants.

The deterministic floor \(G_n\ge c_\alpha l/L\) now gives
\[
E[P_2/G_n]\le C_\alpha l/L^2 .
\tag{20}
\]
For rigor, split \(s<a_0\) in the measure dF: its contribution to \(\int s^{-1}dF\) is ≤\(F(a_0)/(c_\alpha l/L)=O_\alpha(A_0)\). For \(s\ge a_0\), Stieltjes integration and (19) bound it by \(C_\alpha(1+\ln(1/a_0))=O_\alpha(l)\). Divide by L². Similarly (17) at \(P=A_0l\) with (20) gives \(ED_P=O_\alpha(l/L^3)\).

Transfer §4 to the near-critical narrow frame, now at \(P=A_0l\), which meets exactly the same uniform comparisons: on \(x\ge h_n+l\), \(s_P\le C_\alpha(P/l)s_n\); weighted excluded mass ≤C_0/L=o(G_P)\) as \(G_P\ge c A_0l/L\); narrow negative part O(L^-3). Hence \(G_n\ge c_\alpha(l/P)G_P\). For \(x\ge\log_2W-Kl\), fixed K≥6, \(s_n\le C_{\alpha,K}l/L\) and \(s_P\ge cP/L\); elsewhere p_i≤L^-K. This gives \(V_n\le C_\alpha V_P+O(L^{2-K}/l^2)\), and the narrow candidate mark upper bound in §4 is unchanged. Applying (15) and \(ED_{A_0l}=O(l/L^3)\) yields \(ED_n=O_\alpha(l/L^3)\). With (9) this proves the first assertion of (13).

For completeness, the near-critical high-location mark lower estimate also gives \(P_2/G_n^2\le C_\alpha (L/l)^2(D_n+\eta'_N)\), where \(\eta'_N\) exponentially small: for \(x\ge h_n+l\), \(s_n\ge c_\alpha l/L\) and conditional variance lower from \(E[Z|Y]=Y-1\) applies; below that threshold each \(p_i\le C_0/(NL)\). Combining (6), (20) and this lower variance inequality proves \(|EM_n|\le C_\alpha l/L^3\); the mixed and square terms are even bounded by O(ED_n/l) and O(ED_n/l²), respectively.

### Diffusive concentration and ordinary inverse tail at fine rate

Use the broad pad \(P=A_0l\) just controlled. Equation (3) gives \(|EQ_P|=O_\alpha(l/L^3)\) because \(|EM_P|\le C_\alpha l/L^3\) by (6), (20), (15), and speed gap. Moreover (4) is exponentially small \(O(L^{-A_0}/P)\) uniformly for negative \(Q_P\); hence \(E|Q_P|=O_\alpha(l/L^3)\). The **expected absolute conditional mean** of M_P is also O_\alpha(l/L^3) by the conditional inequalities yielding (6) and (20). Its conditional second moment is bounded by \(C\theta_P^2 P_2/G_P^2\le C P^{-2}(D_P+\eta_N)\) by (5) or the deterministic log shift Lipschitz estimate; \(|u|\) uniformly bounded. Thus summed over \(T=\lfloor bL^2\rfloor\) stationary steps, frame martingale variance is \(O(l/(LP^2))=O(1/(Ll))\); its mean variation has expectation O(l/L). Candidate log-projection martingale variance and summed conditional Jensen loss have expectation O(l/L), and trim absolute sum expectation O(l/L). Applying Chebyshev/Markov to the telescope of §7 therefore proves
\[
P(S_T/S_0<e^{-\kappa b}/2)=O_{\alpha,b}(l/L)
\tag{21}
\]
since \(T\ln\cos\theta_P=-\kappa b+O(l/L)\).

Apply the same old-strip raw mass comparison as §7, now \(P=A_0l\). Upper-hit probability ≤\(2^{-P}=L^{-A_0}\), lower crossing expected raw penalty ≤\(C T W2^{-P}\), divided by \(W G_P\) with \(G_P\ge cP/L\) gives negligible \(O(L^{3-A_0}/P)\). The rounding of old strip and negative tail change the initial uncut sine by \(O(L^{-1}+2^{-P})=o(G_P)\), so fixed-time killed survival ≤C times its principal sine again gives \(E[(W_T/W)/G_P(C_0); \text{no upper hit}]\le C_b\). By (21), with failure O(l/L), that same ratio is at least \(e^{-\kappa b}/[2G_P(C_T)]\). Markov and stationarity give \(P(G_P<\delta)\le C_{\alpha,b}(\delta+l/L)\). Transfer by (16) to G_n (now t=A_0l/L), also to the ordinary unpadded sine at θ=π/L by angle comparison. This proves (14)'s tail. Integrating from deterministic lower floor \(G_n\ge c_\alpha l/L\) gives \(E G_n^{-1}\le C_\alpha(1+\ln(L/l)+(l/L)/(c_\alpha l/L))=O_\alpha(l)\). From derivative trim bound (4), \(E(Q_n)_-\le C_\alpha L^{-3}E[G_n^{-1}]=O_\alpha(l/L^3)\). Finally (3), the speed width bound and the already proved \(|EM_n|+ED_n=O(l/L^3)\) give \(|EQ_n|=O(l/L^3)\); combined with its negative part bound this is \(E|Q_n|=O(l/L^3)\). All conclusions (13)–(14) follow.

The ordinary unpadded profile also benefits: the old smoothing proof with cutoff \(e_0=C l/L\) now gives bad-initial probability \(O(l/L)\); truncated inverse moment \(E[J^{-1}1_{J\ge e_0}]\le C\ln L\) as before. Choose the fixed C in e0 large enough that \(J_D=J+O(l/L)\ge J/2\) on good starts in compact smoothing. β=3/5, κc=1/5 conditional mean absolute rate then still integrates to \(O(L^{-3/5}(\ln L)^{3/2})\) because this is dominated by conditional spectral and variance error, not the bad initial probability. No angular o(1/L) rate claimed.

**Remaining problem:** identify actual limiting fine coefficients, not their order. In particular the shrinking-dust Jensen liminf (9) need not exhaust \(ED_n\); the sign and exact limit of candidate center-motion and moving trim contributions also remain open at this scale. This proof gives uniform fine-scale upper controls on all three genuine log-projection residuals and a positive universal lower on one, but no proof that model-specific stationary fine-speed coefficients equal isolated-reward coefficients.

Independent cold audits checked positivity of the actual uncut sine and ratios, monotone truncated selection argument, moving-trim derivative, signed conditional frame expansion, and broad-to-narrow variance transfer. The fixed-pad self-consistency was independently reconstructed: the comparison between G_P and G_n, weighted measure F, Stieltjes boundary terms below the cutoff, and a single uniform constant absorption yield (19) and the matching-order residual estimates. The fresh family dust variance in the lower bound may use the independent-root terminal-hit charge at height log₂(W_initial)+O(1) from [4369](../4369-shrinking-sine-jensen-budget/theorem.md). The entire order result is rigorous within the stated lattice twin setting, but no exact fine coefficient or speed difference is asserted.
