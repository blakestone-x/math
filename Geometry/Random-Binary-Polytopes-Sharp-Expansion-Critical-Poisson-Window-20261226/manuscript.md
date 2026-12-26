# Exact edge-expansion phase transition for random 0/1-polytopes, including the critical window

Internally independently audited, 26 December 2026 UTC. Builds directly on the companion frozen sharp minimum-degree theorem at minimum-degree.md (original frozen version 15,966 bytes SHA fb394451b0e5865e06b28058b5d41be822ba83f5a4bb296cd3a37ea8a20c5b06). That first theorem concerns degree only. This separate manuscript proves edge expansion through all cuts, using a nontrivial published-in-arXiv pure-path lemma of Guo–Tomon, adapting their flow to tolerate rare almost-full centers, and the new exposed-edge minimum-degree estimate. Their original phase-transition order away from p=1/2 and Christophe et al.'s related Ω(n) lower are prior, explicitly credited. Independent proof and direct prior audits passed; priority provisional, no external peer review. See explicit scope correction below.

## 1. Statement

Independently retain every point of the n-dimensional binary cube with probability p_n to form V. Let G be the 1-skeleton of conv(V), with retained points as vertices and adjacency defined by one-dimensional faces. Let δ(G) be its minimum degree, and define
  h(G)=min_{∅≠S⊆V, |S|≤|V|/2} e_G(S,V\S)/|S|
where e_G counts undirected crossing edges once. Write N=2^n, A_n=log n·log_2 log n with inner log natural. Let X_n count fully retained closed radius-one Hamming balls (their center and all n ordinary neighbors). For |V|≤1 define these quantities arbitrarily, irrelevant since that event vanishes in all our regimes.

**Theorem A.** For every fixed p∈(1/2,1) with p_n=p, h(G)/n→1 in probability. For every fixed p∈(0,1/2) with p_n=p, log h(G)/A_n→1 in probability. In both cases the same sharp scale holds for minimum degree. The linear-regime leading constant answers the explicit constant gap in Christoph–Diskin–Lichev–Sudakov arXiv:2604.20589 §9; the fixed lower-density leading coefficient also follows directly from Guo–Tomon Theorem 3.9(b), credited as a prior corollary.

**Theorem B.** For any sequence p_n→1/2, the two simultaneous high-probability implications hold:
  X_n>0:  h(G)/n=1−o_P(1) and δ(G)=n;
  X_n=0:  log h(G)/A_n=1+o_P(1) and log δ(G)/A_n=1+o_P(1).
Precisely, for every ε>0, probability of either implication failing its tolerance tends zero. Thus log h(G)/A_n−1{X_n=0}→0 in probability. If λ_n=N p_n^(n+1)→λ finite, the companion theorem gives X_n⇒Poisson(λ); hence log h(G)/A_n has limit Bernoulli with mass e^−λ at 1 and 1−e^−λ at 0. If λ_n→∞, X_n>0 with probability tending one and h(G)/n→1. If λ_n→0, log h(G)/A_n→1. In particular p_n=(1+a/n)/2 gives λ=e^a/2. The no-full-ball conditional expansion is n^((1+o_P(1))log_2 log n), while the full-ball conditional expansion is (1+o_P(1))n. At p=1/2 each regime has nonzero limiting probability: exp(−1/2) for large expansion, 1−exp(−1/2) for linear expansion.

We prove an intermediate deterministic-cut estimate using random geometric properties: whenever p_n stays in a compact interval [η,1−η], for each fixed tolerance ε>0 there exist deterministic K=K(η) and A=exp((1−ε+o(1))A_n) in the lower-bound sense, with probability tending one
  h(G) ≥ A(δ(G)−K)/(A+δ(G)).                         (2)
No claim of exact ratio h/δ→1 in the superpolynomial regime, uniformity for p→0 or p→1, unrestricted Mihail–Vazirani conjecture, or exact second-order terms. In the linear regime (2) does imply asymptotic equality h∼δ=n.

## 2. Imported pure-path lemma and parameters

