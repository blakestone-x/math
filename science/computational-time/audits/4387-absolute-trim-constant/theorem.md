# Uniform integrability of actual trimmed first position moment and exact trim constant

Dec22. This closes the positive old-cutoff distance UI obstacle at the true \(L^{-3}\) scale. Dependencies: 4350 uniform two-wall heat kernel and stopped Duhamel upper; 4379 direct static upper §§3–5 (central lower for J-regular starts, exponential cap/rank central lower for tiny J, recovery from small Wrel); [inverse-log uniform integrability](inverse-log.md); 4349 stationary local wave and 4358 adaptive center / two-phase trim moment. No assumption that product of two UI variables is UI.

Notation \(L=\log_2 N,\ l=\log_2L,\ a=l/L,\ \kappa=\pi²/2,\ C_0=4π²/3\). In fixed narrow frame \(h=h_n(W)=\log_2[C_0W/(NL²)]\), \(\theta=\pi/(L+\alpha l)\), fixed α>2, \(G=\sum p_i\sin(\theta(X_i-h))\) and S=WG. Actual one-step discarded set is D with raw weights \(2^X\), \(r=\sum_D2^X/W\); denote moving trim log correction \(Q_n=\log(S_U^{new}/S_T^{new})\) from positive log-projection theorem. Subscripts T as time horizon below refer to terminal observation; \(S_T^{new}\) here is the selected next raw sine in own frame, not time T.

**Theorem.** The stationary variables
\[
 B_N^\mathrm{abs}= L² \sum_{\rm discarded} {2^X\over WG}|X-h|
\]
are uniformly integrable. Their distance tails vanish in expectation uniformly asymptotically:
\[
 \lim_{M\to\infty}\limsup_N
 L² E\sum_{\rm discarded,\ |X-h|>M}
 {2^X\over WG}|X-h|=0.
 \tag{1}
\]
The same holds without the factor |X−h| (UI of \(L²r/G\), already known by another method). Consequently the actual moving trim has exact universal constant
\[
 \boxed{L³ E Q_n\ \longrightarrow\ 2\kappa\left({7\over6}-{1\over\ln2}\right).}
 \tag{2}
\]
In particular this is a finite \(L^{-3}\) constant, not just the earlier negligible \(l/L³\) budget. It is negative, because the fixed linear mass center is to the right of the typical two-phase effective left zero on average. It does not itself give the model-specific next speed coefficient.

## 1. Uniform old-frame heat tail for a high discarded coordinate

