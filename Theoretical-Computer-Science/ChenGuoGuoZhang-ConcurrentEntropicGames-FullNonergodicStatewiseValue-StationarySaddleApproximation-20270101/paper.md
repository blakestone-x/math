# Concurrent risk-sensitive games without irreducibility: statewise values, stationary near-saddles, and conditional polynomial-bit algorithms

Blake Stone — January 1, 2027

## Abstract

For finite simultaneous-move zero-sum stochastic games with exponential total-cost criterion, without any communication assumption, we establish the individually initialized infinite-horizon values, one stationary minimizing strategy optimal simultaneously at every state against arbitrary history-dependent play, and one stationary maximizing strategy simultaneously arbitrarily near-optimal at every state. The exact maximizing counterpart is false. An explicit two-state example proves this. Conditional on the polynomial-query maximum-norm contraction theorem [OAI, Theorem 8], all statewise values and a pair of rational stationary strategies satisfying arbitrary prescribed additive accuracy are computable in polynomial binary time, including binary-encoded risk parameters and costs of exponentially large numerical magnitude. The algorithm solves a finite family of clipped logarithmic contractions, distinguishing supports of nonnegative super-eigenvectors from their safe complements, and then patches certificates by level. It produces finite-horizon bounds uniform over history-dependent opponents. This strengthens the preceding full-support-initial-law spectral result [S2] to the individually initialized criterion of [CGGZ].

## 1. Setting and statement

There are n≥1 states, finite nonempty actions A_i for Min and B_i for Max, and rational transition probabilities p_{ij}^{ab} with sum over j equal to one. Each realized transition has rational cost c_{ij}^{ab}. Rational risk parameter θ>0 is given in binary. Put u_{ij}^{ab}=θ c_{ij}^{ab}, and U=max(1,max|u_{ij}^{ab}|). Players choose independent actions conditional on the full observed history; stationary policies are independently mixed action distributions at each state. The convention is perfect observation of the state and past realized actions. Put
\[
 K^{\mu\nu}_{ij}=\sum_{a,b}\mu_i(a)\nu_i(b)p_{ij}^{ab}e^{u_{ij}^{ab}},\qquad
 F_i(y)=\operatorname{val}_{a,b}\left[\sum_j p_{ij}^{ab}e^{u_{ij}^{ab}}y_j\right]
 \quad(y\ge0),
\]
where val is Min-row/Max-column finite matrix-game value. The operator F is continuous, monotone and positively homogeneous; e^{-U}1≤F(1)≤e^U1. Finite-horizon dynamic programming for expected exponential total cost gives F^T(1) as value. The analogous one-player formulas hold when one stationary policy is fixed.

Define
\[
 C_T(i;\pi,\sigma)=\theta^{-1}T^{-1}\log\mathbb E_i^{\pi,\sigma}
       \exp\left(\sum_{t=0}^{T-1}u_{X_t X_{t+1}}^{a_tb_t}\right).
\]
The source [CGGZ, Assumption 3.1 and Proposition 3.1] assumes that every pure stationary policy pair is irreducible. We do not assume this or any alternative mixing condition.

**Theorem A (unconditional).** There exist numbers \ell_i∈[-U,U] such that the upper and lower zero-sum infinite-horizon values are \ell_i/θ, for either limsup or liminf of C_T. A single stationary Min policy assures limsup C_T≤\ell_i/θ for every start i and every opposing behavioral policy. For each ε>0 a single stationary Max policy assures liminf C_T≥\ell_i/θ−ε simultaneously, against every behavioral Min. Exact simultaneous stationary optimality of Max in general is impossible, even with two states and integer costs.

**Theorem B (conditional computational).** Assume [OAI, Theorem 8] in the polynomial-bit evaluation-oracle form used in [S1,S2]: an explicitly presented sup-norm contraction of a rational box, with polynomial-time approximate evaluation and Lipschitz factor strictly less than one, can be approximately solved in a number of arithmetic operations and bit complexity polynomial in its description length, the logarithm of the reciprocal contraction gap, the required precision bits and the box-scale bits. Then given binary rational input as above and ε=2^{-k}, k≥0, a deterministic algorithm polynomial in input bit length and k computes all \ell_i/θ to error ε and rational stationary policies (μ,ν) satisfying Theorem A's bounds with error ε on both sides. More strongly it returns rational logarithmic scales for finite-horizon bounds:
\[
 C_T(i;\mu,\sigma)\le \ell_i/\theta+\epsilon+A_i/(\theta T),\qquad
 C_T(i;\pi,\nu)\ge \ell_i/\theta-\epsilon-B_i/(\theta T)
\]
where A_i,B_i≥0 have polynomial bit lengths and hold for every integer T≥1 and arbitrary behavioral opponents. The numerical sizes of A_i,B_i need not be polynomial. The algorithm does not claim exact comparison of arbitrary transcendental entropic values.