Primary source He Guo and István Tomon, Random 0/1-polytopes expand rapidly, arXiv:2604.09520v1, https://arxiv.org/pdf/2604.09520. Directly inspect its Definition1 and Lemma3.3 (PDF p10), which applies for any p∈(0,1), not only densities bounded away from one-half. Adopt notation Q^d_n for the graph on the entire cube connecting pairs at Hamming distance exactly d; D=binom(n,d). Let G_d(V) be the subgraph of G in which two sampled points at distance d are adjacent if every other cube point in their minimal axis-parallel face is absent. This is indeed a subgraph: translate by reflections so one endpoint is 0 and minimize sum of coordinates outside the support of the other; the exposed face is exactly their segment (Guo–Tomon Lemma2.7).

A retained vertex is α-full if at most α n of its ordinary distance-one neighbors are absent. Call such retained vertices bad, all others good, let W be good retained vertex set. For x,y Hamming distance 3d, split differing coordinates deterministically in increasing order into three blocks f_1,f_2,f_3 each of size d. For disjoint d-sets t,u outside these differing coordinates, the pure path of Definition1 is the length-seven sequence of block flips t,u,f_1,f_2,f_3,t,u from x to y. It is a genuine path with all edges in Q^d_n. We use the following source lemma, not claim it as ours:

For fixed α>0, there exists c>0 such that for any d≥3, p∈(0,1), with q=p(1−p)^(2^d−2)≥n^−0.1 and (α/8)^d≥n^−0.1, a fixed good pair x,y in V at distance 3d has at least c^d q^7 D² pure paths entirely in G_d(V) with conditional failure probability ≤exp(−n^1.5). Conditioning here on x,y retained and non-α-full, as in source Lemma3.3. This is the only imported substantive probabilistic/geometric path lemma. The source uses its own proof to establish all-pairs flows when p bounded away below 1/2; we adapt the rerouting construction to all good endpoints even when many bad vertices exist. We provide deterministic path/congestion details below rather than invoking the restricted conclusion.

Fix η>0 such that η≤p_n≤1−η throughout eventually. For a fixed ε∈(0,1/2), choose d the largest odd integer ≤(1−ε) log_2 log n. Then d≥3 eventually, d=O(log log n), 2^d≤(log n)^(1−ε), q=n^−o(1), and (α/8)^d=n^−o(1) for any fixed α. Hence both source lemma inequalities hold for large n. Decrease c if necessary to c≤1/2 and define L=c^d q^7 D² and b=L/D=c^d q^7 D. Both are positive reals; lower bound on integer counts by these reals is sufficient. In particular b/D=n^−o(1), and log D=(1−ε+o(1))A_n, by elementary binomial bounds (n−d+1)^d/d!≤D≤n^d.

## 3. Uniform geometric and rarity properties

We establish the following events simultaneously with probability tending one for any density sequence in [η,1−η]. Choose α∈(0,1/4) sufficiently small that H(2α)<−(1/2)log(1−η) with H binary entropy in natural logs. Let R=ceil(2 log_2 n). Let K a sufficiently large fixed integer depending only on η (and chosen α).

(a) |V|≥η N/2 by Chernoff. For every cube center x, both its distance-d and distance-3d spheres contain at least p_n/2 times their full sizes in retained points. For each center the count is binomial with expectation ≥η binom(n,d) or η binom(n,3d); Chernoff failure exp(−Ω(D)) or exp(−Ω(binom(n,3d))). These dimensions satisfy d≥3 and 3d≤n/2 eventually; both counts dominate n². Union over N centers valid.

(b) Every edge of G has Hamming length at most R, with high probability. For d'>R, two points at distance d' can be adjacent only if no other antipodal pair in their minimal cube face is jointly retained (companion §1 / Guo–Tomon Lemma2.8). Edge probability ≤p_n²(1−p_n²)^(2^(d'−1)−1)≤C exp(−η² 2^(d'−1)). For d'>R this is exp(−Ω(n²)). At most N² cube pairs means union probability o(1).

