# Sharp dimension-free trace-distance moduli under Rényi entropy caps, for every Schatten comparison norm

Mathematically reviewed manuscript, 2026-12-25. Two independently conducted internal mathematical reviews passed the exact preceding source (15,331 bytes; SHA-256 0e37fa19844dedcc9a88d0228579b8bc75070e94f3805d8ca234b9b87016e665). The review records are preserved separately: director audit SHA-256 35148d2df4920491e4fd57d348951f7334d707421f6498a333ac8cdce6400912 and independent reviewer audit SHA-256 a248d13f597daf037b316a77254f00477250d136eed0dc166936e6a4bbd3fcf4. This version changes review and priority-status prose only; the theorem, proofs, examples and mathematical scope are unchanged. These are internal AI-assisted mathematical checks, not human peer review, formal theorem-prover verification, or a priority guarantee. Not a novelty claim for the original linear-entropy question, which has an earlier solution credited below.

## 1. Motivation, prior and theorem

Coles, Cerezo and Cincio, *Strong bound between trace distance and Hilbert-Schmidt distance for low-rank states*, Phys. Rev. A 100 (2019) 022103, arXiv:1903.11738, sections III–IV, explicitly ask whether entropy-based multiplicative rather than additive bounds on trace distance in terms of squared Hilbert–Schmidt distance exist. Their footnote [19] already reports a numerical violation of one natural purity-based bound. More importantly, Zixuan He, *Sharp comparison of trace and Hilbert–Schmidt distances at fixed linear entropy*, WRS-P002759-v1 (Dec3 2026; version DOI 10.5281/zenodo.24802564, concept DOI 10.5281/zenodo.24802563), https://worldresearchstate.com/research/papers/WRS-P002759/v/1/, already gives a full answer for the original linear-entropy question, including sharp finite-dimensional coefficient, unequal entropy and small Hilbert–Schmidt dimension-free obstruction 1−sqrt(1−s). We explicitly do NOT claim first disproof or new α=2,q=2 floor. Our question is the full phase classification for general Rényi entropy orders and every Schatten comparison norm, including new sharp decay moduli where they exist.

All density matrices act on the same finite-dimensional complex Hilbert space (dimension varying freely), positive semidefinite of trace1. Let

d(ρ,σ) = (1/2) tr|ρ−σ|,
h_q(ρ,σ) = tr|ρ−σ|^q     (1<q<∞),
h_∞(ρ,σ) = ||ρ−σ||_∞.

We use the unnormalized Schatten trace, so q=2 is the original paper's squared Hilbert–Schmidt distance. Natural logarithms throughout. For 0<α<∞, α≠1, define S_α(ρ)=log(tr ρ^α)/(1−α). At α=1 use von Neumann entropy S_1(ρ)=−tr ρ log ρ, and S_∞(ρ)=−log ||ρ||_∞. For fixed caps s,t≥0 define the supremal modulus

ω_{α,q}(x;s,t)=sup {d(ρ,σ): S_α(ρ)≤s, S_α(σ)≤t, h_q(ρ,σ)≤x},

taking the supremum over every common finite dimension. (q=∞ uses h_∞ above.) For fixed s,t>0 finite, the following sharp asymptotics as x↓0 hold:

**Theorem.** For 0<α<1 and finite q>1 put A=e^{(1−α)s}−1, B=e^{(1−α)t}−1, r=(1−α)/(q−α). Then

ω_{α,q}(x;s,t) ∼ x^r [A^{−(q−1)/(1−α)} + B^{−(q−1)/(1−α)}]^{−r}.

For q=∞,

ω_{α,∞}(x;s,t) ∼ min(A,B) x^{1−α}.

At α=1 and finite q,

ω_{1,q}(x;s,t) ∼ (q−1) min(s,t)/log(1/x),

and at q=∞,

ω_{1,∞}(x;s,t) ∼ min(s,t)/log(1/x).

For every 1<α≤∞, write c_α=(α−1)/α for finite α and c_∞=1. For every q∈(1,∞], the (positive) right limit is

lim_{x↓0} ω_{α,q}(x;s,t) = 1−exp(−c_α min(s,t)).

In particular there is a genuine dimension-free uniform-continuity phase for α≤1, but it is polynomial below1 and logarithmic exactly at1. Above1 there is no dimension-free uniform continuity, despite arbitrarily small positive caps. For linear entropy cap L∈(0,1), corresponding S_2 cap −log(1−L), this gives the already-known He floor for q=2, and the general q extension. The result concerns norm comparison under entropy caps, not continuity of entropy itself nor estimation/query complexity.