Only Theorem B uses [OAI]. We recall the precise earlier inputs to make the extension transparent.

## 2. Supporting facts from the preceding companions

The global statement [S2] applies to any nonempty invariant subset whose reduced action sets keep all transitions in that subset, including a singleton action set for either player. If G is the corresponding nonnegative homogeneous map with row sums in [e^{-U},e^U], let r(G) denote its global growth:
\[
 r(G)=\lim_{T\to\infty}\|G^T(1)\|_\infty^{1/T}.
\tag{1}
\]
The limit exists and is positive, there is a nonnegative eigenvector h with max coordinate one, and there is a mixed stationary spectral saddle
\[
 \rho(K^{\mu_*,\nu})\le r(G)\le \rho(K^{\mu,\nu_*})
 \quad\text{for every stationary pair }\mu,\nu .
\tag{2}
\]
In particular the fixed-Min one-player max growth is its maximum stationary spectral radius; the fixed-Max one-player min growth is its minimum stationary spectral radius. The analogous one-player map has a nonnegative eigenvector for its own global growth. For clarity, these statements follow by adding κJ to every stationary matrix (equivalently G_κ(y)=G(y)+κΣy·1), applying Brouwer on the normalized positive cone and choosing the local saddle at the resulting strictly positive eigenvector, and then taking a convergent subsequence of stationary policies and maximum-normalized eigenvectors as κ↓0. Monotonicity sandwiching G^T between its nonnegative limiting eigenvector and the positive eigenvector of G_κ gives (1). The safe-subgame version satisfies the same hypotheses.

The quantitative perturbation input [S2] is uniform for all stationary matrices. If entries of A are between 0 and M=e^U, B=A+κJ and κ≤1, determinant subtraction row by row gives
\[
 0\le(\rho(B)-\rho(A))^n\le n!\,n\,\kappa\,[(n+1)(M+1)]^{n-1}.
\tag{3}
\]
Indeed \rho(B)≤n(M+1); subtract the determinants at \rho(B), bounding each term in the telescoping expansion, and then factor det(\rho(B)I−A) using the eigenvalues of A. Every factor has modulus at least \rho(B)−\rho(A). Here \rho(A)≥e^{-U} by the row sum bound. For any dyadic \eta=2^{-s}≤1/16 the integer
\[
 D=n(4\lceil U\rceil+8\lceil\log_2(n+1)\rceil+4s+10)
\tag{4}
\]
is more than sufficient for κ=e^{-D} to ensure 0≤logρ(B)−logρ(A)≤η. Consequently 0≤log r(G_κ)−log r(G)≤η by (2). The strictly positive maximum-normalized eigenvector of G_κ has logarithmic span at most U+D+n+1: its smallest coordinate is at least κ/r(G_κ), and r(G_κ)≤e^U+nκ. The scale D is stored in binary, not the potentially exponentially short real κ.

We use one conditional algorithmic input from [S1,S2]. Given explicit finite positive local matrices specified by their entry logarithms to certified precision (some logarithms can be large numerical values), approximate the log of their positive matrix-game value and produce rational mixed policies with local multiplicative guarantee e^{±η} at polynomial binary cost. Here entries are sums of positive exponentials, e.g. \sum_j p^{ab}_{ij}e^{u_{ij}^{ab}+x_j}, with nonzero terms and log entries computable by subtracting a maximum exponent before evaluating. For reference, the key argument for general positive matrices is to test a log threshold t by lower dyadic approximation to \min(C,e^{-t}M_{ab}) with error ζ, where C≥64(|A|+1)/δ and ζ≤δ/64. If the approximate value v≤2, a minimizing optimal mixture assigns total mass at most 2|A|/(C−ζ) to rows touching the cap. Delete these rows and renormalize. Every remaining entry differs from its lower approximation by at most ζ, so the true scaled Min guarantee is at most (v+ζ)/(1−2|A|/(C−ζ))≤v+δ/4. The approximate Max guarantee remains a valid lower bound because all entries were rounded down. Bisecting log thresholds and returning policies at the final upper threshold gives arbitrary additive log-value and log-policy error at polynomial bits. Clipped exponentials require no expansion of enormous e^{u} and only rational LP of polynomial input size is used.

