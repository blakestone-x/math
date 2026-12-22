# Irrational affine lattice: polynomial strong terminal packet and weighted local-tip intensity

Dec22. Same β>1 finite-type irrational affine lattice, centered bounded tilted p, from [microscopic.md](microscopic.md). Incoming U_h→D_*>0 polynomial, upward ladder overshoot CDF discrepancy O(h^-η), killed unit-bin Green, terminal Mallein and derivative V. This replaces bounded-density exponential packet coupling by polynomial coupling. All-time occupation over real thresholds, NOT compatible-time subset (irrational exact height determines at most one time). No selected claim.

## 1. Matching metric and raw moment bounds

Use audited complete real-packet matching metric from bounded-density strong packet note, with w(g)=β^-g(1+|g|), single atom cost |w(g)−w(h)|+min(w(g),w(h))min(1,|g−h|), null w=0, inf sum over countable padded matchings d1, bounded d=min(1,d1). All properties unchanged (logarithmic derivative bounded by lnβ+1). Adding/removing cost total weights; bounded shift Lipschitz fixed constants, small shift ε self-match ≤C |ε| Σ w. Fresh iid families coupled with identical marks on matched parents, independent on unmatched, bounded displacements/count ensure weighted raw/gap sums Lipschitz and output matching norm≤C d1. Recenter to actual tip min g: on threshold success top weight≥1, so small d ensures matching top within O(d) and overshoot difference O(d); recenter Lipschitz after bounded overshoot and norm cutoffs, exponential in overshoot as prior.

For unrestricted one-root weighted norm Z_n=Σ β^X(1+|X|), on no upper H contact ≤D_n^H+(H+1)W_n^H because V(H−X)≥H−X and positive positions bounded H. E≤C(H+1); contact ≤β^-H. Choose H=logβ y ⇒ tail≤C(1+ln y)/y and fractional E Z_n^q≤C_q, q∈(0,1), uniform n.

## 2. Seam coupling to overshoot mixture WITHOUT quantitative overshoot comparison yet

Threshold h>r>R+2, normalized all-time occurrence law P_h of gaps g=h−X on M_n≥h; mass β^-h U_h. Expose first seam crossing u=h−r, tilted overshoot π_u. Expected seam count measure β^{-u−o}π_u(do). Summed terminal success of seam subtree β^{-(r−o)}U_{r−o}, product β^-h; total marked mass β^-h∫π_u U_{r−o}. Mark packet mixture P_{r−o} weighted π_u U. Each true terminal success≥1 mark, excess nonnegative and ≤C β^-h r^-η (since U_{r−o},U_h both D_*+O(r^-η)). Conditional size-biased marked vs actual unique success coupled up to relative O(r^-η). Same-root omitted siblings at MRCA below seam x=u−z, integrated expected parent visits unit bins≤C(z+1)β^-x; one child's successful terminal delay sum≤C β^{x+R-h}, other independent subtree weighted norm^q≤C β^{q(x'-h)}(1+|h−x'|)^q by uniform Z_n fractional moment. Bounded sibling pairs, geometric z sum gives total ≤C β^-h (1+r)^q β^-qr. Thus P_h within O(r^-η') bounded strong Wasserstein of the mark mixture, regardless π_u irregularity. This step does not need any overshoot mixing rate.

## 3. Uniform power tails BEFORE comparing the overshoot mixtures (noncircular)

Direct threshold-normalized raw tail >B: truncate times n≤B^{2/3}; Markov from mean W_n=1 gives O(B^-1/3), late Mallein O((1+h+ln B)B^-1/3). Weighted norm analog truncate n≤B^{1/4}; expected scaled norm per time ≤β^-h(1+h+C√n), giving direct O((1+h+ln B)B^-c0) for some c0>0 (e.g. 1/8 from late tail, early exponent stronger for h modest).

Choose small ε>0, r=B^ε. If h≤2r direct bound gives power decay for ε<c0/2. If h>2r, use seam coupling §2 to mixture at thresholds r−o∈[r−R,r], all with h'≤2r so direct norm tails power. Mark mismatch O(r^-η') also power. Use bounded ramp test for norm >B versus >B/2; d1 norm-Lipschitz and d bounded, Lipschitz constant fixed or better. Thus uniformly all large h,
 P_h(weighted norm>B)≤C B^-c1
for some c1>0. Recenter above threshold never increases weighted norm by more than fixed constant (shift +O, O≥0, factor β^-O(1+O) bounded). All log norm moments of eventual limit available. Crucially no strong convergence used in deriving uniform tails; arbitrary overshoot mixture enough.

## 4. Polynomial strong comparison of nearby thresholds and overshoot mixtures

For thresholds t,t' in [r−R,r] with |t−t'|≤ε, couple all-time underlying tree/time success measures. If t'≥t, the nested event of reaching t' is subset at each time, so common probability mass normalized by β^-t U_t is β^{-(t'−t)}U_{t'}/U_t=1−O(ε+r^-η). On common tree/time, packet threshold coordinates differ by shift t'−t; match identical particles. On weighted norm≤ε^-1/2, shift cost O(ε^{1/2}); complement polynomial ε^{c1/2} by §3. Hence bounded matching distance between laws P_t,P_{t'} ≤C(ε^c2+r^-η) with c2>0. Handles exact-height atoms automatically by nested measure identity.

