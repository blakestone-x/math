# Intermediate stationary static-sine saturation and exact singular candidate-center motion

Dec 22. Dependencies: 4365 unconditional adaptive continuum Palm; absolute weighted sine proof 4361; [4373](../4373-fine-projection-order/theorem.md) §8 (self-consistent weighted tail and genuine fine order upper bounds); [Intermediate padded saturation](broad-pad.md) (audited intermediate broad-pad equality). This theorem identifies the full actual intermediate static law and exact moving candidate log correction in narrow and fixed O(log L) padded frames. It uses nonnegative intermediate Jensen saturation, not a rate of leading rare-state entropy convergence.

Notation: \(L=\log_2 N,\ l=\log_2 L,\ a=l/L,\ \kappa=\pi^2/2\); \(c_i=3\kappa D_i/(8\ln2)\), \(\mu_i\) terminal tip-centered packet law, raw norm \(Z(P)=\sum_d2^{-d}P(d)\), freshly marked norm \(\widetilde Z\) under independent bounded additive family marks, entropy \(H(P)=E[\widetilde Z\ln\widetilde Z]-Z\ln Z\ge0\). The identity \(c_i E_\mu H=\kappa/2\) is 4355. Stationary cloud raw mass \(W\), tip F, relative mass \(w=W2^{-F}\), counts \(\mathcal P(d)\) at even gaps from F, raw weight fractions \(p_v\), \(P_2=\sum p_v^2\).

Let \(t=t_N\) be any deterministic sequence with \(a=o(t)\), \(t=o(1)\), and use broad pad \(P=tL\), frame \(h_P(W)=\log_2W-L-P\), angle \(\theta_P=\pi/(L+2P)\), normalized actual sine \(G_P\), \(\epsilon_P=\theta_P P\sim\pi t\). Define static observable \(V_P=w(G_P/\epsilon_P-1)\).

**Theorem A (full stationary intermediate static law).** For every bounded continuous test f of \((w,\mathcal P,v)\) vanishing outside a bounded set in coordinates w and v,
\[
 {L^2\over t} E_{\rm stat}f(w,\mathcal P,V_P)
 \longrightarrow 4c_i\int_0^\infty E_{\mu_i} f(Z(P_{\rm pkt}),P_{\rm pkt},v)\,dv.
 \tag{A}
\]
The topology for \(\mathcal P\) is coordinatewise discrete, w,v usual. This is an equality of full locally finite static measures, not only an adaptive-start lower measure. It holds at every intermediate scale \(l/L\ll t\ll1\). The deepest \(t\asymp a\) equality will require additional fine-scale saturation.

For the next theorem fix *any one* of the following genuine mass-centered frames, independently of t: narrow \(h_*(W)=\log_2(C_0W/(NL^2)),\ \theta_*=\pi/(L+\alpha l)\), fixed α>2; or fixed logarithmic symmetric pad \(P_*=A_*l,\ h_*=\log_2W-L-P_*,\ \theta_*=\pi/(L+2P_*)\), where fixed \(A_*>0\) is sufficiently large for §8 estimates (any \(A_*\ge A_0\) works). Denote its normalized sine \(G_*\), candidate raw multiplier \(U\), log \(u=\ln U\), candidate old-frame cosine divided by old W denoted \(V_c^*\), and signed conditional statistic
\[
 \Psi_*=-E[u V_c^* \mid\mathrm{cloud}].
\]
Let \(M_*\) denote the actual candidate log sine motion from old frame to candidate's own mass center, as in the positive-log-projection theorem.

**Theorem B (weighted intermediate law and exact candidate-center motion).** For any bounded continuous f of one positive variable, supported in a compact-positive interval,
\[
 {L^2\over t} E_{\rm stat}[\Psi_* f(G_*/t)]
 \longrightarrow {2\kappa\over\pi}\int_0^\infty f(s)\,ds.
 \tag{B}
\]
This suffices to identify the exact singular mean:
\[
 {L^2\over l}E_{\rm stat}[\Psi_*/G_*]\longrightarrow
             {2\kappa\over\pi}\ln2,\qquad
 {L^3\over l}E_{\rm stat}M_*\longrightarrow2\kappa.
 \tag{C}
\]
These are genuine unconditional fine-scale moving-frame coefficients, independent of the two marked-family models. They do not assert a model-specific *next* \(L^{-3}\) coefficient (the log-width leading term at \(l/L^3\) is common).

