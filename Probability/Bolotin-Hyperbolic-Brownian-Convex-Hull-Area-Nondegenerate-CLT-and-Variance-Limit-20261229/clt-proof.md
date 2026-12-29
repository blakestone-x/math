# Hyperbolic Brownian convex-hull area: uniform all-moment seam error, linear variance limit and Gaussian fluctuations

Frozen December 29, 2026. Companion to area LLN11313B the companion proof Primary Bolotin arXiv2612.09768v1 Dec6, Theorem1.4 Eq.(1.9) gives mean area 4t/π+32log2/π−2π+o(1); no pathwise fluctuation claim there. He WRS-P003071-v1 Dec4 https://worldresearchstate.com/research/papers/WRS-P003071/v/1/ proves PERIMETER LLN/CLT, not this area result; no new perimeter claim. This note proves a finite limiting variance σ²≥0 and Gaussian limit at √t, possibly degenerate until a separately audited nondegeneracy argument. Classical Gaussian block CLT, Kingman, elementary moment bounds are prior techniques; new key estimate is an all-moment, uniform in both time spans, area join deficit by controlling intersection of past and future hulls via their Busemann heights. Focused priority exact area CLT requested; no publication until clear and two independent HARD audits. Nondegeneracy must not be included from this note alone.

## 1. Exact statements

For Brownian motion B in H² of curvature −1, generator (1/2)Δ, denote H_[u,v] the path segment closed convex hull, A_[u,v]=Area(H_[u,v]), F_[u,v]=A_[u,v]+2π for u<v, and use F_[u,u]=2π (point hull). Earlier area note proves deterministic F_[u,w]≤F_[u,v]+F_[v,w] for all u≤v≤w using polygon Gauss–Bonnet exterior angles retained by combined hull; it also proves normalized half-plane stationary independent increment block structure and unit hull moments of all orders.

The seam deficit
 D(u,v,w)=F_[u,v]+F_[v,w]−F_[u,w]≥0
satisfies, for every finite q>0,
 sup_{0≤u≤v≤w<∞} E D(u,v,w)^q <∞.                   (1)
This is stronger than bounded expectation deficit (which also follows from Bolotin mean formula).

There exists finite σ²≥0 with Var A_[0,t]/t→σ², and
 (A_[0,t]−4t/π)/√t ⇒ N(0,σ²).
This is a possibly degenerate Gaussian statement. Every positive absolute moment converges to that of this Gaussian, and every positive finite q has sup_{t≥1} E |(A_[0,t]−4t/π)/√t|^q<∞. In particular Var A_t=O(t); no explicit σ² or strict positivity claimed here. Center by expectation equivalently since E A_t−4t/π=O(1), prior Bolotin. The LLN companion already gives all L^q law at linear scale; this strengthens to sqrt scale. Start arbitrary by isometry. No multidimensional or perimeter novelty.

## 2. Reduction at a deterministic seam and past lower height

By affine isometry normalize B_v to i=(0,1) in upper half-plane (x,y), y>0. The past normalized path p↦((X_{v-p}−X_v)/Y_v,Y_{v-p}/Y_v), 0≤p≤v−u, depends only on Brownian increments up to v, while the future relative normalized path depends only on increments after v and is independent of the past. This is exact from Y_t=exp(W_t−t/2), X_t=∫Y_s dZ_s, independent standard real BM W,Z. For future parameter t≥0:
 Y^+_t=exp(W^+_t−t/2), X^+_t=∫_0^t Y^+_s dZ^+_s,
where W^+,Z^+ independent standard BM independent of all pre-v increments.

The past vertical ratio is
 Y^-_p=exp(W_{v-p}−W_v+p/2).
