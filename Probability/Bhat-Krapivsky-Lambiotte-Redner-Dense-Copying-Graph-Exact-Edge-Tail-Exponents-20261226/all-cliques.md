# All fixed clique counts in the dense copying graph: exact limiting laws' two logarithmic tail exponents, every transition and parent-link probability

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `056c08a07e74a5f01100355ff6bd63e9c7167b930e8f1fb2ceb629954c841bc8`. Dey et al. 2026 clique count limiting distributions, fluctuation and overlap facts credited; exact upper/lower survival exponents are distinct candidate, no density or log prefactor.


Independently internally mathematically audited, December 26 2026; priority provisional. Bhat–Krapivsky–Lambiotte–Redner (BKLR), *Densification and Structural Transitions in Networks that Grow by Node Copying*, PRE 94 (2016) 062302, arXiv:1610.01662 https://arxiv.org/pdf/1610.01662, §VI.B equation (55) predicts the upper log-tail of the limiting normalized triangle count by matching the complete graph event. The source immediately suggests the same argument for general cliques. The edge-tail manuscript and an independently authored triangle companion are separate proofs under the same research program; this manuscript gives a unified every-fixed-clique theorem, including all critical transition points, the lower tail and arbitrary fixed positive parent-link probability r. Do not count the edge and triangle subresults again.

Important prior: Dey–Maitra–Manthripragada–Terlov (DMMT), *Uniform duplication-divergence random graphs II: Fluctuation results for Subgraph counts*, arXiv:2612.16968v1 (10 Dec 2026), https://arxiv.org/pdf/2612.16968. Their Theorem 1.1 gives edge LLN/CLT/nonGaussian martingale limit, Lemma 1.7 dominant proper contraction transfer, Lemma 1.11 full triangle fluctuation phases, Example 1.18 exact clique recurrence (24), Lemma 4.2 strict overlap noise estimate, and Remark 1.12 anticipates general Jordan resonance. We credit all these inputs and their genealogy splitting idea. We rederive the needed overlap estimate for self-containment; the new candidate contribution is the simultaneous clique-martingale stopping construction, explicit full dense clique tail classification, and all critical clique transfer constants extending the triangle instance. Prior conventional source and specialist-indexed searches for fixed-clique limiting tails have found BKLR and DMMT, not an exact equivalent theorem; recent priority remains provisional. No full density, pointwise tail prefactor, exact upper log-rate coefficient or peer-review claim.

## 1. Model and theorem

Fix p∈(1/2,1), r∈(0,1], and integer m≥2. Start from one vertex. At size t, select a uniform parent, attach the new vertex to it with independent probability r, and independently attach to each existing neighbor of that parent with probability p. Let K_k(t) be the number of unlabelled k-cliques in the resulting graph, with K_1(t)=t.

Put b_k=k p^(k−1) (so b_1=1), c_k=(k−1)r p^(k−2) for k≥2. Let B=max_{1≤k≤m} b_k and let d be the FIRST index attaining B. Because b_2>1=b_1 and b_(k+1)/b_k=p(k+1)/k strictly decreases, d≥2, b_1<...<b_d, and after d either all b_k are strictly decreasing, or b_(d+1)=b_d followed by strict decrease. Put h=1 if d<m and b_(d+1)=B, otherwise h=0.

There is a positive random variable V_d, the L² and a.s. limit of K_d(t)/t^B, with positive finite mean and unbounded support, and a positive deterministic H_m such that
 K_m(t)/(t^B (log t)^h) → H_m V_d in L².
Constants: H_d=1; if tied at d+1, H_(d+1)=c_(d+1); for each subsequent index k with b_k<B, H_k=c_k H_(k−1)/(B−b_k). When no tie the latter recursion begins at d+1. Thus the limiting shape of every fixed clique count in the dense regime is determined by the FIRST maximally growing clique, even at a critical tie.

Write V_m=H_m V_d for this limiting distribution. For constants c,C>0 depending only on p,r,m and x sufficiently large,
 exp(−C x^(1/(d−B)) log x) ≤ P(V_m≥x) ≤ exp(−c x^(1/(d−B))).
For x sufficiently small and positive,
 exp(−C x^(−1/(B−1))) ≤ P(V_m≤x) ≤ exp(−c x^(−1/(B−1))).
Here 1<B<d because p<1. Consequently the upper double-log slope is exactly 1/(d−B), and the lower double-log slope in 1/x exactly 1/(B−1). Scaling by the actual mean E K_m(t) merely divides V_m by its positive expectation, preserving both slopes.

