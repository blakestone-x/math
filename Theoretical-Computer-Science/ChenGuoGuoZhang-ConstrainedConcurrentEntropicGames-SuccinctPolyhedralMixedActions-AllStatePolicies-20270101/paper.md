# Succinct polyhedral concurrent entropic stochastic games: all-state stationary near-saddles and polynomial-bit log oracles

Blake Stone — January 1, 2027

## Abstract

We extend the all-state, no-irreducibility theorem for concurrent zero-sum risk-sensitive stochastic games to simultaneous local mixed actions constrained by arbitrary rational projected polytopes. The projected polytopes may have exponentially many vertices and are supplied by polynomial-size extended formulations; transition and cost arrays for elementary action coordinates are explicit. Unconditionally each state has an entropic value, Min has one exact stationary strategy simultaneously optimal in every state, and Max has one stationary strategy simultaneously arbitrarily near-optimal. Conditional on [OAI, Theorem 8], all individually initialized values, rational stationary near-saddles, and all-history finite-horizon certificates can be computed in polynomial binary time. The new ingredient is a positive matrix-game logarithmic oracle that uses two ordinary rational LPs and a coordinate face instead of enumerating the exponentially many pure projected vertices. Uniform positive-coordinate bounds of basic feasible solutions control the loss under the face restriction; the same bounds preserve quantitative high-support witness compression. The model includes unconstrained simultaneous finite games, both sides' linear local marginal constraints, and turn-based polyhedral probability controls as special cases.

## 1. Model and theorem

Let there be n finite states, and at state i two finite elementary coordinate sets A_i,B_i, with explicit binary rational transition probabilities p_{ij}^{ab} and costs c_{ij}^{ab} for each pair. For each i,a,b, p_{ij}^{ab}≥0 and Σ_j p_{ij}^{ab}=1. The two players are required to choose distributions from nonempty rational polytopes
\[
 P_i\subseteq\Delta(A_i),\qquad Q_i\subseteq\Delta(B_i).
\tag{1}
\]
These are given by explicit rational extended formulations: a compact projection of a nonempty polyhedron, not necessarily bounded in its auxiliary variables. There is no bound on the number of vertices of the projection. At a history ending at i the behavioral Min choice belongs to P_i, the Max choice to Q_i, and elementary actions are drawn independently from the two choices. This is a local-in-time constraint: no cumulative coupling of feasible choices across different histories or states. State and realized past actions are observed. Transition and cost arrays indexed by elementary coordinates are explicit, so their numbers of coordinates and all their entries contribute to input size.

For θ>0 rational in binary write u=θc, U=max(1,max|u|), and for stationary μ,ν put
\[
 K_{ij}^{\mu\nu}=\sum_{a,b}\mu_i(a)\nu_i(b)p_{ij}^{ab}e^{u_{ij}^{ab}},\qquad
 F_i(y)=\min_{p∈P_i}\max_{q∈Q_i}
    p^\mathsf{T}\left[\sum_j p_{ij}^{ab}e^{u_{ij}^{ab}}y_j\right]_{a,b}q .
\tag{2}
\]
The symbol p inside a min represents a mixed action, distinguished from the indexed transition probabilities. Bilinear minimax holds on compact convex sets. The operator F is continuous, monotone and positively homogeneous, with e^{-U}1≤F(1)≤e^U1. Define
\[
 C_T(i;\pi,\sigma)=\frac1{\theta T}
 \log \mathbb E_i^{\pi,\sigma}\exp\left(\sum_{t<T}u_{X_t X_{t+1}}^{a_tb_t}\right).
\tag{3}
\]
The criterion concerns the logarithm of the expectation, not the expectation of the logarithm.

**Theorem.** Without irreducibility, mixing, or statewise-value equality assumptions, the following hold.

(A) Unconditionally there are \ell_i∈[-U,U] giving the value \ell_i/θ for either the limsup or liminf criterion (3). A single stationary minimizing policy guarantees limsup≤\ell_i/θ for every state and every opposing behavioral policy. For every ε>0 a single stationary maximizing policy guarantees liminf≥\ell_i/θ−ε simultaneously for every state. Exact stationary Max in general is false even for unconstrained two-state examples.

