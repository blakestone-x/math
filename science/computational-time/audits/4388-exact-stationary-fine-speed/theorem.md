# Exact fine stationary speed expansion for the two bounded critical lattice branching-selection twins

Dec22 synthesis. This combines independently developed actual center-motion, projected Jensen, and moving trim constant theorems. It concerns only the two explicit fixed-N rightmost-selection branching walks, not a universal third-order law for other BRW models, not external peer review. The component transfer proofs and their audits are prerequisites.

## Model and statement

In integer coordinates each parent's children jump +1 ("bright") or −1 ("dark"), independent across parent families and generations. The families (bright count,dark count,probability) are
 A: (2,0,3/28),(1,4,1/28),(0,1,24/28);
 B: (2,0,7/56),(0,8,1/56),(0,1,48/56).
After each generation keep exactly N rightmost children. Every family nonempty. Physical positions are integer positions multiplied by ln 2. Write integer speed \(v_i^{int}(N)\), physical speed \(v_i(N)=(\ln2)v_i^{int}(N)\). Both unrestricted boundary velocities are zero, tilted increment SSRW, critical additive weight \(2^X\). Let \(L=\log_2N,\ l=\log_2L,\ κ=π²/2,\ C_0=4π²/3\). Define \(\gamma_i\) the one-periodic microscopic log-reward coefficient from 4331 and \(\bar\gamma_i=\int_0^1\gamma_i(u)du\), with integer-displacement derivative-martingale normalization specified below.

The exact stationary speed expansion is
\[
\boxed{
v_i(N)=-\frac{\kappa}{L^2}+\frac{6\kappa l}{L^3}
 +\frac{2\kappa}{L^3}\left[
   \bar\gamma_i-\log_2 C_0-\frac{19}{6}+\frac1{\ln2}\right]
 +o(L^{-3}),\quad i=A,B .}
\]
Equivalently the speed-defined effective width \(\sqrt{\kappa/[-v_i(N)]}\) is
 \(L+3l+b_i+o(1)\), \(b_i=\bar\gamma_i-\log_2(4π²/3)-19/6+1/\ln2\).
This differs from actual stationary mean particle span.

In particular
\[
\lim_{N\to\infty} L³(v_A(N)-v_B(N))=2\kappa(\bar\gamma_A-\bar\gamma_B)>0.
\]
Using the earlier independently certified β phase gap, this is strictly greater than \(\pi²\cdot 0.0324348\) (approximately 0.3201 in the chosen physical units; symbolic inequality exact). Thus the two laws, which have identical raw one-generation additive-family mark distribution and same leading slowdown, nevertheless have different actual fine stationary speeds. No first-hit or isolated coefficient substituted for the actual stationary speed.

## Exact stationary projected-log identity

Use any fixed α>2, θ=π/(L+αl), center \(h(W)=\log_2[C_0 W/(NL²)]\), where absolute raw W=∑2^X and \(G=\sum(2^X/W)\sin[\theta(X-h(W))]\). Raw sine projection is S=W G. Earlier deterministic lemma gives G≥cα l/L for all sufficiently large N and all reachable clouds, positive compact candidate/selected projection ratios (old and own frames). 

Let S_U^old unselected candidate raw sine in old h(W), S_U^new candidate raw sine in its own center h(W_U), S_T^new selected next raw sine in own center h(W_T). Define projected candidate ratio \(U_\theta=S_U^{old}/S\), conditional Jensen \(D_\alpha=\ln\cos\theta-E[\ln U_\theta|\mathrm{cloud}]\), candidate-frame motion \(M_\alpha=\ln(S_U^{new}/S_U^{old})\), moving trim \(Q_\alpha=\ln(S_U^{new}/S_T^{new})\). Critical expected weighted bright and dark child counts are each 1/2, so conditional \(E U_\theta=\cos\theta\) by sine addition; D nonnegative. Exact realized logarithmic identity
 \(\ln(S_T^{new}/S)=\ln U_\theta+M_\alpha-Q_\alpha\).
Taking stationary shape expectation yields
 \[
 v_i=\ln\cos\theta-E D_\alpha+E M_\alpha-E Q_\alpha.
 \]
Justification: \(\ln(S_T^{new}/S)=\ln(W_T/W)+\ln G(\mathcal C_T)-\ln G(\mathcal C_0)\). The second difference has expectation zero by relative-shape stationarity and deterministic positive bounded G at fixed N. Similarly \(\ln(W_T/W)=(\ln2)(F_T-F_0)+\ln Wrel_T-\ln Wrel_0\), integer front F and 1≤Wrel≤N; expectation of relative log difference zero. Thus expected raw log increment equals physical stationary front speed (stationary ergodic finite reachable relative chain, 4313; front increments bounded ±1, no integrability issue). All individual logarithms in identity are finite and bounded per fixed N by deterministic positive-ratio estimates. No stationarity of absolute positions assumed.

## Insert actual three component constants

Let \(\mathcal K_i=E_{\mu_i}E_Y[t(\ln(t/A))²]\), where A is unselected terminal tip-rounded packet raw mass from 4351/4324 occupation limit, t the fresh independently marked packet mass. The actual center-motion finite-part theorem ([4386 center motion](../4386-absolute-motion-constant/theorem.md)) proves
 \[
 L³ E M_\alpha
 =2κ[l-\log_2 l-\log_2(4(α-2))]
 -\frac{2c_i}{\ln2}\mathcal K_i+o(1),
 \]
