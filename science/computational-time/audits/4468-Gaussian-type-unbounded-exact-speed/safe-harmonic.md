# Unbounded Gaussian-type marks: positive centered affine harmonic references

Dec22. Physical tilt exponent1, bounded nonempty iid family count, tilted p subgaussian density with uniform overshoot exponential residual, as in [microscopic-and-heat.md](microscopic-and-heat.md). Incoming derivative γ, U_h→D_*, strong tip packet μ, V(d)=d+c+exp-small, uniform raw/weighted norm power tails (proof unchanged with early tilted subgaussian Cauchy instead of bounded displacement). This note solves the **unbounded affine positivity and exact centering** problem for unselected harmonic and motion references. Do not take logarithm of raw affine fresh quantity if a child can jump past the harmonic depth. Actual conditional M/D transfer still needs separate angular/Hessian verification. No full selected theorem.

## 1. Uniform conditional moment algebra for infinite weighted tip packet

Old gaps g_i≥0, weights w_i=e^-g_i≤1, A=Σw_i≥1, A1=Σg_i w_i finite a.s. under strong μ. Fresh iid family marks Y_i=Σ e^δ>0, Z_i=Σ δ e^δ. Define t=Σw_i Y_i, t1=Σg_i w_i Y_i, Z=Σw_i Z_i. All raw family positive/negative moments and signed displacement moments finite by tilted subgaussian and bounded count. Means Et=A,Et1=A1,EZ=0. For each fixed m, independent centered moment expansion gives
 E|t−A|^{2m}+E|t1−A1|^{2m}+E|Z|^{2m} ≤ C_m A^m,
since Σw_i²≤A, Σ(g_iw_i)²≤C A and all individual coefficients bounded; approximate by finite sums, L^{2m} convergence. Also z=t/A positive, E z^±m≤C_m by Jensen (weighted average of iid Y), E|z−1|^{2m}≤C_m A^-m. In particular E[(z−1)^2 P(z+z^-1)]≤C_P/A for every fixed polynomial P by Cauchy/4th moment. For conditional raw entropy j(P,x)=ln(x+A)−E ln(x+t), Taylor log with inverse moments yields
 0≤j≤C A/(x+A)^2.
H(P)=Et ln(t/A)≤A E(z−1)^2≤C because z ln z−z+1≤(z−1)^2. ℋ(P)=E[t(ln(t/A))²]≤C A E(z−1)^2≤C since z ln²z/(z−1)^2 bounded on (0,∞). These replace compact ratio hypotheses. Unselected log telescope and uniform raw tails give D_* EH=1 as before. H Lipschitz on weighted packet matching in expectation after norm cutoffs: family fresh coupling same marks on matched parents, bounded shift cost in expectation C from E Σ e^{|δ|}(1+|δ|)^C, entropy derivative log(t/A) controlled by ratio moments; for fixed local windows dominated norm/tail gives needed weak continuity rather than a global Lipschitz assertion. 

## 2. Safe, EXACTLY centered affine fresh harmonic

For k≫1 define B_k=k A+A1, raw fresh H_k=k t+t1=Σw_i(k+g_i)Y_i and affine Y_k=H_k−Z. EY_k=B_k, but Y_k may be negative (unbounded δ). Define
 widehat Y_k=max(Y_k,H_k/2), quad lambda_k=B_k/Ewidehat Y_k,quad Y_k^#=lambda_kwidehat Y_k.
Then Y_k^#>0, **E Y_k^#=B_k exactly**. The renormalization is essential: simply imposing positive floor creates mean defect and a nonintegrable 1/x Jensen term at large background x. Write 	ilde j_k(P,x)=ln(x+B_k)−E ln(x+Y_k^#).

Conditional H_k/B_k is positive weighted average of iid Y, so all ±moments uniformly bounded even huge A1. Weighted centered high moments Var H_k, Var Y_k ≤C k² A and E|H_k−B_k|^{2m}+E|Y_k−B_k|^{2m}≤C_m k^{2m} A^m (max weights w_i(k+g_i)≤C k, sum squares≤C k² A). Bad clip event E_k={Z>H_k/2}:
 moderate δ_+≤k/4 contributes ≤k t/4≤H_k/4. Thus E_k implies tail signed weighted amplitude Z_tail=Σ w_i Σ e^δ δ_+1_{δ>k/4}>H_k/4. All fixed moments E(Z_tail/A)^m≤C_m e^-c_m k² by p subgaussian. Since H_k≥k t and E(t/A)^-m bounded, P(E_k)≤C exp(−c k²). Also E_k implies Y_k<H_k/2; using centered H_k,Y_k about B_k, if both within B_k/4 then impossible (Y≥.75B,H/2≤.625B). Thus arbitrary high moment bound P(E_k)≤C_m k^{2m} A^m/B_k^{2m}≤C_m A^-m. Combine these two bounds by min≤geometric mean: for any m, P(E_k)≤C_m A^-m e^-c_m k² (adjust exponent). Consequently for every fixed r and any desired power of A^-1,
 E[(|Z|+t)^r 1_{E_k}] ≤C_{r,m} A^{-m} e^-c k²
