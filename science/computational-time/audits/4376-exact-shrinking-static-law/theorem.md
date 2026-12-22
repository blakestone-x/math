# Fixed-pad trim saturation, exact near-critical projected Jensen and static shrinking-dust measure

Dec22. This proof uses the intermediate logarithmic center-motion coefficient from [the independently audited enriched static saturation argument](intermediate-static-motion.md). Use all notation of [4373](../4373-fine-projection-order/theorem.md), especially exact identity (3), uniform actual positive ratios and derivative trim bound, and (19) weighted P2 tail. Let \(a=l/L\).

**Input needed:** for every fixed narrow \(\alpha>2\), and every fixed symmetric pad \(P=A l\) with sufficiently large A, the actual candidate moving-frame correction has
\[
\frac{L^3}{l}E M_n\to2\kappa,\qquad \frac{L^3}{l}E M_{A l}\to2\kappa.
\tag{M}
\]
This is the exact per-log-bin intermediate rare-cosine coefficient summed over shrinking-dust scales; not simply the earlier normalized sine rotation theorem. Below is the remaining trim saturation argument and a full static shrinking-scale consequence. No model-specific fine speed at order \(L^{-3}\) is claimed.

## 1. Fixed broad pad A l: actual Jensen and trim saturate exactly

Take a fixed sufficiently large A (larger than A0 of self-consistency proof and at least 10). Apply the adaptive shrinking-dust law with \(d_N=a\) and its weighted-distance winner-sine proof to the symmetric frame \(P=A l,\ \theta_P=\pi/(L+2Al),\ h_P=\log_2 W-L-Al\). For terminal winner gap d from K, overshoot J, right-angle slack exactly \(Al+\log_2 W_T^{rel}+J+d\). Therefore its sine divided by \(\epsilon_P=\theta_P Al\sim\pi A a\) tends uniformly to 1 on the marked subtree (gap o(l)); omitted absolute sine norm negligible by weighted-distance estimate of 4361, as in §6 of positive log-projection theorem. The ordinary other-root sine/W→\((\pi/4)e^{-\kappa b}\) remains unchanged because center change versus ordinary frame is O_P(l)=o_P(L). On exact-height adaptive high event, \(u=W2^{-K}/a\), background sine divided by \(\epsilon_P2^K\) tends to \(v=e^{-\kappa b}u/(4A)\). Fresh independent winner and dust marks transfer as in §6, so conditional candidate ratio tends to \((\widetilde A_{\rm pkt}+v)/(A_{\rm pkt}+v)\). Uniform positive bounded ratios and all-start adaptive probability bound justify compact u-mixture. By nonnegative D_P and stationarity, monotone exhaustion yields
\[
\liminf (L^3/l)E D_{Al}\ge4A c_i EH(P_{\rm pkt})=2\kappa A.
\tag{1}
\]

Typical moving trim: raw \(L^2r\Rightarrow Y,\ EY=\kappa/2\), ordinary trim-weighted absolute distance from old narrow h_n is tight in first moments in probability by 4358's local cutoff and geometric negative tails. During continuous removal of discarded raw weights, all intermediate mass ratios to old W converge uniformly in probability to 1, since U,R→1 and r→0. Uniform intermediate projected denominator /W→π/4 (ordinary broad G_P→π/4, fresh bounded family variance, total removed mass negligible, own-frame change tiny). For discarded X its distance from intermediate broad h_P is
\[
X-h_P(W_*)=(X-h_n(W))+(A-2)l+\log_2 C_0-\log_2(W_*/W).
\]
Replacing by \((A-2)l\) in the sine derivative incurs absolute discarded-weighted mean error \(o_P(l/L)\), by θ=O(1/L), tight weighted first moment, and uniform \(W_*/W\to1\). The derivative's \(-(\theta_P/\ln2)C_*\) term O(1/L) is also o(a) uniformly. Integrating actual derivative of log raw moving sine sum over continuous deletion gives
\[
Q_{Al}/(a r)\to4(A-2) \quad\text{in probability},
\qquad (L^3/l)Q_{Al}\Rightarrow4(A-2)Y.
\tag{2}
\]
When r=0 assign any ratio value; its probability tends to zero. Intermediate weights removed need not form a single normalized trim law: replacing the sine test by the stated leading constant costs the whole discarded-weight absolute error once, so the integration argument applies regardless of removal order. The derivative correction from varying denominator is uniform as above. Deterministic negative part \( (Q_{Al})_-\le C L^{-A}/(Al)\) is negligible on scaling \(L^3/l\). Hence Fatou gives \(\liminf (L^3/l)E Q_{Al}\ge2\kappa(A-2)\).

