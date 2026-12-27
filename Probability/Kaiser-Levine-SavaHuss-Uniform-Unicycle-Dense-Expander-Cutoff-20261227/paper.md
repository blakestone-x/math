# Uniform unicycle walks beyond the complete graph: cutoff on every dense absolute-spectral expander

Candidate for independent mathematical/priority review, 27 December 2026.

## 1. Exact source, scope, and prior

R. Kaiser, L. Levine, E. Sava-Huss, *Locally Markov Walks on Finite Graphs*, Random Structures & Algorithms 68(1), e70045 (2026), DOI 10.1002/rsa.70045, https://onlinelibrary.wiley.com/doi/10.1002/rsa.70045; arXiv:2412.13766v3 dated 1 December 2025, author PDF dated December 2, https://lionellevine.github.io/locally-markov-walks.pdf. The author PDF §5 physical p21 asks explicitly whether any graph sequences other than complete graphs exhibit cutoff for the uniform unicycle walk. Their Theorem1.2 establishes complete-graph cutoff at m log m. Uniform unicycle walk is defined as SRW on the unicycle graph, author Def4.2 physical p15, and stationary law is established in Prop3.4 (published numbering differs). Source §4.4 published and §4.1 author version add loops to the complete graph for the coupon-collector proof. We answer the exact non-complete graph question broadly for arbitrary deterministic dense absolute-spectral expanders, including highly irregular complete multipartite graphs, with an O(n) cutoff window. No periodic graph/discrete bipartite claim, no p-rotor non-uniform local law claim.

A separate small correction is that the literal exact equality between worst-case TV and cover-time tail in published Corollary4.11 (author Corollary4.2, p19) is false already at t=1. We provide exact finite witness in §6, and an independent proof of the source complete-graph cutoff itself (both looped and loopless). The correction does not refute the cutoff result.

Prior cover-time literature is substantial. Cooper–Frieze–Pegden, *On the cover time of dense graphs*, SIAM J. Discrete Math. 33 (2019), DOI10.1137/18M122039X, arXiv:1810.04772v2 https://arxiv.org/pdf/1810.04772, Thm1 Eq.(3)–(5), gives precisely the same implicit center as an asymptotic expected cover time for a larger high-conductance dense-graph family. That leading expected-cover expression is PRIOR and explicitly credited. First Visit Time Lemma and exponential avoidance, coupon collectors, UST inclusion probabilities and coupling are standard. Recent second-order regular random graph cover results and Gumbel universality work for various vertex-transitive graph families concern the position cover time, not the full unicycle chain. The distinct statements here are full unicycle cutoff on every dense absolute-spectral expander, including irregular sequences, and a simple uniform fixed-set relative avoidance estimate giving its limiting position cover distribution on the n window (including a general unequal-degree subsequential family). Conventional author/title, source-ID and specialist indexed searches did not locate an equivalent full unicycle cutoff theorem. Live repo 2412.13766 and author names were zero, broad unicycle results unrelated. Specialist archive full coverage and priority not settled.

## 2. Main theorem and notation

For each n let G_n be a connected undirected simple graph on n vertices with degrees d_v, m edges, transition P(v,w)=1/d_v for adjacent vertices and 0 otherwise. Assume constants θ,γ>0 independent of n such that
\[
 d_v\ge \theta n,\qquad \max_{\lambda\in\operatorname{Spec}(P),\,\lambda\ne1}|\lambda|\le1-\gamma .
\]
The eigenvalue condition counts multiplicity; connectedness ensures unique 1. In particular graphs are nonbipartite for n sufficiently large. Stationary position measure is π(v)=d_v/(2m), satisfying
\[
 \theta/n\le\pi(v)\le1/(\theta n).
\]
The total unicycle state is (x,ρ), where each vertex has one outgoing neighbor arrow ρ(v) and the directed functional graph has a single directed cycle containing x. At each step draw y uniformly from neighbors of x, overwrite ρ(x) by y, and move to y. This is precisely source uniform unicycle dynamics, on undirected edges represented by both directed orientations. Let d_n(t) be worst-case total variation from its unique stationary law.

Define T_n to be the unique positive solution
\[
\sum_{v\in V}e^{-T_n\pi(v)}=1.                    \tag{1}
\]
Then θ n log n≤T_n≤(n/θ)log n, since summands decrease continuously from n to 0 and the stationary probabilities have above bounds.

