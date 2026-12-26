# Poissonian coloring on the entire Euclidean space: simultaneous spatial localization, bounded colors and local finiteness

26 December 2026. Two independent cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 363631f9b93766ad1a6833df7f557a34c5a358fef613d8bbf40bd3aaebec8ee8. Priority remains provisional; no external peer review or complete formal verification claimed.

## 1. Source and exact question

David Aldous, Random partitions of the plane via Poissonian coloring and a self-similar process of coalescing planar partitions, Annals of Probability 46 (2018), 2000–2037, DOI 10.1214/17-AOP1218; published author PDF https://www.stat.berkeley.edu/~aldous/Papers/AOP1218.pdf#page=6, physical p.6 / printed p.2005. Immediately after Conjecture 3 the published article separately conjectures that only finitely many color regions intersect the unit square almost surely. The sentence is present in the final journal version; use it rather than relying on arXiv:1701.00131 v1. This is a statement about color classes, not their connected components. Theorem 2 gives convergence in probability of normalized descendant empirical measures to Lebesgue measure restricted to random measurable color classes; the article explicitly recognizes the ambiguity up to null sets.

We prove substantially stronger simultaneous spatial localization of the underlying particle genealogy, with explicit stretched-exponential tail order as an upper bound (not claimed optimal), in every fixed dimension. It yields compact closed color supports, a locally finite closed covering, and a locally finite measurable partition representative in the exact planar source. We do not claim that connected components are locally finite, or that color supports have zero-measure boundaries or any exact fractal dimensions. Null modifications can invalidate a literal intersection-count assertion, so the representative convention is essential.

Prior: Aldous Proposition 4 and §2 give a one-typical-particle ancestor displacement bound at scale e^(t/2) with an integrable squared-radius tail. The present claim quantifies simultaneously over every birth at arbitrarily large times in a deterministic spatial window, a different property. Preater (2009), Thm 2 (as explicitly acknowledged by later authors), and Basdevant–Blanc–Curien–Singh, Fractal properties of the frontier in Poissonian coloring, ALEA 20 (2023), 1565–1586, arXiv:2302.07254v2, https://www.cmap.polytechnique.fr/~arvind.singh/papers/poisson_coloring.pdf#page=2, prove frontier-null and dimension results for the bounded cube two-seed model. Those results are prior, not ours. They do not prove the unbounded infinitely-many-seed local finiteness conjecture by their stated theorems. Their geometric estimates may be related; do not claim novelty of Poisson path-count or net techniques themselves. Conventional exact source/title searches and specialist-domain indexed searches for whole-space local finiteness did not return an exact answer; this is provisional, not exhaustive. Live blakestone-x/math code search exact ID 1701.00131 returned zero before and after this derivation.

## 2. Setup and theorem

Let Xi be homogeneous PPP with intensity dx ds on R^d × (0,infty), d>=1 fixed. The exponential time intensity e^t dx dt in Aldous is exactly this after s=e^t. Each point (x,s) has parent the nearest spatial point of Xi born strictly before s. Uniqueness and existence almost surely follow from diffuseness and positive homogeneous rate s, jointly for countably many births by Mecke. For a>0 call the points with s<=a seeds, giving distinct colors. Follow parents back to the first seed; a seed is its own color ancestor. The proof below establishes finite chains to each positive cutoff, simultaneously for all births and cutoffs, independently of the source's excluded-area construction.

Write B_R(z) for the closed Euclidean ball and B_R=B_R(0). For a given cutoff a, let D_a(x,s) denote the total Euclidean length of the parent chain through its first arrival at time <=a, or +infty if it never gets there; D=0 for s<=a. Define

L_a(R,z)=sup{D_a(x,s):(x,s) in Xi, x in B_R(z), s>0}.

An upper bound may be stated using the whole path length, not just its endpoint.

Theorem. There exist constants c,C>0 depending only on d such that at cutoff a=1, for all R>=1 and all u>=R,

P(L_1(R,0)>u) <= C (1+R+u)^d exp(-c u^{d/(d+1)}).   (1)

By spatial-time scaling, L_a(R,z) has the distribution a^(-1/d) L_1(a^(1/d)R,0); analogous estimates hold after scaling for every deterministic a. For each positive cutoff a, almost surely simultaneously for every compact spatial window and every finite seed subset therein:

