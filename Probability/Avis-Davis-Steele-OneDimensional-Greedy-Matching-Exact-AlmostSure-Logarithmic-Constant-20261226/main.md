# One-dimensional greedy Euclidean matching: exact logarithmic constant and Poisson stable-matching tail

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256 `48f62dee295ce474f187390e6a19bd84a6c0b7f9a5e1e8e385a692864e88aa98`. An author-hosted 1990 scan has been located; partial visual inspection only, final comparison pending. Priority provisional; not a first-solution claim.


**Internally audited candidate full answer to the 1988 Avis–Davis–Steele (ADS) one-dimensional logarithmic constant conjecture, §5 p155, together with an exact one-color Poisson stable-matching tail.** This uses the already-established pure-triple renewal coalescence transform of Faggionato–Roberto–Toninelli (FRT, 2014). The novel scoped argument is connecting this transform to actual deterministic nearest-pair matching on the line, proving the exact survivor law, controlling finite interval boundaries, and obtaining the a.s. limit with summable concentration. The 1990 Frieze–McDiarmid–Reed prior establishes expected order Θ(log n), so order alone is not new. The author-hosted published scan has now been located (see references). Its opening pages state the expected order bound and the finite exchangeable gap-bag recurrence is already prior (p. 667). The outstanding middle pages have not yet been visually verified; exact priority remains provisional. No claim to solve ADS's other higher-dimensional/open CLT questions.

## 1. Theorem

For independent identically distributed uniform points X_1,X_2,... in [0,1], let G_n be the sum of lengths obtained by repeatedly matching the globally closest two currently unmatched points among X_1,...,X_n and deleting them, until at most one remains. All pairwise distances among these points distinct almost surely except trivial symmetries (take a countable union over finite n); ties may otherwise be settled arbitrarily.

With γ the Euler–Mascheroni constant and natural logarithms,
\[
 \boxed{\lim_{n\to\infty}\frac{G_n}{\log n}=\frac{e^{-\gamma}}4\quad\text{almost surely and in all finite positive }L^p.} \tag{1}
\]
In particular the original ADS logarithmic constant exists, is explicitly about 0.140365, and \(EG_n\sim e^{-\gamma}\log n/4\). Using 2n instead of n points makes no difference to the leading logarithm.

For a rate-one Poisson process on the whole real line, define threshold-t greedy matching by processing eligible pairs of length ≤t in increasing length order, locally as below. The unmatched point process is a stationary renewal process with gap Laplace transform
\[
 g_t(s)=\tanh\left(\frac12\int_t^\infty e^{-sx}\frac{1-e^{-2x}}x\,dx\right),\qquad s>0,\ t>0. \tag{2}
\]
Its intensity is
\[
 \lambda(t)=\exp\left(-\int_0^t\frac{1-e^{-2x}}x\,dx\right)
 \sim \frac{e^{-\gamma}}{2t}\quad(t\to\infty). \tag{3}
\]
Threshold matchings consistent in t yield the usual perfect stable one-color matching almost surely. Consequently under Palm probability of the original unit-rate Poisson process the distance D to the matching partner obeys the exact tail
\[
 \boxed{P^*(D>t)=\lambda(t),\qquad t>0.} \tag{4}
\]
This also gives its sharp tail coefficient e^{-γ}/2, and intensity c general by spatial scaling t→ct. Formula (4) concerns same-color (one-set) matching, NOT the two-color stable marriage or online matching variants.

## 2. Deterministic one-dimensional threshold dynamics

For any locally finite point set whose initial gaps of length >t occur infinitely often in both directions, partition at all these gaps. Each resulting component has finitely many points, and no edge of length ≤t crosses such a gap. Threshold-t greedy matching is therefore well defined by the finite closest-pair algorithm on each component, stopping when every remaining distance exceeds t. Equivalently sort all eligible edges within each component and greedily accept if both endpoints still unmatched. This equivalence holds because the next minimally eligible length among unmatched points is exactly the earliest remaining acceptable edge in the fixed sorted order. In a finite component the shortest distance is between adjacent currently unmatched points.

