# Twin-profile completion-time centering and sharp quantitative stability for the uniform-neighbor graph coupon collector

Private mathematical candidate, 25 December 2026; independent audits required. This theorem is a quantitative extension of existing extremal and expectation results, not a new resolution of the already-solved complete-bipartite extremizer problem.

## 1. Model, source and precise novelty

Let G be a finite simple d-regular graph on n vertices, d≥2 fixed. In the uniform-neighbor coupon collector, initially all vertices are uncovered. Each vertex independently rings at rate one; at a ring it covers one uniformly chosen currently uncovered neighbor if any remain. Let T_G be the continuous completion time and N_G the number of rounds in the discrete version (uniformly sampled vertex each round, same fresh-uniform uncovered-neighbor choice). Write cc(G)=E N_G. This is exactly the model of X. Deng and G. Wang, *Extremal graphs for Alon's graph coupon-collector conjecture*, arXiv:2611.11345v1, November 2026, §§1–2 (https://arxiv.org/pdf/2611.11345).

For a vertex v write H(v)=N_G(v) for its open neighborhood. Define v∼w iff H(v)=H(w), and let k(v) be the size of its equivalence class (false-twin class). Put n_k=|{v:k(v)=k}|. Each class has size at most d: its d neighbors all adjacent to every class member. Moreover k(v)=d iff v belongs to an entire K_{d,d} component. Indeed a class C of size d and H(v)=D of size d are disjoint in a simple graph; all edges incident to their union used in complete bipartite adjacency, hence form component. Converse immediate. These exact definitions and facts were used in Deng–Wang Theorem4.1/Corollary4.2, credited. Let s=n−n_d be the number of vertices outside K_{d,d} components.

Important PRIOR: Deng–Wang's Theorem4.4 gives mean extremality and a quantitative gap cc(B_n)−cc(G)≥e^(-d)s/32 for all sufficiently large n divisible by 2d, but only for graphs whose components have uniformly bounded order. Here B_n=(n/(2d))K_{d,d}. Their fixed-graph continuous-tail Theorem4.1 gives polynomial exponent equal to maximum twin-class size minus one; that is not a uniform local bound or a growing-graph centering.

The complete bipartite extremality itself was already settled more strongly by Zixuan He, *Uniform-neighbor cover times are maximal on complete bipartite unions*, WRS-P004482-v1, December 8, 2026, https://worldresearchstate.com/research/papers/WRS-P004482/v/1/, historical DOI10.5281/zenodo.24962897, Theorem1: for every finite simple d-regular graph and every t>0, P(T_G≤t)≥P(Poisson(dt)≥d)^(n/d), with equality at a positive time iff all components K_{d,d}. This includes arbitrary component sizes and exact extremality at every admissible n. Its full text explicitly distinguishes exact extremality from a uniform quantitative mean gap; we do not claim the former. Also He, *Optimal-order uniform-neighbor coupon collection on every regular graph*, WRS-P005026-v1, December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P005026/v/1/, historical DOI10.5281/zenodo.25029235, proves universal Θ(n+(n log n)/d) with absolute constants also for growing d. We do not claim this order bound as new, and our constants below depend on fixed d. The new results are the complete twin-profile-dependent loglog centering and asymptotically sharp quantitative stability without component-size bounds.