by Hölder and full raw moments ≤C A^{2r} (Z moments even centered). Clip defect 0≤widehat Y−Y≤|Z|1_E, so its moments superGaussian with arbitrary A decay. In particular λ_k=1+O(e^-c k²/k), uniformly all packets. Y^#/B has uniform ±moments from widehat Y≥H/2, upper≤H+|Z|. Centered moments E|Y^#−B|^{2m}≤C k^{2m}A^m (tiny defect and normalization deterministic; even huge A1 normalized shift λ−1 times mean cancels when centering; centered Y moment). Thus
 0≤	ilde j_k(P,x)≤C k² A/(x+kA)^2
using log Taylor and inverse fourth moments (ratio (x+Y^#)/(x+B) has uniform inverse moments).

Map k↦widehat Y Lipschitz on compact k ranges for each packet/fresh sample, derivative t except clip where t/2, a.e. (ties may select derivative but equality of branches derivative distinct only isolated k unless t=0 impossible). Conditional differentiation justified integrable t, denominator positive. E widehat Y'=A+O(A^-m e^-c k²), derivative λ_k'=O(e^-c k²/k) (or stronger A factor). Hence Y^# derivative has mean A, all moments of |(Y^#)'|/A bounded, and Var((Y^#)')≤CA: derivative near t plus rare t/2 and λ' centered widehat Y (use high A-decay rare probability, Var widehat Y≤C k²A); if mean part huge B from A1, λ' B=(A−λ Ewidehat Y') bounded by supertiny A independently A1. 
Let V=Y^#−B centered, D0=x+B, derivative E'=(Y^#)' with mean A. Reciprocal identity gives
 ∂_k 	ilde j = A/D0−E[E'/(D0+V)]
 =Cov(E',V)/D0²−E[E' V²/(D0²(D0+V))].
Cov ≤C k A. Remainder numerator normalized: E |E'| V²/(D0+V) ≤C A k² A/D0 by Hölder with fourth derivative moment, V fourth moment, inverse ratio fourth. Since D0≥kA, bound ≤C kA. Thus
 |∂_k 	ilde j|≤C k A/(x+kA)^2
a.e. k, integrated derivative valid. For fixed packet and v>0, k/s→1, x=sv, Y_k^#/k→t and derivative→t in conditional probability/moments; inverse ratios/UI gives
 s ∂_k 	ilde j_k(P,sv)→A/(v+A)−E[t/(v+t)]=−v j'(P,v).
All essential continuum derivative-reference bounds survive unbounded raw ratios.

## 3. True killed harmonic vs safe affine on central window

True harmonic B_k^V=Σ w_i V(k+g_i), fresh Y_k^V=Σ w_i e^δ V(k+g_i−δ) (V=0 nonpositive), exact mean B_k^V, possibly ALL fresh zero. Write affine depth k+c, B^a, Y^a raw affine (not positive). For δ≤k/2, V−affine error ≤C e^-η k uniformly g≥0; for δ>k/2, if killed affine magnitude≤|δ|+c, otherwise V−affine bounded by uniform overshoot excess. Thus E0=B^V−B^a=O(A e^-ηk), fresh difference E mean E0, moments E|E|^m≤C A^m e^-η_m k and centered variance ≤C A e^-ηk by independent parent moments. Compare with safe centered affine Y^#_{k+c}; clipping+renormalization differences superGaussian, mean handled.

True fresh positive lower except rare: moderate |δ|≤k/4 contributes ≥c H_k−c H_tail, where H_tail=Σ w_i(k+g_i) Σ e^δ1_tail. H_tail normalized by B has all moments superGaussian via convexity. H_k/B inverse moments uniform. Thus probability Y^V<c H_k is ≤Ce^-c k²; also ≤C_m A^-m via centered high moment of Y^V and H_k (true mean comparable B, constants), if choose c small and B^V≈B. On good, denominators x+Y^V and x+Y^# ≥c(x+H_k), comparison log expectation ≤C e^-ηk by Hölder of error /B and H_k/B inverse moments. On bad, use x>0; absolute log difference bounded C[ln(1+B/x)+ln(1+Y^V/B +Y^#/B)], E squared ≤C(1+ln(1+B/x))² from positive normalized moments. Rare probability yields error Ce^-c k²[1+ln(1+B/x)]. Thus
 |J_k^V−	ilde j_{k+c}|≤C e^-ηk + C e^-c k²[1+ln(1+B/x)]
uniform packet (log B term allowed). For central k=r±C ln r, x=e^{k-r} polynomial r, weighted tip occupation log norm moments available; multiply x and sum O(ln r) bins gives o(1).

True J^V upper for tails: mean B^V≈B, variance/fourth ≤C k² A/C k⁴A². On good positive H lower, centered Taylor gives ≤C k²A/(x+kA)^2; on bad use φ ratio bound by positive ratio+log lower x, rare Hölder, yields
 0≤J_k^V≤C k²A/(x+kA)^2 + C e^-c k²[1+ln(1+B/x)]
for k large. In harmonic telescope x=e^{k-r}, multiply bad term by x; summed over all k≥k_safe bounded O(e^-r poly(r)) by e^{k-ck²} and log norm (ln B≤ln k+ln(A+A1)+C), no issue far x. For bounded small k (including k↓0), crude Jensen≤ln(1+C(kA+A1+1)/x). Thus central tail proof identical via main variance bound/uniform raw power tail, small k log term. Negative heights direct Mallein/time tail as before. Prior-high charge exp from unbounded micro note. True killed reward r+c−γ+o. Pass all-time weighted marked interval density on central after safe affine replacement (continuous in packet/k after cutoffs, expected mark Lipschitz via moments). Obtain
 D_* ∫_{e^{k_safe-r}}∞ Eµ 	ilde j_{r+ln x+c}(P,x)dx =r+c−γ+o(1).
No logarithm of potentially negative raw affine weight anywhere.

## 4. Jensen reference and motion reference constants

Compare safe centered 	ilde j_{s+ln(C_*A)} to 	ilde j_{r+ln x+c}, r=s−ln s, derivative bound and limit §2. Exactly same dominated parameter-integral proof as bounded continuum; all raw/log norm tails sufficient. Conditional derivative-weighted integral of ln(A/v) is −ℋ(P)/2 with ℋ finite; proof via z=t/A not compact but all positive/negative moments, conditional bounds below. Thus
 4c_*∫ E 	ilde j_{s+ln(C_*A)} dx
 =2K[s−ln s−γ+ln C_*]−2c_*ℋ+o(1),
c_*=D_*K/2. Add ln(1+ε x/A) parameter correction with εs→0 by same derivative and dominance. Renewal c cancels exactly.

Motion integral denominator reference B+δ0t always positive. Conditional orientation variable z=t/A unbounded but uniform ±moments. For y=x/A, define Fδ(z)= y z ln((y+z)/(y+1))/(y+δ z). Taylor at z=1 (mean centered, value0) controls A E Fδ. Derivative identities for g(z)=y z/(y+δ z), g'=y²/(y+δ z)²,g''=−2δ y²/(y+δ z)^3; log derivatives (y+z)^−1,−(y+z)^−2. Thus |Fδ''(z)|≤C P(z+z^-1) min(1,y/δ)/(1+y) for fixed polynomial P, split y≤δ or y≥δ. For δ≤y≤1, compare g to z and log to ln z, derivative errors ≤C P(z+z^-1)(δ/y+y), giving |(Fδ−z ln z)''| same. Centered Taylor plus E[(z−1)^2 P(z+z^-1)]≤C/A yields exactly prior conditional Fδ/central H bounds uniformly packet. This justifies geometric-tail localization and dominated reference integration despite unbounded ratio. For fixed z>0 conditional orientation finite part of ∫ z ln((y+z)/(y+1))/(y+δz)dy is −(z/2)(ln z)^2 after subtract z ln z ln(1/δ); integrate conditional by above bounds or explicit polynomial log domination. Entropy and ℋ integrable via §1. Hence motion reference unchanged:
 4c_*∫ E[t ln((B+t)/(B+A))/(B+δ0t)]dB
 =2K[l−ln l−ln(4(α−2))]−2c_*ℋ+o,
δ0=4(α−2)l/L.

Similarly derivative-weighted sign identity ∫ ln(A/v)(−v j'(P,v))dv=−ℋ(P)/2 uses z moments: normalized derivative reciprocal Taylor centered gives integrable |ln y|/(1+y)^2 times conditional polynomial moment, finite by E(z−1)^4 and all ratio moments. Thus no compact-ratio assumption in either exact integral.

## 5. Remaining actual gates

Actual D ideal must use safe centered harmonic Y_k^# above; event of ideal floor activation and renormalization error superGaussian in k~l even conditional packet norm cutoffs. Actual winning fresh angle approximates affine linear on moderate δ with weighted bad family tail tiny; compare to safe affine then normalized log test using reciprocal moments rather than compact ratio. Motion ideal denominator similarly use Y_k^# (or floor widehat Y with mean correction negligible for linear score), conditional Hessian signed replacement to reference B+δ0t needs extension with unbounded z and t1−Z via high conditional moments and inverse ratios; promising, but not fully asserted here. Background fresh weighted variance/candidate safe log as prior projector gate. No proof yet that entire actual Gaussian speed follows: local/trim outlier estimates in separate worker, and normalized fresh-score transfer still needs cold audit.

Status: unselected safe positive exactly-centered harmonic, polynomial/exp replacement, entropy and both reference constants under Gaussian-type unbounded marks proved pending independent audit. The exact centering is essential; a merely positive clipped affine reward would introduce an infinite background reference integral through nonzero mean bias.

**Package status:** This component passed independent internal cold audit and is incorporated into the fixed-law theorem in [theorem.md](theorem.md). A component alone is not the full theorem. External review remains outstanding.
