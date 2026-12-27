# Finite local exit moments do not imply finite mean propagation: complete bounded-cell replication classification

Same-program companion to the Bernoulli sub-Poisson space–time SINR counterexample. Stronger phenomenon: a strongly dcx sub-Poisson process can give every node uniformly bounded geometric local exit tails, while the annealed mean optimal delivery delay still grows at the activated exponential rate. No separate named problem count, no practical system or almost-sure quenched speed claim.

Source and prior: Błaszczyszyn–Yogeshwaran, https://arxiv.org/pdf/1111.6017, Adv Appl Probab (2014), §6.3.2 asks for arbitrary sub-Poisson extension of finite time-space delays. Their §4.2.1 establishes sub-Poisson perturbed lattices through convex-order-small replication. Baccelli–Błaszczyszyn–Mirsadeghi, https://arxiv.org/pdf/0911.3721, Prop3.1/Cor3.3 Poisson exit obstruction and Prop3.3 annealed expected path delay divergence, explicitly connect local isolation to propagation. Neither says finite local mean alone suffices. The distinction here is a concrete strengthened counterexample and exact all-bounded-replication classification, including when individual nodes are never isolated. Source and classical Rayleigh interference product fully credited. Direct current prior searches “finite local delay infinite time constant”, cluster exit/space-time SINR and Project Diderot direct SINR/sub-Poisson/author searches found no exact same strengthened theorem. Priority provisional.

## Model and theorem
Use uniformly shifted unit square cells as in the parent Bernoulli theorem, but each cell independently contains K iid uniform nodes, where K∈{0,1,…,M} for some finite M≥1, with 0<λ=E K<∞. Write p_0=P(K=0), p_1=P(K=1). Point process stationary simple intensity λ; if K≤cx Pois(λ), then the conditional-cell replication comparison in the parent proof gives strongly dcx-sub-Poisson. All marks and parameters exactly as parent: pathloss (Ar)^β, β>2, Rayleigh fading of rate μ, positive finite essential infimum of noise w_*, threshold θ>0 and Bernoulli medium-access p∈(0,1). Set κ=μ θ A^β w_*.

Let L_x be the source's local exit delay to any other node, and L_cell,x the optimal causal time to leave x's own occupied cell (may reach other nodes in the cell first, with or without knowledge of future marks). Let P_{x,y} be source optimal causal delay to y. Then:

(i) If p_0=0 (cells never empty), conditional expected optimal delivery is O(1+D) uniformly at distance D=|x−y| by the nonanticipating bounded-hop route, and any point's L_x and L_cell,x have uniform geometric upper tails.

(ii) If p_0>0, for every p_1≥0 the exact typical-point Palm cell-exit logarithmic tail is
    log P^0(L_cell,0>t) ∼ −π|log p_0| (log t/κ)^(2/β).
Moreover under the explicit twofold Palm law for distant endpoints,
    D^(-β) log E^{x,y} P_{x,y} → κ.
Thus all strictly positive moments of the typical cell-exit delay are infinite, and the annealed mean delivery grows superlinearly. Each fixed delay is nevertheless finite a.s.

(iii) In the same p_0>0 regime, individual-node exit delay satisfies an exact dichotomy. If p_1>0 its log tail is exactly the same as in (ii), so every positive moment infinite. If p_1=0, every occupied cell contains at least two nodes; any node has a partner within √2, hence the conditional L_x throughout the entire geometry has a uniform geometric upper tail. In this case all individual exit moments are uniformly finite, despite (ii).

In particular for every integer M≥2, take K=M with probability 1−ε and K=0 with probability ε, where ε=(e^(-M))/2. This is strongly dcx-sub-Poisson, has p_1=0, and gives the striking case (ii)+(iii). For a simple concrete rational example, K=2 with probability 9/10 and zero with probability1/10; mean 1.8. This also satisfies convex domination.

## Proof
The deterministic geometry estimates of parent theorem hold with all cell-count factors multiplied by M. Each fixed forward pair at length r has per-slot direct success probability at least
    kδ exp[−(κ+δ)r^β−C_M(1+r²)]                     (1)
for every δ>0, from the Rayleigh product and dyadic summation of interference over bounded cell occupancy. Every edge has probability at most exp(−κ r^β) by ignoring interference/access constraints. Hence the probability that some edge from a *given* node to a node at distance at least r exists in a slot is at most
    C_M(1+r)² exp(−κ r^β).                         (2)
Both estimates uniform conditional on geometry, including multiple nodes in the same cell (no minimum inter-node separation is needed, because the ALOHA interference factor is bounded below by 1−p per near interferer). Marks iid over time. In particular direct edges can be waited for by geometric clocks of positive parameter.

Single-point Palm law from Campbell identity: phase remains uniform, the forced cell has size-biased occupancy law k P(K=k)/λ, one designated point exactly at x and the other k−1 points iid uniform, all other cells independently original. For two points distance >√2, always distinct cells, factorial density λ² independent of phase; conditional kernels force the two cells independently by the same size-biased rule, with remaining cells original. This constructs explicit Palm versions at every distant pair, no Slivnyak assumption.

