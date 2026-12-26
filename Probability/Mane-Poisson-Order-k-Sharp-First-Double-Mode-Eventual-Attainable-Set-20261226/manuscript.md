# Poisson distribution of order k: sharp first-mode threshold, uniform bias, eventual exact attainable modes

Independently internally audited mathematical theorem, 26 Dec 2026 UTC. Exact frozen source SHA256 52c9230b9bea8f5e572a44b8c8a5767e64f270a53c594f68ac04d88b528262b0. Three independent exact mathematical audits passed. No external peer review or priority claim.

## 1. Source, exact scope, conclusions

S.R. Mane, *First double mode of the Poisson distribution of order k*, arXiv:2309.09278v2 (20 Sep 2023), https://arxiv.org/pdf/2309.09278: §§4,6,7 discuss first parameter with positive mode tied with zero, numerical power fits (2.34 κ^(5/8), κ=k(k+1)/2, and updated k^(9/8)); §5 repeats Kwon–Philippou 2023 question of which positive integers can be modes. Item7 states numerical conjecture k≥42: every integer≥first positive crossover mode attainable, none smaller positive. Conj7.1 in §7 proposes uniform constants c0,c1 such that max(0,floor(λκ)−(c0+c1k))≤mode for all k≥2, λ>0. Later Mane arXiv:2310.00827 §5 Conj5.1 Eq5.2 and Conj5.2 Eq5.7, https://arxiv.org/pdf/2310.00827, restrict lower bounds to positive mode regime, including strict versions. We distinguish these.

X=X_{k,λ}=Σ_{j=1}^k jY_j, independent Y_j~Pois(λ). Equivalently X=Σ_{r=1}^N J_r, N~Pois(s), s=kλ, iid jumps J uniform {1,...,k}, independent N. Let p_n(s)=P(X=n), n≥0 (zero at negative n), p_0=e^−s. Put M_r=E J^r, μ=s M_1=s(k+1)/2, σ²=s M_2=s(k+1)(2k+1)/6. Define s_k as unique parameter with max_{n≥1}p_n(s_k)=p_0(s_k), and mhat_k smallest positive mode at s_k; no assumption of unique positive tie.

**Theorem A.** Let L=log k, c=½ log(2π/3), C_*=27/320. As k→∞,
 s_k = L + ½ log L + c + [(¼ log L + c/2 − C_*)/L] + O(L^−3/2).
Every positive joint mode m at s_k obeys
 m = s_k(k+1)/2 − 3k(k+1)/(4(2k+1)) + O(k/√s_k + 1).
Thus m/k=½ log k+¼ loglog k+c/2−3/8+o(1), growth (k/2)log k, not superlinear power fits. Unique crossover for every k: sole mode0 before s_k, zero and positive global modes at s_k, only positive afterward.

**Theorem B.** There exists k_0 such that for all k≥k_0 and all s≥s_k every positive global mode m satisfies uniform
 |μ−m−3k(k+1)/(4(2k+1))| ≤ C(k/√s+1)
for absolute C. Hence bias/k→3/8 uniformly over unbounded s≥s_k. At each such s, positive maximizers are one integer or two adjacent integers, their minimum and maximum nondecreasing with s. Exact set of global modes attainable over all λ>0 for k≥k_0:
 {0} ∪ {mhat_k,mhat_k+1,mhat_k+2,...}.
This proves the eventual large-k form of §5 item7, not explicit k_0=42. Does not exclude triple tie 0 and adjacent positive pair at crossover.

**Corollaries.** Original Conj7.1 (2309.09278v2) literally false for any constants c0,c1 independent of k: take s=s_k−1, sole mode0 but μ∼(k/2)log k. Later 2310.00827 positive-mode Conj5.1 and strict bound Eq5.7 hold for all sufficiently large k, every positive m, not all k. Any restriction excluding zero essential; if a formulation includes zero as a joint mode at crossover no such assertion for zero. No resolution of §5 Eq5.1 fixed-k exact lattice mode at integer mean, or fixed-k tie-gap conjectures.

