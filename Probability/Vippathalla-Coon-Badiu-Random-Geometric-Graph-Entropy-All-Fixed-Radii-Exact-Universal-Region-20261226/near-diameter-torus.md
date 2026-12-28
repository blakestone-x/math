# Near-diameter Euclidean quotient-torus graph entropy: antipodal two-colour Palm law

**Additional priority correction:** [He WRS-P004712-v1](https://worldresearchstate.com/research/papers/WRS-P004712/v/1/) Theorem 2(2), Appendix D already proves all labelled near-diameter torus regimes and the antipodal two-sheet local model/reciprocal component expectation and finite structural bounds. Only the dense structural split and explicit d=1 Palm evaluation remain scoped candidate refinements. [Exact comparison](Priority-Editorial-20261228.md).

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `2bde66000b55e8bb4953846a4702a843e420be58188da0b9a03df0be8dff35fe`. No external peer review or settled priority.

Independently internally audited companion, 26 December 2026, to Euclidean cube near-diameter three-regime theorem SHA dc16234128d5d045ac4fb1ddd1aa0cc5699eb059234821394a165cdf46194727 and all-norm shrinking-radius result SHA6b83d93e… . Same Vippathalla–Coon–Badiu arXiv2601.10778v1 §V printed p7 variable-radius open direction, now for the other endpoint on their Euclidean quotient torus. Yuan arXiv2612.29593v1 Dec17 2026 Thm2–4 gives Shannon regimes for shrinking ordinary ℓ∞ torus radius, and is credited as material prior; that graph's local Palm law is one-color, not the antipodal complement near Euclidean diameter here. Direct prior searches on RGG Shannon entropy, torus antipodes/near-diameter complement, and both exact sources found no exact near-diameter Euclidean torus formula. Priority provisional. No new separate named-conjecture count, no accepted external review.

## Theorem

Fix d≥1 and let m→∞, \(X_1,\ldots,X_m\) uniform iid on \(\mathbb R^d/\mathbb Z^d\), with quotient Euclidean distance. The labelled hard geometric graph G_m connects i,j if distance≤r_m. The torus diameter is D=√d/2, and take \(r_m=D-\delta_m,\delta_m>0,\delta_m\to0\). Put \(\delta=\delta_m,\ M=m\delta^d,\ c=\sqrt d,\ v=2^d c^d/d!\) (volume of ℓ1 ball of radius c). Let p_m=P(12 missing edge), μ_m=binom(m,2)p_m. Then p_m∼vδ^d, and the labelled entropy has three regimes:

(a) M→∞:
\[
 H(G_m)=d m\log(m\delta^{d-1})+o(m\log m)
       =m\log m+(d-1)m\log M+o(m\log m).
\]
Moreover H(G_m|S_m)=m log m+o(m log m), H(S_m)=(d−1)m log M+o(m log m), for unlabeled structure S_m (additive m log m scale, not a relative finer asymptotic).

(b) M→λ∈(0,∞): let independent red and blue Poisson clouds on R^d each have intensity λ, add red root at0. Connect only red-blue pairs when ℓ1 displacement≤c (no same-colour edge). Let C_0 be root component, and \(\kappa^{\rm anti}_d(\lambda)=E[1/|C_0|]\) with 1/∞=0. Then
\[
 H(G_m)\sim (1-\kappa^{\rm anti}_d(\lambda))m\log m,\qquad
 H(G_m|S_m)\sim (1-\kappa^{\rm anti}_d(\lambda))m\log m,\quad
 H(S_m)=O(m).
\]
In dimension d=1 this antipodal Palm constant is explicitly
\[
 \kappa^{\rm anti}_1(\lambda)=e^{-2\lambda}(1+\lambda).
 \tag{1}
\]
Not the one-colour small-radius interval/circle coefficient e^{-λ}; near-diameter complementary connectivity has a different limiting local process.

(c) M→0: \(H(G_m)\sim\mu_m\log(1/p_m)\sim (v/2)m^2\delta^d\log(1/(v\delta^d))\), inclusive μ→0, finite positive, or diverging. All logs in common base, no Rényi or graph-only practical encoder claim.

## 1. Exact shape of antipodal missing-edge neighborhoods

Work with complement B_m=G_m^c, same entropy and structural automorphism groups. Antipode a=(1/2,…,1/2) on torus. For a pair x,y write h=y−x−a using unique representative in [−1/2,1/2)^d (boundary ambiguity measure zero). Then coordinate circular distances between x and y equal 1/2−|h_j|, so
\[
 D²-{\rm dist}(x,y)^2=\sum_j (|h_j|-h_j²).
\]
The missing-edge condition dist>D−δ is exactly
\[
 \sum_j(|h_j|-h_j²)<c\delta-\delta².
\]
As |h_j|≤1/2, left side≥(1/2)Σ|h_j|, so every missing edge has |h|=O(δ) near antipode. Write \(h=\delta u\) and
\[
 K_\delta=\{u:\ |u_j|\le1/(2\delta),\ 
       q_\delta(u):=\sum_j|u_j|-\delta|u|²<c-\delta\}.
\]
All Kδ lie in a fixed box and fixed Euclidean radius B; they contain fixed small ℓ1 ball for small δ. By dominated convergence and simplex boundaries null, Kδ volumes vδ→v, and \(K_0=\{\sum|u_j|<c\}\). The neighborhood of x in B_m is x+a+δKδ modulo Z^d. For small δ local lift injective. Thus p_m=δ^d vδ exactly. Notice Kδ need not be convex; do not invoke convex slice intervals for it.

Uniform translate separation lemma for any bounded measurable set A contained in ball radius B and volume≥b0>0: for h≠0,
\[
 |A\triangle(A+h)|\ge c_{B,b_0}\min(|h|,1).
 \tag{2}
\]
Proof choose integer k=⌊2B/|h|⌋+1, so distance k|h|>2B and A and A+kh disjoint up to null, difference volume2|A|. Triangle inequality between successive translates gives 2|A|≤k |A△(A+h)|. Divide by k to prove (2), including h large k=1. Apply to A=Kδ uniformly. For torus two missing neighborhoods whose centers at antipodes x+a,y+a are within O(δ), choose single common local lift; their symmetric difference is ≥c δ^(d−1) |x−y|_torus when dist≤2Bδ, lowering constant using (2). This is sufficient whenever the two vertices have a common nonempty adjacency profile.

## 2. Dense entropy and labeling

Set s=1/(mδ^{d−1}), M→∞ so s/δ→0. Quantize each original labeled point into regular Cartesian cells on fundamental cube with side 1/ceil(1/s), entropy ≤d m log(mδ^{d−1})+O(m). Given cells only ambiguous complementary adjacencies cost one bit per pair. Euclidean quotient distance varies by at most Cs across two cells, so actual ambiguous distance lies within Cs of D−δ. Its antipodal displacement h is then O(δ), by same squared-distance deficit bound (since s≪δ). On writing h=δu, scaled qδ(u) lies within O(s/δ) of c−δ. On each orthant of bounded u-box, after fix all but last coordinate absolute values, derivative of qδ in |u_d| is 1−2δ|u_d|≥1/2, so slice volume of this band O(s/δ); total physical shell volume O(δ^{d−1}s). Since uniform translation invariant torus, expected ambiguous pair count ≤C m² δ^{d−1}s=O(m). Thus exact dense upper.

Lower use queried vertex x and k prior independent uniform landmarks. Let C_k(x) its complementary adjacency vector, P_k(x)=uniform measure of y giving same vector for realized landmarks. E_x event profile nonempty has probability q=1−(1−p_m)^k. If profile matches x and nonempty, some common neighbor lies in both antipodal neighborhoods, hence dist(x,y)≤2Bδ. For any near y profile-match probability across k landmarks is \((1-\Delta(x,y))^k\), where Δ is symmetric difference volume. Fubini dropping nonempty inside near integral gives
\[
 \mathbb E[P_k(x)1_{E_x}]
 \le \int_{{\rm dist}(x,y)\le2B\delta} e^{-c' k\delta^{d-1}{\rm dist}(x,y)}dy
 \le C(k\delta^{d-1})^{-d}.
\]
By conditional Jensen expected query self-information −logP_k(x)≥q[d log(kδ^{d−1})+log q−log C]. Uniformly k≥ζm with fixed ζ>0, q→1. Chain rule graph entropy ≥sum of expected profile entropies conditioned on prior positions, ignore k<ζm then send ζ↓0. This yields labelled lower exactly as in small-radius parent, using antipodal complement geometry rather than ordinary near neighbors.

For structural labeling term, take L=min(√M,log m), k=floor(m/L). Stabilizer fixing k landmarks permutes remaining vertices only within identical profile classes. If N_i denotes size of such class containing nonlandmark i then log|Aut|≤k logm+Σ_{i>k} logN_i. Conditional root x and E_x, expected N_i≤1+C m/[q(kδ^{d−1})^d]≤1+C L^d/M^(d−1)≤1+C(logm)^d, using independence other vertices. Here q→1 since kδ^d~M/L→∞. Jensen O(loglog m) and all-zero profiles trivial ≤logm with probability o1. Thus E logAut=o(m logm), labeling conditional entropy log m!−E logAut=m logm+o(m logm), as claimed.

## 3. Finite intensity: bipartite local process, not a one-cloud RGG

Suppose M→λ∈(0,∞). Center at root X_1=x. Each complement edge leads from one of two neighborhoods (near x or x+a) to the other, within O(δ) after translation by a. Following a complement path of length j≤J shows its even vertices are within jBδ of x, odd within jBδ of x+a, because 2a=0 modulo lattice. For any fixed J these two rescaled windows with Euclidean radius (J+1)B are disjoint on torus for small δ. Conditional on root x, remaining vertices independent uniform. Counts in the two windows jointly converge to independent Poisson limits with respective intensities λ in rescaled coordinates (multinomial rare-cell law, or multivariate pgf, and conditional locations uniform). Add deterministic root in first cloud. Same-cloud points have Euclidean quotient distance O(δ), far below r, so no B_m edge. Cross-cloud points have displacement near antipode, and their B_m edge exactly iff their rescaled relative displacement belongs to Kδ. Since Kδ→K0 off its boundary and Poisson finite window point tuples a.s. avoid norm-boundary equality, the bounded window typed graph converges in law to the bipartite Poisson graph described. Thus finite component event and type of root (ignoring colors if desired), for size≤J, is determined within these windows: if larger, a BFS provides J+1 connected vertices within graph distance J; if size≤J any additional possible neighbor lies within one extra hop, both windows sufficient. This justifies local convergence even though whole finite complement may have long odd cycles wrapping around torus; no global bipartiteness asserted.

Let K_m number of components. By exchangeability,
\[
 E K_m/m=E(1/|C(1)|)\longrightarrow\kappa^{\rm anti}_d(\lambda),
\]
using finite size truncation reciprocal error≤1/(J+1), then J→∞. Similarly for each finite connected unlabeled type T, E N_T/m→c_T=P_Palm(C_0 type T)/|T|, and Σ_T c_T=κ. Constant 1−κ>0 by positive probability of having any opposite-type neighbor, and κ>0 by isolation probability e^-λv.

Unlabelled graph H(S_m)=O(m): encode cell counts in mesh comparable δ, q_cells=O(δ^-d)=O(m), stars-bars log O(m). Within each cell use arbitrary slots, no original labels for structural reconstruction. A candidate missing-edge pair must occupy cells in a bounded set of offsets around the antipodal cell, not same-neighborhood offsets. This is still uniformly O(1) offsets including wraps. Expected candidates O(m² δ^d)=O(m) by translation-invariant neighborhood measure; conditional on counts encode one bit per candidate. Thus structural entropy bound.

Automorphism factors as in prior small-radius theorem, independently recalled. A connected graph F on s vertices has |Aut(F)|≤s∏_v deg(v)! by root image plus local neighbor permutations propagating on paths. Permuting components contributes ≤K_m! and log per-component root factors≤m up to base constant. Degrees conditional root are Bin(m−1,p_m), second moments uniformly bounded here. Hence E log|Aut(B_m)|≤E K_m logm+O(m). Conversely for each finite collection component types T, |Aut(B_m)|≥∏ N_T!, and Stirling plus Jensen convex x logx yields normalized liminf≥Σ c_T for collection; monotone increase gives κ. Therefore E log|Aut|=κ m logm+o(m logm). Label entropy logm!−E logAut then plus O(m) structural entropy proves (b).

### Explicit one-dimensional antipodal constant

When d=1, c=1. Superpose two independent Poisson clouds, rates λ each, into single rate2λ point process on real line with iid fair red/blue marks. Root at0 fixed red is equivalent to Palm typical point for this color-symmetric question. A connected component occupies a contiguous block in the order of all points: if a point lies between the left and right extrema of any connected component, some edge of a path from those extrema spans that point (or touches it). The edge joins opposite colours within distance1, and the intermediate point has one of those colors, hence itself connects to the opposite-colored endpoint within distance1. All components finite a.s. because infinitely many consecutive-point gaps >1 occur on both sides.

A typical point x=0 is rightmost in its component iff no edge crosses the gap to its next point y>0. Consecutive gap A=y−x is Exp(2λ), and next color independently fair. If colors differ, closest possible crossing edge is xy, so boundary iff A>1. If both colors red, nearest blue to left of x at distance L and nearest blue to right of y at distance R are independent Exp(λ), independent of A and next color by independent Poisson exterior increments; no other points in gap. Closest possible crossing bichromatic pair is either L+A (blue left to red y) or A+R (red x to blue right). Therefore boundary iff A+min(L,R)>1. min is independent Exp(2λ). Integrating both cases,
\[
 \Pr(\text{root rightmost})=\tfrac12 e^{-2\lambda}
       +\tfrac12 e^{-2\lambda}(1+2\lambda)=e^{-2\lambda}(1+\lambda).
\]
By stationary mass transport on the union process, E[1/|C_0|] equals Palm probability root rightmost: each vertex sends mass1/|C| to rightmost point of its finite component, one unit arrives exactly at that rightmost vertex; translation invariance/Campbell equates expected incoming/outgoing mass at a Palm point. Color symmetry makes same value for designated red Palm. This proves (1) and clarifies the difference from ordinary one-color interval/torus limit. No global statement that the original 1D finite torus complement has no odd cycles.

## 4. Sparse including arbitrarily small expected missing edges

Suppose M→0. Bernoulli subadditivity gives H(B_m)≤binom(m,2)h(p_m)=μ_m[log(1/p_m)+O(1)]. Let J count isolated missing edges of complement. Given any pair missing, other iid vertices in union of their antipodal missing neighborhoods have probability ≤2p_m each, so uniform isolation probability ≥1−2(m−2)p_m→1. Thus EJ∼μ_m. Disjoint pair missing-edge events independent, and two distinct isolated edges must be disjoint; E J(J−1)≤μ_m², hence E J²≤EJ+μ_m². The labelled matching made of isolated edges is a deterministic graph function. By exchangeability conditional J=j uniform matching among A_m(j)=m!/[(m−2j)!2^j j!] choices, with entropy decomposition H(J)+E log A_m(J).

For all j, log A_m(j)≥2j logm−j logj−O(j) using descending factorial average and log j!≤j logj. Size-biased Jensen E J logJ≤EJ log(EJ²/EJ)≤EJ log(1+μ_m²/EJ). If μ_m bounded below, this gives E log A≥(1−o1)μ_m log(1/p_m), since log(1+μ²/EJ)=log μ+O(1). If μ_m→0, P(J≥1)∼μ_m and P(J=1)∼μ_m by factorial bounds, hence H(J)≥(1−o1)μ_m log(1/μ_m), E log A≥(1−o1)2μ_m logm. Combine for full relative lower even supertiny δ; subsequence splitting covers oscillations between bounded below and tending0. This proves (c).

## Scope

No arbitrary quotient norm near-diameter claim, no equal-all-constant guess for max norm torus (its diametral set different), no Rényi, no graph-only encoder. Prior small-radius entropy mechanisms reused with credit, but exact antipodal geometry and distinct two-cloud thermodynamic constant (especially explicit d=1 formula) are essential; cannot simply substitute δ into ordinary graphs' constants. Together with separate Euclidean cube endpoint and prior shrinking-radius/fixed-radius work this addresses near-diameter scaling in the precise VCB Euclidean models. No historical first or external-review claim.

**Additional priority correction:** [He WRS-P004712-v1](https://worldresearchstate.com/research/papers/WRS-P004712/v/1/) Theorem 2(2), Appendix D already proves all labelled near-diameter torus regimes and the antipodal two-sheet local model/reciprocal component expectation and finite structural bounds. Only the dense structural split and explicit d=1 Palm evaluation remain scoped candidate refinements. [Exact comparison](Priority-Editorial-20261228.md).

