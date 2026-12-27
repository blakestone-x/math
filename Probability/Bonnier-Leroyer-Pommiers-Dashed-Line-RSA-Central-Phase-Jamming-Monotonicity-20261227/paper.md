# Complete central-phase dashed-line RSA kinetics and strict jamming monotonicity by a deterministic conflict-graph comparison

27 December 2026. Two independent internal mathematical/source audits passed. No external acceptance or absolute priority claim.

## Source and statements

B. Bonnier, Y. Leroyer and E. Pommiers, *Random sequential adsorption on a dashed line*, J. Phys. A 28 (1995), DOI 10.1088/0305-4470/28/7/009, arXiv:cond-mat/9412019v2, https://arxiv.org/pdf/cond-mat/9412019. Their §3.4 physical PDF pp8–9 expects the 1/t convergence to hold throughout 2/3<r<1, and §4 physical p10 explicitly leaves 3/4<r<4/3 other than r=1 untreated analytically: nontrivial limiting occupancy decreasing with r and a 1/t approach, supported numerically. They prove bordering ranges 2/3<r<3/4 and 4/3≤r<3/2 and exact r=1 classical car parking. We credit those cases and the source exact one-sided reduced probability equations. We prove the *entire* intermediate kinetic phase and strict decrease/continuity of limiting occupancy. No claim of closed-form jamming occupancy or higher-dimensional RSA.

The paper defines theta as fraction of integer sites occupied, not length coverage r theta. This is crucial: the monotone quantity here is theta, as in their Figure 2 and §4, not r theta.

**Theorem.** In the source model for 0<r<2, let theta_r(t) be the probability of occupation of a fixed integer site at source flux-one time t, and theta_r=infty its limit. Then theta_r=infty is continuous and nonincreasing on (0,2), and strictly decreasing on (2/3,3/2). It follows, using the source endpoint cases, that throughout that open interval it lies strictly between the lattice dimer value (1-e^-2)/2 and 1. In fact, after normalizing site clocks to equal rate, the expected fraction of occupied sites is nonincreasing in r at every time, not just jamming. The comparison is deterministic for total occupation on any finite path and any attempted sequence.

Moreover for every fixed 2/3<r<3/2,

theta_r=infty-theta_r(t) ~ A(r)/t, A(r)>0,

with explicit positive integral formulas below in terms of the source reduced probability P(x,t). At r=1 the classical source formula applies. At the already solved transitions r=2/3 and r=3/2 we use original source results; no uniform crossover claim.

## 1. Equivalent mark process and conflict graph

The physical model accepts a segment of length r covering exactly one integer site, subject to no overlap with earlier accepted segments. Allowed centers for site i form the interval i+[-l/2,l/2], l=min(r,2-r). The source effective flux means attempts form independent Poisson processes on these intervals of total rate l per site, each mark uniform. Write center i+l u with u∈[-1/2,1/2]. All accepted segments cover their assigned site only and each site accepts at most one. Nonadjacent sites never conflict: the minimum center distance for sites at distance ≥2 is 2-l≥r. Adjacent sites conflict exactly when the left mark minus the right mark exceeds

h(r)=(1-r)/l.

At equality the closed segments merely touch; choose either convention, a null event for Poisson continuous marks. The function h(r) is strictly decreasing, equals 1/2 at r=2/3, zero at 1, -1 at 3/2. Normalize time by tau=l t; then all site clocks have rate one, with common mark law. Compare different r by same chronological attempts (sites and marks). We call smaller r or larger h the loose rule A and larger r or smaller h the strict rule B. The strict conflict relation contains the loose one.

On any finite path, at any finite time, let A,B also denote the respective finite sets of accepted attempted candidates, retaining actual marks and identities. Form a bipartite graph with disjoint A- and B-copies, placing an edge for every pair in strict conflict, including any two candidates at the same site (even the exact same attempt). These edges should not be confused with physical overlaps of different already accepted rods within one process. Every A vertex has graph degree at most two: absent a B candidate on its site, only the adjacent sites contribute. If a same-site B mark b exists and A mark a conflicts with B on its left as well, B's own compatibility implies a<b; if it conflicts with B on its right it implies a>b. In detail, B left mark L obeys L-b≤h_B, while L-a>h_B forces a<b; B right mark R obeys b-R≤h_B, while a-R>h_B forces a>b. Both impossible. The same-site B candidate itself contributes one edge.