(B) Conditional on the polynomial-bit maximum-norm contraction oracle assumption [OAI, Theorem 8] used in [S1,S2,S3], given ε=2^{-k} the values \ell_i/θ to additive error ε and a rational pair of feasible stationary strategies with simultaneous ε guarantees can be computed in deterministic time polynomial in full binary input length and k. In addition the algorithm returns rational numbers D_i^+,D_i^-≥0, of polynomial binary bit length, for which every T≥1 and any behavioral opponents satisfy
\[
 C_T(i;\mu,\sigma)\le \ell_i/\theta+\epsilon+D_i^+/(\theta T),\quad
 C_T(i;\pi,\nu)\ge \ell_i/\theta-\epsilon-D_i^-/(\theta T).
\tag{4}
\]
The numerical values of the certificate constants and costs may be exponentially large, and are not claimed polynomial. No exact comparison between arbitrary transcendental entropic values is asserted.

The important new computational feature relative to [S3] is polynomial complexity in the extended-formulation size, not the number of projected vertices. Independent-row one-player or turn-based matrix products with rational coefficients from [SA] are different: here both mixed actions are simultaneous, and the coefficients e^u are generally transcendental.

## 2. Projected polytope facts

Each extended formulation may be converted, by splitting free variables and adding nonnegative slacks, to the form
\[
 P=\{Sz:Az=b,\ z\ge0\},\qquad Q=\{Tw:Bw=d,\ w\ge0\}.
\tag{5}
\]
The maps S,T are rational; incorporate any constant term using a variable fixed to 1 if needed. All sizes and bit lengths remain polynomial. These polyhedra in standard form are pointed, have basic feasible solutions, and any bounded attained linear optimum has a basic feasible optimum. Redundant constraint rows may be removed before applying Cramer's rule. The compact projected sets are polytopes. Every projected vertex is the image of some basic feasible solution: expose it by a linear functional of the projected coordinates, optimize the corresponding bounded linear functional over the standard form, and take a basic optimum. This argument does not require listing the vertices or knowing the exposing functional.

By Cramer's rule, clearing denominators rowwise and using Hadamard bounds, one can compute an integer L polynomial in total encoding length such that every strictly positive coordinate of every vertex of every P_i and Q_i is at least m=2^{-L}. Here we may enlarge L so that the same bound holds for every nonzero indexed transition probability and each elementary action count is at most 2^L. To make an explicit conservative choice, take a binary size parameter N≥2 after standard-form conversion covering all dimensions, coefficient numerator/denominator bit lengths, total bits in all forms and transition entries. Every standard-form row cleared of denominators has integer entries bounded by 2^{N^2+N}, any square subdeterminant of order ≤N has absolute value ≤N^{N/2}2^{N(N^2+N)}, and the projections are rational linear combinations of at most N variables with coefficient denominator bits ≤N. Thus L=10(N+1)^5 is more than sufficient for all projected coordinate denominators, even using products of the individual projection denominators as a common denominator. Using a tighter bound is not needed. In particular m has polynomial binary representation although it may be exponentially small.

An elementary coordinate b of Q is called active if max_{q∈Q} q_b>0. This is decided by an ordinary rational LP. If active, a rational maximizer q^{[b]} can be chosen as the projection of a basic feasible solution, hence q^{[b]}_b≥m. Averaging one such maximizer over all active coordinates yields a rational q^0∈Q with q^0_b≥m/|B| on every active b. Inactive coordinates are always zero. Analogous facts hold on P. Restricting P to a nonempty coordinate-zero face retains the same vertex bound: since coordinates are nonnegative, the intersection with a collection of zero-coordinate hyperplanes is a face and its vertices are vertices of P. One can work with the same extended formulation plus the new coordinate-zero equations. These facts remain true even if auxiliary variables are unbounded.

For any rational matrix E, the exact game value min_{p∈P}max_{q∈Q}p^TEq and rational primal and dual optimal policies are computable by standard rational LP. For instance substituting (5) and dualizing the inner LP gives
\[
 \min_{z,\lambda}\ d^\mathsf T\lambda\quad
 Az=b,\ z\ge0,\quad B^\mathsf T\lambda\ge T^\mathsf TE^\mathsf TSz,
\tag{6}
\]
where λ is unrestricted. The inner objective is finite and attained because Q is compact, so strong duality applies for every z. The reverse max-min LP (or its dual) gives the maximizing strategy. No enumeration and no positivity assumption on E are needed for this rational oracle.

## 3. New positive logarithmic polytope-game oracle

