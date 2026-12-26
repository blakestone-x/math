# Spectral heat content of isotropic stable processes: exact third term for every 1/2<α<2

**Review status:** Internally audited mathematics; original frozen source SHA256 `269a6fa554f70941263dd3fb5389ba0f65a87354392d4a27da9c666be75f4c9b`. No external peer review or settled priority.

Companion to frozen Cauchy result Acuna-Valverde-Park-Song-Cauchy-Spectral-Heat-Content-Exact-Third-Term-All-Smooth-Domains-Unit-Ball-Positivity-Counterexample-Review-20261226.md (15163 bytes, 26 Dec2026), same research program not separate duplicate release. Sources: Acuña Valverde, On the one-dimensional spectral heat content for stable processes, arXiv1510.06697, JMAA441 (2016)11–24, conjectured higher-dimensional spectral expansion, as Park–Song arXiv2007.02815, EJP27 (2022) DOI10.1214/22-EJP752 introduction recounts. Park–Song proves leading heat loss for α≥1; for α<1 fractional perimeter leading already Grzywny–Park–Song, Spectral heat content for Lévy processes, 2019. Park arXiv2005.12845, Potential Analysis57 (2022)283–303, Thm1.1 proves exact third term for interval and α≥1, and Remark1.3 PDF p3 explicitly asks third term when α∈(0,1). Distinguish ordinary heat H from killed process spectral Q, and from subordinating an already killed Brownian motion (not our model). Ordinary expansions are credited to Acuña Valverde arXiv1502.06139 Thm1.1 1D, subsequent ordinary convex-body expansions including JMAA494 (2021)124655 and On the asymptotic expansion of the heat content for isotropic α-stable processes over convex bodies, J Geom Anal (2022); Grzywny–Lenczewska, Asymptotic expansion of the nonlocal heat content, Studia Math.270 (2023), DOI10.4064/sm220831-26-1, arXiv2202.11662 Theorems3–4, ordinary nonlocal heat loss on finite perimeter sets and ν power coefficients. Their Eq27 credits Hiraba stable density series. They do not treat killed Q. We include ordinary formulas as a direct proof and exact coupling transfer, not first ordinary result. Direct conventional/source/author gate including Park research page and indexed aiXiv/WRS/TrueTuring/GEWU found no matching exact multidimensional order-t spectral coefficient or α∈(1/2,1) third spectral term. Priority provisional. This companion addresses source strongest complete range α>1/2; smaller α and critical1/2 not asserted.

## 1. Main theorem

D⊂R^d bounded open with compact uniform C^{1,1} boundary, d≥1. Normalize isotropic α-stable process X with characteristic exp(−t|ξ|^α), 0<α<2. H_D(t)=∫_D P_x(X_t∈D)dx ordinary heat content, Q_D(t)=∫_D P_x(τ_D>t)dx killed spectral heat content. Define
G_D(z)=|D|−|D∩(D−z)|,
L_D(z)=∫_∂D (ν(p)·z)_+ dS_p,
and stable Lévy measure ν_α(dz)=c_{d,α}|z|^{-d−α}dz determined by ∫(1−cos(ξ·z))ν_α(dz)=|ξ|^α. P(D)=surface area. Let c_α=(α−1)Γ(1−1/α)/π for α∈(1/2,2), α≠1, continued c_1=1/π. Then c_α>0, and
H_D(t)−Q_D(t)=P(D)c_α t^{1/α}+o(t^{1/α}).
For 1<α<2 this holds with stronger error o(t). Together with the Cauchy parent, this gives the exact third spectral term throughout (1/2,2):

(i) If 1/2<α<1, write Per_α^ν(D)=∫_D∫_{D^c}ν_α(d(y−x))dx=∫G_D(z)ν_α(dz). Then
|D|−Q_D(t)= t Per_α^ν(D)+[α Γ(1−1/α)/π] P(D)t^{1/α}+o(t^{1/α}).
Coefficient of the second loss term is negative; t term dominates. This supplies the third term (counting volume) of Park Remark1.3 in this entire range, in all dimensions.

(ii) α=1: the Cauchy parent proves |D|−Q_D(t)=P(D)t log(1/t)/π+[B_D+P(D)/π]t+o(t), explicit B_D, ball sign change at17.

