# Bounded third-order remainder for geometric sparse speed: continuous harmonic and entropy telescopes
Dec22. Strengthens newly independently audited fixed-p geometric coefficient from o(p loglog/L³) to O(p/L³), matching a stronger earlier repository v7/graph.md candidate but by a different direct soft-rank proof. No absolute geometric constant claimed. Primary Mallein–Ramassamy next-term conjecture after Thm1.6. Incoming actual soft generator, O(L^-3) damping/trim, stationary actual profile/inverse, and full global seam conditional transfer from clean rare-1252. Fresh independent audit requested. Crucially no pointwise marked convergence rate or uniform-in-η law limit used.

Notation L=ln N,l=ln L,a=l/L, α>2 fixed, s=(α−2)l, θ=π/(L+αl), ε=θ/(π/4), δ0=εs. Actual deep seam mark parameter B_y=exp(r_global−o−Kb), r_global=l^R≫l, overshoot o∈[0,1], K=eπ²/2. Unselected original Yule centered drift −e, tip M_t, packet P with weights w_i=e^-g_i, A=Σw_i≥1, A1=Σw_i g_i. Exact-tip weighted continuous occupation `mathcal A(dm,dP)=∫ E[e^{M_t} δ_(M_t,P_t)]dt`. Incoming bounded total and any fixed sufficiently small positive Q-moment of norm A+A1 on every unit height bin uniformly, INCLUDING negative heights (continuous-reference-1152 audit refinements; tail exponent halve if converting to moment), g_{h,t}≤C(1+h_++ln(t+2))/(t+1)^1.5, unrestricted derivative limit 𝒟>0, tail P(𝒟>y)≤C/y and exact log reward B E ln(1+𝒟/B)=ln B+γ+o(1) from pinned uniform IBM/Yule skeleton (one fixed mesh suffices). No new derivative constant used.

## 1. Bounded signed-area identity without a microscopic rate
Raw entropy j(P,x)=Σ[e w_i/(x+A)−ln(1+e w_i/(x+A))], H(P)=∫_0∞j(P,x)dx, 0≤H≤C, j≤CA/(x+A)^2. Exact unrestricted log(B+W_t) telescope from continuous reference:
 ∫ x j(P,x) mathcal A(dm,dP)=B ln(1+1/B), x=B e^-m.
For any real h_1<h_2 with h_1≥0, integrate identity over b=ln B∈[h_1,h_2]. Fubini nonnegative gives
 ∫ mathcal A(dm,dP) ∫_{exp(h_1−m)}^{exp(h_2−m)} j(P,x)dx = (h_2−h_1)+O(1),
since exp(b) ln(1+exp(−b))=1+O(exp(−b)) integrable error. Compare inner integral to H(P)1_{h_1≤m≤h_2}. For m inside, missing lower piece x<exp(h_1−m) costs ≤C exp(−(m−h_1)); missing upper piece x>exp(h_2−m) costs ≤C min(1,A exp(−(h_2−m))). For m below h_1 actual inner bounded by upper tail at exp(h_1−m), same bound with distance h_1−m; for m above h_2 lower-tail bound. Uniform fractional mark moment on every unit bin gives each log-height boundary sum bounded by constant: min(1,A e^-d)≤A^q e^-qd, q∈(0,1) available. Thus uniformly for h_2≥h_1≥0,
 ∫_[h_1,h_2] H(P) mathcal A(dm,dP)=(h_2−h_1)+O(1).
This is an exact bounded signed-area consequence of the raw generator, stronger than mere D_* EH=1 and no convergence rate.

## 2. Motion true-angle integral to bounded error
Let B=B_y e^-m, k=s+ln(C_*(A+B)), B_k=Σw_j(k+g_j), k0=B_k/A≥k≥s−C, k_i=k+g_i−1≥0 for large s. True centered motion score from clean rare note
 M_true=ε Σ[(A+e w_i)ln(1+e w_i/(A+B))/(B+ε[B_k+e w_i k_i])−e w_i A/((A+B)(B+ε B_k))].
Known universal Hessian envelope from independent fractional repair:
 |B M_true/ε|≤C min(1,B/δ0)/(1+B/A),
derived from weighted square Σ(e w_i/A)^2(1+k_i/k0)^2≤C/A. Thus outside B∈[δ0,1] integrated log-bin contribution O(1) (large B split A≤sqrt B, complement power tail). Need O(1), not just o(l), error replacing true motion by H(P) on interior.
Set y=B/A,z_i=e w_i/A, t*=ε/y. Write B M_true/ε=AΣ Φ_i(z_i), where
 Φ_i(z)=(1+z)ln(1+z/(1+y)) Q_i(z)−z Q_i(0)/(1+y),
 Q_i(z)=[1+t*(k0+zk_i)]^-1.