## 2. Uniform positive-coefficient Edgeworth expansion

Set z=(n−μ)/σ, ψ(t)=E e^(itJ)=k^−1 Σ_{j=1}^k e^(ijt), a=sM_3/(6σ³), b=sM_4/(24σ⁴). Since M_r≤k^r and M_2≥k²/3, a=O(s^−1/2), b=O(s^−1). Let φ(z)=(2π)^−1/2 exp(−z²/2), H_r probabilists' Hermite polynomials (φ^(r)=(-1)^r H_r φ).

**Lemma 2.1.** As k→∞, uniformly over all s≥½ log k and all integers n≥1,
 σ p_n(s)=φ(z)[1+a H_3(z)+b H_4(z)+(a²/2)H_6(z)]+O(s^−3/2).  (2.1)
Exclude atom n=0 explicitly.

For n≥1 exact Fourier inversion subtracting the constant atom is
 p_n=1/(2π)∫_{−π}^{π}e^(−int)[e^{s(ψ(t)−1)}−e^−s]dt.
Subtraction affects only Fourier coefficient n=0. Write u=σt, χ(u)=exp(s(ψ(u/σ)−1−i M_1 u/σ)). Approximate centered integrand in L1(du) by e^(−u²/2)[1+a(iu)^3+b(iu)^4+(a²/2)(iu)^6], uniformly; e^(−izu) factor modulus1. Three regions, fixed δ∈(0,1), A≥4π, k sufficiently large that A/k<π.

(i) |t|≤δ/k. Then |tJ|≤δ and 1−cos(tJ)≥c_1(tJ)^2 ⇒ |χ(u)|≤e^(−c_1u²). On |u|≤s^(1/12), Taylor to fourth degree gives
 logχ=−u²/2+a(iu)^3+b(iu)^4+R,
 |R|≤C s^−3/2 |u|^5
by k/σ≤√(3/s), with real t exponential Taylor remainder bound. Both a u³ and b u⁴ uniformly small here; expansion of exp of perturbation through a²/2 gives remainder bounded C s^−3/2 times fixed polynomial in |u| times Gaussian. E.g. a³u^9, ab u^7, R, b²u^8 all obey; higher terms absorbed by exp of small perturbation. L1 error O(s^−3/2). In rest of |t|≤δ/k with |u|>s^(1/12) (δσ/k≥c√s), both centered χ and approximant Gaussian polynomial have negligible exp(−c s^(1/6)) tails with polynomial factors. Subtracted atom over this region contributes O(σe^−s/k)=O(√s e^−s).

(ii) δ/k≤|t|≤A/k. Riemann sums ψ(v/k)→∫_0^1e^(ivx)dx uniformly |v|≤A (Lipschitz bounded by A). Limit real part sin(v)/v<1 away v=0, hence compact gap Reψ≤1−c_2 uniformly on this region for all large k. Integrate e^(−c_2s) over t length O(1/k), multiply σ, gives O(√s e^(−c_2s)); atom similarly. Gaussian polynomial negligible beyond |u|≥δσ/k.

(iii) A/k≤|t|≤π. Geometric sum bound |ψ(t)|≤1/[k|sin(t/2)|]≤π/(k|t|)≤π/A. Subtracted characteristic
 |e^{s(ψ−1)}−e^−s|≤e^−s s|ψ| exp(s|ψ|).
After integrating both sides and multiplying σ, bound
 C σ e^−s(s/k) log(πk/A)e^(πs/A)
 ≤ C s^(3/2) log k e^(−(1−π/A)s)
 ≤ C s^(5/2)e^(−3s/4),
using log k≤2s and σ=O(k√s). Negligible uniformly, even s≫k² or k exponential. This is the atom-subtraction step; without it p0 can dominate the L1 error at threshold.

Combining regions yields L1 expansion. Fourier inversion identity (1/2π)∫e^(−izu)e^(−u²/2)(iu)^r du=H_r(z)φ(z) follows by differentiating Gaussian (kernel −iu). Thus (2.1). All bounds uniform independent k,s,n in stated regime.