In particular, conditional on [OAI], given any safe subgame and any log accuracy δ, [S2] applied to its positive regularization returns a rational stationary Min policy and a rational log vector z (z_i finite) such that
\[
 \sum_j K_{ij}^{\mu b} e^{z_j}\le e^{\log r(G)+2\delta}e^{z_i}
 \quad\text{for every pure Max action }b.
\tag{5}
\]
This is the local upper certificate of [S2, proof of Theorem B, Equations (26)–(29)], not merely a stationary spectral inequality. To recall its computational source: solve x=f_\kappa((1−α)x) to dyadic accuracy, with f_\kappa(x)=log G_\kappa(e^x), by a tiny positive discount α and the [OAI] contraction theorem; compare against a shifted positive eigenlog vector whose span is bounded by (4). Recover local Min policies by the positive matrix oracle. The original K is entrywise bounded by its positive regularization, so (5) follows without needing to subtract a positive lower policy guarantee. Constants can be made smaller at will by requesting additional precision bits. These facts apply with θ=1 and transition costs u, since δ here is in log units, not cost units.

## 3. Exact statewise support criterion

For λ>0 define
\[
 H(\lambda)=\bigcup\left\{\operatorname{supp}h:\ h\ge0,\ F(h)\ge\lambda h\right\}.
\tag{6}
\]
Include h=0. Since there are finitely many states, a finite collection of such h attains the union. Their componentwise maximum is also a super-eigenvector by monotonicity. Thus there is a witness h with support exactly H(\lambda); empty support poses no problem. H is decreasing in λ. For any witness h, choose a local stationary maximizing mixture at h. For every behavioral Min policy the conditional one-step expectation inequality iterates to
\[
 \mathbb E_i e^{\sum_{t<T}u}h_{X_T}\ge \lambda^T h_i .
\tag{7}
\]
For h_i>0, the expectation without terminal weight is at least \lambda^T h_i/\max h. This proves the lower rate log λ on H(\lambda), against arbitrary history.

Let C=H(\lambda)^c. For a maximal-support witness h, F_i(h)=0 for every i∈C. Otherwise increase h_i from zero to any positive number at most F_i(h)/λ, leaving all other coordinates unchanged; monotonicity preserves the super-eigenvector inequalities, a contradiction. The local matrix at h is nonnegative. If its minimax value is zero, any optimal Min mixture has each column expectation zero. Therefore each row with positive mixture mass has all entries zero. Because h is strictly positive on H and every e^u>0, at least one pure Min action at i has all transition probabilities into H zero for every Max action. Call these actions safe for C. We may restrict Min to all safe actions and retain every Max action, obtaining a stochastic subgame G_C on C. If C is empty none is needed.

**Lemma 1.** If C≠∅ then r(G_C)≤λ.

Proof. Suppose the contrary. Take a nonnegative eigenvector g of G_C at r_C>λ, maximum one, and its local stationary Max choices on C. Mix each such choice with a sufficiently small positive fraction of the uniform distribution over all Max actions at that state. All Max actions now have positive probabilities and the safe row scores are still at least (1−δ)r_C g_i≥λg_i. If H is empty, g itself contradicts maximality.

Otherwise extend g by zero to H, h by its original zero values on C, and consider w=Mh+g for a large scale M. At every state in H, monotonicity gives F_i(w)≥M F_i(h)≥λw_i. On C with g_i>0, every unsafe Min row has some transition into H under some Max action. That action has strictly positive probability in the modified maximizing mixture, so for all sufficiently large M its contribution alone is at least λg_i. There are only finitely many rows. Safe rows still have the preceding lower guarantee and remaining zero coordinates require no inequality beyond nonnegativity. Thus F(w)≥λw, with strictly larger support than H, a contradiction. ∎

With (1)–(2), there exists a stationary Min policy in C that keeps the chain in C against every opponent and assures the upper exponential rate logλ there. More precisely the one-player fixed-Min max norm growth is at most λ and gives the upper bound against arbitrary histories by finite-horizon dynamic programming.

