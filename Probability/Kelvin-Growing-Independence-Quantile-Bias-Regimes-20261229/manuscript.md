---
title: "Quantitative decay of central quantile bias with increasing independence"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For growing k-wise independence, we prove a uniform central order-statistic excess bias upper bound O(n^(-3/4) k^(-gamma)) for each fixed gamma<1/4, and an exact moment-preserving lower bound of order n^(-3/4)/(k+1)^2 up to k of order n^(1/8). Near complete independence is governed by a distinct parity-sensitive binomial scale, sharp up to a vanishing relative gap for k=n−1 and sharp in order for every fixed deficiency."
---

# Principal results

Let U_(j) be the j-th order statistic of n k-wise independent uniform observations. Its excess bias means E U_(j)−j/(n+1), measured relative to the exact independent-sample expectation and not to a rounded population quantile p. Let epsilon in (0,1/2), p in [epsilon,1−epsilon], and |j−np|≤C₀ for a fixed rank offset bound.

**Theorem 1 (uniform upper).** For every fixed 0<gamma<1/4 and 4≤k≤n,

$$
|E U_{(j)}-j/(n+1)|\le C_{\epsilon,C_0,\gamma} n^{-3/4}k^{-\gamma}.
$$

No exchangeability, absolute continuity of the joint law, or independence of local increments is assumed; only uniform marginals and k-wise independence. This is a quantitative improvement as k increases, but the endpoint gamma=1/4 and a matching intermediate lower bound are not claimed.

**Theorem 2 (growing-degree lower).** Uniformly for central p as above, there are positive constants c,C and, for each sufficiently large n and 1≤k≤c n^(1/8), an exchangeable k-wise independent uniform sample whose excess expectation has either sign with magnitude at least C n^(-3/4)/(k+1)^2. The joint density is bounded by two relative to the iid law. The proof uses exact moment-matching linear duality; the constants may depend on epsilon and the rank-offset bound.

**Theorem 3 (near-complete endpoint).** For every 1≤j≤n and n≥2, define B_(n,j) as the supremum of absolute excess expectation under (n−1)-wise independence. Then

$$
\frac{\binom{n-1}{j-1}2^{-n}}{n+1}
\le B_{n,j}\le(1+2/n)\frac{\binom{n-1}{j-1}2^{-n}}{n+1}.
$$

The lower is attained in both signs by explicit exchangeable laws. For odd n, both one-sided upper factors improve to 1+1/n; for even n, the excess sign (−1)^j has exact optimum equal to the lower expression. For the odd median this is asymptotic to n^(-3/2)/sqrt(2π). If k=n, the excess is identically zero.

**Theorem 4 (fixed or slowly growing deficiency).** For n≥8 and 1≤h≤n/8, all ranks j, the maximal excess B_(n,j,h) under (n−h)-wise independence satisfies

$$
\frac{\binom{n-1}{j-1}2^{-n}}{n+1}\le B_{n,j,h}\le C^h\frac{\binom{n-1}{j-1}2^{-n}}{n}.
$$

Here C is absolute. Thus every fixed h gives sharp order uniformly in j, and odd median bias has order n^(-3/2). For h=o(log n), its exponent remains −3/2+o(1); for off-center ranks and h=o(n), the excess is exponentially small. No optimal constant for h>1 is asserted.

These quantitative results build on the sharp fixed-order central quantile dichotomy from our preceding manuscript (logarithmic for k=2,3; no logarithm for fixed k≥4). The original question [1] concerns median bias under pairwise and higher fixed-order independence. Occupancy moment characterization and order-statistic distribution bounds are classical [2–5]; the polynomial approximation and halfspace-fooling methods [6,7], finite moment-problem duality and Fejér/Bernstein machinery are also established. Our contribution is quantitative integrated signed central bias and near-complete all-rank bounds using two complementary probability-polynomial regimes. Pointwise distribution bounds alone do not ensure an extremal integrated expectation. We do not claim definitive priority, particularly with some older source chapters unavailable.

# Local count lemma

Write S(a,b) for signed centered counts and C(t) for the number of observations at most t. For any fixed even q≤k, expansion of the centered indicator sum gives E|S(I)|^q≤C_q[(n|I|)^{q/2}+n|I|]: singleton factors vanish by k-wise independence, and every group of repeated indices contributes O(|I|) with at most q/2 groups. For a deterministic interval of length r, nr≥1, dyadic subdivision yields the L^q norm of the largest centered cell count at level ell at most C_q[(nr)^{1/2}2^{-ell(1/2−1/q)}+(nr)^{1/q}], by summing qth moments over cells. At depth ceil(log₂(nr)) the remaining partial cell is bounded by its count plus expectation using monotonicity. Minkowski and the geometric sum imply that the local prefix supremum has L^q norm at most C_q sqrt(nr), since (nr)^{1/q}(1+log(nr))=O(sqrt(nr)) for q≥4. Intervals clipped to length below 1/n have whole-count norm O(1).