**Theorem.** For every such sequence, the uniform unicycle walk exhibits cutoff at T_n with window O(n), in the precise sense
\[
 \lim_{a\to\infty}\limsup_{n\to\infty}d_n(\lceil T_n+a n\rceil)=0,\quad
 \lim_{a\to\infty}\liminf_{n\to\infty}d_n(\lfloor T_n-a n\rfloor)=1.       \tag{2}
\]
In particular each fixed 0<ε<1 has t_mix(ε)=T_n+O_ε(n), and hence t_mix(ε)/t_mix(1−ε)→1. The lower limit holds uniformly over initial unicycle states, not only a specially chosen worst-case state. O(n) means an upper bound for a cutoff window, not an assertion that the optimum window cannot be smaller.

There is also a complete position-cover phase description. Let
\[
\nu_n=\sum_{v}e^{-T_n\pi(v)}\delta_{n\pi(v)}
\]
a probability measure on [θ,1/θ]. Along any subsequence with ν_n⇒ν and every fixed real s, let t=\lfloor T_n+s n\rfloor and U_t=#vertices not in X_0,...,X_{t-1}. Uniformly in initial position,
\[
 U_t\Rightarrow \operatorname{Pois}(\Lambda_\nu(s)),\qquad
 \Lambda_\nu(s)=\int e^{-s y}\nu(dy).
\]
The ordinary position cover time C=min{j≥0: {X_0,...,X_j}=V} satisfies
\[
 (C-T_n)/n\Rightarrow F_\nu,\qquad
 F_\nu(s)=\exp[-\Lambda_\nu(s)].
\]
All centered absolute moments of fixed positive order converge on that subsequence (with signed integer moments as well); this includes a second-order expected position cover constant, not a claim that the full unicycle TV profile equals this cover law. If ν is a point mass at λ, the scaled position cover law is standard Gumbel divided by λ.

## 3. Relative avoidance for fixed sets, uniform from any start

Here is the key estimate, with explicit uniform errors. For fixed k≥1, every A⊂V with |A|=k, every x∉A, and every integer 1≤t≤C_0 n log n, where C_0 fixed,
\[
\Pr_x(X_0,\ldots,X_{t-1}\notin A)
= e^{-t\pi(A)}\left(1+O_{k,C_0,\theta,\gamma}(\log^2 n/n)\right).       \tag{3}
\]
The error is multiplicative, essential for rare missing-set probabilities.

By min degree each transition P(y,A)≤k/(θ n), even from y∈A. For any initial law, the base-chain spectral estimate gives
\[
\|P^L(y,\cdot)-\pi\|_{\rm TV}
 \le \tfrac12\pi(y)^{-1/2}(1-\gamma)^L=O(n^{-3})
\]
with L=ceil(c log n) and c large enough, uniformly y. This follows by self-adjointness in L²(π) and Cauchy–Schwarz; it also holds for arbitrary initial mixtures.

Let E_j denote avoidance through time j inclusive, j≥0. For x∉A, E_0 certain and E_j positive at the times considered because each hazard ≤k/(θn)<1. Conditional law of X_j given E_j, for j≥L, is within O_k(L/n) TV of π. To see this fix past survival E_{j-L} and the resulting arbitrary law on X_{j-L} outside A; continue unconditioned over the next L steps. Its endpoint is within O(n^-3) of π by the uniform mixing estimate. Probability of any hit in that continuation is ≤L k/(θ n) by the uniform one-step bound and union over the L steps. Conditioning this continuation to avoid A changes the whole path law by exactly its failure probability in TV, and hence endpoint law by at most that; the resulting conditional endpoint law is precisely X_j|E_j. This argument compares to a distribution already conditioned only on the earlier path, not on future avoidance, avoiding a selection bias.