For m=3 and r=1, if 1/2<p<2/3 then d=2,B=2p, hence upper 1/(2−2p), larger than BKLR Eq55 prediction 2/(3−2p). If 2/3<p<1 then d=3,B=3p², hence upper 1/(3−3p²), HALF the BKLR Eq55 prediction 2/(3−3p²). At p=2/3, d=2,B=4/3,h=1, upper 3/2, lower 3; source excludes this tie from its displayed formula. Any pointwise density with eventual positive double-log exponent would have the same integrated upper exponent, so these mismatches contradict the density predictions in the strictly dense two ranges without requiring that the actual limit possess a density. For general m this theorem supplies precise all-regime exponents, not merely the source's proposed complete-graph extrapolation.

## 2. Exact recurrences and increasing-prefix martingales

For k≥2, the exact conditional clique drift is
 E[ΔK_k(t)|F_t]=(b_k K_k(t)+c_k K_(k−1)(t))/t.         (1)
A new k-clique contains the newborn. If parent outside the clique, substitute parent for newborn, giving an old k-clique and one of k selected parent vertices; all k−1 copied edges succeed with probability p^(k−1). If parent in the clique, the old k−1 clique contains it, giving k−1 possible parents, parent-link success r and k−2 copies. Disjoint exhaustive cases prove (1), including edges. This recurrence is DMMT (24).

For every 1≤k≤d define Y_k(t)=Σ_{j=1}^k a_(k,j) K_j(t) with a_(k,k)=1 and for j<k
 a_(k,j)=a_(k,j+1)c_(j+1)/(b_k−b_j).
All coefficients positive, since b_j strictly increases through d. For k=1 let Y_1=t. Equation (1), and ΔK_1=1=b_1 K_1/t, imply
 E(ΔY_k|F_t)=b_k Y_k(t)/t.
Define g_b(t)=Π_(s=1)^(t−1)(1+b/s)=Γ(t+b)/(Γ(t)Γ(1+b))~t^b/Γ(1+b). Then M_k(t)=Y_k(t)/g_(b_k)(t) is a nonnegative martingale with positive finite constant expectation (M_1=1). Each Y_k increases in t. The deterministic clique bound gives constants D_k such that M_k(t)≤D_k t^(k−b_k), all t≥1.

Each new j-clique is determined by its old j−1 clique. Thus 0≤ΔK_j≤K_(j−1), j≥2, and ΔK_1=1≤K_1. For k≥2 positivity of every coefficient in Y_(k−1) yields
 0≤ΔY_k≤C_k Y_(k−1).                                (2)
The centered martingale difference is
 ΔM_k(t)=[ΔY_k−E(ΔY_k|F_t)]/g_(b_k)(t+1).
Since 0≤ΔY_k≤C Y_(k−1), both values inside difference belong to the same interval, so
 |ΔM_k|≤C M_(k−1)(t) t^(b_(k−1)−b_k),
 E[(ΔM_k)^2|F_t]≤C M_(k−1)(t) M_k(t) t^(b_(k−1)−b_k−1). (3)
Indeed conditional variance ≤E(ΔY_k²|F_t)≤C Y_(k−1) E(ΔY_k|F_t). All constants depend only on finite p,r,m. These bounds quantify the advantage of stopping the entire increasing prefix rather than bounding jumps by t^(k−1) indefinitely.

## 3. Self-contained strict overlap second-moment bound (DMMT prior)

For any fixed prefix k≥2, let B_k=max_{1≤j≤k}b_j; B_k>1. We show that for some ε_k>0,
 E|ξ_j(t+1)|²≤C t^(2B_k−1−ε_k) for 2≤j≤k,             (4)
where ξ_j=ΔK_j−E(ΔK_j|F_t). This is a special case of DMMT Lemma 4.2, equations (39)–(41), which we credit. Here is an independent proof.

Consider the finite set of nonempty graphs U representable as union of one or two cliques of sizes≤k sharing a vertex (allow singleton clique, complete overlap, or one-clique case). Include every possible such graph, up to isomorphism. For U let I_U(t) count injective labelled copies, and let a_U=Σ_(v∈V(U)) p^deg_U(v). For one clique a_U≤B_k. For two nonempty cliques with vertex sets A,B sharing a vertex, summing p^deg_U(v) over v is at most the sum of contributions of the two cliques separately minus at least one of the duplicated positive contributions at a shared vertex, because all degrees in U are at least the respective clique degrees and p∈(0,1). Therefore a_U<2B_k. The finite maximum σ_0 of these exponents and 1 satisfies σ_0<2B_k.