At deterministic thresholds about p, Markov's inequality gives order-statistic tail O((n^{q/2}r^q)^(-1)) for r≥C/sqrt(n). This remains uniform for a rank shifted by O(sqrt(n)), after increasing C. Splitting a random endpoint into dyadic annuli and using the local prefix bound with Hölder gives L^(q/2) norm O(n^(1/4)) for its centered increment from p: each shell contributes norm at most C n^(1/4)2^(ell/2)·2^(-2ell)=C n^(1/4)2^(-3ell/2). Deterministic centered standardized counts have all even moments through k exactly equal to those of the independent model, giving the Hoeffding moment bound (C sqrt(r_even))^(r_even) for moment order r_even. These are the local empirical estimates used throughout.

# Uniform upper proof

# 1. Shared notation, tools, and polynomial smoothing

C(t)=Σ1_{U_i≤t}, Q_j=U_(j), X=C(p)−np, Z=X/√n, e=j−np bounded, S(a,b)=C(b)−C(a)−n(b−a). Pairwise no ties almost surely, so C(Q_j)=j. E Q_j=j/n−E S(p,Q_j)/n. Define T(z)=clip_{[0,1]}(p+(e−√n z)/n); T0=T(Z).
Use elementary local moment/sup bounds proved in the local count lemma: for fixed even q≥4 ≤k, deterministic interval length u centered count has E|S|^q≤C_q[(nu)^{q/2}+nu], dyadic prefix sup on radius r length (nr≥1) L^q≤C_q√(nr), clipped shorter handled O(1). Quantile and T0 tail P(|Q_j−p|>r), P(|T0−p|>r)≤C/(n^{q/2}r^q) for r≥C/√n. Random local increment L^{q/2} norm ≤C_q n^1/4 by dyadic annuli, valid also Q_{j+m} for |m|≤C√n (constant rank offset scale) using base annulus r0=C'/√n. Deterministic centered count X at p and at other t has even moments of all orders ≤k matching iid; using Hoeffding E|X/√n|^{r_even}≤(C√r_even)^r_even, uniformly t. For any A≥1 and clipped Z threshold T0, tail E[|S(p,T0)|1_{|Z|>A}]≤ C_q n^1/4 A^{−(q−3/2)} by annuli of |Z|, local Lq norm n^1/4 A^1/2 2^{l/2}, tail A^-q 2^-ql to exponent1−1/q. If radius extends >1 clip, bound by sqrt(nr) remains valid; |Z|≤√n. 

Positive Fejér power kernel: F_m(u)=(sin(mu/2))²/[m sin²(u/2)], normalized F_m^s to integral1 on circle, s≥2 fixed. Nonnegative even, trigonometric degree s(m−1); tail mass for |u|≥v≥1/m ≤C_s (mv)^−(2s−1) since normalization≥c_s m^{s−1}, raw ≤C_s/(m^s u^{2s}) off central. Choose m=floor(k/(4s)), k large depending s, degree d=s(m−1)≤k/4. Convolution with any even periodic bounded function gives even trig polynomial, hence ordinary polynomial in cosθ. If polynomial P degree d has |P(x)|≤M on [-R,R], outside |P(x)|≤M(2e|x|/R)^d (equally-spaced Lagrange interpolation argument as follows from the elementary equally-spaced interpolation bound). For centered standardized count Z, R=D√k large absolute D, r_even=largest even ≤k≥2d:
 E[(2e|Z|/R)^{2d}1_{|Z|>R}]≤(2e)^{2d} (C/D)^r_even≤e^-ck.
This also holds shifted normalized count x=(C(t)−j+.5)/(D√(nk)) when |nt−j+.5|≤D√(nk)/4, on |x|>1: |C(t)−nt|>3R_count/4 and |x|≤(4/3)|C(t)−nt|/R_count, absorb constants D. All probabilities and moments exact, no normal approximation in upper.

# 2. Low k≤√n: smooth entire random local count

For realization ω define f_ω(z)=S(p,T(z)). Let R=D√k, and for z=R cosθ in [-R,R], define
 P_ω(z)=∫_{−π}^π K_m(u) f_ω(R cos(θ−u)) du.
