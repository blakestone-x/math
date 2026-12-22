# Exact finite p→0 endpoint for every double-star, arbitrary graphons (candidate)
Dec22. **Theorem:** Let T be any double-star with a,b≥1 pendant leaves at its two adjacent centers, m=a+b+1. For every graphon W let N count missing required edges on iid uniform source labels, independent conditional edge marks. Then
 P(N=1) = lim_{p↓0} [t(T,p+(1−p)W)−t(T,W)]/p ≤ ((m−1)/m)^(m−1),
 with equality iff d_W=(m−1)/m a.e. This covers all sizes, all imbalance, all graphons, at the normalized endpoint only. Combined with prior local uniformity it eliminates the p0 strictness barrier for this entire source family. It does NOT yet prove exact gain for arbitrary p and every finite double-star, although earlier 1641 solved all sufficiently large ones for every p. Primary ZWW arXiv:2612.25514v1 Conj6.1; targeted Dec22 literature search found semi-inducibility of alternating double-stars (Basit et al.) and individual colored patterns, not this sum over unique marked edge. Novelty pending audit/prior review. No GitHub writes.

## 1. Energy formula and scalar pair criterion
Write n=a+b, ρ=n/(n+1), d=d_W, U=1−W, c_m=ρ^n. For x,y degrees and D_{a,b}(x,y)=(x^a−y^a)(x^b−y^b)≥0, center integration and symmetry give
 t(T,W)=E d^{n+1}−(1/2)∫ W D_{a,b}(d_x,d_y).
Differentiate p↘0 under W_p=W+pU, d_p=d+p(1−d):
 η=P(N=1)=E (n+1)(1−d)d^n−(1/2)∫ U D_{a,b}−(1/2)∫ W D'_{a,b}.
Define scalar deficit A(x)=ρ^n−(n+1)(1−x)x^n≥0. On d_x>0 integrate A(d_x)/d_x against W row; zero rows contribute directly A(0). Thus
 c_m−η = c_m |{d=0}|+(1/2)∫ U D_{a,b}+(ρ^{n−1}/2)∫_{d_x,d_y>0} W H(t,s),
 t=d_x/ρ,s=d_y/ρ ∈(0,t_max], t_max=1/ρ, and by explicit derivative,
 H=1/t+1/s+(ρ−1/t)t^n+(ρ−1/s)s^n
   +(nρ−a/t−b/s)t^a s^b+(nρ−b/t−a/s)t^b s^a.
We prove H≥0 for every t,s in the stated domain, strictly unless t=s=1. This directly proves endpoint and equality, handling zero degrees separately. If t=s, H=2[1−(n+1)t^n+n t^(n+1)]/t≥0 with equality only at1, by scalar optimality. Assume t>s and by symmetry a≥b; put d0=a−b∈[0,n−2].

## 2. Hyperbolic reduction and balanced pair
Put r=√(ts), z=√(t/s)>1, x=log z, C=cosh x,S=sinh x, C_j=cosh(jx), S_j=sinh(jx).
Multiplying H by r/r^n gives exactly
 H r/r^n = 2[C r^(−n)+ρr(C_n+n C_{d0})−C_{n−1}−a C_{d0−1}−b C_{d0+1}]
 = 2[C r^(−n)+ρr C_n−C_{n−1}+d0 S S_{d0}−n(C−ρr) C_{d0}].
For balance d0=0 (allowed analytically even n odd), minimize the first expression over all r>0. The minimum is nonnegative iff
 [(n+1) C]^(1/(n+1)) [C_n+n]^(n/(n+1)) ≥ C_{n−1}+n C.
This inequality is strict x>0. Proof by logarithmic derivative: set A=C_n,B=S_n,L=A+n,K=C_{n−1}+nC=LC−BS. Let G=(log((n+1)C)+n log L)/(n+1)−log K. G(0)=0. After multiplying G' by positive (n+1) L C K, expand using C_{n−1}=AC−BS and S_{n−1}=BC−AS. Numerator simplifies exactly to
 (A+n)B+n²(n−1)(A−1) C S,
 strictly positive x>0. Thus balanced H>0 for all distinct positive t,s, even before degree-cap restriction.

For arbitrary d0, its only variable part is
 g(d)=d S sinh(dx)−n(C−ρr) cosh(dx).
Write c=n x(C−ρr)/S. Derivative g'(d)=S sinh(dx)[1−c+dx coth(dx)]≥0 whenever c≤2, since u coth u≥1. Hence in this regime H≥H_balanced>0.

For fixed r, c=n[x coth x−ρr x/sinh x] is nondecreasing in x>0 (x coth x increasing, x/sinh x decreasing). Maximum permissible t=rz is t_max, at which x=log(t_max/r), and ρr=e^{-x}, so C−ρr=S. Consequently
 c≤n log(t_max/r).
In particular c>2 forces R=r^n<E/e² where E=t_max^n=(1+1/n)^n≤e. If both t,s≥1 then r≥1 and c≤n log(t_max)<1, already solved.