Consequently the next-step conditional hazard h_j=Pr(X_{j+1}∈A|E_j) obeys
\[
 |h_j-\pi(A)|\le (k/(\theta n))\|\mathcal L(X_j|E_j)-\pi\|_{\rm TV}
=O_k(L/n^2)
\]
for j≥L, by testing the function P(·,A) with range in [0,k/(θ n)] and stationarity. Early j<L satisfy error O_k(1/n). Multiplying survival factors (1−h_j) for the t−1 steps after X_0 (which lies outside A), log(1−h_j)=−h_j+O_k(n^-2) uniformly. Thus log survival = −tπ(A)+O_k(L/n+t L/n²+t/n²), with the −t instead of −(t−1) absorbed into O_k(1/n). For t≤C_0 n log n this proves (3). The degree bound is used twice: once to compare path conditioning and once to suppress hazard difference by 1/n. No return-probability correction survives on this scale.

## 4. Position cover law and moments

For t integer let w_v(t)=e^{-t\pi(v)} and μ(t)=∑_v w_v(t). For any fixed s and t=floor(T_n+s n), (1) gives μ(t)=∫ e^{-s y+O(1/n)}ν_n(dy), bounded above and below away from zero depending on s. Also max_v w_v(t)=o(1) uniformly for fixed s because T_n≥θ n log n and π(v)≥θ/n. For initial vertex x, unvisited set counts U_t exclude x deterministically. Expanding factorial moments and applying (3) to distinct k-tuples avoiding x gives
\[
 E_x(U_t)_k=(1+o(1))\sum_{\substack{v_1,\ldots,v_k\ne x\\\rm distinct}}
                     \prod_i w_{v_i}(t)
=(1+o(1))\mu(t)^k .
\]
The removal of x is bounded by k max w μ^{k-1}; collisions in unrestricted tuples are bounded by {k\choose2} max w μ^{k-1}. Thus Poisson factorial moments and the standard method of moments prove the stated limit along ν_n⇒ν. Uniformity over x holds because every argument has bounds uniform in x; equivalently any sequence of initial vertices gives the same subsequential limit. Since U_t=0 iff C≤t−1, the lattice offset is at most one step; continuity of exp(−∫ e^{-s y}ν(dy)) gives the cover law.

Useful explicit two-sided bounds also follow. For t=floor(T_n+a n), a≥0 fixed, E_x U_t≤(1+o(1))e^{-θ a}. For t=floor(T_n−a n), μ(t)≥e^{θ a}; excluding x subtracts at most 1. Write η_n=O(log² n/n) for the uniform two-point and single-point relative errors for all t≤C_0 n log n. Then
\[
 E_x U_t\ge(1-\eta_n)(\mu(t)-w_x(t)),\quad
 \operatorname{Var}_x U_t\le E_x U_t+O(\eta_n)(E_xU_t)^2 .
\]
The second bound uses sum over distinct pairs no larger than the product of single weights and the lower bound for expectation; constants uniform. Thus for large fixed a, with probability tending to at least 1−O(e^{-θ a}), U_t≥\tfrac12(e^{θ a}−1) after relaxing this threshold by a fixed harmless factor, e.g. U_t≥(e^{θ a}−1)/3. This is uniform all x and suffices for unicycle lower bound.

For convergence of position-cover moments, positive tail at t≈T_n is O(1). For all later times each unvisited-singleton survival hazard is at least π(v)−O(L/n²)≥θ/(2n) by §3's conditional argument, valid at every j≥L regardless of total elapsed time. Applying it to each vertex outside initial position from T_n onward gives
\[
\sup_x \Pr_x(C>T_n+a n)\le C e^{-c a},\qquad a\ge0,
\]
adjusting rounding and n large. For lower tail 1≤t=floor(T_n−a n)≤T_n, above variance bound and Chebyshev give
\[
 \Pr_x(U_t=0)\le O(e^{-\theta a})+O(\eta_n)
\]
for a≥a_0 fixed large, since μ(t)−w_x≥e^{θ a}−1. For t≤0 impossible to cover; allowing the one-step offset in C only modifies constants. Negative tail has finite maximum T_n/n=O(log n). For any fixed q>0, integrating these upper bounds against q a^{q-1} on [M,∞) gives vanishing limit as M→∞: the error term is O(\eta_n log^q n)→0. Thus uniform integrability of every positive absolute power follows (if desired use a higher moment to infer tail of power). This proves moment convergence. In particular T_n leading expected-cover center from Cooper–Frieze–Pegden is independently recovered in the restricted dense spectral family, now with full critical-window law. We do not claim to improve their graph-class scope for first-order expectation.