Even trig convolution gives polynomial P_ω of degree d≤k/4, extended polynomial globally. Each coefficient is deterministic plus sum_i bounded measurable functions of U_i, because f_ω(z)=Σ_i[1_{U_i≤T(z)}−1_{U_i≤p}−(T(z)−p)], and coefficient extraction is linear integral of this bounded sum (fixed finite n). Therefore expectation E P_ω(Z) exactly matches iid: expand powers of Z=Σ_i (1_{U_i≤p}−p)/√n, each monomial times a coefficient involving at most one additional label, total ≤d+1≤k. Repeated indices harmless, no independence between P coefficients and Z assumed.

Let M_ω=sup_{|z|≤R}|f_ω(z)|. Local radius ≤(R+|e|/√n)/√n clipped to [0,1], prefix Lq bounds imply ||M||_q≤C_q n^1/4 R^1/2≤C n^1/4 k^1/4 (valid even when radius>1, RHS then ≥√n). Thus |P_ω(z)|≤M_ω on compact.
Choose any γ<1/4. Let 2γ<b<1/2, a in (0,1/2) small, A=k^a, w=k^-b. For large k A<R/2. Choose fixed even q≥8 very large such that b(1/2−1/q)−a/q>γ, a(q−1)>γ+1/4, a(q−3/2)>γ. Later enlarge q for first-order replacement. Choose kernel power s large with (1/2−b)(2s−1)>γ+1/4. For k≥q and further constants all constructions valid; smaller absorbed.
On |Z|≤A and |u|≤w/R, since cos 1-Lipschitz, |R cos(θ−u)−Z|≤w. T arguments differ by ≤w/√n and both inside radius O(A/√n) about p. Difference f_ω(new)−f_ω(Z) equals centered increment over this interval. Partition radius O(A/√n) into O(A/w) cells of size w/√n (nr=w√n≥1 for k≤n,b<1/2); each interval length≤one cell crosses at most 2 full cells + boundaries, so bounded by constant times max local prefix sup. Lq max ≤C (A/w)^{1/q}√(n w/√n)=C n^1/4 A^{1/q}w^{1/2−1/q}≤C n^1/4 k^-γ. This controls integrated good shift difference independent of Z,u.
For |Z|≤A and kernel |u|>w/R, difference bounded 2M; E contribution ≤C n^1/4 k^1/4 (m w/R)^−(2s−1)≤C n^1/4 k^-γ with chosen s (m~k). 
For A<|Z|≤R, both f(Z),P(Z) bounded M. Hölder q plus P(|Z|>A)≤C_q A^-q yields O(n^1/4 k^1/4 A^{-(q−1)})≤n^1/4 k^-γ. For |Z|>R, f(Z) tail from §1 O(n^1/4 R^{-(q−3/2)}); extrapolated |P(Z)|≤M(2e|Z|/R)^d, Cauchy and §1 moment tail gives ||M||_2 exp(-ck)≤C n^1/4 k^1/4 exp(-ck). Thus total
 E|f_ω(Z)−P_ω(Z)|≤ C n^1/4 k^-γ.
Both law and iid same estimates; expectations of P match, so E S(p,T0) differs ≤C n^1/4 k^-γ.

First-order rank replacement: for any η>0, enlarge fixed even q to get E|S(p,Q_j)−S(p,T0)|=O(n^{1/8+η}). Specifically: choose r=n^-1/2+α,w0=n^-3/4+δ with small α,δ>0, δ>α/2 and δ/2<η. On good |Q_j−p|,|T0−p|≤r, |Q_j−T0|≤w0; latter fails within first two iff local count sup>nw0 since no clip and Q_j−T0=−S(p,Q_j)/n. Bad probability O(n^-qα+n^{q(α/2−δ)}). By random increment L^{q/2} bound, bad expected error≤C n^1/4 n^{−(q−2) min(α,δ−α/2)}≤C n^{1/8+η} for q large. Good max cell prefix Lq ≤C(r/w0+1)^{1/q} sqrt(nw0)=O(n^{1/8+δ/2+(1/4+α−δ)/q})≤C n^{1/8+η}. This proves replacement. Choose η≤1/8−γ/2 strictly positive, then for k≤√n n^{1/8+η}≤n^1/4 k^-γ. Thus expected count excess bound followed by identity and divide n proves desired low-k upper.

# 3. High k≥√n: polynomial rank smoothing (remove first-order remainder)

