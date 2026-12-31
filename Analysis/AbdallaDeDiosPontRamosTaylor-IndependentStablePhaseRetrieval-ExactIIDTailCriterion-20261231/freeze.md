# Coordinate-law and IID tail criteria for independent stable phase retrieval in 1≤p≤2

Companion to the independent-span exact criterion frozen in `freeze.md` (18885B, SHA0e18dc72), which resolves the real independent-span Lp Question5.2 of Abdalla–de Dios Pont–Ramos–Taylor arXiv2607.06693 (below L2 including endpoint L1). Their explicit iid follow-up asks to what extent the norm plays a role. The base criterion uses (A) strong embedding in probability and (B) a uniform gap from constant magnitude for all but at most one normalized coordinate. Here we eliminate the span-level condition A in favor of an explicit finite-vector modular test on separate coordinate laws, and for iid variables an exact one-variable tail ratio. Classical Khinchin, symmetrization, Paley–Zygmund and independent-sum Orlicz norm comparisons are antecedents. In particular Astashkin et al., *Orlicz sequence spaces spanned by identically distributed independent random variables in Lp-spaces*, J Math Anal Appl (2014), primary PDF https://astashkin.ssau.ru/papers/108.pdf, explicitly invokes Kwapień–Rychlik theorem and standard symmetrization; Astashkin 1406.4950 Studia Math230(2015) also develops iid Orlicz characterizations. Our elementary modular estimates are included to be self-contained, not asserted new independent-sum norm theory. New scope is their use with exact phase-retrieval characterization, notably iff tail ratio plus nonconstant magnitude for iid. Preliminary historical/current exact phase-retrieval search found no matching theorem; independent scope gate pending.

## 1. Statement

Let 1≤p≤2 and ξ_i centered real independent variables normalized ∥ξ_i∥_p=1, finite or countably many, E=closed real span. On independent product copies write Y_i=ξ_i−ξ_i′. If all ξ_i symmetric, one may equivalently use Y_i=ξ_i directly (proof below). Define for s≥0
M_{i,0}(s)=E min(s²Y_i²,1),
M_{i,p}(s)=E min(s²Y_i²,|sY_i|^p)=E[s²Y_i² 1_{|sY_i|≤1}+|sY_i|^p1_{|sY_i|>1}].
For finitely supported scalar coefficient vectors a put Λ_0(a)=Σ_i M_{i,0}(|a_i|), Λ_p(a)=Σ_i M_{i,p}(|a_i|).

