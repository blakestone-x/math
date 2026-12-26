# Arbitrary-order raking-ratio empirical processes: uniform analytic control over every word and schedule-independent residual limit

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `d74f2b57117beb3b8f60ca3835b0666f71263e78803297af2dabe6582abe30d9`. Joint independent probability audit above also checks this companion.


Companion to exact18266B SHAa776c7d240f4e81d3d0ea85b103b6d70477a0aba474dc19641e119dd03baea74 Albertus–Berthet uniform periodic all-depth proof. Same source arXiv:1803.06907 https://arxiv.org/pdf/1803.06907 §1.1 bias/variance open problem, fixed-N Theorem2.1, Proposition5, two-partition sequential Gaussian Theorem2.2. The original paper allows a prescribed sequence of partitions at finite depth and emphasizes periodic usage for convergence; the present companion removes periodicity and controls all possible orders simultaneously, with no restriction on word length, retracing, repetitions or relative frequencies. Standard arbitrary alternating orthogonal projection convergence and KL/IPF projection convergence are prior and explicitly not claimed novel. Distinct result: uniform complex-analytic neighborhood for the actual nonlinear maps over the full free semigroup of raking operations, giving simultaneous empirical-process and exact next-order statistical expansion even for adaptive scheduling. Live repo exact source/title/authors still zero before freeze. No growing family, learned margins, noisy infeasible constraints, unbounded tests or external priority assertion.

**Scope clarification:** all analytic neighborhoods are in the normalized affine mass-one space p+E; real KL projection statements refer to probability laws. Deterministic schedules only for second-order expansions; adaptive schedules first-order.

## 1. Statement

Retain finite positive joint atoms C_z and population masses p, fixed finite family of r partitions with known exact margins, maps R_j, common zero-margin tangent space K and Fisher-orthogonal projections L_j from parent. Structural zero atoms removed once according to P (not random). A finite word w=(j_1,...,j_N), each j_k∈{1,...,r}, defines
   F_w=R_{j_N}∘...∘R_{j_1},   A_w=L_{j_N}...L_{j_1}.
Empty word identity. Unlike periodic algorithm the word arbitrary, lengths unbounded. A greedy complete block is the shortest next contiguous prefix containing each partition label of the family at least once. Remove this block and repeat until remaining suffix misses some label. Let m(w) be number of greedy complete blocks. If an infinite schedule visits every partition infinitely often, m of its prefixes tends to∞ regardless of frequency or gaps.

Theorem: On a common nonzero complex neighborhood of p, all F_w are holomorphic and uniformly bounded, all fixed derivatives uniformly bounded on smaller neighborhood. There is a unique schedule-independent holomorphic F∞ such that for every w and q=p+δ in sufficiently small complex ball,
   ||F_w(q)−F∞(q)|| ≤ C||δ|| ρ^{m(w)},   0<ρ<1,          (1)
and ||A_w−Π_K||≤C ρ^{m(w)}. The derivative DF∞(p)=Π_K. For real q near p positive, F∞ is the unique KL/I-projection of q onto population margin constraints.

Consequently all parent empirical formulae (10)–(17) apply uniformly over **every deterministic finite word**, including the empty word, and ∞. In particular exact n^-1 bias and covariance coefficients with O(n^-2) errors, jointly weak convergence of the entire array over words and f∈F, and residual Gaussian limit G(f−Π_V f) for *any random data-dependent word sequence w_n with m(w_n)→∞ in probability*. This condition requires all partitions sufficiently repeatedly visited, no growth rate versus n. There is no assertion of second-order bias for data-dependent words; only Gaussian residual convergence for these words.

## 2. Uniform linear contraction over complete blocks

Prove by induction on nonempty subfamilies S⊆{1,...,r}. Write K_S=∩_{j∈S} K_j. Every orthogonal projection L_j with j∈S fixes K_S and preserves K_S^⊥. A complete word is one containing all S labels. We claim there exists θ_S<1 such that the product of every S-complete word contracts K_S^⊥ by at most θ_S; if K_S^⊥ is trivial choose θ_S=0. It suffices to consider minimal complete words because subsequent projections contractions preserving these subspaces.