Fix γ<1/4, choose ν in (0,1/2) sufficiently small with ν/2<1/4−γ. Choose kernel power s≥2 large with ν(2s−1)>6. Set R_count=D√(nk), center c=j−1/2, a0=k^(−1+ν), and define polynomial P(x) on [-1,1] by angular convolution of step 1_{cosθ<0} with K_m (same degree d≤k/4). For each deterministic t define normalized count x_t=(C(t)−c)/R_count; E P(x_t) exactly matches iid by degree≤k. On |x_t|≤1 write x_t=cosθ, θ in [0,π]. For |u|≤a0<π/2, cos(θ−u)<0 iff θ>π/2+u, equivalently x_t<−sin u (angles in (−π/2,3π/2), endpoints measure-zero). Thus restricted convolution equals probability C(t)<c−R_count sin U for U from symmetric K_m conditioned |U|≤a0. This is a survival probability averaged over random rank j+M, where M=floor(1/2−R_count sin U) (integer threshold equality occurs only at finitely many u, probability0); because U continuous symmetric, M(−U)=−M(U) a.s., E M=0 exactly. Bound |M|≤H:=ceil(R_count a0+1), with H≈D√(n/k) k^ν, hence H≥k^ν, H≤C√n uniformly, and all j+M valid central ranks for large n. U independent of observations. The discrepancy between full P(x) and restricted kernel probability on compact ≤2 tail mass ≤C (m a0)^−(2s−1)≤C k^-6 (normalization of restriction contributes same bound).
Let J_t={t in [0,1]: |nt−c|≤R_count/4}. For t in this interval, |x_t|>1 has high-moment probability exp(-ck), and E[|P(x_t)|1_{|x_t|>1}]≤exp(−ck) from §1 using D large, sup compact≤1 and polynomial tail bound. Thus expected rank-smoothed survival under either law differs from E P(x_t) by at most C(k^-6+exp(-ck)). Since polynomial expectation matches exactly, same bound for difference of smoothed survival expectations. For t outside J_t, every shifted rank j+M differs from nt by ≥R_count/8 once k large (H/R_count→0, c offset .5). Thus count tails for survival versus deterministic 1_{nt<c} ≤exp(-ck) by r_even moment with D large, for both laws and each rank mixture. (If J_t whole interval no exterior.) Integrating t yields difference of expected rank-smoothed order statistics ≤C(k^-6+exp(-ck))≤C n^-3 for k≥√n (large n). Explicitly, SMOOTH=E_{U,sample} Q_{j+M}; identity ∫ survival dt valid even for conditional mixture. This comparison does not condition data on rank shift; M chosen independently.

# 4. Compare original rank vs symmetric smoothing by local spacings

For any fixed |m_shift|≤H, almost surely
 Q_{j+m_shift}−Q_j=m_shift/n−S(Q_j,Q_{j+m_shift})/n
because no ties. We bound E|S(Q_j,Q_{j+m_shift})| uniformly by C n^1/4 k^-γ.
Set A=k^a with fixed 0<a<1/2 (tiny), r=A/√n. Since H/(nr)=O(k^{-1/2+ν-a})→0 and p central, qth moment tails give P(either rank outside [p−r,p+r])≤C_q A^-q. Partition this interval into contiguous cells length 2H/n (boundary residual). Number cells O(nr/H+1)≤C A k^{1/2} (sharper −ν unnecessary). Every full cell has expected count 2H; q-th increment moment gives P(count≤H)≤C_q H^-q/2 since H≥1. Union over all full cells ≤C_q k^{a+1/2−ν q/2}, using H≥k^ν. On good event both ranks inside radius and all full cells count>H; spacing length cannot exceed 4H/n (an interval longer than two full cell widths within partition contains a full cell, whose count>H contradicts rank difference≤H; deterministic cell boundaries have no sample ties a.s.). Therefore increment S over spacing touches at most constant number cells, partial differences bounded by twice local prefix sup in each. Max Lq norm over cells ≤C_q (A k^{1/2})^{1/q}√H ≤C n^1/4 k^-1/4+ν/2+(a+1/2)/q (H≈√(n/k)k^ν, boundary short handled). Choose fixed even q large so exponent≤−γ.
On bad event, L^{q/2} norm of S(Q_j,Q_{j+m_shift}) ≤||S(p,Q_j)||+||S(p,Q_{j+m_shift})||≤C n^1/4 uniformly shifted rank offset≤C√n by §1. Hölder gain Pbad^{1−2/q}, with Pbad≤C(k^-aq+k^{a+1/2−νq/2}); large q ensures ≤C k^-γ after exponent. Thus bad expectation also ≤C n^1/4 k^-γ. This proves spacing bound, uniformly even for m_shift<0 via signed S, m0 trivial.
Averaging over independent symmetric M, mean rank shift zero exact, so
 |E Q_j−E_{M,sample} Q_{j+M}|≤ C n^-3/4 k^-γ.
Same iid; combining §3 polynomial expectation comparison O(n^-3) proves target for k≥√n. Small k and n finite absorbed in constant. Together low-k proof yields γ<1/4 all k≥4 uniformly central.