If a pair with gap d between adjacent unmatched points is removed, its two neighboring gaps a,b together with d become one gap a+d+b. On the whole line, all finite-threshold components have larger gaps outside, so both outer neighboring gaps (not merely within-component neighbors) exist until removal at each step. A gap larger than t may be enlarged in this way, but cannot itself become ≤t. Hence the gap dynamics is pure triple coalescence triggered by the central smallest gap. Components remain independent for threshold edge decisions in the deterministic sense even if a merged inactive gap extends into the adjacent component. Increasing t preserves previous accepted shorter edges: use the finite larger-threshold components, where the lower-threshold edges are processed exactly as before because lower-threshold barrier gaps cannot be crossed. This proves consistency across thresholds, simultaneously on Poisson realizations by finite-component constructions.

The resulting full matching is stable if perfect: suppose two points would each prefer one another to their eventual partners. Their mutual distance is smaller than either eventual partner distance. At that threshold they were both unmatched and available; in their finite component the greedy edge could not have been rejected unless one was already matched with an even shorter edge. Contradiction. One can also appeal to the usual uniqueness of mutually closest matching for generic Poisson configurations (Holroyd–Pemantle–Peres–Schramm, Poisson matching arXiv:0712.1867). We shall prove perfection from the exact intensity tending to zero.

## 3. Exact renewal survivor law by finite-mesh triple-coalescence transform

