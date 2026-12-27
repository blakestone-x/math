# Greedy concave assignment on the line: exact Palm law of large numbers for all bounded-support densities, finite stable tails and strict asymptotic gap

Mathematical companion, 27 December 2026 UTC; two independent internal cold mathematical audits passed. This is the same Ottolini–Steinerberger program as the preceding deterministic sharp comparison and critical discrepancy candidate, not another separate named solve count. No external acceptance or first-priority claim.

## 1. Sources and prior

Ottolini–Steinerberger, Annales Fennici Mathematici 50 (2025) 549–562, DOI10.54330/AFM.173113, arXiv2307.03140v2 https://arxiv.org/pdf/2307.03140#page=5 , §2.3 asks for sharp expected closest-pair greedy order on iid uniform line samples for 0<p<1/2. Parent audited theorem
the frozen manuscript
17103B SHA9648495f0364a2303fe6412fd35432f5c5e1512b09a2fe4c6976e806aa123cd5 gives exact deterministic worst-case comparison and sharp critical optimal lower. Here we prove an actual finite-sample empirical local limit and exact LLN for greedy p-cost in the integrable phase, for general absolutely continuous common laws of bounded support. A separate worker is deriving a different all-p moment proof; our finite stable-tail extension is an alternative and a self-contained input to local LLN, not a duplicated novelty count. We do not claim the numerical constant is evaluated in elementary functions.

Essential prior: Holroyd–Pemantle–Peres–Schramm, *Poisson matching*, Ann. Inst. Henri Poincaré Probab. Stat. 45 (2009) 266–287, DOI10.1214/08-AIHP170, arXiv0712.1867v3 https://arxiv.org/pdf/0712.1867#page=11 . Proposition 9 proves existence, uniqueness, perfection of stable two-color matching of equal-intensity Poisson processes by iterated mutually closest pairs, under non-equidistance/no descending chain. Theorem 6(ii) proves Palm partner-distance tail O(r^-1/2) in dimension one; its proof physical p.23–24 uses the precise deterministic extreme-bad-points discrepancy inequality that we transfer below to finite samples. Theorem 2 and Theorem 6 give infinite critical moment. Holroyd–Janson–Wästlund, *Minimal matchings of point processes*, Probab. Theory Relat. Fields 184 (2022), arXiv2012.07129 https://arxiv.org/pdf/2012.07129#page=7 , Theorem 4 proves finitary factor coding radius and exact r<1/2 moment finiteness for the infinite stable matching (among broader minimal schemes). Hence neither infinite matching, its finitary property, nor tail exponent is new. We give an explicit finite certificate for arbitrary finite outside completions, and combine actual fixed-size binomial rooted local laws and uniform tail estimates to pass empirical costs.

Goldman–Trevisan arXiv2305.09234, published Ann. Sc. Norm. Sup. Pisa 27(1) (2026), 589–612, https://arxiv.org/pdf/2305.09234#page=2 , Theorem 1.1 gives exact limiting optimal p-cost for all 0<p<1/2 and general common densities with sufficient moments; the optimal constant is credited. Our strict inequality between the two asymptotic constants is not an identification of the optimal constant. The earlier parent source also explicitly discusses the 2024 Bobkov–Ledoux corrected critical upper; no new claim of the correction.

Conventional exact author/title queries for finite-sample greedy concave random matching local limit and LLN stable Palm moment returned the source expected-rate problem and infinite stable matching literature, not the exact finite LLN. Direct indexed specialist queries preceding parent no match; direct archive completeness unresolved. Live exact source prior gates negative before parent; recheck before any release. No first claim.

## 2. Statements

Let X_1,...,X_n red and Y_1,...,Y_n blue be two independent iid samples from a common probability law μ on R. The greedy algorithm repeatedly matches the closest available red-blue pair and removes both; write π_n for the resulting bijection and
    Z_(n,i)=n(Y_(π_n(i))−X_i),  D_(n,i)=|Z_(n,i)|,
    G_p(n)=Σ_i |Y_(π_n(i))−X_i|^p.

First suppose μ has an absolutely continuous density f and bounded support. Let Z be the signed partner displacement under the Palm law of two independent unit-intensity Poisson processes on R, with an extra red point at the origin, in their stable matching. Put c_g(p)=E|Z|^p for 0<p<1/2, finite and positive by the credited prior. Let U~μ independent of Z. At μ-a.e. U we have 0<f(U)<∞. For each fixed h, the vector of position/displacement pairs of the first h distinct labeled red sample points converges jointly in total variation to h iid copies of

    (U, Z/f(U)).                                                   (1)