Corollary: ordinary LLT σp_n=φ(z)+O(s^−1/2) for n≥1 since Hermite×Gaussian bounded. Max_{n≥1}σp_n→φ(0) uniformly: integer nearest μ positive for large k and |z|≤1/(2σ). Every positive maximizer z→0 uniformly, by unique Gaussian max. Therefore positive maximizers n−1,n,n+1>5k eventually (μ/k≥s/2, σ/k=O(√s), s≥½ log k→∞).

## 3. Uniform first and second differences via low-jump-count subtraction

Define D_n=p_{n+1}−p_n, Δ²p_n=p_{n+1}−2p_n+p_{n−1}. For n>5k, coefficients of contributions from N≤4 vanish at n−1,n,n+1 because max sum≤4k. Thus in difference inversion replace CP characteristic by
 T(t)=e^−s[e^{sψ(t)}−Σ_{r=0}^4 (sψ(t))^r/r!].
This step only valid for these large n, not near small n. Center as before; multipliers for σ²D_n and σ³Δ²p_n under du integration respectively σ(e^(−iu/σ)−1), σ²(2cos(u/σ)−2). Absolute bounds |u|,u², deviations from −iu,−u² respectively O(u²/σ),O(u^4/σ²).

**Lemma 3.1.** Uniformly for s≥½ log k and n>5k,
 σ² D_n=φ'(z)+a(H_3 φ)'(z)+O(1/s+1/σ),  (3.1)
 σ³ Δ²p_n=φ''(z)+o(1).                   (3.2)
The 1/σ error cannot be dropped when s≫k².

Proof. Low and medium regions same estimates in §2 but weighted by |u| or |u|² (Gaussian-weighted polynomials integrable). Subtracted finite sum terms bounded C e^−s(1+s)^4 since |ψ|≤1; after weighted integration over |u|≤Aσ/k=O(√s), at most poly(s)e^−s. For first diff keep first-order char expansion 1+a(iu)^3, remainder O(1/s) in |u|-weighted L1; kernel substitution −iu error O(1/σ) by u² bound. For second diff keep zeroth order, u²-weighted error O(s^−1/2), kernel substitution −u² error O(σ^−2). Fourier derivatives give signs.

Far A/k≤|t|≤π, exponential Taylor remainder bound
 |T(t)|≤e^−s(s|ψ(t)|)^5 e^{s|ψ(t)|}/5! ≤ C s^5 e^(−(1−π/A)s) k^−5 |t|^−5.
For σ²D_n multiply |e^−it−1|≤|t|; integral ≤C σ² s^5 e^(−cs)k^−5∫_{A/k}^π t^−4 dt =O(s^6e^(−cs)), since σ²=O(k²s). For σ³Δ² multiply |2cos t−2|≤t²; bound C σ³ s^5e^(−cs)k^−5∫t^−3dt = O(s^(13/2)e^(−cs)), σ³=O(k³s^(3/2)). Both exponentially small uniformly. Thus (3.1),(3.2). Low-jump subtraction is essential for controlling difference weights without k factors. ∎

## 4. Uniform positive-mode bias and peak value

Consider any positive maximizer m of p_n for n≥1 (even before crossover). Initial LLT z_m=o(1). Compare (2.1) at m and integer nearest μ. On |z| small, φ(0)−φ(z)≥c z², H_3φ=O(|z|); second-order terms O(1/s); nearest μ differs in z only O(1/σ). Therefore c z_m²≤C |z_m|/√s+C/s, implying |z_m|=O(s^−1/2) uniformly.

Since maximality D_m≤0 and D_{m−1}≥0, apply (3.1) there (m−1>5k). For |z|=O(s^−1/2), φ'(z)=−φ(0)z+O(|z|³) and (H_3φ)'(z)=−3φ(0)+O(z²) (H_3=z³−3z, φ even). Thus
 σ²D_m=−φ(0)(z_m+3a)+O(1/s+1/σ),
 σ²D_{m−1}=−φ(0)(z_m−1/σ+3a)+O(1/s+1/σ).