If exactly one cap is zero and the other positive, ω_{α,q}(x)∼x^{1/q} for finite q and ω_{α,∞}(x)=x for sufficiently small x. If both caps are zero, ω_{α,q}(x)=min(1,(x/2)^{1/q}) for finite q, and ω_{α,∞}(x)=min(1,x). These include all boundary cases for α>0. The rank entropy α=0 is not newly treated (rank bounds are the original CCC theorem).

For every α>0 and each fixed common strictly positive entropy value s, no finite entropy-only multiplicative constant can bound d^q≤C h_q uniformly over dimensions for finite q>1, or d≤C h_∞. We prove this even at exact common entropy, not just a cap and without assuming continuity or monotonicity of the candidate factor. For α=2,q=2 this recovers the known He resolution; for other α,q it complements the modulus theorem.

## 2. Elementary eigenvalue and tail tools

Let Δ=ρ−σ, P=Δ_+ and N=Δ_− be its positive and negative parts. Denote decreasing eigenvalues, padding zeros, of P,N by p_i,n_i and of ρ,σ by a_i,b_i. By the min-max principle, Δ≤ρ implies λ_i(Δ)≤λ_i(ρ), and similarly −Δ≤σ. Taking positive parts gives the termwise inequalities

p_i≤a_i, n_i≤b_i    for every i.

This is eigenvalue domination, not the generally false operator inequality Δ_+≤ρ. Trace balance gives Σ p_i=Σ n_i=d. Orthogonality of positive and negative supports gives h_q=Σ p_i^q+Σ n_i^q for finite q and h_∞=max(p_1,n_1).

If h_q≤x, the first m terms of either sequence have sum ≤m^{1−1/q} x^{1/q}, by Hölder, for finite q. If q=∞ the corresponding head sum is ≤mx. For either choice, the tail sums of p and n are at least (d−u_m(x))_+, where u_m(x) is the stated head bound. Upper bounds on the tail eigenvalues of ρ and σ therefore control d.

The standard use of entropies to control spectral truncation is classical; see Verstraete–Cirac, *Matrix product states represent ground states faithfully*, Phys. Rev. B 73 (2006) 094423, arXiv:cond-mat/0505140, and Schuch–Wolf–Verstraete–Cirac, *Entropy Scaling and Simulability by Matrix Product States*, Phys. Rev. Lett. 100 (2008) 030504, arXiv:0705.0292. CCC themselves use Weyl eigenvalue domination. We prove the required elementary inequalities here; novelty if any is the optimized two-state sharp modulus constants and full entropy/Schatten order phase, not the truncation method or Weyl's inequality.

## 3. Subunit Rényi order: sharp power and leading constant

Fix 0<α<1, caps s,t>0. Write M=e^{(1−α)s}=1+A, M'=e^{(1−α)t}=1+B. If Σ a_i^α≤M, decreasing order gives a_i≤(M/i)^{1/α}. Thus uniformly over dimension and all cap-admissible ρ,

Σ_{i>m} a_i ≤ M^{1/α} Σ_{i>m} i^{-1/α}→0 as m→∞.

Let δ_m be a common upper bound on these tail masses for either state, cut off at1. The first m probabilities have sum ≥1−δ_m, and therefore Σ_{i≤m}a_i^α ≥(1−δ_m)^α by subadditivity of t^α. Hence

Σ_{i>m}p_i^α ≤ Σ_{i>m}a_i^α ≤ M−(1−δ_m)^α=A+o_m(1).

The same holds for n and B, with an error uniform in states. Denote these positive bounds A_m and B_m. This removal of the common main-state mass contribution is what gives A=M−1 rather than the less sharp M.

Let finite q>1. For any nonnegative vector z, write z=z^{α(q−1)/(q−α)} z^{q(1−α)/(q−α)} termwise and apply Hölder with exponents (q−α)/(q−1) and (q−α)/(1−α). Then

Σ z ≤ (Σ z^α)^{(q−1)/(q−α)} (Σ z^q)^{(1−α)/(q−α)}.

Equivalently, if Σ z^α≤C, one obtains Σ z^q≥(Σ z)^{(q−α)/(1−α)} C^{−(q−1)/(1−α)}. Apply to the positive and negative tails separately. Because each tail sum is at least (d−u_m(x))_+, and their q-power sums add to at most x, it follows that

d ≤ u_m(x) + x^r [A_m^{−(q−1)/(1−α)} + B_m^{−(q−1)/(1−α)}]^{−r}.

For fixed m, u_m(x)=O_m(x^{1/q})=o(x^r), as r<1/q. Take limsup over all admissible states when x↓0, then m→∞. This proves the sharp upper coefficient.

For q=∞, every z_i≤x, so Σ z_i≤x^{1−α} Σ z_i^α. Applying to either tail gives

d ≤ mx + min(A_m,B_m) x^{1−α}.

For fixed m the head is negligible; let m→∞ after x↓0 to obtain the claimed upper bound.

