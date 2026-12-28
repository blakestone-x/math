# Exact stretched-exponential tail rate of the drawn-width profile

Two independent mathematical/source audits passed. Distinct extension of known profile and maximum-height results. Historical priority and external review remain provisional.

## 1. Source, prior, and actual remaining question

D. Aldous and S. Janson, The Critical Beta-splitting Random Tree II: Overview and Open Problems, arXiv:2303.02529v3, https://arxiv.org/html/2303.02529v3, §6.1.1 following Eq. (75), Open Problem 15 and Appendix E, ask about the bottom-aligned drawn-width profile. A leaf's height is zero and every parent has height one plus its higher child's height. At any real h≥0, count vertical edges with child height ≤h and parent height ≥h+1, i.e. that cover the whole unit-height band, with no stem above the root.

Mandatory exact prior: Zixuan He, Occupation, length, power and width laws for critical beta-splitting trees, WRS-P006607-v1, Dec 10, 2026, https://worldresearchstate.com/research/papers/WRS-P006607/v/1/. Direct primary PDF text examined. Theorem 4 pp. 6–9 gives the exact integer/open-band identities, deterministic limiting profile w_j and its unweighted L²(ℓ¹) LLN, finite-dimensional Gaussian law, and tail bounds Eq. (15)
  1/√2 ≤ liminf_j (-log w_j)/√j ≤ limsup_j (-log w_j)/√j ≤ 1/√C_ht.
PDF p. 9 Scope explicitly says these bounds do not determine a single exact tail constant. The upper rate bound (i.e. lower w_j) uses Ma's maximum-height theorem and is PRIOR. His Theorem 2 gives exact first-order expected drawn length. All previous OP15 profile results, and OP8/OP16 conclusions, are credited. A separate internal companion (27029B with addendum 7162B) proves a whole-profile Gaussian limit and exact nullspace, not the remaining precise tail constant; no duplication.

Heng Ma, The Height of Discrete-Time Critical Beta-Splitting Trees, arXiv:2609.14329v2, https://arxiv.org/html/2609.14329v2, Theorem 1.1, Lemma 2.6, gives the sharp maximum-height theorem
  B_m/(log m)^2 → C_ht=θ_*/[2κ(θ_*)]=1/[2κ′(θ_*)]
in probability (indeed a.s. under the canonical coupling and every finite L^p), where κ(θ)=ψ(θ)+γ, θ_*>1 is uniquely characterized by θ_*κ′(θ_*)=κ(θ_*), and θ_* maximizes κ(θ)/θ. C_ht≈0.976. The proof uses rescaled exponential edge lifetimes and continuum largest-fragment speed, inspired by Dyszewski et al., and it relies on classical homogeneous-fragmentation additive martingale/large-fragment results (Bertoin and Kyprianou–Lane–Mörters). These mechanisms and the maximum-height constant are PRIOR. The new step below is the simple killed FINITE restriction block-power supermartingale giving an all-size probability bound uniformly enough for the width mixture. It avoids any asymptotic empirical mass occupancy replacement and thus any hidden large-deviation interpolation assumption.

Current direct WRS library of 13,749 papers: 'drawn width' 21 results, only relevant He P006607, and 'beta-splitting width tail' exactly one result, He P006607. Diderot current 330 papers direct 'beta splitting' zero. Conventional exact title/author/width-tail searches and indexed Luminary, Hexagon, Evidence Press return He/Ma prior or other tree statistics; no matching exact tail constant found. Public live repo code search previously found historical OP8 all-scale kernel, all-real-superlinear moment companion and joint spatial-clock companion, not this deterministic tail. Prior provisional; this closes a precise remaining follow-up in He, not a first answer to OP15.

## 2. Exact statements

Let B_m be maximum graph-depth (root bottom-aligned height) of the discrete critical beta-splitting tree with m leaves (B_1=0). Its strictly positive ordered split law is
  q_m(i)=m/[2H_{m-1} i(m-i)], 1≤i<m,
with H_r=∑_{l=1}^r 1/l, and the two subtrees independent conditional on sizes. Write a(m)=H_{m-1}/[(m-1)ζ(2)], m≥2. He proved that normalized widths converge to the integer profile
  w_j=∑_{m≥2} π_m P(B_m>j),  π_m=a(m)/m,