## 3. Exact alternative decomposition and cross-term domination
Let A=t^a s^b,B=t^b s^a, D=(t^a−s^a)(t^b−s^b), J(v)=1/v−1+log v≥0,
 φ(w)=1−w+w log w≥0, C_v=(1−1/v)(v^n−1)≥0.
Direct expansion of H gives
 H=φ(A)+φ(B)−J(t)(aA+bB)−J(s)(bA+aB)−D/(n+1)+C_t+C_s.
This is exact: the logarithms of A,B cancel and the remaining coefficients match §1.

For any t≥1 with t≤1+1/n, t−1=u≤1/n, J(t)≤u²/(2t) (differentiate both sides). Since s≤t_max and in mixed case s≤1, aA+bB≤n t^n. Then
 J(t)(aA+bB)/C_t≤nu/[2(1−t^{-n})]≤(1+nu)/2≤1
 by Bernoulli t^n≥1+nu. At t=1 both zero.

For any v≤1 and partner w≤t_max, its cross term is at most (5/6) C_v. To see, suppose v=s, since swapping a,b handles other case. Let y=−n log s≥0 and α=a/n, β=b/n. Since
 J(s)/(1/s−1)=1−(y/n)/(exp(y/n)−1)≤y/(2n)
 (equivalent to hyperbolic coth inequality),
 and w^a≤e^α,w^b≤e^β, the cross-to-C_s ratio is at most
 y/[2(1−e^{−y})] [β e^{α−βy}+α e^{β−αy}].
This is ≤5/6 uniformly. Proof: put h=1+y. The bracket is e[α e^{−hα}+β e^{−hβ}]. For h≤4,
 α e^{−hα}+β e^{−hβ}≤e^{-h/2}, since writing α=1/2+w gives expression e^-h/2[cosh(hw)−2w sinh(hw)]≤e^-h/2 from tanh(hw/2)≤hw/2≤2w (symmetry w≥0). Thus the ratio≤√e·y/(4 sinh(y/2))≤√e/2<5/6. For h≥4, one of α,β is ≥1/2, and its x e^{-hx}≤(1/2)e^{-h/2}; other ≤1/(eh). Hence twice the ratio ≤y/[h(1-e^-y)] + (e/2)y e^{-h/2}/(1-e^-y) ≤1+3/[2e(1-e^-3)]<5/3. First bound uses e^y≥1+y; second term decreasing h≥4. Therefore ratio≤5/6 as claimed. At s=1 cross term and C_s both vanish.

If both t,s≤1, apply this bound twice, so H≥φ(A)+φ(B)−D/(n+1). Since min(A,B)≤R=√(AB)=r^n≤1, φ(A)+φ(B)≥φ(R)≥(1−R)^2/2 by strong convexity φ''≥1 on [0,1]. Also D≤(t^{n/2}−s^{n/2})²≤(1−R)^2 (use t^n≤1 and fixed product R²). Since n+1≥3, H>0 if R<1. Covers all same-side-below pairs.

## 4. Remaining mixed pair with c>2
Now t>1>s, and R=r^n<E/e². The t cross is absorbed by C_t, s cross by (5/6)C_s, hence
 H≥φ(R)+C_s/6−D/(n+1).
As T=t^n≤E, s^n=R²/T and T≥1, the cross D≤(√T−R/√T)^2≤(E−R)^2/E by fixed-product monotonicity. Also C_s≥(R^{-2/n}−1)(1−R²), since s^n≤R². The function
 φ(R)−(E−R)^2/[E(n+1)] has derivative log R+2(E−R)/[E(n+1)]<0 for R≤E/e²≤1/e and n≥2. The C_s lower function also decreasing in R. Thus it suffices to bound at R0=E/e².

For n≥7, φ(R0)≥φ(1/e)=1−2/e>1−2/2.7>0.259, while (E−R0)^2/[E(n+1)]≤e(1−e^-2)^2/8 <2.72(32/37)^2/8<0.255, using 2.7<e<2.72 and e²<7.4. Strict even without C_s.
For n=2 only a=b=1, balanced done. For n=3,4, R0<1/3 (2.71<e, E≤(5/4)^4) and φ(R0)>φ(1/3)>.3 since log3<1.1. For n3 C_s/6>(3^(2/3)−1)(8/9)/6>4/27, and D/(n+1)≤(64/27)(32/37)^2/4<.444; sum>.448. For n4 C_s/6>(√3−1)(8/9)/6>.1, D/(n+1)<2.45(32/37)^2/5<.367. For n5,6, R0<.35, φ(R0)>.2825 since log(20/7)<1.05. For n5 C_s/6>(.35^-0.4−1)(1−.35²)/6>.073, and D/(n+1)<2.5(32/37)^2/6<.312. For n6 D/(n+1)<2.53(32/37)^2/7<.271, already dominated by φ. Each numerical inequality follows directly by rational power comparisons and elementary e/log bounds (all with slack). Therefore H>0 in every remaining mixed case.

