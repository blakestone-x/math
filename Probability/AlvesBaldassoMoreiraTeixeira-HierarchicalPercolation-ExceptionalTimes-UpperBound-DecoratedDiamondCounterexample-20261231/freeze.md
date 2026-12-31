# Absence of exceptional percolating times in admissible hierarchical lattices, and a universal Hausdorff dimension upper bound

Source C. Alves, R. Baldasso, C. G. Moreira, A. Teixeira, *Percolation on hierarchical lattices*, arXiv:2606.11503v1, §12 Question 2 asks for existence and dimension of exceptional times of dynamical percolation on the limiting graph G_infty. The question has a negative answer in general under their precise (H): finite connected seed, terminal distance >1 and two edge-disjoint terminal paths, with no requirement that every edge belong to a terminal path. We construct an explicit 11-edge seed and prove no exceptional times for the entire infinite graph. We also give a universal dimension upper bound and a tameness criterion. We do NOT assert an exact dimension or existence for the ordinary diamond or all remaining seeds.

Classical antecedent: O. Häggström, Y. Peres, J.E. Steif, *Dynamical Percolation*, Ann. IHP Probab. Statist. 33 (1997), 497–528, actual Lemmas 3.1 and 3.4 pp509–510, https://www.numdam.org/item/AIHPB_1997__33_4_497_0.pdf. The former introduces the ever-open interval cover and latter proves zero or infinite cardinality for exceptional times of one vertex at static probability zero. This argument is not a new general dynamical percolation criterion. New application: exact hierarchy-arm exponent, global BS rooting and explicit small decorated seed. The key input is ABMT Theorem8.1, which already gives a two-sided bound on the annealed infinite-volume percolation probability. The companion Q3 finite-volume result is not needed.

## 1. Statement

Use notation of ABMT. Let G_1 be an admissible seed with m edges, terminal distance d>1 and f(p) its crossing reliability function. Let p_* be its nontrivial fixed point, ζ=f'(p_*)>1, and d_f the critical Perron growth eigenvalue of its boundary-edge count matrix M(p*) in Eq(7.8). By source Theorem7.1, 1<d_f<m; source Theorem8.1 identifies β=log(m/d_f)/log ζ as the infinite-cluster exponent. For clarity we only need this formula, not any assumed uniformity in θ(p). Let (G_infty,E_infty) be the marked edge-rooted BS limit from source Props5.7–5.8, sampled according to its law. On each edge, start independent stationary p_* Bernoulli bond percolation and replace its state by an independent Bernoulli(p_*) bit at the arrival times of an independent rate-one Poisson clock. Conditional on the sampled graph, this is stationary dynamical percolation.

Define T={t≥0: G_infty contains an infinite open component at time t} (these are exceptional because source Remark13 and/or the argument below give no infinite component at each fixed time). Then for almost every marked graph, almost surely over its dynamics:

- If β≥1 (equivalently ζ d_f≤m), T is empty.
- In all cases dim_H T ≤ max(0,1−β), with empty-set convention dimension zero.
- There exist explicit H-admissible seeds with β>1, and indeed an infinite family with β arbitrarily large. Take the diamond consisting of two internally disjoint length-two paths from a to b, append a dangling path of length L≥7 at one of its inner vertices, preserving the terminals. This seed has m=4+L and no exceptional times in its limiting graph.

This refutes universal exceptional-time existence under (H), giving a negative instance of Q2. The dimension upper bound holds for all H seeds; if β<1 we leave existence and sharpness open.

## 2. Annealed infinite-volume bound and interval ever-open covering

Let θ_{G,e}(p) denote the probability that at least one endpoint of edge e belongs to an infinite open component under independent Bernoulli(p) bond percolation on the fixed graph G. Source Theorem8.1, equations (8.1)–(8.3), gives

 Θ(p)=E_{G_infty,E_infty} θ_{G_infty,E_infty}(p) ≤ c_7 (p−p*)^β   (p*<p<1).    (1)

This is the ANNEALED root probability, so we will not incorrectly substitute a uniform bound for each realized graph or each possible root. By monotonicity and β>0, Θ(p*)=0, and consequently static critical percolation probability is zero for either root endpoint for almost every rooted graph.