Set
\[
 \ell_i=\sup\{\log\lambda : i\in H(\lambda)\}.
\tag{8}
\]
Since 1 is a super-eigenvector for λ=e^{-U}, \ell_i≥−U. A nonzero super-eigenvector can have λ≤e^U by evaluating its maximum coordinate, so \ell_i≤U. If logλ<\ell_i then i∈H(λ) by monotonicity and the definition of supremum. If logλ>\ell_i then i∉H(λ). Equality need not be decided. Thus (7) and Lemma 1 guarantee statewise lower rates arbitrarily close to \ell_i and upper rates arbitrarily close to \ell_i. In particular
\[
 \sup_\sigma\inf_\pi \liminf C_T(i;\pi,\sigma)
 =\inf_\pi\sup_\sigma \limsup C_T(i;\pi,\sigma)=\ell_i/\theta.
\tag{9}
\]
The reversed liminf/limsup variants lie between the same two bounds and coincide as well.

## 4. Simultaneous exact minimizing policy, and obstruction on the other side

Write the distinct values in increasing order \ell^{(1)}<...<\ell^{(m)}; let T_j be the set attaining \ell^{(j)}, and L_j=\bigcup_{k≤j}T_k. For every sufficiently small τ>0, L_j=H(e^{\ell^{(j)}+τ})^c. Its safe subgame is independent of τ, and Lemma 1 implies its norm-growth radius is ≤e^{\ell^{(j)}+τ}; taking τ↓0 gives ≤e^{\ell^{(j)}}. Choose an exact stationary spectral-optimal Min policy μ^{(j)} inside L_j by (2), and define μ globally to coincide with μ^{(j)} on the tier T_j alone.

For any stationary Max policy the rows for tier T_j have no transitions outside L_j. Hence the stationary matrix ordered by increasing tiers is lower block triangular. Its diagonal block on T_j is a principal submatrix of the whole L_j matrix for μ^{(j)} and the same Max choices there, with radius ≤e^{\ell^{(j)}} by monotonicity of the nonnegative matrix spectral radius. The restriction of the global fixed-Min game to any L_j is invariant, and for every stationary Max its matrix radius is at most e^{\ell^{(j)}}. Applying the one-player version of (1)–(2) on that set gives the identical upper growth bound against arbitrary history-dependent Max. This proves exact simultaneous stationary optimality for Min.

For Max, fix small ε'>0 in log units, and choose strictly increasing real thresholds a_j<\ell^{(j)} sufficiently close to each value so that H(e^{a_j}) is exactly H_j=\bigcup_{k≥j}T_k and a_j≥\ell^{(j)}−ε'. Choose maximal-support super-eigenvectors h^{(j)} for these thresholds and their local stationary maximizing policies ν^{(j)}. Use ν^{(j)} only on T_j. In descending order construct nonnegative witnesses g_j supported on H_j: g_m=h^{(m)}, and
\[
 g_j=\max\{h^{(j)},s_j g_{j+1}\},
 \qquad s_j>0\ \text{large enough that }s_jg_{j+1}\ge h^{(j)}
       \text{ on }H_{j+1}.
\tag{10}
\]
On T_j, g_j=h^{(j)} and all left sides under the fixed chosen Max rows increase, preserving threshold e^{a_j}. On H_{j+1}, g_j=s_jg_{j+1}; the inductive inequalities persist at the weaker threshold, since a_{j+1}>a_j. Zero coordinates require nothing. Thus the patched policy satisfies (7) with g_j and e^{a_j} for each start in T_j. Taking ε'=θε proves Theorem A.

Exact stationary Max optimality cannot be claimed. Take U=2, θ=1, two states i and H, H absorbing with cost 2. At i the actions of Min are A and B, and those of Max are b_1 and b_2. The four outcomes are
\[
\begin{array}{c|cc}
&b_1&b_2\\\hline
 A&(i,1)&(i,0)\\
 B&(i,0)&(H,0)
\end{array}
\]
where each ordered pair gives next state and cost. Min always choosing A guarantees rate≤1. For any 0<η<1, fixed Max mixing positive, sufficiently small weight q on b_2 gives (1−q)e+q≥e^{1−η}. Choose h_i=1 and h_H sufficiently large that (1−q)+q h_H≥e^{1−η}; state H satisfies its own super-eigenvector inequality. Equation (7) proves rate≥1−η, hence value at i equals 1. But if a stationary Max has q=0, Min chooses B forever and rate=0; if q>0, Min chooses A forever and rate log((1−q)e+q)<1. There is no exact stationary maximizing guarantee at i.