## 5. Endpoint conclusion and scope
Integrate strict H criterion in energy identity. If positive-degree rows of any degree other than ρ have positive measure, their W row mass is positive and the H integral is strictly positive (other endpoint positive degree a.e. on W support). Zero-degree positive-measure rows give direct strict scalar deficit. Thus η<c_m unless ρ-regular, where leaf integration gives η=c_m. This is a complete finite normalized p0 endpoint theorem for all double-stars, not a claim of all finite p>0 exact value. Prior all-large double-star result remains unchanged; finite middle-p range beyond previous special hosts still unresolved. Independent cold audit requested.
## 6. Dense support-line extension (added Dec22)
For λ∈[n,n+1]=[m−1,m], let ρ=n/λ∈[n/(n+1),1] and A_del=Σ_e t(T−e,W), Z=t(T,W). Then
 A_del−λ Z≤ρ^n,
 strict unless W is ρ-regular (at λ=n, ρ=1). Proof: A_del−λZ=η+(m−λ)Z. Using energy formula §1, scalar term is m d^n−λ d^(n+1), uniquely max ρ^n. Divide deficit by d=ρt; normalized scalar deficit remains [1−(n+1)t^n+nt^(n+1)]/t as λρ=n. The pair energy is D'_{a,b}+(m−λ)D_{a,b}, giving pair H_ρ equal to H_{ρ0}+(ρ−ρ0)D(t,s) with ρ0=n/(n+1), because the scaled difference changes only diagonal coefficients +ρ and cross −ρ. Domain t,s≤1/ρ≤1/ρ0. Thus previous pair theorem gives nonnegative and strict normalized support deficit. Zero rows handled directly as before.

Consequently if t(T,W)^{1/m}≥ρ0, take λ=n/t(T,W)^{1/m} in this inequality to obtain A_del/m≤Z^{(m−1)/m}, strict irregular. This remains true along every completion since density is monotone. The raw translate derivative of t(T,W+tJ)^{1/m} is ≤1 when its normalized completed graphon meets the density threshold (homogeneous scaling cancels). Integrate for exact normalized Minkowski and hence ZWW gain for all p in this high-present-density host regime, every finite double-star. This does not cover lower-density hosts, where normalized deletion can fail.
## 7. Computable uniform small-p interval for the entire double-star family
The strict finite p0 endpoint plus earlier uniform degree-L1 local theorem (1834 §§2–4) imply more than the endpoint alone. For each fixed finite double-star T, take effective rational local radius δ_m>0 and margin κ_m>0 valid continuously at p=0 for q≥1/(2m). Outside degree-L1 δ_m/2 from ρ0, compact graphon space and strict p0 theorem give positive normalized deficit gap; degree-L1 distance is continuous under cut approximation (align representations, ||d_W−d_U||1≤2||W−U||cut).
This gap can be found effectively rather than assumed: loop rational ε→0, choose N=4^ceil(ε^-2), test all symmetric N-step matrices/part weights by real closed field quantifier elimination at p=0 and degree-L1 deviation≥δ_m/2, requiring normalized deficit≥2 C_m ε. Here C_m bounds normalized gain counting error as 1834. Strict endpoint guarantees the test eventually succeeds (outside local ball compact gap); then all graphons with degree deviation≥δ_m carry a positive verified gap. Uniform normalized gain and scalar optimum parameter continuity in p (finite polynomial expansion and scalar formula) yield effective p_T>0 so this deficit persists for 0≤p≤p_T; radius shrink if needed as ρ_m(p)→ρ0. Inside local ball apply 1834. Thus each finite double-star has a computable small-p interval on which full exact gain/equality holds, not merely its endpoint.

Finally use computable unrestricted source bound m0 (1908+1911, audited) for all m≥m0. Enumerate finitely many double-stars m<m0, compute each positive p_T by the preceding terminating routine, and take rational p_*=min p_T. There is therefore a computable **universal** p_*>0 such that exact ZWW holds for every finite double-star, arbitrary host, all 0<p≤p_*. No numerical p_* evaluated; potentially impractical. High-completion q≤q_* likewise already solved for every tree. Only a compact positive-completion interval p∈[p_*,1−q_*] and finitely many source sizes below m0 remain for double-stars. This consequence is conditional on independent audit of the finite p0 theorem, not a proof of the full family.
Simpler proof of §6 (general consequence of any strict endpoint theorem): for λ∈[m−1,m], apply endpoint theorem to scaled graphon tW, t=λ/m≤1. Homogeneity gives η(T,tW)=t^(m−1)(A_del−λZ)≤((m−1)/m)^(m−1). Divide, giving support line and equality degree (m−1)/λ directly. Thus any tree's finite strict p0 answer also implies its exact high-present-density normalized Minkowski, with no extra scalar pair proof. This replaces the more elaborate §6 energy calculation if desired.