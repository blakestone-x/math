# Strictly above the scale-free bottleneck transition: linear separator bound and exact n log n optimal static routing

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematics/source audits passed; same program, priority provisional.

## 1. Scope and prior

Sreenivasan–Cohen–López–Toroczkai–Stanley, *Structural bottlenecks for communication in networks*, Phys. Rev. E75 (2007)036105, DOI10.1103/PhysRevE.75.036105; preprint arXiv:cs/0604023, source separator B_T and static route maximum B_opt. Published Eq7 hub mechanism and transition already heuristic, credited by parent. The configuration manuscript and uniform simple extension establish equal polynomial exponents for both quantities, with exponent 1 above and at the critical τ=d/(d−1) when degree survival exponent τ>1 and fixed minimum degree d≥3. They explicitly leave logarithmic factors unresolved. Here we give exact orders strictly above, and a deterministic lower bound of independent use. The classical node-capacitated flow-cut theorem of Feige–Hajiaghayi–Lee (DOI10.1137/05064299X) and static path rounding are prior. The deterministic lower uses Shannon/Kraft/AM-GM elementary path encoding, not a new information-theoretic principle. Chung–Coffman–Reiman–Simon foundational 1987 forwarding index paper (https://fanchung.ucsd.edu/mypaps/fanpap/78index.pdf) and Xu–Xu survey arXiv:1204.2604 credit standard maximum-degree and average-distance forwarding lower bounds. Search of exact average-log-degree formula, degree-congestion entropy and source routing did not find this precise log-order phase theorem; no first-priority assertion, and no claim prior never used an equivalent entropy argument. Result distinct from fixed-degree expander n log n prior. Live main broad Sreenivasan query only configuration parent; uniform simple proof in private audit pipeline.

Fix models as parents: iid degree law D supported on integers≥d≥3, P(D=d)>0, P(D≥t)~C t^{-τ}, C>0, τ>1. Either no cutoff, or condition each D on D≤floor(n^β), fixed 0<β≤1/τ. Condition parity (admissible n if all degrees odd), and for the uniform simple graph also graphicality. Configuration graph means original stubs paired uniformly, then underlying adjacency graph after ignoring loops and merging parallel edges. All results apply to these two distinct models, not arbitrary graph with prescribed degree statistics. Suppose strictly
τ > d/(d−1), equivalently a d>1 for a=(τ−1)/τ.
Then with probability tending to one there are deterministic constants 0<c<C'<∞ (depending on degree law and d, cutoff if present) such that
c n≤B_T≤C' n,    c n log n≤B_opt≤C' n log n.
The bounds are for unordered-pair internal vertex load, and hold also for half/full endpoint charges or ordered symmetric reversed routes by deterministic O(n) and factor2 adjustments. Independent ordered routes also obey the same orders. No critical equality theorem, nor extra logarithmic factor assertion below transition, nor stochastic queue stability.

## 2. Deterministic entropy bound on arbitrary static routing

Let finite connected simple G have n≥3 vertices and actual degrees d_v≥1. For each ordered pair (u,w), u≠w, choose a simple path. Internal vertex load I_v counts paths whose internal vertices contain v, not sources or destinations. (If paths are not simple, erase cycles first; this only reduces internal loads.) At fixed u consider a stochastic path experiment: choose first neighbor uniformly among d_u. At each subsequently visited vertex v, choose uniformly among d_v options, namely stop or go to any of its d_v−1 neighbors other than the immediate predecessor. A degree-one vertex after arrival therefore stops necessarily. The probability of following exactly the designated path from u to w and stopping there is
p_{uw}=Π_{v along the path, including endpoints} d_v^{-1}.
These events for different endpoints w are pairwise disjoint (even if one prescribed path is a prefix of another), because the stop action is required at its last vertex. Thus Σ_{w≠u}p_{uw}≤1. AM–GM gives Σ_{w≠u}(−log p_{uw})≥(n−1)log(n−1). Expand the product and sum over u:
n(n−1)log(n−1) ≤ Σ_v [I_v+2(n−1)] log d_v,                (1)
since each vertex is source and destination exactly n−1 times each. This proof only needs the simple graph of allowed steps. It applies to configuration adjacency graph even if original stub degrees exceed actual ones. If n≥3 connected, Σ log d_v>0. Consequently for maximum ordered internal load I,
I ≥ n(n−1)log(n−1)/(Σ_v log d_v) −2(n−1).
For an unordered-pair routing with internal maximum B, orient each selected route in both directions, so I=2B. Therefore
B ≥ n(n−1)log(n−1)/(2Σ_v log d_v) −(n−1).                 (2)
Endpoint-inclusive versions only increase congestion, and are ≤internal maximum+O(n). Any graph with uniformly bounded mean degree has Σ log d_v≤n log(average degree)=O(n) by concavity. Hence every possible static routing has maximum Ω(n log n) for unordered or ordered demand, regardless of graph maximum degree or shortest-path average distance. In the models of Section1, actual mean degree≤input L/n=O(1) w.h.p., so this gives deterministic lower c n log n with probability tending to one, even in the ultra-small typical distance regime. No claim that every such graph admits O(n log n) routing; e.g. trees can have quadratic bottlenecks. This inequality concerns exact path loads and not packet injection dynamics.

## 3. Strengthened uniform mass estimate with deterministic constants

The parental good sequence facts: L/n→μ=ED, degree-d count linear, uniform integrability of stub mass, simple graphicality w.h.p. conditional parity (proved there). In simple model max Δ=o(n), Q=sum of the largest Δ degrees=o(n), E=8Δ+2Q=o(n). These apply unchanged. Improve the earlier n^η factor in the rank bound by allowing a fixed smaller exponent a' with 1/d<a'<a. Set b'=1−a'>1/τ, b'<1. We claim with probability 1-o(1), a deterministic C_0 gives for all order indices j
d_(j)≤C_0(n/j)^{b'}.                                      (3)
At dyadic j ≤√n, survival tail of D or truncated law bounded by C_1 t^{-τ} for t≥1, with constants uniform n large. Count of observations above threshold C_2(n/j)^{b'} has mean ≤C_3 j(j/n)^{τb'−1}≤C_3 j n^{−(τb'−1)/2}. Markov and O(log n) dyadic union bound give failure o(1). At dyadic j≥√n, choosing C_2 sufficiently large makes mean≤j/2; exponential binomial upper tail ≤exp(−c j) uniformly (or use Chernoff bound at j and mean j/2), then union o(1). Threshold rounding and monotonic interpolation between dyadics only change constant C_0. Parity conditioning bounded away from zero, graphicality→1 conditional parity, retain w.h.p. Consequently summing (3) and using L≥dn yields uniformly all nonempty sets X,
W(X)/L≤ C_4 (|X|/n)^{a'}                                 (4)
for a deterministic C_4, since b'<1 gives Σ_{j≤x} j^{-b'}≤C x^{1−b'}. This avoids arbitrary slowly varying factors, valid all source polynomial hard cutoffs and untruncated.

## 4. Uniform linear separator bound, both models

We prove with high probability every vertex separator A,X,B satisfies s=min(|A|,|B|)≤K x for x=|X|≥1, with fixed K sufficiently large. This suffices B_T≤Kn, because |A||B|/x≤s n/x. Orient A smaller. Work on deterministic degree sequences satisfying (4), L/n bounded and parental uniform small-set mass property. We use the exact parental conditional upper for small-cut event, now with the tightened mass:

For w=W(A), b=W(X), small sets s≤δn and x≤s, choose δ so w,b≪L uniformly. Then in both models
P(no A–B edge | degrees) ≤ [C_5 b/L+√(C_5 d s/L)]^{ds}.   (5)
Configuration parent §3 gives C_5=2 by direct internal pairing count; simple parent §5 gives C_5=3 (with E=o(n)) by residual-neighbor recursion and monotonic replacement w→ds. These are conditional on any fixed A,X, no independence assumed. 

Union over A of size s gives at most [C_6((n/s)(b/L)^d+(s/n)^{d/2−1})]^s. On x≤s/K, using (4),
(n/s)(b/L)^d ≤ C_4^d (n/s)(x/n)^{da'} ≤ C_4^d (s/n)^{da'−1}
(the dropped K^{-da'} only improves). Put c_* = min(da'−1,d/2−1)>0. The entire bracket at most C_7 (s/n)^{c_*}. Number of X with size 1≤x≤s/K is zero when s<K, otherwise ≤(s+1)(eKn/s)^{s/K}: bound each binomial by (en/x)^x and monotonicity in 0<x≤n, evaluate at s/K. Thus total probability for offending separator of size s is at most
(s+1)[C_7(eK)^{1/K} (s/n)^{c_*−1/K}]^s.                 (6)
First choose K_0≥2 so 1/K_0≤c_*/2; for K≥K_0, (eK)^{1/K} is uniformly bounded ≤e^2. Pick small δ>0, also satisfying (5), so C_7 e² δ^{c_*/2}≤1/4, independently of any larger K. Then s≤sqrt n contributes o(1) by (6) and exponent≥c_*/2, and sqrt n<s≤δn contributes o(1) via the fixed geometric bound including polynomial s+1. So all small offending separators excluded uniformly for fixed K≥K_0.

For macroscopic δ n≤s≤n/2, x≤s/K≤n/(2K). Increase K if needed, keeping δ fixed. By uniform tail-mass control (or (4)), b≤ζ n for uniformly all such X where ζ can be made arbitrarily small by increasing K. The count of possible X is ≤(n+1) exp[n H(1/(2K))], H binary entropy. Expose every edge meeting X, yielding residual A/B masses w'≥ds−b and v'≥d(n−s−x)−b. For small enough ζ and large K these are Θ(n), uniformly proportional lower bound depending on δ,d, and upper L=O(n). In the configuration model the remaining matching uniform; its no-cross probability when both counts even is exactly (w'−1)!!(v'−1)!!/(w'+v'−1)!! (otherwise zero). In simple model the no-cross probability conditional on full X exposure ≤exp(o(n)) times this factor: Section5 of simple parent compares successive internal exposure factors (w'−2i)/(w'+v'−2i−E) with configuration factors, numerator ratio O(√n), denominator correction exp(O(E))=exp(o(n)), since residual R≥v'≥cδ n. This proof only needs b small enough to preserve proportional lower bounds, not b=o(n).

The log of this bound is ≤−E_h(w',v')/2+o(n), E_h(u,v)=(u+v)H(u/(u+v)), by Stirling uniformly proportional. Both derivatives positive and bounded on these masses and the segment to (ds,d(n−s)), so
E_h(w',v')≥dn H(s/n)−C_δ(b+d x).
Here lower arguments ds−b,d(n−s−x)−b suffice by monotonicity. Multiplying by at most exp(n H(s/n)) choices of A and exp(n H(1/(2K))+o(n)) choices of X yields log union probability ≤
−(d/2−1)n H(s/n)+C'_δ(b+d x)+n H(1/(2K))+o(n).
The first term ≤−c_δ n since s/n∈[δ,1/2]. Increase fixed K to make C'_δ(ζ+d/(2K))+H(1/(2K))<c_δ/2. Uniform exponential negative bound persists; sum over possible sizes negligible. This rules out all macroscopic offending separators, without a cutoff or rare-simple-conditioning assumption. Connectivity already in parents (alternatively x=0 same proof), and linear lower B_T by degree-d input vertex's ≤d distinct nonempty neighbors as separator, for n>d+1. Thus B_T=Θ(n) w.h.p. 

## 5. Exact optimal routing order and remaining regime

Classical Feige–Hajiaghayi–Lee node-capacitated flow-cut theorem and independent path rounding, detailed parent §6, give B_opt≤C log(n+1)(B_T+n). For both models above the strict threshold, Section4 therefore yields O(n log n) w.h.p. The deterministic entropy lower (2) yields matching Ω(n log n) with no bounded maximum degree condition. This distinction is substantial: in the heavy-tailed range d/(d−1)<τ<2 the usual unweighted mean distance can be of order log log n, too small for the distance-sum lower alone, yet optimal static congestion has n log n order. No claim that shortest-path routing attains this optimum. At exact τ=d/(d−1), c_* in small separator union becomes zero and the argument does not establish linear B_T. We retain only parent polynomial exponent there and do not assert this stronger phase. All β>0 through natural cutoff included strictly above threshold. No external publication or hardware claims.
