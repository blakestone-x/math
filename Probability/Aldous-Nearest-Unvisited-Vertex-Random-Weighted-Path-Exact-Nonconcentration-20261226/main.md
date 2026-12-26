# Nearest-unvisited vertex walks on randomly weighted paths: exact nonconcentration, uniform-start law and quenched empirical limit

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `fbcda58bf0b0b1fad02ab201be7fa1a8da2619d92aeddb7cc358f47eb043e390`. No external peer review or settled priority.
Independent internal mathematical audits passed, 26 December 2026. David J. Aldous, *The Nearest Unvisited Vertex Walk on Random Graphs*, arXiv:1912.13175v2, https://arxiv.org/pdf/1912.13175, Probability in the Engineering and Informational Sciences 36 (2022) 851–866, DOI10.1017/S0269964821000115. §2.5 immediately after Conjecture5 asks whether weak concentration for first-passage percolation, under no single edge contributing nonnegligibly, carries over to NUV walk lengths when deterministic edge lengths are replaced by independent exponential random lengths of given means and the start is uniform. This manuscript gives a simple precise negative answer with exact limiting laws, including a fixed interior start, and generalizes to every iid positive continuous finite-mean edge distribution. Source Open Problem4/Conjecture5 for deterministic graph start variability have separate existing-portfolio result (live repository direct source ID returned that manuscript and explicit scope deterministic same-instance, not present random-edge question); do not count those again. Aldous notes deterministic path examples with factor2 start variability, not the random-edge concentration law. Direct conventional current source/author searches for random exponential path weak concentration, including aiXiv/TrueTuring terms, found original source and FPP comparison, not this exact result. Historical priority provisional. No claim complete random-graph or Euclidean grid constant.

## 1. Results