Every connected component of this bipartite graph contains an attempt accepted by both processes (with both copies). Indeed a candidate accepted in one but not the other was rejected there by an earlier accepted conflicting candidate; this conflict is strict-rule conflict even when rejection occurred under the loose rule. Same-site rejection is included. Thus from any nonshared vertex follow a strict chronological decrease along these opposite-side blocking edges. The graph is finite, and the chain must terminate at a shared candidate. Its A-copy has degree exactly one because the B accepted set is independent under the strict rule (apart from this included shared pair). In any connected component with counts a,b and E edges, therefore

a+b-1 ≤ E ≤ 2a-1,

giving b≤a. Isolated components would contradict the same blocker argument; if a=b=0 there is nothing to count. Consequently the total number accepted under the loose rule is at least the total under the strict rule, pathwise. Same argument holds for arbitrary finite ordered sequences, independent of Poisson modeling, and for final counts of infinite-time attempts on a finite path (at most one acceptance per site, and accepted attempts occur at finite times).

## 2. Infinite-volume comparison, continuity and strictness

We justify transfer from finite paths to Z without invoking any unproved uniform-in-time stabilization. For fixed normalized horizon T, acceptance at a given site depends only on attempted marks/time decisions connected by earlier same-site or adjacent-site attempts. To reach distance m requires a backward chain of m or more neighboring-site attempts with strictly decreasing times in [0,T]. The probability of such chains of length m from a fixed site's attempted history is bounded by a constant times 3^{m+1} T^{m+1}/(m+1)! via the Poisson factorial-moment formula (repeated sites still require distinct times; factorial measure on ordered distinct points applies). Hence with probability tending rapidly to zero in m, the site depends on nodes outside its m-neighborhood. This exact graphical construction works simultaneously for all h, since the influence bound ignores marks. The infinite evolution is well-defined by locally eventually agreeing finite restrictions at each fixed T. Average expected occupation on a large finite path converges to the fixed-site probability on Z by excluding an m-wide boundary strip, then m→∞. Thus finite-time monotonicity passes to Z. Let T→∞ to get jam monotonicity.

Continuity of the jam probability in r follows on the same marked normalized clocks. Fix h. Each site accepts at most once. On the probability-one event where every attempted mark avoids threshold equalities with any other attempted mark at adjacent sites and with mark endpoints (countable pairs of independent continuous variables), all finite local decisions are stable under sufficiently small variation of h. The graphical finite-time dependence bound ensures a finite set of attempts determining them, uniformly in h. If a site is occupied at jamming, this occurred at some finite horizon and so is locally stable in h. If it is unoccupied, its final allowable marks form the intersection of [-1/2,1/2] with constraints from its ultimately occupied neighbors. Each such neighbor accepted at finite time; absence of the other is permitted. The resulting interval must be empty or have length zero, since a positive-length fixed interval would contain future Poisson attempts almost surely. (All open mark intervals receive infinitely many attempts by countable rational subintervals.) Zero-length exact equality is excluded almost surely: it would require an exact mark-endpoint threshold equality or an exact adjacent-sided two-mark difference equality with 2h, also null by the countable independent continuous marks. Thus the site is strictly blocked by a finite set of accepted neighbors, which persists for all sufficiently close parameters by finite-time decision stability. This proves almost sure local continuity of the final occupation indicator at each fixed h, hence its expectation by dominated convergence. Since r↦h is continuous, the claimed continuity follows.

Strictness: consider h_A>h_B in (-1,1/2), corresponding to two distinct radii in the central phase. We exhibit a finite local event of positive probability that forces an isolated bipartite conflict component with one extra A candidate forever, after a bounded normalized time. All other finite-path components have nonnegative A-B count by Section 1. The local event can be assigned to regularly spaced disjoint blocks of fixed size, at distance from endpoints, so the expectation of the finite-path count difference is bounded below by number of blocks times its positive probability. This carries over to infinite-volume expected per-site difference at all sufficiently large normalized horizons, then jamming.