(i) only finitely many seed colors have descendant points in the window, even allowing arbitrary future birth times;
(ii) the entire spatial set of descendants of every seed is bounded; the family of their closed sets is a locally finite compact covering of R^d;
(iii) for deterministic unit window B_1, both the greatest distance from that window to a color ancestor of any birth therein and the maximal distance from the origin of any descendant of a seed therein have tails <=C exp(-c u^{d/(d+1)}) for sufficiently large u (changing constants). The number of distinct closed color sets meeting B_1 has tail <= C exp(-c n^{1/(d+1)}), in particular all positive moments.

The pathwise finiteness and boundedness assertions hold simultaneously for all positive cutoffs a, rather than merely each fixed cutoff. The quantitative estimates are for fixed a; no joint law over all cutoffs is asserted.

## 3. Uniform dyadic slab estimate

Fix cutoff 1, observation ball B_R, desired path length u>=R>=1, and working ball W=B_(R+2u). Introduce an auxiliary parameter q>=1. For each integer k>=0 define the birth-time slab I_k=[2^k,2^(k+1)), and take

r_k=(A(q+k+1)2^(-k))^(1/d),
m_k=ceil(B(q+k+1)),

where A,B are sufficiently large fixed positive constants depending only on d. The half-open convention is harmless: almost surely no births at any dyadic boundary. Define a net-good event N_k requiring every x in W to be within r_k of some point of Xi born strictly before 2^k. Cover W by deterministic grid sites of mesh comparable to r_k, so each x has a site within r_k/2 and number of required sites is at most C_d(1+(R+2u)/r_k)^d. If all chosen sites have a past PPP point in their r_k/2 balls, N_k holds. Such an empty past ball has probability

exp(-2^k v_d (r_k/2)^d)=exp(-v_d A(q+k+1)/2^d),

with v_d volume of unit Euclidean ball. Thus

P(N_k^c) <= C_d(1+ (R+2u)^d 2^k/[A(q+k+1)]) exp(-v_d A(q+k+1)/2^d)
 <= C_d (1+R+u)^d exp(-c_1(q+k+1)),

choosing A so v_d A/2^d > log 2+2, with c_1>0. No independence between grid-site vacancies is required.

In slab I_k define P_k to be the event that there are m_k distinct PPP points with strictly decreasing birth times in that slab, the first spatial position in W, and all m_k-1 consecutive spatial distances <=r_k. The other positions need not remain in W. This relaxation permits a direct factorial-moment bound and avoids any issue when an actual parent path leaves W. By multivariate Mecke (or the PPP factorial moment measure), the mean number of such ordered tuples is at most

|W| (2^k)^(m_k) (v_d r_k^d)^(m_k-1) / m_k!
= |W| 2^k [v_d A(q+k+1)]^(m_k-1)/m_k!.

The factor 1/m_k! is the volume of the strictly ordered time simplex relative to the full time cube; spatial constraints are independent of the times in this tuple count. There is no need to condition on the nearest-parent property. As m! >= (m/e)^m, choosing B>=max(2,e^4 v_d A) gives e v_d A(q+k+1)/m_k<=e^-3. Since v_d A(q+k+1)>=c>0, the expression is <= C_d |W| 2^k exp(-3m_k). Hence

P(P_k) <= C_d (1+R+u)^d exp(-c_2(q+k+1))

for a dimension-dependent c_2>0. Taking a countable union of both types of bad event over all k proves

P(G^c) <= C_d (1+R+u)^d exp(-c_3 q),   (2)

where G means every N_k holds and no P_k holds.

## 4. Deterministic localization on G

Consider any birth with x in B_R and time s>1. While a backward path remains in W, every edge whose child time is in I_k has length <=r_k by N_k. Its visited vertices in a given slab form a consecutive block, because times strictly decrease. A prefix of m_k vertices in I_k, starting in W and having short consecutive edges, is forbidden by absence of P_k. Thus before a chain leaves W or reaches time <=1, it uses at most m_k child edges from I_k, including a possible final edge exiting W or passing the cutoff. This bound does not presume that the final parent remains in W, because only the child is used for the distance bound and the last vertex of the forbidden tuple need not be in W.

The total length of any such stopped prefix is consequently no more than