## 5. Quantitative bounded-log witness on the high set

Choose an integer L≥1 of polynomial binary length (for example total bit length of an explicit input encoding plus n and all action counts) such that the least nonzero transition probability is ≥2^{-L} and every local Max action count is ≤2^L. Let a real rational tested log threshold t∈[-U−1,U+1], and dyadic 0<Δ≤1/16. Define
\[
 H^+=H(e^{t+\Delta}),\qquad C^-=H(e^{t-\Delta})^c .
\tag{11}
\]
Both sets may be empty.

Take a maximal-support witness h for H^+ and its local stationary Max choices. At each state mix the Max choice with uniform action distribution in dyadic proportion δ=Δ/8. The fixed mixture guarantees all Min row scores at h at least (1−δ)e^{t+Δ} h_i≥e^{t+3Δ/4} h_i, since log(1−δ)≥−2δ. Every positive transition coefficient
\[
 W^a_{ij}=\sum_b \nu_i(b)p_{ij}^{ab}e^{u_{ij}^{ab}}
\]
is at least δ·2^{-2L}e^{-U}. Let the integer
\[
 Q=2\lceil U\rceil+2L+\lceil\log_2(1/\delta)\rceil+10.
\tag{12}
\]
This exceeds log(e^{t+3Δ/4}/\min\{W^a_{ij}:W^a_{ij}>0\}). The log bound is uniform over all rows and states.

Sort the positive coordinates of h by their logarithms. If an adjacent gap exceeds Q, multiply the lower group of positive coordinates by the factor that reduces this gap to Q. Leave all upper and all zero coordinates untouched. For an upper state the right side of the required inequalities stays fixed and the left increases. For a lower state and any fixed Min row, either it has no positive-coefficient transition to an upper positive state, in which case all nonzero left summands scale by the same factor as the right, or it has one such transition. In the latter case that term alone is at least e^{t+3Δ/4} times the new lower coordinate because the post-change ratio is ≥e^Q. Thus every local row inequality is preserved. The other adjacent gaps are unchanged. After at most n−1 operations and maximum-normalization there is a witness with exactly H^+ support and
\[
 e^{-nQ}\le h_i\le1\quad (i∈H^+),\qquad
 F(h)\ge e^{t+3\Delta/4}h.
\tag{13}
\]
There is no lower bound claimed on the zero coordinates. This argument does not need to compute the initial real witness or its original values.

For the low set C^-, Lemma 1 gives a safe subgame with r≤e^{t−Δ}. Regularize it with κ=e^{-D} as (4) for log error at most Δ/4. Its positive maximum-normalized eigenvector b admits
\[
 G_{C^-}(b)\le e^{t-3\Delta/4}b,\qquad
 e^{-(U+D+n+1)}\le b_i\le1 .
\tag{14}
\]
We may take D with n as the full-state dimension, which only increases the safety margin in (3); alternatively compute the maximum across all dimensions ≤n. The same bounds work if only one state remains. If either set is empty, its witness and associated inequalities are vacuous.

## 6. Clipped-logarithmic contraction separating value levels

Choose an integer B≥max(nQ,U+D+n+1,2U+\log_2(64/Δ)+10,1), R=4B+4 and a positive dyadic α≤Δ/(16R), within a factor of two of this upper bound. All their binary lengths are polynomial in the original input and log(1/Δ). On [-R,0]^n consider
\[
 f(x)=\log F(e^x),\qquad
 T_t(x)=\operatorname{clip}_{[-R,0]}\big(f((1-\alpha)x)-t\mathbf1\big).
\tag{15}
\]
Here f is coordinatewise log, is finite by nonzero transition rows, monotone and nonexpansive for the sup norm from the homogeneity of F. Therefore T_t is a contraction with ratio at most 1−α. It is polynomial-bit evaluable to arbitrary precision by the positive local matrix oracle in §2; the clip is 1-Lipschitz. Affine normalization of the box to a unit box divides required precision by R and leaves the contraction gap unchanged. Conditional on [OAI], find its unique fixed point x* to unscaled accuracy τ≤Δ/64 in polynomial bit time, with rational output xhat clipped to the domain if necessary.