The 4285 bounded-width theorem in natural-log physical units reads \(v_N=-\kappa/(L+3l+O(1))^2\), because \(\ln N+3\ln\ln N+O(1)=(\ln2)(L+3l+O(1))\). Therefore
\(v_N=-\kappa/L^2+6\kappa l/L^3+O(L^{-3})\).
For θ_P=\(\pi/(L+2Al)\) we have \((L^3/l)(\ln\cos\theta_P-v_N)\to 4\kappa A-6\kappa\). With input (M), exact identity gives
\[
(L^3/l)(ED_{Al}+EQ_{Al})\to4\kappa(A-1).
\]
The two lower coefficients above sum to this same number. Both thus saturate:
\[
\boxed{(L^3/l)E D_{Al}\to2\kappa A,\qquad
(L^3/l)E Q_{Al}\to2\kappa(A-2).}
\tag{3}
\]
By (2), negligible negative part and expected convergence to limiting mean, \(\{(L^3/l)Q_{Al}\}\) is uniformly integrable.

## 2. Uniform integrability of narrow trim inverse projection

The broad derivative lower bound from intermediate saturation proof is deterministic for \(P=Al\) as well: for discarded x≥\(h_P(W)+P/2+3\), derivative of the raw sine sum during deletion is ≥cP/L, since intermediate h shifts bounded and right-angle margin ≥P−O(1). Intermediate positive raw projection at most \(C WG_P\) by the deterministic ratio estimate for candidate/selected and any weight set between them (fixed-frame positive part bounded by full candidate, negative tail negligible, own shift O(θ)). The low discarded weights x below this threshold have raw ratio ≤\(C2^{-P/2}\) by the N count bound (≤8N), and their possible negative derivative contribution to log projection ≤C2^-P/P as in earlier derivative bound. Therefore
\[
Q_{Al}\ge c(P/L)(r/G_P)-C2^{-P/2}.
\]
The error multiplied by \(L^3/l\) is negligible since A≥10. Thus
\(L^2r/G_P\le C_A ((L^3/l)(Q_{Al})_++o(1))\), proving UI of \(L^2r/G_{Al}\) via (3). For narrow α, pointwise comparison \(G_n\ge c_\alpha (l/P)G_P=c_\alpha A^{-1}G_P\) in positive log-projection theorem §8 transfers UI:
\[
\boxed{\{L^2r/G_n\}_N\ \text{is uniformly integrable},\qquad
L^2 E(r/G_n)\to 2\kappa/\pi.}
\tag{4}
\]
The mean follows from \(G_n\to\pi/4\), ordinary scaled r weak limit Y, and UI. This is substantially stronger than the crude weighted tail at the deepest \(G_n=O(a)\): in particular \(a L^2E[r/G_n^2]\to0\), because \(a/G_n\) uniformly bounded by positivity, tends to zero in ordinary probability, and \(L^2r/G_n\) UI.

## 3. Narrow moving trim is negligible even in absolute expectation

Use again the exact continuous deletion log derivative. At every intermediate cloud, its projected denominator is ≥\(c WG_n\) by §1 ratio positivity and monotone truncated-sine comparing with retained child subset; moving center shift O(1) changes raw projection by o(WG_n). Derivative numerator magnitude is at most \(C\theta_n(1+|x-h_n(W)|)\). Every discarded coordinate satisfies \(x\le\log_2 W_T-L\) because all selected N weights ≥\(2^x\). Thus \(x-h_n(W)\le2l+O(1)\) uniformly. For fixed K≥6, very low discarded x<h_n(W)−Kl have combined weighted absolute error
\[
W^{-1}\sum_{\rm deep}2^x(1+|x-h_n(W)|)\le C L^{-2-K}(1+Kl)
\]
by the ≤8N bound and geometric weight (the maximum of \(2^{-z}(1+z)\) over \(z\ge Kl\) is at Kl eventually). After multiplying θ_n/G_n≤C/l this contributes only \(O(L^{-2-K})\) to log trim, negligible. On remaining discarded positions, \(1+|x-h_n|\le C_K l\), and the ratio of their weighted absolute distance to \(l rW\) converges to zero in stationary probability by the local trim moment tightness. With \(T_{\rm trim}\) this ratio intersected with non-deep positions (defined zero at r=0), we have \(0\le T_{\rm trim}\le C_K\), \(T_{\rm trim}\to0\) in probability. Derivative integration gives
\[
|Q_n|\le C a (r/G_n) T_{\rm trim}+O(L^{-2-K}).
\]
Use (4) and bounded-factor convergence to obtain
\[
\boxed{ E|Q_n|=o_\alpha(l/L^3).}
\tag{5}
\]
This controls both signs of actual moving trim, not only its negative component. In particular the earlier requested α−β trim difference is o(l/L³) by triangle inequality for every fixed α,β>2.