Compare h(z)=(1+z)ln(1+z)−z, H(P)=AΣh(z_i). Both functions vanish at0 with first derivative0. On δ0≤B≤1, y≤1. Put F(z)=(1+z)ln(1+z/(1+y)); |F|≤Cz, |F'|,|F''|≤C and |F''−h''|≤Cy. Differentiate:
 |Q−1|≤t*(k0+z_i k_i), |Q'|≤t*k_i, |Q''|≤2(t*k_i)^2 on 0≤z≤z_i. Taylor second-derivative comparison therefore gives
 |Φ_i(z_i)−h(z_i)|≤C z_i²[y+t*k0+t*z_i k_i+t*k_i+z_i(t*k_i)^2].
Now AΣz_i²≤C, Σ z_i² k_i≤C B_k/A²=Ck0/A, max z_i k_i≤C k/A (w_i g_i≤1/e). Hence summing after A multiplier yields
 |B M_true/ε−H(P)|≤C[y+t*k0+(t*k0)^2].
For x=B/δ0≥1 split A+A1≤sqrt x (compact growing norm cut); t*k0=ε B_k/B≤C(1+ln x)x^-1/2, bounded uniformly. Thus error≤C[B+(1+ln x)x^-1/2] there. On complement use universal envelope and H≤C, costing C x^-q in integrated unit-height intensity for some q>0. Summing over log B bins inside [δ0,1] gives O(1), since B geometric toward0 and x powers geometric toward∞. This argument does not require a moment of t*k0 or k_i without the split. 
Therefore, writing h_1=ln B_y, h_2=ln(B_y/δ0) (h_1≫1),
 B_y∫_0∞ E M_true(P_t,B_y e^-M_t)dt
 = ε[∫_[h1,h2] H(P) mathcal A(dm,dP)+O(1)]
 = ε[ln(1/δ0)+O(1)].
Uniform in all B_y=exp(r_global+O(1)) and ε,s as above. This derives actual true-angle M bounded finite part (not absolute value of finite constant).

## 3. Explicit continuous killed harmonic and log telescope
Define for d>0
 V(d)= (1/2) Σ_{n≥0} P(U_1+...+U_n<d), U iid Uniform(0,1), and V(d)=0 for d≤0.
For N(d) first renewal index with sum≥d, mean finite (geometric block argument), Wald gives V(d)=E sum_{j≤N(d)}U_j∈[d,d+1]; also V(d)≥1/2. Uniform renewal density satisfies V'(d)=V(d)−V(d−1) a.e. d>0: convolve uniform density with renewal measure and differentiate. V continuous on d>0, locally absolutely continuous, monotone, and bounded difference from affine; no exponential renewal rate or constant c required. For tilted depth drift +e and jumps −1 at rate e killed at d≤0, this identity is exactly harmonic. 
For upper H>0 kill unselected child at X≥H, retaining parent. D_t^H=Σ_alive e^X V(H−X) is nonnegative martingale starting V(H): deterministic derivative at parent x is −e e^x[V(d)−V'(d)], added child (if retained) e^{x+1} V(d−1), and V−V'=V(d−1). No parent crosses upper wall by drift, so no missed continuous kill term. At fixed t expectation V(H) by many-to-one or bounded harmonic stopping plus finite family moments; local martingale true (integrable finite-horizon weighted count). Limit D∞^H finite; log(B'+D_t^H) UI by bounded first moment.
On event full forest never crosses H, V(H−X)=H−X+O(1) uniformly; W_t→0 and derivative martingale limit on a fixed time skeleton imply D∞^H=𝒟 there (full martingale limit exists in continuous killed form). Also D∞^H≤𝒟 a.s: V monotone and larger H retains more, hence D∞^H monotone in H; full all-time upper max finite a.s. by raw Ville, so equality with 𝒟 for all sufficiently large integer H on each such path. Past upper contact probability ≤e^-H.

At nonempty killed terminal tip m<H, k_h=H−m, packet P (gap nonnegative), let V_k=Σw_i V(k_h+g_i), C_i=e w_i V(k_h+g_i−1), where nonpositive depth kill gives0. Exact log generator (deterministic drift cancels sum linear increments) is minus
 J^V(P,k_h,x)=Σ[C_i/(x+V_k)−ln(1+C_i/(x+V_k))], x=B'e^-m.
Integrating generator to terminal martingale limit,
 B'∫ E J^V(P_t^H,H−M_t^H,B'e^-M_t^H)dt
 = B' ln(1+V(H)/B')−B' E ln(1+D∞^H/B').