We prove a uniform separation:
\[
 x_i^*\ge-B\ (i∈H^+),\qquad
 x_i^*\le-R+B\ (i∈C^-).
\tag{16}
\]
For the first inequality take x_i=log h_i on H^+ from (13) and x_i=−R elsewhere. These lie in the box. Because x≤0, (1−α)x≥x and e^x≥h. Consequently f_i((1−α)x)−t≥x_i+3Δ/4 on H^+. On the remaining coordinates the lower clip already implies T_i(x)≥x_i. Hence T_t(x)≥x. By monotonicity and convergence of contraction iterations x*≥x, proving the first inequality.

For the second, put x_i=−R+B+log b_i on C^- from (14) and x_i=0 elsewhere. All lie in [-R,0]. Min has safe rows on C^-, so the one-player row upper bound from its local minimizing choice in (14), together with homogeneity, proves f_i(x)≤t−3Δ/4+x_i for i∈C^-. Nonexpansiveness gives f_i((1−α)x)≤f_i(x)+αR. Since αR≤Δ/16, upper/lower clipping still gives T_i(x)≤x_i. Elsewhere that follows from x_i=0. Now iterate downward to x*, obtaining (16).

Use xhat_i≥−R/2 as the high label and xhat_i<−R/2 as the low label. By (16) and τ≪B, a high label cannot be in C^-, so \ell_i≥t−Δ. A low label cannot be in H^+, so \ell_i≤t+Δ. For each state separately initialize [l,h]=[-U,U] and bisect using its midpoint t. A high label allows l←max(l,t−Δ); low allows h←min(h,t+Δ). Each new interval contains the true \ell_i and has width at most half the previous plus Δ. In O(log(U/Δ)+1) iterations the width is at most 4Δ, and its rational midpoint is within 2Δ of \ell_i. This is polynomial in binary input length; we may use n separate searches. Bounds do not require exact classification at t=\ell_i. In particular arbitrary absolute precision in log units is obtained by making Δ a sufficiently small dyadic number. Conversion to cost units divides by the given positive rational θ.

## 7. Rational stationary strategy reconstruction with finite-horizon guarantees

The preceding value algorithm does not alone extract jointly near-optimal policies. We now prove that both can be returned with explicit certificates, using only the same polynomial-bit inputs.

Given cost tolerance ε=2^{-k}, choose positive dyadic γ≤min(1/64,θε/64), within a factor of two of its upper bound. Choose dyadic d with γ/(32n)<d≤γ/(16n), and put Δ=d/64 and e_0=d/64. All choices have polynomial precision bits. Obtain \hat\ell_i with |\hat\ell_i-\ell_i|≤e_0 by §6, e.g. run the bisection there with gap e_0/4. Sort these estimates. Group consecutive estimates in a tier if the consecutive difference is at most d, ending a tier when the next gap exceeds d. There are m≤n increasing tiers T_j. The true diameter within a tier is ≤(n−1)d+2e_0, and each successive distinct-tier true gap is >d−2e_0. Write cumulative sets
\[
 L_j=\bigcup_{k≤j}T_k,\quad H_j=\bigcup_{k≥j}T_k,\qquad
 a_j=\min_{i∈T_j}\hat\ell_i-d/4,\quad
 b_j=\max_{i∈T_j}\hat\ell_i+d/4.
\tag{17}
\]
Each sequence of thresholds strictly increases. They are separated from every actual state value by more than d/8, because estimation error is at most e_0 and the gaps exceed d. Consequently (6),(8) imply the *exact* identities
\[
 H(e^{a_j+\Delta})=H(e^{a_j-\Delta})=H_j,\qquad
 H(e^{b_j+\Delta})^c=H(e^{b_j-\Delta})^c=L_j .
\tag{18}
\]
The same equalities hold at the central thresholds. In particular safe Min actions on L_j are nonempty and found by inspecting which transition probabilities vanish, including all actions and all destination states. All thresholds remain within [-U−1,U+1].

### 7.1 Minimizer

For each L_j apply the safe-subgame algorithm (5) with requested log precision δ=Δ. Lemma 1 at e^{b_j} gives r≤e^{b_j}. Obtain rational stationary μ^{(j)} and a rational finite log vector z^{(j)} on L_j, with positive h^{(j)}=e^{z^{(j)}} satisfying
\[
 \sum_k K_{ik}^{\mu^{(j)}\,b} h^{(j)}_k\le e^{b_j+2\Delta} h^{(j)}_i
 \quad (i∈L_j)
\tag{19}
\]
against every pure Max action, where all transitions stay in L_j. Define the returned μ to equal μ^{(j)} on T_j only.

