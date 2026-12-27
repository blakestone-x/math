# Random Verblunsky coefficients: stationary interior-zero process and exact rare-origin k-zero law, uniformly in degree

Candidate mathematical theorem, 2026-12-28. No public edits, first-priority or accepted-solution claim. **Simon conjecture already solved by the source**, not a new claim here. Distinct local and stationary probability laws significantly sharpen qualitative concentration and O(log n) interior zero count.

## 1. Exact primary source and prior

Dmitry Zaporozhets, *A criterion for the concentration of zeros of orthogonal polynomials on the unit circle, and random Verblunsky coefficients*, arXiv:2612.41390v1 (Dec24 2026), https://arxiv.org/html/2612.41390 . Source Theorem1.2 lines88–100 gives deterministic necessary/sufficient unit-circle concentration via recent non-exponentially tiny coefficient; Proposition1.3 quantitative bound (1.5); Theorem1.4 independent coefficients with uniform positive chance away from zero gives a.s. O_r(log n) interior count; Theorem1.5 lines129–132 proves **Simon’s conjecture in full**, all nontrivial stationary ergodic coefficients. Credit exact previous theorem, no unresolved Simon claim. Source Figure1 explicitly illustrates that tiny last coefficient may generate only one deep zero, while a block of tiny recent coefficients generates many. We quantify stationary interior point process and rare multiple near-origin zeros via exact hierarchy of recent coefficients, not a repetition of the macroscopic theorem.

The Schur recursion, finite Blaschke product for reversed-polynomial ratio, hyperbolic metric Schwarz-Pick contraction, Jensen/Rouché/Hurwitz, coefficient-root Jacobian and Vandermonde integral are classical. Source §2.4/§3 explicitly credits Simon monographs, Khrushchev Schur algorithm and Blaschke estimates. Earlier Davies–Simon [source ref5], Stoiciu [source refs] study local zeros near unit circle for particular random coefficients; Killip–Nenciu circular beta-ensemble model independent degree-dependent coefficients; do not claim those edge processes. Source Zaporozhets Proposition1.3 used explicitly for a.s. log-count corollaries below. Conventional targeted queries random Verblunsky stationary Schur interior point process, rare small-radius k-zero law, exact source and WRS indexed source ID surfaced Zaporozhets, earlier random OPUC spectral/local-angle literature and Bernoulli Verblunsky thesis, no direct matching exact near-origin hierarchical coefficient scaling theorem. Live blakestone-x/math exact source 2612.41390 search zero at latest check. Priority provisional; no exhaustive registry or external endorsement.

## 2. Setting and results

Write source Szegő recursion for arbitrary sequence α_j∈D:
 Φ_{n+1}(z)=zΦ_n(z)−barα_n Φ_n^*(z),  Φ_{n+1}^*(z)=Φ_n^*(z)−α_n zΦ_n(z), Φ_0=Φ_0^*=1.
Set b_n=Φ_n/Φ_n^*: finite Blaschke product, analytic |b_n|≤1 in D, same interior zeros as Φ_n with multiplicity (all Φ_n zeros in D, reversed polynomial none). Then
 b_{n+1}(z)= (z b_n(z)−barα_n)/(1−α_n z b_n(z)),  b_n(0)=−barα_{n−1} for n≥1. (1)
Let `Z(f)` denote the locally finite zero counting measure on D of any nonidentically-zero bounded analytic f. Let N_n(r)=Z(b_n)(closed disc radius r).

**A. Stationary interior zero process.** For a two-sided stationary ergodic sequence α_j∈D with P(α_0=0)<1 (or natural two-sided extension of one-sided stationary ergodic source), there exists a stationary ergodic nonzero analytic bounded chain b_t^∞, defined by infinite past recursion (1), canonically coupled with b_n (from original positive-time prefix), so for each R<1,
 sup_{|z|≤R}|b_n(z)−b_n^∞(z)|≤C_R R^{n−1}, n≥1.                       (2)
For every fixed finite window of integer offsets, interior zero configurations of b_{n+j} converge jointly in distribution, vague topology on D, to those of stationary b_j^∞. The empirical probability law of the sequence of such windows converges almost surely weakly to this same law. At any fixed radius r<1 for which stationary function almost surely has no zero on |z|=r (all but at most countably many r), N_n(r) converges in distribution to N_∞(r):=Z(b_0^∞)(closed disc r), jointly at finite windows/radii. For iid α not all zero, these interior counts have uniform exponential tails for fixed r, and thus convergence of all positive moments at such radii. Additionally a.s.
 - if P(α=0)=0, N_n(r)=o(log n) for every fixed r<1;
 - if 0<p_0=P(α=0)<1 and nonzero coefficients bounded below in magnitude by δ>0 a.s., limsup N_n(r)/log n=1/log(1/p_0) for every fixed 0≤r<1.
