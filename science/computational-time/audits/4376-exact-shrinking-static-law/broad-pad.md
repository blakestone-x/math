# Exact intermediate padded log-Jensen and moving-trim saturation

Dec22. Use actual positive uncut log-projection theorem and self-consistent weighted-tail bootstrap [4373](../4373-fine-projection-order/theorem.md), the two-time adaptive continuum Palm law §5 of [4365](../4365-unconditional-adaptive-rare-law/theorem.md), and 4361's shrinking sine proof. Work with deterministic pads \(P=P_N\) such that \(P/l\to\infty\), \(P/L\to0\); broad symmetric frame \(h_P(W)=\log_2W-L-P,\ \theta_P=\pi/(L+2P)\), actual \(G_P,D_P,M_P,Q_P\) as before. Put \(d_N=P/L\). Then
\[
\boxed{E D_P\sim 2\kappa P/L^3,\qquad E Q_P\sim 2\kappa P/L^3.}
\tag{1}
\]
Moreover the actual moving trim satisfies
\[
(L^3/P)Q_P\Rightarrow4Y,\quad \{(L^3/P)Q_P\}_N\text{ is uniformly integrable},\qquad
\{L^2 r/G_P\}_N\text{ is uniformly integrable},\quad
L^2E[r/G_P]\to2\kappa/\pi,
\tag{2}
\]
where r is raw discarded fraction before selection relative to old W and Y is the ordinary scaled trim law of 4349, \(EY=\kappa/2\). Thus in this intermediate shrinking regime both positive expected log-Jensen and trim contributions saturate the whole padded eigenvalue-speed difference; no actual coefficient at \(P=O(l)\) or speed difference asserted.

## 1. Intermediate adaptive sine Palm and projected Jensen lower coefficient

Consider even fixed diffusive time \(T/L^2\to b>0\) and adaptive \(U^{(d)}=W2^{-F_T}/d_N\). Compact positive u-windows have exact conditional threshold heights \(K=2l-\log_2 d_N+O(1)=3l-\log_2 P+O(1)\), for reciprocal compact typical starts. These heights diverge, are o(L), and satisfy \(2l-o(l)\le K\le3l+O(1)\). The continuum adaptive theorem §5 gives rare scale \(d_N/L^2=P/L^3\), exact-height probability coefficient \(3\kappa D_i e^{-\kappa b}u/4\), whole winning root weighted norm convergence, and actual ordinary background raw/W→\(e^{-\kappa b}\).

We need winning sine divided by \(\epsilon_P=\theta_P P\sim \pi d_N\). The weighted-distance proof of 4361 shrinking-sine law extends unchanged to these heights, since its spectral estimates require \(K=O(l), K\to\infty\), reciprocal compact starts and seam \(r_N\) nearest \(3\log_2 l\), delay \(M_N=\lfloor\sqrt l\rfloor\); lower windows remain \(L\pm(2K+B l)\), global failure and ancestry remainder o of the relative rare scale \(S=W2^{-K}/L^2\). Specifically the unique short mark's gap bound is \(r_N+M_N=o(l)\); the omitted-sibling absolute weighted-distance expectation is at most \(C S2^{-r_N}[(1+r_N)\ln L+(\ln L)^2]+o(S)\) (4361 equation (4)), and omitted raw norm ≤C S2^{-r_N}. After division by S and by P for the weighted-distance factor this tends to zero, since P≫l and 2^{-r_N}=O(l^{-3}). The proof of that estimate uses uniform bulk parent-visit kernel \(C_\delta z/L^2\) and the Mallein success sum, neither depends otherwise on K; bulk removed by the same exhaustion.