In increasing tier order define a positive g_j on L_j: g_1=h^{(1)}; preserve h^{(j)} on the new tier T_j and replace the old coordinates in L_{j−1} by s_j g_{j−1} with
\[
 \log s_j=\min\left(0,\min_{i∈L_{j-1}}\{z_i^{(j)}-\log(g_{j-1,i})\}\right).
\]
Thus on old coordinates the replacement is no greater than h^{(j)}, and on new coordinates it is unchanged. Equation (19) on the new tier continues to hold by monotonicity with the same right side. On older tiers the fixed choices of Min already keep the process in L_{j−1}, and scaling preserves the previous inequalities at threshold e^{b_{j-1}+2Δ}≤e^{b_j+2Δ}. Thus for all i∈L_j, under the final patched policy μ, the inequality (19) holds with g_j instead. Taking arbitrary Max history and iterating conditional expectations gives
\[
 C_T(i;\mu,\sigma)\le (b_j+2\Delta)/\theta+
             \operatorname{span}_{L_j}(\log g_j)/(\theta T)
 \quad(i∈T_j).
\tag{20}
\]
Every component log g_j is computed by additions, comparisons and minima of rational logarithmic scales, with polynomial bit lengths. The recursion has at most n stages; any sum of polynomially many such rational numbers has polynomial bit length. For the present tiers, b_j+2Δ−\ell_i≤(n−1)d+e_0+d/4+2Δ<γ≤θε. This proves the simultaneous upper bound.

### 7.2 Maximizer

For each threshold a_j solve (15) for its rational fixed-point approximation xhat, with τ≤Δ/64. Here both sets in (16) are precisely H_j and its complement by (18). Thus
\[
 \hat x_i\ge-B-\tau\ (i∈H_j),\qquad
 \hat x_i\le-3B-4+\tau\ (i∉H_j).
\tag{21}
\]
By the contraction inequality the residual has norm ≤2τ. On H_j the lower clip is inactive at T_{a_j}(\hat x)_i, since this clipped value is at least −B−3τ>−R. An inactive lower clip implies the unclipped argument is at least the clipped value (upper clipping can only lower it). Consequently
\[
 f_i((1-\alpha)\hat x)-a_j\ge\hat x_i-2\tau
 \quad(i∈H_j).
\]
Put Y_i=e^{(1−α)\hat x_i}. Since all xhat_i≥−R, the log ratio F_i(Y)/Y_i is at least a_j−αR−2τ≥a_j−3Δ/32. The local positive matrix oracle of §2 returns a rational Max mixture ν^{(j)} on each such state whose log guarantee loses at most Δ/32; hence it guarantees ≥e^{a_j−Δ/8}Y_i against each Min row when using the full vector Y.

Now truncate Y to zero outside H_j, calling the resulting vector h^{(j)}. For each i∈H_j the loss in any row score divided by Y_i is at most e^U\max_{k∉H_j}Y_k/Y_i (zero if there are no such k). By (21), α≤1/2, τ≤Δ/64 and R=4B+4, this is at most
\[
 \exp(U+(1-\alpha)(-2B-4+2\tau))\le\exp(U-B-1)\le e^{a_j}\Delta/64 .
\tag{22}
\]
The final inequality uses a_j≥−U−1 and the definition of B in §6; log_2(64/Δ)≥log(64/Δ). Thus for the truncated vector the same Max choices guarantee
\[
 \sum_k K_{ik}^{a\,\nu^{(j)}}h^{(j)}_k
 \ge (e^{-\Delta/8}-\Delta/64)e^{a_j}h^{(j)}_i
 \ge e^{a_j-\Delta}h^{(j)}_i
 \quad(i∈H_j)
\tag{23}
\]
for every pure Min row a. The last elementary inequality follows, for example, by integrating e^{-s} from Δ/8 to Δ: the difference e^{-Δ/8}−e^{-Δ}≥(7Δ/8)e^{-Δ}>Δ/64 for Δ≤1/16. All finite logarithms of h^{(j)} are rational; zeros are represented symbolically.