No exact limsup constant claimed for atom0 plus arbitrary nonzero coefficients accumulating at0.

**B. Exact near-origin rare law, uniform degree including stationary limit.** Let α_j iid in D. Assume p_0=P(α=0)<1 and genuinely regularly varying local coefficient law with asymptotic isotropic angular distribution: for β>0,c>0,
 r^{−β} P(barα/r ∈ · , α≠0) → c ν_β(·) as r↓0, vaguely on C,
where ν_β(dz)= [β/(2π)] |z|^{β−2} d²z (so ν_β(disc radius R)=R^β). Equivalently radial power tail P(0<|α|≤r)∼c r^β and asymptotic uniform polar angles in this rescaled sense; exact rotationally invariant coefficient law plus radial power suffices. We use full vague convergence (not merely radial) for coefficient shape integral. More general absolutely continuous homogeneous angular limit works with integral before simplification, see §5.

Fix k≥1. Let I⊆{0,...,k−1} be prescribed pattern of nonzero among latest k coefficients, with j indexing age j=0 latest, j=k−1 oldest among those k. For finite n≥k+1,
 E_{n,I} = {α_{n−1−j}≠0 iff j∈I, 0≤j≤k−1}.
For stationary b_0^∞ use indices −1−j. Define d(I)=Σ_{j∈I}(k−j), and
 J_{k,β,I}=∫_{{u∈C^I: z^k+Σ_{j∈I}u_j z^j
                        \text{ has all k zeros in } |z|<1}}
                 ∏_{j∈I} ν_β(du_j).                                  (3)
For every nonempty I with p_0>0, and also I full if p_0=0,
 P(N_n(r)≥k, E_{n,I}) =
 [p_0^{k−|I|} c^{|I|} E|α|^{β|I|} J_{k,β,I} + o(1)]
                        r^{β d(I)},                                  (4)
as r↓0, with o(1) **uniform over every integer n≥k+1**, and same stationary limit. Convention p_0^0=1. If p_0=0 and I not full event probability0, exactly. If I empty event all k latest α exactly0, count≥k automatic and probability p_0^k exactly. J finite strictly positive. All roots counted multiplicity; closed vs open r makes no asymptotic difference.

In particular when p_0=0:
 P(N_n(r)≥k) ∼ c^k E|α|^{kβ} J_{k,β,full} r^{β k(k+1)/2},            (5)
uniform n≥k+1 and stationary. For β=2 the coefficient integral exact
                 J_{k,2,full}=1/k!,                                  (6)
therefore near-origin k-zero probability of order r^{k(k+1)}, explicit prefactor c^k(E|α|^{2k})/k!. This includes smooth positive density at origin (c=π density(0)) without requiring global rotation invariance away origin. For p_0>0, aggregate leading correction to exact zero run:
 P(N_n(r)≥k) = p_0^k + [p_0^{k−1} c E|α|^β + o(1)] r^β.               (7)
More informative separate pattern estimates (4) distinguish all scales, even where aggregate higher-order remainders would mask them. For n=k same pattern formulas with E|α|^{β|I|} replaced by1; if n<k event impossible. n=k exceptional case explained because initial b_0=1. Source does not provide these interior rare-tail laws.

## 3. Analytic chain from infinite past and ergodic zero behavior

For z∈D define automorphism T_{α,z}(w)=(zw−barα)/(1−αzw), as (1). On unit disc Poincaré metric, multiplication w↦z w contracts distances by at most |z|: infinitesimal derivative ratio |z|(1−|w|²)/(1−|z|²|w|²)≤|z|; integrate along paths/geodesics. Möbius automorphism (u↦(u−barα)/(1−αu)) is isometry. Thus T contracts by ≤R uniformly |z|≤R. Even if initial w lies on unit boundary, first multiplication puts it in radius R disc; images under the automorphism have hyperbolic distance bounded by fixed diameter C_R. After m iterations ending time t, distance between outputs for any two bounded analytic initial values ≤C_R R^{m−1}; hyperbolic dominates Euclidean, same bound in |.|. 

