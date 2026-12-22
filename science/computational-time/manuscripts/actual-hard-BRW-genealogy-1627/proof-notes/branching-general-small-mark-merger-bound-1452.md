# Small-mark merger bound for weighted samples in a short cubic window

Dec22 15:04. Candidate next B-S generator gate. Scope general fixed-law joint all-moment hard BRW stationary, same as exact cubic. Terminal reproductive-weight iid draws (fixed k); future-biased sampled distinct ancestor count connection via independently audited generic PGF theorem with fresh iid child ties. No B-S limit or exact large mark fraction at arbitrary block end claimed. Depends on new denominator branching-general-cubic-small-window-denominator-1452.md pending fresh audit, prior sharp long heat, all-moment derivative upper tail, microscopic all-moment moments. Independent cold audit required.

Moving exact-speed frame λ=−K/L²+6Kl/L³+O(L^-3), Y=critical X−λ t, T=floor δ L³. Old W0. Fix marking low seam H_lo=lnW0+l−A, high cap H_hi=lnW0+l+R, lower a=lnW0−L−2l−B, all A,B,R fixed large, distinct from denominator black cutoff A_d if desired. Full old-root independent trees killed at first exit of (a,H_lo) produce auxiliary first-high stopping-line marks m=(τ,o), overshoot o≥0. Actual first-high contacts along never-low ancestry are a subset; full marks dominate upper bounds. Attach all fresh descendants to each stopping-line child, t_g=floor(l⁴), critical relative derivative D_g (signed), finite observable amplitude z_m=e^{-A+o} max(D_g,0). Define small mark z_m≤ε, large otherwise. All true labels in a shared first-hit subtree have common ancestry at its mark. Let terminal sample weights ω_i=e^{Y_i} ψ_T(Y_i)/(W'_T J_T), ψ_T canonical clipped sine in actual terminal frame ln W'_T−L−2l.

Target (informal coefficient): conditional on safe normalization/high cap event, probability of any weighted sample pair merger not attributable to same actual large marked child is at most
 C_k Eδ^C [δ e^-B + δ e^-A(A+R+1)^C + δ ε + δ² e^R(A+1)] + o_N(1),
for fixed cutoffs. Add safe failure coefficient arbitrarily small by separately choosing denominator cutoffs and stationarity Good endpoint. In iterated N→∞, δ↓0 fixed A,B,R then A,B large and ε↓0 (R large independent or increasing slower than A), non-large merger contribution /δ vanishes. This statement is for terminal weighted draws; generic PGF says distinct future ancestors through arbitrary past partitions can be replaced in law by such draws conditional count, no need conditional uncolored genealogy/ordered blocks. No rate assumed for that PGF, only finite block count at fixed δ.

## 1. Deterministic terminal envelope on safe event

From denominator lemma, outside arbitrarily small coefficient δ+o_N(1), W'_T≥c_*W0 and W'_T≤C' L W0, actual high-cap H_hi never contacted through T. Stationary terminal J_T≥c' and strong shape Good except o_N(1) for fixed δ. Thus denominator W'_T J_T≥c W0. Canonical support lower ln W'_T−L−2l≥a for B large, upper ln W'_T−2l≤lnW0−l+C≪H_lo for fixed A as N large. Hence pointwise ψ_T(x)≤C φ_hi(x) where φ_hi=(1+nearer-wall margin)/L on fixed high strip, zero outside; same bound on low strip (if needed) since support below low upper. Constants C uniform fixed cutoffs asymptotically. Distinct sampled labels can be approximated by iid draws conditional count, since max ω_i(T)→0 on stationary Good; bounds via pair union also valid iid including repeated same terminal labels (diagonal O(max ω) negligible).

Weighted killed suffix test envelope: for any root x inside fixed strip and any lag≤T,
 E Σ_desc e^z φ_hi(z) ≤ C Eδ e^x φ_hi(x)
where Eδ=exp(C[1+δ(1+A+B+R)]). For short lag≤L² use upper/lower harmonic distance bound (φ≤nearest margin/L, optional killed V with bounded overshoot, small tilt/many-to-one exp factor bounded); long lag use sharp long weighted heat and sum unit bins. If suffix is in high strip but parent near low seam with gap g to H_lo, its nearer upper margin in high is≤A+R+g+1, so bound ≤C Eδ e^x(A+R+g+1)/L.

## 2. Low ancestry and MRCA before any seam

Any actual terminal path ever at≤a and now positive canonical weight has last upward entry to high strip (on no high contact). Per generation weighted expected entry raw into offset bin j≥0 ≤C_q N e^a e^-qj=C_q W0 L^-2 e^-B e^-qj by p tails, future independent full killed continuation. Its projected suffix expectation ≤C Eδ e^{entry}(j+1)/L by same envelope. Sum across T and j gives expected total terminal fixed-projected weight of low-ancestry actual labels ≤C Eδ δ W0 e^-B (including initial below lower; actual last entry necessarily occurs; terminal never-enter weight zero). Therefore weighted sample touches any low label with probability≤C k Eδ δ e^-B on denom safe. Crucial sine-weighted terminal test saves 1/L; unlike ordinary uniform-count lower proof, no fixed e^-B loss independent δ.

For two never-low sampled lineages with common old ancestor, if their actual MRCA path had not yet crossed low seam, their split parent lies in pre-seam killed tree (low upper, lower a), even if descendants later cross seam. Terminal suffix product bound in high strip for each distinct child by §1 and joint weighted family second moments gives conditional pair factor≤C Eδ² e^{2y}(A+R+g+1)^C/L² at parent y gap g=H_lo−y, with g polynomial power fixed (can take 2 plus child exp correction). Huge child jumps absorbed by joint moments; outside high killed. Integrate independent pre-seam parent weighted visits≤CW0 Eδ h_T(g+1), h_T=1+T/L², multiply e^{H_lo−g} and geometric sum. Normalized by W0² this is
 C Eδ³ e^-A (1+A+R)^C h_T/L = C Eδ³ e^-A (1+A+R)^C (δ+1/L).
This charges ALL cross pairs of distinct first-hit marks from same old root and hit/nonhit pairs, plus black-black pairs. True MRCA before first upper crossing, no approximation of sibling independence. If same mark on both paths then MRCA can be at or after mark; remaining cases bounded by that mark family terminal projected square. Any pairs sharing exact terminal label counted by max ω_T=o_P(1) at stationary Good for fixed δ (or use distinct draw only).

## 3. Weighted seam mark counts and negligible late amplification

Full low-strip first-high mark count K_all; expected per mark overshoot weight e^{q o} for any fixed q≥1. Integrated raw parent visits≤CW0 Eδ h_T(g+1), weighted family count of exits from gap g with mark e^{q o} ≤C_{q,q'} e^{y-H_lo}e^-q'g by all-exp p. Thus
 E Σ_marks e^{q o} ≤ C_q Eδ e^A (δ+1/L).
For mark times in final t_g=l⁴ generations, s≥L² for fixed δ and large N, long kernel gives expected old-root raw gap bin ≤CW0 Eδ(g+1)/L², hence expected mark count≤C Eδ e^A t_g/L³=o_N(1). Drop late marks (probability any negligible for fixed δ,A). On safe high cap any actual mark overshoot≤A+R, can restrict o≤A+R+1 in bounding real families. Full marks outside that range need not considered; they would trigger actual high contact if retained. Weighted count bound still valid for restricted marks.

For each full mark, fresh unrestricted subtree first t_g generations independent of pre-seam stopping line. Center critical relative to hit. With probability→1 its raw W_g≤l^-3/2 by AS, max relative Z_i≤ln l by Ville, all path positions within C l⁴ via expected displacement-count Chernoff, D_g→D∞ in probability. (Centering difference moving vs critical over t_g is −λ t_g=o(1), deterministic.) For fixed A,R, expected number of marks failing any good amplification event ≤C Eδ e^A(δ+1/L)o_N(1)=o_N(1). No conditional on D∞. Mark's terminal high-strip killed forest from **all** amplified labels within high strip dominates actual descendants having no lower/high crossing; we do not need amplification path retention for upper bound.

## 4. Terminal projected square of a single small mark

At amplification age t_g, define U_m=Σ inside exp moving positions, S_m=Σ inside exp position φ_hi(position) (padded margin). On good amplification and o bounded by A+R, source gap from high upper A+R−o−Z_i+o(1), O(l⁴). Because removed shallow labels above high cap have |gap|≤A+R+|o|+ln l+O(1), their absolute affine-gap contribution ≤C (A+R+ln l+1) W_g. Deep excluded labels only decrease positive gap sum. Use D_g^+ for an upper bound if signed derivative negative. Thus
 U_m/W0≤C L e^{-A+o} W_g,
 S_m/W0≤C e^{-A+o}[D_g^++(A+R+ln l+1)W_g]≤C(z_m+e_N)
with deterministic e_N→0 for fixed A,R on W_g≤l^-3/2. Padded +1 included. No source relative kernel needed, inequality via sine≤nearer margin/L and affine sum.

Given amplification history and finite marker, terminal weighted mass Q_m from independent full high-killed descendants after remaining lag≤T has mean≤C Eδ S_m. For family variance at parent upper gap g, suffix weighted expectation ≤C Eδ e^{x+child}(g+1+|child|)/L, joint weighted moment gives conditional variance≤C Eδ² e^{2x}(g+1)²/L², far exponential. Integrated expected weighted parent visits per upper gap bin from seed measure:
 ≤C(g+1)[ U_m + Eδ S_m T/L²].
First term short upper Green any source; long kernel source margin φ_hi and target (g+1)/L gives per time C Eδ S_m(g+1)/L², sum T. Thus
 Var(Q_m|amplification)≤C Eδ³ e^{H_hi}/L² [U_m+S_m T/L²].
Since e^{H_hi}=W0 L e^R,
 E[(Q_m/W0)^2|amplification] ≤ C Eδ^3 [(z_m+e_N)^2 + e^R(e^{-A+o}W_g+δ(z_m+e_N))].
This is conditional full unrestricted continuation after finite marker; no conditioning on D∞. Actual never-low/no-high terminal family projected≤Q_m. Good seed errors vanish when summed mark counts, fixed A,R.

## 5. Integrate small markers

Unconditional D∞ tail≤C/t (prior general all-moment microscopic, all arithmetic). D_g→D∞, so for bounded o up to A+R and fixed ε,A,R,
 E[z_g² 1_{z_g≤ε}] ≤ C ε e^{-A+o}+o_N(1),
 E[z_g 1_{z_g≤ε}] ≤ C e^{-A+o}(1+A)+o_N(1) (ε≤1).
For rigor compare z_g and z∞ within small fixed tolerance, enlarge cutoff 2ε, then tolerance↓0; on bad convergence event integrands bounded by ε² or ε; tail integrate truncated moments of e^-A+o D∞. If scaling e^-A+o large, inequalities still hold (right bounds ≥trivial ε factors as needed). Uniform bounded o from convergence in probability and fixed scale compact. No continuity atom assumption for upper bound. 

Each mark future independent of pre-seam stopping history at its own birth; sum above conditional expectations and weighted hit count EΣe^o≤C Eδ e^A(δ+1/L). The U_m factor on good W_g≤l^-3/2 yields e^-A Σe^o W_g=o_N(1), small e_N multiplied by O(e^Aδ) vanishes for fixed A. Therefore
 limsup_N E Σ_{small good marks} (Q_m/W0)^2 ≤ C Eδ^C [δ ε + e^R δ²(1+A)].
Divide by terminal denom c² and sample pair union. Combine low ancestry and pre-seam MRCA. Apart from safe failure, probability a true common old-ancestor pair is not from same actual LARGE finite-mark child is bounded as target. Multiple distinct large marks' descendants are disjoint labels; even if same old root their cross pairs already charged pre-seam O(δe^-A poly). 

Limit choose normalization high R,C' etc and lower B to make coefficient small, choose A sufficiently large (e^-A poly(A+R) small), ε small, then δ↓0 after N (δ² e^R A negligible fixed cutoffs). Thus small-merger contribution at order δ vanishes. Need actual large mark time/size transition law on same fixed cubic block and postmark color fraction at arbitrary block end, not yet supplied. Large finite marker D_g is measurable from full subtree by τ+t_g, if actual amplification retained under narrow event then actual-observable; for upper bound small marks can use auxiliary full markers, later matching needed. This proof uses no approximation of future sample's ordered ancestry; only terminal weighted paintbox, whose relevance to future-biased distinct-count transitions follows general reproductive PGF theorem. Fresh audit requested.