Define final ν to equal ν^{(j)} on T_j only. Patch h^{(j)} in descending order as in (10): let g_m=h^{(m)} and g_j=max(h^{(j)},s_jg_{j+1}), with
\[
 \log s_j=\max\left(0,\max_{i∈H_{j+1}}
        \{\log h_i^{(j)}-\log g_{j+1,i}\}\right).
\]
The zero entries outside the relevant supports cause no undefined logarithms in this formula: it involves only H_{j+1}. For T_j the new g remains h^{(j)} on its own tier and other entries only increase. For H_{j+1} the new coordinate equals s_jg_{j+1}, previous row inequalities are preserved at the weaker threshold e^{a_j−Δ}≤e^{a_{j+1}−Δ}, and outside H_j the required lower inequality is trivial. Thus the rational stationary Max choices and patched g_j satisfy (23) on their respective support sets, against every Min row. Iterating conditional expectations gives, for every i∈T_j and arbitrary history-dependent Min,
\[
 C_T(i;\pi,\nu)\ge(a_j-\Delta)/\theta
             -\operatorname{span}_{H_j}(\log g_j)/(\theta T).
\tag{24}
\]
Here \max g_j is realized inside H_j, so truncation creates no problem in using the terminal weight for a lower expectation bound. The finite logarithms after patching are rational and polynomial-bit as before. Finally \ell_i−(a_j−Δ)≤(n−1)d+e_0+d/4+Δ<γ≤θε.

There are at most n local subgame calls for Min, at most n clipped contraction calls and at most n sets of polynomially many local matrix LPs for Max, in addition to the value bisections. All accuracies, contraction factors, box lengths, scaled log arguments, rational LP sizes and scales used in the patches are polynomial-bit. All displayed lower and upper guarantees hold for all histories, not merely stationary opponents, because the weights telescope in conditional expectations after fixing the chosen stationary policy. The coefficient A_i in Theorem B is the rational logarithmic span in (20), and B_i the span in (24). This proves Theorem B.

## 8. Scope and references

The full-support aggregate criterion in [S2] is log of the initial-distribution expectation, not the mean of statewise logs. Its scalar rate need not describe the individual states. Here thresholds of maximal-support super-eigenvectors and their safe complements handle genuinely different statewise values. The obstruction in §4 identifies a stronger stationary guarantee on the minimizing side than on the maximizing side. The computational input is explicitly conditional on [OAI]; unconditional existence and the stationary asymmetry do not use it.

[CGGZ] Fang Chen, Xianping Guo, Xin Guo, Junyu Zhang, *Algorithms for zero-sum stochastic games with the risk-sensitive average criterion*, arXiv:2505.04546v1, May 2025, https://arxiv.org/pdf/2505.04546v1 . Assumption 3.1 and Proposition 3.1 give the stationary saddle under every-policy irreducibility; Theorems 3.1 and 4.1 give approximation algorithms under source hypotheses.

[S1] B. Stone, *Polynomial-bit value approximation and stationary near-optimal play in concurrent risk-sensitive stochastic games: All positive risk parameters under the standard every-policy irreducibility condition*, January 1, 2027, https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Theoretical-Computer-Science/ChenGuoGuoZhang-EntropicConcurrentGames-AllRiskParameters-PolynomialBitValueStationarySaddle-20270101 . Explicit positive matrix-game log oracle, discounted log bias approximation and rational policies.

[S2] B. Stone, *Concurrent entropic stochastic games: Global spectral saddle and full-support initial laws without irreducibility*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/9fc5489103fb1dabf6419cf7958013027007220f/Theoretical-Computer-Science/ChenGuoGuoZhang-ConcurrentEntropicGames-GlobalSpectralSaddle-NoIrreducibility-20270101 . Global growth and spectral saddle via positive regularization, one-player growth, uniform determinant perturbation, and rational regularized upper certificate imported in §2.

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, §8, Thm 8, actual PDF p.38, https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . Conditional maximum-norm contraction theorem.

[P] X. Peng, *Polynomial-time value approximation and near-optimal play in concurrent stochastic games*, Hexagon 2612.02437v1, https://hexagonmath.org/pdf/2612.02437v1 . Adjacent additive concurrent model with tiny discount, distinct objective.

Classical positive-cone and nonnegative matrix spectral theory, stationary spectral bounds and finite-horizon dynamic programming are antecedents. The specific maximal high-support/safe-complement criterion, bounded-log certificate compression, clipped-contraction classification, and joint rational stationary level patching are the present structural and computational argument. No claim is made about an exact stationary maximizing policy where none exists, state-independent values, or exact symbolic transcendental comparison.