For h,h' large choose r=min(h,h')/2. Overshoot π_{h-r},π_{h'-r} each CDF-close O(r^-η) to equilibrium continuous O by microscopic proof. Couple via quantiles with mean |o−o'|=∫ |CDF diff| ≤C r^-η (bounded supports). Thus chance gap>r^-η/2≤C r^-η/2. Normalized mixture weights have Radon-Nikodym factors U_{r-o}/(∫U_{r-o})=1+O(r^-η) uniformly; remove with TV O(r^-η). On good coupled overshoots use nearby threshold comparison ε=r^-η/2. Combining seam §2 errors proves
 W_d(P_h,P_{h'})≤C r^-η1
for some η1>0. Complete matching space gives limit P^th with polynomial rate h^-η1. No false TV convergence of atomic overshoot to continuous law.

## 5. Tip law, overshoot independence, local marked interval measure

Threshold min gap≤0; O_h^tip=−min gap≥0, exact tail P_h(O≥x)=β^-x U_{h+x}/U_h→β^-x uniformly compact, bound Cβ^-x all x. Overshoot map locally Lipschitz; recenter by shift +O. On norm≤h^ε and O≤ε ln h (take ε small vs η1 and lnβ), recenter matching distortion polynomial h^Cε, so strong joint overshoot/recenter limit at some polynomial rate (tails from §3 and O exponential). Limit O~Exp(rate lnβ). Conditioning at shifted threshold h+x (real) corresponds exactly to O≥x and subtract x, recentered packet unchanged; boundary atoms vanish in limit, so μ recentered tip law independent of O by comparing all rational x. μ gaps nonnegative integers, because each fixed time all particle differences integer despite irrational absolute height. Matching metric weak limit preserves this closed support. Sibling ties allowed.

For bounded Lipschitz packet test f and bounded interval [v,v+Δ) with v≥0, polynomial Wasserstein accuracy plus endpoint ramps of width h^-c gives
 β^h Σ_n E[1_{M_n−h∈[v,v+Δ)} f(tip packet)] =
 D_* (β^-v−β^{-(v+Δ)}) Eμ f+O((||f||∞+Lip f)h^-η2)
uniform bounded v,Δ, even shrinking intervals before division by Δ. Multiply test by β^{M_n−h} on bounded intervals yields weighted marked exact-tip occupation
 Σ_n E[β^{M_n}1_{M_n∈[h+v,h+v+Δ)}f(P_tip)]
 =D_* lnβ Δ Eμ f+O((||f||∞+Lip f)h^-η2).
Joint tests varying Lipschitz in offset and packet similarly; bounded-variation offset weights can integrate by Stieltjes using uniform interval discrepancy for each fixed packet test or approximation by piecewise constants (for product weights). Atoms at any endpoint controlled by smoothing. This is the correct continuum weight for late seam, despite individual fixed-time discrete tip.

Deep gap control: choose h0=G^ε small ε>0, n≤G (could choose n≤G^η with η<2); tilted Hoeffding E scaled raw beyond G at such times ≤G exp(−cG) since h0≪G. Late occupation ≤C(1+h0+ln G)/√G power if ε<1/2. Transfer P_h0→P^th in strong metric error O(G^-εη1). For weighted tail beyond G, use smooth cutoff on [G−1,G] and norm Lipschitz; select threshold G^-p with p>0 sufficiently small relative εη1, giving probability power bound. For higher polynomial gap weight g^m, direct transfer via metric weighted norm (1+g) may cost G^m, but split dyadic bins and choose threshold h0 and exponent cannot beat arbitrary m if η1 very small. We only need first absolute gap weighted norm, for which metric directly controls and yields:
 P_μ(Σ_{g>G} (1+g) β^-g > G^-p)≤C G^-p'
for some p,p'>0, sufficient because choose polylog depth cutoff G=l^B with B huge to make arbitrary l^-P errors. Recenter shift O≤G/4 except exp-small, threshold deep tail at 3G/4, weight ratio bounded. No claim of arbitrary high polynomial gap moments, which was not needed in actual M/D (only first gap and raw). Short mark support ≤R M+r polylog, actual deep >2L deterministic count handles exponential tilt q. If a proof uses m>1 deep moment, instead truncate actual mark support first and use first-gap matching; angular remainder on polynomial support harmless. Log weighted norm moments finite from §3.

## 6. Entropy normalization on continuum all-time tip measure

j(P,x)=ln(x+A)−E ln(x+t), A≥1 on exact-tip μ, t/A compact positive, Et=A, Var≤CA, j≤CA/(x+A)^2, H(P)=∫_0∞ j dx=Et ln t−A ln A bounded. Exact full raw log telescope B ln(1+1/B)=BΣ_n E j(P_tip,Bβ^-M_n) (W_n→0 a.s., mean bound for final log). Weighted tip occupation over all real m, integrand x j, x=Bβ^-m. On centered bounded height windows m−logβB, local marked measure→D_* lnβ dm μ by §5, so substitution dm=−dx/(x lnβ) gives D_*∫ E j dx. Tails: positive-height unit bins normalized raw tails uniform power from §3, so x E j ≤C min(x,x^-c) for large/small x by split A≤√x (power enough); negative heights weighted occupation ≤C(1+|m|)β^{m/3}, xj≤C, finite remaining as x→∞ dominated. Thus D_* EH=1. No phase neutrality needed because all-time exact-tip measure continuum; selected fixed-time grid phase integration later cancels lnβ density.

Status: polynomial strong real threshold/weighted interval law proved under finite-type microscopic gate, conditional on fresh audit. No selected theorem. Main differences from bounded density exponential proof: uniform tails derive before overshoot comparison, nearby-threshold coupling avoids false TV, first-gap deep tail power (not arbitrary exponents) is enough by growing seam/depth polylog powers.