(c) Every ball of Hamming radius R centered at any cube point contains at most K bad retained vertices, and number of bad vertices is o(N). To prove, for any k distinct candidate bad centers (k a fixed later chosen integer), each radius-one closed ball B_1(v_i) has n+1 points; any two distinct such balls intersect in at most two points. Remove from each ball all points shared by any other ball of the k centers. The remaining private subsets U_i are disjoint, each size at least n+1−2(k−1). Event v_i bad entails at most αn missing points in full B_1(v_i) because v_i itself must be sampled. Hence at most αn missing in U_i. Dropping constraints on removed overlaps can only increase probability. Trials on private sets are independent, and each specified status probability factor ≤1−η. Since α n/|U_i|≤2α for sufficiently large n, the entropy binomial bound gives
  P(v_i all bad) ≤ [(1−η)^(n+1−2(k−1)) exp((n+1) H(2α))]^k
                ≤ exp(−κ k n + O_k(1)),
where κ=−log(1−η)−H(2α)>0. For a single center this also bounds individual bad probability by exp(−κ n+O(1)), so E|V\W|≤N exp(−κ n+O(1)), Markov ⇒ |V\W|=o(N) w.h.p.

Number of candidate lists of k distinct centers in a common radius R ball is at most N·(Σ_(j≤R) binom(n,j))^k = exp(n log 2+O(k R log n))=exp(n log 2+o(n)). Take k constant with κ k>log 2, set K=k−1. Union over all cube ball centers and all such k-tuples yields o(1). This proves the local multiplicity bound without assuming independence of overlapping radius-one balls, and works even at p>1/2 where global bad count can be exponential. Since every G-neighbor lies within R, every vertex has at most K bad neighbors; in particular bad-induced maximum degree ≤K. Since d,3d<R eventually, the same bound applies to any relevant distance-d or distance-3d sphere.

(d) For every ordered good pair x,y with dist_H(x,y)=3d there are ≥L pure paths in G_d(V). Source Lemma3.3 conditional bound as above, multiply by probability of its conditioning event (at most one) and union over ≤N² pairs. Failure bound N² exp(−n^1.5)=o(1). No claim that the intermediate vertices of pure paths must be good; they may be bad, and flow will run in full G, which is essential to our adaptation. This lemma remains uniform even for p_n>1/2 because its hypotheses concern only q, α,d and the endpoints' non-full status.

(e) Every good x has at least b neighbors in G_d(V), at least b−K of them good. Indeed distance-3d sphere from (a) contains ≥p_n binom(n,3d)/2 retained, and since (c) it contains at most K bad, choose some good y there. Among the ≥L pure paths from x to y, a particular first neighbor x⊕t permits at most D choices of the other d-set u (f_1,f_2,f_3 determined by endpoints). Each distinct pure path specified by t,u; thus at least L/D=b distinct first neighbors. At most K are bad by (c). No independence used between path events beyond source lemma.

## 4. Low-congestion base paths on Q^d_n

This is also Guo–Tomon Lemma3.1 plus Lemma2.6; we supply a short self-contained construction. Because d odd, for any coordinate i choose two d-sets A,B avoiding i with overlap (d+1)/2, so |A xor B|=d−1. Let C=(A xor B)∪{i}; |C|=d and A xor B xor C={i}. The needed distinct coordinates are available since d=o(n). Thus a ordinary one-coordinate flip can be simulated by three d-step moves. Every cube pair x,y consequently has a Q^d_n walk length ≤3n; loop erase to a simple path. This includes x=y as a trivial path.

Take any such fixed base paths. Q^d_n is edge-transitive under cube translations and coordinate permutations. For each ordered pair x,y, choose independently a uniform cube automorphism g and use g of the original path between g^−1 x,g^−1 y. The expected number of all chosen paths using a given undirected edge is at most total path length across ordered pairs divided by #edges, i.e.
  C_0=3n N²/(ND/2)=6nN/D.