Let M be an explicitly indexed matrix with positive real entries described by certified approximation of their logarithms to arbitrary binary precision. Assume these log approximations and their numerical-size logarithms have polynomial binary cost in the original input/precision. We want log v, where v=min_{P}max_{Q}p^TMq>0, and feasible rational strategies with multiplicative guarantees within e^{±η} of v for any dyadic η>0. The number of elementary coordinates, not the projected vertex counts, is polynomial input size.

**Lemma 1.** This task has polynomial binary complexity under the log-entry oracle assumption and explicit rational extended formulations of P,Q. It uses rational LP and approximate scalar exponentials only, not [OAI].

Proof. Ignore inactive coordinates of Q in identifying risky rows; no feasible q uses them. Let t be a rational tested log threshold and N_{ab}=e^{-t}M_{ab}. Choose dyadic 0<δ≤1/16, ζ≤δ/64, and an integer cap
\[
 C=\left\lceil\frac{128(|A|+1)}{\delta m^2}\right\rceil .
\tag{7}
\]
This cap may be very large but has polynomial binary length. Construct a rational lower matrix E with
\[
 0\le E_{ab}\le\min(C,N_{ab}),\quad
 \min(C,N_{ab})-E_{ab}\le \zeta .
\tag{8}
\]
Bounded clipped exponentiation as a function of log N is globally C-Lipschitz. To compute (8), approximate log N to O(log C+log 1/ζ) bits of additive precision; use a still lower log approximation, clip, and then lower-round the scalar exponential. Extremely positive arguments saturate at C, while extremely negative arguments round to zero; for the remaining range use standard certified arithmetic with polynomial bit precision. Thus the expensive operation is never evaluating an exponentially many-bit untruncated exponential. All rational entries in (8) have polynomial bit lengths.