and the open interval profile w_j^◦=2w_{j+1}−w_j (the limit at every j<h<j+1). Indeed ∑_{m≥2}π_m=1, since ∑_{m>l}1/[m(m−1)]=1/l. π is the limiting probability mass for the size of a uniformly sampled internal clade (as there are n−1 internal clades and the expected number of each size is n a(n,m)/m). Define C= C_ht and λ_*=1/√C=√[2κ(θ_*)/θ_*]≈1.012.

**Theorem.** The full deterministic width-tail rate is
  lim_{j→∞} (-log w_j)/√j = lim_{j→∞} (-log w_j^◦)/√j = λ_*.        (1)
Moreover, let M~π and conditionally draw a fresh size-M tree. For every ε>0 there is c_ε>0 such that, for all sufficiently large integer j,
  P(|log M/√j−λ_*|≥ε | B_M>j) ≤ exp(−c_ε√j).                    (2)
For open-band width, define its parent-size law ν_j^◦ as follows: weight each fresh size-m clade by π_m times its expected number of outgoing edges that span the band of any j<h<j+1, and normalize by w_j^◦. The same exponential concentration (2) holds for M under ν_j^◦ (without a separate height conditioning), and likewise for the analogous integer-band edge-parent size law ν_j. These laws are deterministic normalized expected limiting edge counts, not a claim about sampling from an individual finite tree as n,j move jointly.

In particular the limiting typical-internal-clade height B_M has exponential √B moments for every η<λ_* and no finite such moment for η>λ_*. No claim at η=λ_* or of an exact tail prefactor.

## 3. A uniform finite-tree maximum-height bound

For any θ>1 define for integer s≥2
  R_s(θ)=(1/s)∑_{i=1}^{s−1} [1−(i/s)^θ−(1−i/s)^θ]/[2(i/s)(1−i/s)].
The summand's function is continuous on [0,1] after extending at endpoints by θ/2: near x=0, numerator θx−x^θ+O(x²), denominator 2x(1−x), and similarly at 1. Thus
  R_s(θ) → ∫_0^1 [1−x^θ−(1−x)^θ]/[2x(1−x)] dx = κ(θ).
For the identity, symmetry changes denominator 2x(1−x) to 1/(1−x). Then the numerator equals (1−x^{θ−1})+(1−x)x^{θ−1}−(1−x)^θ. The latter two contributions integrate to 1/θ−1/θ=0, so expand (1−x)^{-1} and integrate to get ψ(θ)+γ. The integrand is strictly positive on (0,1). Set q_K=inf_{s≥K}R_s(θ)>0 for any fixed integer K≥2. As K increases q_K→κ(θ).

Use the canonical finite continuous-time tree CTCS(m): given the discrete shape, independent internal clade lifetimes are exponential of rate H_{s−1} for clade size s. Equivalently its ordered transition rate to daughter sizes i,s−i is r_s(i)=s/[2i(s−i)]; this is the exact source law, not a new coupling. Stop (kill) each particle or clade as soon as size<K; it cannot subsequently return to ≥K. This gives an ordinary finite-state continuous-time branching process starting at size m≥K. Times beyond the last retained split have no active clades. Define its additive normalized power
  F_t=∑_{active clades C}|C|^θ/m^θ.
The generator at a clade s≥K, if all daughters retained for the calculation, contributes −R_s(θ)(s/m)^θ. Indeed divide Σ_i r_s(i)[i^θ+(s−i)^θ−s^θ] by m^θ and substitute i/s. Removing small daughters only decreases the generator further. Hence drift of F_t is ≤−q_K F_t. On finite time intervals boundedness of the finite-state jump process and its rates justifies compensation or the semigroup inequality, proving W_t=e^{q_K t}F_t is a nonnegative supermartingale. It starts at W_0=1 exactly.

Let R=log sup_{t≥0} W_t, including t=0. Infinite horizon Doob maximal inequality by finite-horizon exhaustion gives
  R≥0,   P(R>r)≤e^{-r}, r≥0.                                    (3)
This holds uniformly in all m≥K. Càdlàg sample paths make the supremum measurable. At any time t with active clade size s, its normalized weight is at most F_t, so
  log s ≤ log m−max(0,(q_K t−R)/θ).
Here the trivial s≤m gives the extra maximum with zero. Put z=1+log m. Since H_{s−1}≤1+log s, every active clade's instantaneous split rate is bounded by
  [z−max(0,(q_K t−R)/θ)]_+.
This positive part also majorizes the rate 0 when no clade is active. Therefore along EVERY sampled lineage up to its first entrance into size<K, simultaneously, its rescaled chronological height is at most
  ∫_0^∞ [z−max(0,(q_K t−R)/θ)]_+ dt
  = zR/q_K + θ z²/(2q_K).                                     (4)