## 5. Transfer from position cover to total unicycle mixing

### Stationary law and a bounded initial-arrow agreement test

Removing the outgoing arrow at current root x of a unicycle produces an oriented spanning tree toward x. Conversely any undirected spanning tree rooted and oriented toward x, plus any outgoing edge x→y for a neighbor y, produces a valid unicycle with marked root x. This is a bijection; directed cycles of length two are allowed. The uniform law on all marked unicycles is stationary: for a target (y,ρ), the only possible predecessor position is x immediately before y on its unique directed cycle, because an updated arrow x→y creates a cycle containing both x,y. Remove that arrow; each choice z of neighbor of x as the previous arrow gives a valid predecessor marked at x, and there are exactly d_x such choices of probability 1/d_x. Thus column sums one. This also rederives the source stationary law for the undirected SRW case; equivalently sample root with probability π(x), independent uniform spanning tree, orient toward x, and choose extra outgoing arrow uniformly among its neighbors. In particular UST and root are independent. Uniqueness and convergence follow from the coupling below, or source irreducibility/ergodicity.

For a fixed initial arrow configuration ρ_0, define M(ρ)=#v with ρ(v)=ρ_0(v). Under the stationary law,
\[
 E M\le\sum_v \Pr(\{v,\rho_0(v)\}\in{\rm UST})+1
       =\sum_v R_{\rm eff}(v,\rho_0(v))+1\le 1+2/(\gamma\theta).
\]
First inequality: for v not the root its arrow is an oriented UST edge, while at most one root can contribute an extra match. The equality is the standard transfer-current/UST edge inclusion identity for unit conductance (credited). The last inequality follows from normalized Laplacian: if D=diag(d_v), A adjacency, L_norm=I−D^{-1/2}AD^{-1/2}, it has spectral lower bound γ on the orthogonal complement of D^{1/2}1. For unit flow demand b=e_v−e_w the vector D^{-1/2}b is orthogonal to D^{1/2}1. Solving the Laplacian equation, the resistance is its quadratic form against L_norm's inverse on that complement; hence
\[
 R_{\rm eff}(v,w)\le\gamma^{-1}(1/d_v+1/d_w)\le 2/(\gamma\theta n).
\]
This shows stationary agreement with any deterministic initial arrow array has uniformly bounded mean; no independence of UST edges is assumed.

At time t, any vertex not in X_0,...,X_{t−1} has never had its outgoing arrow overwritten. Thus M(ρ_t)≥U_t deterministically. At t=floor(T_n−a n) and fixed large a, §4 gives P[U_t≥(e^{θ a}−1)/3]≥1−O(e^{−θ a})−o(1), uniformly initial state. Stationary probability of the same M event is ≤3(1+2/(γθ))/(e^{θ a}−1) by Markov. Testing this observable in TV yields
\[
\liminf_n d_n(\lfloor T_n-a n\rfloor)\ge1-O(e^{-\theta a}),
\]
and in fact the same bound applies to every starting state individually. This is the lower half of (2), genuinely about the memory chain, not simply the base position.

### Upper coupling with stationary process

Start first chain from any deterministic unicycle, second from its stationary law, then couple their base positions at deterministic time L=ceil(c log n). Conditional on each initial state their base marginals are P^L(x,·); by uniform mixing, their distance ≤O(n^-3). Use maximal endpoint coupling, sample each length-L position path with the correct conditional law given coupled endpoints (and its own initial position), and update arrows along those paths. This creates correct trajectory marginals even if stationary root and initial arrow state have dependencies. Once positions agree at time L, use identical subsequent neighbors so positions remain equal; if positions fail to agree, no further special coupling required. After every vertex has occurred as a departure position in the common segment, both sets of arrows are identical exactly. There is **no** assertion that conditioning on a cover event makes the unicycle law stationary. For t≥L+1 coupling inequality gives
\[
 d_n(t)\le O(n^{-3})+\sup_{x\in V}\Pr_x(U_{t-L}>0).
\]
The preceding cover bound at t=ceil(T_n+a n) and t-L, L=o(n), yields limsup ≤e^{-θ a}. This proves the upper half of (2). For each fixed n finite cover and usual base convergence imply all initial unicycle laws approach the identified stationary law, proving uniqueness without requiring an additional structural irreducibility argument. Together with T_n≥θ n log n the result gives exactly the source's cutoff ratio.