Solve the capped rational game by (6), obtaining v_E and optimal p*,q*. Since E≤N entrywise and all strategies are nonnegative, v_N≥v_E, and q* guarantees at least v_E in the actual scaled game. Suppose v_E≤2. Declare a row coordinate a risky if some active b has E_{ab}≥C−ζ. For that b choose a feasible q^{[b]} with q_b≥m, by §2. Against that action the capped p* row mixture has score at least p*_a m(C−ζ), so
\[
 p^*_a\le v_E/[m(C-\zeta)] \quad\text{for every risky }a.
\tag{9}
\]
Decompose p* into a convex combination of projected vertices. There is no need to compute this decomposition. Each vertex having positive mass at any risky coordinate has total risky-coordinate mass at least m, because its positive coordinates are individually ≥m. Hence the total coefficient weight β of such vertices in the decomposition satisfies
\[
 \beta\le m^{-1}\sum_{a\ {\rm risky}}p^*_a
       \le\frac{2|A|}{m^2(C-\zeta)}
       \le \delta/32.
\tag{10}
\]
The remaining vertices form a nonempty subset of the face P'={p∈P:p_a=0 for every risky a}. Their normalized convex combination p' is feasible, and against every q∈Q,
\[
 (p')^TEq\le v_E/(1-\beta)
\tag{11}
\]
because scores on removed vertices were nonnegative. We have not assumed that merely removing small components of a vector gives a feasible vector; (10) uses actual vertex mass and produces a feasible face. This distinction is essential.

Compute an actual rational optimizing policy \widetilde p of the capped game over P'×Q by (6), adding only coordinate-zero equations. It has capped upper score at most (11) for all q. For every retained a and active b, E_{ab}<C−ζ, so (8) implies N_{ab}<C and N_{ab}≤E_{ab}+ζ. Since mixed coordinates sum to 1, the original scaled objective of \widetilde p is bounded above by v_E/(1−β)+ζ. For v_E≤2 and β≤δ/32, this is ≤v_E+δ/4. Thus
\[
 v_E\le v_N\le v_E+\delta/4 \quad(v_E\le2),
\tag{12}
\]
with rational corresponding one-sided policies.

For threshold t, if v_E>1 then log v>t; otherwise log v≤t+δ/4. Initially bound log v between the minimum and maximum entry logs, with harmless rational outward margins. Bisection using these tests maintains a certified interval, and each new width is at most half the old plus δ/4. After polynomially many steps width≤δ. Evaluate the capped LP at its final upper threshold h. The true scaled value lies between e^{-δ} and 1, so v_E≤1 and by (12) v_E≥e^{-δ}−δ/4≥e^{-2δ}, because e^{-δ}−e^{-2δ}≥δe^{-2δ}>δ/4. Min's scaled upper guarantee is ≤1+δ/4≤e^{δ/4}; Max's scaled lower guarantee ≥e^{-2δ}. Restoring scale e^h, the local policy bounds are within e^{2δ} of the true value in the required directions (Min error ≤δ+δ/4, Max ≤2δ). Choose δ small enough compared to η. Each bisection step uses rational LP of polynomial length; all precisions depend on the logarithms of numerical sizes, not on v or C themselves. ∎

This proves the required explicit local log-game oracle even if the projected vertex count is exponential. For local matrices of (2) evaluated at y=e^x with finite rational log coordinates x, each elementary entry is a sum of positive exponentials. Extract the maximum u_{ij}^{ab}+x_j over positive probabilities. The remaining sum is between the least positive transition probability and 1, making log approximation polynomial-bit. The same reasoning applies after adding a scalar positive regularization κΣ_j e^{x_j} to each elementary matrix entry. The row sums remain bounded; the added exponent −D is stored in binary.

## 4. Unconditional theorem, conceptual vertices and safe faces

For pure stationary choices in the conceptual finite game, take the projected vertices of P_i and Q_i as each player's pure actions. A mixed choice over these vertices has average elementary-coordinate distribution in the feasible projected polytope. By bilinearity of (2), independent mixes have exactly the same elementary transition/cost law as those averages. Conversely every feasible point is a convex combination of projected vertices. One need not implement the decomposition: in the original model sampling the elementary coordinates independently according to the feasible point already has the same law. This equivalence applies to arbitrary history-dependent choices conditional on the original observed history; the local expectation inequalities also hold against any strategy in the conceptual game with additional observations. Thus the finite-game proofs of [S2,S3] apply as existence theorems without complexity assertions. Exact stationary Min and ε-stationary Max are projected into (1) by averaging; the unconstrained sharp example in [S3] is included. This proves (A).

For transfer of the computational proof, record directly the structure of high and low supports. Define
\[
 H(\lambda)=\bigcup\{\operatorname{supp}h:h\ge0,\ F(h)\ge\lambda h\}.
\tag{13}
\]
The same maximal-support property follows by taking componentwise maxima of finitely many witnesses. If C=H(\lambda)^c and h realizes H(\lambda), then F_i(h)=0 for i∈C, because otherwise monotone extension at i contradicts maximal support. With a nonnegative local matrix at h, this zero value means some feasible Min choice gives zero against every feasible q. In particular, against the q^0 strictly positive on all active Q coordinates, every term is nonnegative, so the minimizing choice has p_a=0 whenever a can reach H with positive transition probability under any active b. Thus the set of all safe choices is the nonempty coordinate face
\[
 P_i^C=\{p∈P_i:p_a=0\ \text{if for some active }b,\ j∉C,\ 
                                  p_{ij}^{ab}>0\}.
\tag{14}
\]
It retains the same vertex lower bound from §2, and is obtained by polynomially many support tests and coordinate equalities. We retain Q_i on C unchanged.

For completeness the bound r(G_C)≤λ from [S3] holds directly with these safe choices, where G_C is the map (2) restricted to C and (14). If its global eigenvalue r_C>λ, take a nonnegative eigenvector g max-normalized and local Max saddle choices, then mix a tiny positive fraction of the feasible q^0 at each state so every active b has positive weight. The safe row guarantee remains at least λg_i. Every unsafe projected vertex of P_i on C has some positive elementary a-coordinate violating (14); together with the positive q_b for an active b, it gives a strictly positive coefficient into H. Therefore adding an arbitrarily large multiple of the maximal-support witness h guarantees the required λg_i at every unsafe vertex with g_i>0, uniformly over the finitely many projected vertices. By linearity the guarantees hold for all p∈P_i. On H monotonicity preserves the original super-eigenvector inequalities; remaining coordinates are zero. We gain support, contradiction, exactly as [S3]. Thus r_C≤λ and \ell_i=sup{logλ:i∈H(λ)} are the individually initialized log values, with safe-complement upper guarantees and high-support lower guarantees.

We will use the full statewise tier and patch argument of [S3] for the computation. The only quantitative step using a lower bound on pure local actions must be checked afresh because pure vertices can be exponentially numerous; we do this next. The local log oracle has already been proved in §3.

## 5. Uniform gap compression and regularization

Let t be a rational threshold in [-U−1,U+1], and 0<Δ≤1/16 dyadic. Take a super-eigenvector for maximal support H^+=H(e^{t+Δ}) and its local Max choices q. Mix δ=Δ/8 fraction of q^0 from §2, so each active elementary b receives at least δm/|B| and all Min guarantees are still ≥e^{t+3Δ/4}h_i. Evaluate against any projected Min vertex p. Whenever a coefficient into some state j is positive, there is a positive summand from some a,b with p_a≥m, q_b≥δ m/|B|, and p_{ij}^{ab}≥m; hence
\[
 W_{ij}^{p}=\sum_{a,b}p_aq_b p_{ij}^{ab}e^{u_{ij}^{ab}}
       \ge\delta m^3 e^{-U}/|B|\ge \delta\,2^{-4L}e^{-U}
 \quad\text{if }W_{ij}^{p}>0 .
\tag{15}
\]
This bound applies to all projected vertices collectively and all faces (14); it is independent of their number. We do not claim it for arbitrary mixtures approaching zero coordinates.

Let
\[
 Q_*=2\lceil U\rceil+4L+\lceil\log_2(1/\delta)\rceil+10.
\tag{16}
\]
Sort the logs of positive coordinates of h; shrink every adjacent gap exceeding Q_* by raising all positive coordinates below it, leaving zero coordinates zero. For each fixed Min vertex row at a lower state, either no positive term reaches an upper positive coordinate, in which case all nonzero terms scale exactly with the right side, or one term does reach an upper positive coordinate, whose ratio to the new lower coordinate is ≥e^{Q_*}. By (15) that term alone preserves the e^{t+3Δ/4} guarantee. For upper states the right side is unchanged and left side increases. All other gaps are unaffected, and after at most n−1 such operations the maximum-normalized vector has all positive logs ≥−nQ_*. Every projected Min vertex still satisfies the inequality, hence linear extension gives it for all feasible Min distributions. This is precisely the bounded high witness of [S3, §5], with explicit Q_* replacing its elementary-action bound.

For the low complement C^-=H(e^{t−Δ})^c, use the safe face subgame (14). The same growth bound r(G_C)≤e^{t−Δ} applies. Every stationary K has entries between 0 and e^U and row sums in [e^{-U},e^U], regardless of the vertex count. The uniform spectral perturbation estimate [S2, §4] therefore applies to K+κJ with κ=e^{-D}, exactly the D of [S3, §2] for log error≤Δ/4 and dimension≤n. The resulting positive eigenvector of the regularized safe map has maximum-normalized log span ≤U+D+n+1, and after removing the positive perturbation gives the safe upper subeigenvector inequality at threshold e^{t−3Δ/4}. No new irreducibility hypothesis enters.

The same conditional regularized positive eigenpair algorithm supplies rational Min upper policies for any safe subgame, as in [S2, §6]. Indeed the new oracle §3 evaluates its log map and outputs both local policies, and the log span/residual comparison uses only uniform entry bounds and positivity of the regularization. Hence the previously derived one-step upper certificates persist:
\[
 \sum_j K_{ij}^{\mu q}e^{z_j}\le e^{\log r(G_C)+2\eta}e^{z_i}
 \quad\text{for all }q∈Q_i ,
\tag{17}
\]
with rational log z and rational feasible μ∈P_i^C, at polynomial bit cost under [OAI]. This invokes no exponential enumeration of vertices; equivalently the complete proof of [S2] replaces each finite-action rational matrix LP by the polynomial extended-formulation LP (6) and cap Lemma 1.

## 6. Full computational transfer

We spell out the transfer of the level-separation and policy-patching theorem [S3] to identify precisely where the succinct input sizes are controlled. Choose B≥max(nQ_*,U+D+n+1,2U+log_2(64/Δ)+10,1) an integer, R=4B+4, α a dyadic number with Δ/(32R)<α≤Δ/(16R). These quantities have polynomial binary size and \log(1/α) has polynomial length independent of the numbers of vertices. On [-R,0]^n set
\[
 f(x)=\log F(e^x),\qquad T_t(x)=\operatorname{clip}_{[-R,0]}
                   (f((1-\alpha)x)-t1).
\tag{18}
\]
Monotonicity and positive homogeneity give max-norm 1-Lipschitzness of f, and T_t is a (1−α)-contraction. Lemma 1 evaluates it in polynomial bit time. The high witness in §5 inserted in positive coordinates, floor −R elsewhere, gives a subsolution because (1−α)x≥x. The low witness from the safe subgame, shifted by −R+B inside C^- and filled with zero outside, is a supersolution because Min can use safe choices and αR≤Δ/16. Thus the fixed point satisfies
\[
 x_i^*\ge-B\ (i∈H(e^{t+\Delta})),\qquad
 x_i^*\le-3B-4\ (i∈H(e^{t-\Delta})^c).
\tag{19}
\]
This exactly reproduces [S3, §6]; both witnesses are non-computational existence tools whose log span bounds are explicit. Solve to τ≤Δ/64 by [OAI], and test the midpoint −R/2. A high label implies \ell_i≥t−Δ and a low label implies \ell_i≤t+Δ. The bisection with width recurrence w_new≤w_old/2+Δ gives polynomial-time rational approximation of every \ell_i to any additive dyadic accuracy.

Use the precision and tier construction in [S3, §7]: choose dyadic γ≤min(1/64,θε/64) within factor two, dyadic d∈(γ/(32n),γ/(16n)], then Δ=d/64. Approximate each \ell_i with absolute error ≤d/64, sort estimates and separate tiers at consecutive estimated gaps >d. The two thresholds for each tier T_j are a_j=min estimate−d/4 and b_j=max estimate+d/4. They strictly increase and lie more than d/8 away from any true state value. Consequently H(e^{a_j±Δ}) is exactly the upper cumulative set H_j and H(e^{b_j±Δ})^c is exactly the lower cumulative set L_j, so these subsets are known explicitly without exact transcendental comparisons.

For Min, compute each face (14) on L_j by active-coordinate LP and zero tests, and apply (17) there to log precision Δ, using r(G_C)≤e^{b_j}. Use that policy only on T_j. As in [S3], patch the upper certificates in ascending tiers: at the new tier retain the current positive certificate, and on old tiers scale the previous positive certificate down enough to be at most the current one on those coordinates. All choices on old tiers stay in the previous lower cumulative set, so inequalities there are preserved at weaker thresholds; on new tiers the left side only decreases. This gives positive certificate g_j on L_j whose Min upper row inequalities hold for every q∈Q_i at threshold e^{b_j+2Δ}. The entire vector of logarithms is rational, since scaling is by the exponential of the minimum of rational log differences.

For Max, solve (18) at threshold a_j to τ≤Δ/64 and form Y=e^{(1−α)\hat x}. By (19) and residual ≤2τ, on H_j the lower clip is inactive, and f_i((1−α)\hat x)−(1−α)\hat x_i≥a_j−3Δ/32. Lemma 1 provides rational feasible Max mixtures losing at most Δ/32 in logs and hence guaranteeing ≥e^{a_j−Δ/8}Y_i before truncation against all p∈P_i. Truncate Y to zero outside H_j. The loss relative to Y_i is at most e^U \max_{k∉H_j}Y_k/Y_i ≤exp(U−B−1)≤e^{a_j}Δ/64, because the two ranges in (19) are separated by at least 2B+4−2τ and all unperturbed matrix row sums are at most e^U. Thus the same rational feasible Max mixtures certify ≥e^{a_j−Δ}h_i on the truncated h (for i∈H_j). Use the mixture computed for that set only on tier T_j. Patch descending tier witnesses by taking the maximum of the new h and a sufficiently scaled-up previous high-support witness; the latter dominates on the old high support, so the lower inequalities there survive the weaker threshold and on the new tier the left side only increases. Again scaling logs and all finite output logs are rational; zero coordinates are kept symbolically.

These patch arguments depend only on nonnegative transition costs in the multiplicative matrices, not on the detailed shape of the local feasible polytopes. The chosen policy at each state always belongs to its original P_i or Q_i, since the patch changes only the certificates and chooses exactly one feasible local policy per tier. Conditional expectations against arbitrary feasible history-dependent opponent choices telescope exactly as in [S3]. At each start in T_j Min has upper log rate b_j+2Δ plus certificate log span/T; Max has lower log rate a_j−Δ minus certificate log span/T. Cluster width and estimation error ensure each log rate differs from \ell_i by at most γ≤θε. Division by θ proves (4), with D_i^+,D_i^- equal to the respective rational logarithmic spans. The numerical scales may be enormous but sums and comparisons of polynomially many polynomial-bit rational logs retain polynomial binary length.

There are at most n tiers, at most n independent value bisections with polynomial iteration count, polynomially many local active-coordinate LPs and local log LP evaluations per contraction call, and at most n safe regularized contraction calls and n high-support contraction calls to extract both policies. Both regularized and clipped contractions have inverse-gap logarithms polynomial in the input/accuracy length, and the local evaluation precision required is polynomial in those lengths. The local projected polytope vertex count never enters any running-time bound: conceptually vertices were used only to prove the existence or safe-face inequalities and uniform compression, and rational polytopes were accessed by LP without enumeration. This proves (B).

## 7. Scope and references

The original simultaneous finite risk-sensitive average criterion of [CGGZ] assumes that every pure stationary pair is irreducible. The preceding papers [S1,S2,S3] remove the risk-parameter and communication restrictions and give all-state near-saddles for finite actions. A finite projected polytope is conceptually the convex hull of its vertices, so the unconditional existence transfer is a direct consequence of [S3]; the new algorithmic claim is polynomial in a succinct extended formulation even when its vertex action representation has exponential size. This also includes constraints shared by all feasible local mixed actions (e.g. rational marginal budgets or linked probabilities within a stage), but not adversarial hidden state, coupling across stages, or correlated joint action distributions. Such different models are not asserted.

[CGGZ] F. Chen, X. Guo, X. Guo, J. Zhang, *Algorithms for zero-sum stochastic games with the risk-sensitive average criterion*, arXiv:2505.04546v1, https://arxiv.org/pdf/2505.04546v1 . Fixed-state entropic criterion and Assumption 3.1/Proposition 3.1 every-pair irreducible saddle existence.

[S1] B. Stone, *Polynomial-bit value approximation and stationary near-optimal play in concurrent risk-sensitive stochastic games*, January 1, 2027. https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Theoretical-Computer-Science/ChenGuoGuoZhang-EntropicConcurrentGames-AllRiskParameters-PolynomialBitValueStationarySaddle-20270101 .

[S2] B. Stone, *Concurrent entropic stochastic games: Global spectral saddle and full-support initial laws without irreducibility*, January 1, 2027. https://github.com/blakestone-x/math/tree/9fc5489103fb1dabf6419cf7958013027007220f/Theoretical-Computer-Science/ChenGuoGuoZhang-ConcurrentEntropicGames-GlobalSpectralSaddle-NoIrreducibility-20270101 .

[S3] B. Stone, *Concurrent risk-sensitive games without irreducibility: Statewise values, stationary near-saddles, and conditional polynomial-bit algorithms*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/eaa9e91941ebbf2acd0397c9bf48e02800ab9397/Theoretical-Computer-Science/ChenGuoGuoZhang-ConcurrentEntropicGames-FullNonergodicStatewiseValue-StationarySaddleApproximation-20270101 . Its maximal-support criterion, safe complementary games, clipped threshold contraction and level patching are imported, not claimed anew for ordinary finite actions.

[SA] B. Stone, *Polyhedral multiplicative games and independent-row matrix products: Exact polynomial-time algorithms conditional on the maximum-norm contraction theorem*, January 1, 2027. https://github.com/blakestone-x/math/tree/9264cbc0d1a717953c3ebd8d4a18a74ac77e454a/Theoretical-Computer-Science/AsarinAkian-PolyhedralMultiplicativeGames-ExactPolynomialTime-IndependentRowMatrixProducts-20270101 . Earlier turn-based/independent-row projected rational polyhedron result, not the simultaneous two-polytope log-score oracle.

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, §8 Theorem 8, actual PDF p.38. https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . Conditional contraction input used for the algorithmic conclusions only.

Classical LP duality, basic feasible solutions, compact bilinear minimax and positive matrix theory are standard antecedents. The substantive addition is the capped logarithmic oracle on two constrained mixed-action polytopes with no vertex enumeration; its coordinate-face argument and quantitative lower bounds allow the full statewise risk-sensitive contraction and strategy recovery to pass to polynomial-size projected formulations. No first claim about general compact-action stochastic-game existence or ordinary rational polyhedral zero-sum matrix LP is made.