(iii) If 1<α<2, then
|D|−Q_D(t)=[α Γ(1−1/α)/π]P(D)t^{1/α} + t ∫[G_D(z)−L_D(z)]ν_α(dz)+o(t).
The order-t coefficient equals that of ordinary heat loss, a finite nonpositive geometry functional (strictly negative for bounded nonempty D). This extends Park's interval spectral order-t result and the leading high-dimensional Park–Song theorem. We do not claim a full series or a result for α≤1/2.

## 2. Path geometry, integrable residual, and exact c_α

Use deterministic path-volume lemma from Cauchy parent §2. For path z_s, z_0=0, put M=sup|z_s|, R=sup min(|z_s|,|z_s−z_1|), K_ε={x∈D:x+ε z_s∈D for all s≤1}, E_ε=D∩(D−ε z_1). Put Γ_D(z)=∫∂D [sup_s ν·z_s−(ν·z_1)_+]dS. Then 0≤Γ_D≤P(D)R, 0≤|E_ε|−|K_ε|≤C_D εR for all ε, and difference/ε→Γ_D pointwise. Moreover, directly from the same signed-distance proof, whenever εM is within a fixed small collar, the deterministic errors for each of |D|−|K_ε| and |D|−|E_ε| relative to their first variations are O_D(ε²M²): threshold squeeze width in interior normal distance u=ε a is O(ε²M²); the Jacobian 1+O(εM) over depth εM adds the same error. Thus with E_err(ε,z)=||E_ε|−|K_ε|−εΓ_D(z)|,
E_err≤C_D εR for every path, and E_err≤C_D ε²M² when εM small.
No convexity of D is needed.

For fixed α∈(1/2,2), the Lévy cutoff plus truncated martingale maximal bound gives P(M>u)≤C_α,d u^−α for u≥1, and first threshold strong Markov gives P(R>u)≤C_α,d u^−2α, as in Cauchy parent §3. In particular E R finite and E R^q finite for q<2α. Stable scaling ε=t^{1/α} and Fubini over actual exit events identify H−Q with E[|E_ε|−|K_ε|]. Dominated convergence yields
(H−Q)/ε→P(D)E[M_α−(Y_1)_+],
where Y scalar normalized symmetric α-stable and M_α=sup_{s≤1}Y_s. The finite expectation exists because integrand≤R scalar.

For α>1 classical discrete-grid Spitzer identity and dyadic monotone convergence give E M_α=α E (Y_1)_+=αΓ(1−1/α)/π, so c_α as stated; see Cauchy parent §4. For α=1 parent obtains c_1 by α↓1 with UI. For α∈(1/2,1) neither expectation is finite separately but we compute their difference by truncated process and cancellation, as follows.

Let Y^{[R]} be symmetric process retaining only jumps of absolute size≤R (compensated with symmetric centering if needed); exponent ψ_R(u)=∫_{|z|≤R}(1−cos uz)ν_α(dz) increases pointwise to |u|^α as R→∞. It is a square-integrable martingale. Couple with Y by deleting independent compound Poisson jumps >R; probability any deleted jump up to time1 tends0, hence uniform in probability path convergence. The same large-jump cutoff at u/2 and truncated variance bound are uniform in R (truncation can only reduce both), so the two-displacement bound uniform R gives UI of M^{[R]}−(Y_1^{[R]})_+. Thus c_α equals limit of truncated finite-expectation differences.

For each finite R, Spitzer identity on an n-grid gives E M_n^{[R]}=Σ_{k≤n}(1/k)E(Y_{k/n}^{[R]})_+. Along dyadics the grid maximum increases to continuous-time supremum by càdlàg right continuity. The Riemann sum converges to ∫_0^1 E(Y_s^{[R]})_+/s ds: E(Y_s)^+ continuous in s by L² continuity, and ≤C_R√s by martingale variance, so near0 sums and integrals uniformly O_R(√δ) over [0,δ]. The first-moment Fourier identity from Cauchy parent §4 now yields
c_α^{[R]}=(1/π)∫_0∞ u^−2 ∫_0^1 [1−e^{−sψ_R(u)}−s(1−e^{−ψ_R(u)})]/s ds du.
Both uncombined Fourier integrals are finite before subtraction by L² martingale bounds, hence Fubini valid; the combined integrand is nonnegative by concavity in s of 1−e^{−sψ}; it is increasing in ψ because derivative of numerator/s is e^{−sψ}−e^{−ψ}≥0. Monotone convergence gives same double integral with ψ= u^α, agreeing with actual c_α by UI. It is integrable since numerator near u=0 of order s u^{2α} and at infinity s integral O(log(2+u^α)), with 2α>1.