# Growing-degree lower proof

# 1. A continuous degree-k approximation obstruction

Fix interval I=[1/4,3/4], h(z)=clip(z,−1/2,1/2), so h(z)=1/2+(z−1/2−|z−1/2|)/2 on I. For any degree≤k polynomial P,
 ∫_I |h−P| dz ≥ c/(k+1)^2.
Proof via affine x=4(z−1/2) mapping I→[-1,1], reducing (constant factor) to |x|. Let m smallest EVEN integer strictly greater than max(k,1), m in {k+1,k+2,k+3}. Define g(x)=sin((m+1) arccos x), bounded |g|≤1. For every degree≤k polynomial P0, ∫_{−1}^1 P0(x)g(x) dx=0 by x=cosθ: g(cosθ)sinθ=[cos mθ−cos(m+2)θ]/2, while P0(cosθ) linear combo cos(jθ), j≤k, orthogonal frequencies on [0,π]. For even m≥2, direct trig integration of |cosθ| gives
 I_m=∫_0^π |cosθ| cos(mθ)dθ=2(−1)^{m/2−1}/(m²−1).
Thus |∫ |x|g(x) dx|=1/(m²−1)+1/((m+2)²−1)≥c/(k+1)^2. Dual bound follows from |g|≤1. For k=1 included.

# 2. Transfer continuous approximation to fine uniform grid (elementary L1 Markov)

On any fixed compact interval I, degree≤k polynomial P obeys
 ||P||∞ + ∫_I |P'| ≤ C_I(k+1)^2 ∫_I|P|.
Proof self-contained using standard sup-norm Markov inequality for polynomials, and elementary trigonometric convolution (classical Bernstein L1). Rescale I to [-1,1]. Markov ||P'||∞≤k²||P||∞ ensures on one-sided interval of length ≥c/(k+1)^2 from a point of max, |P|≥||P||∞/2, giving sup bound. For derivative integral put T(θ)=P(cosθ), a trig polynomial degree≤k. ∫_{−1}^1 |P'|=∫_0^π |T'|. Trig Bernstein L1 ||T'||_{L1(−π,π)}≤C(k+1)||T||_{L1(−π,π)}: to see without external inequality, use Fejér kernels F_m with Fourier coefficients (1−|j|/m)_+, and V=2F_{2(k+1)}−F_{k+1}; V coefficients equal1 for |j|≤k, so T=T*V (normalized torus convolution) and Young gives ||T'||_1≤||T||_1||V'||_1/(2π). Formula F_m=(sin(mθ/2))²/(m sin²(θ/2)). For |θ|≤1/m, Fourier derivative sum O(m²), integrated O(m). For 1/m<|θ|≤π, differentiate formula to get |F'_m|≤C(θ^-2+(m |θ|³)^-1), integral O(m). Thus ||V'||_1≤C(k+1). On θ in [1/(k+1),π−1/(k+1)], sinθ≥c/(k+1), so ∫|T|≤C(k+1)∫|T|sinθ. Endpoint intervals total length≤2/(k+1), sup bound above gives same estimate. Hence ||T'||_1≤C(k+1)^2∫_{−1}^1|P|. For k=0 trivial. This establishes displayed L1 Markov bound with absolute constants after rescale.

Let G be grid of spacing Δ inside I with arbitrary offset. For f=|h−P|, standard partition into cells gives
 |Δ Σ_{z in G}f(z)−∫_I f|≤ C Δ (Var_I f+||f||∞)
 ≤ C Δ (k+1)^2 [1+∫_I f],
using bounded Lipschitz h and previous Markov inequality, ||P||_1≤||h||_1+||f||_1. Grid endpoints may not coincide I boundaries; boundary pieces length≤Δ account sup. Write E=∫|h−P|≥ c/(k+1)^2. If Δ(k+1)^4≤c' sufficiently small, then grid weighted sum ≥ E/2−C Δ(k+1)^2≥c''/(k+1)^2. Thus for Δ=n^-1/2, k≤c0 n^1/8 small absolute c0, uniform grid approximation error lower. This improves initial cruder condition n^1/12.

# 3. Local binomial mass lower uniformly central