Empty killed forest contributes score0. Here expectations finite via nonnegative Jensen and log UI; can first localize finite birth count if needed.
Set B'=B_y/ε, r_h=s−ln s, H=ln B'+r_h. As L→∞, both r_h→∞ and H~r_global≫s. Initial log term =H+O(1) since V(H)=H+O(1), H²/B'→0. Replace killed derivative limit by full: difference bounded by
 B'∫_0∞ min(e^-H, C/[B'(e^u−1)])du=O((1+r_h)e^-r_h)
using support only on ever-contact and 𝒟 tail. Full log term =ln B'+γ+o(1) by fixed-law reward. Therefore exact killed harmonic sum equals
 r_h+O(1)=s−ln s+O(1)
uniformly B_y=exp(r_global+O(1)). No order of limits H then r is assumed: direct identities and fixed-variable B'→∞ reward suffice.

## 4. Removing killed prior contact
We need uniform prior-high occupation charge. For any h≥1,H=h+R, R large, let seam u=h+R/2. Then
 e^h∫_0∞ P(M_t≥h, full upper H contacted by t)dt ≤ C poly(R)e^-R/6.
If successful terminal genealogy crossed u, expected first-u mark count ≤e^-u (stopped weighted martingale). Residual success occupation at threshold h−u−o≤0, o∈[0,1], at most C poly(R)e^{R/3} unweighted duration, from delay bound min(1,e^{R/2+1} g_{negative,t}). Multiplying e^h gives e^-R/6 poly. Otherwise a successful genealogy below u and a prior-high genealogy split at a birth x<u; before split ancestor below u. Parent integrated visits in x-unit bin ≤C(u−x+1)e^-x upper Green. Two future branches independent (parent stays and fresh child, Poisson memoryless); one reaches H ever with probability ≤C e^{x-H}, other's successful terminal occupation at threshold h−x is ≤C e^{x-h} for x≤h, or C poly(x−h)e^{2(x−h)/3} for x>h by same delay bound. Multiply and sum x bins, e^h factor yields ≤C poly(R)e^-2R/3. This handles any number of potential pair paths by union/expected mark counts. Killed tip≥h after prior full contact is subset of full success event, even if killed tip differs. Thus weighted occupation bin difference between killed and full packet functionals is controlled by charge for both measures, for test bounded on that bin.

## 5. Comparing true Jensen and harmonic score at actual parameters
Write x=B'e^-m and v=x/s. Actual packet background B=εx. True score
 D_true(P,B)=j_k(P,x), j_k=Σ φ(1+e w_i(k+g_i−1)/(x+B_k)), φ(1+z)=z−ln(1+z),
 k=s+ln(C_*(A+B)).
Our goal directly at joint B_y,s (no marked weak limit rate):
 B'∫ E D_true(P_t,ε B' e^-M_t)dt
 −B'∫ E J^V(P_t^H,H−M_t^H,B'e^-M_t^H)dt = O(1).

Universal bounds for k≥2:
 x j_k≤C k · x B_k/(x+B_k)^2, and x j_k≤C x
because Σ(w_i(k+g_i−1))²≤C k B_k and total relative child raw≤C. Analog for harmonic k_h>0, replacing k with k_h+1, B_k with V_k: V positive and d+O(1) imply max_i w_i V(k_h+g_i)≤C(k_h+1), killed child≤C matching parent, hence same bounds. In particular xj_k≤Ck and xJ^V≤C(k_h+1), independent of packet norm. These bounds and fractional tails remove v outside [exp(−s/4),exp(s/4)] with o(1) error in weighted occupations (log-bin sum; for v small use Cx, for v large split norm≤sqrt v gives ≤C(s+ln v)^2/s v^-1/2, complement C(s+ln v+ln A) times power tail). Here k_h=s+ln v on killed tips, and k_true≤C(s+ln_+v+ln A), so same bounds. For extremely negative m the uniform every-height norm tail suffices. Also remove norm A+A1>exp(s/8) on remaining central bins with o(1) by envelope C(s+ln A) times exp power tail over O(s) bins. 
On central bins k_h∈[3s/4,5s/4], h (tip height) =ln B'−ln x≫1. Prior-contact charge §4 and bounded x score O(s) replace killed packet occupation by unrestricted at o(1) (sum O(s) bins exponentially small in k_h). For clarity comparator on full packet uses V(k_h+g), child V(k_h+g−1) all positive. Compare harmonic to affine j_{k_h}: V(d)=d+O(1) uniformly in d, so every positive child ratio and denominator differs relatively O(1/k_h). Since ratio r≥0 and d[φ(1+r)]/d ln r=r²/(1+r)≤2φ(1+r), score differs relatively O(1/k_h). Thus
 x |J^V−j_{k_h}|≤C x B_{k_h}/(x+B_{k_h})².
