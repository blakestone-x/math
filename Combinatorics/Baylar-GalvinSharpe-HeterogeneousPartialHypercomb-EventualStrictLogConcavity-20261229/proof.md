# Uniform eventual strict log-concavity for arbitrary partial hypercombs with heterogeneous bounded weights

Candidate December 29, 2026. Source Lale Baylar, *Real-Rootedness via Pendant Extensions and Clique Graphs*, arXiv:2612.40931v1, https://arxiv.org/html/2612.40931v1, §7 and conclusion identify arbitrary partial hypercombs (selective pendant attachments) as a natural open direction; the source methods require uniform attachment patterns or no vertex in three hyperedges. Galvin–Sharpe, *Independent set sequence of some linear hypertrees*, AJC94(1) (2026) 93–121, Question1.10, asks more generally for unimodality of linear (uniform) hypertrees and full-comb central gap. Exact mandatory prior aiXiv.260910.000002v1.0, September 10 2026, proves eventual strict LC for every fixed full weighted uniform comb, using Fourier-interpolant J0,J2 positivity. Our independently audited full-weight uniform threshold and equal-small-weight asymptotic packets concern all teeth present, not arbitrary patterns. The theorem here gives uniform eventual strict LC across all partial patterns, even heterogeneous bounded weights, by 1D path activity contraction and conditional private-factor damping. This is a substantial restricted theorem for the partial-comb direction, NOT a proof of all-length unimodality/LC for partial combs or arbitrary hypertrees and not a real-rootedness theorem. Direct internal recursive subtree checks in Combinatorics (1214 entries), Discrete-Mathematics (609), Graph-Theory (2760), science full tree (4063), as well as note search, found no Baylar/partial-comb exact result. Prior topical conventional gate clear preliminary (Baylar only selective cases, Galvin–Sharpe and aiXiv full comb); exact WRS and other direct gates pending. No first-priority claim before dual audits.

## Theorem

Fix constants 0<c<=C<∞. Consider a path of n+1 spine vertices v_0,...,v_n, n>=1, with one private weighted choice of weight s_e∈[c,C] on each spine edge e, interpreted as a single private vertex with that positive weight. At each spine vertex independently either attach no tooth or attach one tooth with a private weighted choice of weight t_i∈[c,C]. The spine vertices have weight 1. A strong independent set may select at most one vertex in each spine hyperedge (its two incident vertices and its private vertex) and at most one vertex in each present tooth (its spine vertex and its private vertex). Define the independence polynomial P_n(x) as the sum of x^{|I|} times the product of its selected weights.

There exists N(c,C)<∞ such that whenever n≥N(c,C), for EVERY pattern of present teeth, and EVERY set of weights in [c,C], P_n has all positive coefficients of degrees 0..d_n, d_n=n+number of present teeth, and satisfies
 [x^k]P_n squared > [x^{k−1}]P_n [x^{k+1}]P_n
 for every 1<=k<d_n.
For integer s_e>=1,t_i>=1, a private weight means that many distinct private vertices within the corresponding hyperedge. At any fixed uniformity ℓ>=3, taking s_e=ℓ−2 and t_i=ℓ−1 proves strict log-concavity eventually uniformly over EVERY partial tooth attachment pattern of the n-edge uniform hyperpath. The result also covers bounded heterogeneous positive integer edge/tooth sizes. No effective N(c,C), no weights with unbounded ratio, or all n claim.

## 1. Exact hard-core decomposition

Write d_i for the number of incident spine edges (1 at endpoints, 2 elsewhere), ε_i∈{0,1} for tooth presence. The private-only polynomial is
 B_n(x)=∏_{e}(1+s_e x) ∏_{i:ε_i=1}(1+t_i x)
of degree d_n=n+Σ_i ε_i. For a selected set J of spine vertices, J must be an independent set of the ordinary path. Given J, each edge incident to a chosen vertex and each tooth at a chosen vertex is blocked; among all other private factors one may independently choose zero or one private vertex. Thus exactly
 P_n(x)=B_n(x) Z_n(z_0(x),...,z_n(x)),
 z_i(x)=x / [∏_{e∋i}(1+s_e x) ·(1+t_i x)^{ε_i}],
 Z_n(z)=Σ_{J independent path}∏_{i∈J} z_i.