To prove sharpness, use commuting states sharing a dominant common atom of weight 1−ε and otherwise supported on disjoint uniform blocks with respectively M_1 and M_2 atoms of total mass ε each. Their trace distance is exactly ε, and

h_q=ε^q(M_1^{1−q}+M_2^{1−q}),     h_∞=ε/min(M_1,M_2).
tr ρ^α=(1−ε)^α+ε^α M_1^{1−α},   tr σ^α=(1−ε)^α+ε^α M_2^{1−α}.

Choose M_1=floor((A/ε^α)^{1/(1−α)}), M_2=floor((B/ε^α)^{1/(1−α)}). Both tend to infinity as ε↓0, and the entropy caps hold since (1−ε)^α≤1. For finite q,

h_q ∼ ε^{(q−α)/(1−α)} [A^{−(q−1)/(1−α)}+B^{−(q−1)/(1−α)}].

Choose ε=(1−η) x^r C with C the claimed coefficient and fixed 0<η<1; then h_q/x→(1−η)^{1/r}<1, making the trial admissible eventually. Let η→0 after liminf. For q=∞ the same expression gives h_∞∼(ε/min(A,B))^{1/(1−α)}, choose ε=(1−η)min(A,B)x^{1−α}. This proves both sharp equivalents.

## 4. Von Neumann order: exact logarithmic modulus

Let α=1 and s,t>0. For decreasing probabilities a_i≤1/i, every a_i with i>m obeys −log a_i≥log(m+1) if nonzero. Consequently Σ_{i>m}a_i≤s/log(m+1), and same for b with t. Eigenvalue domination plus head bound gives

d ≤ u_m(x)+min(s,t)/log(m+1).

For finite q choose m=floor(x^{-1/(q−1)} (log(1/x))^{-3q/(q−1)}), for x sufficiently small so m≥1. Then u_m(x)≤(log(1/x))^{-3}, while log(m+1)∼log(1/x)/(q−1). For q=∞ take m=floor(x^{-1}(log(1/x))^{-3}); u_m(x)≤(log(1/x))^{-3}, log(m+1)∼log(1/x). These give the desired upper limits.

Again take common atom 1−ε, disjoint uniform blocks. Define H(ε)=−(1−ε)log(1−ε)−ε log ε. The two entropies equal H(ε)+ε log M_i. Choose M_1=floor(exp((s−H(ε))/ε)) and M_2 similarly t. For ε small both ranks diverge and entropies ≤caps. Set ε=(1−η)(q−1) min(s,t)/log(1/x) for finite q, or ε=(1−η) min(s,t)/log(1/x) for q∞. Since H(ε)/ε=log(1/ε)+O(1), and floors have relative error o(1),

log h_q = −(q−1) min(s,t)/ε + O(log(1/ε))   (finite q),
log h_∞ = −min(s,t)/ε + O(log(1/ε)).

In both cases log h=−(1/(1−η))log(1/x)+O(loglog(1/x)), so eventually h≤x. The achieved d=ε proves lower bound after η→0. This establishes sharp logarithmic modulus, despite absence of any finite Lipschitz-type entropy-only factor.

## 5. Superunit Rényi order: sharp discontinuity floor

For finite α>1, cap s means Σ a_i^α≥R=e^{−(α−1)s}; similarly R' for t. Since a_i≤1/i, the α-power tail above m is at most (m+1)^{1−α} Σ_{i>m}a_i≤(m+1)^{1−α}. Hence

Σ_{i≤m} a_i ≥ (Σ_{i≤m}a_i^α)^{1/α} ≥ [R−(m+1)^{1−α}]_+^{1/α}.

