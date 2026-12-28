# Full prefactor closer to the secondary boundary: superlogarithmic age surplus

Internally audited extension of the exact41416 B full JMM proof, frozen proof packet, its exact2684 B technical precision, and exact3273 B susceptibility/L¹ corollary. Same source arXiv:2512.18937v1 Conjecture2.6 and Remark2.7, no additional named-solve count. The actual secondary critical window remains open. Two independent cold mathematical audits of the uniform changes passed; direct parent priority gate found no matching result, but priority is provisional.

**Theorem.** Fix 0≤γ<1/2 in the source independent-edge model. Let β_n>β_c, β_n→β_c, κ=sqrt(4β_c(β_n−β_c)), and assume
 R_n:=log n−π/κ satisfies R_n/log(1/κ)→+∞.
Then all the strict-above-window parent conclusions continue to hold:
 L_1/(nθ(β_n))→1 and L_2/(nθ(β_n))→0 in probability and L¹,
 χ_n/(nθ(β_n)^2)→1 in probability,
 θ(β)∼D_γ exp(−π/(2κ)).
Here the exact D_γ is the parent critical-front constant. This includes sequences κ log n↓π from above, provided their positive excess satisfies log n−π/κ≫log log n (these growth rates equivalent when κ log n→π). It does not classify the actual boundary R=O(log log n), and gives no L¹ statement for susceptibility.

Proof uses the exact same coupling, root probe and marked upper as parent, but all losses must be polynomial in κ^{-1}, not n or log n. We detail uniform changes below. For n with κ log n≥π+1, the existing strict-slack theorem applies along that subsequence, so it suffices to prove all remaining n, with π<κ log n≤π+1. Then κ^{-1}≈log n, R>0, R≤κ^{-1}, and R≫log(1/κ). Constants below may depend only on fixed γ and fixed chosen power exponents, not the varying R.

## 1. Moving cutoff and uniform spectral margins

Choose l=π/κ+R/2=(π/κ+log n)/2, m=ceil(n e^{-l})≈exp(R/2). Then l≈κ^{-1}, m grows faster than every fixed power of κ^{-1}, and m/n→0. Use h=κ⁴, ε=κ⁴, b=β−Cκ⁴, same independent base and two oldest-bin sprinkle probabilities c κ⁴/m as in parent. K_b=floor(log(n/m)/h), K_b h=l+O(h+1/m), counts N_i=(1+O(h+1/(mh)))mh e^{ih}, k_0=N_0'≈mh. Thus k_0 also grows faster than every fixed power of κ^{-1}. Every original rounding/coupling margin is valid because 1/(m h) and m^{γ−1} are smaller than any fixed positive power of κ. No use of m≥n^d is needed.

The Toeplitz inverse and Robin eigenvalue bounds of parent Section3 give
 μ_1≤4sin²(π/[2(K_b+1)])≤π²/K_b²,
 μ_2≥4sin²(2π/[2(K_b+2H−1)])=(4−O(κ))π²/K_b²,
 H=ceil(1/(1−r))=O(1/h), H/K_b=O(κ).
In particular μ_2−μ_1≥c/K_b² uniformly. For λ_1 of symmetric S=b h R, the exact formula
 λ_1=b h coth(ah/2)/(1+r μ_1/(1−r)^2)
and h coth(ah/2)=2/a+O(h²) show
 λ_1−1≥c(κ²−π²/l²)−O(κ⁴)≥c' κ³ R−O(κ⁴)≥c'' κ³,
because κ l=π+κR/2 lies in [π,π+1/2], and κ²−π²/l²=κ²[1−(1+κR/(2π))^{-2}]≥c κ³ R. Terms from replacing K_b h by l are O(κ³(h+1/m))=o(κ⁴); Taylor denominator and parameter b shift contribute O(κ⁴), and error r h²/(1−r)^2−1/a²=O(h²). Also λ_1−1≤C κ² by comparing to infinite row sum b h coth(ah/2). The gap λ_2/λ_1≤1−c_1 κ² follows directly from the exact spectral formula and μ_2−μ_1≥c/K_b², since K_b h≈κ^-1. Thus the former near-critical inverse drift O(κ^-2) becomes O(κ^-3), still a fixed polynomial, while the spectral gap and all mixing estimates are unchanged. In particular Perron min v≥cκ by discrete concavity, U≤O(κ^-5), u=O(κ^-2 log1/κ), λ^u≤poly(κ^-1).

