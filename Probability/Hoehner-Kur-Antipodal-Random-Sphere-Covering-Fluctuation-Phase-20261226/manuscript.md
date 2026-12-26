# Antipodal random partial sphere coverings: sharp variance and a Gaussian/non-Gaussian fluctuation phase

26 December 2026. Internally independently audited mathematical result. The ordinary nonsymmetric cap CLT and variance in predecessor 10784B SHA92b899a4ef9028ef6f6bd603e789d2ecfcc216a2a59462fa1ad4eec3dc24fa7e are internally prior: repo Probability/Hoehner-Thale-Sphere-Covering-All-Dimensions-Gaussian-Exact-Variance-20261225/manuscript.md already covers ordinary N→∞, and predecessor is now proof simplification only. This note addresses the different antipodal geometry: random independent unoriented axes each induce a cap pair. Hoehner–Kur arXiv2501.10607v3 (https://arxiv.org/html/2501.10607v3), Theorem 1, establishes deterministic asymptotically optimal antipodal partial coverage in precisely the regime log(2M)=o(√d) and M→∞, but does not give fluctuation law of random axes. Hoehner–Thäle arXiv2604.07711v1 covers ordinary nonsymmetric caps. Three independent mathematical audits passed on original frozen 10,001-byte source SHA71774f68e8098c1fe715d527190f3ab0d66173964c10663e24257ed11259cfe9. Direct WRS and internal checks completed, no exact matching result found; priority provisional, no external verification.

## Theorem
Let d→∞ and integer M=M(d)≥2 with log M=o(√d). Take independent uniform X_1,...,X_M∈S^{d−1}. Let a=a(d,M)>0 satisfy Pr(Z≥a)=1/(2M), Z first coordinate of a uniform sphere vector, and let
 C_i={y∈S^{d−1}:|〈y,X_i〉|≥a}, V=σ(∪_i C_i)
where σ normalized surface measure. Each C_i is the union of two antipodal caps each measure 1/(2M); C_i measure p=1/M. Set q=E[Z1_{Z≥a}], b=2qa, D=(d−1)(d+2)/2, B=binom(M,2), and P_2(t)=(d t²−1)/(d−1). Then
 EV=1−(1−1/M)^M exactly,
 Var V ∼ (1−p)^{2M−4} B D b^4. (A)
Moreover
 [V−EV+(1−p)^{M−2} D b² Σ_{i<j}P_2(〈X_i,X_j〉)] / [(1−p)^{M−2} b²√(BD)] →0 in L². (B)
If M→∞ (at any rate under stated regime), centered variance-normalized V converges to standard Gaussian, and
 Var V ∼ 4e^(−2)(log M)^4/(d² M²). (C)
If M is fixed at m≥2, put B_m=binom(m,2) and t=Φ^(−1)(1−1/(2m))>0. The centered variance-normalized V converges instead to
 −(χ²_{B_m}−B_m)/√(2B_m), (D)
where χ² has B_m degrees of freedom. The exact asymptotic variance is
 Var V ∼ 8(1−1/m)^{2m−4} B_m t^4 φ(t)^4 /d².
In particular the law for arbitrary bounded M sequences is given on each constant subsequence; ordinary standard Gaussian convergence occurs iff M→∞, within stated regime. M=1 has deterministic V=1 and no nonzero standardized variance, explicitly excluded.

## 1. Exact Hoeffding expansion and harmonic decomposition
Put h_x(y)=1{|〈x,y〉|≥a}−p, K(x,z)=∫h_x h_z dσ, H_I=∫∏_{i∈I}h_{X_i}(y)dσ(y). Exactly as verified algebraically in ordinary-cap proof (reproduced here), complement volume is ∫∏(1−p−h_i), giving V−EV=Σ_{k≥2}(−1)^{k+1}(1−p)^{M−k}Σ_{|I|=k}H_I, k=1 vanishes; distinct I orthogonal by conditional integration of an unshared index. Var H_I=E K^k, hence variance sum formula. Since |K|≤p(1−p)≤p, the k≥3 total divided by second-order variance is ≤C M E|K|³/EK² exactly as in ordinary note: binomial ratio≤4M^{k−2}/k!, inverse powers (1−p)^(−2(k−2))≤4^{k−2}, and Mp=1. If M=2 higher orders absent.

Harmonic dimension D_l=binom(d+l−1,l)−binom(d+l−3,l−2) (second zero for l≤1). Let P_l^{(d)} normalized zonal polynomial P_l(1)=1. By Funk–Hecke, eigenvalues of centered h operator are λ_0=0, λ_l=0 for l odd, λ_l=2q P_{l−1}^{(d+2)}(a) for positive even l. Here q=c_d(1−a²)^((d−1)/2)/(d−1), c_d=Γ(d/2)/(√πΓ((d−1)/2)). This follows by integrating the zonal ODE exactly as in ordinary proof: ∫_a^1 P_l(t)c_d(1−t²)^((d−3)/2)dt=c_d(1−a²)^((d−1)/2)P_l'(a)/[l(l+d−2)] and normalized derivative is P_{l−1}^{(d+2)}. Evenness doubles and oddness cancels. Thus λ_2=b=2qa, D_2=D, P_2=(dt²−1)/(d−1). Kernel K as squared operator has harmonic component
 K_2(x,z)=D b² P_2(〈x,z〉),
 E K_2²=D b⁴, E(K−K_2)K_2=0,
 E(K−K_2)²=Σ_{l≥4 even}D_l λ_l⁴,
 Σ_{l≥1}D_l λ_l²=p(1−p),
so |K_2|≤Db²≤p and |K−K_2|≤2p. All identities in L²; K_2 finite and no pointwise infinite sum needed.

## 2. Uniform high-order harmonic suppression
Write L=1+log M and J=ceil(4+log M). Both comparable, L=o(√d). The exact coordinate density and normal comparison (ordinary note §6) imply uniformly along stated sequences
 c L/d≤a²≤C L/d,   c p² L/d≤q²≤C p² L/d.
For M→∞ these follow from t_d=√d a, t_d²∼2log(2M), q∼(p/2)t_d/√d; for M bounded, each fixed integer m≥2 gives t_d→Φ^(−1)(1−1/(2m))>0 and √d q→φ(t)>0, so uniform bounds along all sequences by subsequence dichotomy. For completeness normal approximation holds because c_d/√d→1/√(2π) and density of √d Z has ratio 1+o(1) to φ uniformly on |w|≤B√L for fixed B by L²/d→0; outside B√L its tail is bounded by C exp(−w²/3) and negligible compared with p if B large. Gaussian Mills and exact q formula yield claimed equivalents. Upper a² prior density bound follows Pr(Z≥a)≤C exp(−c d a²). Fixed-M positivity from M≥2 ensures no vanished degree-2 coefficient.

The Gegenbauer inequality from ordinary note is proved by averaging harmonic (e·x+i v·x)^j over uniform unit v perpendicular to e, yielding normalized P_j^{(D')} evaluated at a as E[(a+i√(1−a²)U)^j], U uniform coordinate of S^{D'−2}. Then moment E U^{2r}≤(2r/(D'−1))^r, Cauchy–Schwarz, modulus≤1 and Minkowski give
 |P_j^{(D')}(a)|²≤(a²+2j/(D'−1))^j
 and uniformly all j≥J, ≤(a²+2J/(D'−1))^J.
Apply D'=d+2. For 4≤l≤J, D_l≤d^l exp(J²/d)/l!, and exact eigenvalue ratio gives
 D_l λ_l⁴/(D b⁴) ≤ C exp(J²/d)(C L²/d)^{l−2}/l!.
Indeed numerator bound 16q⁴ d^l exp(J²/d)(CL/d)^{2(l−1)}/l!, denominator D(2qa)^4≥c d² q⁴(L/d)²; cancellation gives stated bound after absorbing fixed constants into base. Sum over l≤J tends zero. For l≥J+1, maximum λ_l²≤4q²(CL/d)^J and sum D_lλ_l²≤p, thus
 Σ_{l≥J+1}D_l λ_l⁴/(D b⁴) ≤ C p(CL/d)^J/(d² q² a⁴) ≤ C M d (CL/d)^J / L³ =o(1).
In last step J≥4+log M, and CL/d=o(1); M(CL/d)^J ≤(CL/d)^4 eventually, while d(CL/d)^4→0. Therefore E(K−K_2)²=o(D b⁴), and E K²∼D b⁴.

## 3. Remaining subset orders negligible
Let R=K−K_2. |R|≤2p implies M E|R|³≤2 E R²=o(Db⁴). For ρ inner product of independent sphere directions, E|P_2(ρ)|³≤C/d³ since Eρ^{2r}≤C_r/d^r and |dρ²−1|³≤C(d³ρ^6+1). E P_2²=1/D exactly (addition identity or Eρ²=1/d and Eρ⁴=3/[d(d+2)]). Thus M E|K_2|³/(D b⁴) ≤ C M D² b²/d³ ≤ C/d, using D≤Cd² and MDb²≤Mp=1. Consequently M E|K|³/EK²→0 and higher subset-order contributions are o of second-order variance. Pairwise sum of R at independent axes has variance B E R² by kernel degeneracy, completing (A),(B).

## 4. Antipodal second-harmonic statistic for fixed M
Let ψ_d(x,z)=√D P_2(〈x,z〉). It is degenerate, variance one, and
 ψ_d(X_i,X_j)=[√D/(d−1)](d〈X_i,X_j〉²−1).
For fixed M=m, the variables √d〈X_i,X_j〉, i<j, converge jointly to independent N(0,1). Explicit proof: write X_i as normalized independent Gaussian G_i; for each coordinate k, vector (G_{ik}G_{jk})_{i<j} is iid over k, centered with identity covariance (pairs equal or different), and finite second moments. Multivariate CLT then dividing by ||G_i||/√d→1 gives assertion. Since √D/(d−1)→1/√2, B^(−1/2)Σψ_d converges to standardized χ²_B. Sign is negative for V in second-order approximation, giving (D).

## 5. Antipodal second-harmonic statistic for M→∞
Set F_j=σ(X_1,...,X_j), W_j=Σ_{i<j}ψ_d(X_i,X_j), j=2,...,M. These are martingale differences. Conditional variance by reproducing kernel identity
 E_z ψ_d(x,z)ψ_d(y,z)=ψ_d(x,y)/√D
 for independent uniform z. Indeed P_2 is the zonal harmonic reproducing kernel divided by D. The diagonal case gives 1. Hence
 Σ_j E[W_j²|F_{j−1}] = B + (2/√D)Σ_{i<k≤M}(M−k) ψ_d(X_i,X_k).
The second sum has variance exactly Σ_{i<k}(M−k)²≤B M², using degeneracy pairwise orthogonality. Thus normalized predictable variance divided by B converges in L² to one, variance ≤4M²/(DB)=O(1/D). Conditional Lindeberg follows by unconditional fourth-moment bound. Given X_j, ψ_d(X_i,X_j) are independent centered with variance one and fourth moment bounded uniformly in d (since √D/(d−1) bounded and E ρ^8≤C/d⁴). Expanding independent fourth powers gives E W_j⁴≤C j². Therefore Σ_j E W_j⁴/B²=O(1/M)→0; for every ε>0,
 Σ_j E[(W_j/√B)² 1{|W_j|>ε√B}|F_{j−1}]→0 in probability by expectation bound. Standard martingale CLT (e.g. Hall–Heyde 1980, Martingale Limit Theory and Its Application, conditional variance plus Lindeberg criterion) gives Σ_j W_j/√B→N(0,1). No additional growth constraints between M and d are needed here. Combining with (B) proves Gaussian iff M→∞, since any failure M→∞ has an infinite fixed-m subsequence with nondenerate non-Gaussian centered chi-square limit.

## 6. Constants
If M→∞, q∼(p/2)√(2log(2M)/d), a∼√(2log(2M)/d), so b=2qa∼2log M/(Md). D∼d²/2, B∼M²/2 and (1−p)^(2M−4)→e^(−2), yielding (C). Fixed m, q∼φ(t)/√d, a∼t/√d, b∼2tφ(t)/d, D∼d²/2 gives claimed fixed-m variance coefficient.

## Scope and prior caution
The ordinary-cap precursor regime internally duplicates prior result and must not be counted as new. This antipodal fluctuation result is distinct from ordinary geometry, including its non-Gaussian finite M endpoint and leading variance of different order. Direct WRS and internal searches found no matching antipodal result; indexed Hexagon showed no match, direct Hexagon access unavailable. Priority remains provisional. No claim about deterministic optimal packing, whether random fluctuations saturate a deterministic optimum at second-order scale, or large-deviation Question 4.3. Classical harmonic analysis and martingale CLT credited; complete normalization checks above. Typo convention: M counts pairs, so total individual cap count 2M.