Use same three-bin model from fixed-k theorem with c=1: μ=sqrt n, M~Bin(n,μ/n), T={μ/2≤M≤2μ}, θ=(p−μ/(2n))/(1−μ/n), X=L−(n−M)θ. On T, N=n−m≈n, θ in [ε/2,1−ε/2] uniformly. Conditional Z=X/sqrt n grid spacing Δ=n^-1/2. Every gridpoint in I=[1/4,3/4] has conditional mass ≥c_ε Δ. Elementary proof: conditional binomial variance≤N/4, Chebyshev gives ≥3/4 mass within distance sqrt N from mean, some probability ≥c/√N there, and a mode (floor((N+1)θ), within1 of mean) has at least this mass. Adjacent probability ratio b_{l+1}/b_l=((N−l)/(l+1)) θ/(1−θ) differs from1 by O_ε(N^-1/2) uniformly for |l−Nθ|≤2sqrt N; all gridpoints in I and intermediate mode path within such range for n large. Product of O(√N) ratios/inverses bounded below c_ε. Thus local bound without quantitative CLT.

Consequently conditional weighted L1 approximation distance
 inf_{deg P≤k} E[1_{Z in I}|h(Z)−P(Z)| |M=m] ≥c_ε/(k+1)^2
uniform typical m,p,k≤c0 n^1/8, combining grid estimate and mass lower.

# 4. Exact moment preserving dual and bias

By finite-dimensional L1 distance duality (finite vector space over support grid G with positive weights; Hahn–Banach or LP duality), there exists g_m supported Z in I with |g_m|≤1, annihilating each polynomial of degree≤k under conditional weighted expectation, and E[g_m h(Z)|m] equal to above infimum. For completeness: let V=restrictions of degree≤k polynomials, quotient ell1(w)/V and norming functional of h+V, lift to norm≤1 functional annihilating V; dual weighted ell∞ represented by g. Extend zero outside I. For atypical m choose g_m=0. Thus E[X^l g_m|m]=0 for l≤k exactly, and b_m=E[g_m h(Z)|m]≥c_ε/(k+1)^2 typical, bounded1.
Tilt multinomial count law by 1+sign(M−μ)g_M(X) (or minus), exactly as central conditional-count calculation given below. Conditional moments of (M,X) through degree k preserved; affine count transformation and joint falling factorial moments yield exact k-wise independent uniforms after random label assignment and independent uniform within bins. No Gram conditioning bound required, no approximation in moment constraints. The conditional mean expansion from fixed-k proof, uniform p in [ε,1−ε] and |j−np|≤C0 because denominators np,n(1−p)≥εn and all moments/remainders uniformly bounded, is
 E[Q−p |M,X]=−X/n+(M−μ)/n[θ−1/2+h(X/√n)]+R, E|R|≤C_ε/n.
To justify the conditional expansion uniformly, set a=p−μ/(2n), b=p+μ/(2n), write L=na−θδ+X, R=n(1−b)−(1−θ)δ−X with δ=m−μ, and let z=j−L. When 1≤z≤m the exact conditional mean is a+(μ/n)z/(m+1). Subtracting the displayed approximation costs at most C/n times [1+(|δ|+1)^2/μ] on the typical event, using |X|≤μ/2+|δ|+|e| and the interior rank constraints to bound the clipping error. On z≤0 the mean is aj/(L+1); since L≥j and p≥epsilon, expansion of the denominator about np has error bounded by C/n+C(|X|+|δ|+1)(μ+|X|+|δ|+1)/n², and the clipping error is O((δ²+1)/(nμ)). The right tail z>m uses 1−(1−b)(n+1−j)/(R+1) and the reflected calculation about n(1−p). Expectations of these bounds are O(1/n) by EX²=O(n) and Eδ²≤μ. The atypical count event has exponentially small probability with bounded variables, so it is negligible uniformly. 

By orthogonality to X and1, tilt change from iid mean j/(n+1) equals ±n^-1 E[|M−μ| b_M]+O_ε(1/n). E|M−μ| ≥c n^1/4 by binomial CLT (or fourth moment + Paley-Zygmund), atypical tail negligible by Chernoff. Hence positive change ≥c_ε n^-3/4/(k+1)^2−C_ε n^-1. Restrict k≤c_ε n^1/8 with small enough constant (and n large) to absorb latter into half leading term: n^-3/4/(k+1)^2≥c_ε^-2 n^-1/constant. For all k=o(n^1/8) absorption automatic. Negative tilt symmetric sign change. This proves uniform theorem.


# Exact near-complete endpoint proof

# Proof: single-dimensional residual moment freedom

At fixed threshold t in [0,1], count S_n(t)=Σ 1_{U_i≤t}. (n−1)-wise independence gives exact factorial moments E(S)_r=(n)_r t^r for r=0,...,n−1 (sum products of distinct indicators). Thus if q_s=P(S=s) and b_s=binom(n,s)t^s(1−t)^{n−s}, signed difference δ_s=q_s−b_s annihilates every polynomial in s of degree≤n−1. Evaluation of such polynomials on n+1 distinct integers has rank n (Vandermonde), so nullspace dimension1. The vector (−1)^s binom(n,s) lies in nullspace by nth finite difference. Hence
 δ_s=d(t)(−1)^s binom(n,s)