Fix large b as in direct static lower proof; use deterministic even observation time T nearest bL², or any remaining time in [0.9 bL²,1.1 bL²] after short recovery. Start from arbitrary deterministic initial cloud of raw W_0, integer old center
\(c=\lfloor\log_2(W_0/(NL²))\rfloor\), so \(N2^c\asymp W_0/L²\). Use fixed old-frame tails \(H_t(x)=N^{-1}\#\{X(t)-c\ge x\}\), \(u_t(x)=2^x H_t(x)\). The exact deterministic mean update plus centered offspring-noise recursion is \(u_{t+1}(x)=\min(2^x,Pu_t(x)+\eta_t(x))\) from 4345/4350, with P symmetric nearest-neighbor mean.

For every integer \(x\in[X_0,C_1l]\) (X_0 fixed large below, C_1 any fixed constant), choose fixed lower wall c+A with A<0 fixed, and upper integer \(H=\lceil\log_2W_0+2l+\gamma x\rceil\), where \(0<\gamma<1\) fixed sufficiently close to one. The strip width \(D=H-c-A=L+O(l)\) uniformly in the specified range. Full unrestricted martingale bound gives upper-hit probability ≤\(W_0 2^{-H}\le L^{-2}2^{-\gamma x}\). On no upper hit, iterate exact recursion upper bound as 4350:
\[
 u_T(x-1)\le 2^A+(P_{A,H-c}^{T}u_0)(x-1)+M_T(x-1).
\]
The deterministic heat term is ≤\(C_b(x+1)\) by one-wall endpoint kernel ≤C(x−1−A)/(T+1) and \(\sum u_0=2W_0/(N2^c)\le4L²\).

The stopped parent-wise martingale noise has second moment
\[
 E[M_T(x-1)^2\mid C_0]\le C_b (x+1)^2 2^{\gamma x}
 \tag{3}
\]
uniformly all starts. Proof exactly the (*) argument of 4350, but we retain x dependence and only need second moment, not Freedman. For a parent at y=H−d near upper wall (d≤D/4), two-wall kernel with source endpoint distance x−1−A≤C_1 l+O(1) and target upper distance small gives uniform \(C(x+1)(d+1)/L³\). The original reflection/three-segment proof is uniform for source distance ≤D/10 (starting-to-ending separation≥cL), not only fixed source distance. Geometric sum of upper-tail child contributions gives centered per-family increment bound \(C(x+1)2^y(d+1)/[(N2^c)L³]\). For far parent use \(C2^y/(N2^c)\), as before. Stop after first selected upper hit, so all earlier selected labels are inside the full upper-killed forest. Expected integrated parent visits at y ≤\(2d W_0 2^{-y}\) by tilted halfline Green, regardless of starting cloud. Sum squared increments and take expectations by martingale orthogonality:
\[
 C(x+1)^2 \frac{W_0 2^H}{(N2^c)^2 L^6}\sum_{d\ge1}2^{-d}d(d+1)^2
 + C\frac{W_0 2^H}{(N2^c)^2}\sum_{d>D/4}d2^{-d}.
\]
First term ≤\(C(x+1)^2 2^{\gamma x}\) since \(W_0/(N2^c)\asymp L²\) and \(2^H/W_0\asymp L²2^{\gamma x}\); second exponentially small even when x≤C_1 l. This proves (3). No conditional lower-bound on raw W_0 or ordinary profile needed.

Choose X_0 so \(2^A+C_b(x+1)\le(1/4)2^{x-1}\) for x≥X_0. If \(H_T(x-1)>0.7\) without upper hit, then stopped M must exceed \(c'2^x\). Chebyshev (3) plus upper failure yields conditional probability ≤\(C(x+1)^2 2^{-(2-\gamma)x}+CL^{-2}2^{-\gamma x}\). For next candidate step T→T+1, mean normalized candidate count above old coordinate x is \(\mathcal K H_T(x)\le(5/4)H_T(x-1)\), at most .875 when that parent tail ≤.7. Independent bounded families conditional Hoeffding makes chance of candidate count>N then exp(-cN). Any discarded particle at or above coordinate x implies candidate count there >N (top-N rule, including ties). Therefore
\[
 \Pr(\exists\text{ next discarded at }X\ge c+x\mid C_0)
 \le C_b(x+1)^2 2^{-(2-\gamma)x}
        + C L^{-2}2^{-\gamma x} +e^{-cN}
 \quad(X_0\le x\le C_1l).
 \tag{4}
\]
This is a bound on the actual count event: no label retention assumption for discards themselves.

## 2. Central true projection lower and good/bad initials

Let \(J_0\) be the ordinary unpadded initial sine at h0=log₂(W_0/(NL²)); it differs from initial narrow \(G_0\) by O(a) uniformly. Choose fixed K_0 sufficiently large so regular \(J_0\ge K_0a\) implies \(J_0\asymp G_0\). Section 3 of 4379 direct static upper gives genuine central retained raw Y≥c W_0 J_0 outside uniform failure O(L^-A) for arbitrarily large fixed A. On initial \(W_{\mathrm{rel},0}\ge L^\epsilon\) and tiny \(J_0<K_0a\), section 4 gives central raw Y≥c W_0/L by rank coupling outside superpolynomial failure probability. The high-prob mass-frame shift |h_T−h0|≤C l follows from these raw lower bounds and uniform upper Ville \(W_T\le W_0 L^A\), since J_regular≥K_0a. The terminal narrow raw positive weighted sine function, 2^x sin(θ(x−h)), is nondecreasing on positions up to F_T (margin at tip ≥c l/L); thus rank-coupled central virtual mass also gives positive actual sine at least cY. Negative sine mass ≤C W_T L^-3 by deterministic weighted lower-tail geometry. Since S_T≥c_\alpha a W_T, negative part is o(S_T), hence actual signed S_T≥c'Y (positive part≤S_T+small S_T). Therefore on central-good event:
\[
 S_T\ge c W_0 G_0\quad\text{regular initial},\qquad
 S_T\ge c W_0/L\quad\text{tiny initial with recovered mass}.
 \tag{5}
\]
No chance of bad log projection ratio inferred from mean alone; these are the genuine-label/rank subforest lower events of 4379.

If initial \(W_{\mathrm{rel},0}<L^\epsilon\), use section5 recovery stopping time τ=o(L²) with conditional failure O(L^-A), then reset old frame and mass at recovered cloud and apply all uniform estimates conditional on it; remaining observation time still in the prescribed diffusive interval. Small initial stationary probability is \(O(L^{-2+2\epsilon})\) by \(P_2\ge1/Wrel²\), choose ε=1/16. Our later bound on the entire desired moment uniform over every recovered deterministic cloud is O(Ll), so the initial small-mass event will be negligible without any restriction on recovered G distribution or shift from original frame.

On central-good event use also \(W_T\le W_0 L^A\) (for recovered case W0 means reset mass). Any discarded position X in next step satisfies \(N2^X\le W_{T+1}\le4W_T\), so old coordinate x=X−c≤C_1 l for fixed C_1=A+3. Choose γ sufficiently close to 1 that \((1-\gamma)C_1<1\). Failure of Ville, central lower or recovery, each ≤L^-A or superpoly, contributes o(1) even after multiplying by deterministic maximal positive \(L²\sum_D2^X|X-h_T|/(W_T G_T)\le C L³\) (since positive distance ≤2l+C, G_T≥ca, r≤4). Negative absolute moment has even smaller deterministic bound, see below.

## 3. UI of positive discarded moment

On regular central-good event, a single old bin x contains at most 8N discarded particles, each with weight \(2^{c+x}\). With (5), the aggregate normalized weight obeys
\[
 L² \sum_{\mathrm{discard}\ at\ c+x}2^X/S_T \le C 2^x/G_0 .
\]
Moreover \(W_T\ge S_T\ge c W_0 G_0\), so actual positive relative distance
\((X-h_T)_+\le(x+\log_2(1/G_0)+C)_+\).
Consequently the expected positive contribution from bins x≥X_0 is bounded conditional on initial cloud by
\[
 {C\over G_0}\sum_{X_0\le x\le C_1l} 2^x(x+g_0+C)
 [C(x+1)^2 2^{-(2-\gamma)x}+CL^{-2}2^{-\gamma x}+e^{-cN}],
 \qquad g_0=\log_2(1/G_0)\ge0.
 \tag{6}
\]
We used the uniform count bound (4) for presence of any discard in that bin; no independence of central-good or raw ratio events is needed because their restrictions only reduce its probability. The \(L^{-2}\) term after sum is ≤\(C L^{-2+(1-\gamma)C_1} l(l+g_0)/G_0\), negligibly small even after expectation, by inverse-log UI (or deterministic floor for weaker needed bound). The exp term likewise. Main term is summable \(\sum (x+1)^2(x+g_0+C)2^{-(1-\gamma)x}/G_0\).

To obtain (1) for positive distance, multiply each regular-event bin bound by \(1_{x+g_0+C>M}\). For x≥M/2−C sum the exponential tail with inverse-log UI, tending to zero uniformly asymptotically as M→∞. For x≤M/2−C, the indicator forces \(g_0\ge M/2\); full exponential sum times \((1+g_0)/G_0\) is controlled by the inverse-log weighted UI from §4 deepest saturation. Bins x<X_0 (including arbitrary negative) use no probability estimate, but \(\sum_{x<X_0}2^x(x+g_0+C)_+\le C_{X_0}(1+g_0)\), and for positive distance>M these force \(g_0\ge M-X_0-C\), so same inverse-log UI gives vanishing tail. This handles all regular initial states without assuming independence of cutoff and inverse projection.

On tiny J_0 initial states with recovered mass, (5) replaces the weight bound by \(CL 2^x\), position distance by \(x+l+C\). The same sum (6) with replacements and trivial lower bins gives a uniform conditional bound O(Ll) for the ENTIRE positive moment. Improved inverse projection tail §4 deepest saturation (with ρ=1/4 and transfer from broad to unpadded) gives initial tiny probability
\[
 P(J_0<K_0a)\le P(G_0\le C a)\le C a^{1+\rho}+C L^{-1/2}a^{1-\rho}
       =o(1/(Ll)).
\]
Indeed \(Ll\,a^{1+\rho}=L^{-\rho}l^{2+\rho}\to0\) and \(Ll\,L^{-1/2}a^{1-\rho}=L^{\rho-1/2}l^{2-\rho}\to0\). Thus all tiny-initial contributions vanish. For small initial Wrel recovered via τ, in regular recovered case (6) entire bound ≤\(C(1+\log1/G_0)/G_0\le C L\) by deterministic floor ca, plus negligible upper-hit term even with deterministic bound. Tiny recovered case O(Ll). Multiply uniform O(Ll) by P(initial small)=O(L^-2+2ε), giving o(1). This accounts for all small and bad initial states at genuine constant speed scale.

Negative distances have deterministic geometric bound: for arbitrary current cloud \(N2^{h_T}/W_T=C_0/L²\), so
\[
 L²\sum_{D,\ X<h_T-M} 2^X |X-h_T|/(W_T G_T)
 \le C (M+1)2^{-M}/G_T
\]
using ≤8N discarded particles and sup_{z≥M} z2^-z. Bounded/UI inverse moment controls these tails uniformly. Hence (1) for both signs. For the full random variable UI, restrict distances to |X−h|≤M; their contribution ≤M L²r/G. This latter family is UI from fixed log-pad saturation / move proof, or repeat the positive-bin main argument without the distance factor: high-old-coordinate mass tails exponentially summable, bounded old coordinates controlled by inverse UI, tiny/recovered initial states negligible. Thus truncate high value on bounded-distance part then use (1) to prove full UI. No product of separate UIs is used.

## 4. Evaluate the exact moving trim constant from stationary two-phase wave

On ordinary stationary probability, local count wave and current/raw next U,R ratios satisfy U,R→1, G→β=π/4, C→0 (normalized cosine). Predicted and actual cutoff relative old h is tight by 4349 local wave/minimum and count concentration, negative discarded positional weights have uniform geometric tails (as above). For continuously removing discarded weights from candidate-own to selected-own frame, h(W_*)−h(W)=o_P(1) uniformly in interpolation, and normalized sine denominator S_*/W→β uniformly: candidate old-frame bounded sine converges by fresh variance P2→0, raw ratio U→1, bounded shifts and r→0; deleting weights changes normalized bounded sine by o_P(1). Likewise intermediate cosine C_*→0 in probability. Exact logarithmic trim derivative is
\[
 dQ_n = {2^X\,[\sin(\theta(X-h(W_*)))-(\theta/\ln2)C_*]\over S_*}
 \ d(\text{fraction of this particle's raw weight removed}).
\]
For bounded old coordinate X−h, divide sine by θ and get (X−h)+o_P(1), uniformly for bounded coordinates and interpolation. Derivative −C_*/ln2 negligible. Using actual weighted trim profile convergence (finite coordinates, Hoeffding; deep negative tail geometric), it follows that
\[
 L³ Q_n - 4 L² \sum_{\mathrm{discard}}(2^X/W)(X-h)
 \ \to 0\quad\text{in probability}.
\]
The constant 4 comes from \(L\theta\toπ\) divided by β=π/4. Global absolute derivative bound after multiplying L³ is \(C L²\sum_D (2^X/(WG))(1+|X-h|)\) because intermediate frames shift at most 2, sine is globally Lipschitz from zero and denominator S_*≥cWG (selected positivity/ratio comparisons). This family UI by (1) and unweighted UI, so expectation also converges after the local law.

The explicit mean of the local weighted first position moment is obtained from the two-step centroid cancellation of 4358. Let c mass frame, ξ=W/(N2^c L²), \(m=\lfloor\log_2((4π²/3)ξ)\rfloor,\ f=\{\log_2((4π²/3)ξ)\}\), B=(3/2)2^f. Then old h=c+m+f. Exact local two-phase centroid is \(c+m-r_*\), \(r_*=(9/B−5)/3=2·2^{-f}−5/3\). Hence centroid minus h equals \(g(f)=5/3−2·2^{-f}−f\). In the stationary local limit both phases equally likely conditional on f, their scaled raw trim weights sum to κ (4349). Their net signed first moment about the centroid is zero. Consequently phase-conditional mean of \(L²\sum_D (2^X/W)(X-h)\) is \((κ/2)g(f)\); Haar f uniform gives expectation \((κ/2)(7/6−1/\ln2)\). Multiply by 4 to obtain (2).

This computes true absolute moving trim at L^-3; it is the same in both twins. Model-specific speed constant still requires exact projected Jensen finite part beyond leading logarithmic coefficient. Both the inverse-log and trim proofs have been independently audited internally. No external review or priority claim.