For a new injective copy of U, fix the labelled vertex v mapped to the newborn. If parent outside image, substitute it for v in the old graph, requiring all deg_U(v) edges copied, giving contribution p^deg_U(v) I_U(t)/t. If parent within image, merge v with that labelled vertex and delete any resulting loops/multiple edges, yielding an old graph U' with one fewer vertex. All required old edges in U' must be present (except the merged parent-newborn edge, which is a loop and removed); probability of the necessary copied edges and optional parent edge is at most one. Merging vertices of a union of two cliques still gives a union of their image cliques sharing a vertex, allowing a singleton. Thus every U' is in the same finite family. Taking expectations of the conditional drift bound gives
 E I_U(t+1) ≤ (1+a_U/t) E I_U(t)+C_U/t Σ_(U' smaller) E I_(U')(t).
Choose any fixed σ strictly between σ_0 and 2B_k. Starting from the singleton I=t, induction by vertex count shows E I_U(t)≤C t^σ: iterate the affine recurrence, using the exact product comparable to (t/s)^a_U and summing s^(σ−a_U−1); positive exponent σ−a_U gives O(t^σ). This is uniform in t.

Now ΔK_j(t)^2 counts ordered pairs of new j-cliques (including equal pair). Given parent, each new clique becomes an old j-clique containing parent under newborn→parent replacement if parent outside, or becomes an old (j−1)-clique containing parent if parent inside and newborn removed. This gives a union U of two old cliques sharing parent. For fixed j the number of possible decomposition patterns and marked-parent labelings on a labelled U is bounded by a constant independent of t; the two old clique sets, parent, and binary inside/outside cases recover the new clique pair uniquely. Conversely any required configuration occurs with probability at most 1/t given F_t, since parent index is prescribed and copy/parent-link probabilities≤1. Therefore E[(ΔK_j)^2|F_t]≤C/t Σ_U I_U(t). Taking expectations and bounding conditional variance by second moment gives (4) with ε_k=2B_k−σ>0. This proof accounts for orientations and all degeneracies by finite overcount, not an independence assertion for overlapping cliques.

For each active k≤d we have B_k=b_k. The martingale ΔM_k is a fixed linear combination of ξ_j/g_(b_k) (ξ_1=0), so (4) implies Σ_t E(ΔM_k)^2<∞. Hence M_k→M_k(∞) a.s. and in L², E M_k(∞)=M_k(1)>0. The lower active indices j<k satisfy K_j≤Y_j=g_(b_j)M_j with b_j<b_k, hence K_j/t^b_k→0 a.s. and L². Subtracting lower terms from Y_k gives
 K_k(t)/t^b_k→V_k=M_k(∞)/Γ(1+b_k) a.s. and L².            (5)
No assumed positivity of V_k yet; the lower small-tail argument below proves it.

## 4. Uniform rare-event control for every active clique

Fix arbitrary integer seed size n sufficiently large. Let H_k=A_k n^(k−b_k), 1≤k≤d, with fixed A_1=1 and A_k>2D_k for k≥2. Let τ=inf{t≥n: some M_k(t)≥H_k, 2≤k≤d}. Since M_k(n)≤D_k n^(k−b_k), τ>n. The stopped processes from n are martingales. Before crossing, M_(k−1)≤H_(k−1) (M_1=1 exactly) and M_k≤H_k, so (3), with b_(k−1)<b_k, gives deterministic jump and total predictable-variance bounds
 R_k=C n^(k−1−b_k),
 V_k^*=C n^(2k−1−2b_k).
The variance bound follows by summing t^(b_(k−1)−b_k−1) from n to infinity, which is O(n^(b_(k−1)−b_k)), and multiplying H_k H_(k−1). Exponents may be negative; bounds remain valid. Stopped jump includes crossing but its variance and range use state at t<τ. Let Y*_k(t)=M_k(t∧τ)−M_k(n). Freedman's scalar inequality (1975) Theorem 1.6, applied conditionally on F_n at finite horizons and then monotone union, gives for every fixed η>0
 P(sup_(t≥n)|Y*_k(t)|≥η n^(k−b_k) | F_n) ≤ 2 exp(−c_η n).     (6)
Indeed both variance and R_k times threshold have order n^(2k−1−2b_k), while squared threshold has order n^(2k−2b_k). Apply to both signs using absolute jump bound. If τ<∞, a k crosses H_k and its stopped increment is at least (A_k−D_k)n^(k−b_k). Finite union yields uniformly
 P(τ<∞|F_n)≤C exp(−c n).                                (7)