for some scalar d(t). Nonnegativity q_s≥0 implies d≥−t^s(1−t)^{n−s} for even s and d≤t^s(1−t)^{n−s} for odd s. If 0<t≤1/2 those latter products decrease in s; choosing s=n or n−1 with appropriate parity bounds |d|≤t^{n−1}(1−t); similarly t≥1/2 gives |d|≤(1−t)^{n−1}t. Endpoints deterministic, bound0.
Because P(U_(j)>t)=P(S<j), difference of tail from iid equals
 d(t) Σ_{s=0}^{j−1}(−1)^s binom(n,s)=d(t)(−1)^{j−1} binom(n−1,j−1)
by partial binomial alternating sum. Integrating 0..1 gives expectation difference. Bound its abs by binom(n−1,j−1)*2∫_0^{1/2} t^{n−1}(1−t) dt =binom(n−1,j−1) 2^{-n}(n+2)/(n(n+1)), upper as claimed. This proof does not assume exchangeability; all counts exact under n−1-wise.

# Explicit lower

Take base iid U[0,1]^n joint law, η(u)=1 for u≤1/2 and −1 otherwise, and tilt density
 D(u)=1+ε ∏_{i=1}^n η(u_i), ε=±1.
D≥0, integral1. All marginals on at most n−1 coordinates are iid uniform because integrating any omitted coordinate makes product term vanish (η mean zero). Exchangeable. For a threshold t, A(t)=∫_0^t η(u)du=min(t,1−t), integral over t..1 is −A. Thus probability correction for each particular pattern of s below threshold is ε A^s(−A)^{n−s}. Count correction δ_s=ε(−1)^n A(t)^n (−1)^s binom(n,s), so d(t)=ε(−1)^n A(t)^n with constant sign all t. Tail integration gives actual expectation difference ±binom(n−1,j−1)*2∫_0^{1/2} t^n dt =±binom(n−1,j−1)2^{-n}/(n+1). Sandwich exact. Median asymptotic by central binomial Stirling.



# Sign-sensitive refinement

For odd n, one-sided sign bound improves both directions to factor 1+1/n instead of 1+2/n. Indeed d(t)>0 is bounded by t^n on t≤1/2 (negative parity s=n odd) and (1−t)^{n−1}t on t≥1/2 (negative parity s=1 odd). For d(t)<0 the two bounds interchange. Integrating positive and negative separately, each magnitude ≤∫_0^{1/2}[t^n+t^{n−1}(1−t)]dt=2^-n/n; compare lower 2^-n/(n+1). For even n, d negative is bounded magnitude by min(t,1−t)^n everywhere (negative d affects even s, both endpoints n and0 even), and explicit tilt achieves negative d, so the one-sided excess direction (−1)^j is EXACTLY maximized at the lower formula for every rank. Positive d same broad factor1+2/n upper. No claim exact other side. This refinement follows from same nonnegativity and does not require d sign uniform to bound expectation (ignore contributions of opposite sign).

# Uniform near-full-independence bound for any fixed deficiency

For a fixed threshold t let S count observations ≤t. Write b_s=binom(n,s)t^s(1−t)^(n−s) and delta_s=P(S=s)−b_s. With k=n−h the signed residual annihilates degree≤n−h polynomials. By the finite-difference identity and dimension count, it has the exact representation delta_s=(−1)^s binom(n,s) P_t(s), where P_t is a real polynomial of degree at most h−1. Indeed every such polynomial yields the required annihilation and this parametrization is injective of dimension h. Nonnegativity gives (−1)^s P_t(s)≥−t^s(1−t)^(n−s). Reflecting t and s treats the other half, so suppose 0<t≤1/2.

Choose L largest positive odd integer ≤n/(4h). Then L≥n/(12h) since h≤n/8. The h+1 nodes s_i=n−(h−i)L, i=0,...,h, all lie in [3n/4,n]. Let Bmax=t^(s_0)(1−t)^(n−s_0), the largest of the positive bounds at these nodes. The degree≤h−1 condition implies the hth finite difference is zero. Because L is odd, Y_i=(−1)^(s_i)P_t(s_i) satisfies Σ_i binom(h,i)Y_i=0, with every Y_i≥−Bmax. Isolating any node gives Y_i≤(2^h/binom(h,i)−1)Bmax≤2^h Bmax. Thus |P_t(s_i)|≤2^h Bmax.