S(q)=sum_(k>=0) m_k r_k
 <= C_0 sum_(k>=0) (q+k+1)^(1+1/d) 2^(-k/d)
 <= C_1 q^(1+1/d)   (q>=1).    (3)

The last inequality uses q+k+1 <= q(k+2) and convergence of the exponential series. Choose q=gamma u^(d/(d+1)) with gamma>0 sufficiently small that C_1 gamma^(1+1/d)<1/2. For sufficiently large u this is >=1 and then S(q)<u/2. Leaving W from B_R would require spatial displacement >=2u, impossible by (3) even counting the exiting edge. Infinite backward descent without hitting the cutoff is likewise impossible: the initial birth has finite s, so its path traverses only finitely many slabs k<=floor(log_2 s); each contains at most m_k child edges, as just proved. Hence every such path reaches its first seed with total length <=S(q)<u. This holds simultaneously over all births in B_R, not just a finite time range. Equations (2),(3) yield (1), and small u can be included by adjusting constants. Measurability of suprema and stopped chains follows from countability and measurable nearest-point selection.

Spatial translation invariance and the mapping (x,s)->(a^(1/d)x,s/a), which preserves dx ds, prove the asserted scaling of L. In particular all L_a(R,z) are finite almost surely for deterministic choices, using (1) with u increasing. Intersect the probability-one events over integer R>=1 and a positive rational cutoff. For any positive real a choose a smaller rational q; if a birth has s>a, its path to a is a prefix of the path to q, which is finite and length-bounded. Therefore all cutoffs and compact windows have finite localization simultaneously. The same argument applies to any spatial ball by inclusion in a larger integer ball centered at the origin.

## 5. Entire descendant extent and locally finite compact covering

For cutoff 1, define E_j={L_1(2^(j+1),0)>2^(j-1)} for j>=1. The condition u>=R from (1) is merely a convenient stated domain, not needed in its proof: (2)--(3) apply for R,u>=1 separately with the same polynomial prefactor. Thus (1) holds for u>=1 and R>=1 as well; in particular E_j has probability <=C 2^(jd) exp(-c 2^(jd/(d+1))). Summing over j gives a finite sum. By Borel--Cantelli, for almost every realization and all large j, every birth at x with 2^j<=|x|<=2^(j+1) has a seed ancestor at distance <=2^(j-1) from x, hence whose location has norm >=2^(j-1). This excludes all fixed bounded seed sets as colors of any sufficiently distant birth, at any time. It proves bounded descendant extent for every individual seed at cutoff 1. The same event holds at each positive rational cutoff by scaling. For any real cutoff a>0 choose rational q<a. Each seed at a has a q-ancestor (possibly itself), and its future color at cutoff a is a subset of that seed ancestor's entire color at q. Hence boundedness holds for all real cutoffs on one event.

For local finiteness, at any given a all births in B_R have a-ancestors in B_(R+L_a(R,0)), which contains finitely many seeds, since the spatial PPP at time a is locally finite. For any seed p at a let F_p be the closure of the spatial points of its descendants at all times s>0 (including the seed). If F_p meets B_R then actual descendant points occur within B_(R+1). Hence the family {F_p} is locally finite by the preceding finite-color argument with enlarged ball. Each F_p is nonempty and compact by boundedness. Their union is closed, because an arbitrary union of a locally finite family of closed sets is closed (around any point only finitely many can intersect a bounded neighborhood). Their union contains the spatial locations of all births, a dense set almost surely (each nonempty rational ball has infinitely many births over all times). Hence they cover all of R^d. They need not be disjoint and need not be connected. We make no claim that F_p equals the support of the limiting color measure; possible extra null parts are harmless for the result.