We use as prior FRT, arXiv:1112.4630, Ann. Appl. Probab.24 (2014), *Universality for one-dimensional hierarchical coalescence processes with double and triple merges*, Lemma2.5(ii) and Theorem2.6(ii), γ=0 in their rate ratio (unrelated to Euler's constant). Verify its setting explicitly: an epoch on stationary renewal gaps initially supported on [d,d∞) where d>0, activates gaps in [d,d') for d<d'≤2d; the only rate is λ_a>0 on that interval, bounded continuous, zero outside. Such a gap annihilates both its endpoints, incorporating both adjacent gaps. New merged gap is at least 3d≥d', hence inactive in same epoch. Terminal law exists and is stationary renewal. If g(s) and g_new(s) denote old/new gap transforms, then exactly
\[
 \operatorname{artanh}g_{\rm new}(s)
 =\operatorname{artanh}g(s)-\int_{[d,d')}e^{-sx}\mu(dx),
 \qquad s>0, \tag{5}
\]
where μ old gap law. This is FRT Theorem2.6 equations (7),(8) at pure triple ratio γ=0 (their final comment explicitly gives the arctanh form); no mean-field approximation is used. We keep d'≤2d as in their assumptions even though 3d would suffice for inactivity in pure triples.

### 3a. Initial gaps bounded below

Take first a stationary renewal process with gap law μ_ε=Law(ε+Exp(1)), ε>0, and target threshold t>ε. For a finite mesh of thresholds ε=d_0<d_1<...<d_M=t with d_{i+1}≤2d_i, at each epoch run the pure-triple process with a continuous positive active rate (for example d_{i+1}-x on [d_i,d_{i+1}), zero above) to completion. FRT yields terminal stationary renewal gap law.

The transform of the initial gap law is g_ε,init(s)=e^{-εs}/(1+s). Its arctanh is Laplace transform of the positive locally finite measure
\[
 \mathcal H_\epsilon=\sum_{j\ge1,\ j\ {\rm odd}}\frac1j\,\mu_\epsilon^{*j}.
\]
Indeed the positive series converges at each s>0, and local finiteness follows by bounding mass on [0,K] by e^{sK} times that finite Laplace sum. The same representation applies to any current gap law μ supported on [d,∞). On [d,d') the higher odd convolutions j≥3 have zero mass since d'≤2d. Hence the measure whose transform is artanh g coincides exactly with μ on that active interval. Equation (5) says delete that restriction from the arctanh measure. Uniqueness of Laplace transforms of such positive locally finite exponentially integrable measures, or direct induction, therefore gives for every finite mesh the exact terminal transform
\[
 g_{\epsilon,t}(s)=\tanh\int_{[t,\infty)} e^{-sx}\mathcal H_\epsilon(dx). \tag{6}
\]
No dependence on mesh or rates remains.

We now identify this law with the deterministic nearest-pair threshold process rather than the random ordering inside fixed epochs. Initial gaps >t occur infinitely in both directions almost surely since iid renewal gaps have positive such probability. Cut at them; each component finite. The random epoch algorithm never accepts an edge crossing these gaps, since all future gaps containing that original gap are >t. Any finite observation window intersects only finitely many such components. All possible positive interpoint distances inside them are finitely many and almost surely distinct, and none equals the fixed threshold t (each is a sum of continuous independent spacings). Along a sequence of meshes whose maximum step tends to zero, eventually no two such distances fall in the same mesh cell. Considering components separately, inside one epoch there can then be at most one eligible possible endpoint pair in a component; if its endpoints both currently present and adjacent, its positive active clock rings by epoch completion and it is removed; otherwise it is irrelevant. Newly generated gaps are inactive in that epoch. Thus all decisions within each observed component coincide exactly with deterministic increasing-length processing for every sufficiently fine mesh, regardless of the positive-rate clock ordering in other components. The terminal point set on every bounded observation window is therefore eventually the deterministic threshold survivor set, almost surely under any coupling of the epoch clocks conditional on the initial configuration (each eligible pending singleton rings a.s.; countably many components/meshes). Since every terminal law is the same stationary renewal law (6), deterministic survivors also have that law. This is the key passage from stochastic coarse epochs to actual greedy ordering; no assumption that a fixed coarse epoch itself has the same deterministic matching.

### 3b. Remove the artificial positive lower gap cutoff

As ε↓0, μ_ε→Exp(1). One can couple the initial stationary renewal point processes so that their points converge locally to the stationary rate-one Poisson process, by using common independent Exp gaps on both sides plus ε and the standard size-biased central interval sampled by convergent inverse distribution functions, with common independent uniform position of the origin in it. In detail, the ordinary gap means converge to1, and their size-biased distributions converge (domination by integrable x under shifted Exp); outward gaps are iid independent of the central interval in the stationary renewal construction. On any bounded region only finitely many limiting points and their neighbors occur, so the positions converge one-by-one and no new extra points can enter a window avoiding limiting endpoint points. Choose Poisson initial barrier gaps >t on both sides of the observation window. Their corresponding perturbed gaps remain >t for all small ε, and the finite point list between them converges. Within this finite list all possible distances distinct and none equals t almost surely, so deterministic threshold matching decisions eventually exactly agree under perturbation. This establishes local convergence of threshold survivor point processes.

On the transform side, for each fixed s>0 and t, (6) converges to the analogous transform using
\[
 \mathcal H_0=\sum_{j\ {\rm odd}}\frac1j\,\mu_0^{*j},\quad \mu_0=\operatorname{Exp}(1).
\]
Indeed each convolution can be coupled by adding jε to the unshifted sum, which has continuous law and no atom at t. The Laplace tails dominated in the series by \((1+s)^{-j}/j\); the masses of these measures on [0,t) also converge by domination \(e^{st}(1+s)^{-j}/j\). The density of \(\mathcal H_0\) is
\[
 \sum_{j\ {\rm odd}} \frac1j\frac{e^{-x}x^{j-1}}{(j-1)!}
 =\frac{e^{-x}\sinh x}{x}=\frac{1-e^{-2x}}{2x} \quad(x>0).
\]
This proves the transform (2) as candidate limit.

For completeness the limiting point process is indeed stationary renewal with this gap law and no lost intensity. Write J_{\epsilon,t}(s)=2∫_{[0,t)}e^{-sx}\mathcal H_\epsilon(dx). Equation (6) and arctanh initial transform give
\[
 1-g_{\epsilon,t}(s)
 =\frac{2 B_{\epsilon,t}(s)}{1+B_{\epsilon,t}(s)},\qquad
 B_{\epsilon,t}(s)=
 \frac{1-g_{\epsilon,\mathrm{init}}(s)}{1+g_{\epsilon,\mathrm{init}}(s)}
 e^{J_{\epsilon,t}(s)}.
\]
As s↓0, \(1-g_{\epsilon,\mathrm{init}}(s)\sim(1+\epsilon)s\), so the gap mean exists and equals
\((1+\epsilon)\exp(J_{\epsilon,t}(0))\), by monotone convergence of \((1-e^{-sD})/s\). These converge to \(\exp(J_{0,t}(0))\), finite. Pointwise Laplace limit (2) tends to1 at s↓0 (the same expression with initial mean1), so is probability-law weak limit by continuity theorem. Its mean is \(\exp(J_{0,t}(0))\) by derivative. Weak gap convergence plus convergence of first moments entails size-biased gap weak convergence (uniform integrability for nonnegative variables follows from truncated first moment convergence). Consequently the associated stationary renewal processes converge by the central-interval construction and gap coupling just described (supports of terminal gaps ≥t). Their limit is the renewal process with gap transform (2). By the already-established local convergence of the actual deterministic processes to Poisson-input threshold survivors, it is precisely that process. Its reciprocal mean is (3). Finally the standard elementary exponential integral identity
\[
 \int_0^t(1-e^{-2x})/x\,dx=\log(2t)+\gamma+E_1(2t),\quad
 E_1(y)=\int_y^\infty e^{-u}du/u
\]
follows by differentiating both sides and comparing at zero (or the defining Euler constant limit). As E_1(2t)→0, the intensity equivalent in (3) follows.

Since stationary survivor counts have intensity λ(t)→0, the decreasing set of infinite-time unmatched points has zero expected count in each bounded interval, so is empty almost surely. Hence the consistent matching is perfect and stable as in Section 2. By the Campbell/Palm formula, expected surviving-point count per unit length equals unit initial intensity times Palm probability its matching partner is at distance >t. This proves exact (4).

## 4. Uniform exponential concentration of renewal counts for mesoscopic thresholds

Let Y_t denote a gap under (2), mean m_t=1/λ(t). We need uniform estimates for t≥1, not merely convergence of a rescaled law at t→∞. For complex s near zero, use the previous expression with ε=0:
\[
 g_t(s)=\frac{1-B_t(s)}{1+B_t(s)},\quad
 B_t(s)=\frac{s}{s+2}e^{J_t(s)},\quad
 J_t(s)=\int_0^t e^{-sx}\frac{1-e^{-2x}}x\,dx.
\]
For t≥1, J_t(0)≤C+log t, by splitting the integral at1 and bounding the tail by 1/x. For |s|≤b/t with b small,
\[
 |J_t(s)-J_t(0)|\le |s| e^b t\le b e^b
\]
using |e^{-sx}−1|≤|s|xe^{|s|x}. Also |s+2|≥2−b. Thus |B_t(s)|≤C' b uniformly over t≥1 and that disk. Choose b positive enough small that this ≤1/2. Then g_t is analytic and bounded by3 on |s|≤b/t. The derivatives at s↓0 of the original probability transform for positive s give E Y_t^k by monotone convergence (each finite s derivative exists), and the analytic function has finite derivatives at zero. Cauchy coefficient bound now gives E(Y_t/t)^k/k!≤3 b^{-k}; summing for 0<b'<b yields
\[
 \sup_{t\ge1} E e^{b'Y_t/t}<\infty. \tag{7}
\]
Moreover m_t/t is bounded above and away from zero on t≥1 by the explicit J_t(0) expression and its asymptotic.

The first forward residual gap of a stationary renewal process has law uniform on its size-biased central gap. Bound its exponential moment after scaling by t using (7) with slightly larger exponent and divide by the mean m_t/t bounded away from0. The gaps following the first point are iid with law Y_t, independent of the first forward residual. Thus if N_t([0,L]) is the number of whole-line threshold survivors in [0,L], then for every fixed η∈(0,1) and all t≥1,L/t sufficiently large,
\[
 P\left(\left|N_t([0,L])-L\lambda(t)\right|>\eta L\lambda(t)\right)
 \le C_\eta e^{-c_\eta L/t}. \tag{8}
\]
Details: for Z_t=Y_t/t, its mean uniformly in [c,C] and uniform exponential moment imply \(\log E e^{u(Z_t-EZ_t)}\le C_1 u^2\) for all |u|≤small fixed u_0 by Taylor and exponential domination. For number above (1+η)L/m_t, the first N−1 iid gaps must fit within L, so their sum deviates downward by order ηL/t, with N of order L/t; exponential Markov gives exp(−cη L/t). For number below (1−η)L/m_t, if the first residual is ≤ηL/4, then the appropriate first \(\lfloor(1-\eta)L/m_t\rfloor\) gaps must overshoot remaining distance at least \((1-\eta/4)L\), an upward deviation of order η L/t; the same bound applies. Residual exceeding ηL/4 has exponential bound from its normalized mgf. Integer floors absorbed for L/t large. For t restricted to ≥1 and L/t diverging these constants are uniform.

## 5. Deterministic boundary comparison

Fix interval I=[0,L], Poisson point realization and threshold t≤L. Let V_I(t) be survivor count in finite-point threshold greedy matching restricted to original points in I. Let N_t(I) be whole-line threshold survivor count there. We compare exactly up to boundary-crossing edges.

First note two simple deterministic facts. (i) For any finite weighted graph with distinct-edge order fixed, inserting or deleting a single vertex changes the cardinality of the greedy matching (processing edges in increasing order, accepting both endpoints free) by at most one. Indeed the symmetric difference of the two matchings has alternating path/cycle components. A component not involving the changed vertex is impossible: its earliest differing edge e accepted in one was rejected in the other; since it exists in both graphs, it must have met an earlier accepted edge there. That edge cannot be common to both matchings (then e would be blocked in both), so it is a differing edge in the same component, contradiction. Thus at most one differing component, an alternating path (changed vertex endpoint), whose two edge counts differ by at most one. This proof applies with a fixed eligibility threshold too.

(ii) Whole-line greedy matching edges are noncrossing (in the sense of crossing endpoint order; nesting allowed): if x<u<y<v with pairs (x,y),(u,v), whichever accepted first would enclose an unmatched endpoint at that time, contradicting adjacency/minimal length. For nested pairs \([a,b]\supset[x,y]\), the inner pair must be accepted first; while it is selected both outer endpoints are still unmatched. All distances between current unmatched points are at least y−x in that finite threshold component, so x−a and b−y each ≥y−x. Hence b−a≥3(y−x). These statements apply to crossing-boundary edges also: overlapping/nested intervals belong to a common t-component since an initial gap >t could not be crossed by any eligible edge.

Let b_t be the number of whole-line accepted edges of length≤t with exactly one endpoint in I. Remove their b_t interior endpoints from the finite original point set. The remaining internal whole-line matching edges coincide with the greedy threshold matching of this reduced finite set: process the internal edges in the same increasing length order; all omitted endpoints are removed, and whether any nonomitted endpoints are available for an internal edge depends only on the earlier internal matches, since neither can be matched outside I. This proves the assertion by induction over the ordered eligible edges. Equivalently the unaffected internal matches from the whole-line algorithm survive the deletion; independent original t-components can be merged into a common ordering because no eligible edge crosses their barriers.

Let M_I be number of finite matching edges on original I points, H_I the number of internal whole-line threshold matching edges. By (i), |M_I−H_I|≤b_t. Since \(V_I=N_I-2M_I\), \(N_t(I)=N_I-2H_I-b_t\) for original N_I points,
\[
 |V_I(t)-N_t(I)|\le3b_t. \tag{9}
\]
This is not an assumption of local agreement near each boundary; long alternating dependencies are permitted, but their cardinality effect is bounded.

For each of the two cuts at 0,L, any threshold matching edges crossing that cut are nested by (ii). The lengths in ascending order grow by factor≥3, and are at most t≤L. Their endpoints lie in [−L,2L]. If the minimum positive spacing between distinct original points in that interval is at least L^{-K}, then there are at most \(1+(K+1)\log_3 L\) such edges per cut. This bounds even the number of whole-line pairs straddling both cuts (they are harmless double counts for the desired upper bound). Consequently b_t=O_K(log L) simultaneously for all t≤L. For unit-rate Poisson, the expected number of pairs of distinct points in [−L,2L] at distance less than L^{-K} is at most C L^{1-K} by the second factorial moment density; hence failure probability O(L^{1-K}). Taking for example K=6 gives a polynomially small summable error even after conditioning on N_I=n≈L.

## 6. Integrate survivor counts, condition back to uniform points

Choose L=n, a positive integer tending to infinity, and first work under full-line Poisson law. Let G_I be total finite greedy length in I for all N_I points. If S∞=N_I mod2 (0 or1), each accepted matching edge of length d contributes two to V_I(t)−S∞ exactly when t<d. Thus the exact nonnegative integral identity (all edges ≤L) is
\[
 G_I=\frac12\int_0^L(V_I(t)-S_\infty)\,dt. \tag{10}
\]
For t>0 the survivors in I are pairwise separated by distance >t (at threshold completion); hence V_I(t)≤L/t+1. This gives deterministic upper bound on the long-edge integral: for \(t\in[L^{1-\varepsilon},L]\) and fixed ε∈(0,1),
\[
 0\le\frac12\int_{L^{1-\varepsilon}}^L(V_I(t)-S_\infty)\,dt
 \le\frac L2\varepsilon\log L+\frac L2.
\]
For t∈[0,T_0] fixed, contribution ≤N_I T_0/2; conditioned N_I=n=L this is O(L), negligible relative to Llog L.

Fix η>0, ε>0 and choose T_0≥1 large enough that \(t\lambda(t)\) is between (1−η)A and (1+η)A for t≥T_0, where \(A=e^{-\gamma}/2\). Between T_0 and L^{1−ε} choose geometric thresholds with multiplicative ratio 1+η, include both endpoints (last ratio≤1+η); number O_η(log L). By (8), at every one of these thresholds whole-line count lies within relative η of Lλ(t), except on an event of probability \(O_\eta(\log L\,e^{-c_\eta L^\varepsilon})\). The counts decrease in t by consistency, so between consecutive thresholds sandwich them by their endpoint counts. As t ratio≤1+η and λ(t)≈A/t throughout, this yields
\[
 (1-O(\eta)) A L/t\le N_t(I)\le(1+O(\eta)) A L/t\quad
 (T_0\le t\le L^{1-\varepsilon})
\]
simultaneously, with constants tending to zero relative error as η↓0. Add (9) and the simultaneous O(log L) boundary comparison on its event. On this truncated range the additive error after integration is \(O(L^{1-\varepsilon}\log L)=o(L\log L)\). Subtracting S∞ costs at most L. Therefore
\[
 (1-O(\eta))\frac A2(1-\varepsilon)-o(1)
 \le \frac{G_I}{L\log L}
 \le (1+O(\eta))\frac A2(1-\varepsilon)+\frac\varepsilon2+o(1)
\]
on the combined good event and N_I=L, using the early and late estimates. For any fixed precision choose ε,η sufficiently small then n sufficiently large. The unconditioned failure probability of the good event is at most
\( C_\eta\log L\,e^{-c_\eta L^\varepsilon}+C L^{1-K}\), K=6.

Now condition on Poisson N_I=n=L. By Stirling its probability is asymptotic to (2πn)^{-1/2}. The conditional failure probability is at most a constant times √n times the above sum, hence summable in n. Given N_I=n, the point locations in [0,n] are iid uniform up to ordering. After scaling by 1/n their greedy total cost is G_I/n because ordering distances unaffected. Thus for the actual nested iid uniform sequence X_1,...,X_n, the probability its G_n/log n differs from A/2=e^{-γ}/4 by a prescribed positive tolerance is summable: the distribution for each n is exactly the conditioned one just proved, and Borel–Cantelli does not need independence of events across n. Apply for a countable sequence of tolerances tending to zero. This proves a.s. convergence in (1), including odd n with final parity term ≤1.

Finally deterministic packing gives \(V_{[0,1]}(t)-S_\infty\le \min(n,1/t+1)\). Integrate from0 to1 as in (10), split at1/n, to get \(G_n\le O(1)+(\log n)/2\) uniformly on all generic finite input sets. Hence normalized variables uniformly bounded for n≥2; dominated convergence proves all finite positive L^p and expectation asymptotic. This also agrees with the prior worst-case logarithmic order; no new worst-case claim.

## 7. Precise sources and prior

- D. Avis, B. Davis, J.M. Steele, *Probabilistic Analysis of a Greedy Heuristic for Euclidean Matching*, Probability in the Engineering and Informational Sciences 2 (1988), 143–156, DOI10.1017/S0269964800000711. §5 printed p155 explicitly conjectures \(G_n\cong c\log n\) almost surely for iid U[0,1]. Source PDF mirror of the printed author paper https://scispace.com/pdf/probabilistic-analysis-of-a-greedy-heuristic-for-euclidean-2ccfvm1ltd.pdf#page=16, official publication https://www.cambridge.org/core/journals/probability-in-the-engineering-and-informational-sciences/article/abs/probabilistic-analysis-of-a-greedy-heuristic-for-euclidean-matching/BF88214FD88F3A8CDADDD8242AD391F0. Their definition matches our floor(n/2) closest-pair scheme. §5 also asks expected divergence, higher dimensions etc.; only 1D a.s. exact conjecture addressed.
- A. Frieze, C. McDiarmid, B. Reed, *Greedy Matching on the Line*, SIAM J. Comput.19 (1990) 666–672, DOI10.1137/0219045, official https://epubs.siam.org/doi/10.1137/0219045. Abstract states \(EG_{2n}=\Theta(\log n)\), answering the order/divergence question. An author-hosted scan is available at https://www.math.cmu.edu/~af1p/Texfiles/GREEDYMATCH.pdf. Pages 666–668 and 672 were visually checked by a research worker; p. 666 states the expected logarithmic lower bound and p. 667 gives the finite exchangeable spacing-bag deletion/merger recurrence (prior, not newly discovered here). The three middle pages remain unverified due to an access error on subsequent retrieval. We claim no priority on that prior result or any further theorem it may contain. Its later indexed citations still describe expected logarithmic order; no matching a.s. constant result identified in conventional current search.
- A. Faggionato, C. Roberto, C. Toninelli, *Universality for one-dimensional hierarchical coalescence processes with double and triple merges*, Ann. Appl. Probab.24 (2014), arXiv:1112.4630, https://arxiv.org/pdf/1112.4630. Exact prior Lemma2.5 and Theorem2.6(ii) pure triple case, condition 2.2(A1,A2), initial-law and stationary renewal structure in §2.1; good limit renewal theory already established. We do NOT claim the arctanh coalescence transform or its scaling distribution as new; the finite-mesh deterministic threshold identification, explicit Poisson law, and boundary/concentration integration underpin our particular claim.
- A. Holroyd, R. Pemantle, Y. Peres, O. Schramm, *Poisson matching*, AIHP45 (2009) 266–287, arXiv:0712.1867, https://arxiv.org/abs/0712.1867 and https://www.numdam.org/item/AIHPB_2009__45_1_266_0/. Prior perfect stable matching via mutually closest deletion and tail upper order r^{-d} with infinite dth moment in one-color case. The exact 1D Palm tail function (4) here is more specific; we don't claim the stable matching existence, general dimension bound, or two-color behavior as new.
- Conventional current direct source/title and author searches for ADS 1D exact logarithmic constant, FMR 1990 asymptotics, one-color Poisson stable matching exact tail and min-driven triple coalescence located these papers and distinct online/two-color matching work, not an exact matching theorem with this constant. Exact live repository search “Avis Davis Steele greedy matching” zero. Specialist priority provisional and incomplete 1990 full-paper comparison caveat retained. No external review or publication claim.