Let R_out(x)=distance from x to the nearest node outside its own cell. Almost surely finite by independence and λ>0. Under P^x, if p_0>0, independence of all *other* cells and full/partial ball-cell counts give uniformly
    log P^x(R_out(x)>r)=πr² log p_0+O(r+1).         (3)
For the lower bound require all intersecting other cells empty; for the upper require all fully contained other cells empty. Under twofold Palm, for r<D−√2 the same lower bound holds for no outside-source-cell node within r of x, because the full destination cell is beyond that radius. Excluding forced cells changes at most two counts. For p_0=0 every cell is filled, so R_out≤a fixed constant by choosing an adjacent cell.

Any successful path leaving x's cell must at some slot traverse an edge from a node z in that cell to a node outside. Every such edge has length at least (R_out−√2)_+. At most M possible senders exist in the cell. Hence if the environment has R_out≥r>√2, the union probability of any outgoing cell edge in a slot is at most
    M C_M(1+r−√2)² exp[−κ(r−√2)^β]
for sufficiently large r, by (2) and monotonicity of its upper bound at large length. This bound remains valid regardless of which sender a path chooses or even whether the path has future-mark knowledge: exit by time T requires at least one such edge during the first T slots. Union bound across slots suffices. Conversely the direct transmission from x to its nearest outside-cell node yields a geometric upper bound on L_cell,x in the given environment by (1) at r=R_out.

Put v=log T, r_+=[(1+ε)v/κ]^(1/β), r_-=[(1−ε)v/κ]^(1/β) as in parent. On R_out≥r_+, T times the preceding cell-exit probability tends uniformly to zero, since (r_+−√2)^β/r_+^β→1 and ε>0. Therefore conditional P(L_cell,x>T)→1 there. On R_out≤r_-, choose δ small so (κ+δ)(1−ε)/κ<1−ε/2; r_-²=o(v), and the geometric upper bound yields conditional tail at most exp(−T^(ε/3)) for large T. Applying (3), then ε↓0, proves the exact logarithmic tail (ii), even though L_cell,x itself is not assumed geometric. The power 2/β<1 makes all strictly positive annealed moments infinite.

For distant-two-point delay, upper bound by direct wait (1) at r=D yields limsup D^-β log E^{x,y}P≤κ+δ, then δ↓0. Lower bound on no outside-origin-cell node within r=(1−ε)D for fixed ε>0 and D sufficiently large: cell-exit before reaching y is necessary, and conditional mean cell-exit delay at least constant times exp[κ(r−√2)^β]/(1+r)^2 by the union bound (choose T approximately one half of inverse per-slot upper probability). Multiply by void lower probability exp[−π|log p_0|r²−O(r+1)]. Since β>2, scaling log by D^β and then sending ε↓0 gives liminf≥κ. This proves the exact twofold Palm exponent regardless of p_1.

If p_1=0, every node has another node in its own cell at distance ≤√2. By (1), direct wait for such partner dominates local L_x from above with parameter uniformly bounded away from zero. This proves all local moments finite. If p_1>0, under the single Palm law the forced cell is singleton with probability p_1/λ>0 independent of phase and outside field. On singleton event L_x=L_cell,x, giving lower log-tail bound via (3) restricted to that event, which has the same void exponent. Always L_x≤L_cell,x, giving matching upper bound. This proves exact dichotomy. Finally if p_0=0, nearest outside-cell node uniformly bounded, geometric cell wait; local exit dominated by cell exit. Choose any path of adjacent cells from x to y, O(1+D) hops, representative nodes and final destination, bounded hop lengths. Direct waiting for each hop has uniform conditional expected value by (1) and fresh marks at stopping times, giving the claimed nonanticipating uniform upper bound.

## Strongly sub-Poisson explicit example
For K=M Bernoulli(1−ε) with ε=(e^(-M))/2, λ=M(1−ε), verify convex order against Z~Pois(λ) by all integer stop-loss thresholds. At s=0 both means λ. At integer 1≤s≤M−1,
    E[(K−s)_+]=λ−(1−ε)s,
    E[(Z−s)_+]=λ−s+E[(s−Z)_+] ≥ λ−s+s e^-λ.
Since ε=(e^(-M))/2<e^-λ, the latter dominates. At s≥M comparison trivial (left zero), at negative s equality by means. Stop-loss expressions interpolate linearly between integers, so the comparison is for all real s, giving convex order. Thus parent conditional replication lemma proves dcx domination. For M=2, ε=1/10 similarly satisfies ε<e^-1.8 (e^1.8<e²<10), giving the rational example. The paired points can be arbitrarily close without violating simplicity, because their independent uniform laws are diffuse. Each occupied cell has a partner for every node, proving uniform conditional geometric exit tails, yet the empty-cell probability is positive. This shows that even eliminating single-node traps and controlling every local exit moment cannot ensure finite annealed long-distance delay in the source's strongest sub-Poisson class.

## Scope
No novelty of bounded-cell replication construction, known ALOHA product or Poisson isolation obstruction. No conclusion on arbitrary quasiperiodic density controls, a.s. quenched travel speed, or finite prescribed engineering networks. Exact two-point expected exponent and cluster/local separation are the new scoped statements. Two independent cold audits passed, with corrected epsilon parenthesis.