The reversed increments p↦W_{v-p}−W_v, on a deterministic finite span, have the law of standard BM (covariance min(p,p'), zero mean). Put h=min_{0≤p≤v−u} Y^-_p∈(0,1]. For every 0<a<1,
 E h^−a ≤ 1/(1−a).                                (2)
Indeed −log h has stochastic upper bound sup_{p≥0} (W'_p−p/2), with W' standard BM. Its law is Exp(1) by the classical drifted-Brownian running maximum (exponential martingale optional stopping at level z and negative level −L, then L→∞). Thus its exponential a-moment is 1/(1−a). This holds uniformly even as past length grows, and h is measurable in the past, independent of future W^+,Z^+.

The entire past convex hull lies in y≥h, since an upper half-plane horoball y≥h is geodesically convex. Directly any geodesic is a vertical line or upper semicircle centered at boundary, whose segment between points with y≥h never falls below min endpoint height.

## 3. Future infinite-tail half-disk and exponential success time

Consider future Brownian in normalized coordinates, suppress plus superscripts. Define global Euclidean radius
 S=sup_{t≥0} (X_t²+Y_t²)^1/2.
For each 0<a<1, E S^a<∞. Proof: let unit normalized block variables
 U_j=sup_{0≤u≤1}|X_{j+u}−X_j|/Y_j,
 V_j=sup_{0≤u≤1}Y_{j+u}/Y_j.
By stationarity normalized increment pairs, U_j,V_j have common block laws independent of Y_j. They have finite moments of all orders by elementary conditional Gaussian clock estimate (same as §3 of area LLN): V_j≤e^M, M absolute BM unit max, and conditionally on its vertical BM, U_j is Gaussian time-change maximum whose a-moment ≤C_a e^{aM}. For all future times,
 sup |X_t|≤Σ_{j≥0} Y_j U_j,  sup Y_t≤Σ_{j≥0}Y_j V_j.
As a∈(0,1), (Σ b_j)^a≤Σ b_j^a for nonnegative numbers. Moreover E Y_j^a=exp((a²−a)j/2), so Tonelli and independence of block variables from Y_j give finite a-moments of both sums. Since S≤sup |X|+sup Y, E S^a finite. This proves in particular a.s. finite S, without relying on exact ideal-endpoint distribution.

For every integer n≥0, put
 S_n=sup_{t≥0} (((X_{n+t}−X_n)/Y_n)²+(Y_{n+t}/Y_n)²)^1/2.
This has the same law as S and is independent of the entire future-path history up to n, in particular Y_n; it is also independent of original past variable h. The future tail itself is contained in the Euclidean half-disk (upper half-plane) centered at boundary x=X_n of radius Y_n S_n. A half-disk bounded by a semicircle centered on the boundary is a geodesic half-plane and convex in H². If Y_n S_n<h, then the tail's convex hull, including every finite portion thereof, lies entirely in y<h.

Define T=min{n≥0 integer: Y_n S_n<h}, with T=∞ if none. This is not a stopping time, and no strong Markov argument at T is used. For deterministic n, {T>n}⊂{Y_n S_n≥h}, so by Markov inequality, (2), and independent past and normalized tail/history,
 P(T>n)≤ E[h^−a Y_n^a S_n^a]
 ≤ (1−a)^−1 E S^a exp(−a(1−a)n/2).                (3)
Independence of all factors follows from disjoint BM increments: h in original past, Y_n in first n units of normalized future, S_n in remaining future. This is uniform in original past length and in future horizon (defined using infinite continuation of process). In particular T finite a.s. with exponential tail. If success at n=0 is impossible because S_0≥Y_0=1≥h, estimate remains fine.

## 4. A deterministic area loss bound at the seam

In normalized frame let K^- be past hull on original [u,v], K^+ be future hull on normalized [0,b], b=w−v. By §§2–3, K^-⊂{y≥h}. If T≤b, let K_tail=conv future path on [T,b]. It is contained in convex half-disk of radius Y_T S_T<h, hence disjoint from K^-. As K_tail⊂K^+, 
 Area(K^-∩K^+)≤Area(K^+)−Area(K_tail).
By earlier deterministic area+2π subadditivity at split T,
 Area(K^+)−Area(K_tail)≤Area(H^+_[0,T])+2π.
If T>b, monotonicity instead gives Area(K^-∩K^+)≤Area(K^+)≤Area(H^+_[0,T]). Both inequalities are valid also for degenerate intervals since F includes 2π.

Since the combined hull contains K^-∪K^+, its area is at least Area(K^-)+Area(K^+)−Area(K^-∩K^+). Consequently
 0≤D(u,v,w)≤2π+Area(K^-∩K^+)≤Area(H^+_[0,T])+4π.  (4)
Here the hull at random T is taken in entire normalized future process, so defined even if T exceeds selected future horizon.

Prove uniform moments of the right side. Iterating subadditivity and using T integer,
 Area(H^+_[0,T])≤Σ_{j≥0} F^+_[j,j+1] 1_{T>j},
with empty sum if T=0 (point area zero). For Q≥1, Minkowski and Cauchy–Schwarz give
 ||Σ F_j 1_{T>j}||_Q ≤ Σ (E F_j^{2Q})^{1/(2Q)} P(T>j)^{1/(2Q)} <∞,
uniformly in past length by (3), stationarity of unit hull areas and their finite all moments. This argument does not assume T independent of F_j. For Q<1 obtain bound from Q=1. Thus (1) holds for every finite q. This proves the key seam bound independent of the two spans, even when seam v and endpoints u,w are arbitrary deterministic real times. At u=v or v=w it also follows trivially since point augmentation contributes 2π.

## 5. Centered block approximation, uniform sqrt-scale moment estimates

For brevity write F_t=F_[0,t], and for every interval I let ̃F_I=F_I−E F_I. For deterministic adjacent intervals I,J (their union a contiguous interval), we have exact
 ̃F_{I∪J} = ̃F_I+̃F_J−̃D_{I,J},
where ̃D=D−E D. By (1) all L^q norms of these centered defects are bounded uniformly in the lengths of both intervals. For collections of pairwise disjoint intervals (endpoint touching allowed), their *shape-normalized* hull quantities and seam defects within each interval are independent: after normalizing start to i by (x,y)↦((x−X_start)/Y_start,y/Y_start), all involved areas and defects are invariant under that isometry and functions only of BM increment pairs on the interval. This is the iid-block mechanism from §2 LLN note, now also for disjoint intervals arbitrary lengths. At one level of a deterministic merger tree, defects are therefore independent and centered. Different levels need not be independent.

Fix integer b≥1 block length, n large integer. Partition [0,n] into M=floor(n/b) full b-blocks, plus one final remainder block of length l=n−Mb<b if l>0. Let J be the total number of blocks (≤M+1). Merge consecutive pairs of blocks, promote an unpaired final block unchanged, and iterate until a single interval. At level j≥0 (starting with merging original blocks), there are at most ceil(J/2^j)/2 joins, each union disjoint from the others at same level. In particular the sum over levels of square roots of join counts is O(√J) by geometric bound: up to last nontrivial level, J/2^j≥1, so count≤J/2^j+1≤2J/2^j. Centered exact merge rule iterated yields
 ̃F_[0,n] − Σ_full ̃F_block − ̃F_remainder = −Σ_all_joins ̃D.
At any level, L² norm of a sum of m centered independent defects is ≤C√m (sum variances), so using Minkowski over levels,
 ||̃F_n − Σ_full ̃F_block − ̃F_remainder||₂ ≤ C√J. (5)
Constant C independent of b,n. For every even integer exponent 2k≥2 same statement holds in L^{2k} with constant C_k. Indeed expansion of moment of sum of m independent centered variables has all terms with a singleton factor zero; each surviving term uses at most k distinct variables, at most O_k(m^k) index choices, and uniformly bounded moments from (1) via Hölder. Taking 2kth root gives ≤C_k√m. Then Minkowski as above. For arbitrary q≥1 choose even integer ≥q, so the normalized bounds also hold.

At fixed b, ||̃F_remainder||₂ is bounded by C_b independent of n because remainder length ≤b, area monotone and F_b≤sum b unit block F, with stationary law. (Same for any finite q, but b fixed here.) Thus from (5)
 limsup_{n→∞} n^−1/2 ||̃F_n−Σ_{i=1}^{floor(n/b)} ̃F_{b,i}||₂ ≤ C/√b,     (6)
where ̃F_{b,i} are iid centered copies with law ̃F_b (actual disjoint consecutive blocks). This proof covers arbitrary n, not just dyadic multiples, and no large-block variance or tail assumptions needed.

For uniform moments of centered sqrt-scale fluctuations, take b=1, full unit blocks, integer n. Independent centered unit blocks with all finite moments obey same even-moment O_k(√n) norm argument. All join errors bounded similarly from (5). Hence for every q>0 (use larger even integer),
 sup_{n≥1} E |(F_n−E F_n)/√n|^q <∞.               (7)

## 6. Variance limit and Gaussian law

Let s_n=||̃F_n||₂/√n. Since iid centered b-block sum has norm sqrt(floor(n/b))||̃F_b||₂, (6) implies
 limsup_{n→∞}|s_n−s_b| ≤ C/√b
for each fixed b. The sequence s_n is bounded by (7). Thus limsup s_n−liminf s_n ≤2C/√b for every b, hence it converges to some σ≥0 finite as b→∞. Consequently Var F_n/n→σ².

Let Z_n=̃F_n/√n and Z_{n,b}=Σ_{i≤floor(n/b)}̃F_{b,i}/√n. For each fixed b, classical iid real CLT gives Z_{n,b} ⇒ N(0,s_b²) as n→∞ (if variance zero, trivial constant). For every bounded Lipschitz φ,
 limsup_{n→∞}|E φ(Z_n)−E φ(Z_{n,b})|≤ Lip(φ) C/√b
by (6) and Cauchy–Schwarz. Taking n→∞ then b→∞ (s_b→σ), normal laws converge and the approximation error vanishes. Bounded Lipschitz tests characterize weak convergence, so Z_n⇒N(0,σ²). Uniform higher moments (7) imply convergence of every finite positive absolute moment under this weak convergence, even for σ=0, by uniform integrability.

For real t≥1 write n=floor t. Monotonicity and subadditivity imply 0≤F_t−F_n≤F_[n,t]≤F_[n,n+1]. (If n=t skip.) Thus ||(̃F_t−̃F_n)||_q≤2||F_1||_q for q≥1, uniformly. The factor √n/√t→1 and estimates (7) extend convergence in law, all moment convergence and variance/t limit to real t; for q<1 use larger even moment. Finally F_t=A_t+2π, and Bolotin mean E A_t=4t/π+O(1), so centering by 4t/π differs by O(t^−1/2). This proves all statements in §1.

## 7. Boundaries

This is an area-only fluctuation theorem; no perimeter novelty (He prior) and no explicit variance formula, strict positivity or lower bound on variance from this note. The key estimate (1) is independent of the exact expectation formula and holds for all deterministic adjacent spans. Exact drift from Bolotin and Gaussian independent-block argument then give the √t scale limit with finite σ²≥0. A separately frozen and dual-audited positivity proof would upgrade the CLT to nondegenerate; until then always state possible degeneracy. Prior focused area fluctuation search and dual HARD gates mandatory.
