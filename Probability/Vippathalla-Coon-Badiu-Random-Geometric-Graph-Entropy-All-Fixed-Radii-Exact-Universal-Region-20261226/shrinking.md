# Shannon entropy at shrinking connection radii for all normed cubes and tori: dense, thermodynamic and ultrasparse regimes

**Additional priority correction:** [He WRS-P004712-v1](https://worldresearchstate.com/research/papers/WRS-P004712/v/1/) Theorem 1 already proves all labelled Euclidean shrinking-radius regimes on cube and torus and finite-intensity structural entropy. General fixed norms beyond Euclidean/previous ℓ∞ torus and dense structural decomposition remain scoped candidate contributions. No first answer to Euclidean varying-radius question. [Exact comparison](Priority-Editorial-20261228.md).

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `6b83d93e7a31d68f63737eb9c5f2f68e9a8fb6bdcd23261945840ee81b2bf42c`. No external peer review or settled priority.
Independently internally audited prior-aware extension, 26 December 2026. The primary Euclidean graph entropy paper of P. K. Vippathalla, J. P. Coon and M.-A. Badiu, arXiv2601.10778v1 Conclusion §V PDF p7, https://arxiv.org/pdf/2601.10778, explicitly leaves scaling for connection range depending on the vertex count as open. **Material intervening prior:** Mingao Yuan, *Asymptotic Shannon and Rényi entropies of hard random geometric graphs*, arXiv2612.29593v1 (17 Dec 2026), https://arxiv.org/pdf/2612.29593, Theorems2–4, directly proves the same three labelled Shannon entropy regime formulas for the ℓ∞ metric on the unit torus, including the thermodynamic reciprocal Palm cluster size constant and the full sparse formula. We credit Yuan as prior, not claim first discovery of three regimes. Our distinct result proves the exact full shrinking-radius Shannon asymptotics for arbitrary fixed norm in every dimension, on both cube and torus, thereby including the Euclidean model actually asked in the earlier primary paper; structural entropy consequences also follow. No claim for Rényi, near-diameter varying radii, or a practical optimal coding algorithm. Fixed-r Euclidean theorem separate. Probability lane independently derived the same Euclidean formulas; the all-norm extension uses an elementary interval-slice covariogram estimate. Priority beyond the stated prior remains provisional.

## 1. Model and claims
Fix d≥1 and any centrally symmetric convex body K⊂R^d with nonempty interior and center0, norm ||·||_K given by gauge. Domain D is [0,1]^d with this ordinary norm or R^d/Z^d with quotient norm distance min_{z∈Z^d}||x−y+z||_K. Uniform iid X_1,…,X_m, labelled graph G_m has edge iff distance≤r_m, where r_m>0 and r_m→0. S_m its unlabelled isomorphism class. All logarithms in the entropy's base. Write v=vol_d(K), λ_m=m r_m^d, p_m=P(12 edge), μ_m=binom(m,2)p_m. Then p_m∼v r_m^d on both domains (exact for torus sufficiently small r). The three regimes are:

(a) Dense shrinking λ_m→∞:
 H(G_m)=d m log(m r_m^{d−1})+o(m log m)
        =m log m+(d−1)m log λ_m+o(m log m).
The leading displayed sum ≥m log m, so this is also relative asymptotic. Conditional labelling entropy H(G_m|S_m)=m log m+o(m log m), and H(S_m)=(d−1)m log λ_m+o(m log m). The latter is only additive accuracy at m log m scale, not a relative structural asymptotic if λ_m grows subpolynomially.

(b) Thermodynamic λ_m→λ∈(0,∞): let C_0 be origin component in random geometric graph on homogeneous Poisson cloud of intensity λ on R^d plus the origin, edges if displacement belongs to K. Put κ_K(λ)=E[1/|C_0|], with 1/∞=0. Then
 H(G_m)∼(1−κ_K(λ)) m log m,
 H(G_m|S_m)∼(1−κ_K(λ)) m log m,
 H(S_m)=O(m).
Constant positive since origin has positive probability of at least one neighbor, and κ>0 since isolated probability positive. Same local constant for cube and torus.

(c) Sparse λ_m→0:
 H(G_m)∼ μ_m log(1/p_m)∼(v/2)m² r_m^d log(1/(v r_m^d)),
 including μ_m→0, bounded, or diverging, with no extra rate restriction. The first relative equivalence remains valid even when entropy tends zero, since p_m>0 always and the estimates below control small expected counts explicitly.
These answer the shrinking-radius part, not arbitrary radii approaching the diameter or wrapping transitions; for nonconvergent λ_m one can apply subsequence-wise the regimes, not a universal finite-m formula claimed here.

## 2. Geometric ingredients for shrinking radii
Choose Euclidean radii 0<a≤b<∞ with a B_2⊂K⊂b B_2. Norm distance is Lipschitz in Euclidean coordinates with constant a^-1. On torus for r small, multiplication by r gives injective local lift of K (and any fixed multiple of it), since diameter shrinks to zero; hence ball volume v r^d. Cube balls truncated by boundary possibly, but for points with Euclidean distance to cube boundary≥b r ball is full. Boundary layer volume O(r), ball mass≤v r^d always. This proves p_m∼v r_m^d.

**Uniform local distinguishing-volume lemma.** Let h∈R^d. For rK and its translate h+rK,
 vol(rK△(h+rK))≥c_K r^{d−1} min(|h|,r).
Indeed for h≠0 direction e=h/|h|, slice in e direction. Each convex slice at u∈e^⊥ is an interval of length L(u) (empty allowed), and its symmetric difference with its own length-|h| translate has length2 min(|h|,L(u)). Hence integrate 2 min. For |u|≤a r/2 the contained Euclidean ball of radius ar implies L(u)≥√3 a r. Projected disk volume c_d (ar)^{d−1}; so bound follows with fixed constants. In d=1 the projection is singleton with zero-dimensional counting volume1; same interval argument. Symmetry not needed for slice inequality, but K symmetric used as norm ball. In particular if |h|≤2br, the bound is c'_K r^{d−1}|h| after lowering constant depending b.

For cube x at Euclidean distance≥3br from boundary, if ||x−y||_K≤2r then |h|≤2br and both balls untruncated, so full symmetric difference bound applies. For torus if quotient distance≤2r choose h with ||h||_K≤2r; for sufficiently small r union of balls admits single injective local lift around x because their points are within Euclidean 3br of x. Thus same bound. On a ball profile agreement event with nonempty adjacency to a common landmark, x,y necessarily distance≤2r by triangle inequality. No estimate needed at distant disjoint profile or near cube boundary.

## 3. Dense shrinking upper: fine quantization and ambiguous edges
Put r=r_m and grid mesh s=(m r^{d−1})^-1. As λ_m→∞, s/r=1/λ_m→0, s→0. Partition unit cube into regular Cartesian cells of actual side 1/ceil(1/s)∈[s/2,s] (same fundamental cube for torus). Encode each labelled vertex's cell. This costs entropy at most m d log ceil(1/s)=d m log(m r^{d−1})+O(m). Given the cell indices, declare pair ambiguous only if their possible norm distances within the two cells straddle r (ties may be included); otherwise its adjacency is determined. Each vertex position in cell is within √d s of actual vertex, so by triangle inequality the distance varies by at most C_K s, both quotient and ordinary metric. Thus if a pair is ambiguous its actual distance lies in [r−C_K s,r+C_K s]. For small s/r the volume of that shell around any x is at most
 v[(r+C_K s)^d−(r−C_K s)^d]≤C'_K r^{d−1}s.
For cube intersection only reduces volume, torus shell has full lift at small radius. Expected number of ambiguous pairs ≤C m² r^{d−1}s=Cm. Given cell vector, graph determined by at most one bit per ambiguous pair, so residual conditional entropy ≤expected number times log2 in desired base. Chain rule establishes upper with O(m) remainder. This method generalizes Yuan's ℓ∞ fine grid upper; prior credited.

## 4. Dense shrinking lower: profile collision with nonempty condition
For k landmarks X_1,…,X_k at the same radius r=r_m, query x and profile C_k(x), let p_k(x)=μ_D{y:C_k(y)=C_k(x)}. Conditional entropy of independent uniform query profile equals ∫ E[−log p_k(x)]dx, as in Vippathalla et al and fixed-r companion. Let E_x be event profile has at least one 1, with q_x=P(E_x). For cube x at distance≥3br, or every torus x, q_x=1−(1−v r^d)^k. If profile nonempty matching y must within quotient/ordinary norm 2r. Formula Fubini gives
 E[p_k(x)1_{E_x}]≤∫_{dist_K(x,y)≤2r} (1−δ_r(x,y))^k dy,
 δ_r(x,y)=μ_D(B_r(x)△B_r(y)).
By the slice lemma this is at most ∫_{R^d} exp(−c_K k r^{d−1}|h|) dh = C_K(k r^{d−1})^-d, using small lift in torus. For k≥1 and q_x>0, Jensen conditional on E_x implies
 E[−log p_k(x)]≥q_x E[−log p_k(x)|E_x]
 ≥q_x[d log(k r^{d−1})+log q_x−log C_K].
This nonempty conditioning is essential when λ_m tends to infinity very slowly: far-away vertices matching an all-zero profile would otherwise dominate expected collision volume. The other profiles contribute nonnegative entropy.

Fix ε∈(0,1), and consider all k between εm and m−1. Uniformly q_x→1 on interior good x, since k v r^d≥ε v λ_m→∞. Good cube volume1−O(r)→1. Also d log(k r^{d−1})=d log(m r^{d−1})+O_ε(1) and the latter of order log m (between log m and d log m for large m). Hence conditional query profile entropy is at least d log(m r^{d−1})−o(log m) uniformly over k≥ε m. By chain rule H(G_m)≥Σ_{k=1}^{m−1} H(C_k(X_{k+1})|X_1,…,X_k), since previous graph determined by prior positions. Sum this over k≥εm. The remaining k give nonnegative contribution; send ε↓0 to obtain leading coefficient matching upper, with additive o(m log m). No uniform rate in λ beyond tending infinity required.

## 5. Dense label and structure entropy (specified scale)
For exchangeable labelled graph, given S_m its automorphic labellings equiprobable, so H(G|S)=log(m!)−E log|Aut(G)|. We show E log|Aut|=o(m log m) throughout λ→∞. Set L=min(√λ_m,log m), k=⌊m/L⌋. Then L→∞, k/m→0 and k r^d∼λ_m/L→∞. Stabilizer fixing first k landmarks maps every other vertex within its adjacency-profile class among nonlandmarks. As in fixed-r proof,
 log|Aut|≤k log m+Σ_{i>k} log N_i
with N_i size of profile class of i among nonlandmarks. Given X_i=x, E_x nonempty as above, conditional on landmarks all remaining nonlandmarks independent uniform, hence
 E[N_i | X_i=x,E_x]≤1+(m−k−1) E[p_k(x)1_{E_x}]/q_x
 ≤1+C_K m/(q_x (k r^{d−1})^d).
For good x, q_x→1 uniformly. Since m/(k r^{d−1})^d≤C L^d/λ_m^{d−1}≤C(log m)^d for λ_m≥1, Jensen yields E log N_i on E_x =O(log log m). On E_x^c bound by log m with probability o(1). Cube boundary layer O(r) has same trivial bound. Therefore integrated E log N_i=o(log m), while k log m=o(m log m). This proves label coefficient1 and the additive structural statement. It does not assert H(S)∼(d−1)m log λ when this scale is smaller than error; d=1 earlier Badiu–Coon has finer structural results.

## 6. Thermodynamic unlabeled entropy and component constant
If λ_m→λ∈(0,∞), use mesh side 1/ceil(1/r) comparable to r. Number of cells q=O(r^-d)=O(m). Encode counts of vertices per cell; vector of nonnegative counts totaling m has at most binom(m+q−1,q−1) possibilities, log cardinality O(m). Construct arbitrary ordering of vertices within each cell, e.g. increasing original labels; encoding this ordering does not cost bits for unlabelled graph because output vertex slots in each cell are newly named, and graph on slots determines only intended structure. Any adjacent vertices must occupy cells at Euclidean distance ≤br, hence only finitely many neighboring cell offsets possible, with quotient offsets at boundary for torus. Given counts, encode one adjacency bit for every within-cell or possible neighbor-cell pair of output slots. For any candidate pair actual positions within Euclidean C_K r (quotient lift for torus). Expected number such pairs O(m² r^d)=O(m), since uniform point probability of neighborhood of that scale O(r^d). This variable code gives conditional entropy upper O(m), without needing encode original within-cell permutation. Thus H(S_m)=O(m).

Let C_m=# connected components of G_m. For random fixed label1, exchangeability and identity sum_{vertices}1/size(its component)=C_m show E C_m/m=E[1/|C(1)|]. The point process of remaining vertices after rescaling displacement from X_1 by r_m in any fixed Euclidean window converges to homogeneous intensity-λ Poisson process: on torus local lift exact, cube root good away from boundary with probability→1, and iid uniform binomial process on scaled bounded window has intensity m r^d→λ and converges. For any fixed integer J, testing component size≤J and its graph type is determined by a bounded Euclidean neighborhood of radius (J+1)b of root in these scaled coordinates. If component larger than J, it has at least J+1 vertices connected to root by paths of at most J edges (choose initial BFS vertices); if size≤J all possible neighbors of these lie within this window. There are finitely many Poisson points almost surely; graph decisions continuous away from norm-distance=1 (sphere boundary volume zero for convex K), and window boundary null, so probabilities of each finite component type and size converge to corresponding Palm probabilities. Truncate reciprocal at size≤J; error≤1/(J+1) uniformly including infinite component. Sending J→∞ proves E C_m/m→κ_K(λ). For every finite connected unlabelled graph type T, let N_T number of components of that type and j_T its number of vertices. By same argument E N_T/m→c_T=P_Palm(C_0 of type T)/j_T, and Σ_T c_T=κ_K(λ).

Automorphism upper: automorphisms permute distinct components only among isomorphic types, total component permutation factor at most C_m!. A connected graph F of s vertices has |Aut(F)|≤s∏_{v∈F}deg(v)!, because choose image of a root (≤s), then encode image permutation of ordered neighbors for each vertex relative to fixed orders; propagating along edges determines every vertex image on connected graph. Thus
 log|Aut(G_m)|≤log(C_m!)+Σ_components log |C|+Σ_vertices log(deg(v)!)
 ≤ C_m log m+m+Σ_v deg(v)^2  (up to log base factors).
Degrees conditional on positions are Binomial(m−1,p_x≤v r^d), so uniform second moment bounded thermodynamic. Hence E log|Aut|≤(E C_m)log m+O(m).

Lower: all isomorphic copies of a fixed connected component type may permute (choose once explicit isomorphisms), and independently across types. Hence |Aut|≥∏_T N_T!. For any finite collection of types with c_T>0, Stirling lower and Jensen for convex x log x show E log(N_T!)≥E N_T log E N_T−O(E N_T), giving liminf normalized by m log m at least c_T. Sum finite collection then increase to all types to get liminf≥κ. Thus E log|Aut|=κ m log m+o(m log m). Label entropy formula proves (b), then add H(S)=O(m). This supplies structural proof valid regardless of percolation, not assuming components small or giant absence. Yuan's ℓ∞ same reciprocal-cluster formula explicitly credited.

## 7. Sparse entropy including vanishing expected edge count
Let λ_m→0, μ_m=binom(m,2)p_m and p_m∼v r^d. Edge Bernoulli subadditivity upper H(G_m)≤binom(m,2) h(p_m)=μ_m[log(1/p_m)+O(1)]. We give exact matching lower, even p_m superpolynomially tiny. Let J count isolated-edge components (K2). By conditioning on an edge and its endpoint positions, the probability some other vertex lies in union of their radius-r balls is ≤2(m−2)v r^d=o(1), uniformly. Thus E J∼μ_m (indeed ≥μ_m(1−2vλ_m)). Two distinct isolated edges are necessarily disjoint vertex pairs; for these, the events that these two pairs are edges are independent. Consequently E[J(J−1)]≤μ_m², so E J²≤E J+μ_m². These estimates valid in both domains and all small μ.

The random labelled matching M consisting solely of isolated edge components is a deterministic function of G_m. Conditional on J=j, matching uniform by exchangeability, among
 A_m(j)=m! / [(m−2j)! 2^j j!],    0≤j≤floor(m/2).
Hence H(G_m)≥H(M)=H(J)+E log A_m(J).
For j≥1, sum first 2j descending log m, log(m−1),… ≥2j times average of all m logs (initial descending average≥full average), and log m!≥m log m−O(m). Also log j!≤j log j. Thus
 log A_m(j)≥2j log m−j log j−O(j)
(all j, define j log j=0 at0). Under J-size-biased distribution (weights j P(J=j)/EJ), Jensen log gives
 E[J log J]≤EJ log(EJ²/EJ)≤EJ log(1+μ_m²/EJ).
Therefore
 E log A_m(J)≥EJ[2log m−log(1+μ_m²/EJ)−O(1)].
If μ_m bounded below away from0, this is (1−o(1))μ_m log(1/p_m), because p_m=μ_m/binom(m,2), EJ∼μ_m, log(1+μ_m²/EJ)=log μ_m+O(1) for μ_m≥c>0, and log(1/p_m)→∞ at least of order log m. This includes μ_m→∞ or bounded positive.

If μ_m→0, then P(J≥1)≥EJ−E[J(J−1)]/2 (integer inequality j−1≤j(j−1)/2), and ≤EJ. Hence P(J≥1)∼μ_m. The binary indicator entropy gives H(J)≥h(P(J≥1))∼μ_m log(1/μ_m). Matching term lower above equals at least (1−o(1)) μ_m·2log m because log(1+μ_m²/EJ)=O(μ_m); combine both by nonnegativity and relative little-o estimates to get lower (1−o(1)) μ_m[2log m+log(1/μ_m)]∼μ_m log(1/p_m). This handles even arbitrarily tiny μ and entropy tending zero. Every sequence admits subsequences µ→0 or bounded away from0; both uniform asymptotic cases give conclusion (c) along the whole regime. No rare-event log discarded. This independent matching proof extends Yuan's ℓ∞ torus sparse result to any fixed norm/cube and demonstrates the needed count entropy when expected edge count vanishes. No relative structural sparse formula beyond stated labelled result.

## 8. Source and prior status
Vippathalla–Coon–Badiu arXiv2601.10778 conclusion asks variable radius in Euclidean cube/torus; the present proof covers all shrinking-radius scalings in either geometry and any fixed norm. Yuan Dec17 2026 arXiv2612.29593 directly proves labelled Shannon Thm2–4 on ℓ∞ torus, formula d m log(m r^{d−1}) in dense regime (abstract search snippet may garble exponent, primary actual theorem checked), same thermodynamic component constant and sparse asymptotic. His work also treats Rényi, not claimed here. In dimension1 norms differ by scaling and Yuan's thermodynamic proof explicitly carries to interval; this special case not novelty. Prior Badiu–Coon arXiv2107.13495 / IEEE Trans IT 2023 establishes finer 1D structural entropy in several radius regimes, credited. All-norm geometric lemma and unified cube/torus extension and structural-scale conclusions are the distinct scope, no claim first detection of regime laws. No arbitrary near-diameter sequences or finer small structural scales claimed; no external release, independent audits required.


**Additional priority correction:** [He WRS-P004712-v1](https://worldresearchstate.com/research/papers/WRS-P004712/v/1/) Theorem 1 already proves all labelled Euclidean shrinking-radius regimes on cube and torus and finite-intensity structural entropy. General fixed norms beyond Euclidean/previous ℓ∞ torus and dense structural decomposition remain scoped candidate contributions. No first answer to Euclidean varying-radius question. [Exact comparison](Priority-Editorial-20261228.md).