This is an identity of polynomials after cancellation. For independent J, its sets of incident spine edges are pairwise disjoint, as are its own teeth. Each chosen vertex blocks at least one spine edge, so no J-term has degree exceeding d_n: its degree is d_n−Σ_{i∈J}(d_i+ε_i)+|J|<=d_n. The private-only term gives positive coefficients at all degrees 0..d_n, hence exact degree and positivity.

## 2. Uniform analytic ratio lemma

We give a reusable elementary lemma. If path activities z_i(θ) are analytic on a fixed complex disk |θ|<=δ_0, take values z_i(0) in [0,M] for fixed M, and uniformly satisfy |z_i(θ)−z_i(0)|<=D V|θ| with 0<V<=1 and fixed D, then for a smaller common disk |θ|<=δ, the path partition ratios admit analytic log branches w_i(θ), with
 w_{−1}=0, w_i(θ)=log(1+z_i(θ)e^{-w_{i−1}(θ)}),
 |w_i(θ)−w_i(0)|<=K V|θ|
uniformly in length, i, and sequence. Here Z_n=∏_{i=0}^n exp(w_i), from the classical path recurrence Z_i=Z_{i−1}+z_i Z_{i−2}, with empty-path Z_{−1}=Z_{−2}=1. At real center 0, every w_i∈[0,log(1+M)]. The analytic map f(z,w)=log(1+z e^{-w}) is defined using the principal branch on a common neighborhood of the compact real rectangle z∈[0,M], w∈[0,log(1+M)], since the argument is >=1 along the real rectangle. On that rectangle |∂_w f|= z e^{-w}/(1+z e^{-w}) ≤ M/(1+M)<1. By compactness and continuity choose a uniform neighborhood where this derivative is ≤q<1, and |∂_z f|≤K_0. A small uniform radius ensures the straight complex interpolation from each center lies in that neighborhood. Induction yields
 |w_i(θ)−w_i(0)| ≤ q |w_{i−1}(θ)−w_{i−1}(0)| + K_0 D V|θ|
 ≤ K_0D/(1−q) V|θ|.
Choose δ small enough that this upper bound keeps all w_i in the uniform neighborhood (V<=1) and z_i within it as well. All branches are then analytic and no ratio denominators vanish. Cauchy estimates on a smaller disk show every fixed positive-order derivative of w_i is O(V), uniformly including complex θ in a still smaller disk. Hence each fixed positive-order derivative of log Z_n, locally with log defined by sum of these branches, is O(nV). If V=1 and θ=x the same lemma applies at endpoint x=0 or reversed x=0, including activities with positive real constant term.

## 3. Exact tilted cumulant and all-angle bounds

For arbitrary r>0 set V=r/(1+r)^2. For each private weight p=s_e or t_i in [c,C],
 p_r=pr/(1+pr),    p_r(1−p_r) ≍_{c,C} V.
At real r, activity z_i(r)≤M_0 uniformly (d_i≥1, so z_i≤1/c). If d_i+ε_i≥2, z_i(r)≤K V from its r/(1+cr)² upper bound. On a fixed small complex disk θ around0, normalized private factors at x=re^{iθ} satisfy
 (1+p r e^{iθ})/(1+p r)=1−p_r+p_r e^{iθ}=1+O(|θ|),
uniformly bounded away from zero. Thus for d_i+ε_i≥2, z_i(re^{iθ})−z_i(r)=O(V|θ|). For the only exceptional type, an endpoint without tooth, z_i(x)=x/(1+p x); its θ derivative at complex θ is i r e^{iθ}/(1+p r e^{iθ})²=O(V) by the same denominator bound. Hence all activities satisfy the ratio lemma uniformly. For each private factor the local log has second and third derivatives O(V) on the small disk: its derivative in θ is i p(θ), where p(θ)=p r e^{iθ}/(1+p r e^{iθ}); higher derivatives involve p(θ)(1−p(θ)), modulus O(p_r(1−p_r))=O(V). Therefore with K_n(w)=log P_n(e^w), w=log r, its derivatives of orders 2 and 3 obey
 |K_n^{(j)}(w+iθ)|≤K nV, j=2,3
uniformly on a fixed complex neighborhood (and real center). Log branch chosen via the factorization; n+1 comparable to n.