Compute explicitly using q=1/α∈(1,2), x=u^α, du/u²=q x^−1−q dx. For 0<s≤1 set A_s(x)=1−e^{-s x}−s(1−e^{-x}). Then A_s=O(x²) near0 and bounded at infinity. Integration by parts:
∫_0∞ u^−2 A_s(u^α)du=∫_0∞ x^−q A_s'(x)dx=s∫_0∞x^−q(e^{-s x}−e^{-x})dx
=Γ(1−q)(s^q−s).
Last equality follows by writing e^{-s x}−e^{-x}=∫_s^1 x e^{-v x}dv, integrating positive terms to get Γ(2−q) (1−s^{q−1})/(q−1), and Gamma recurrence. Dividing by s and integrating s∈[0,1] gives c_α=Γ(1−q)(1/q−1)/π, exactly (α−1)Γ(1−1/α)/π. No difference of divergent means used.

## 3. Strong o(t) transfer when α>1

Let 1<α<2 and ε=t^{1/α}. Choose q with 1<q<2α and p∈(0,1) so close to 2α and1 respectively that 1+pα(1−1/q)>α. This is possible because the upper limiting exponent is 1+α−1/2=α+1/2>α. On M≤ε^-p, the small-collar condition εM≤ε^{1−p} holds and
E[E_err;M≤ε^-p]≤C ε² E[M²;M≤ε^-p]≤C' ε^{2−p(2−α)}=o(ε^α),
using the tail M^-α and α<2,p<1. On M>ε^-p, Hölder and E R^q<∞ give
E[E_err;M>ε^-p]≤C ε(E R^q)^{1/q}P(M>ε^-p)^{1−1/q}≤C' ε^{1+pα(1−1/q)}=o(ε^α).
Hence H−Q=ε P(D)c_α+o(ε^α)=ε P c_α+o(t).

Independent alternative proof communicated by companion reviewer prior lane: split actual time-t path into small jumps≤η and a compound Poisson large-jump process, independent. On no large jump quadratic deterministic error ≤C M_small² globally by collar Taylor for small M and linear bound for large M, giving O(t η^{2−α}) by truncated variance and Doob. Exactly one large jump: before that time path within M_small of 0 and after within 2M_small of endpoint, so R≤2M_small and error conditional O(√t) times Poisson event O(t)=o(t). At least two large jumps: remove largest jump, before/after bound R≤2M_small+Σ_{others}|J_i|. The latter ≤Σ_{i<j}min(|J_i|,|J_j|), whose expectation over one independent pair is finite iff α>1/2 for stable jump law conditioned >η. Poisson factorial moment O(t²) yields o(t) for fixed η. Let η↓0 to obtain error/t→0, agreeing with primary proof. For α<1 this alternative O(o(t)) is weaker than primary o(ε) and is not used to claim higher remainder.

## 4. Stable density estimate for explicit ordinary formulas

For completeness an elementary proof of the density difference estimate used in both remaining regimes. Brownian normalization exp(−s|ξ|²), g_s(z)=(4πs)^{−d/2}e^{−|z|²/(4s)}. Subordinate by independent β=α/2 stable subordinator S with Laplace exponent λ^β. Its unit-time density f_β(s) has classical inversion formula
f_β(s)=(1/π)∫_0∞ exp(−s r−r^β cosπβ) sin(r^β sinπβ) dr.
Direct reference: Kataria–Vellaisamy, On Densities of the Product, Quotient and Power of Independent Subordinators, arXiv1608.06564 Prop3.1 (classical Zolotarev formula cited there). The authors and formula were independently checked. For r≤1, Taylor gives e^(−r^β cosπβ)sin(r^β sinπβ)=r^β sinπβ+O(r^{2β}); for r≥1 difference ≤C r^{2β} e^{C r^β}. For s≥1 use e^(−sr+C r^β)≤C_β e^(−sr/2), since β<1. Integrating shows
|f_β(s)−[Γ(1+β)sinπβ/π]s^−1−β|≤C s^−1−2β for s≥1.
For 0<s<1 same inequality holds with enlarged C, since f_β is bounded by its Fourier inversion (modulus exp(−cos(πβ/2)|u|^β) integrable) and s^-1−β≤s^-1−2β. Gamma reflection identifies leading coefficient β/Γ(1−β). Thus integrating against Gaussian:
p_1(z)=∫ g_s(z)f_β(s) ds,
ν_α(z)=∫ g_s(z)[β/Γ(1−β)]s^−1−β ds
= c_{d,α}|z|^-d−α,
and
|p_1(z)−ν_α(z)|≤C∫ s^−d/2−1−2β e^−|z|²/(4s)ds≤C' |z|^-d−2α
for z≠0 by exact Gamma substitution. The second line is the stable Lévy density since ∫(1−cos ξ·z)g_s dz=1−e^−s|ξ|² and integrating its subordinator Lévy measure gives |ξ|^α. Also p_1 is bounded by stable characteristic Fourier integrability; large-radius estimate and small-radius boundedness give p_1(z)≤C |z|^-d−α for all z≠0. Consequently p_t(z)/t→ν_α(z) pointwise away zero and is uniformly ≤C|z|^-d−α by stable scaling.