At terminal tip \(F_T=K+J\) with tight even overshoot J, \(W_T^{rel}\Rightarrow\widehat A_i\ge1\) since \(2^K/L^2\asymp1/d_N\to\infty\). For gap d=K−X of the winning root, exact right-angle slack in broad frame is
\[
L+2P-(X-h_P(W_T))=P+\log_2 W_T^{rel}+J+d .
\]
On the short marked subtree d=o(l)=o(P), J and log relative mass tight, so sine divided by \(\epsilon_P\) converges uniformly there to 1 in conditional probability. For omitted siblings, that ratio has absolute bound \(1+(|\log_2 W_T^{rel}|+J+|d|)/P\); absolute weighted norm and weighted-distance estimate above handle their contribution. Consequently whole actual winning root satisfies the absolute weighted sine closeness (10) with \(\epsilon_P\) in place of ε, and its normalized sine/(\(\epsilon_P2^K\)) tends to packet mass A. The background sine divided by old W still tends to \((\pi/4)e^{-\kappa b}\): weighted TV same-label transfer from ordinary nominal cloud on W scale as in 4361, and current center differs from old ordinary mass center by \(O_P(P+l)=o_P(L)\), since current raw mass scale \(2^K\), old W scale \(L^2\), and \(\log_2(W_T/W)=O_P(l)\). Thus on exact-height event \(F_T=K\), background projection in \(\epsilon_P2^K\) units tends to \(v=e^{-\kappa b}u/4\).

Fresh independent families at time T yield actual candidate fixed-frame projection ratio limit \((\widetilde A+v)/(A+v)\), exactly as §6 of positive log-projection theorem: use the absolute winner weighted sine closeness, bounded marks, θ_P/ε_P=1/P→0 for signed jump terms, and dust fresh variance o(1) by same-label TV other-root maximum raw/W→0, raw background/W tight. All log tests bounded by deterministic positive ratio interval. Integrate over compact u-windows with adaptive rare bound on all starts and Haar phase as in §5 continuum theorem. Since D_P≥0 and C_T stationary, monotone positive cutoffs give
\[
\liminf \frac{L^3}{P} E D_P \ge
c_i e^{-\kappa b}\int_0^\infty E j(P_{\rm pkt},e^{-\kappa b}u/4)du
=4c_iE H(P_{\rm pkt})=2\kappa
\tag{3}
\]
by 4355 entropy integral. Here \(P_{\rm pkt}\) denotes packet counts, distinct from pad P.

## 2. Typical moving trim exact weak limit

Use the realized trim from one actual stationary step, with \(U,R\to1\) in probability, \(L^2 r\Rightarrow Y\), raw scaled r UI, and ordinary locally mass-centered trimmed weighted distribution tight in absolute first position moment (4358, eqs. 1–2 and their direct cutoff/geometric-tail reasoning). In detail the whole discarded raw mass has \(rW\); with probability tending to one, its normalized weighted positions relative to the old narrow h_n are bounded in all fixed absolute moments in probability. The local cutoff places upper positions at bounded old mass-center coordinates; weighted deep tails are geometric after dividing by \(N2^{h_n}\), and \(L^2r\) bounded away from zero in probability by 4349. The event r=0 has probability tending to zero.

Continuously remove the discarded particle weights from full candidate to selected multiset as in derivative proof. Every intermediate mass \(W_*\) has \(W_*/W\to1\) uniformly in probability. The candidate normalized broad sine tends to π/4 (ordinary G_P→π/4 by shape limit and P/L→0, bounded-shift fresh mark concentration since U→1 and P2→0), and maintaining or deleting discarded raw fraction r→0 changes normalized bounded sine by o_P(1) uniformly; own center changes by o_P(1) as well. Thus \(W_*G_{P,*}/W\to\pi/4\) uniformly in probability. For discarded position X,
\[
X-h_P(W_*)=(X-h_n(W))+P-2l+\log_2 C_0-\log_2(W_*/W).
\]
The weighted first-moment absolute error divided by P from replacing the RHS by P tends to zero in probability, because P≫l and weighted E|X-h_n(W)|=O_P(1). Since \(|\sin u-\sin v|\le|u-v|\) and \(\sin(\theta_P P)/\epsilon_P\to1\), the discarded-weighted average sine divided by \(\epsilon_P\) converges to 1, uniformly along the interpolation even if relative weights being removed vary (use whole discarded absolute error bound integrated once for each weight). The derivative subtraction \((\theta_P/\ln2) C_*\) divided by \(\epsilon_P\) has magnitude ≤1/(P ln2)→0. Integrating the derivative of log sine sum over the continuous deletion therefore gives
\[
Q_P/(d_N r)\to 4
\quad\text{in stationary probability},
\tag{4}
\]
where \(\epsilon_P/d_N\to\pi\) and the intermediate denominator /W→π/4. Define arbitrary ratio on r=0. Therefore \((L^3/P) Q_P\Rightarrow4Y\). Its negative part is deterministically ≤\(C2^{-P}/P\) by §2 of positive projection theorem; since P≫l its scaled negative part →0 uniformly. Fatou applied to nonnegative positive part and weak convergence yields \(\liminf (L^3/P) E Q_P\ge4EY=2\kappa\).