For a deterministic closed interval I of length δ, declare each edge in the entire infinite graph ever-open if it is open at any time of I. The ever-open indicators are independent across edges conditional on the graph and their common probability is

 p(δ)=1−(1−p*) exp(−p*δ),

because initial stationarity gives closed probability 1−p*, and open refreshes form a Poisson process of rate p*. Endpoint inclusion causes no change in the probability (a fixed deterministic time is almost surely not a refresh). In particular 0≤p(δ)−p*≤p*(1−p*)δ. An infinite open component through an endpoint of the root at any time in I implies that endpoint belongs to an infinite component of the ever-open graph. This classical domination is the mechanism in HPS Lemma3.1. By (1), averaging this implication over the marked BS graph gives probability that the root percolates in the ever-open configuration bounded by C δ^β, for 0<δ≤1. This is an ordinary measurable static infinite-connectivity event, a countable intersection of finite-distance connectivity tests conditional on a locally finite graph.

Define T_root={t≥0: at least one endpoint of E_infty belongs to an infinite open component}. For δ_k=ζ^{-k} cover [0,T] by N_k=ceil(T/δ_k) closed intervals of length at most δ_k (T>0). Count as good each interval if the ever-open graph has an infinite component containing at least one root endpoint. Let H_k be this count. The good intervals cover T_root∩[0,T] simultaneously for every k by the deterministic implication above. By (1),

 E H_k ≤ N_k C δ_k^β ≤ C_T ζ^{(1−β)k}.   (2)

No temporal independence between intervals or levels is required.

If β>1, then P(H_k≥1)≤E H_k→0. Since occurrence of a root exceptional time implies H_k≥1 for every k, probability of such a time is zero. More precisely the measurable event liminf H_k≥1 has probability zero; use this countable cover property when rerooting.

For β=1, (2) gives sup_k E H_k≤C_T. Fatou implies liminf_k H_k<∞ almost surely. Any finite collection of n distinct times in T_root∩[0,T] has a positive minimum pairwise distance; for all sufficiently fine covers each interval contains at most one of them, hence H_k≥n. This shows that the root exceptional-time set is finite almost surely (indeed bounded by liminf H_k). Conditional on almost every graph, both fixed root endpoints have static probability zero by (1). Apply HPS Lemma3.4, which states for any graph and any fixed vertex with static percolation probability zero, the number of times in [0,1] at which it percolates is either zero or infinite almost surely. Thus the finite set of times for either endpoint is empty on [0,1]. By stationarity the same holds on integer translates, and their countable union covers [0,∞). This includes the endpoint β=1 with exact classical credit.

For Hausdorff dimension, let s>max(0,1−β). The cover content at exponent s is at most H_k δ_k^s; its expectation is bounded by C_T ζ^{(1−β−s)k}, summable over k. By Tonelli, almost surely Σ_k H_k δ_k^s<∞, so the contents tend to zero; meshes tend to zero, thus H^s(T_root∩[0,T])=0. Countably many rational s and integer T give the dimension bound.

## 3. Root to every edge simultaneously

We justify the global conclusion rather than interpreting the estimate as merely root-dependent. On every finite undirected graph with edge-uniform root, the transition taking a current edge e, selecting one of its two endpoints with probability1/2 each and then a uniformly selected incident edge f, has symmetric transition kernel on edges
 K(e,f)=Σ_{v common to e,f} 1/(2 deg v).
Thus the uniform edge-rooted distribution is stationary. This passes to the marked BS limit, since for bounded continuous local test functions, the expectation after rerooting is a bounded local continuous function of the edge-rooted marked graph (the incident finite stars and remainder of the tested ball lie within one larger ball). Equality of expectations passes by BS convergence and characterizes the stationary marked law. Loopless seeds suffice for the explicit example; in general use endpoint half-edges and multiplicities in K, which is still symmetric. Rerooting uses only the underlying graph, not the percolation marks. Assigning iid per-edge dynamic paths conditional on the graph therefore preserves stationarity of the full graph/dynamic mark law under this rerooting (the conditional product law is unchanged by rerooting).