Opposite signs imply |z_m+3a|≤C(1/s+1/σ). Multiplying σ:
 |m−μ+sM_3/(2σ²)|≤C(σ/s+1)=O(k/√s+1).
M_3=k(k+1)²/4, M_2=(k+1)(2k+1)/6, ratio M_3/(2M_2)=3k(k+1)/(4(2k+1)). Uniform bias proved (even for positive maximizers before threshold in stated s regime), with +1 discrete rounding term.

Peak: (2.1), |z_m|=O(s^−1/2), H_4(0)=3,H_6(0)=−15 give
 σ p_m/φ(0)
 =1−z_m²/2−3a z_m+3b−15a²/2+O(s^−3/2)
 =1+3b−3a²−(z_m+3a)^2/2+O(s^−3/2).
Square O(s^−2+σ^−2) by bias. Thus
 max_{n≥1}p_n=(φ(0)/σ)[1+3b−3a²+O(s^−3/2+σ^−2)].   (4.1)
Keep σ^−2 error for huge s. Moreover
 3b−3a²=(1/s)[M_4/(8 M_2²)−M_3²/(12 M_2³)]=(1/s)[27/320+O(1/k)],
since M_r/k^r=1/(r+1)+O_r(1/k) by elementary Riemann sums, constant 9/40−9/64=27/320.

## 5. Unique first crossover and sharp expansion

h_n=e^s p_n coefficient of z^n in exp((s/k)Σ_{j=1}^k z^j). For each n≥1 a positive polynomial in s with nonnegative coefficients, no constant and at least one positive coefficient. Thus strictly increasing on s>0. H_k(s)=max_{n≥1}h_n(s) attains finite maximum for each s>0 (p_n→0 and p_1>0), continuous on compact s∈[0,S] by uniform tail h_n≤e^S E X/n≤e^S S(k+1)/(2n) and finite approximating maxima, strictly increasing by taking maximizing n at s1 then h_n(s2)>h_n(s1) if s2>s1>0, also increasing from zero. H_k(0)=0, H_k(s)≥h_1(s)=s/k→∞. Unique s_k with H_k=1. Directly implies mode-transition alternatives stated.