At t up to R/q_K the integrand equals z; afterward a triangle of area θ z²/(2q_K). This controls all lineages without summing over m tags, and the finite-m cut avoids continuum small-mass effects.

Now choose a deepest discrete leaf by a fixed deterministic label or address rule, using only the discrete tree (not lifetimes). On B_m>j, at most K−1 height increments can follow the first clade of size<K, since any binary tree on s<K leaves has depth at most s−1. Hence the chosen path has L≥j−K retained internal vertices. Conditional on the discrete tree, the duration of each retained vertex multiplied by its split rate is an independent Exp(1), and their sum is Gamma(L,1). This assertion is conditional on the SHAPE ONLY; no assumption of independence from W_t or R is needed. For every fixed 0<δ<1 and all sufficiently large j (depending on δ,K), L≥(1−δ/2)j on B_m>j. The elementary exponential Chernoff lower-tail bound gives
  P(Gamma(L,1)<(1−δ)j | discrete tree) ≤ exp(−c_δ j)
uniformly for all such L, e.g. by first comparing to the sum of ⌈(1−δ/2)j⌉ exponentials. Therefore on averaging over discrete trees,
  (1−exp(−c_δ j))P(B_m>j) ≤ P(rescaled retained maximum ≥(1−δ)j).
By (3)–(4), for all m≥K and all sufficiently large j,
  P(B_m>j) ≤2 exp(−[q_K(1−δ)j/z−θ z/2]_+), z=1+log m.        (5)
No dependence on m appears in the factor or error. When the square bracket is nonpositive the right is 2, harmless; when positive it follows by R≥that threshold (Doob bound works for ≥ as well by taking smaller thresholds). For m<K and j≥K, P(B_m>j)=0 identically.

This uniform inequality is the new supporting estimate. It also works for every fixed θ>1, K≥2, δ∈(0,1) with exactly the stated large-j threshold. It is not claimed to give exact B_m large deviations separately for an arbitrary growing m.

## 4. Sharp mixture upper bound and dominant sizes

Choose θ=θ_*. We have θ_*>2: at θ=2, κ(2)=1 and κ′(2)=ζ(2)−1, so 2κ′(2)−κ(2)=2ζ(2)−3>0. The unique root θ κ′−κ=0 occurs above 2, since derivative θκ″<0 and the root exists by Ma Lemma 2.6.

Fix K,δ temporarily, q=q_K(1−δ)>0, λ_q=√(2q/θ). For all z>0,
  E_j(z)=z+[qj/z−θ z/2]_+ .
Set x=z/√j. The normalized function is
  e_q(x)=x+[q/x−θ x/2]_+
        =q/x+(1−θ/2)x, 0<x≤λ_q;
         x, x≥λ_q .
Because θ>2, the first branch is strictly decreasing (derivative −q/x²+1−θ/2<0), the second strictly increasing. Its unique global minimum is λ_q at x=λ_q. It tends to infinity at both boundaries of (0,∞). Thus E_j(z)≥λ_q√j and ≥z.

For each integer r≥1 take the logarithmic bin r≤1+log m<r+1. Elementary integral comparison of π_m=H_{m−1}/[ζ(2)m(m−1)] gives its total mass ≤C(1+r)e^{-r}, also true for initial finite bins by increasing C. Applying (5) and this mass bound, the contribution of such a bin to w_j is ≤2C(1+r)e^{-r} sup_{z∈[r,r+1)} exp(−[qj/z−θz/2]_+). Equivalently bounded by C′(1+r) sup_{z∈[r,r+1)} exp(−E_j(z)) since z−r<1. For any fixed 0<ρ<1,
  E_j(z)≥(1−ρ)λ_q√j+ρ z.
Sum bins to obtain w_j≤C_ρ exp[−(1−ρ)λ_q√j] for all sufficiently large j. Let j→∞, then ρ↓0, K→∞, δ↓0, obtaining
  liminf_j (−log w_j)/√j ≥ √(2κ(θ_*)/θ_*)=λ_*.
The old He lower bound on width, repeated for completeness: fix d>λ_*. For m∈[⌈exp(d√j)⌉,2⌈exp(d√j)⌉] and j large, Ma's height limit gives P(B_m>j)≥1/2 uniformly, since j/(log m)^2≤1/d²<C. Uniformity just means the convergent sequence of probabilities for all sufficiently large m. The total π-mass over this interval is ≳√j exp(−d√j), by elementary bounds on harmonic numbers and summation of m^{-2}. Thus limsup ≤d; let d↓λ_*. This proves exact integer rate in (1).