To give quantitative tails, use (1) for B_2 and radius u; it yields an upper bound C exp(-c' u^p) for p=d/(d+1) and sufficiently large u, after absorbing polynomial factors. This bounds maximum path displacement to ancestors of any birth near B_1. For descendant extent from any seed in B_1, if there is a birth at distance >=u from the origin with such a seed ancestor, choose j with 2^j<=|x|<2^(j+1). For 2^j>=2, its path length must be >=2^j-1>=2^(j-1). To avoid weak inequality use threshold 2^(j-2), with the same estimate. Summing E'_j={L_1(2^(j+1),0)>2^(j-2)} over j>=floor(log_2 u) gives a tail <= C exp(-c' u^p) for large u: the sum of polynomial factors times stretched exponential at geometric radii is bounded by such a stretched exponential with smaller c'. Closure does not change supremal radius, so this applies to all closed descendants from seeds in B_1. These quantitative bounds at a=1 imply all moments.

Finally count closed colors meeting B_1. On {L_1(2,0)<=u}, such colors have seeds in B_(2+u). Thus for integers n and u=gamma n^(1/d), sufficiently small fixed gamma and sufficiently large n,

P(number>n) <= P(L_1(2,0)>u) + P(Pois(v_d(2+u)^d)>n)
 <= C exp(-c n^(1/(d+1))) + exp(-c'' n).

The Poisson mean is <=n/2 by choice of gamma, so ordinary exponential Chernoff gives the last term. The two events are not asserted independent. This proves the claimed count tail and all positive moments.

## 6. Exact source conjecture: passage to measures and representatives

Return to d=2 and fixed logarithmic time t (a=e^t). For all countably many seeds p, the source Theorem 2 gives weak convergence in probability of the finite measures normalized by e^(-t2) to Lebesgue restricted to A(t,p). All empirical measures for a given p are supported on the same random closed compact set F_p. Because convergence is in probability, choose a deterministic subsequence of t2 along which convergence holds almost surely jointly for every seed, by measurable countable enumeration (for example partition R^2 into integer boxes in a fixed order, then order the finite points in each by arrival time). For each realization of this probability-one event, the ordinary portmanteau theorem on the open complement of the now fixed closed F_p implies the limiting measure vanishes there. Therefore its essential closed support K_p is contained in F_p, and the family of nonempty K_p is locally finite and compact. Their union covers R^2: it is closed by local finiteness, and its complement is open and has Lebesgue measure zero because the limiting measures sum to Lebesgue measure, as shown in source §4.3. A nonempty Euclidean open set cannot be Lebesgue-null.

Construct explicit measurable disjoint representatives A'_p: for each p let D_p be the set of Lebesgue density-one points of the source measurable class A(t,p), using a sequence of ball-average densities tending to one. These are disjoint (the original classes partition a.e.), Borel, lie in K_p, and differ from A(t,p) only by a null set (Lebesgue differentiation theorem). Assign every remaining point to the first K_p containing it in a measurable seed enumeration. Such a seed exists by the closed covering; Borel sets are obtained by countable subtraction, and the modifications are null. Each A'_p is contained in K_p (empty support implies empty representative); consequently even its closure is contained in K_p and hence F_p. This yields a measurable partition representative meeting the source's exact local finiteness conjecture, in fact locally finitely many closures intersect every compact spatial set. The support statement is invariant under any choice of a.e. density representative. The representative selection is only needed separately at each fixed t; no claim is made about a canonical all-time version of tie allocation preserving every pointwise coalescence identity. The source's measure-valued coalescence remains unchanged.

No application of this passage to d>2 is needed: the genealogy theorem is all d, and if any analogous measure limits exist, the same support conclusion follows. The planar theorem is the actual source result. No assertion of sharp tail exponent, zero-measure frontier or Hausdorff dimension, positivity of every limiting region, or equality of F_p and K_p is required.

## 7. Independent audit targets

Verify exact source sentence p.2005, cutoff reparametrization and source Theorem 2 weak-in-probability; whole-space vs bounded cube prior. Check net covering factor and factorial time volume (ordered distinct tuples), path count with final edge crossing working ball, no circular use of existence of ancestor, arbitrary finite start times, and all positive cutoffs via rational prefix and color refinement. Verify descendant extent using shell bound, radius-tail and color-count tail exponents, and weak convergence to supports via joint deterministic subsequence and random closed sets fixed pathwise. Potential independent earlier proof may exist in follow-up literature; negative searches are provisional. Two independent cold mathematical/source audits passed. Related prior Basdevant–Blanc–Curien–Singh arXiv:2302.07254v2 §2.1 Lemma 2.1 pp. 6–9 already uses occupied nets together with time-ordered short-chain obstruction and exponential arrival bounds in a bounded two-color setting. That proof mechanism is prior; the present claim concerns whole-space simultaneous color-support localization.