## 5. Ordinary heat expansion, 1/2<α<1

The function G_D(z)=L_D(z)+O(|z|²) uniformly near zero by endpoint geometry, and 0≤G_D(z)≤C_D |z| for all z (small z by expansion, large by bounded volume). Therefore Per_α^ν(D)=∫G_D ν is finite if α<1. Subtract the leading term from ordinary loss and change z=ε w, ε=t^{1/α}:
[|D|−H_D(t)−t Per_α^ν(D)]/ε
=∫ [G_D(ε w)/ε] [p_1(w)−ν_α(w)]dw.
The absolute weighted kernel |w||p_1−ν_α| integrable: near zero p bounded and α<1, at infinity density difference O(r^-d−2α) and 2α>1. Thus dominated convergence by C|w| gives limit ∫L_D(w)(p_1−ν)dw. Rotational invariance gives P(D) times scalar integral J=∫ y_+[p_1^{scalar}(y)−ν_α^{scalar}(y)]dy (the coordinate projection of isotropic ν is the scalar stable Lévy measure by characteristic exponents or Gaussian representation). Absolute weighted integrability justifies projection and all signed Fubini below. Symmetry and the cosine absolute-moment identity give
J=(1/π)∫_0∞ [1−e^−u^α−u^α]/u² du
=Γ(1−1/α)/π.
For exact final integral put x=u^α, q=1/α∈(1,2), integrate q∫x^-q−1(1−e^-x−x) by parts, boundary terms vanish since near0 O(x²), at infinity O(x), and get ∫x^-q(e^-x−1)dx=Γ(1−q); the latter follows integration by parts or Tonelli applied to its negative using 1−e^-x=∫_0^1 x e^−s x ds. This recovers ordinary correction (prior Grzywny–Lenczewska Thm3 general finite-perimeter expansion; our direct evaluation). Add H−Q from §2 to ordinary loss, giving Γ(1−1/α)+ (α−1)Γ(1−1/α)=αΓ(1−1/α) times P/π. Formula (i) proven.

## 6. Ordinary heat expansion, 1<α<2

E L_D(X_t)=εP(D)Γ(1−1/α)/π by scalar projection and moment formula. Then
[|D|−H_D(t)−εP(D)Γ(1−1/α)/π]/t
=∫[G_D(z)−L_D(z)] p_t(z)/t dz.
The residual O(|z|²) at zero and O(1+|z|) at infinity is integrable with |z|^-d−α exactly for 1<α<2. Pointwise convergence and density bound §4 give limit ∫[G_D−L_D]ν by DCT. This coefficient is strictly negative: BV translation estimate ∫|1_D(x+z)−1_D(x)|dx≤∫∂D|ν·z|dS (obtain via mollification, fundamental theorem along segment and variation), G_D half left-hand integral and L_D half right by ∫∂D ν=0. Therefore G_D≤L_D every z, strict for sufficiently large z in each nonzero direction since G_D bounded while L_D grows linearly (for any unit direction the directional variation nonzero for a bounded nonempty open set; otherwise indicator constant on that line direction contradicts finite measure). Add §3 transfer with o(t), yielding exactly spectral formula (iii). This recovers prior ordinary convex-body third term but yields new candidate killed all-domain coefficient.

## Scope

Together with Cauchy parent these exact three regimes answer the named high-dimensional spectral third-term target for every α>1/2 and the historical Cauchy unit ball positivity claim (false in d≥17). The α≤1/2 spectral third term is not claimed in this manuscript; the residual tail just ceases to give finite first moment exactly at that threshold. Independent internal mathematical cold audits have passed; no external peer review or settled priority.