Reason: summing over all pairs, for each fixed g the endpoints permute cube pairs, and g^−1 maps any fixed edge uniformly over all edges. Each edge-use indicator for each pair is independent because automorphism choices independent. Since C_0≫log N, multiplicative Chernoff (or standard bound using upper expectation) and union over ≤N² edges imply existence of a deterministic collection of simple ordered-pair base paths with every undirected edge appearing in at most T_0= 2C_0=12nN/D paths. Indeed P(edge count≥2C_0)≤exp(−C_0/3). This collection chosen independently of V, though independence not needed after deterministic existence.

## 5. Reroute demands only between good retained endpoints

On the good events (a)–(e), fix V deterministically. For every ordered pair of distinct good endpoints x,y∈W, let x=x_0,...,x_k=y be its simple base path in Q^d_n; successive displacement supports E_i=supp(x_i xor x_(i+1)) have size d. For x=y use trivial route. We choose shifted vertices z_i=x_i xor 1_(T_i), T_i a d-set, **sequentially** i=0,...,k:
* if i=0 or k, candidates z_i are good neighbors of x_i in G_d(V); count before further restrictions at least b−K, since endpoints good;
* if 0<i<k, candidates are good sampled points in sphere S_d(x_i); count ≥ p_n D/2−K by (a),(c).
* in either case forbid T_i from intersecting any of E_(i−1) if i>0, E_i if i<k, and T_(i−1) if i>0.
Choose uniformly from the remaining candidates. At most 3d forbidden coordinates exclude at most 3d binom(n−1,d−1)=3d² D/n candidates. This is o(b), since b/D=n^−o(1). Also K=o(b) and interior count p_n D/2≥b for all sufficiently large n (c≤1/2, d→∞). Thus every choice set has at least b/2 candidates. Every z_i good, and consecutive shifted points differ in exactly 3d coordinates because T_(i−1), E_(i−1), T_i pairwise disjoint. This sequential construction covers k=1 as well. In particular it does not rely on independence of endpoint choices or on potentially insufficient separate marginal bounds. Each conditional selection probability of any prescribed z_i is ≤2/b, and for any prescribed consecutive pair the joint probability is ≤4/b² by the conditional bound at both steps, integrating over prior choices.

Connect x to z_0 and z_k to y by their single G_d(V) endpoint edges (by choice). For each i=1,...,k choose uniformly among the at least L pure paths in G_d(V) from z_(i−1) to z_i. Such paths exist by (d). Concatenate these and the endpoint edges into a walk in G_d(V) ⊆ G; erase loops if desired. No restriction on good/bad status of intermediate path vertices is imposed or needed. For each ordered pair x,y∈W this constructs a unit fractional demand route in the entire graph G.

## 6. Exact congestion accounting

Define congestion of an undirected G edge as the sum over ordered good endpoint pairs of expected number of its traversals in the constructed walk (count multiplicity, an upper bound on post-loop-erasure congestion). Bound endpoint and inner portions separately.

For a given edge e, to appear as first or last endpoint connector one of x,y must be an endpoint of e; there are at most 4N ordered-pair occurrences across these two roles, each probability ≤2/b. Hence endpoint contribution ≤8N/b.