## 3. Entropy-budget saturation and stronger UI

By (17), (20) in the self-consistent proof, \(E D_P=O(P/L^3)\) for \(P\gg l\). The signed motion bound (6) uses \(\theta_PE[P_2/G_P]\le C l/L^3\) by \(G_P\ge c(G_n+P/L)\), the mixed term and remainder absorbed by \(C E D_P/P\) and \(C E D_P/P^2\), respectively. Hence \(|EM_P|=O(l/L^3)=o(P/L^3)\). Known width gives \(\ln\cos\theta_P-v_N=(4\kappa+o(1))P/L^3\), since \(P=o(L)\), P≫l. Thus exact identity (3) implies \(ED_P+EQ_P=(4\kappa+o(1))P/L^3\). Combining both liminf coefficients ≥2κ establishes (1). Weak convergence of scaled Q_P in (4), nonnegative positive part with negligible negative part, and its expectation convergence to the limiting mean give UI of scaled Q_P.

For all clouds, continuously remove discarded weights. At any discarded position \(x\ge h_P(W)+P/2+3\), its distance above the intermediate left boundary \(h_P(W_*)\) is ≥P/2+1 and its distance below the upper boundary is ≥P−O(1); therefore \(\sin[\theta_P(x-h_P(W_*))]-(\theta_P/\ln2) C_*\ge c P/L\). The intermediate sine denominator is at most \(C WG_P\) by deterministic projections positivity/upper ratios (same bounds hold for intermediates as their fixed-frame weight set contains selected and is contained in candidates, and negative tails bounded). The entire discarded raw weight below that threshold is at most \(C N2^{h_P+P/2}/W=C2^{-P/2}\) in r units, and its possible negative derivative contribution to Q_P is ≤C2^{-P}/P from derivative bound (4) of earlier theorem. Consequently
\[
Q_P\ge c(P/L)\,r/G_P-C(P/L)2^{-P/2}/G_P-C2^{-P}/P
\ge c(P/L)\,r/G_P-C2^{-P/2}.
\]
Since P≫l, multiplying the error by \(L^3/P\) still tends to zero. Thus \(L^2r/G_P\) dominated by a constant times the positive part of scaled Q_P+o(1), proving its UI. Since \(G_P\to\pi/4\) in ordinary stationary probability, \(L^2r/G_P\Rightarrow (4/\pi)Y\); UI gives mean \(2\kappa/\pi\).

In particular for any deterministic sequence \(t_N\to0\) with \(t_N/(l/L)\to\infty\), take \(P=t_N L\) here. On \(G_n\le t_N\), \(G_P\le C_\alpha t_N\) by uniform frame comparison (16); the event itself has ordinary probability tending to zero by \(G_n\to\pi/4\). Then trim UI yields
\[
\frac{L^2}{t_N}E[r1_{\{G_n\le t_N\}}]
 \le C_\alpha L^2 E[(r/G_P)1_{\{G_n\le t_N\}}]\to0 .
\tag{5}
\]
This is a strict weighted trim-tail improvement at all intermediate widths \(l/L\ll t_N\ll1\), where the earlier bound was O(t_N). It does not control the deepest \(G_n=O(l/L)\) trim tail at the same relative scale.

Prior-art: see earlier targeted Mallein/Brunet-Derrida searches; no external novelty assertion. This uses exact adaptive threshold and entropy saturation to identify a genuine intermediate-order log-projection cancellation, while the finite α near-critical constants and actual speed remain open.

Independent reconstruction verified the growing seam and weighted-distance transfer, actual bounded fresh ratios, typical trim derivative estimate and entropy-budget saturation, including inverse trim UI.