**Theorem A (uniform local and global tails, exact bounded-error twin-profile center).** There exist constants C_d,c_d>0 depending only on d such that for every such graph, v and t≥0,
\[
 P(v\text{ remains uncovered at }t)\le C_d (1+t)^{k(v)-1}e^{-dt}. \tag{1}
\]
Writing \(H_G(t)=e^{-dt}\sum_{k=1}^d n_k(1+t)^{k-1}\), for every t≥0,
\[
 P(T_G>t)\le \min\{1,C_d H_G(t)\},\qquad
 P(T_G\le t)\le \exp[-c_d H_G(t)]. \tag{2}
\]
In addition for every \(t\ge t_0(d)\),
\[
 P(T_G\le t)\ge \exp[-C'_d H_G(t)]. \tag{3}
\]
With
\[
 \ell_n=1+\log n,\quad A_G=\sum_{k=1}^d n_k\ell_n^{k-1},\quad
 a_G=d^{-1}\log A_G ,
\]
the centered variables \(T_G-a_G\) and \(N_G/n-a_G\) have uniformly bounded absolute p-th moments for every fixed finite p≥1, over all n and graphs with fixed d. In particular
\[
 cc(G)=\frac nd\log\left(\sum_{k=1}^d n_k(1+\log n)^{k-1}\right)+O_d(n). \tag{4}
\]
Under natural Poissonization coupling, \(T_G-N_G/n\to0\) in every finite L^p as n→∞ uniformly over graphs at fixed d. For example, with no repeated open neighborhoods one obtains cc(G)=(n/d)log n+O_d(n); with no K_{d,d} component one obtains cc(G)≤(n/d)[log n+(d−2)loglog n]+O_d(n). A positive proportion of vertices in size-k classes, and no larger classes, gives the matching coefficient k−1. Formula (4) also resolves mixed orders of the class counts without any convergence assumption on their proportions. No claim of a universal Gumbel law or exact O(1) shift is made for arbitrary graph sequences.

**Theorem B (sharp stability).** Fix d≥2 and let n→∞ through multiples of 2d. For all d-regular n-vertex graphs,
\[
 cc(B_n)-cc(G)\ \ge\ (1-o_d(1))\,s/d , \tag{5}
\]
with the error uniform over G. If s>0 and s=o(n), this holds with asymptotic equality:
\[
 cc(B_n)-cc(G)\sim s/d. \tag{6}
\]
More generally if s/n→a∈[0,1), then
\[
 \frac{cc(B_n)-cc(G)}n\longrightarrow-\frac1d\log(1-a). \tag{7}
\]
If s/n→1 the left side tends to infinity. In the general arbitrary-profile case, Theorem A also gives
\[
 cc(B_n)-cc(G)=\frac nd\log\left(\frac{n\ell_n^{d-1}}{A_G}\right)+O_d(n). \tag{8}
\]
In particular if s=n the gap is at least (n/d)loglog n−O_d(n). This lower bound is asymptotically sharp in its loglog coefficient, e.g. take disjoint copies of a 2-switch joining two K_{d,d} components across one edge each, as explained below. No claim of improved He extremizer theorem itself: (5)–(8) are quantitative refinements.

## 2. Monotone graphical representation and local tail

At each ring of clock w, mark the event with an independent uniform random linear order of its d neighbors. Cover the earliest uncovered neighbor in this order; if none remain do nothing. This is the exact stipulated fresh-uniform rule. For one fixed mark, the update map on covered subsets C is \(\Psi(C)=C\cup\{u\}\) where u is first in the order outside C (or C itself if none). It is increasing under inclusion: if C⊆D and u lies in D it is already covered there, otherwise all earlier entries lie in C⊆D and u is also selected for D. Thus \(\Psi(C)\subseteq\Psi(D)\). It is also extensive \(\Psi(C)\supseteq C\). Inserting any extra marked ring preserves inclusion of covered sets at every subsequent time by induction over the chronological list, and removing rings can only delay coverage. This proof does not couple two independent uniform choices incorrectly: the full random neighbor order is the mark used in both processes.

Fix v. Keep only clocks in the graph-distance ball B_3(v) (all vertices within distance at most three of v); all other clock rings ignored. Retain as target universe the union U_0 of the full neighbor sets of these kept clocks. Every retained clock has its original d neighbors in U_0, which lies in B_4(v). Thus |U_0|≤D_d for some deterministic constant, e.g. \(D_d=1+d+d^2+d^3+d^4\), independent of n and G. Every target is incident to at least one kept clock, by definition. The restricted graphical process starts all its targets uncovered. Coupling on the same full marked histories, the full process covers v no later than this restricted process: all updates of kept clocks have identical marks and targets, the extra clocks only increase the covered set. One can equivalently start from all vertices and perform only kept updates; those outside U_0 never enter any kept mark, so they have no effect.

While v is uncovered, the successful-ring rate in the restricted process with uncovered target set U is
\[
 \lambda(U)=|\{w\in B_3(v): H(w)\cap U\ne\varnothing\}|\ge d.
\]
Indeed each clock in H(v) is kept and successful if it rings. Successful-rate equality \(\lambda(U)=d\) implies the active clock set is exactly H(v). For any u∈U, at least one of its neighbor clocks is kept (u∈U_0), and that clock must belong to H(v); hence dist(u,v)≤2. All d of u's original neighbors are then in B_3(v). Each of them active while u uncovered, thus H(u)⊆H(v), and equality by regularity. Consequently U is contained in the twin class of v, whose size is k(v). Once such a state is reached, every subsequent nonempty U prior to covering v remains a subset of that class. More generally, all successful steps remove exactly one target, so there are at most k(v) rate-d waiting intervals along any history before hitting v (counting the wait ending in the covering of v). All other waiting rates are at least d+1 (integer), and altogether at most D_d waiting intervals.

Because of the independent rate-one Poisson clocks, at each state U the waiting time until next successful ring is Exp(λ(U)), independent of the identity of that successful clock and its chosen target. This follows by exponential races among precisely those clocks with uncovered targets; ignored unsuccessful rings do not alter the state, and strong memorylessness applies after each success. Thus conditional on a covering-order prefix stopping at v, the successive waiting times are independent exponentials of the determined rates. Uniformly over that prefix, the restricted hitting time is stochastically bounded by Y+X where Y is the sum of k(v) independent Exp(d) and X the sum of D_d independent Exp(d+1), all independent. Formally use inverse-transform coupling of each rate-d wait to a separate Y summand, each other wait to a rate-(d+1) X summand, and append unused independent summands. This dominates each conditional distribution and hence their mixture. No rate count depends on an unconditioned waiting time.

For y≥0 the Erlang survival formula is
\(P(Y>y)=e^{-dy}\sum_{i=0}^{k(v)-1}(dy)^i/i!\).
Condition on X, apply this for t−X≥0, and when X>t use \(1\le e^{-d(t-X)}\). In both cases the tail is bounded by \(C_d e^{-dt}(1+t)^{k(v)-1} e^{dX}\). Since \(E e^{dX}=(d+1)^{D_d}\), the resulting constant depends only on d. This proves (1), including all t≥0 by increasing the constant if needed. It is stronger than a fixed finite graph's tail asymptotic because it is both vertex-local and uniform over arbitrary component sizes.

## 3. Global lower/upper tails via twin clock blocks and association

Union bound on (1) proves first part of (2). For the complementary direction consider any twin class C of size k with identical neighbor set H_C of size d. Only its d clocks can ever cover a vertex of C, and every ring covers at most one. Thus if the sum of these clock counts by t is less than k, at least one member of C is still uncovered, independent of priority choices. The event has probability
\[
 b_k(t)=P(\operatorname{Poisson}(dt)<k)
 =e^{-dt}\sum_{i=0}^{k-1}(dt)^i/i!
 \ge c_d e^{-dt}(1+t)^{k-1}.
\]
Last inequality follows uniformly for 1≤k≤d,t≥0 from the constant term for t≤1 and the largest term for t≥1.

The conflict graph on twin classes joins two classes if their neighbor sets intersect. Its degree is at most d(d−1): each of the d clocks in one neighborhood belongs to the neighborhoods of at most d different classes, since it has only d vertex-neighbors; count at most d−1 other classes per clock. Greedy color with D=1+d(d−1) colors. For fixed t pick a color whose total weight b_|C|(t) summed over its classes is at least \(D^{-1}\sum_C b_{|C|}(t)\). These classes use pairwise disjoint clock sets, so their insufficient-ring events independent. If whole graph completes by t none of those events can happen; hence
\[
 P(T_G≤t)\le\prod_{\text{selected }C}(1-b_{|C|}(t))
 \le \exp[-D^{-1}\sum_{k=1}^d(n_k/k)b_k(t)]
 \le\exp[-c'_d H_G(t)].
\]
The coloring need not be unique or independent of t; this is a lower-tail bound for each deterministic t. It uses no independence assertion among the actual coverage statuses. This finishes (2).

For (3), regard the graph's finitely many marked Poisson clock streams on [0,t] as one Poisson random measure on time × vertex × finite order-mark space. For each v the event v covered by time t is increasing under insertion of marked events, by Section2. For exact same-time marks (a Poisson null event), choose a deterministic order by vertex and mark, breaking any ties of identical marks arbitrarily; insertion still preserves inclusion. Thus these are increasing measurable functions of the point measure, not just increasing in an incorrectly coupled count variable. The Harris–FKG inequality for Poisson processes (G. Last, M. Penrose, *Lectures on the Poisson Process*, Cambridge 2017, Theorem20.4, https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf) gives nonnegative association. Iteration over finitely many increasing indicator products gives, for any vertex set A,
\[
 P(\text{all }v\in A\text{ covered by }t)\ge\prod_{v\in A}(1-p_v(t)), \tag{9}
\]
where p_v is its true survival probability. For t≥t0(d) each p_v≤1/2 by (1), so log(1−p_v)≥−2p_v, yielding (3). Association is on marked Poisson event inclusion, not on neighbor-choice marks separately.

## 4. Exact twin-profile center, all moments and discrete transfer

By n≤A_G≤n\ell_n^{d-1}, \(\log n/d≤a_G≤(\log n+(d−1)\log\ell_n)/d\), so \(a_G/\ell_n\) is bounded above and below by constants depending only on d for all n≥d+1≥3. For x≥0, t=a_G+x, use
\[
 e^{-dt}=\frac{e^{-dx}}{A_G},\qquad
 \frac{(1+a_G+x)^{k-1}}{\ell_n^{k-1}}\le C_d(1+x)^{d-1}.
\]
Thus (2) gives \(P(T_G-a_G>x)\le C_d(1+x)^{d-1}e^{-dx}\). For left tail 0≤x≤a_G/2, t=a_G−x≥a_G/2 hence (1+t)/ell_n≥c_d, and the second part of (2) gives \(P(T_G-a_G≤-x)\le\exp[-c_d e^{dx}]\). For a_G/2<x<a_G, monotonicity bounds this probability by its value at x=a_G/2, at most \(\exp[-c_d e^{d a_G/2}]\le \exp[-c_d e^{dx/2}]\). For x≥a_G, probability zero since T_G>0 a.s. These uniform exponential/double-exponential tails prove all centered absolute moments (integrate p x^(p−1) times both tails). In particular E T_G=a_G+O_d(1). This is a genuine all-profile center, not merely a bound using maximum twin size; many rare large twin classes do not automatically fix the leading loglog term.

The discrete process in rate-n superposition has uniform iid vertex sequence and marks, independent of iid interarrival times of law Exp(n). N_G depends only on the sampled vertices and marks and T_G is sum of the first N_G interarrival times. Hence E[T_G|N_G]=N_G/n, exactly cc(G)=nE T_G; alternatively Tonelli gives equality even before finiteness, and tails above imply E finite. For p≥2, conditional on N_G=m≥1, the centered independent exponential sum obeys \(E[|T_G-m/n|^p|N_G=m]\le C_p m^{p/2}/n^p\) by the standard independent centered moment inequality (e.g. Rosenthal; Exp(1) centered has all finite moments). Jensen conditional on N_G shows \(E(N_G/n)^{p/2}\le E T_G^{p/2}=O_{d,p}((1+\log n)^{p/2})\) since p/2≥1 and centered T moments bounded. Thus E|T_G−N_G/n|^p≤C_{d,p}((1+\log n)/n)^{p/2}→0 uniformly; 1≤p<2 follows from L². Triangle inequality proves centered discrete moment bound and (4).

## 5. Quantitative stability with asymptotically sharp constant

Suppose 2d divides n, set N=n/(2d), r=s/(2d), so number of complete bipartite components equals N−r. This integer r≥0 because n_d divisible by 2d. In K_{d,d}, the d clocks on either side sum to independent rate-d clocks, and each ring covers one in the other side until full. Thus component CDF \(Q(t)=(1-b_d(t))^2\), where b_d as above. Put S(t)=1−Q(t)=2b_d(t)−b_d(t)^2. For t→∞,
\[
 S(t)\sim\frac{2d^{d-1}}{(d-1)!}t^{d-1}e^{-dt},\qquad Q'(t)/S(t)\to d. \tag{10}
\]
The latter follows by differentiating b_d(t), whose derivative is \(-d e^{-dt}(dt)^{d-1}/(d-1)!\). Different complete bipartite components have independent completion times and are independent of the union G' of the other components, because their Poisson histories are independent.

For v in G' its twin size ≤d−1, so uniformly by (1), \(p_v(t)\le C_d(1+t)^{d-2}e^{-dt}\). Consequently for every η>0 there exists t_η depending only on d,η such that for all t≥t_η, \(p_v(t)\le \eta S(t)/(4d)\) and p_v(t)≤1/2. By (9) and log bound, the completion CDF of G' satisfies
\[
 F_{G'}(t)\ge\exp[-\eta s S(t)/(2d)]
 \ge Q(t)^{\eta r}, \quad t\ge t_\eta,
\]
where log Q=log(1−S)≤−S. Empty G' gives 1 and same formula. Therefore for all large times,
\[
 Q(t)^{N-(1-\eta)r}\le F_G(t)\le Q(t)^{N-r},\qquad t\ge t_\eta. \tag{11}
\]
The upper inequality in fact holds all t>0. This estimate controls arbitrary graph component sizes by local survival rates. The known He pointwise CDF bound \(F_G(t)\ge Q(t)^N\) holds at all positive times. We may use it, properly credited; alternatively the lower estimates below lose at most \(t_\eta Q(t_\eta)^N\) from early times using trivial F_G≥0, exponentially negligible even if s is a single nonzero integer. Thus the new asymptotic gap proof does not require trusting the earlier He theorem.

Define \(L(t)=-\log Q(t)>0\) for t>0, strictly decreasing from infinity to zero. By (10), \(-L'(t)/L(t)=Q'(t)/(Q(t)L(t))\to d\) since Q→1 and L~S. For real z>0 set
\[
 J(z)=\int_0^\infty L(t)e^{-zL(t)}\,dt.
\]
This is finite: at large t integrand O(S(t)), and on a bounded interval the function u exp(-z u) bounded, including t near0. We claim
\[
 z J(z)\longrightarrow 1/d. \tag{12}
\]
Take large fixed T. In t≥T, substitute u=L(t), strict monotone differentiable, and compare \(L(t)/(-L'(t))\) to 1/d within ±ε by increasing T. Then J over that tail is between \((1/d-\epsilon)\int_0^{L(T)}e^{-z u}du\) and \((1/d+\epsilon)\int_0^{L(T)} e^{-z u}du\). On t≤T, as z→∞, sup_{u≥L(T)} u e^{-z u}=L(T)e^{-z L(T)} for z≥1/L(T); multiply by T, negligible relative to 1/z. This proves (12), also for J restricted to t≥any fixed cutoff. All integrals here are nonnegative.

Write mean difference after Poissonization as
\[
 \frac{cc(B_n)-cc(G)}n = \int_0^\infty (F_G(t)-Q(t)^N)\,dt.
\]
By (11), for fixed 0<η<1 and t≥t_η,
\(F_G-Q^N\ge Q^N(e^{(1-\eta)r L}-1)\ge(1-\eta)r LQ^N\).
For early t use known He nonnegativity, or bound the negative area by t_η Q(t_η)^N. By (12) for restricted J the lower bound times n is \((1-\eta)(1+o_d(1))n r/(dN)\) minus exponentially small error. Since n r/N=s, this is \((1-\eta)(1+o_d(1))s/d\), uniformly over all nonzero s, as early error divided by s bounded by n times exponentially small quantity (s≥1). Let η↓0 to establish uniform (5), in the precise sense that inf of the ratio over graphs with s>0 has liminf≥1. At s=0 exact equality.

For the upper/lower precise cases, for 0≤v<N define
\[
 I(N,v)=\int_0^\infty(Q(t)^{N-v}-Q(t)^N)dt
 =\int_{N-v}^N J(z)\,dz.
\]
The identity follows by integrating derivative in z and Tonelli. For N−v>0 all terms finite. If s=o(n) and s>0, then r=o(N) and for z∈[N−r,N], \(J(z)=(1+o(1))/(dN)\) uniformly by (12). Upper bound mean gap ≤n I(N,r)∼s/d (because F_G upper all t), combining (5) proves (6). This includes bounded nonzero s with n→∞.

For r/N→a∈(0,1), (12) gives \(I(N,r)\to -\log(1-a)/d\) since both endpoints proportional to N and integrate 1/(dz). Equation (11) lower with v=(1−η)r similarly gives liminf≥−log(1−(1−η)a)/d, because removing the bounded early interval from I changes integral by at most \(t_\eta Q(t_\eta)^{N-(1-\eta)r}\le t_\eta Q(t_\eta)^{\eta N}\to0\), and true negative area negligible as above. Let η↓0, yields (7). For a=0, upper I→0 by (12) or s=0 equality, lower liminf≥0. For a=1, same lower I for v=(1−η)r tends −logη/d, arbitrary as η↓0, proving divergence. Upper I(N,N) not needed in this case, so no improper exponent issues. These arguments establish exact asymptotic stability even for sparse defects rather than merely a positive linear gap.

Finally (8) is immediate subtracting (4) from the B_n special case, since all n vertices in d-sized classes. If s=n then A_G≤n ell_n^{d−2}; this implies stated gap ≥(n/d)loglog n−O_d(n). To attain its coefficient for every fixed d≥2 along n multiples of 4d, take two disjoint labeled K_{d,d}, choose edges x_1 y_1 and x_2 y_2, where x_i in respective left parts and y_i right; remove them and add x_1 y_2 and x_2 y_1. Result simple d-regular, connected because K_{d,d} minus one edge connected for d≥2 and new cross edges join; more than 2d vertices hence not K_{d,d}. In each part all d−1 unswitched vertices retain identical full opposite part, and their class size exactly d−1 (switched vertex differs). For d=2 these classes singletons, all positive proportion statement still true. Thus at least a positive proportion (indeed (d−1)/d) of vertices in size d−1 classes, no size d, so disjoint union copies has A_G comparable to n ell_n^{d−2} and gap coefficient (n/d)loglog n+O_d(n). This demonstrates sharpness of the logarithmic correction for complete absence of extremal components.

## 6. Prior gates and limitations

Direct WRS full-text search 'Alon graph coupon collector regular extremal' returned exact earlier He WRS-P004482-v1, and direct source ID 2611.11345 returned this plus WRS-P005026-v1. We read both full primary records and explicitly credit their stronger all-order extremizer and growing-degree order result respectively. The former explicitly does not obtain uniform quantitative mean gap; neither states the local twin-profile center. Subsequent direct titles 'uniform neighbor coupon collector quantitative stability mean gap' and 'coupon collector twin neighborhood regular graph loglog', and full text 'coupon collector regular graph quantitative stability mean gap' and 'coupon collector twin neighborhood loglog' returned zero matches among 12,447 works and 12,635 PDF versions on December25. Indexed searches found the source and unrelated coupon collector models, no competing quantitative result. Novelty still provisional pending wider expert review. No first resolution of Alon's original clique-extremizer conjecture (Deng–Wang disproof), He exact Kd,d extremizer, fixed finite graph tail exponent, or growing-d optimal order is claimed. The distinction is uniform local control and quantitative stability/twin-profile centered laws for all fixed-d regular graph sequences. All estimates allow constants depending on fixed d; no uniformity as d→∞ or exact Gumbel fluctuation claim. Standard Poisson marked-process association, finite exponential races, Erlang tails, and centered independent-sum moment inequality are credited. No external review, Lean, or numerical experiments asserted.