This bound has uniformly integrable log-bin envelope: for v≤1 use Cv (B_k≥c s); for v≥1 split norm≤sqrt v gives Cv^-1/2 (k_h≤Cs), complement bound C and power tail. Hence integrated difference O(1), WITHOUT requiring exponential renewal convergence.

Next compare affine parameters k_true and k_h=s+ln v:
 k_true−k_h=ln(C_*(A+δ0 v)/v).
Both and interpolation lie in [s/2,2s] on central v and norm cutoff for large s. Differentiate affine ratio r_i=e w_i(k+g_i−1)/(x+B_k). Then |r_i'|≤C w_i/(x+B_k)+A r_i/(x+B_k). Since φ'(1+r_i)≤r_i, Σw_i r_i≤C B_k/(x+B_k), Σ r_i²≤C k B_k/(x+B_k)^2 and Ak≤B_k, get
 x |∂_k j_k|≤C x B_k/(x+B_k)^2.
Multiply by |k_true−k_h|≤C+|ln v|+ln A+ln_+v. For v≤1 gain Cv and bounded log norm moment. For v≥1 norm≤sqrt v gain Cv^-1/2 and log v factor; complement bound constant times log norm and log v, absorbed by uniform fractional tail. Thus log-bin integrated parameter difference O(1). This proves comparison goal. All integrands considered on killed or full weighted exact-tip occupation: B'∫ score dt =∫ x score dmathcal A. Summing unit height bins changes v by bounded factors only. No pointwise or averaged marked convergence rate used.

Combining §§3–5 and B_y=ε B', 
 B_y ∫ E D_true(P_t,B_y e^-M_t)dt = ε[s−ln s+O(1)]
uniformly over seam overshoot.

## 6. Actual transfer errors at bounded third order and cancellation
The clean rare-transfer actual estimates already give errors o(L^-3), not merely o(l/L³), if polylog cutoff powers chosen sufficiently large. Check: weighted anchor D scaled tail ≤Cl poly(l)/w0, M ≤poly(l)/w0; tiny conditional L²E[P2/G]≤Cw0 l² L^ν absorbed by tiny P=o(L^-c); small B_old below a/l^B gives scaled D≤Cl^{1-B}; large B_old and bad profile conditional weighted estimates choose D and profile powers arbitrarily large; each retained bin normalized error arbitrary inverse-polylog, prefactor ≤Cl, O(l) bins. Deep seam pair/omitted counts exp(−r_global) poly(L), delay v>l^Q cost arbitrary inverse-polylog, time-window translate O(l^Q/L^1.5), flux relative error arbitrary inverse-polylog. Actual Taylor remainder θ² E[P2/G²]=O(1/(L³l)), q term O(L^-4). Thus scaled error o(1) before unselected reference integral evaluation. To explicitly check reference cutoff removal for the strengthened estimates: D envelope B D/δ0≤C(k/s) min(B/(εB_k),εB_k/B); B<a/l^B contributes ≤Cδ0 l^-B, divide ε costs O(s l^-B)=o(1); high B>l^D gives δ0 inverse power of l (choose D) by fractional tail split; norm cut on retained bins costs δ0 l^-qC*O(l) from logarithmic norm envelope. M universal centered envelope gives equally arbitrary powers. Extend delays in retained bins via sup g tail, and high/low B globally via envelopes. Thus no previously leading-only tail error leaks a diverging loglog term.

Exact averaged seam flux =K e^-Kb/(2L²)(1+O(l^-P)) for arbitrary fixed P, exp(r_global−o)/B_y=e^{Kb} exact. Consequently
 L³ ED=(K L ε/2)[s−ln s+O(1)] =2K[s−ln s]+O(1),
 L³ EM=(K L ε/2)[ln(1/δ0)+O(1)] =2K[l−ln s]+O(1),
since L ε=4+O(l/L) and ln(1/ε)=l−ln4+o(1). The potentially divergent −ln s terms cancel. Combined λ expansion, Q+Λ bounded scaled, exact log identity gives
 v_soft=−K/L²+6K l/L³+O(L^-3).
Fixed η and uniform exact upper squeeze then
 C(p)=ep−K p/L_p²+6K p ln L_p/L_p³+O(p/L_p³).
This is a bounded effective-width remainder, not absolute geometric constant. Incoming proof stack already independently audited; new harmonic/signed-area reference and o(1) actual transfer check need a fresh independent cold audit. Prior v7/graph.md claimed this order via a different record/forest mechanism; no claim of novelty relative that draft or external priority. No GitHub edit.
