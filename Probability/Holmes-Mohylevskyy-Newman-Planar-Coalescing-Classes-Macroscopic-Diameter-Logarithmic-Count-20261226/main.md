# Macroscopic diameter of killed planar coalescing classes: sharp-scale high-probability solution to Holmes–Mohylevskyy–Newman

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `a10bb388f8836029fddbdadfd8b82b442dcd0416807047820b3dc3d186b0c2ef`. No external peer review or settled priority.

December 26, 2026. Internal cold mathematical/source audits passed; priority provisional.

## Source, scope, prior

M. Holmes, Y. Mohylevskyy, C. M. Newman, *The voter model chordal interface in two dimensions*, J. Stat. Phys. 159 (2015), 937–957, DOI 10.1007/s10955-015-1198-9, arXiv:1409.0136v1 https://arxiv.org/pdf/1409.0136 . Section 3 printed p12, final paragraph following Conjecture 3.4, explicitly asks whether there exist constants \(c,c'>0\) such that
\[
\liminf_{L\to\infty}\mathbb P\big(\exists x,y\in B_L:\ |x-y|>cL,\ \tau^{xy}<\tau^x_L\wedge\tau^y_L\big)\ge c'.
\]
The event is understood in their coalescing system: two walks started from interior vertices, killed when first reaching the boundary, belong to the same coalescing class if they meet before either is killed. Their model is the triangular-lattice rhombic box \(B_L\) with \(L\) sites per side; independent rate-one Poisson graphical voter arrows yield the law of coalescing rate-one simple symmetric walks. We use no assumptions on the boundary votes. The author-hosted published revision (indexed at https://researchers.ms.unimelb.edu.au/~mholmes1%40unimelb/voter_interface.pdf, p18) retains exactly this open question. Source Theorem 3.1 and equations (13),(20) prove a central expected class-size fraction between constants times \((\log L)^{-713}\) and \((\log L)^{-1}\), also bounding the maximum expected fraction above by order \((\log L)^{-1/2}\).

Prior gate: live math repository exact source ID 1409.0136 and author trio returned zero. Conventional indexed searches for exact title/source ID/author names and coalescing-class diameter question, including queries with aiXiv and TrueTuring, returned the original source but no exact subsequent solution. Godrèche–Picco, *Interfaces of the two-dimensional voter model in the context of SLE*, arXiv:2405.20885, J. Stat. Mech. (2024) 113203, DOI 10.1088/1742-5468/ad8225, gives scaling/numerical evidence for the distinct interface straightness Conjecture 3.4, not the coalescing-class diameter theorem proved here. Classical random walk estimates, and especially the original source's difference-walk potential estimate (18)–(20), are credited; no new claim for them. The novel candidate argument is the independent collision-graph isolation mechanism. No claim of externally established priority.

## Main results

Write \(D_L=B_L^\circ\) for the interior, and let \(C_L(x)\) denote the source's actual killed coalescing class of \(x\). Use Euclidean distances in the triangular-lattice embedding, and set
\[
\mathcal D_L=\max_{x\in D_L}\operatorname{diam}(C_L(x)).
\]
Then
\[
\frac{\mathcal D_L}{\operatorname{diam}(B_L)}\xrightarrow{\mathbb P}1.
\tag{1}
\]
In particular the exact source open question has an affirmative answer with probability tending to one for every fixed \(c<\lim_{L\to\infty}\operatorname{diam}(B_L)/L\).

More strongly, for any two disjoint positive-area open subboxes \(A,B\) having closures inside the limiting unit rhombus \(D\), separated by positive distance, let \(A_L=(LA)\cap D_L\), \(B_L^*=(LB)\cap D_L\) (choose coordinates centered identically for all scales, harmless lattice rounding). Then, for some constant \(c_{A,B}>0\),
\[
\mathbb P\left(\#\{\text{distinct coalescing classes meeting both }A_L,B_L^*\}\ge
c_{A,B}\frac{\log L}{(\log\log L)^2}\right)\longrightarrow1.
\tag{2}
\]
Here \(B_L^*\) denotes the second sampling box, not the full rhombic domain. This strengthens (1) without asserting a limit law for the number of classes.

Finally the center \(o_L\) satisfies
\[
\mathbb E|C_L(o_L)|=\Theta(L^2/\log L).
\tag{3}
\]
The same holds uniformly over starting vertices at distance at least \(\epsilon L\) from the boundary for each fixed feasible \(\epsilon>0\), and the upper bound \(O(L^2/\log L)\) holds uniformly over all interior vertices. This improves the central lower logarithmic exponent in the source. The order of the largest class by cardinality is not determined here, and no interface geometry, connected-component diameter, or SLE statement is made.

## 1. Elementary killed-walk estimates

Let \(X,Y\) be independent continuous-time rate-one nearest-neighbor triangular-lattice simple symmetric walks killed at their first visits to \(\partial B_L\). Write \(T_X,T_Y\) for killing times, \(\sigma=\inf\{t\ge0:X_t=Y_t\}\) for their first meeting, with cemetery states never counted. Let
\[
h_L(x,y)=\mathbb P_{x,y}(\sigma<T_X\wedge T_Y).
\]
When \(x=y\in D_L\), this is one. Constants below may depend on fixed geometric margin but not \(L\) or the vertices within their stated scope.

**Diffuse upper estimate.** Uniformly in \(x\in D_L\),
\[
\sum_{y\in D_L}h_L(x,y)\le C L^2/\log L.
\tag{4}
\]
This is already the original source's equation (20) after normalization; we include an equivalent derivation. Before meeting, the difference of independent unrestricted walks is a rate-two symmetric triangular-lattice walk started at \(x-y\). If a meeting occurs before either kills, the difference hits zero before exiting a disk of radius \(RL\), where a fixed \(R\) is chosen strictly larger than the normalized domain diameter. The standard two-dimensional potential kernel \(a(z)\) is harmonic off zero, vanishes at zero, and satisfies
\[
a(z)=c_0\log |z|+O(1)\quad(z\ne0),
\]
with constant \(c_0>0\) for the full-rank symmetric finite-range walk. Classical reference used by the source: Lawler–Limic, *Random Walk: A Modern Introduction*, Cambridge 2010, Thm 6.4.3 (hitting probability estimate); the potential-kernel asymptotic yields exactly the same bound by optional stopping at zero or disk exit. On disk exit \(|z|\in[RL,RL+1]\); hence, if \(|z|\le \operatorname{diam}(B_L)\),
\[
\mathbb P_z(\tau_0<\tau_{\mathrm{exit}(RL)})
\le \frac{C[1+\log(RL/(1+|z|))]}{\log L}.
\]
Indeed set \(M=\max_{\mathrm{exit}}a(w)=c_0\log L+O(1)\); harmonic stopping gives \(a(z)\le M\mathbb P_z(\text{exit before zero})\), and the displayed upper follows; at zero the same bound holds with enlarged \(C\). Summation over \(y\) uses the shell count \(O((r+1)^2)\) within radius \(r+1\), or dyadic annuli of radii \(RL2^{-j}\), whose weighted geometric sum is \(O(L^2)\). This proves (4).

Consequently if \(V\) is an independent initial random vertex (possibly a subprobability law on \(D_L\), with residual mass killed) with \(\sup_y\mathbb P(V=y)\le C_1/L^2\), then for any fixed \(x\)
\[
\mathbb P_{x,V}(\text{meeting before killing})\le CC_1/\log L.
\tag{5}
\]
The same bound for a surviving independent walk's position at any deterministic time \(t\ge0\) follows because the killed transition kernel \(p_t^D(x,y)\) is symmetric and substochastic, giving \(\sup_y\sum_x \mathbb P(V=x)p_t^D(x,y)\le C_1/L^2\). The bound is uniform in time, so it also holds at a random time independent of that untouched walk, even conditional on all information determining that time.

**Interior lower estimate.** For every fixed margin \(\epsilon>0\), there is \(c_\epsilon>0\) such that for all sufficiently large \(L\), for all \(x,y\) at distance at least \(\epsilon L\) from \(\partial B_L\),
\[
h_L(x,y)\ge c_\epsilon/\log L.
\tag{6}
\]
We prove the needed killed heat-kernel estimate and local-time comparison.

For unrestricted rate-one walk, Fourier inversion of its characteristic exponent gives \(\sup_z p_t(z)\le C/(1+t)\). The local central limit theorem, or directly dominated convergence in the rescaled Fourier integral, gives \(p_t(z)\ge c/t\) uniformly for \(|z|\le\sqrt{t}\) and \(t\) sufficiently large. To be explicit, in lattice coordinates the exponent is \(\psi(\theta)=1-\frac16\sum_{e}\exp(i\theta\cdot e)\), nonnegative and quadratic with positive definite covariance at zero, no other zeros in a fundamental Fourier torus. Rescaling \(\theta=t^{-1/2}v\) gives a Gaussian limit uniformly for \(z/\sqrt t\) in a compact set, by an integrable Gaussian bound near zero and exponentially small remainder away from zero. The Gaussian density has a positive minimum on the indicated compact set. The global upper bound follows from the same integral without the oscillating phase. These are classical local CLT facts, no novelty asserted.

Set \(s=\eta L^2\) with \(\eta>0\) sufficiently small depending on \(\epsilon\), and allow \(s\in[\eta L^2,2\eta L^2]\). For \(x,y\) with boundary margin \(\epsilon L/2\), the unrestricted paths from \(x\) to \(y\) in time \(s\) that hit the boundary can be split according to whether a boundary hit happens in the first or second half. The contribution of hits in the first half is at most
\[
\mathbb P_x(T_X\le s/2)\sup_z p_{s/2}(z,y).
\]
This follows by conditioning at deterministic \(s/2\), allowing unrestricted continuation. The second-half contribution is bounded by the same expression with \(x,y\) interchanged by reversibility of unrestricted walk path probabilities from \(x\) to \(y\). In either case the exit probability is at most \(C s/(\epsilon L)^2\): the unrestricted centered coordinate martingale has quadratic variation expectation \(O(s)\) and Doob maximal bound, while a boundary hit needs displacement at least \(\epsilon L/2\). The global kernel upper estimate supplies an upper bound \(C/s\) for the final factor. Thus the total bad contribution is at most \(C\eta\epsilon^{-2}/s\). For \(\eta\) small enough compared to the lower local CLT constant, whenever \(|x-y|\le\sqrt{s}\), we have
\[
p_s^D(x,y)\ge c/(2s)\ge c'/L^2.
\tag{7}
\]
Boundary margin is used only to choose \(\eta\).

Now connect arbitrary \(x,y\) of margin \(\epsilon L\) by their straight segment; the Euclidean inner parallel rhombus is convex, so the segment has the same margin. Choose a fixed integer \(m\) so large that splitting into \(m\) steps places nodes at distance at most \(\sqrt\eta L/4\). Around each of the \(m-1\) intermediate nodes take all lattice sites in a Euclidean ball of radius \(\sqrt\eta L/8\), at least \(c_\eta L^2\) sites for large \(L\). Choose \(\sqrt\eta\) small compared to \(\epsilon\), so these sites have margin \(\epsilon L/2\). Adjacent chosen sites then have distance \(\le\sqrt{s}\), and endpoints are included. Summing Chapman–Kolmogorov over only these intermediate sites, each transition bounded below by (7), gives
\[
p_{ms}^D(x,y)\ge (c'/L^2)^m(c_\eta L^2)^{m-1}\ge c''_\epsilon/L^2
\]
uniformly \(s\in[\eta L^2,2\eta L^2]\). Thus the killed kernel is at least \(c_\epsilon/L^2\) on a time interval of length \(m\eta L^2\).

The occupation time of common sites of the two independent killed walks is
\[
J=\int_0^{T_X\wedge T_Y}{\bf1}_{\{X_t=Y_t\}}\,dt.
\]
By independence and kernel symmetry,
\[
\mathbb E_{x,y}J=\int_0^\infty\sum_z p_t^D(x,z)p_t^D(y,z)dt
=\int_0^\infty p_{2t}^D(x,y)dt\ge c_\epsilon.
\tag{8}
\]
The last step integrates over the just-derived time interval. Conversely the diagonal integral is at most \(C\log L\), uniformly \(z\in D_L\). For \(t\le L^2\), bound by unrestricted \(C/(1+t)\). For \(t>L^2\) split at time \(L^2\):
\[
p_{2t}^D(z,z)\le \frac{C}{L^2}\sum_w p_{2t-L^2}^D(z,w)
=\frac{C}{L^2}\mathbb P_z(T_X>2t-L^2).
\]
Integrating gives \(O(L^{-2})\mathbb E_z T_X=O(1)\); the uniform mean exit bound \(O(L^2)\) follows by optional stopping the squared centered unrestricted walk minus its deterministic variance rate, at \(T_X\wedge u\), since the stopped walk remains in the domain of diameter \(O(L)\), then \(u\to\infty\). By the strong Markov property at first meeting,
\[
\mathbb E_{x,y}J
=\mathbb E_{x,y}\left[{\bf1}_{\{\sigma<T_X\wedge T_Y\}}
 \mathbb E_{X_\sigma,X_\sigma}J\right]\le C\log L\,h_L(x,y).
\tag{9}
\]
Combining (8),(9) proves (6), including any coincident starts.

## 2. Collision graph of independent paths: small overlap relative to edge count

Fix two sampling boxes \(A_L,B_L^*\) as above. For \(L\) large set
\[
k=\left\lfloor\frac{\log L}{\log\log L}\right\rfloor.
\]
Sample \(k\) starting vertices independently and uniformly with replacement in each box, and conditional on them run \(2k\) independent killed walks \(X_1,\ldots,X_{2k}\). All starts and innovations independent. Each start law puts maximum \(O(L^{-2})\) mass at any site, constants depending only on the fixed boxes. Distinguish sampled labels even if they share a starting vertex (initial collisions will be counted). For every pair of distinct labels draw an undirected edge if their independent paths meet strictly before both are killed. This graph is a tool on independent paths, not the coalescing partition itself.

Let \(I_{ij}\) be an edge indicator. By (5), for every pair \(\mathbb E I_{ij}\le C/\log L\); for cross-box pairs lower (6) gives \(\mathbb E I_{ij}\ge c/\log L\).

**Wedge bound.** For three distinct labels \(i,j,l\),
\[
\mathbb E[I_{ij} I_{il}]\le C/(\log L)^2.
\tag{10}
\]
Split according to which of the two first meeting times comes earlier; ties may be included in both. On the event \(\sigma_{ij}\le\sigma_{il}<T_i\wedge T_l\), with \(\sigma_{ij}<T_i\wedge T_j\), condition on the paths \(X_i,X_j\) stopped at their first valid meeting. On finiteness of that meeting, their stopping time and its shared site depend only on these two independent paths (do not condition on the order event or on any absence of earlier collision with label \(l\)). The untouched walk \(X_l\), independent of the stopped information, has at this time a killed-position law with point masses bounded by its initial \(O(L^{-2})\) bound. If the second meeting is later or equal, it is a meeting of the future of \(X_i\) and this untouched walk; dropping any further condition, its conditional probability is at most \(C/\log L\) by the strong Markov property and (5). In particular equality of the two meetings is included by the valid convention \(h_L(x,x)=1\). Multiply by the probability of the first valid \(ij\) meeting, itself at most \(C/\log L\). Reverse roles \(j,l\) for the other order. This proves (10). No conditional independence after imposing a global first-collision event is assumed.

Let \(N_\times=\sum_{i\in A,j\in B}I_{ij}\) count cross-box edges. Then
\[
c k^2/\log L\le \mathbb E N_\times\le C k^2/\log L.
\]
Indicators for disjoint pairs of labels are independent because they depend on disjoint independent paths and starts. Diagonal variances are bounded by the expectation of the indicators, and overlapping distinct pairs have covariance at most the bound (10). Hence
\[
\operatorname{Var}(N_\times)\le C(k^2/\log L+k^3/(\log L)^2).
\tag{11}
\]
Relative to \((\mathbb E N_\times)^2\), the bound is \(O(\log L/k^2+1/k)=o(1)\). Chebyshev implies \(N_\times\ge c k^2/(2\log L)\) with probability tending to one.

Let \(W=\sum_i {d_i\choose2}\) count all (unordered edge) wedges in the full collision graph, including within-box edges. By (10), \(\mathbb E W\le C k^3/(\log L)^2=o(k^2/\log L)\) since \(k/\log L\to0\). Markov gives \(W=o_{\mathbb P}(k^2/\log L)\). Any edge that is not an isolated-edge component (both endpoints degree one) belongs to at least one wedge. Each wedge consists of two edges, so at most \(2W\) edges in total are not isolated-edge components. Therefore with probability tending to one there are at least \(c k^2/(4\log L)\) isolated cross-box edges.

## 3. Priority coupling and transfer to the full coalescing system

The correct coalescing law on finitely many sampled labels is obtained from the independent walks as follows. Maintain active representatives in their original independent paths; before any meeting all active representatives follow their own paths. When two active representatives first occupy the same interior site at the same time, merge clusters and keep the smaller-index representative, so thereafter the entire merged cluster follows its original independent path, not a splice of absent paths. When a representative hits the boundary, kill that cluster. At time zero merge coincident starts. Distinct active paths have independent future increments until meeting; after the merger the chosen representative has the correct fresh Markov increments by the strong Markov property. This gives precisely coalescing killed continuous-time simple random walks, with killing erasing the cluster and no merging at the boundary. One can verify this by the finite Markov generator: each current distinct site has independent rate-one jumps until a jump to another occupied interior site merges the pair. The law is independent of the deterministic representative-priority rule.

If \(ij\) is an isolated edge of the independent-path collision graph, neither of its paths meets any other original independent path while both are alive, at any time. Until their mutual meeting neither can be merged or killed early because at all times any active representative follows some original path and a kill occurs exactly at that representative's own boundary hitting time. Their graph edge guarantees their mutual meeting before either kill. Thus both sampled vertices actually coalesce. Afterward the merged cluster follows one of these same independent paths until killed and still cannot meet any other active path, so each isolated-edge component gives a distinct coalescing class in the sampled system. This last observation ensures the distinct-class claim, not merely existence of a pair.

The source's full graphical system starts one walk from every interior site. Its restriction to any finite set of sampled vertices (including repetitions) has exactly the above law: in the Harris graphical construction the path from a site follows the specified arrows, irrespective of whether other initially present labels are retained or ignored; equivalently the projected finite system has the coalescing generator just described. Thus the random-start event of at least \(c k^2/(4\log L)\) distinct classes meeting both boxes is a subset of the event with that number of such classes in the full partition, under the joint distribution of independent sampled starting vertices and the full graphical system. If two sampled classes were linked through an unsampled trajectory, their own graphical paths would meet before killing and would already be equivalent in the restriction; no extra transitive identification is possible. Forgetting the samples cannot decrease the probability lower bound for the full event. Since \(k^2/\log L\sim\log L/(\log\log L)^2\), this proves (2).

For (1), select, for each fixed \(\delta>0\), two small separated subboxes strictly inside the limiting rhombus adjacent to opposite diameter endpoints but with positive boundary margin, such that every cross pair of points has distance at least \((1-\delta)\operatorname{diam}(D)\). This is possible by continuity and moving slightly inward along the diagonal. Rescaling and lattice rounding, every pair in the two sampling boxes has distance at least \((1-\delta-o(1))\operatorname{diam}(B_L)\). By (2) there is such a coalescing class with probability tending to one. Deterministically all class diameters are at most the domain diameter. As \(\delta>0\) is arbitrary this proves convergence in probability (and, by boundedness, convergence of every fixed positive moment of the normalized diameter). No claim about a prescribed class chosen before the process.

For (3), by two-label consistency,
\[
\mathbb E|C_L(x)|=\sum_{y\in D_L}h_L(x,y).
\]
The uniform upper follows from (4); for interior-margin \(x\), choose any fixed interior-margin region containing \(\Theta(L^2)\) sites (e.g. central half-scale rhombus). Lower (6) for a common fixed margin gives the matching lower \(\Theta(L^2/\log L)\). This is precisely the source class-size statistic and includes the center. Notice that (2) concerns cross-domain diameter of original starting-site classes, not connected subsets of them, and does not assert they have positive volume fraction.

## Conclusions

One source open problem, strengthened to maximal diameter asymptotically the full domain diameter and at least order \(\log L/(\log\log L)^2\) distinct spanning-between-box classes with probability tending to one. The collision-graph construction avoids assuming independence of pairwise events in the actual coalescent; only genuinely independent paths are used until the deterministic isolated-edge transfer. Sharp center expectation order is an additional consequence in same grouping, and the classical estimates/source upper bound are credited. The source's independent straight-interface conjecture and largest-cardinality order are not claimed.