## 1. Rare Palm kernel at intermediate widths, enriched tests

For even deterministic T/L²→b>0 start stationary, tip zero, old mass \(W_0\). At t as above use adaptive \(U^{(t)}=W_0 2^{-F_T}/t\) and exact adaptive even thresholds as in 4365 §5. Conditional on exact height on compact typical starts, \(u_0=U^{(t)}\) lies in a compact positive interval, \(K=2l-\log_2t+O(1)=O(l)\to\infty\), \(w_T\Rightarrow A=Z(P_{\rm pkt})\), winning full packet converges weighted ℓ¹, actual other-root raw/W0→\(e^{-\kappa b}\), other-root max/W0→0. The last stronger maximum reduction uses independent unrestricted-root hit charges at threshold \(K'\) nearest even \(\log_2(\eta W_0)\) for fixed \(\eta>0\); their unconditional total probability O(L^-2) by 4365's direct bound, multiplied by designated winner event prob then summed over roots gives o of rare event scale. Thus no assumption about background particle counts after conditioning is needed.

The broad-pad saturation note proves on these events the absolute weighted sine closeness of winner to \(\epsilon_P\), not just net projection. Its proof uses growing seam \(r_N\sim3\log_2 l\), short delay \(\sqrt l\), omitted weighted gap moment \(\le C S2^{-r_N}[(1+r_N)\ln L+(\ln L)^2]+o(S)\) at rare scale S. Since P≫l, both the short-gap and omitted divided-by-P errors vanish. The same proof with the fixed narrow or fixed-log pad sine scale \(O(l/L)\) establishes absolute winner sine closeness to its corresponding margin: near tip, for narrow frame \(\theta_*[(\alpha-2)l+\log_2 C_0+\log_2w_T+J+d]\), and for fixed-log pad \(\theta_*[A_*l+\log_2w_T+J+d]\); after division by the leading positive factor \(O(l/L)\), short-mark d=o(l), omitted distance/l error and tight \(\log_2w_T,J\) suffice. Thus fixed-frame winner total raw sine is \(O_P(a)2^K=o_P(t)2^K\). No need for a rate of whole weighted packet convergence.

For every one of these frames, the other-root terminal raw sine/W0→\(\beta e^{-\kappa b}\), \(\beta=\pi/4\), by ordinary profile and actual root-deleted weighted TV transfer in 4361. Current versus old ordinary center changes by \(O_P(P+l)=o(L)\) for broad and \(O_P(l)\) for fixed frames, and bounded sine tests change by o_P(1). Hence on exact-height events:
\[
 (w_T,\mathcal P_T,V_P(C_T),G_*(C_T)/t)
 \Rightarrow (A,P_{\rm pkt},v,\beta e^{-\kappa b}u_0/A),
 \qquad v=e^{-\kappa b}u_0/4 .
\]
Enrich with independent fresh marks at time T. Broad old candidate sine in units \(\epsilon_P 2^K\) tends to \(\widetilde A+v\), since winner sine/ε→1 in absolute weighted norm, θ/ε→0, and background centered variance ≤C(max other/W0)(other total/W0)=o_P(1). Conditional Jensen gap D_P therefore has integrated limit \(j(P_{\rm pkt},v)=\ln(A+v)-E\ln(\widetilde A+v)\ge0\) when multiplying by any bounded continuous test of the displayed old-state variables; the conditional fresh log is uniformly bounded and old test is fresh-independent. Likewise fixed-frame raw fresh multiplier \(U\Rightarrow\widetilde A/A\), \(V_c^*\Rightarrow-\widetilde A/A\), since fixed-frame old angle at bounded tip gap tends π, the root packet is tight and background raw fraction→0. Both u and V_c are uniformly bounded. Therefore inserting \(\Psi_*\) into the fresh-independent test gives limiting \(E[(\widetilde A/A)\ln(\widetilde A/A)]=H(P_{\rm pkt})/A\). These are joint kernels; no distributional continuity of bare conditional D_P or Ψ is presumed.

Using the adaptive uniform all-initial-cloud rate bound, finite exact-height grid and Haar phase mixture of 4365, multiplying by any compact-positive continuous window χ(u0) gives the preceding limiting kernels integrated against \(c_i e^{-\kappa b}\chi(u_0)du_0\mu_i(dP_{\rm pkt})\) after scaling \(L^2/t\). This holds for ordinary bounded state tests and for the tests with D_P or Ψ inserted as described.

## 2. Remove all complementary states via actual intermediate saturation

By the broad-pad saturation theorem \(L^2 ED_P/t\to2\kappa\). This is the full stationary mean. The adaptive-window D_P limit when old state test is one is
\[
 c_i e^{-\kappa b}\int_0^\infty \chi(u_0)E j(P_{\rm pkt},e^{-\kappa b}u_0/4)du_0.
\]
Exhausting the positive axis with continuous compact-positive windows \(0\le\chi\uparrow1\) yields \(4c_i E H=2\kappa\). Thus the scaled nonnegative D_P weight of EVERY remaining state outside these adaptive windows vanishes in the iterated limit: first N→∞ in limsup, then exhaust windows. This uses the total equality, not relative rarity of atypical starts by itself.

For A, the support restrictions of f give \(w\le K,\ |V_P|\le K\) for some fixed K. The top raw particle has normalized weight p_tip=1/w≥1/K; its sine coefficient is \(\sin(\theta_P(P+\log_2w))\asymp\epsilon_P\) uniformly there (as P≫l→∞ and w bounded). Moreover \(G_P=\epsilon_P(w+V_P)/w\le C_K\epsilon_P\), since w≥1. The conditional variance lower estimate from \(E[Z|Y]=Y-1\), applied just to this top parent, therefore gives \(D_P\ge c_K>0\) on the support: the parent's projected fluctuation coefficient is \(p_{\rm tip}\sin_{\rm tip}/G_P\ge c_K\), and θ_P/sin_tip=O(1/P). Conditional reproduction ratios are compact positive, so log-Jensen is bounded below by a fixed multiple of variance. Consequently \(|f|\le C_f D_P\) pointwise. The omitted static expectation after inserting χ is bounded by \(C_f E[(1-\chi)D_P]\), whose scaled iterated limit is zero. On inserted windows use §1 and substitute \(v=e^{-\kappa b}u_0/4\); integrating gives full measure (A). No lower bound on w−Z or diffuse tails is needed before saturation.

For B, \(|\Psi_*|\le C P_2\) uniformly: decompose \(E[u V_c^*]=E u\,E V_c^*+\operatorname{Cov}(u,V_c^*)\); conditional |Eu|≤C P2, E u²≤C P2, and Var \(V_c^*\le CP_2\), with bounded means. On support \(G_*/t\le K\), frame comparison gives \(G_P\le C_K t\), so the uniform high-location mark lower estimate (15) yields \(P_2\le C_K(D_P+\eta_N)\). Thus omitted contribution for weighted test Ψ f is bounded by \(C_f E[(1-\chi)D_P]+C_f \eta_N\). The error \((L²/t)\eta_N\to0\) uniformly since \(t\gg l/L\) and η_N exponentially small. Again saturation removes every state not in the adaptive windows. On the windows use §1 enriched limit \(\Psi_*\to H(P_{\rm pkt})/A\) in the conditional-tested sense. Then full limiting integral equals
\[
 c_i e^{-\kappa b}\int_0^\infty E_{\mu_i}
 \left[H(P_{\rm pkt})/A\; f\bigl(\beta e^{-\kappa b}u_0/A\bigr)\right]du_0
 = {c_i EH\over\beta}\int_0^\infty f(s)ds
 = {2\kappa\over\pi}\int f(s)ds .
\]
The cancellation of A under change of variables requires no finite packet mean. B is established for signed tests, and also for bounded compact-positive interval tests with Lebesgue-null boundary, by approximating their discontinuities with continuous upper/lower cutoffs **weighted with P2** rather than signed Ψ alone. Indeed repeat exactly the same saturation argument for \(P_2 f(G_*/t)\). Its rare limit is \(E[\sum_d4^{-d}P_{\rm pkt}(d)/A^2]\) conditional on the packet. After substitution this yields constant density \(c_i E[\sum4^{-d}P_{\rm pkt}(d)/A]/\beta\), finite since \(\sum4^{-d}P≤A\). It dominates |Ψ|-weighted errors and has no atoms, so boundary approximation is justified.

## 3. Logarithmic summation and exact motion

The §8 weighted-tail bound (19) for G_n transfers to fixed-log frame G_* by \(|G_*-G_n|\le C_* a\), with \(G_*\ge c_*a\) deterministically:
\[
 L^2 E[P_2 1_{\{G_*\le s\}}]\le C_*(s+a)\quad (s\ge0).
\]
For s below \(A_0a\) use monotonicity and evaluate bound at a constant times a; for larger s use frame comparison and adjust constant. Also \(|\Psi_*|\le CP_2\). Thus weighted reciprocal tails are bounded by Stieltjes integration: for \(0<\gamma<1\),
\[
 L^2 E[|\Psi_*|/G_*;\ G_*\ge L^{-\gamma}]\le C(\gamma\ln L+1),
\]
and for \(0<\delta<1\),
\[
 L^2 E[|\Psi_*|/G_*;\ G_*\le L^{-\delta}]\le
 C((1-\delta)\ln L+1).
\]
For the lower interval split at a constant times a; below it use floor ca so O(1) total, above it use F(s)≤Cs. These bounds suffice for edge-range control after division by l. Constants independent of γ,δ in (0,1).

Fix \(0<\gamma<\delta<1\). By (B) for f(s)=1_{[1,2)}(s)/s, justified by the positive P2 domination above,
\[
 L^2 E[\Psi_*/G_*;\ t\le G_*<2t]
       \ \longrightarrow\ (2\kappa/\pi)\ln2 .
\]
The convergence is uniform when t ranges in \([L^{-\delta},L^{-\gamma}]\): otherwise one can choose a violating deterministic t_N in that range along a subsequence, extend it arbitrarily to a sequence in the range on other N, and contradict theorem B, since all such sequences have \(a\ll t\ll1\). Partition the middle interval into disjoint half-open dyadic bins with t starting at \(L^{-\delta}\) and doubling, retaining complete bins. Their number is \((\delta-\gamma)l+O(1)\); any remaining partial bin lies in a full admissible bin and its absolute weighted reciprocal bound is uniformly O(1) by the transferred weighted tail. Uniform convergence allows summation and division by l, giving middle contribution \((\delta-\gamma)(2\kappa/\pi)\ln2\). The two edge bounds above, divided by l, permit sending γ↓0, δ↑1 to obtain the first limit in (C).

Finally use the actual candidate frame-motion Taylor identity (5) of the positive-log-projection note:
\[
 E M_*=-{\theta_*\over\ln2} E[u V_c^*/V_s^*]
              +O(\theta_*^2 E[u^2/G_*^2]).
\]
Here \(V_s^*/G_*\) is the old candidate sine ratio with conditional mean \(\lambda_*=\cos\theta_*\). Replace \(1/V_s^*\) by \(1/(\lambda_*G_*)\) using
\[
 |E[u V_c^*(1/V_s^* -1/(\lambda_*G_*))\mid\mathrm{cloud}]|
       \le C\,\sqrt{P_2 D_*}/G_*,
\]
from compact positive ratios, bounded Vc, conditional \(Eu²≤CP_2\) and projected variance \(\asymp D_*\). In either fixed frame, the high-sine variance lower estimate gives
\(P_2/G_*^2\le C_* a^{-2}(D_*+\eta_N)\), as §8 for G_n and (15) for fixed P_*. Thus the expected denominator-replacement error after multiplying θ is O(ED_*/l)=O(L^-3), and the Taylor remainder O(ED_*/l²)=O(1/(L³ l)); both o(a/L²). Here \(ED_*=O(a/L²)\) by §8 (for P_*=A_*l use (17),(20)). We have proved
\[
 E M_*={\theta_*\over\lambda_*\ln2} E[\Psi_*/G_*]+o(a/L²).
\]
Use first limit of (C), \(\theta_*\sim\pi/L\), \(\lambda_*\to1\), to obtain second limit \(2κ\).

## Scope and next step

A gives complete intermediate static rare law for every a≪t≪1; B and C identify the full singular moving coefficient from all logarithmically intermediate widths. No need to guess uniform rate of leading rare Jensen law or exchange order of divergent fixed-B integrals. It uses exact intermediate budget saturation and controls both end tails by the quantitative P2 weighted bound. The deepest t≈a static equality is not automatic; it becomes possible after controlling negative moving trim at order o(a/L²) and using exact identity plus known Jensen lower, as in separate ongoing trim audit. Independent reconstructions checked the full Jensen-weighted saturation and the signed enriched Ψ test, the positive P2 dominance at bin boundaries, uniform dyadic limit, endpoint tails, and conditional denominator Taylor estimate. No external novelty or review claim.