Fix an ordered pure path F with endpoints z,z' of distance 3d. For any fixed good pair and base index i, P(F chosen for this portion)≤4/(b²L) by consecutive selection bound and conditional uniform pure path choice. Moreover its base edge s=x_(i−1),t=x_i must satisfy distances H(z,s)=H(s,t)=H(t,z')=d. Since H(z,z')=3d, triangle equality in Hamming metric implies the three supports of these steps pairwise disjoint and partition the 3d differing coordinates (otherwise some coordinate changed twice, reducing net Hamming distance below 3d). Thus there are at most (3d)!/(d!)³≤3^(3d) compatible ordered base edges s,t. Each undirected edge appears across all chosen base paths at most T_0 times, and each occurs once at most within any simple path. Therefore the sum of probabilities of selecting this F across all good pairs and all indices is at most 3^(3d) T_0·4/(b²L).

For a given undirected edge e of Q^d_n, the number of ordered pure paths F containing it is at most 14·3^(3d) D⁴. To verify without relying on a typographical discrepancy in source Lemma3.2, enlarge to semi-pure paths allowing any ordered partition of the endpoint difference into f_1,f_2,f_3, not fixed increasing order. This family is invariant under all cube translations and coordinate permutations. Total ordered semi-pure paths ≤ N binom(n,3d)·3^(3d)·D² ≤ N·3^(3d) D⁵: choose endpoints, partition, choose t,u; omitting disjointness only upper bounds. Here binom(n,3d)≤D³ by counting partitions. Each path contributes at most seven edge appearances; edge transitivity gives per-edge count ≤ 7·N·3^(3d) D⁵/(ND/2)=14·3^(3d)D⁴. The source proof of Lemma3.2 gives this same D⁴ bound (its displayed statement in some text rendering says D²; we use the explicitly verified weaker D⁴ bound only).

Multiply the per-path probability sum by per-edge path count, and use T_0=12nN/D. The total inner congestion is at most
  56·3^(6d) D⁴ T_0/(b² L) = 672·3^(6d) n N D³/(b² L).
Therefore all-edge congestion C satisfies
  C ≤ 8N/b + 672·3^(6d)nND³/(b²L)
    = O(N/(c^d q^7 D) + 3^(6d)c^(−3d)q^(−21)nN/D)
    ≤ N n^(1+o(1))/D.
Here 3^{6d}, c^(−3d), q^(−21) all n^o(1) as d=O(log log n) and 2^d=o(log n). Edge e outside G_d(V) has congestion zero; multiplicity accounting covers walks that reuse edges. This is an actual good-to-good all-pairs flow in the full graph, not an unproved claim about expansion of the good induced subgraph.

## 7. From good-demand congestion and bad local multiplicity to every cut

For any S⊆V with 0<|S|≤|V|/2, put g=|S∩W| and b_S=|S\W|. We use the two independent lower bounds:
(i) Each ordered pair with x∈S∩W and y∈W\S carries one unit of fractional route crossing cut edges at least once. Because |V|≥ηN/2 and |V\W|=o(N), complement good count |W\S|≥|V|/2−o(N)≥ηN/8 for large n. The path congestion bound yields
  e_G(S,V\S) ≥ g ηN/(8C) ≥ A g,
where A=(η/8)N/C can be replaced by a deterministic lower bound D n^(−1−o(1)). Taking logarithms, log A≥(1−ε+o(1))A_n. In particular A/n→∞.

(ii) The sum of degrees of bad vertices in S is ≥δ(G)b_S. Each such vertex has at most K bad neighbors by local rarity and edge length cap, so the double-count of internal bad-bad edges is ≤K b_S. Each good vertex in S has at most K bad neighbors, so the edges from bad vertices of S to good vertices of S number ≤K g. Thus subtracting all internal degree contributions of bad vertices yields
  e_G(S,V\S) ≥ (δ(G)−K)b_S−K g.

Writing x=g/(g+b_S), combine these as
  e_G(S,V\S)/|S| ≥ max(A x, (δ(G)−K)−δ(G)x).
For δ(G)>K, the minimum over x∈[0,1] occurs at x=(δ(G)−K)/(A+δ(G)), with value A(δ(G)−K)/(A+δ(G)); if δ(G)≤K the right side of (2) is nonpositive so trivial. This proves (2) simultaneously for all S and completes the expansion transfer. No inference that high minimum degree alone forces expansion has been made: good-demand flow and bad-incidence cap supply the two genuinely distinct cut terms.

## 8. Consequences and scope

For p fixed >1/2, the companion full-star second-moment observation gives X_n>0 w.h.p. and δ(G)=n, deterministic on that event because graph full dimensional and a full star supplies degree n. Formula (2) gives h(G)≥A(n−K)/(A+n)=(1−o(1))n. Singleton cut at degree n gives h(G)≤n. This proves h(G)/n→1, answering the fixed-p constant gap in source Christoph et al. §9. Their known Ω(n) lower throughout bounded-away-1 densities is consistent and not needed for this strengthened bound.

For fixed p<1/2, the companion sharp minimum-degree theorem gives δ(G)≥exp((1−ε)A_n) w.h.p. and δ(G)≤exp((1+ε)A_n) w.h.p. Formula (2) is at least a fixed constant times min(A,δ(G)) once δ≫K, since A δ/(A+δ)≥min(A,δ)/2 and δ−K~δ. Choosing smaller ε to absorb o(1) gives log h(G)/A_n≥1−arbitrary tolerance w.h.p. Upper singleton h(G)≤δ(G) gives matching sharp leading exponent. Same implication holds on X_n=0 for p_n→1/2, using the companion simultaneous no-star minimum-degree bound. On X_n>0, exact δ(G)=n and A≫n gives h(G)/n→1 as above. All events used have unconditional probability 1−o(1), so their implications apply on either star branch; conditional statements for branches of asymptotically positive probability follow by division. Critical Poisson count and resulting mixture now follow directly from companion theorem. In particular this establishes the full missing near-half expansion scale, rather than merely degree, and improves the linear-regime fixed-density asymptotics; the fixed p<1/2 scale is a prior corollary. Does not establish exact ratio h/δ in superpolynomial branch; log-scale ratio is one, not necessarily multiplicative ratio.

## 9. Prior gates

Guo–Tomon arXiv:2604.09520v1 §1 Theorem1.1 and following remarks (PDF p2), explicitly exclude p around 1/2 from sharp-order theorem, state Ω(n) there, and identify almost-full ordinary neighborhoods as the only obstruction. Their paper's Lemma3.3 (PDF p10) supplies the strong local pure-path count for unrestricted p with its two quantitative conditions. Their Definition1, Lemmas2.7–2.9 and proof of Thm3.9 provide prior rerouting ideas and counting, fully credited. Our new steps are (a) sharp exposed-edge degree law at any non-full-star center, (b) bounded local multiplicity of rare α-full centers for arbitrary compact densities, (c) adapting flow to only good endpoint demands and an all-cut interpolation to capture linear constant 1 and the critical Poisson/superpolynomial branches. The adapted flow is given explicitly to avoid unsupported transfer of source theorem outside its p-range, and we use a conditional joint selection bound, not independence of selected shifts.

Christoph–Diskin–Lichev–Sudakov arXiv:2604.20589v1 §9 (PDF pp16–17) explicitly asks to understand difference between cd lower and d upper for p>1/2. Our result gives limiting coefficient 1 for each fixed p>1/2. Their Thm2 and subsequent remark establish superpoly expansion for constant p<1/2. Guo–Tomon Theorem 3.9(b) implies the exact leading 1 with these logarithm conventions; our rederivation is not a novelty claim. Their general relation expansion=min degree at rapidly vanishing p and unrestricted Mihail–Vazirani conjecture remain open; no such resolution claimed.

Indexed prior searches for exact critical-window, h=(1+o(1))n for fixed p>1/2, Poisson radius-one full-neighborhood transition, and WRS-domain variants returned the two primary 2026 expansion papers, prior Leroux–Rademacher, Ferber et al., and exponentially sparse clique/density work; no exact matching result located. Internal GitHub search Guo Tomon and 2604.09520 no file match, broad binary polytope hits exponential sparse Kaibel face/graphon windows distinct. Direct WRS archive screening and independent cold audits completed; no exact critical-window or high-density coefficient result found. Novelty remains provisional; no formalization or external acceptance.

## Publication scope correction after independent audits

For fixed p∈(0,1/2), the sharp superpolynomial scale n^{log₂log n+O_p(1)} follows from Guo–Tomon Theorem 3.9(b) upon choosing suitably odd d=log₂log n−O_p(1), their antipodal upper obstruction, and elementary summation; this is a direct prior corollary, not a new discovery. The distinct contributions are the extension of all-cut expansion to densities at and approaching one-half, including the exact Poisson full-neighborhood dichotomy and polynomial-factor large-expansion branch conditional on no full neighborhood, and h(G)/n→1 for every fixed p>1/2, answering the explicit constant gap in Christoph et al. §9. No rapidly vanishing p or unrestricted Mihail–Vazirani claim.