For the positive tilted measure on independent sets with probabilities proportional to their weight times r^{|I|}, the induced spine set J has path hard-core weights ∏ z_i(r). Conditional on J, the selected private factors are independent Bernoulli variables on every unblocked edge/tooth, with parameters p_r; all chosen spine vertices contribute deterministically |J|. In particular total cardinality variance D=K_n''(w)≥c_1 nV, uniformly. Indeed each spine edge is unblocked when both incident spine vertices absent. Given all other spine memberships, the conditional hard-core distribution on the two endpoints has its both-absent configuration always allowed and weight 1, with total weight at most (1+M_0)^2. Hence this event has conditional probability at least η=(1+M_0)^−2. The conditional variance of private choices summed over all unblocked edges is ≥c_2 V times their count, whose expectation is ≥η n. Together we obtain
 c_1 nV≤D≤C_1 nV.

We also obtain an all-circle characteristic damping bound without any analytic continuation beyond the small disk. Conditional on J, the cardinality characteristic function has absolute value at most exp[−c_2 V(1−cosθ) U], with U the number of unblocked spine edges: each unblocked private Bernoulli contributes modulus sqrt(1−2p_r(1−p_r)(1−cosθ))≤exp[−p_r(1−p_r)(1−cosθ)], other factors ≤1. Select a matching of at least floor((n+1)/2) disjoint spine edges, and let A_e indicate both endpoints absent. Then U≥Σ_e A_e. For h=c_2 V(1−cosθ), conditional on all memberships outside the endpoints of e,
 E[e^{-h A_e}|outside]≤1−η(1−e^{-h}).
Indicators of other matching edges are measurable in this outside sigma field. Successively removing each factor by conditioning yields
 E[exp(−h Σ_e A_e)]≤[1−η(1−e^{-h})]^{floor((n+1)/2)}.
Since 0<=h<=2c_2/4 is bounded, 1−e^{-h}≥c_3 h uniformly. With 1−cosθ≥2θ²/π² for |θ|≤π, we conclude
 |P_n(r e^{iθ})|/P_n(r)≤exp(−c_4 nV θ²), −π<=θ<=π.
All constants depend only on c,C, with no need for any density of present teeth.

## 4. All large-variance coefficient saddles are strictly LC

There is a unique positive radius r for each interior k with tilted mean K_n'(log r)=k, since all coefficients from 0 to d_n are positive, tilted variance is strictly positive, and mean ranges continuously from 0 to d_n as r ranges from 0 to ∞. For any sequence n→∞ and chosen interior k, weights and patterns, suppose N=nV→∞. Set D=K_n''≈N. For real u∈[k−1,k+1] define the real integrals
 J_j(u)=∫_{−π}^π θ^j P_n(r e^{iθ}) e^{−iuθ} dθ, j=0,2.
On |θ|≤N^{-2/5} the local log expansion from §3 gives
 log(P_n(r e^{iθ})/P_n(r))−iuθ = i(k−u)θ−Dθ²/2+O(N|θ|³).