We detail the event. Site 0 is the intended A-only acceptance; an indicated common anchor is forced to accept a mark in a sufficiently small prescribed open interval by its first attempt during [0,1], with all nearby possible blocking sites having no attempts until these anchors accept. When anchors are adjacent their required marks are strictly compatible with the stricter rule, so they accept regardless of chronological order. During [1,2], force a site-0 attempt in an open interval allowable under A but not B; choose no earlier site-0 attempt. These finitely many restrictions of independent Poisson clocks and continuous marks all have positive probability. Inequalities below are strict and so persist for sufficiently small open mark neighborhoods.

(a) 0<h_B<h_A<1/2. Choose Delta in (2h_B,min(2h_A,1)). Put common anchors at sites -1,+1 with marks L=Delta/2, R=-Delta/2. Under A, available marks at site0 include a neighborhood of 0, since L-h_A<R+h_A; under B no allowable mark, since L-h_B>R+h_B. Force outside common anchors -2,+2 with marks sufficiently close to L,R respectively to be compatible with their adjacent anchors under B. No cross-conflict edge goes from either of these outer common candidates to the inner anchors since those candidates were accepted in B. The bipartite component containing site0 A is confined to sites -1,0,+1: crossing beyond would require an edge between neighboring accepted common anchors, impossible. It includes one or both common copies depending on strict conflict, and exactly one extra A vertex. All statuses permanent. 

(b) -1<h_B<h_A<0, h_A>-1/2. Choose Delta in (max(-1,2h_B),2h_A). Again put common anchors at -1,+1 with L=Delta/2, R=-Delta/2; the same strict comparison gives site0 allowable A and impossible B. Force additional common anchors at -3,+3, with marks respectively >1/2+h_A and <-1/2-h_A, possible since h_A<0. These permanently block sites -2 and +2 in both processes. All four anchors spaced apart, so no mutual conflict. The component of site0 A is isolated inside -1,0,+1, and has one extra A vertex.

(c) -1<h_B<h_A≤-1/2. Put common anchor at -1 with mark L∈(1/2+h_B,1/2+h_A). Site0 requires u≥L-h under each rule. This permits a positive interval under A and none under B. Site -2 is blocked from its right by this same anchor under A (and B), because -1/2-L> -1-h_A≥h_A. Put common anchor at +2 with mark R<-1/2-h_A, permanently blocking +1 in both. Thus site0's component is isolated at -1,0 and consists of one extra A vertex. 

These cases suffice for every pair in (-1,1/2) by monotonicity and choosing a distinct intermediate pair strictly in one of the covered open ranges whenever h_A,h_B straddle zero or an endpoint. For a pair crossing -1/2 one can also choose intermediate h values on either side. The strict comparison yields theta_r jam strictly decreasing for 2/3<r<3/2, with endpoint continuity as already proved. This proof does not say increasing r preserves any particular site's occupation in a single realization; only total finite-path count is monotone.

## 3. Exact source reduced probabilities and kinetic phase

Let P(x,t) denote precisely the source's one-sided reduced probability, physical PDF p5 Eq(3),(4), Appendix A Eq(19):
P(x,t)P(y,t)=P_2(x,y,t), the two-site gap probability. Thus 0≤P≤1, P(x,0)=1, and P is nonincreasing in x directly by gap containment (or the derivative below). It is also strictly positive for every finite t by the event of no candidate attempts in a finite neighborhood of the gap. We use the source exact equations, not their later unproved asymptotic conjecture:

r<1, x∈[0,r]:
-∂t P=x P+∫_x^r P(z,t)dz+1_{x>1-r} e^{-rt}∫_0^{x+r-1}P(z,t)dz.
theta'_r(t)=e^{rt}∫_0^r P(x,t)P(r-x,t)dx.