Combining (5) with input (M), narrow eigenvalue \(\ln\cos\theta_n=-\kappa/L^2+2\kappa\alpha l/L^3+o(l/L^3)\), known speed width and exact log identity proves
\[
\boxed{(L^3/l)E D_n\to2\kappa(\alpha-2).}
\tag{6}
\]
This saturates the shrinking-dust Jensen lower coefficient (9) exactly, for the actual selected process.

## 4. Full static narrowing-sine measure on compact state support

For terminal relative state \(w=W_{\rm rel}, P_{\rm coords}(d)\) counts in tip gaps, let \(V_N=\sum2^{X-F}[\epsilon^{-1}\sin(\theta_n(X-h_n(W)))-1]\), \(\epsilon=\pi(\alpha-2)a\). These depend only on relative shape. The previous adaptive two-time theorem A supplies lower static measure (B):
\[
\liminf (L^3/l)E g(w,P_{\rm coords},V_N)
 \ge 4(\alpha-2)c_i\int_0^\infty E_{\mu_i}g(A_{\rm pkt},P_{\rm pkt},v)\,dv
\]
for bounded continuous g≥0. We now have equality for every bounded continuous g supported in a compact range of w and V_N (count-coordinate product topology, no finite max depth required).

Proof via D_n saturation rather than assuming full rare state convergence. For sufficiently large N on \(w\le M,\ |V_N|\le M'\), at least one tip particle has p≥1/M. Its sine divided by ε tends to 1 uniformly on this range of w (upper-angle slack \((\alpha-2)l+\log_2(C_0w)\) at tip, log w bounded). Also \(G_n=\epsilon(V_N+w)/w\), which is positive and at most \(\epsilon(M'+M)\) since w≥1. Thus normalized projected weight of a tip particle is at least a fixed positive constant depending only on M,M'. Its mark variance lower in (7)'s family calculation holds because tip sine≫θ. Therefore \(D_n\ge c_{M,M'}>0\) on this support for large N. In particular \(|g|\le C_{g,M,M'} D_n\).

Let χ(u) be continuous compact-positive window in the adaptive variable \(U_N^{(a)}\). By theorem A,
\[
(L^3/l)E[\chi(U_N^{(a)})g(w_T,P_T,V_N(T))]
 \to c_i e^{-\kappa b}\int \chi(u) E g(A_{\rm pkt},P_{\rm pkt},e^{-\kappa b}u/[4(\alpha-2)])du .
\]
By §6 positive log projection theorem, the same compact-window transfer for D_n holds, with limit replacing g by \(j(P_{\rm pkt},e^{-\kappa b}u/[4(\alpha-2)])\). The total D_n mean limit (6) is exactly the entire integral of that latter kernel by entropy \(c_i EH=\kappa/2\). Therefore the complement \(1-\chi\) has scaled expected D_n mass tending to zero as windows exhaust (0,∞), in the iterated limit. The missing g contribution is absolutely bounded by \(C_{g,M,M'}\) times missing D_n, so also negligible. By terminal shape stationarity and substitution of v, the full equality follows:
\[
\boxed{
\lim_{N\to\infty}\frac{L^3}{l}E_{\rm stat} g(W_{\rm rel},P_{\rm coords},V_N)
 =4(\alpha-2)c_i\int_0^\infty E_{\mu_i}g(Z(P),P,v)\,dv.}
\tag{7}
\]
This is the exact **unconditional one-time stationary shrinking-dust measure** on compact raw relative mass and bounded renormalized sine residual, not merely a two-time adaptive lower bound. Negative-v support in this scale carries zero limiting mass. The measure has Lebesgue v times the entire terminal tip decoration, with exact intensity; its unrestricted total mass is infinite, so the compact support restriction is necessary.

This resolves the former missing static upper at shrinking scale. It does not establish the model-specific \(L^{-3}\) stationary speed constant, or higher-order rates in (7). Every claim relies on input (M) after independent audit.

Independent reconstruction checked exact fixed-pad coefficients, typical discarded-distance control, nonnegative entropy-budget saturation, uniform integrability of inverse-projected trim, the negligible narrow trim estimate, and the domination of compact-supported state tests by D_n. This is a full one-time locally finite shrinking-state law and exact leading log-scale projection coefficient, not an answer to the constant-order effective speed-width problem.