Let d=h−1 and interpolate P_t(nx) using the first h normalized nodes x_i=s_i/n (for h=1 constant). The Lagrange numerator coefficient absolute sum is at most 2^d since the nodes lie in [0,1]; denominators are (L/n)^d i!(d−i)!. The sum over i of the coefficient norms is at most (4n/L)^d/d!≤C^h, since n/L≤12h and d≥h/2 for h≥2. Hence the sum of absolute monomial coefficients of P_t(nx) is at most C^h Bmax.

The normalized power (s/n)^a is a convex combination of normalized falling factorials (s)_r/(n)_r, r≤a: coefficients are the Stirling second-kind coefficients times (n)_r/n^a, nonnegative and summing to one at s=n. Therefore the normalized falling factorial coefficients of P_t have absolute sum at most C^h Bmax. The alternating binomial partial sum satisfies

$$
\sum_{s<j}(-1)^s\binom{n}{s}\frac{(s)_r}{(n)_r}
=(-1)^{j-1}\binom{n-r-1}{j-r-1},
$$

with value zero when j−1<r. In magnitude the ratio to binom(n−1,j−1) is (j−1)_r/(n−1)_r≤1. Thus the rank survival excess at t has magnitude at most C^h Bmax binom(n−1,j−1).

Since s_0≥3n/4, the logarithmic derivative of Bmax(t) on 0<t≤1/2 is s_0/t−(n−s_0)/(1−t)≥4s_0−2n≥n. Therefore Bmax(t)≤2^-n exp(−n(1/2−t)), and its integral over the half interval is at most 2^-n/n. Reflecting the other half yields the stated uniform all-rank upper. The explicit (n−1)-wise parity density from the endpoint proof is allowed for every h≥1 and attains the lower. The median and off-center consequences follow directly from Stirling and binomial large deviations. The bound for h large is not necessarily informative, and no exact constant h>1 is asserted.

# Verification and references

Independent reviewers reconstructed both upper-bound mechanisms, the polynomial degree budget, off-interval tail and symmetric rank rounding, local random-spacing estimate, and all parameter constraints for every fixed gamma below one quarter. Independent exact checks included 1,176,000 rank-rounding comparisons, parity moment budgets, and 77 exact Fejér support checks. Separate two cold audits established the growing-degree polynomial approximation and finite duality lower, and the exact endpoint parity/nullspace bound. Exact tests supplement the complete analytic arguments. Two independent cold audits also verified the all-rank fixed-deficiency theorem via both shifted-node interpolation and the shorter alternating-grid proof given here. The included exact verifier recomputes 1,274 parity construction order-statistic means, 370 feasible alternating interpolation grids, and 82,940 normalized rank-tail identities. No optimal intermediate rate, exact gamma=1/4, or external acceptance claim.

[1] Philip Weiss, How biased can the median of pairwise independent uniform variables be?, MathOverflow 519948 (December 2026). https://mathoverflow.net/questions/519948/how-biased-can-the-median-of-pairwise-independent-uniform-variables-be.

[2] J. H. B. Kemperman, Bounding Moments of an Order Statistic When Each k-Tuple is Independent, in Distributions with Given Marginals and Moment Problems (1997), 291–304. DOI 10.1007/978-94-011-5532-8_34.

[3] N. Papadatos, Distribution and expectation bounds on order statistics from possibly dependent variates, Statistics & Probability Letters 54 (2001), 21–31. DOI 10.1016/S0167-7152(01)00014-1.

[4] A. Okolewski, An extension of Kemperman's characterization on k-independence and its application, Journal of Mathematical Analysis and Applications 466 (2018), 880–895. DOI 10.1016/j.jmaa.2018.06.026.

[5] A. Okolewski and B. Blazejczyk-Okolewska, Tight Bounds for Joint Distribution Functions of Order Statistics Under k-Independence, Entropy 27 (2025), 1250. DOI 10.3390/e27121250.

[6] I. Diakonikolas, P. Gopalan, R. Jaiswal, R. Servedio and E. Viola, Bounded Independence Fools Halfspaces, arXiv:0902.3757 (2009). https://arxiv.org/abs/0902.3757.

[7] P. Gopalan, R. O'Donnell, Y. Wu and D. Zuckerman, Fooling functions of halfspaces under product distributions, arXiv:1001.1593 (2010). https://arxiv.org/abs/1001.1593.


[8] I. Benjamini, O. Gurel-Gurevich and R. Peled, On the effect of k-wise independence on Boolean functions, arXiv:1201.3261, Theorem 10 (XOR parity fixed-threshold majority construction). https://arxiv.org/abs/1201.3261. The integrated order-statistic result is distinct.