Path graph on vertices 0,1,...,n−1, edge \(e_i=\{i-1,i\}\) carries independent identically distributed positive continuous length \(Y_i\) with \(0<\mu=E Y_i<\infty\). Pairwise unordered-vertex distances distinct almost surely: any two different path intervals have different sets of independent lengths, so their sums equal with probability zero by conditioning on a symmetric-difference edge. Follow source no-return NUV walk along shortest path to nearest not-yet-visited vertex, stop when every vertex visited. Write L_n(j) for total actual travel length from j, \(W_n=\sum_{i=1}^{n-1}Y_i\). Let \(C_n(j)\) be the maximum total contribution of any single edge to this actual walk length, i.e. edge length times number of its traversals. (This is stronger than the largest individual traversal in FPP's no-large-edge criterion.)

For every iid law above:
* If \(j_n/n\to u\in(0,1)\) deterministic, then
\[
 L_n(j_n)/(\mu n)\Rightarrow \tfrac12\delta_{1+u}+\tfrac12\delta_{2-u}.
\]
Both probability masses coincide at u=1/2. 
* For \(V_n\) uniform among vertices independent of edge lengths,
\[
 L_n(V_n)/(\mu n)\Rightarrow {\rm Unif}[1,2].
\]
Moreover the **conditional empirical distribution over starting vertices given the random path**,
\[
 M_n=\frac1n\sum_{j=0}^{n-1}\delta_{L_n(j)/(\mu n)},
\]
converges weakly in probability to Unif[1,2]. Thus even on a typical fixed realization of iid lengths, uniform-start macroscopic variation survives.
* Uniformly over every starting vertex,
\[
 \max_j C_n(j)/n\longrightarrow0
\]
in probability and in mean.
* All fixed positive moments of L_n/(\mu n) converge to those of the corresponding distribution whenever the edge law has that moment finite (for orders ≤1, always under assumptions). The same conditional empirical moments converge in probability if the corresponding mean exists, and in mean for integrable power as above. In particular for finite second moment:
\[
 EL_n(V_n)/(\mu n)\to3/2,\quad
 {\rm Var}L_n(V_n)/(\mu n)^2\to1/12,
\]
and fixed start j with j/n→u:
\[
 EL_n(j)/(\mu n)\to3/2,\qquad
 {\rm Var}L_n(j)/(\mu n)^2\to (u-1/2)^2.
\]
The uniform-start centered relative ratio does not concentrate; after normalization by its own mean it tends Uniform[2/3,4/3], not 1. Even choosing deterministic u≠1/2 gives two distinct positive masses, normalized mean 1. Exponential(mean1) edges are precisely a valid instance of source §2.5, so the analogous weak-concentration question has a negative answer despite negligible maximum edge contribution and vanishing relative individual edge lengths. No extra graph conditioning or adversarial edge means needed.

## 2. Deterministic path geometry and charging estimate

For any positive path lengths with unique nearest choice, after each new vertex discovery the visited vertices form a contiguous integer interval [a,b], and the current vertex is one of its endpoints. This follows from unique paths and positivity: nearest unvisited must be a−1 or b+1 if available, since any vertex farther beyond it is strictly farther. The transition discovers exactly one new vertex. At an interior step with both outside neighbors available and current endpoint say a, continuing left has price \(Y_a\) (when a>0), switching right has price S+Y_{b+1}, with S the total length of visited interval [a,b]. Mirror for current b. Thus a voluntary switch occurs only when its extra crossing cost S is less than the as-yet-untraversed immediate edge E on the departure side. At a forced endpoint switch when no unvisited left (or right), crossing cost S≤W_n. There is at most one forced switch: once one global endpoint is visited, only one side has unvisited nodes and all discoveries after the first move to that side advance monotonically.

Every discovery crosses exactly one new edge, so total new-edge contribution is exactly W_n, and extras are exactly S for switching moves (zero for same-side continuation). Charge each voluntary extra S to its departure-side pending edge E, which has length >S. These charges are to distinct edges: after switching away from current endpoint a, to return to being current on that side at a later discovery one must traverse that very pending edge a−1→a (in reverse direction along the discovery path), since current endpoint at future discovery on that side is a−1 or farther; that edge ceases to be pending and can never be charged again. Same for right side. If no return, no repeated charge to it. Hence total voluntary extras ≤W_n; at most one forced extra ≤W_n. Thus for all starts deterministically
\[
 W_n\le L_n(j)\le3W_n.                                (1)
\]
This bound also gives uniform integrability needed below and is not an optimal-factor claim.

For the prefix comprising m new discoveries from start j, if both global endpoints remain unvisited during the first m steps, all voluntary charges and new edges lie in the local path [j−m−1,j+m+1] intersected with graph. Each charge at most once. Consequently prefix travel time ≤2 times total weight in that local interval, since no forced crossing. More generally if close to boundary there may be one forced crossing whose visited span still contained within the same local interval, so bound ≤3 times this local weight for **every** j (including j=0,n−1). This follows because current and newly discovered vertices are never farther than m edges in graph distance from j during m discoveries, and any immediate pending edge is at most m+1 indices away. This uniform startup bound handles arbitrary partial tours without multiplying by the maximum edge.

## 3. A uniformly negligible startup and subsequent no-switch phase

Let \(B_n=\max_{i<n}Y_i\). Integrability gives \(B_n/n\to0\) in probability since \(nP(Y>\varepsilon n)\to0\). Choose deterministic integers m=m_n→∞ with \(m/n\to0\), \(m/\log n\to\infty\), and \(B_n/m\to0\) in probability. Such a choice exists by diagonalization: from B_n/n→0 choose a deterministic δ_n↓0 sufficiently slowly with B_n/(nδ_n)→0 in probability, then m=ceil(max(nδ_n,log²(n+1))) and if needed truncate finitely to n−1.

For any m-edge consecutive interval, its sum has lower-tail bound \(P(\sum_{i=1}^mY_i<\mu m/2)\le e^{-c m}\) with c>0: since positive Y and finite mean, \(Ee^{-tY}=1-\mu t+o(t)\) at0, so choose small t with log Ee^{-tY}+tμ/2<0 and apply Markov. Union over at most n possible intervals gives probability any such sum below μm/2→0. Hence, with probability tending to1, all m-edge intervals have length≥μm/2 and B_n<μm/2.

On this event, for **every** start after m new discoveries, the visited interval length S≥μm/2>B_n. Whenever both unvisited sides remain, switching would cost S+Y_out>B_n while continuing costs at most B_n, so no switch is possible. S only increases thereafter. Thus after m discoveries a walk on this event moves monotonically in its current orientation to the first global endpoint, if that endpoint was not already reached. Then it crosses the visited segment to the first unvisited vertex on the other side and sweeps monotonically to the opposite endpoint, as in §2. For interior starts distance≥m+1 from both endpoints, neither endpoint is reached in the startup; the post-startup length is exactly distance from current endpoint to chosen first global endpoint plus W_n (the full reverse traverse from first endpoint to the other). For near-boundary starts, no such formula needed for law, but large-scale switch bound remains.

Partial sums obey a uniform weak LLN:
\[
 \max_{0\le k<n}\left|\sum_{i=1}^kY_i-\mu k\right|/n\to0
\]
in probability (even almost surely on common infinite iid coupling, by SLLN and maximum of finitely many early partial sums divided by n). Therefore maximum weight of every local interval with ≤2m+2 edges is o_P(n) uniformly, since it is bounded by μ(2m+2) plus twice the prefix maximum error. The startup travel time bound in §2 is consequently o_P(n), simultaneously over all starts; and the metric displacement between current endpoint after m discoveries and original start also o_P(n). Also W_n/(\mu n)→1.

For single-edge contribution: on the same event, after startup at most two monotone sweeps, each edge traversed at most twice. For near-boundary starts one endpoint may already have been reached, in which case at most one final sweep remains (or the interval has one side unvisited, so it will complete with at most one crossing). Thus for all j,
\[
 C_n(j)\le\text{startup length from j}+2 B_n
\]
on this event. Both terms uniformly o_P(n). Off the event C_n(j)≤L_n(j)≤3W_n, and W_n/n is uniformly integrable by finite mean iid LLN, so max_j C_n(j)/n→0 in mean as well. This bounds aggregate repeated traversals, not just edge length.

## 4. Local orientation symmetry, all distribution limits

For an interior j with distance≥m+1 from endpoints, the orientation after m discoveries (whether current endpoint is left or right of j) is a function only of the iid edge lengths within the index interval [j−m−1,j+m+1]. Reflection around j preserves their joint law and exchanges the deterministic NUV choices (no ties), so orientation is exactly a fair sign for each such j. It need not be independent of values in that local interval, nor independent of the previous no-switch event. Fairness is unconditional, and the uniform probability-o(1) error of previous section suffices. Write \(\xi_{n,j}=0\) for left orientation, 1 for right. With the good event and LLNs,
\[
 \max_{m+1\le j\le n-2-m}
 \left|\frac{L_n(j)}{\mu n}
 -\big[1+(1-\xi_{n,j})j/n+\xi_{n,j}(1-j/n)\big]\right|
 \to0
\]
in probability. Indeed suffix is W_n plus distance from new current vertex to corresponding global endpoint; metric displacement to j negligible, and prefix LLN gives distance j→left≈μj, j→right≈μ(n−1−j). The difference between (n−1−j)/n and (1−j/n) is 1/n. Add startup cost negligible. This proves deterministic interior-start mixture by fair sign and uniform error, including u=1/2 where both atoms merge.

For truly uniform independent V_n, boundary starts probability O(m/n)→0; conditional on any interior j sign fair, so (V_n/n, ξ_{n,V_n}) converges to independent uniform[0,1] and fair Bernoulli. Both U and1−U uniform, so normalization limit Uniform[1,2].

For stronger conditional-on-edges assertion, fix bounded Lipschitz test f on R. For interior starts set
\[
 Z_{n,j}=f(1+(1-\xi_{n,j})j/n+\xi_{n,j}(1-j/n)).
\]
It is a bounded function of its local edge interval and deterministic j. For two j,j' at distance >2m+2, those iid edge intervals disjoint (enlarge threshold by a constant if necessary), hence their Z independent. Therefore variance of \(n^{-1}\sum_{\rm interior} Z_{n,j}\le C_f(m+1)/n\to0\) by covariance count. Its expectation is \(n^{-1}\sum_{\rm interior}[f(1+j/n)+f(2-j/n)]/2\to\int_1^2 f(x)dx\) by Riemann sum and negligible boundary. Uniform approximation and Lipschitz test give \(n^{-1}\sum_j f(L_n(j)/(\mu n))\to\int_1^2 f\) in probability. Weak convergence in probability of M_n follows by a countable convergence-determining bounded Lipschitz test family (tightness in probability also immediate from support inside [0,3W_n/(\mu n)] by (1)), or the bounded-Lipschitz metric on a common compact interval via finite ε-nets on events W_n/(\mu n) bounded. No ergodic assumptions about the orientation field needed beyond finite-window independence at each n. This establishes quenched empirical limiting law for macroscopic start variation.

## 5. Moments and weak-concentration consequence

For p>0 with E Y^p<∞ and finite mean, the families (W_n/n)^p and therefore (L_n(j)/n)^p uniformly integrable over n,j. For p≥1 Jensen bounds by sample mean of Y_i^p, which is uniformly integrable for an iid integrable law (truncate Y_i^p at a deterministic level and use that tail mean small); for p≤1 use finite-mean UI and elementary domination. Thus all claimed ordinary moments converge from distributional convergence. Conditional empirical pth moments converge in probability by truncating bounded continuous test x^p at a fixed threshold; since support ≤3W_n/(\mu n) and W_n/(\mu n)→1, any threshold>3^p covers all with probability tending1. Convergence in mean by uniform integrability as above. In particular empirical conditional variance normalized by n²→1/12 in probability for iid Exp(1), so uniform start nonconcentration holds even conditioned on a typical random environment.

Exact mean/variance of Uniform[1,2] are3/2 and1/12. Equal mixture atoms 1+u and2−u gives mean3/2, variance (u−1/2)². For Exp(1) source iid edges, all moments finite. Since maximum aggregate contribution divided by n→0 in probability and mean, and total expected traversal length asymptotic positive constant times n, the source's no single edge contributes non-negligibly condition holds even in stronger form (divide by E length). Relative length normalized by mean fails weak concentration for uniform start, and fixed asymmetric starts. Compare source FPP theorem's shortest path between fixed vertices on same weighted path does concentrate when macroscopic separation: simple sum iid, so distinction genuinely arises from NUV orientation choice and subsequent full return sweep, not from dominant edge or lack of integration.

## 6. Scope
Aldous source §2.5 poses this randomized edge-length weak-concentration question informally, not an explicitly numbered conjecture; here negative answer in its stated exponential model, exact quenched and annealed path laws. No improvement claim on separate previously handled deterministic Open4/Conj5, no limit for complete mean-field shortest-path metric, planar grid or Euclidean random points. No return-to-start tour claim; adding a final return leg changes behavior and is not source's §2.5 convention. Priority provisional and independent review required.