For each t, build b_t^{(m)} by starting value1 at t−m and iterating m coefficients. Compare b_t^{(m)} and b_t^{(m+ℓ)}: after shared latest m coefficients, preceding value in closed unit disc, hence ≤C_R R^{m−1} uniform. Cauchy for all compact disks, analytic limit b_t^∞; recursion inherited and stationary measurable shift-covariant factor of two-sided sequence, hence ergodic. b_t^∞(0)=−barα_{t−1} in D, so not constant unimodular. If b_t^∞≡0, then α_{t−1}=0 and z b_{t−1}^∞≡0 by (1), recursively all past coefficients zero. Ergodicity and P(α≠0)>0 imply nonzero coefficients occur with positive frequency in infinite past almost surely, so b_t^∞ nonidentically zero for every integer t on common full event. (2) follows comparing finite prefix b_n starting b0=1 and stationary past starting b_0^∞. Deterministic no moment/separation assumption.

In bounded analytic functions with locally uniform topology (compact by Montel, allowing zero and boundary constants), zero point-measure map f↦Z(f) is continuous at nonzero analytic functions: any compact domain whose boundary avoids limit zeros, Rouché around isolated zeros and uniform-away-zero elsewhere, gives multiplicity matching and vague convergence. For finite windows, deterministic locally uniform discrepancy (2)→0; stationary vectors b_{n+j}^∞ each have same law as b_j^∞; hence joint convergence by Slutsky and continuous mapping at a.s. nonzero functions. Likewise radii counts continuous when no limit root on boundary. For any R<1, exceptional radii countable: random finite measure of zero radii in [0,R], divided by 1+N_∞(R), has expectation finite and an atom at a radius iff positive chance of zero there. Exhaust R↑1. 

Empirical convergence almost surely: for any bounded continuous test of finite window of zero measures, corresponding functional of bounded analytic vectors continuous except where one function identically zero. Let K_δ be compact subset of window vector space on which each coordinate's sup on radius1/2 disk ≥δ. Stationary law of K_δ→1 as δ↓0. By deterministic closeness, if stationary vector in K_δ then finite counterpart in K_{δ/2} for sufficiently large n; zero-window test uniformly continuous on compact K_{δ/2} (continuous zero map there). Thus empirical absolute discrepancy tends≤2||test||∞ P(stationary vector outside K_δ), by Birkhoff. Let δ↓0. Stationary empirical tests converge by ergodic theorem; conclude finite-prefix empirical weak law on Polish finite-window point-measure space using countable convergence-determining bounded continuous class, simultaneously all finite offset windows. This does not assume pointwise zero-location error uniformly in n on rare tiny-function events or exponential convergence of zeros themselves.

For iid exponential tails of counts at fixed r<1, use source Prop1.3: when latest strong |α_j|>δ occurs with lag l, N_n(r)≤C_r(l log4+log1/δ). Lag (truncated to n) has geometric tail with weak-prob p_δ=P(|α|≤δ)<1. If no strong coefficient, N≤n and probability p_δ^n, so uniform exp tail still holds. For stationary chain same inequality: backward arithmetic of source Lemma4.2 gives max radius1/2 norm at least 4^-l δ; Blaschke bound for k interior zeros extends to general bounded nonzero analytic b∞ by removing those finite Blaschke factors (quotient bounded≤1 by standard Schwarz/maximum principle), yielding same C_r. Past strong occurs with geometric age. Thus all fixed moments convergence at continuity radii, via uniform exponential UI. 

For iid p0=0, source lag Borel-Cantelli for each fixed δ with p_δ∈(0,1) bounds limsup N_n(r)/log n ≤C_r log4/log(1/p_δ). Let δ↓0 along countable sequence, p_δ→0, giving o(log n); if p_δ=0 bounded count directly. For simultaneous radii use countable rational R↑1 and monotonic counts. If p0>0 and nonzero coefficient≥δ0, exact zeros append when α_j=0 because Φ_{j+1}=zΦ_j. For terminal zero-run L_n, N_n(r)=L_n+N_{n−L_n}(r) (r≥0) with extra bounded for r>0 by source (1.3) via last nonzero≥δ0 (if all zeros N=n); for r=0 extra=0. Standard longest terminal run limsup L_n/log n =1/log(1/p0): upper union/Borel-Cantelli P(L_n≥k)≤p0^k; lower on disjoint deterministic blocks inside [2^m,2^{m+1}) of k_m=floor((1−ε)log(2^m)/log(1/p0)), probability no all-zero block≤exp(−c 2^{mε}/m), summable; terminal index n≤2^{m+1}, limsup at least same (1−ε) ratio, ε↓0. No claim if nonzero magnitudes arbitrarily tiny.