At s=L+½ log L+c' with fixed c', uniform LLT ⇒ H_k(s)∼e^s φ(0)/σ∼exp(c')√(3/(2π)) since σ=k√(s/3)(1+O(1/k)), s/L→1. Bracket at c' around c=½ log(2π/3) using strictly increasing H_k, hence s_k=L+½ log L+c+o(1). In particular s_k≥½ log k, s_k~L, and σ^−2 negligible vs s_k^−3/2. At H_k=1, (4.1) gives
 e^−s_k=[k√(2π s_k/3)]^−1[1+C_*/s_k+O(s_k^−3/2)].
Take logs:
 s_k=L+½ log s_k+c−C_*/s_k+O(s_k^−3/2).
Using first approximation, RHS yields s_k−L=½ log L+c+O(log L/L). Reinsert with
 log s_k=log L+(s_k−L)/L+O((log L)^2/L²),
 1/s_k=1/L+O(log L/L²).
Then
 s_k=L+½ log L+c+[(¼ log L+c/2−C_*)/L]+O(L^−3/2),
since (log L)^2/L²=o(L^−3/2). Threshold expansion proved. §4 bias at s_k gives location formula and m/k expansion. For original Conj7.1 take s=s_k−1>0; zero sole mode, μ~(k/2)log k implies floor μ−c0−c1k>0 for any constants eventually. For later nonzero bound μ−m≤(3/8+o(1))k<k uniformly s≥s_k for large k, so m>μ−k≥floor μ−k. No all-k claim.

## 6. Strict central concavity, upward crossings, exact eventual attainable set

Fix k sufficiently large all uniform estimates hold at every s≥s_k, all positive maximizers have |z|≤1/4 (indeed O(s^−1/2)). Every n with |z|≤1/2 is >5k since μ/k≥s/2, σ/k=O(√s), s_k→∞. Since φ''(z)=(z²−1)φ(z)≤−c<0 uniformly in |z|≤1/2, (3.2) implies Δ²p_n<0 on this whole integer central interval uniformly. Strict discrete concavity means two positive global maxima cannot be separated by ≥2: intermediate indices central and strict sequence concavity forces above chord. Thus at most two adjacent positive maxima.

At any tie n,n+1 positive maximizers D_n(s)=0. Every index n−k,...,n central for large k uniformly (mode |z|≤1/4 and k/σ≤√(3/s)→0). Strict Δ²p_j=D_j−D_{j−1}<0 gives D_{n−j}>D_n=0 for j=1,..,k. CP generator from coefficientwise s differentiation of exp(s(k^−1Σ z^j−1)):
 ∂_s p_n=k^−1Σ_{j=1}^k p_{n−j}−p_n.
Hence
 ∂_s D_n=k^−1Σ_{j=1}^k D_{n−j}−D_n>0 at tie.
Every neighboring tie crosses only upward.

For precise local/global argument, restrict [s_k,S] compact. Positive maximizers lie in finite index set uniformly, since p_1>0 has positive compact minimum, p_n≤E X/n≤S(k+1)/(2n), tail eventually below p_1. Each p_n continuous. At unique maximizer, strict gap to remainder gives persistence in neighborhood. At tie n,n+1 all others strictly smaller, ∂_sD_n>0 gives lower n unique immediately left, higher n+1 unique immediately right (within domain), no other positive mode nearby. So min/max positive-maximizer indices locally nondecreasing including one-sided endpoints. Finite subcover/Lebesgue number of compact interval permits partition into small steps each in local interval; global nondecrease follows. S arbitrary extends all s≥s_k. No positive global mode before s_k, and none below mhat_k after.

For fixed sufficiently large k, m→∞ as s→∞ uniformly across its positive maximizers from §4 (μ→∞, bias O(k)). For any integer m≥mhat_k, choose T with all positive maxima at T>m. On [s_k,T], closed sets A={s: some positive maximizer≤m}, B={s: some positive maximizer≥m} (closed by finite cutoff and continuous functions) cover interval, each nonempty. Connectedness gives intersection. If m not itself maximal there, two positive maxima ≤m−1 and ≥m+1 would contradict adjacency. Hence every such m attained. At s_k positive maxima global tied zero; afterward all positive maxima global. Therefore exact eventual attainable mode set, including zero below crossover. We have not ruled out three global joint modes 0 and two adjacent positives at s_k.

## 7. Prior, scope and limitations

Sources: exact Mane 2309.09278v2 §§4–7 (including Conj7.1 literal all-λ correction), Mane 2309.05190 §4 original numerical k^9/8 fit and separate Conj4.7 fixed-k large-mean tie gap (not solved), Mane 2309.13493 §4 item4 numerical k≥42 first nonunit jump then adjacent ties (eventual version here), Mane 2310.00827 §5 positive-mode Conj5.1/5.2. Kwon–Philippou *Modes of Poisson Distribution of Order 3 and 4* Entropy25(2023)699 DOI10.3390/e25040699, https://pmc.ncbi.nlm.nih.gov/articles/PMC10138277/, exact small cases and source open question. Georghiou–Philippou–Saghafi arXiv1204.3186v4 Thm2.1 earlier general floor-mean bounds, exact k=2..5 integer λ; earlier conject formula already fails k6 λ2, not our claim. Philippou arXiv1312.7139 unique zero lower region; no novel claim for small k. Classical compound Poisson Edgeworth/Fourier/cumulants credited generally; candidate synthesis is uniform atom/low-jump subtraction and derivative argument through growing k. Ordinary indexed searches 2026-12-26 exact title, first double mode plus logarithm/loglog/threshold/asymptotic/Conj7.1 found source family and known small-order results, no matching rigorous logarithmic threshold or eventual global attainable set; exact 2309.09278 and 1204.3186 repo ID queries empty. No denied archive route used; priority provisional. No all-k classification, explicit 42, fixed-k exact lattice mode conjecture, blanket absence of triple joint ties, all-k positive bound, Lean or external peer review.