We transfer only measurable properties of static ever-open covers and countably many limits. For β=1 use HPS lemma conditional on fixed graph and apply it to all vertices, which are countable, independently of any measurability of their uncountable-time union.

For a null measurable failure of the root covering property (dimension bound when β<1, finiteness when β=1, empty candidate set when β>1), stationarity guarantees it is null at every finite step of the edge walk. Conditional on any connected locally finite graph and dynamic realization, every edge can be reached from the original root by a finite sequence of transitions, each with positive probability. Hence if there were some edge with a failure at distance r in the edge adjacency graph, the conditional probability of failure at step r would be positive. For each fixed r the unconditional probability is zero, so its nonnegative conditional probability is zero almost surely; intersect over r. This transfers the conclusion to all edges on one full-probability event. In the β=1 case stationary reroot of static arm bound yields static zero for every vertex almost surely; conditional HPS eliminates each finite nonempty exceptional set. Finally, an infinite open component contains an edge (indeed a ray by local finiteness), and its time belongs to some endpoint exceptional set. Therefore T is a subset of the countable union over root alternatives of their exceptional time sets; it is empty for β≥1 and has dimension upper bound by countable stability otherwise. Fubini yields the claimed quenched almost-sure assertion for almost every BS graph.

## 4. An explicit 11-edge seed

Fix a diamond with terminals a,b and two internally disjoint paths of length2. Its reliability is f(p)=1−(1−p²)², p*=(√5−1)/2 and ζ=f'(p*)=4(p*)² (use 1−p*=(p*)²). Attach an L-edge simple dangling path at a nonterminal diamond vertex. The new seed is connected and has the same terminal distance2 and two disjoint terminal paths; an optional orientation can be chosen arbitrarily. Dangling path edges cannot change terminal connectivity, so f,p*,ζ unchanged. The number of seed edges is m=4+L.

Bound M(p*) column sums from source Eq(7.8): for each oriented seed edge e, remove it and run independent seed percolation on the remaining edges; each column specifies the endpoint set (tail, head, or both), and the three rows are the probabilities of reaching only a, only b, or both. The four diamond edges contribute at most4 total to each column because the three nonempty terminal statuses are mutually exclusive. Number tail edges in order j=1,...,L from its attachment vertex. For any of the three column endpoint subsets, when that j-th edge is removed, an endpoint subset can reach a seed terminal only via the attachment-side endpoint and the preceding j−1 tail edges, all open. The far endpoint is in an isolated tail segment and cannot reach either terminal. Thus the column-sum contribution of this edge is at most (p*)^{j−1}, irrespective of its orientation or the column. As M(p*) is nonnegative, its Perron eigenvalue is bounded by its maximum column sum,

 d_f≤4+Σ_{j=1}^L (p*)^{j−1}<4+1/(1−p*).

Therefore
 ζ d_f<4(p*)²(4+1/(1−p*)) =28−8√5<11
(the final inequality follows from 8√5>17, i.e. 320>289).
For L≥7 we have m≥11, hence ζ d_f<m and β>1. As L grows, d_f remains bounded while m grows without bound and ζ fixed, so β→∞ along this explicit family. Theorem applies and there are no exceptional times anywhere in their limiting critical dynamical percolation.

## 5. Source and priority audit

Exact ABMT source §1.1 lines78–88 (/tmp/diamond.txt), Prop5.8 lines1140 onward, source §12 Q2 lines2440–2442 verified. The static critical absence is Remark13; critical one-arm exponent and expected counts are Theorem7.1; β formula from Theorem8.1. Classical HPS1997 original source actual pages509–510 Lemmas3.1 and3.4 verified, and standard ever-open argument is credited. Our proof directly uses the source infinite-volume annealed bound Thm8.1 Eq8.2, so the companion Q3 exact finite-volume profile is not needed. Current/historical search source title/identifier, authors, exceptional times + hierarchical percolation, WRS/Trure/IsItSolved/Transoperability no exact hierarchy result found. Independent prior screen pending. The claim is not first tame critical graph (regular trees and high dimensions classical); it is failure of universal existence under ABMT (H) in their specific BS hierarchical framework, and explicit universal upper bound/criterion.