Along a cover-phase subsequence the coupling in fact gives d_n(floor(T_n+s n))≤1−e^{-Λ_ν(s)}+o(1) for each fixed real s. This is only an upper bound on total-chain profile; the lower memory test proves cutoff and no equality is asserted.

## 6. Explicit non-complete graphs and the source's finite identity correction

For fixed k≥3 let G_n=K_{n_1,...,n_k}, n_i/n≥c>0 for all i. Every vertex in part i has degree n−n_i≥(k−1)c n. The SRW transition matrix annihilates functions of within-part mean zero, and maps functions constant on each part according to the k×k stochastic matrix R_{ij}=n_j/(n−n_i), i≠j, R_ii=0. Every entry of R² is bounded below by c², since for any i,j there exists an intermediate part different from both (and for i=j choose any other). Hence R² has uniform Doeblin contraction, which implies every nontrivial eigenvalue of R has absolute value bounded away from 1. The remaining eigenvalues of full P are zero, so main theorem applies.

Explicit center equation is
\[
 \sum_i n_i\exp\left(-T_n\frac{n-n_i}{n^2-\sum_j n_j^2}\right)=1 .
\]
For equal parts this is n log n. More generally if n_i/n→α_i>0, put
\[
 \lambda_*=\min_i\frac{1-\alpha_i}{1-\sum_j\alpha_j^2}.
\]
Then T_n∼(n/\lambda_*)log n by trapping the sum between the maximal-size slowest part contribution and n times maximum summand. The largest part has minimum per-vertex π, occurs in linear size, and those parts with limiting λ_i>λ_* carry vanishing weight in ν_n; hence ν_n⇒δ_{λ_*}, giving ordinary Gumbel cover law at scale n/λ_* and all centered moments. If the limiting largest part is unique, all other terms at time (1/π_min)log(n_max) vanish, so T_n=(1/π_min)log(n_max)+o(n); this follows by evaluating the decreasing sum there and then a shift of +εn. For tied largest parts with finite-size differences on logarithmic scale, retain implicit center rather than substituting limiting fractions without error control. This is a large family of genuinely noncomplete graphs, with unequal degrees permitted. Many dense regular absolute expanders have T_n=n log n as well. The bipartite two-part graph is excluded by periodic position chain; no nonlazy discrete cutoff to its stationary measure is asserted.

Finally consider the source's looped clique K_m used in its §4 cutoff proof. Directed self-loops are legal (as explicitly stated). Uniform stationary marked unicycle law still holds by the same predecessor and column-sum argument, with m legal outgoing choices per vertex. For m=2 there are four states: root 1 or 2, the other vertex points toward root, and root arrow points to itself or the other vertex. From any state, one step yields two distinct outcomes each with probability 1/2, and hence distance to the uniform stationary law is 1/2. Ordinary position cover time from any root is at least 1, so max P(C≥1)=1. This contradicts the literal published Corollary4.11 equality d^{(m)}(t)=max_x P(C^{(m)}≥t), and author preprint Cor4.2. Indeed for any looped clique m≥2 in one step d(1)<1 by full-support stationarity while P(C≥1)=1. This is a finite correction, not a purported contradiction to the cutoff theorem. The exact equality must not be extrapolated from merely conditioning on an event. We independently recover the looped clique cutoff: positions after first step are iid uniform; the usual coupon-collector factorial moments give U_{m log m+s m}⇒Pois(e^{-s}) and early/late estimates, just as §4. Stationary match expectation is ≤∑_{v:\rho_0(v)\ne v}2/m+1≤3 using unit clique UST edge inclusion, and self-loop initial arrows can only match the root in stationarity. Couple positions at step one exactly and continue jointly until every departure refreshed. The same upper and lower transfer proves cutoff with O(m) window, without the false exact identity. The no-loop clique is already a special case of main theorem.

No claims are made about arbitrary sparse nonexpanders, spectral eigenfunctions of the unicycle chain, or exact total variation profile. Source open question is affirmative for all the graph sequences proved above; expected cover center and general techniques are prior, and specialist priority for the explicit complete theorem is provisional.