Base |S|=1: each complete word has product L_j, zero on K_j^⊥. Inductive step: a minimal complete word ends with previously missing j, preceding prefix v contains all elements of S'=S\{j} and no j. By induction A_v fixes K_{S'} and contracts its orthogonal complement by θ_{S'}<1, uniformly regardless of prefix length. Suppose there were unit vectors x_l∈K_S^⊥ and products L_j A_{v_l} with output norms tending to1 (pass to subsequence constant last j, finite choices). For the decomposition x=x_0+x_1 relative to K_{S'}, because A_v fixes x_0 and preserves complement,
   ||A_v x||²≤||x_0||²+θ_{S'}²||x_1||²
             =1−(1−θ_{S'}²)||x_1||².
Thus ||x_1||→0, and ||A_v x−x||≤2||x_1||→0. Compactness of unit sphere gives x_l→x_* in K_S^⊥ and x_*∈K_{S'}. Also ||L_j x_*||=1 from output norm convergence, so x_*∈K_j. Then x_*∈K_S∩K_S^⊥ with norm1 contradiction. This proves uniform θ_S<1 (including trivial K_{S'}^⊥ case). All works on complexification (same Hermitian norms, finite-dimensional compactness). Greedy decomposition into m complete blocks and trailing contraction gives
   ||A_w−Π_{K_S}||≤θ_S^{m(w)}
when θ_S>0, or zero after first block when θ_S=0. This proof gives uniformity in *all* words, not just convergence given a particular visiting schedule.

## 3. Uniform nonlinear analyticity by induction on subfamilies

We prove by induction on |S| that all word maps F_w using S labels are holomorphic on a common complex ball about p and uniformly bounded there, with F_w(p)=p, uniform Lipschitz bound near p and uniform local derivatives of any fixed order (latter from Cauchy on smaller ball). Moreover within this local ball every complete block map for S, writing x=k+y relative to K_S, obeys uniform remainder estimate and contraction; then all long complete-word sequences converge. Empty family identity. For singleton S={j}, R_j is rational holomorphic near p, idempotent wherever defined (first step sets margins exactly), so all word maps either identity or R_j, trivially satisfy uniform bounds; complete block transverse iteration covered below.

For S with ≥2, let B be a minimal complete block, final previously missing j and prefix v using proper subfamily S'. By inductive uniform holomorphic and Lipschitz bounds on all F_v, there exists one common smaller complex ball around p on which every R_j ∘ F_v is well-defined holomorphic and uniformly bounded: F_v(p)=p and all F_v uniformly locally Lipschitz; all finitely many R_j analytic near p with denominators nonzero. Consequently by Cauchy every such block B has uniformly bounded first and second derivatives on still smaller ball, with D F_B(p)=A_B and F_B(p+k)=p+k for small k∈K_S (all maps fix population margins there). Entire S-complete blocks hence satisfy
   F_B(p+k+y)=p+k+A_B y+e_B(k,y),
   ||e_B(k,y)||≤C_S(||k||+||y||)||y||,                  (2)
with same C_S independent of block length/label order. Proof integrate [D F_B(p+k+t y)−D F_B(p)] y dt; uniform second derivative. The linear A_B fixes K_S and contracts complement by θ_S<1 from §2. Choose θ_S<ρ_S<1 and common small radius R with C_S R≤ρ_S−θ_S. Then for a sequence of arbitrary complete blocks B₁,B₂,... and state k_l+y_l, while norm sum≤R, (2) yields
   ||y_{l+1}||≤ρ_S||y_l||,
   ||k_{l+1}−k_l||≤C_S R||y_l||.
Choosing ||δ||≤η_S with 2η_S+C_S Rη_S/(1−ρ_S)<R proves by induction all complete-block iterates stay within R and uniformly ||k_l||+||y_l||≤C₀||δ||. Returning to (2) gives improved tangent increments ≤C₁||δ||²ρ_S^l and transverse ≤||δ||ρ_S^l. These bounds hold on a common complex ball and for **every** list of complete blocks; all maps therefore defined and holomorphic there.

For any word w, its trailing incomplete suffix uses a proper subfamily. By induction there is one radius and Lipschitz/holomorphic bound valid across all such proper families and all their words (finite many subsets). Shrink initial η_S further to ensure complete-block states lie inside this common trailing-word ball. Then every w gives a well-defined holomorphic F_w, uniformly bounded and near p. This finishes induction. The trailing maps, too, fix p+K_S (because all their labels belong to S). Their derivative bounds also yield uniformly
   ||F_v(p+k+y)−(p+k)||≤C||y||
for any trailing v and near p. Uniform complex local bounds imply all fixed Taylor derivatives uniformly bounded in all words by Cauchy estimates. This conclusion cannot be obtained by a naive repeated Lipschitz bound per step because word length unbounded; the complete-block and proper-family induction is critical.

## 4. Schedule-independent nonlinear limit and uniform convergence by complete-block count

For an infinite S-schedule with m→∞, complete-block state tangent k_l converges geometrically (summable increments) to k∞∈K_S, transverse tends0 geometrically. Every intervening prefix after l complete blocks is an incomplete trailing word, uniformly Lipschitz fixing p+k∞; thus all prefixes approach p+k∞ in complex holomorphic uniform norm, at rate
   ||F_prefix(p+δ)−(p+k∞)||≤C||δ||ρ_S^l.              (3)
At this stage existence for each schedule is proven, but different schedules could in principle give different analytic limits.

For real positive q near p, show equality of all such limits by KL projection. Define margin-function span U_S in R^d generated by ordinary indicator vectors 1_B for all blocks B in all partitions j∈S. For every finite word w with positive mass iterates,
   log(F_w(q)_z/q_z) ∈ U_S
as a vector in z, because each update adds a constant log(p_B/q_current,B) on each block. This finite-dimensional span closed. All iterates and limit positive with masses uniformly close to p; therefore at limit q* the log ratio lies in U_S. Also q* satisfies all margins because q*∈p+K_S and positive. For any feasible probability x on the retained atoms,
   D(x||q)−D(x||q*)−D(q*||q)
        =∑_z(x_z−q*_z) log(q*_z/q_z)=0
using same margins and log-ratio in U_S, with zero x terms defined by continuity. Since D(x||q*)≥0 with equality only x=q*, q* is unique minimizer of KL divergence, hence independent of schedule. This standard KL characterization is credited. Positivity local essential; no requirement every joint atom in original Cartesian product exists.

Every schedule limit is holomorphic on common complex ball. Two such holomorphic maps equal on the real open ball near p by above; hence equal on the complex connected ball by uniqueness (power-series derivatives determined by real values). Thus define one F∞, holomorphic, independent of complete-visiting schedule. Given any finite w, append an arbitrary periodic visiting extension. If w ends after m complete blocks and partial suffix, its appended schedule shares those complete blocks. Estimate (3) gives (1) for F_w against this universal F∞ with uniform constants. In particular F∞−F_w≤C||δ||ρ^{m(w)} on fixed complex ball. Taking Cauchy on smaller ball gives uniform geometric convergence of each derivative at p in complete-block count; DF∞=Π_K agrees linear limit. No quantitative dependence on gap lengths or block lengths.

## 5. Empirical consequences

Use same class F* and sampling assumptions as parent. Formula (2) there is valid for arbitrary words because raking steps multiply weights by constants within joint atoms, preserving empirical conditional law. Uniform holomorphic proof gives for every w:
   F_w(p+δ)=p+A_wδ+(1/2)B_w[δ,δ]+O(||δ||³),
with uniform Taylor remainder orders up through degree4 and B_w explicit chain rule (9) of parent, now arbitrary label j at each next step. Uniform relative control F_w(q)_z/q_z=1+O(||δ||) also. Thus parent uniform linearization (10) holds with index w over countable set of all finite words and ∞, and error O_P(n^-1/2) uniformly over this enlarged index. Parent proof uses only these uniform bounds, not cyclic periodicity. Continuous bounded linear map indexed by all w from initial empirical process to array yields joint weak convergence (11) with A_w. Gaussian limit of words with m→∞ is same residual G(f−Π_V f), since uniform linear convergence proved. For random w_n chosen using full sample and m(w_n)→∞ in probability, uniform linearization and ||A_wn−Π_K||≤Cρ^{m(wn)} immediately imply residual weak limit with no growth restrictions. Even adversarial order changes allowed, provided complete block count diverges.

For deterministic words, conditional cell-count argument and uniform Taylor bounds exactly as parent (15),(17) give
  E P_n^(w)f − P f = μ(f)^t traceΣ B_w/(2n)+O(n^-2),
  Cov(P_n^(w)f,P_n^(w)g)
    = [∑ p_z σ_z(f,g)+μ(f)^t A_wΣ A_w^t μ(g)]/n + O(n^-2),
uniform w and bounded f,g including ∞; constants fixed family/p only. B_w→B∞ geometrically in complete-block count by Cauchy on uniform holomorphic convergence. No adaptive-word second-order bias assertion; a random word can correlate stopping with data even before full convergence. If all partitions visited finitely often except subset, residual limit may retain uncorrected earlier margins, not covered by m→∞ conclusion; uniform all-word linearization itself still valid.

This companion strengthens parent from periodic schedules to arbitrary orders, not a separate named question count. Classical orthogonal projection and KL projection prior; novel candidate is uniform analytic nonlinear free-word estimate and its statistical consequences. Independent audit required, priority provisional.
