# Generalized Lévy walks: rigorous multidimensional path-space big-jump law and high-moment constants

Internally audited manuscript. External review and priority remain provisional. 

## 1. Source and exact scope

Alessandro Vezzani, Eli Barkai, Raffaella Burioni, *Rare events in generalized Lévy Walks and the Big Jump principle*, Scientific Reports 10, 2732 (2020), DOI https://doi.org/10.1038/s41598-020-59187-w, arXiv https://arxiv.org/abs/1908.10975, published full text https://pmc.ncbi.nlm.nih.gov/articles/PMC7026067/. The paper's Eq. (5) specifies a flight of duration t_i, velocity mark c_i=±c and displacement c_i t_i^(ν−η)(T−T_i)^η until its completion. Eq. (3) expresses the big-jump heuristic in terms of the single-event occurrence rate. The Discussion explicitly identifies a rigorous derivation of the big-jump approach and higher-dimensional generalized walks as open directions. We prove an integrated measure version of the proposed rare-event law in every fixed dimension, for all finite-mean duration exponents α>1 and ν>1/2, η>0, with bounded independent centered velocity marks and arbitrary regularly varying duration tails. This includes but does not claim novelty for standard multidimensional ballistic walks. The displayed source Eq. (4) omits the normalizing factor α for the Pareto density on [τ0,∞); our formulas use the actual normalized probability tail rather than that misnormalized expression.

Important prior:
* Fouxon, Denisov, Zaburdaev, Barkai, *Limit theorems for Lévy walks in d dimensions: rare and bulk fluctuations*, arXiv https://arxiv.org/abs/1701.01957, J. Phys. A DOI https://doi.org/10.1088/1751-8121/aa5f6d, gives multidisciplinary angular rare-event laws and higher moments for ordinary ballistic motion ν=η=1, 1<α<2. That exact special case is prior.
* Aghion, Kessler, Barkai, *Asymptotic densities from the modified Montroll-Weiss equation for coupled CTRWs*, Eur. Phys. J. B 91,17 (2018), DOI https://doi.org/10.1140/epjb/e2017-80401-4, cited by VBB as Ref.39, obtains far-tail densities via moment resummation for η=ν. Credit that special case.
* Albers–Radons, arXiv https://arxiv.org/abs/2202.11653, Phys. Rev. E 105,014113 (2022), and Phys. Rev. Lett. 120,104501 (2018), study generalized d-dimensional walks, MSD and nonergodicity. Their second-moment results and divergence domains overlap the q=2 specializations where applicable.
* Denisov–Dieker–Shneer, Ann. Probab.36,1946–1991, DOI https://doi.org/10.1214/07-AOP382; Rhee–Blanchet–Zwart, arXiv https://arxiv.org/abs/1606.02795, provide classical one-big-jump large deviations and sample path results for random walks/Lévy increments. The present mechanism is a specialized renewal-clock consequence, not a new general big-jump principle.

Exact internal repository searches on 1908.10975, 1701.01957, 2202.11653 and paper title returned no matches. Indexed searches for the generalized nonlinear flight path-space result and specialist archives found no exact overlap beyond the special cases above, but this is not exhaustive and not a settled priority claim. In particular, no claim of a pointwise density approximation, α≤1, ν≤1/2, an arbitrary dependent mark sequence, or mesoscopic rare-event uniformity is made.

## 2. Main theorem

Let τ_i>0 be iid with tail Fbar(t)=P(τ>t) regularly varying with index −α, α>1; μ=Eτ∈(0,∞). Let C_i in R^d be iid, independent of the durations, with E C=0 and |C|≤K<∞. Take ν>1/2 and η>0. With S_0=0, S_n=Σ_{i≤n}τ_i, define the continuous walk
 X(t)=Σ_{i≥1} C_i τ_i^(ν−η) min{(t−S_(i−1))_+,τ_i}^η.
Only finitely many terms are nonzero almost surely for each t. Set Z_T(s)=X(Ts)/T^ν, 0≤s≤1, and define a deterministic one-flight path
 Ψ(u,v,c)(s)=c v^(ν−η) min{(s−u)_+,v}^η.
The path space is C([0,1],R^d) with supremum norm. For every bounded continuous real function f on this space that vanishes on a neighborhood of the zero path,
 
 E f(Z_T)/(T Fbar(T)) → (α/μ) ∫_0^1 du ∫_0^∞ v^(−α−1) E f(Ψ(u,v,C)) dv.       (1)