Theorem. E does stable phase retrieval in Lp iff there exist η>0,C<∞ such that for all finite a,
(M) Λ_0(a)≤η implies Λ_p(a)≤C,
and there exists δ>0 with ∥|ξ_i|−1∥p≥δ for all but at most one coordinate. Constants η,C are allowed to depend on the sequence and p; asserting threshold η=1 for all distributions is not correct (one sparse variable's nonzero probability can be arbitrarily small). This is an explicit coordinate-law modular test, not an algorithm finite across arbitrary infinite sequences.

In particular for an infinite IID family of copies of a nonzero centered ξ∈Lp (normalize), put Y=ξ−ξ′ (or ξ if symmetric), and M_0,M_p as above. Then SPR iff |ξ| is not almost surely constant and
sup_{0<s≤s_0} M_p(s)/M_0(s)<∞ for some s_0>0.
Equivalently there exist C,T>0 such that for all t≥T,
t^{-p} E[|Y|^p 1_{|Y|>t}] ≤ C [t^{-2} E[Y²1_{|Y|≤t}] + P(|Y|>t)].
Normalization does not affect the condition after changing cutoff T. Infinite iid needed in necessity of ratio criterion; finite iid families use general modular criterion (automatically A if finite-dimensional).

## 2. Elementary probability and moment modular equivalences

For finite a let U_i=a_iY_i independent symmetric real random variables, Z_i=U_i², V=Σ_i Z_i, W_i=min(Z_i,1), W=Σ_i W_i, λ=EW=Λ_0(a), r=p/2∈[1/2,1]. Then Σ U_i has same law as Σ ε_i U_i for fresh independent fair signs, conditionally on U_i. Conditional second moment is V, fourth moment ≤3V² by expanding signs. If V>0, Paley–Zygmund gives P(|Σε_iU_i|≥√(V/2) | U)≥1/12. Conditional Chebyshev upper tail bound min(1,V/t²) holds. Consequently for any sequence of finite coefficient vectors a^{(n)}, Σ U_i→0 in probability iff V→0 in probability: if V exceeds 2t² with probability bounded below, sign lower gives nonzero tail at t; converse integrate conditional Chebyshev using bounded continuous function min(1,V/t²). This is law-based, so no need all rows coupled.

Now V→0 in probability iff λ=Λ_0(a^{(n)})→0. Indeed P(V>t) ≤ P(some Z_i>1) + P(W>t) ≤ λ+λ/t, proving sufficiency. Conversely independence and 0≤W_i≤1 give EW²≤λ²+λ. If λ bounded below by ε>0 along a subsequence, Paley–Zygmund yields P(V≥λ/2)≥P(W≥λ/2)≥λ/[4(1+λ)] bounded below, contradicting V→0. Thus exact convergence-in-probability equivalence.

Likewise conditional Jensen for p≤2 and sign smallball give
2^{−p/2}/12 E V^r ≤ E|Σ U_i|^p ≤ E V^r.
We show E V^r bounded uniformly along any coefficient vectors iff Λ_p(a) bounded. Let L=Σ E[Z_i1_{Z_i≤1}], B=ΣE[Z_i^r1_{Z_i>1}], so Λ_p=L+B. Split V at 1; by subadditivity of t^r and Jensen on small terms,
E V^r ≤ L^r+B.
Conversely if E V^r≤D, the preceding Paley–Zygmund bound (for λ≥1 probability≥1/8) implies λ≤max(1,2(8D)^{1/r}), hence L≤λ bounded. Let N=Σ_i1_{Z_i>1}. Deterministically for N≥1, Jensen implies Σ_{Z_i>1} Z_i^r ≤ N^{1−r} V^r. Therefore V^r≥Σ_i Z_i^r1_{Z_i>1}(1+N_{−i})^{r−1}, also valid N=0, where N_{−i}=Σ_{j≠i}1_{Z_j>1}. Independence and Jensen for convex decreasing t↦(1+t)^{r−1} (constant1 if r=1) give
E V^r ≥ Σ_i E[Z_i^r1_{Z_i>1}] E[(1+N_{−i})^{r−1}] ≥ B(1+λ)^{r−1},
since EN_{−i}≤λ. Thus B is bounded in terms of D,p. This proves the claimed moment-modular equivalence with uniform constants. These elementary estimates are related to classical independent-sum Musielak–Orlicz norm comparisons; we make no new norm-comparison priority assertion.

For original centered f=Σ a_iξ_i, write independent copy f′, so Σ U_i=f−f′. Jensen in the independent copy gives ∥f∥p≤∥f−f′∥p≤2∥f∥p, also ∥f∥1≤∥f−f′∥1. If original variables symmetric and use Y_i=ξ_i, then Σ U_i=f and no symmetrization needed. In either case uniform boundedness of Λ_p iff uniform boundedness of original ∥f∥p. Convergence f_n→0 in probability always gives symmetric sums→0 in probability via union bound.

## 3. Modular criterion is equivalent to A

Suppose A holds, equivalently strong embedding in probability. From base theorem proof §1, bounded subsets of E have uniformly integrable first moments (for p=1 via dispersion/Rosenthal reflexivity/Dunford–Pettis), and unit norms satisfy ∥f∥1≥ab>0. If (M) failed for every η,C, choose a^{(n)} with Λ_0≤1/n and Λ_p>n. The probability equivalence gives f_n−f'_n→0 in probability (or f_n symmetric direct case). Moment modular equivalence forces ∥f_n∥p→∞: otherwise some subsequence bounded would have bounded Λ_p. Divide by ∥f_n∥p and denote unit sequence g_n. Then g_n−g'_n→0 in probability, and normalized original unit sequence plus its copy have UI first moments, hence their differences do too (for UI of differences use |x−y|1_{|x−y|>R}≤2|x|1_{|x|>R/2}+2|y|1_{|y|>R/2}). Therefore ∥g_n−g'_n∥1→0, contrary to ∥g_n−g'_n∥1≥∥g_n∥1≥ab. For symmetric direct case same argument simply uses g_n itself. Thus M necessary.

Conversely assume (M) and A fails. Choose finite sum unit f_n→0 in probability; this is possible because finite sums norm dense and a small Lp perturbation gives a small probability perturbation, then normalize. Thus symmetric sums→0 in probability, giving Λ_0(a^{(n)})→0. Fix any R≥1. For λ≥0 pointwise min(R²λ,1)≤R² min(λ,1), hence Λ_0(Ra^{(n)})→0. Eventually ≤η, so Λ_p(Ra^{(n)})≤C. By moment comparison, ∥R f_n∥p≤K(C,p), independent of R and n (sym Jensen). But ∥R f_n∥p=R. Choose fixed R>K(C,p) to contradict. Therefore (M) iff A. Combined with base Theorem, proves the general coordinate-law characterization, including p=1. No high-moment uniform integrability is assumed in p>1, only what A itself gives at p=1.

## 4. IID reduction and examples

For infinite iid copies all M_{i,0}=M_0, M_{i,p}=M_p. Since Y nonzero, M_0(s)>0 for s>0, continuous and nondecreasing, M_0(s)→0 as s↓0 by dominated convergence. Assuming M, for small s with M_0(s)≤η/2 choose a vector of n=floor(η/M_0(s)) copies of coefficient s. Then Λ_0≤η, Λ_p=n M_p(s)≤C, and n≥η/(2M_0(s)). Thus M_p(s)/M_0(s)≤2C/η. Conversely if M_p(s)≤D M_0(s) for s≤s_0, choose η<M_0(s_0). Then Λ_0≤η forces every nonzero coefficient below s_0, so Λ_p≤DΛ_0≤Dη. The coordinate magnitude condition B reduces exactly to ∥|ξ|−1∥p>0 (not constant magnitude) because infinitely many coordinates identical. Substituting t=1/s into the moment formulas yields displayed tail test: the common small-square term in numerator and denominator is already bounded by denominator; all nonnegative terms. For arbitrary ξ with non-unit norm, scale first; that just rescales t.

If ξ has finite second moment and nonconstant magnitude, then for every 1≤p≤2 the tail test holds (in fact M_p(s)/M_0(s)→1 as s↓0). Indeed M_0(s)/s²→EY² by monotone convergence, M_p(s)≤s² EY²; also M_p≥M_0. Thus iid centered finite-variance non-Rademacher spans do SPR in all Lp below or equal2, no uniform >2 moment needed. The independent-model counterexample from parent is not iid, so this is consistent.

A contrasting family for each 1≤p<2: symmetric ξ with P(|ξ|>t)=t^{-p}(log t)^{-2} for t≥e (fill distribution below e to be nonzero; e.g. remaining mass at 1, independent sign). This gives finite p-moment by tail integration and nonconstant magnitude. Use Y=ξ directly (symmetric option). The denominator in tail criterion is O(t^{-p}(log t)^{-2}): truncated second moment E[Y²1_{≤t}]≤2∫_0^t uP(|Y|>u)du=O(t^{2-p}(log t)^{-2}) by l'Hôpital for 2−p>0, and tail probability exact. The numerator is at least t^{-p}p∫_t^∞ u^{p−1}P(|Y|>u)du = p t^{-p}/log t. Hence ratio diverges and these iid spans fail SPR. This failure is due to dispersion condition, not magnitude. Standard symmetric α-stable laws with p<α<2 give finite ratio by corresponding power tails, agreeing with known positive examples in FOPT Section4 (credit; no need for a new stable-law theorem). These contrast the two independent obstructions. No general iid norm characterization priority claim beyond classical Orlicz theory; novelty scope is exact SPR application and distinction.