r>1, x∈[r-1,1]:
-∂t P=(x-r+1)P+∫_x^1P(z,t)dz+e^{-(2-r)t}∫_{r-1}^{min(x+r-1,1)} P(z,t)dz.
theta'_r(t)=e^{(2-r)t}∫_{r-1}^1 P(x,t)P(r-x,t)dx.

The source Appendix B already differentiates the first equation in x and integrates forward with initial derivative zero; our simplification instead integrates backward from the upper spatial endpoint, giving uniform asymptotic analysis without their number-of-intervals expansion. Spatial differentiation is rigorous in distributions: the equations are linear ODEs in continuous spatial functions (bounded operators on each compact time interval); differentiation of the integral and product cancels P terms exactly, giving the displayed linear scalar equation for P_x with continuous forcing away from a single cutoff. Its unique weak solution is the explicit integral below, whence P is absolutely continuous in x and derivative piecewise continuous. This also follows directly from source Appendix B.

### 3a. The full range 2/3<r<1

Put a=1-r>0. For x∈[a,r] define

C(x,t)=∫_0^t e^{-(r-x)s} P(x+r-1,s) ds.

Differentiating gives -P_x(x,t)=e^{-xt} C(x,t) on x>a, and P_x=0 on x<a. At x=r, the original time equation yields P(r,t)≤e^{-rt}, from nonnegative forcing and initial value one. Integrating the spatial derivative backward yields exactly

P(x,t)=P(r,t)+∫_{max(x,a)}^r e^{-zt} C(z,t) dz.

The nonincreasing spatial function is bounded by q(t)=P(a,t). First use P≤1: on z≤(a+r)/2, C(z,t)≤2/(r-a); on the remaining z, C≤t. Hence for t≥1,

q(t)≤ e^{-rt}+[2/(r-a)] e^{-at}/t+(r-a)t e^{-(a+r)t/2}
≤ K_r e^{-at}/t.

In particular q is integrable, and all C(x,t) bounded by ∫_0∞q, with uniformly convergent tail as t→∞. Define C(x)=C(x,∞); this is continuous in x on [a,r] by dominated convergence using P continuous in spatial variable and q integrable, and strictly positive by P(x,0)=1 and continuity in time at zero (uniform on compact).

The exact integral now gives, for any fixed x∈[a,r),

t e^{xt}P(x,t)→ C(x),

uniformly on closed subintervals away from r. Indeed change variable z=x+y/t and use the exponentially decaying integration weight plus uniform convergence and continuity of C. For x<a, P=q and t e^{at}P→C(a). Globally t e^{max(x,a)t}P(x,t)≤K+t e^{-(r-max(x,a))t}.

The central part of theta'_r(t), x∈[a,r-a], is nonempty positive-length precisely when r>2/3. Here both coordinates in [a,r-a] away from r, and t² e^{rt}P(x)P(r-x)→C(x)C(r-x). Outside this interval, an exponential factor e^{-[max(x,a)+max(r-x,a)-r]t} vanishes for every interior point. Dominated convergence applies away from x=0,r by uniform bound on the normalized P factors. Near the endpoints x≤a/2 or x≥r-a/2, that exponential factor is at most e^{-at/2}, and the crude (K+t)^2 bound makes the whole endpoint contribution tend to zero. Thus

t² theta'_r(t)→ A(r)=∫_a^{r-a} C(x)C(r-x) dx>0.

Integrating the nonnegative derivative over [t,∞) gives theta_r jam-theta_r(t)~A(r)/t. This completes the missing range 3/4≤r<1 including all special rational interval counts, agrees with the source 2/3<r<3/4 coefficient, and does not claim a uniform expansion near r=1 or r=2/3.

### 3b. The full range 1<r<3/2

Put a=r-1>0, b=2-r=1-a, c=b-a=3-2r>0. For x∈[a,b] define

C(x,t)=∫_0^t e^{-(1-x)s} P(x+a,s) ds.

Differentiating the source Eq(4) gives -P_x(x,t)=e^{-(x-a)t} C(x,t) for x<b, and P_x=0 for x>b. Write Q(t)=P(1,t). At x=1 the source equation becomes

(e^{bt}Q(t))'=-∫_a^1 P(x,t)dx≤0,