The limiting measure is finite away from every sup-norm neighborhood of zero, since ||Ψ||∞≤K v^ν. The integrals are well-defined for signed tests. This is convergence of rare-event measures away from zero, not convergence of probability densities. It captures temporal trajectory shapes, directional laws, all finite-time marginals away from their simultaneous zero, and the terminal law. For a terminal test g,
 
 (α/μ) ∫_0^1 du [∫_0^(1−u) v^(−α−1) E g(C v^ν) dv
 + ∫_(1−u)^∞ v^(−α−1) E g(C v^(ν−η)(1−u)^η) dv].       (2)

For pure Pareto Fbar(T)=τ0^α T^−α, the measure normalization is T^(α−1)/τ0^α. This gives both completed and ongoing large flight contributions; anisotropic marks need not be symmetric or isotropic.

## 3. Renewal cutoff and small flights

Let J_T=# {i≥1:S_(i−1)≤T}=N(T)+1, where N(T)=max{n:S_n≤T}. This convention includes the next flight at any exact renewal time, but it has zero displacement then. Put b_T=T Fbar(T), which tends to zero.

For any fixed a>0, ρ=E e^(−aτ)<1. P(S_(i−1)≤T)≤e^(aT)ρ^(i−1). Thus for a sufficiently large fixed A>0 and m=ceil(AT), P(J_T>m), sums of P(S_(i−1)≤T) over i>m, and every fixed moment E[J_T^r;J_T>m] are exponentially small. In moment calculations we will use independence of τ_i and C_i from S_(i−1), not from J_T. The renewal function U([0,T])=E J_T satisfies U([0,T])/T→1/μ by the elementary renewal theorem. All these arguments apply to arithmetic or nonarithmetic τ, and do not require a positive lower bound on τ.

Fix 0<δ<1. Let R_T be the part of Z_T from flights with τ_i≤δT and B_T=Z_T−R_T. On J_T≤m, the norm of R_T is bounded by the maximum norm of the partial sums of iid centered vectors
 Y_i=C_i τ_i^ν 1_{τ_i≤δT}/T^ν, i≤m,
plus K δ^ν for the possibly unfinished flight. The latter bound holds even if ν<η, since elapsed≤τ. For each ε>0 choose δ so Kδ^ν<ε/2. Choose an even integer p>2 large enough that pν>α and p(ν−1/2)>α−1. Componentwise Doob and Rosenthal inequalities, equivalence of norms in fixed d, and Markov give

 P(||R_T||∞>ε)≤O(e^(-cT))+C ε^−p [m E|Y_1|^p+(m E|Y_1|²)^(p/2)].

Karamata's theorem for a truncated moment of order pν>α shows

 limsup_T m E|Y_1|^p/b_T ≤ C δ^(pν−α).

The variance term divided by b_T vanishes for each fixed δ: if 2ν>α, m E|Y_1|²=O(b_T δ^(2ν−α)); if 2ν=α, the truncated second moment of τ^ν is slowly varying (or bounded), so the ratio is T^{(1−α)(p/2−1)+o(1)}→0; and if 2ν<α, the second moment is finite and ratio O(T^{α−1−p(ν−1/2)}/L(T))→0 with L(T)=T^α Fbar(T) slowly varying. Exponential errors are o(b_T). Consequently

 limsup_T P(||R_T||∞>ε)/b_T ≤ C ε^−p δ^(pν−α).        (3)

This bound is for the entire continuous path.

## 4. Rare-event replacement and marked renewal integral

Fix a bounded continuous f as in (1), zero on ||w||∞≤r for some r>0. We can assume K>0; otherwise the result is trivial. Take ε<r/2. For fixed δ, the number of indices i≤m with τ_i>δT is binomial, mean mFbar(δT)=O_δ(b_T). The probability of at least two such indices and expected count restricted to at least two are O_δ(b_T²). When J_T>m, even the expected count of all started flights on that event is exponentially small by the renewal cutoff. Therefore the probability of two or more actual large started flights and the expected number of these restricted to that event are o(b_T). On no large flight and ||R_T||∞≤ε, f(Z_T)=0. On exactly one large flight, its path is Ψ(S_(i−1)/T,τ_i/T,C_i), and Z_T differs from it by R_T.