## 4. Deterministic local root/coefficient hierarchy and uniform polynomial approximation

Fix k≥1 and sufficiently small r depending k. For any analytic |b|≤1 with ≥k zeros (multiplicity) in |w|≤r, remove those k factors (z−w)/(1−bar w z). Quotient analytic bounded by1 (finite factor argument; for each zero use Schwarz via automorphism or boundary maximum), so for |z|≤r,
             |b(z)|≤(2r/(1−r²))^k≤C_k r^k.                            (8)
This holds for finite b_n and stationary b∞ alike. Invert Schur step (1):
 z b_{m−1}(z)=(b_m(z)+barα_{m−1})/(1+α_{m−1} b_m(z)).
If sup_{|z|≤r}|b_m(z)|≤H r^l, l≥1, then |α_{m−1}|=|b_m(0)|≤H r^l, and on |z|=r inverse denominator ≥1−H²r^{2l}≥1/2 for small r. Therefore sup previous on circle ≤4H r^{l−1}, same inside by max principle. Iterate (8) k times (each constant finite depending k only). Necessity:
 N_n(r)≥k ⇒ |alpha_{n−1−j}|≤C'_k r^{k−j}, 0≤j≤k−1.                 (9)
Uniform any degree n≥k, stationary likewise. Choose deterministic coefficient box radius L large enough to dominate all C'_k and all binomial(k,j)+1. 

Conversely for local asymptotic, set a_j=barα_{n−1−j}/r^{k−j}, assume |a_j|≤L. Prior analytic H=b_{n−k} bounded≤1, independent trailing block under iid. On every fixed disk |w|≤R (choose R=2), H(rw)=H(0)+O_R(r) uniformly in all such bounded analytic H via Cauchy or Schwarz-Pick. Applying k recursion steps starting by oldest j=k−1 and proceeding to j=0, one checks each step after l applications scales r^l times polynomial:
 r^{-l} b_{n-k+l}(rw) = H(0) w^l − Σ_{j=k-l}^{k-1} a_j w^{j-(k-l)} + O_{k,L,R}(r).
Proof induction: oldest α size r, zH term size r, denominator 1−α z H=1+O(r²), polynomial as claimed. At next step l, α size r^l, z times previous bounded O(r^l), product α z previous O(r^{2l}); division by denominator changes scaled result by O(r^{2l}), and multiplying previous O(r) by w bounded. After k steps,
 r^{-k} b_n(rw) = H(0) w^k−Σ_{j=0}^{k-1} a_j w^j+O_{k,L,R}(r).        (10)
Uniform every degree n≥k, entire allowed preceding history, bounded coefficient box, |w|≤R (rR<1). Let A=−H(0); for n≥k+1, A=barα_{n−k−1} iid coefficient independent newest k; for n=k, A=−1, and for stationary case A=barα_{-k−1}. Thus (10) minus sign times
 P_{A,a}(w)=A w^k+Σ a_j w^j.
The leading coefficient may be zero or arbitrarily small; we will not divide by it in convergence argument, only in final exact coefficient integral on A≠0. This is essential for uniformity.

## 5. Exact rare probability, pattern-specific and uniform n

For any nonempty I, impose zeros exactly among other ages. For j∈I, rescaled nonzero coefficient law restricted |a_j|≤L,
 r^{-β(k−j)} P(barα/r^{k−j}∈da, α≠0, |a|≤L) ⇒ c ν_β(da)|_{|a|≤L}
as finite weak measures (sphere boundary null, vague convergence; local boundedness handles origin, see note below). Trailing independent, multiplying yields normalized measure c^{|I|} ν_β^{⊗I} restricted box, with factor p_0^{k−|I|} for exact-zero others. Leading A independent with fixed law (or deterministic −1). We assume p0>0 for patterns with actual zeros, else those events impossible. 

The possible error in replacing event N_n(r)≥k by polynomial P_{A,a} has all k zeros inside unit circle is contained in
                 min_{|w|=1}|P_{A,a}(w)| ≤ C r                          (11)
by uniform error (10) and Rouché. Indeed if min>C r, both original analytic rescaled b and polynomial have same number of roots in open unit disk and no boundary zero (uniform errors also exclude b zero on circle); polynomial degree≤k, so event ≥k equals all k if A≠0, otherwise false. Min modulus continuous jointly in A and a. Under limiting product measure of A and ν_β^{⊗I}, event min=0 is null regardless of A, including A=0: fix any j∈I, condition A and other a_l; a unit-circle root would require
 a_j = −[A w^k+Σ_{l∈I,l≠j}a_l w^l]/w^j   for |w|=1.