For concentration, fix ε>0 and restrict to bins meeting |log m/√j−λ_*|≥ε. For all sufficiently large j, all z in each such bin satisfy |z/√j−λ_*|≥ε/2 (both shifts at most 2/√j). At q=κ(θ_*) the normalized function e_q has unique minimizer λ_* and diverges at 0,∞, so its infimum over this closed-away set exceeds λ_* by some 4c>0. This strict gap persists for all q sufficiently close to κ, by uniform convergence on compact x intervals and common divergence at the boundaries for q bounded below. Fix such K,δ to make q close, and choose ρ small enough that (1−ρ)(λ_*+2c)>λ_*+c. The same bin estimate with E_j≥(λ_*+2c)√j on the restricted set gives total mass O(exp[−(λ_*+c)√j]). Dividing by w_j=exp[−(λ_*+o(1))√j] proves (2) after reducing c. Thus the width tail arises exponentially predominantly from clades with typical heights on the scale C(log m)^2 rather than from an atypical far-smaller subtree. No sharp subleading or window law inferred.

## 5. Open bands and edge-parent size

For any fixed j, define the finite local toll L_j(T_m) to be the number (0,1 or 2) of the root's outgoing edges spanning the whole integer band [j,j+1], and L_j^◦(T_m) analogously spanning [h,h+1] for j<h<j+1. The latter is equivalent to child height ≤j and root height ≥j+2. The integer version requires child height ≤j and root ≥j+1. The two finite-n width counts are the sums of these tolls over internal parent clades. In particular 0≤L_j^◦≤L_j≤2 1_{B_m>j}. The expected size-m contribution divided by n is exactly [a(n,m)/m] E L_j(T_m), or open analog, by conditional fresh subtree law following parent size reveal and the tag-count identity. For fixed j, taking n→∞ gives deterministic parent-size intensity π_m E L_j(T_m). The total intensity equals w_j (resp. w_j^◦), since the finite-size limits hold and the uniform m>M tail of a(n,m)/m is O(log M/M) via He's dyadic visit bound (or total positive error sum). Expected normalized widths converge to the known profiles by He. This establishes the claimed normalized edge-parent laws whenever the limiting width is positive.

For the open-band lower bound fix d>λ_* and the same m interval used above. At m≥3 the probability of either root child being a leaf is q_m(1)+q_m(m−1)=m/[H_{m−1}(m−1)]≍1/log m. Conditional on that event, the other child is a fresh size-(m−1) tree. For all m in the specified interval, Ma's limit implies P(B_{m−1}≥j+1)≥1/2 for all sufficiently large j. Then root height=1+B_{m−1}≥j+2 and the edge to the leaf spans the entire open band. Consequently E L_j^◦(T_m)≥c/log m there. Summing over interval gives w_j^◦≳exp(−d√j). The upper bound w_j^◦≤w_j and d↓λ_* complete the rate proof for open bands. This lower bound specifically prevents possible cancellation in the prior formula 2w_{j+1}−w_j; it does not assume w_{j+1}/w_j→1. For integer or open-band local toll, the restricted size mass is at most double the corresponding restricted π_m P(B_m>j), already proven exp[−(λ_*+c)√j]. Divide by w_j or w_j^◦ using (1), proving the parent-size exponential concentration.

Finally the survival probability under π is w_j exactly, giving the claimed √B exponential-moment critical constant by ordinary tail integration (strict inequalities only). No claim on exact convergence at the boundary.

## 6. Scope

The new result is the sharp deterministic log-tail constant for He's remaining width-profile question and matching concentration of dominant logarithmic source sizes, for the exact bottom-aligned critical beta-splitting model. The known Ma maximum-height theorem, He's first-order profile and one rate inequality, exact draw identities, and CTCS split clocks are fully credited. The proof's finite-state power supermartingale is an elementary adaptation of classical fragmentation additive martingales, and the large-deviation optimization relies essentially on θ_*>2; no analogous result claimed for arbitrary fragmentation/model. The separate whole-profile weighted CLT and covariance nullspace are not reproved or counted again. No joint n,j moving-window limit, no exact prefactor, no external peer approval or Lean certification. 


[Hypercube audit](Audit-Tail-Hypercube.md) · [Geometry audit](Audit-Tail-Geometry.md).