The nonquadratic exponent is uniformly o(1), and the centered phase i(k−u)θ is also uniformly o(1). Thus the inner integral, after multiplication by θ^j, equals P_n(r) times the positive full Gaussian moment of θ^j with variance 1/D up to relative o(1): the pointwise multiplicative error is O(N^-1/5), and Gaussian truncation tail is exponentially small since D≈N. The outer actual integral is negligible relative P_n(r)N^{−(j+1)/2} by the all-angle damping (Gaussian tail at threshold N^-2/5). Both integrals are real by conjugate symmetry, hence positive uniformly for u∈[k−1,k+1] whenever N is sufficiently large. This is the same Fourier interpolation mechanism as the mandatory aiXiv prior but now uniform for arbitrary patterns. Differentiation under the compact integral gives J_0''=−J_2. The positive function r^{-u}J_0(u)/(2π) is therefore strictly log-concave on this interval (second log derivative −J_2/J_0−(J_0'/J_0)^2<0) and at integer u equals [x^u]P_n by Cauchy. This proves the three-coefficient strict inequality at k for every growing-N sequence.

## 5. Bounded variance forces bounded edge index

Suppose n→∞ and nV bounded at the actual exact saddle. Along a subsequence r→0 or r→∞ since V→0. If r→0, membership probability P(i∈J)≤z_i(r)=O(r) by conditioning outside i. The conditional cardinality mean is |J| plus the Bernoulli means of unblocked private factors, each O(r). Hence k=O(nr)=O(nV)=O(1).

If r→∞, use the exact deficit identity
 d_n−k= E[Σ_{i∈J}(d_i+ε_i−1)] + E[Σ_{unblocked factors}(1−p_r)].
Indeed independent J has distinct blocked edge/tooth factors, the conditional maximum is d_n minus their count plus |J|, and private Bernoulli failures account for the remainder. Every chosen vertex with positive deficit coefficient d_i+ε_i−1>=1 has activity O(1/r); the only exceptions are bare endpoints with coefficient zero. The sum over private failures is also O(n/r), with all weights>=c. Thus d_n−k=O(n/r)=O(nV)=O(1). This treats sparse/empty teeth as well as full combs.

## 6. Uniform fixed-index strict inequalities at both edges

Left: on a fixed sufficiently small complex disk about x=0 the factors and activities of §1 are analytic with uniformly bounded coefficients/denominator separation, z_i(0)=0, and |z_i(x)|≤K|x|. Apply ratio lemma with V=1, θ=x; all fixed Taylor coefficients of log Z_n are O(n). Similarly log B_n has fixed Taylor coefficients O(n). P_n(0)=1 and its linear log coefficient is
 L_1=[x]P_n=n+1+Σ_e s_e+Σ_{teeth} t_i≥n.
All fixed higher log coefficients are O_j(n). For fixed j, expanding exp(log P_n) gives
 [x^j]P_n=L_1^j/j!+O_j(n^{j−1})
uniformly in weights and patterns: the leading term uses only the degree-one log coefficient j times; every other term contains at most j−1 log factors each O_j(n). Hence adjacent-square ratio at each fixed j>=1 tends uniformly to (j+1)/j>1.

Right: let Q_n(x)=x^{d_n}P_n(1/x) divided by the positive private-only leading product ∏_e s_e ∏_{teeth} t_i. Reversal and scalar multiplication preserve adjacent-square inequalities. Its exact factorization is
 Q_n(x)=∏_e(1+x/s_e)∏_{teeth}(1+x/t_i) Z_n(tilde z_i(x)),
 tilde z_i(x)=x^{d_i+ε_i−1}/[∏_{e∋i}(x+s_e)(x+t_i)^{ε_i}].
These activities are analytic on a uniform small disk about zero, uniformly Lipschitz there; at zero they vanish except possibly un-toothed endpoints, where tilde z_i(0)=1/s_e∈[1/C,1/c]. (For n>=1, d_i>=1 so no negative powers.) The ratio lemma with V=1 again yields uniform fixed coefficient O(n) bounds for log Q_n−log Q_n(0). The constant Q_n(0)>0 since all zero-point activities nonnegative and Z contains the empty set; it is bounded above by (1+1/c)^2, since only at most two endpoint activities can be nonzero. The first log coefficient is
 L_1' = Σ_e1/s_e + Σ_{teeth}1/t_i + Σ_i tilde z_i'(0) · ∂_{z_i} log Z_n(tilde z(0)).
Every ∂_{z_i} log Z_n at a nonnegative activity vector is in [0,1]: the derivative of Z is the sum over independent sets of the path with i and all its neighbors deleted, which is bounded by Z itself termwise. All tilde z_i'(0) are nonnegative except bare endpoints, where tilde z_i(x)=1/(x+s_e) and derivative −1/s_e²≥−1/c². Thus L_1'≥n/C−2/c²≥c' n for all large n. Uniform upper O(n) also holds. The same exponential coefficient argument at fixed j gives
 [x^j]Q_n=Q_n(0) (L_1')^j/j! ·(1+O_j(n^-1)),
uniformly. Hence every fixed right-deficit index is eventually strict.

## 7. Uniform contradiction

If no N(c,C) existed, choose a violating sequence n→∞, weights/patterns and interior k. If nV is unbounded, select a subsequence tending to infinity and contradict §4. Otherwise some subsequence has nV bounded, and §5 makes its left index or right deficit bounded. Select a fixed index subsequence and contradict §6. This proves a uniform length threshold over the entire compact heterogeneous weight domain and every tooth pattern.

## Scope and attribution

Baylar's selective real-rootedness results and open partial-comb direction are acknowledged, as are Galvin–Sharpe and aiXiv's exact full-comb eventual strict LC and J0/J2 technique. The new arbitrary-pattern uniformity is proved by an inhomogeneous hard-core ratio contraction, conditional private variance and disjoint-edge damping. No general partial-comb all-length claim or real-rootedness (which can fail even for a small three-edge windmill), no unrestricted heterogeneous weights, no arbitrary linear uniform hypertree theorem, and no efficient numerical threshold. Direct prior gate and two independent hard cold audits required before publication.