Image of smooth circle map is planar Lebesgue-null, while ν_β is absolutely continuous (even if its power density singular at0; locally integrable β>0). Thus Fubini zero. Polynomial identically0 also null. Weak convergence then normalized mass of (11)→0: for fixed γ>0, limsup≤limit mass of min≤γ (closed set), let γ↓0. This controls uniform n because (10) error independent prior H and degree, A marginal independent identically distributed regardless n≥k+1; no conditional convergence assumption for H needed. The event degree k and all zeros inside is locally constant off min=0 if counting by Rouché; if leading coefficient crosses0 with min>0, degree may drop but interior count locally unchanged and cannot still equal k for lower degree. Thus ordinary weak-limit continuity set. (9) ensures original event lies in box; limiting polynomial stability also inside box since coefficients ≤|A| binom(k,j)≤binom(k,j) (A=−1 for n=k too). All arguments apply closed disc radiusr; exceptional boundary cases bounded by (11).

For A≠0, substitute a_j=A u_j in limiting integral; ν_β invariant angles and homogeneous degree β, yields factor |A|^{β|I|} times J_{k,β,I} (3); if A=0 polynomial degree<k and no contribution. Integrate leading law to obtain (4), uniform n≥k+1 and stationary, and replace by1 if n=k. If I empty, last k α exactly0 ⇒ b_n=z^k b_{n-k}, count≥k (incl radius0) and factor p0^k exactly. J finite from bounded stable polynomial coefficients, positive since for all small |u_j| the z^k term dominates sum on |z|=1, Rouché gives k roots inside; ν positive on each such disc. For full I sum weights k(k+1)/2, yields (5). For p0>0, nonempty pattern with minimal exponent d(I)=1 is uniquely I={k−1}, all latest k−1 zero, oldest trailing coefficient nonzero. Monic polynomial (z^k+u z^{k−1}) has all roots inside iff |u|<1, J=1. All other patterns d≥2 contribute O(r^{2β}), so (7) follows with leading o(r^β), valid uniform degree. No claim aggregate full higher-order series without additional regularity of coefficient law.

For β=2, ν_2=π^-1 planar Lebesgue. Stable monic coefficient volume via unordered roots z_i∈D: complex elementary-symmetric map Jacobian absolute square |Δ(z)|², divide k! off discriminant negligible set. Thus
 J_{k,2,full} = 1/(π^k k!) ∫_{D^k}|Δ(z)|²∏d²z
              = 1/(π^k k!) × k! ∏_{j=0}^{k-1} [π/(j+1)]
              = 1/k!,
using determinant expansion orthogonal monomials over disk. Hence explicit (6), check k1 I=1. 

Local convergence note: stated vague convergence on all C (including origin with nonzero-only rescaled law) ensures masses of fixed bounded disks converge because ν sphere boundaries null. If starting assumption only vague on C\{0} plus radial tail regular variation, missing mass near0 uniformly controlled: r^-β P(0<|α|≤ηr)→cη^β for each fixed η>0, then η↓0; thus same vague convergence on C. If nonisotropic but absolutely continuous homogeneous local limit μ instead of cν, all proof through polynomial event applies, with constant (intint 1_{{P_{A,a}\text{ has }k\text{ roots inside}}} ∏mu(da_j)P_A(dA)) times p0 factors, finite positive if μ charges near0 and A nonzero with positive probability; no rotation simplification. Not claiming for singular angular limits where boundary-null argument can fail. 

## 6. Scope and significance

Theorem A gives full stationary interior point-process/time-empirical behavior for source's arbitrary stationary ergodic class, distinct from normalized zero density on boundary. Theorem B quantifies the local multiple-deep-zero phenomenon of their Figure1, giving exact triangular coefficient rarity scale, coefficients, and finite-degree uniformity beyond elementary Vieta bound or O(log n) count. These do not replace classical angular microscopic boundary statistics or general Simon concentration proved by Zaporozhets. Our fixed-r stationary count convergence excludes at most countably many radii; near-origin small r formulas valid all sufficiently small r (boundary negligibility asymptotically). No assertion growing k with n or r, no exact limsup constant for arbitrary iid atom0 law, no prior external approval. Independent mathematical and source review requested.