Eigenvalue domination and head bound imply d≤u_m(x)+1−[R−(m+1)^{1−α}]_+^{1/α}. Use both budgets and take x↓0 with fixed m, then m→∞ to obtain limsup ≤1−max(R^{1/α},(R')^{1/α}). For α=∞ the bound a_1≥e^{-s}, b_1≥e^{-t} directly yields d≤u_1(x)+1−max(e^{-s},e^{-t}).

Set ε=1−exp(−c_α min(s,t))>0 and use common-atom/disjoint-uniform-block states with M_1=M_2=m→∞. The dominant common atom 1−ε meets both moment lower bounds (or the max-eigenvalue bounds for α∞), so both entropy caps hold for every sufficiently large m (indeed all m in the finite α case). Their d=ε and h_q=2ε^q m^{1−q}→0, h∞=ε/m→0. This proves the matching lower limit and actually ω(x)≥ε for every x>0. Note ω(0)=0: the right limit is genuinely positive.

For linear entropy L(ρ)=1−trρ², cap Lρ≤s_L, Lσ≤t_L in (0,1) translates to S2 caps −log(1−s_L), −log(1−t_L). Thus limit=1−sqrt(1−min(s_L,t_L)); this q2 case is explicitly earlier He prior, not a rediscovery claim.

## 6. Zero caps and exact-entropy multiplicative impossibility

All entropy orders considered have zero precisely on pure states. If ρ pure, eigenvalue domination shows p_i=0 for i>1, so d=p_1≤h_q^{1/q} (or≤h∞). If only σ pure use n instead. For opposite cap >0, take ρ the common pure atom and σ with common atom 1−ε and uniform new tail of ε spread over m=ceil(log(1/x)) atoms. Choose ε=(1−η)x^{1/q} for finite q, and ε=x for q∞. Its entropy tends to zero at every fixed α>0 (for α<1 its α moment excess≤ε^α m^{1−α}→0; for Shannon H(ε)+ε log m→0; for α>1 or infinity dominant atom→1). For finite q, h_q=ε^q(1+m^{1−q})≤x eventually, and then η→0 proves asymptotic exact bound. For q∞ h∞=ε and d=ε, exact for small x. If both pure, Δ has exactly two opposite eigenvalues ±d unless zero: trace zero and rank≤2, so h_q=2d^q and h∞=d, and every d∈[0,1] realizable by two unit vectors with overlap sqrt(1−d²). This gives stated exact caps.

For exact common entropy value s>0 and fixed α>0 (including∞), choose integer m large enough that log(m+1)>s. Consider the spectrum (1−ε, ε/m repeated m times), ε∈[0,m/(m+1)]. Its entropy is continuous and increases from0 to log(m+1), so choose ε_m>0 making Sα exactly s (intermediate value suffices). Form two diagonal states sharing the first atom and otherwise with disjoint copies of the m-atom tail. Both entropies exactly s, and d=ε_m, h_q=2ε_m^q m^{1−q} for finite q, h∞=ε_m/m. Hence d^q/h_q=m^{q−1}/2→∞ or d/h∞=m→∞, without any assumption on a putative entropy factor's continuity. Also h_q,h∞→0 since ε_m≤1. Thus finite exact-entropy factor fails for every positive entropy value. For α2 this conclusion was already stronger prior in He including finite-dimensional optimum; general α,q included here for completeness.

## 7. Priority guard and exact scope

The original CCC Phys. Rev. A 100, 022103 (2019) question, arXiv1903.11738, is already addressed in WRS-P002759-v1, and its announced α2,q2 floor is repeated only as a consistency check. Our full Rényi/Schatten theorem treats α<1 polynomial with exact A=M−1/B coefficient, α1 logarithm with exact coefficient, arbitrary α>1,q and endpoint q∞; no claim of new finite-dimensional exact coefficient. Spectral entropy-tail methods credited Verstraete–Cirac 2006, Schuch et al 2008, and eigenvalue comparison to Weyl/CCC. All upper bounds apply to noncommuting density matrices; commuting constructions attain asymptotic constants. No assertion of actual finite-x optimizer, uniqueness, a complexity theorem, or a dimension-dependent refinement.

Direct WRS exact source screen found He as credited; He full raw text was separately searched: no occurrences of Rényi/Renyi/Shannon/von Neumann/Schatten, and §5 concerns linear purity cutoff and nonvanishing tolerance only. Supplementary direct WRS title/summary 'Shannon entropy trace Schatten modulus' returned zero, 'Renyi entropy trace Schatten distance' returned three unrelated papers, and 'trace distance entropy budget' returned thirteen unrelated papers (conditional entropy/Wigner/energy). No overlapping general entropy/Schatten theorem found. Conventional searches for entropy-only multiplicative comparison, trace-vs-Hilbert–Schmidt logarithmic and Rényi moduli, and Schatten entropy caps returned CCC, entropy continuity *difference* bounds, spectral truncation prior, and unrelated state-testing complexity. No matching general theorem identified. Direct EvidencePress releases title/summary searches for 'Hilbert–Schmidt' and 'trace distance' found no match. Hexagon indexed primary searches found adjacent quantum articles (Petz recovery, operator entanglement, CFT etc.) but no matching general theorem; direct catalog query via web connector was unavailable, so no exhaustive Hexagon clearance claimed. Internal GitHub exact1903.11738 result zero. Priority remains provisional. The cited catalog searches describe the results observed on December 25, 2026, and cannot exclude unindexed, inaccessible, subsequently added, or otherwise missed prior work. Two independent internal mathematical audits checked the precise assumptions, eigenvalue comparisons, optimized constants, endpoint and pure-state cases, and exact-entropy obstruction and passed; neither audit establishes historical priority or constitutes external peer review. The reviewed result concerns the broader Rényi/Schatten classification only; the original linear-entropy answer and its sharp finite-dimensional comparisons belong to the credited prior.