This estimate is independent of the initial graph state. No reliance on independent graph edges after n.

For upper-tail upper bound of M_d(∞), given large x take n=floor(δ x^(1/(d−B))) with fixed δ sufficiently small that H_d<x. If τ=∞ then M_d(t)<H_d for all t≥n and M_d(∞)≤H_d. Thus P(M_d(∞)≥x)≤P(τ<∞)≤C exp(−c n), proving upper bound in theorem after constants absorb C and normalization.

For upper-tail lower bound, condition on all first n−1 parent choices equal root vertex 1 and every parent link succeeds. The event probability is r^(n−1)/(n−1)!≥exp(−C n log n). On it root remains universal and all edges among other vertices are mutually independent Bernoulli p by independent copying coins. For any fixed j, count of j-cliques in G(n−1,p) has mean choose(n−1,j)p^choose(j,2) and variance O(n^(2j−2)) for j≥2: distinct indicators with ≤1 shared vertex use disjoint edge coins, all other ordered pairs number O(n^(2j−2)); identical pairs included. Consequently simultaneous K_j(n)≥c_j n^j for all 2≤j≤d with conditional probability≥1/2 for large n. (Only d needed for lower bound.) In this seed event M_d(n)≥c_0 n^(d−B). By (6) with η=c_0/2 and (7), with probability≥1−C exp(−cn) conditionally on F_n, τ=∞ and every M_d(t)≥(c_0/2)n^(d−B). Passing to limit proves
 P(M_d(∞)≥(c_0/2)n^(d−B))≥exp(−C' n log n).
Choose n=ceiling of (2x/c_0)^(1/(d−B)). This provides all sufficiently large x. The mechanism is the cheap hub target history and dense but not complete seed; no need to force every copying coin to succeed.

## 5. Lower-tail exponent and positivity for maximal clique

The same tree seed and genealogy split argument as for the edge extends to every active d; the parent-link probability r can be arbitrary positive. If every parent link succeeds and no copied edge occurs, the graph at every step is a tree. For a current tree on t vertices the next conditional success probability of this event is
 r/t Σ_v (1−p)^deg(v) ≥ r(1−p)^(2(t−1)/t)≥r(1−p)^2
by Jensen and average degree. Hence tree seed on n vertices has probability≥exp(−Cn). On it K_1=n,K_2=n−1, K_j=0 for j≥3 and Y_d=O(n) by fixed positive coefficients. Therefore M_d(n)≤C n^(1−B). By L² martingale convergence, E(M_d(∞)|F_n)=M_d(n), conditional Markov gives P(M_d(∞)≤2C n^(1−B)|F_n)≥1/2. Choosing n=ceil((2C/x)^(1/(B−1))) gives exponential lower bound for small x.

For the upper bound, partition each future vertex into one of n classes according to its first ancestor in the initial n vertices of the random recursive parent genealogy. The class size process is a Pólya urn with unit initial counts. Conditional on chosen class, parent index uniform within it independently of urn choices; internal edges depend only on independent internal parent labels, parent-link coins and copy coins because all old parent neighbors in that class are determined by the induced graph. Edges to other classes do not enter internal copy decisions. Construct independent streams for urn, each class's internal choices, and cross-class copy coins. Thus all induced class processes in their own size clocks start from one vertex and are independent copies of the original process, independent of class size vector. This is exactly the genealogy mechanism credited to DMMT; using many classes provides the tail bound.

The urn's limiting class proportions W_i have Dirichlet(1,...,1) distribution, W_i>0 a.s. This follows directly by integrating the iid label law with random uniform simplex probabilities: any sequence with counts k_i has probability Π k_i!/(n)_(Σk_i), exactly the urn sequence probability. Hence sizes diverge and proportions converge a.s. Taking the a.s. limits (5) in the inequality K_d(t)≥Σ_i K_d^(i)(N_i(t)) yields a coupled inequality
 V_d≥Σ_i W_i^B V_d^(i),                                  (8)
where V_d^(i) iid copies of V_d independent W. Cross-class cliques only increase the count; no equality claimed. The same inequality holds for M_d(∞) upon constant rescaling.

Since E V_d>0 and V_d≥0, pick v_0>0 with q=P(V_d≥v_0)>0. Write W_i=E_i/Σ_j E_j with iid unit exponentials independent of V_d^(i). Number of i with E_i≥1 and V_d^(i)≥v_0 is Bin(n,q/e); except with probability exp(−cn), at least qn/(2e) succeed and Σ E_i≤2n, by Chernoff and exponential moment bound. On this event RHS of (8)≥c n^(1−B). Thus P(V_d<c n^(1−B))≤C exp(−c' n). Choosing n=floor((c/(2x))^(1/(B−1))) ensures c n^(1−B)≥2x, handles weak inequality P(V_d≤x), and gives theorem lower upper bound. In particular V_d>0 a.s. Upper-tail lower already shows unbounded support.

## 6. Exact transfer beyond dominant clique, including resonance

We show the announced full limit law for any m. The deterministic positive coefficient in recurrence (1) transmits the earlier dominant count; noise estimate (4) for entire prefix m gives E|ξ_k(t+1)|²≤C t^(2B−1−ε) for every k≤m and some fixed ε>0. Fix k>d. Variation of constants in (1) is
 K_k(t)/g_(b_k)(t)
 = K_k(1)+Σ_(s=1)^(t−1) c_k K_(k−1)(s)/(s g_(b_k)(s+1))
   +Σ_(s=1)^(t−1) ξ_k(s+1)/g_(b_k)(s+1).              (9)
This holds exactly by dividing the single-step recurrence by g_(b_k)(s+1).

If k=d+1 at the adjacent tie, b_k=B. The noise sum in (9) is an L²-bounded martingale, since total variance ≤CΣ s^(−1−ε)<∞. Divide (9) by log t. The deterministic initial term and noise vanish in L². Since K_d(s)/s^B→V_d in L², the forcing sum divided log t converges in L² to c_k Γ(1+B)V_d: weights s^B/[s g_B(s+1)] ~Γ(1+B)/s and sum divided log t tends Γ(1+B); the weighted L² convergence follows by splitting any fixed finite initial range and bounding the remaining norm by sup of the L² errors. Multiplying by g_B(t)/t^B gives K_k(t)/(t^B log t)→c_k V_d. This establishes h=1 precisely at the tie, with no presumed general Jordan theorem.

If b_k<B, assume the previous count K_(k−1)(s)/(s^B(log s)^h)→H_(k−1)V_d in L², h already chosen 0 or 1. In (9) divide by t^(B−b_k)(log t)^h. The noise variance by orthogonality is ≤CΣ_(s≤t)s^(2(B−b_k)−1−ε). This is O(1), O(log t), or O(t^(2(B−b_k)−ε)) according to exponent, and all are o(t^(2(B−b_k))(log t)^(2h)). Thus normalized noise →0 in L². Forcing weights asymptotic Γ(1+b_k)s^(B−b_k−1)(log s)^h, with normalized sum tending Γ(1+b_k)/(B−b_k) by elementary integral comparison (ignore s=1 if h=1). The same splitting weighted-average argument yields L² limit c_k Γ(1+b_k) H_(k−1)V_d/(B−b_k). Multiply by g_(b_k)(t)/t^b_k→1/Γ(1+b_k) to prove H_k formula. Initial term negligible. Induction proves all count limits. The constants for m=3 agree exactly with DMMT Lemma 1.11 plus their mean recurrence. For instance no tie and d=2 gives c_3/(2p−3p²)=2r/(2−3p); tie p=2/3 gives c_3=4r/3. Unique proper dominant transfer was already DMMT Lemma 1.7; our direct calculation covers the tied successor and every later index without any assumption of diagonalizability. This yields distributional tail classification by deterministic rescaling (no assertion of a.s. convergence of nonactive counts, though L² is sufficient here).

## 7. Source fit and limitations

BKLR Eq55 predicts upper log-tail of scaled triangle density in open ranges 1/2<p<2/3 and 2/3<p<1. The above limiting law has different double-log slopes in both. To see why comparison survives density-vs-survival distinction, if a density f obeyed log(-log f(x))/log x→β>0 at infinity, for every small ε>0 it would eventually lie between exp(−x^(β+ε)) and exp(−x^(β−ε)). Integration on [x,x+1] for lower and [x,∞) for upper yields survival double-log slope β. Thus the actual limits cannot have the asserted tail exponents. For the lower tail we establish the survival small-tail exponent; no lower pointwise density claim. No extension to p≤1/2, varying m,p,r with t, existence of densities, exact upper logarithmic factor, exact stretched-exponential rate constant, external empirical networks, or physical application. The exact recurrence and strict overlap estimates, edge and triangle fluctuation limits, dominant transfer away from tie, and genealogy splitting are prior DMMT. New mathematical content in this program is the strong simultaneous stopping argument (3)–(7), exact two tail exponents and full clique-size phase classification including the paired ties, not a first claim of clique growth exponents.