For completeness, bounded continuous f need not be uniformly continuous on all path space. On ||R_T||∞≤ε, the difference between the one-flight f and actual f can only be nonzero if ||Ψ||∞≥r−ε, hence v≥v0=(r/(2K))^(1/ν), independent of δ. The expected number of starts with v≥v0 is U([0,T])Fbar(v0T)=O(b_T). Restricting also to v≤H, the image of [0,1]×[v0,H]×{|c|≤K} under Ψ is compact: the formula is jointly continuous in uniform path norm as v0>0 and η>0. Continuity of f on this compact set gives a uniform modulus for offsets of norm at most ε, tending to zero as ε→0 (finite cover argument). The expectation of starts with v>H is U([0,T])Fbar(HT), ratio→H^−α/μ, so their bounded f errors can be made arbitrarily small. The bad residual event costs at most a fixed multiple of ||f||∞ times (3) when at most one large started flight; otherwise already discarded. On multiple-flight or count-cutoff events, bounded f and summed individual f have negligible expectation by the preceding count estimates. Zero-size f terms may always be omitted: f(Ψ)=0 for v≤(r/K)^(1/ν).

It follows that the asymptotic difference, divided by b_T, between E f(Z_T) and EΣ_{i:S_(i−1)≤T}f(Ψ(S_(i−1)/T,τ_i/T,C_i)) is zero. Specifically take T→∞ first, δ↓0 for fixed ε,H, then ε↓0 for fixed H, then H↑∞. The v0 bound prevents a spurious δ^−α in the continuity estimate.

Exactly, by independence of each flight from its starting time, the latter expectation is

 ∫_[0,T] U(ds) ∫ P(τ∈dt) E f(Ψ(s/T,t/T,C)),        (4)

where U is the renewal measure Σ_{n≥0}Law(S_n). This is a first-moment formula, not an independence assertion between duration and random stopping index.

The finite measures U(Tdu)/T on [0,1] converge weakly to du/μ: their distribution functions converge by the elementary renewal theorem, including endpoint mass at 0 vanishing. The measures P(τ/T∈dv)/Fbar(T) converge vaguely on (0,∞) to αv^−α−1 dv by regular variation. On any [v0,H] with positive v0, both endpoint atoms vanish in normalized limit (sandwich by nearby fixed points), and the product measures converge. The integrand E f(Ψ) is bounded continuous by dominated convergence and is zero near v=0. The large-v remainder after division by b_T is bounded by ||f||∞ U([0,T])/T ×Fbar(HT)/Fbar(T), tending to O(H^−α). Let H↑∞. This proves (1). Evaluating at s=1 gives (2). No exchange of a random count with independent durations has been used.

## 5. Exact high-moment theorem

Suppose q>0 satisfies the following strict conditions:
 qν>α,
 q(ν−1/2)>α−1,
 and q(ν−η)<α.                            (5)
The third constraint is automatic if ν≤η. Then

 lim E|X(T)|^q/[T^{qν+1}Fbar(T)]
 = lim E[sup_(0≤s≤T)|X(s)|^q]/[T^{qν+1}Fbar(T)]
 = (E|C|^q/μ) α/(qν−α+1) × [1/(qν−α)+1/(α−q(ν−η))].       (6)

These are exact constants, not merely moment exponents. The two moment conditions for small-flight negligibility separate the competition with ordinary fluctuation moments from lower-end integrability in the rare-event measure; no claim of the sharp transition at equality is made. For α<2ν and qν>α, the second follows automatically, but we retain a common statement. For  q≤2 the proof below in fact needs only qν>α and the upper-end condition.

Proof: first control the entire small-flight remainder without the deterministic δ^ν error. For q≤1, subadditivity and the triangle inequality bound the q-th moment of the largest partial sum by Σ E|Y_i|^q. For 1<q≤2, componentwise Doob and von Bahr–Esseen give the same up to a constant; for q>2 use Doob and Rosenthal as above. The first term is O(b_T δ^(qν−α)) asymptotically. If q>2, the variance term is o(b_T) by precisely the three cases following (3), with p replaced by q, using (5). The unfinished short flight is bounded in q-th power by the sum over actual starts of |C_i|^q (τ_i/T)^(qν)1_{τ_i≤δT}; its expectation is U([0,T]) E|Y_1|^q by independence from starts. The count-cutoff event costs at most K^q E[J_T^q;J_T>m], which is exponentially small, for the small-flight remainder. Thus

 limsup_T E||R_T||∞^q/b_T ≤ C δ^(qν−α).             (7)