where \(c_i=3κD_i/(8\ln2)\), \(D_i\) deterministic terminal occupation constant, different from random derivative martingale. This is actual expected logarithmic frame motion, quantitatively transferred from adaptive packets with all tails removed.

The actual projected Jensen harmonic finite-part theorem ([actual projected Jensen](actual-jensen.md), using [harmonic continuum](harmonic-continuum.md) and its harmonic entropy support) proves
 \[
 L³ E D_\alpha
 =2κ[(α-2)l-\log_2 l-\log_2(α-2)-\bar\gamma_i+\log_2 C_0]
 -\frac{2c_i}{\ln2}\mathcal K_i+o(1).
 \]
Importantly these are absolute expansions, not only α-variation or leading logarithmic coefficient. Their marked log-square and logloglog terms cancel, leaving
 \(L³(E M_\alpha-E D_\alpha)=2κ[(3-α)l+\bar\gamma_i-\log_2 C_0-2]+o(1)\).

The exact narrow moving trim constant ([4387 actual trim](../4387-absolute-trim-constant/theorem.md)) is universal:
 \(L³ E Q_\alpha\to 2κ(7/6-1/\ln2)\).
This is actual moving trim (signed mean), not only raw trim or leading-order zero.

Eigenvalue Taylor:
 \(\ln\cosθ=-κ/(L+αl)^2+O(L^-4)=-κ/L²+2κ αl/L³+o(L^-3)\), since l²/L→0. Insert all three into stationary identity. Leading eigenvalue gives −κ/L²; logarithmic coefficient \(2κα+2κ(3-α)=6κ\); constant \(2κ[\bar\gamma_i-\log_2 C_0-2-7/6+1/\ln2]\), exactly theorem. No α dependence remains. Inverting negative speed via first-order expansion of reciprocal square root gives stated b_i.

## Strict coefficient comparison and normalization

4331 uses the unrestricted integer-coordinate derivative martingale limit \(\mathscr D_i=\lim_t\sum_{|v|=t}(-X_v)2^{X_v}\) and Laplace \(\phi_i(s)=E e^{-s\mathscr D_i}\). Its definitions:
 \(1-\phi_i(s)=s\log_2(1/s)+s\beta_i(\log_2(1/s))+O(s²(1+\log_2(1/s))²)\);
 \(E\ln(1+s\mathscr D_i)=s\log_2(1/s)+s\gamma_i(\log_2(1/s))+O(s²(1+\log_2(1/s))²)\);
 \(\gamma_i(u)=\int_0^\infty e^{-v}[\beta_i(u-\log_2v)-\log_2v]dv\).
The periodic functions continuous bounded, so phase-average integrates shift-invariantly; common log term cancels between laws. Consequently \(\bar\gamma_A-\bar\gamma_B=\bar\beta_A-\bar\beta_B\). 4331 proves strictly positive uniform phase gap by generating square comparison and killed dyadic Green argument. 4363 theorem (pinned commit 0c787f55e3cf5de3df8c4fa3a464b61a26d0995b, first section; proof uses independently replayed 513-phase checker plus exact interpolation) certifies \(\bar\beta_A-\bar\beta_B>0.0324348\). This beta certificate may be reused independently of that theorem's explicitly isolated packet-depth/terminal-intensity comparison. Only the certified β average difference enters the actual stationary contrast now; λ_A−λ_B and D_A/D_B isolated terms have canceled from the actual formula and must not be added again. Multiplying by 2κ=π² gives symbolic strict lower bound above. 

These formulas hold in stated physical speed units. If reporting integer speed difference, divide by ln2; if switching to natural log-population effective width as in 4285, multiply width by ln2 and then constant offset relative \(\ln N+3\ln\ln N\) is \((\ln2)b_i-3\ln\ln2\), because \(K=(\ln2)^2κ\) in natural-log width. No conversion of γ_i to a different derivative normalization is implicit.

## Literature and review status

Targeted primary-source search, 22 December 2026. Bérard–Gouéré, [Brunet–Derrida behavior of branching-selection particle systems on the line](https://arxiv.org/abs/0811.2782), prove the classical leading term for binary branching; Mallein, [N-branching random walk with alpha-stable spine](https://arxiv.org/abs/1503.03762), treats general leading asymptotics. Mallein's [habilitation, chapter 5, equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf) discusses the predicted logarithmically shifted effective width; Brunet–Derrida–Mueller–Munier [2005](https://arxiv.org/abs/cond-mat/0512021) give a phenomenological front description. Buraczewski–Iksanov–Mallein [2020](https://arxiv.org/abs/2002.05215) study derivative martingale Laplace expansions with arithmetic remainder. Comets–Cortines [2015](https://arxiv.org/abs/1505.04971) analyze a different mean-field model (all-to-all max recursion). None of those sources supplies the stated two-law fixed-population coefficient or its strict comparison; no exhaustive novelty or external priority claim is made.

Internal audit: independent checks reconstructed the harmonic telescope, prior-high-contact occupation, strong packet metric, Peano phase Haar, continuum differentiation/log-square cancellation, finite-N rare Jensen transfer and angular seam truncation, center-motion tail and signed Hessian, inverse-log tail and actual trim moment. The exact stationary identity, units, coefficient signs and strict certificate were rechecked separately. This is a completed, internally audited theorem for the explicit two-law question; not external peer review, not a universal third-order theorem, and not a claim about general real-valued branching walks.