In particular for each bounded Borel φ on R²,
    n^-1 Σ_i φ(X_i,Z_(n,i)) → E φ(U,Z/f(U))
in L². This implies weak empirical marked-measure convergence in probability. There is no assertion of actual finite match independence.

For every fixed 0<p<1/2,
    n^(p−1) G_p(n) → c_g(p) ∫_R f(x)^(1−p) dx                 (2)
in L^r for all 1≤r<1/(2p), hence in probability and expectation. No claim of almost sure convergence or higher r. The integral is finite by bounded support and Hölder/Jensen. This covers arbitrary measurable bounded-support densities, including vanishing and unbounded densities.

As a self-contained finite-sample bound, if μ has bounded support of span H>0 (even with atoms, any greedy ties),
    E[n^-1 # {i: D_(n,i)>t}] ≤ C min(1,sqrt(H/t)),              (3)
with adjustment of absolute C, all t>0. For uniform [0,1] there exist universal c,C,ε>0 such that for every n large and 1≤t≤ε n,
    c t^-1/2 ≤ P(D_(n,1)>t) ≤ C t^-1/2.                         (4)
This tail exponent finite-window transfer yields
    E G_p(n) ≍_p n^(1−p)            if 0<p<1/2,
                  sqrt(n) log n   if p=1/2,
                  sqrt(n)         if p>1/2,
for every fixed p>0 under uniform law; p≥1 is greedy behavior, not concave optimal cost. The main new focus is (1)–(2), and these tail/order corollaries offer an alternative finite proof to the concurrent all-p worker.

Finally if c_opt(p) is the known Goldman–Trevisan optimal subcritical constant for unit uniform line law, then for 0<p<1/2,
    0<c_opt(p)<c_g(p)≤c_opt(p)/(2−3^p).                          (5)
Strict inequality below comes from a positive-density four-point improvement. The upper uses the preceding deterministic comparison; the strict lower and LLN do not depend on that comparison. Thus under each such f the limiting greedy/optimal cost ratio in probability is the same universal c_g(p)/c_opt(p), strictly greater than one (the nonzero common density integral cancels). This is not the exact numerical ratio or the source's random comparative greedy-versus-Dyck crossover.

## 3. Finite stable matching and local certificates

A red-blue matching is stable if no opposite-color pair not matched to each other are both strictly closer than their assigned partners, where an unmatched point has infinite partner distance. Finite greedy is stable: for any proposed blocking pair, at the step the first of its two endpoints was matched, the other was still available; a greedy minimal edge cannot be longer than their mutual distance. Equal total counts ensure perfection. With no ties, mutually closest pairs are forced in any stable matching by their strict preferences; the iterative mutually closest algorithm yields the unique finite stable matching, agreeing with global closest-pair greedy. We only need stable property and forcing.

For an infinite configuration with no equal positive distances, the credited Proposition 9 yields a perfect stable matching of equal-intensity independent Poissons via the rounds of mutually closest-pair matching. Almost surely each point is matched at some finite round. This holds under red Palm law too: by the Campbell formula every point of the Poisson realization has the property with probability one, so the typical red point has it, and Slivnyak gives the extra origin representation. For completeness in dimension one no descending chain also follows from empty intervals: for any integer L the superposed Poisson process has arbitrarily far left/right gaps longer than L almost surely, and these bound any connected path of steps ≤L in a finite interval with finitely many points. A strictly decreasing-length chain cannot repeat an undirected edge, nor have infinitely many edges among finitely many points. Choose L larger than first step. Non-equidistance is almost sure by diffuse factorial densities. Perfectness and uniqueness are credited, not reproved.

We need a certificate robust to arbitrary finite external completions, not merely a statement about measurable dependence on typical Poisson configurations.

For an infinite stable pair (a,b) matched at round j, distance d(a,b), examine the two closed intervals of that radius around its endpoints. There are finitely many points inside. Every opposite-color point strictly closer to either endpoint than its partner was already removed in an earlier round (otherwise mutual closest at round j fails). For each such blocker, include its earlier matched pair and recursively examine the analogous intervals, down to round 1. No positive-distance ties. Recursion terminates: each branch strictly decreases integer round and branches only to finitely many points. This produces a finite list of pairs and full examination intervals inside some finite [-R,R] centered at the root, assuming root coordinate zero.

Claim every stable matching of any finite configuration agreeing with this infinite one in [-R,R] contains the root pair. Induct on rounds of certified pairs. In round 1 all possible closer partners would be inside examination intervals, where there are none, so strict mutual closest forces the pair. At later round, each possible closer partner is a certified endpoint already forced to a different partner in earlier round. Such endpoints unavailable to the current pair in any matching consistent with those forced edges. With no other closer or equal-length candidate, a stable matching must contain the current pair or both endpoints strictly prefer each other, contradicting stability. Outside points beyond the closed examination intervals cannot be as close. Thus induction forces the root pair, irrespective of matching activity or points outside [-R,R]. A finite collection of certificate pairs, all examined intervals and radii is measurable; equivalently on a finite window one can recursively force mutually closest pairs whose requisite intervals lie entirely inside the window after removing earlier forced pairs. Therefore a random finite certificate radius exists almost surely, and the probability that it exceeds R tends to zero as R→∞. This is a direct transference of the prior finitary property; no new infinite existence result.

## 4. Exact fixed-size local convergence at roots

Condition on h red labels X_i=x_i, i≤h, where all x_i distinct and each is a Lebesgue point of f with value in (0,∞). This is μ^h-a.s. For fixed R>0 and n sufficiently large the unscaled intervals x_i+[-R,R]/n are disjoint. The remaining n−h red points and n blue points are independent samples. For either color, the counts of points in these intervals are multinomial with cell probabilities
    u_(n,i)=n^-1 ∫_(−R)^R f(x_i+z/n) dz,
    n u_(n,i) → 2R f(x_i)
by the Lebesgue differentiation theorem. For each fixed vector of counts, the multinomial mass converges to product Poisson probabilities with these finite means (direct factorial formula, n−h versus n harmless). Total variation convergence follows by tightness/pointwise mass convergence on the countable lattice. Conditional on counts, scaled positions in each window are iid with density
    f(x_i+z/n) / ∫_(−R)^R f(x_i+s/n)ds
on [-R,R], which converges in L¹ to the uniform density by the same differentiation property. Conditional locations independent across windows after forgetting labels; use bound on typical finite total count to get joint local point configurations converging in total variation. Red/blue independence persists. Each prescribed red label contributes exactly one root at scale zero, and all other prescribed roots lie outside its window eventually.

Thus the h window configurations can be coupled to agree exactly, with probability tending to one, with independent Poisson configurations of equal red and blue intensities f(x_i) with an extra red root. For each infinite Poisson root, choose certificate radius as in section3; rescaling intensity f(x_i) to unit intensity is multiplication of distances by f(x_i). On the event all certificates contained in corresponding windows and all local configurations match, every finite greedy partner agrees exactly with the infinite partner in scaled coordinates. Hence for fixed x_i the total variation between the joint finite displacement law and independent copies Z_i/f(x_i) has limsup bounded by the sum of certificate failure probabilities at R. Send R→∞ after n→∞; each f(x_i)>0 fixed, so the sum vanishes. This is conditional TV convergence for μ^h-a.e. root locations, not just convergence against continuous functions. Integrating conditional TV distance by dominated convergence proves (1), with iid root locations and independent Palm marks. No need continuity of a matching functional across arbitrary configurations; exact local coupling and finite forcing suffice.

For a bounded Borel φ, put A_n=n^-1 Σ_i φ(X_i,Z_(n,i)). By exchangeability red labels, E A_n→E φ(U,Z/f(U)) by h=1. Second moment has n^-1 diagonal contribution bounded O(1/n), and (n−1)/n times expectation of product at distinct roots, which tends to square of limiting mean by h=2. Thus variance→0 and L² convergence. Standard countable bounded-continuous determining tests yield weak convergence in probability of empirical marked measure. This is compatible with substantial dependence between actual finite matching pairs.

## 5. Uniform finite stable tail — prior interval inequality, quantitative binomial transfer

Here use actual coordinates on [a,b] with H=b−a>0. In an interval I=[u,v] of length at most l, call red points bad if their partner distance >l. If at least one bad red, let a_I,b_I be extremal bad red positions. Every blue point inside [a_I,b_I] is matched to a red point inside that same interval: if its partner lies to left of a_I, it is strictly closer to the extremal bad red a_I, who is itself matched farther than l≥its distance to this blue. They would block stability. Same argument on right. All bad red points lie inside [a_I,b_I] and cannot be matched to a blue in it. Therefore
    #bad red in I ≤ max_(s,t∈I,s≤t) [#red[s,t]−#blue[s,t]]
                   ≤ range of signed cumulative count process on I,
with left limits to count closed endpoints. This is the exact deterministic argument of HPPS Theorem 6(ii), reproduced with credit for finite stable matchings. No need independence of matching decisions. It also covers atoms with multiplicities, since strict blocking follows from strict external partner distance and strictly longer bad red distance, independent of ties in greedy choices.

For fixed I denote u_I=μ(I) (assign disjoint half-open cells, or use endpoint conventions for atoms). Red and blue counts N_R,N_B independently Bin(n,u_I). Conditional on counts, positions within the cell are independent iid from common conditional law. Let F_I(t) be that law's conditional CDF in I. The signed cumulative process equals
    (N_R−N_B)F_I(t) + centered red empirical count − centered blue empirical count.
For a sample of m independent points from any distribution on the line, the expected supremum absolute centered count process is ≤C sqrt(m) (DKW integrated tail, or elementary symmetrization and Rademacher maximal partial sums after ordering; m=0 gives zero). Conditional on N_R,N_B this bound applies even if conditional law has atoms, and to its left limits. Also E |N_R−N_B|≤sqrt(2n u_I), E sqrt(N_R)≤sqrt(n u_I), and similarly blue. Hence expected range ≤C sqrt(n u_I) and expected bad red count ≤that. For u_I=0 both counts vanish.

For 0<t≤nH set l=t/n and partition support interval into K≤nH/t+1≤2nH/t cells of length at most l. Sum expected bad counts and Cauchy–Schwarz:
    E # {i: D_(n,i)>t} ≤ C Σ_j sqrt(n u_j) ≤ C sqrt(nK) ≤ C' n sqrt(H/t).
For t>nH the count is zero. Trivial bound n handles very small t. This proves (3) uniformly n and μ, using the HPPS structural lemma and standard finite count estimate. In the diffuse case each red label exchangeable; for atoms with arbitrary label-dependent ties (3) is stated for expected empirical count only, so no unjustified exchangeability.

For uniform μ on [0,1], write D_n=D_(n,1) and let L range 1≤L≤n/2. For t physical coordinate, sliding-window discrepancy at width l=L/n satisfies, for every matching with lengths ell_i,
    ∫_R |#red[t,t+l]−#blue[t,t+l]|dt ≤ 2Σ_i min(ell_i,l).
The parent lower proof established this by symmetric difference of t-intervals for each pair. Take expectations using exchangeability; RHS=2 E min(D_n,L). For t∈[0,1−l], discrepancy has variance v=2n l(1−l)≥L≥1 and fourth moment ≤3v²+v. The same Paley–Zygmund argument from parent gives expectation absolute ≥c sqrt(L). Integration in t gives
    E min(D_n,L) = ∫_0^L P(D_n>s) ds ≥ c0 sqrt(L).
From upper (3), ∫_0^(εL) P(D_n>s)ds ≤2 C sqrt(εL) (the t^-1/2 upper may exceed 1 near zero but is integrable). Choose fixed ε small enough this is≤(c0/2) sqrt(L). Then
    L P(D_n>εL) ≥ ∫_(εL)^L P(D_n>s) ds ≥ (c0/2) sqrt(L).
Setting t=εL, all 1≤t≤ε n/2 valid, yields (4) after renaming ε and constant. This is a relative finite lower tail bound for every intermediate scale, not only the infinite tail moment obstruction.

Layer cake with (3)–(4) and D_n≤n shows E D_n^p is bounded above and below by positive constants for p<1/2 (lower use t in [1,2] for large n), ≍ log n for p=1/2, and ≍ n^(p−1/2) for p>1/2 by integrate t∈[1,εn]. Multiplying n^(1−p) proves all asserted greedy cost orders including p≥1. For p>1 this differs from convex optimal typical scale; no optimal claim beyond parent. The local LLN proof below uses only the upper.

## 6. Passage to cost LLN and strict inequality of constants

For any s<1/2, upper (3) implies
    sup_n E[n^-1 Σ_i D_(n,i)^s]<∞
by layer cake ∫_0∞ s t^(s−1) min(1,C sqrt(H/t)) dt<∞. In diffuse case exchangeability yields the same bound for a single root. Infinite limiting mark also has finite s moment: by (1) and truncation/Fatou, or directly prior stable tail times ∫f^(1−s)<∞.

Fix p∈(0,1/2), r≥1 with pr<1/2, and choose s with pr<s<1/2. For cut K>0 the bounded function φ_K(x,z)=min(|z|^p,K^p) has empirical mean converging in L² by section4, and since bounded, in every finite L^r (use boundedness upgrading L²). For its discarded tail in the empirical mean, Jensen and (3) give
    E[(n^-1 Σ_i D_(n,i)^p 1_{D_(n,i)>K})^r]
         ≤ E[n^-1 Σ_i D_(n,i)^(pr) 1_{D_(n,i)>K}]
         ≤ C_s K^(pr−s)→0,
uniformly n. Limiting mean truncation error tends zero by its finite moment. Thus full unbounded p-cost empirical mean converges L^r to E|Z/f(U)|^p = E|Z|^p ·∫ f^(1−p). This proves (2). No uniform independence of points after matching, and no invalid matter of replacing E cost by a pointwise mean, appear.

We now show a positive asymptotic gap from optimal. Fix p∈(0,1/2). Choose a number c∈(0,1) sufficiently close to 1 so that
    c^p+(2+c)^p>2
by continuity at c=1 and p>0. Consider four ordered points at positions 0 (red),1 (blue),1+c (red),2+c (blue). With no other points nearby, the middle blue-red pair is uniquely closest (c<1); after it is matched the outer pair is forced, costing c^p+(2+c)^p, while adjacent red-blue pairs cost 2. Choose four disjoint tiny open intervals centered at these positions such that both strict inequalities persist for all choices of each point in its corresponding interval, and saving at least δ_p>0. Embed this configuration translated to the central region of a fixed cell [0,B] for B sufficiently large that each of four positions is farther than 4 from both boundaries. Also ensure all four internal pair distances <4 even after perturbation. A cell success means exactly one red in each designated red interval, exactly one blue in each designated blue interval, and no other red/blue points anywhere in the cell. Thus points outside cell cannot compete at any stage with these four as long as an internal pair is available; both specified greedy pairs are forced regardless of outside matching order. The four can be re-matched internally at saving δ_p>0 in scaled p-cost, without affecting any other points.

For original uniform samples scaled by n to [0,n], partition into floor(n/B) disjoint full cells of length B. For any one cell, success probability tends to strictly positive constant q_p by fixed-size binomial multinomial local convergence (two small red interval masses lengths/n, no other red in cell; likewise blue). This is uniform across full cells because uniform distribution and equal lengths. No independence of successes needed: expected number≥(q_p/2) floor(n/B) eventually. All successful cells disjoint, and their forced matching pairs are internally disjoint, so simultaneous rematching yields
    E[G_p(n)−O_p(n)] ≥ n^(−p) δ_p (q_p/2) floor(n/B).
Divide by n^(1−p), send n→∞, and use (2) for uniform f and credited Goldman–Trevisan Theorem 1.1 for optimal expectation. Gives c_g(p)−c_opt(p)≥δ_p q_p/(2B)>0. Positive optimal constant likewise prior, and parent deterministic uniform bound gives upper ratio. For arbitrary bounded-support f, both costs divided by n^(1−p) converge in probability to their respective constants times same positive integral, so ratio converges to universal strict factor. We do not claim exact evaluation of either constant or random Dyck comparative threshold.

## 7. Scope and next questions

The finite local LLN exploits actual iid fixed-size samples, not just a stationary Poisson cost spatial average, and proves general inhomogeneous density multiplier plus empirical signed mark distribution. Infinite stable matching finitary law and interval discrepancy argument are explicit prior. All-p expected order is included as alternate transfer, no duplicated program count. The local p=1/2 integrability breakdown means this proof cannot give critical normalized LLN or exact constant, and for p>1/2 macroscopic correlations may dominate. No assertions about unbounded supports, singular densities in the local limit, almost-sure convergence, or other dimensions. Priority provisional, independent audits required, 