so Q(t)≤e^{-bt} and L=lim_{t→∞} e^{bt}Q(t) exists in [0,1]. Integrating x gives exact decomposition

P(x,t)=Q(t)+R(x,t),
R(x,t)=1_{x≤b}∫_x^b e^{-(z-a)t} C(z,t) dz.

Here C(x,t)≤1/(1-b)=1/a uniformly and converges uniformly to continuous C(x)>0, because P≤1 and exponential tail at least e^{-as}, and P is positive near t=0.

In fact L>0: use source factorization P_2(1,1,t)=Q(t)^2 and note the event is exactly that four consecutive integer sites are unoccupied (a gap containing the inner two sites with distances at least one to each boundary; the two extra integer points are the other two sites). This event is the same as a gap containing all four specified sites, since rods are permitted to cover only their assigned integer point and are connected segments, and all endpoint equalities have measure zero. Call the sites -1,0,1,2. For flux-one time, forbid all attempts at sites 0,1 up to t (probability e^{-2bt}). With positive probability independent of these clocks, by time one site -2 accepts a mark close enough to its rightmost endpoint (normalized mark u>1/2+h(r)) to block every mark at site -1, and site 3 accepts a mark close enough to its leftmost endpoint (u<-1/2-h(r)) to block every mark at site2. This is possible since h(r)<0. Force no attempts at sites -1,2 and exterior adjacent sites -3,4 before these anchors; independent clocks, finite positive-probability restrictions. Then sites -1 and2 remain vacant forever irrespective of later attempts, and the two middle vacancies persist to t. All occupied rods at outside anchors cover only their own sites. Hence Q(t)^2≥p_r e^{-2bt} for t≥1 and some p_r>0; L≥sqrt(p_r)>0. This reasoning does not assert the boundary site's own clock always produces an eventual accepted rod.

Expand the theta' integral into Q², cross term, and R²-type term (where the second R has argument r-x). The Q² contribution times t² is negligible since b>0 and Q≤e^-bt. By Fubini,

∫_a^1 R(x,t)dx=∫_a^b (z-a)e^{-(z-a)t} C(z,t)dz ~ C(a)/t².

Thus the two cross terms times t² e^{bt} converge to 2 L C(a)>0. For the last term, both R(x,t),R(r-x,t) can be nonzero only when x∈[2a,b], equivalently 1<r≤4/3. At the endpoint r=4/3 this interval has zero length. For x∈[2a,b) and r-x<b, each t e^{(x-a)t}R(x,t)→C(x) by endpoint Laplace integration, and each factor uniformly bounded by 1/a. The combined exponential exponents sum to r-2a=b. Dominated convergence therefore gives the positive finite constant

A(r)=2 L C(a)+1_{r<4/3}∫_{2a}^b C(x)C(r-x)dx.

This proves the missing 1<r<4/3 and recovers source r≥4/3 with explicit coefficient as well. The rate theta'_r~A(r)/t² integrates to jam deficit A(r)/t. At r=1, the source classical car-parking formula is already known; no rediscovery claim.

## 4. Prior and exact scope

Source DOI and arXiv v2 direct primary model section2, equations3,4 Appendix A and B, and explicit unresolved §3.4 and §4 checked. The original model's equivalent dimer picture and its previously solved outer/transition ranges are credited. Fresh conventional searches for exact title, authors, mixed discrete–continuous RSA, intermediate interval and late-time conjecture retrieved primarily the original and adjacent adsorption literature, no exact successor. Live current repository exact code search for 9412019 had no matches prior to work. Direct specialist archive coverage incomplete; provisional priority. The new structural comparison is deterministic for arbitrary attempt order on a finite path and establishes full occupancy monotonicity without needing the source integral equations. The new kinetic proof uses the source differential equation for spatial derivative (already in their Appendix B) but a simpler backward integration and positivity mechanism resolving the missing central interval for all real r there. No higher-dimensional or arbitrary adsorption-shape extension, no monotonic total length r theta claim, no uniform asymptotics as r approaches endpoints, and no experimental claim.