The same eigenvalue argument gives positive survival of the continuum killed Poisson process on [0,l'] with l'=π/κ+R/2+o(1), including parameter β_-=β−Cκ⁴, by using its complete h-bins and lower Poisson Toeplitz intensity comparison in technical precision editorial; its κ_-=κ+O(κ³) and excess length relative π/κ_- differs by O(κ). Thus no fixed relative slack is required for positivity.

## 2. Truncated and marked branching prefactor lemmas near boundary

The infinite sequential prefactor needs no change. The truncated survival proof only previously used fixed slack to leave room for the first critical profile transition. In fact for κ→0 and l'=π/κ+ω(log(1/κ)), existence of positive truncated solution as above and the same log-derivative arctangent estimate give first attainment of q=κ⁴ at x_4≤π/κ+Oκ. The argument r≥1/4 away from right endpoint while q≤fixed δ gives x_δ≤x_4+O(log1/κ); then bounded positive q' away from endpoint for q≥δ reaches q=1 within O(1). Hence x_center≤π/κ+O(log1/κ) and l'−x_center→∞. Also x_center→∞ since q(0)≤q_infinite(0)→0. This is all needed for centered C² compactness, unique critical ODE limit, uniform left Riccati tail control, and Duhamel first-root boundary. Therefore the exact truncated BP averaged survival result ∼D_γ e^{-π/(2κ)} holds under l'−π/κ≫log(1/κ), not just fixed relative slack. Parameter β_- changes inverse κ by Oκ and all above conclusions hold.

For marked/absorbing upper, take k=ceil(m e^h), l'=log(n/k)=l−h+o(1), β_+=β+Cκ⁴. Then l'−π/κ_+≈R/2→∞. Mark probability p=θ exp(−R/2), where θ=θ(β) from sequential prefactor. This satisﬁes p/θ_+·(1+1/κ_+)→0 because R≫log1/κ and θ_+/θ→1 (inverse κ change Oκ). Mark/absorption profile dominates the infinite profile, so its center is no later than π/κ_++O1, and distance to cutoff diverges. Its youngest hazard vanishes by the same finite-depth critical coupling. Hence marked Duhamel negative forcing integral bound p exp(x_center/2)(1+x_center)=o(1) remains valid, and all proof steps yield marked/absorbing averaged event probability∼θ. Its positivity is automatic from p>0; no finite support norm issue.

## 3. Exact seed and adaptive probes

Every estimate in parent Sections4–7 uses a fixed power of κ^{-1}: weighted offspring conditional variance≤CλW, geometric sums lose factor (λ−1)^{-1}=O(κ^-3) now instead of O(κ^-2), spectral mixing projector same, variance of last type counts ≤poly(κ^-1) λ^{2u}(R_j^*)² W; hence for any initial weight growing faster than all poly(κ^-1), relative errors vanish. Increase the fixed exponents B,B_1,B_2 accordingly. In seed choose H_0=k_0^c for fixed c∈(0,1/2), t=floor(log H_0/log λ). Only λ^t≈H_0 is needed; t may be larger without altering any variance or expected cumulative weight. Then each seed experiment has success probability≥κ^B, at least κ^B H_0 old children on success, cumulative expected weight≤H_0 κ^-B. Run J=floor(k_0 κ^{B_1}/H_0) experiments and select Jκ^B/2 successes whp since k_0 superpoly(κ^-1); total weighted depletion≤k_0 κ^8 whp via Markov, as parent. Each sprinkle-induced seed experiment pair has probability ≥c κ^4/m times squared chosen old counts, and the resulting mean degree ≥H_0 κ^C≫log J. Indeed H_0 grows faster than every poly(κ^-1), and H_0 κ^C/log k_0→∞ since log k_0/log1/κ→∞. Hence S1 joins chosen seed sets with whp and yields |A_seed|≥k_0 κ^C.

Discretized finite-bin binomial survival comparison to β_- continuum on [0,K_b h] remains exact, since parameter errors Oκ⁴ and counts relative errors Oκ⁴+1/(mh), and the interval has surplus R/2+o(1)≫log1/κ. Thus average survival lower≥(1−o)θ from Section2. The prepaid queue drift cost now uses inverse (λ−1)≤Cκ^-3, giving E(weight charged to probe)≤H_0 poly(κ^-1)·P(hit). Its exact optional stopping and bounded overshoot logic is unchanged. Posthit active weight≥H_0−O1 grows faster than all poly(κ^-1), giving old descendants ≥H_0 κ^C whp and S2 attachment fail≤exp(−H_0 κ^C)=o(1). Run root sample probes, stop at S_0=floor(k_0 κ^{B_2}/H_0) ideal hits or deterministic list exhaustion prescribed in full proof. S_0→∞ faster than every fixed poly(κ^-1). Total weighted charge expectation≤H_0 poly(κ^-1) S_0≤k_0 κ^{12} and budget≤k_0 κ^8 whp, for B_2 sufficiently large. Thus real exploration unfailingly has enough unused vertices (φ_i N_i≥cκk_0), and conditional root hit probability≥(1−o)θ. Independent uniformly drawn root list, conditional binomial domination and conditional full-graph empirical count arguments are unchanged. They require S_0→∞, not polynomial in n, and prove the same seed component |C|≥(1−o_P(1))nθ.

## 4. Marked upper and susceptibility/L¹

Unit relative-age Poisson cell upper of parent Section8 unchanged, since k≥m superpoly(κ^-1) makes largest young-to-old edge probability O(k^{γ−1})=o(κ⁴) and all rounding margins valid. Marked/absorbing prefactor above gives E U≤(1+o)nθ. Also C touches old set O=[k]. Because n θ²∼D_γ² exp(R) by sequential prefactor, mark probability p=θ e^{-R/2} satisfies
 p nθ∼D_γ² e^{R/2}≫log n+log(1/θ),
the last inequality since log n≤(π+1)/κ in current range and R/log1/κ→∞. Therefore union bound that any component ≥ξ nθ misses all marks is n exp(−ξ p nθ), tending zero even after multiplication by θ^{-1}. All full-proof expectation squeeze and exact L¹ giant/second-largest arguments now apply with these estimates instead of polynomial n errors. For susceptibility, E(U−|C|)=o(nθ) unchanged; conditional independent marking bounds sum of squares of components other than C with size≤1/p in expectation by o(nθ)/p=o(n²θ²), since p nθ→∞. Remaining total mass expectation o(nθ), squared contribution o_P(n²θ²). Thus χ ratio as claimed, again only in probability.

Combining subsequences κ log n≥π+1 (parent strict theorem) and κ log n≤π+1 (this proof) covers every sequence under stated condition. No claim about actual secondary boundary or fixed O(log log n) surplus. The relevant remaining interval includes R=O(log(1/κ)) and below; it is not resolved by this argument. No new named count or first-priority claim; this is a genuine quantified extension toward source Remark2.7.