For the large-flight part define G(v)=K v^ν for v≤1 and G(v)=K v^{max(ν−η,0)} for v>1. This bounds all individual path norms (including unfinished enormous flights). For fixed δ>0,
 E[G(τ/T)^q;τ>δT] = O_δ(Fbar(T)).
This follows from the regular variation tail bound for δ≤v≤1 and Karamata/Potter for v>1 by q max(ν−η,0)<α. The same estimates give uniform normalized integrability on v>H as H→∞.

On J_T≤m with two or more large flights, the norm of B_T to power q is at most D_m^{(q−1)_+} Σ_{i≤m}G(τ_i/T)^q 1_{τ_i>δT}, where D_m counts τ_i>δT among the first m indices. Restrict to D_m≥2. Condition on the duration of the summand index, assumed large; the other count W is binomial(m−1,Fbar(δT)) and independent. For fixed q, E[(1+W)^{(q−1)_+};W≥1]=O(mFbar(δT)): bound polynomial by C(e^W−1) on W≥1 and use the binomial mgf. The expectation is therefore O_δ(b_T²), and the same applies to the sum of individual q-th powers. On the exceptional count event J_T>m, completed actual flights have τ_i≤T and thus each path norm≤K. The unique final started flight, if any ongoing, has bound G(τ_{J_T}/T). Hence the q-th power of the walk's large-flight norm, and the summed individual q-th powers, are at most C_q[J_T^q+J_T+G(τ_{J_T}/T)^q] (constant may absorb K). The J_T terms have exponentially small restricted expectation; the final-flight term restricted to J_T>m is bounded in expectation by

 Σ_{i>m} P(S_(i−1)≤T) E G(τ/T)^q,

also exponentially small, since E G(τ/T)^q stays bounded for T≥1. This argument covers a final renewal exactly at T, whose zero displacement is harmless. Therefore up to o(b_T), for fixed δ, the expectation of ||B_T||∞^q equals the expectation of the sum over actual started long flights of individual path sup norms to power q; the same equality holds replacing sup by terminal norm. With just one flight the sup and terminal magnitudes coincide, because η>0 and the flight moves monotonically along its fixed vector.

The exact marked renewal integral (4), now with f replaced by individual q-power norm and v>δ, gives convergence after division by b_T: on δ≤v≤H use weak convergence of product measures and continuity with endpoints of measure zero; above H use the uniform tail estimate for G^q. Let δ↓0; since qν>α, the limiting integral at v=0 is integrable. Finally, for q≥1, the reverse triangle inequality for the L^q norm of path sup (or terminal norm) shows the difference in b_T^(-1/q)-normalized L^q norms between Z_T and B_T is at most (E||R_T||∞^q/b_T)^(1/q). For 0<q<1 use ||a|^q−|b|^q|≤|a−b|^q and (7). Passing δ↓0 yields the same limit for Z_T.

To integrate: for completed flights, the scalar integral is
 ∫_0^1 du ∫_0^(1−u) α v^(qν−α−1) dv = α/[(qν−α)(qν−α+1)].
For unfinished flights, it is
 ∫_0^1 du (1−u)^(qη) ∫_(1−u)^∞ α v^(q(ν−η)−α−1) dv
 = α/[(α−q(ν−η))(qν−α+1)].
Multiplying by E|C|^q/μ proves (6). Every strict condition has been used exactly where stated.

## 6. Finite-time moment divergence and limitations

For ν>η and P(|C|>0)>0, at any T>0, on τ_1>T the terminal position is C_1 τ_1^(ν−η)T^η. Thus if Eτ^{q(ν−η)}=∞, the q-th terminal and maximal moments are infinite at every positive time. For ν≤η all finite-time positive moments are finite: each completed increment is bounded by K T^ν and an unfinished increment by K T^ν, with the started count having exponential tail. For ν>η and Eτ^{q(ν−η)}<∞ the same completed bound and renewal expectation of the sum of possible final-flight q-moments show both moments finite. At equality q(ν−η)=α, finiteness therefore depends on the slowly varying tail, and we do not claim the asymptote (6).

The source's infinite-mean durations α≤1 involve multiple macroscopic flights and a different normalization; ν≤1/2 can make diffusive bulk compete on the proposed scale; neither is included. No pointwise local limit for the radial PDF, no intermediate scales, and no density existence for arbitrary angular marks are asserted. The exact path-space measure supplies a rigorous finite-mean, superdiffusive-outer-scale advance on the two linked source directions, not every open direction in the paper. Two independent cold mathematical/source audits passed; external priority and peer review remain provisional.
