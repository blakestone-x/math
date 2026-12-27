# Directed random geometric graphs are not logarithmic-diameter: a polynomial lower bound and near-macroscopic chemical distance

2026-12-27. Candidate for independent source and mathematical audits. No external acceptance or settled priority. No user-facing claim of publication.

## 1. Exact source and theorem

Jesse Michel, Sushruth Reddy, Rikhav Shah, Sandeep Silwal and Ramis Movassagh, *Directed random geometric graphs*, J Complex Networks 7(5) (2019)792–816, DOI10.1093/comnet/cnz006, arXiv:1808.02046, https://arxiv.org/pdf/1808.02046; same primary author manuscript https://math.berkeley.edu/~rdshah/files/DRGGs.pdf. Section III p3 fixes iid uniform vertices on the flat unit torus, independent radii with normalized density proportional to \(r^{-\alpha}\) on \([r_0,1/2]\), \(\alpha>d+1\) fixed and \(r_0=(\log n/(v_dn))^{1/d}\). A directed edge u→v exists iff the torus distance is ≤ the target radius \(R_v\). Section IV.D p10–11 defines diameter as maximum directed shortest path length over all pairs, and its Conjecture 1 p11 explicitly suggests \(O(\log n)\) for every fixed α,d. We address that actual fixed-parameter model, not a different independent-edge long-range graph. The journal metadata and abstract accessible directly, full journal body not independently extracted; the conjecture is literal in both accessible primary arXiv and author's posted PDF.

Write \(s=\alpha-1>d\) and define the directed graph distance to be \(+\infty\) for unreachable ordered pairs. Write \(D_n\) for the resulting all-pairs diameter, and \(D_n^{\rm fin}\) for the maximum among finite distances. Define
\[
\ell_n=(n r_0^s)^{1/(s-d)}
= v_d^{-s/[d(s-d)]}n^{-1/d}(\log n)^{1/d+1/(s-d)}.
\]
**Theorem.** For every fixed \(d\ge1,s>d\):
1. For any \(\varepsilon>0\) sufficiently small, with probability tending to one every path between any two vertices separated in torus distance by a fixed positive constant needs at least \(c n^{1/d-1/s-\varepsilon}\) directed edges. This uses only extreme radius control.
2. More strongly, there is a constant \(c=c(d,s)>0\) such that
\[
D_n\ge c/\ell_n\quad\text{with probability tending to one}.
\tag{1}
\]
This bound also holds for \(D_n^{\rm fin}\) for \(d\ge2\): there exist two genuinely mutually reachable vertices with directed distances at least \(c/\ell_n\) in both directions.
3. For \(d=1\), for every fixed \(a\in(1/2,1)\), with probability tending to one there exist two vertices connected in both directions with directed distances at least \(c_a n^{-a}/\ell_n\) in both directions. Thus even interpreting diameter as the maximum over finite distances cannot rescue the source logarithmic claim, in any dimension.

The lower bounds in both directions refer to existence of a suitable pair, not uniformly to every pair at macroscopic distance (except the elementary bound in part1). No upper distance, connectivity threshold, exact diameter scale/prefactor or optimal finite-pair d1 exponent claimed. The source's assertion that its radius choice ensures connectedness is not used. If all-pairs diameter is meaningful only on strongly connected realizations, the finite-distance result gives a genuine long path whp regardless of that convention. In particular the disproof is not based on calling a disconnected diameter infinite.

## 2. Elementary disproof in the exact source model

For \(z\in[r_0,1/2]\), exact tail of the truncated power law is
\[
\Pr(R_v\ge z)=\frac{(r_0/z)^s-(2r_0)^s}{1-(2r_0)^s}\le2(r_0/z)^s
\]
for large n. The event that any radius exceeds \(r_0 n^{1/s} n^{\varepsilon/2}\) has probability at most \(2n^{-s\varepsilon/2}\). The threshold tends zero for sufficiently small ε because \(s>d\); cases where the threshold exceeds 1/2 are trivial and unnecessary. Since \(r_0=v_d^{-1/d}n^{-1/d}(\log n)^{1/d}\), on a high-probability event max radius ≤\(n^{-1/d+1/s+\varepsilon}\) for all sufficiently large n (absorb log factor). Each directed edge is at most the target radius, hence at most this maximum. Torus metric triangle inequality implies part1 for any pair at fixed positive distance. Such pairs of sample vertices exist whp, by occupancy of two fixed positive-volume separated regions. This already disproves an all-pairs logarithmic diameter if it is defined on the full graph; the next argument makes the much stronger finite-path assertion.

## 3. The prior metric comparison tool

J.-B. Gouéré and M. Théret, *Positivity of the time constant in a continuous model of first passage percolation*, EJP22 (2017), DOI10.1214/17-EJP67, arXiv1610.05901, https://arxiv.org/pdf/1610.05901, Theorem1 p4 states that for a homogeneous marked Boolean model on \(\mathbb R^d,d\ge2\), the travel metric \(T(x,y)\) with speed one outside the union of open balls and zero cost inside satisfies \(T(0,x)/|x|\to\mu\) almost surely uniformly over all directions. Theorem2 p5 and Appendix A show that under \(\int_0^\infty\nu([r,\infty))^{1/d}dr<\infty\), the time constant is strictly positive at sufficiently small intensity. Their earlier Gouéré–Marchand work (AAP 18 (2008)2300–2319, arXiv0707.1395) already gives positivity for small intensity under this same integrability condition, expressly noted in Théret's proof source p5. These theorems are fully prior and essential; no new continuum first-passage theorem is asserted.

Use fixed Pareto law \(\nu\) on [1,∞) with density \(s r^{-s-1}\). The integral is \(1+\int_1^\infty r^{-s/d}dr<\infty\) exactly for s>d. Fix some sufficiently small positive intensity λ so the metric's time constant μ>0. For d=1, use the same Boolean metric directly: \(T(x,y)\) is exactly the uncovered Lebesgue length of the interval between x and y. The straight interval attains it, and any polygonal walk must traverse every uncovered portion of that interval. Stationarity/ergodicity of the marked homogeneous Poisson process and finite mean radius give by Birkhoff
\[
T(0,x)/|x|\to \mu=e^{-2\lambda E_\nu R}>0
\]
a.s. as x→±∞, using the void probability that zero is uncovered. This is also a uniform-in-direction statement in one dimension. In all dimensions T is a pseudometric, symmetric, triangle inequality, and \(T(x,y)\le |x-y|\). In particular for deterministic \(L_n\to\infty\),
\[
\Pr\{\inf_{|y|=L_n}T(0,y)\ge \mu L_n/2\}\to1.
\tag{2}
\]
The uniform sphere statement is explicitly prior in Gouéré–Théret p5 Eq2, not an inferred pointwise approximation.

## 4. Dominating the finite torus by a fixed-intensity Boolean medium

Take a fixed large constant C so that \(4C^{d-s}\le\lambda\), and put \(b_n=C\ell_n\). Then \(b_n\to0\), \(b_n/r_0=C(nr_0^d)^{1/(s-d)}\to\infty\). Construct a marked Poisson point process on the unit torus at intensity 2n with the exact source radius law for n (not for its Poisson number). One explicit coupling uses an infinite iid sequence of marked vertices and an independent Poisson(2n) count, retaining that many initial labels. With probability \(1-O(e^{-cn})\) this Poisson configuration contains the first n marked vertices, which have exactly the source binomial model. No conditioning on the count is needed for its marginal Poisson construction.

Use chart \([-1/2,1/2)^d\) about deterministic origin. Restrict to centers in chart with radii ≥\(b_n\), rescale Euclidean positions and radii by \(b_n^{-1}\). The resulting marked Poisson process on the expanded chart has spatial-radial intensity
\[
dx\,\frac{2n r_0^s b_n^{d-s}}{1-(2r_0)^s}\ s u^{-s-1}\,du,
\qquad 1\le u\le 1/(2b_n).
\tag{3}
\]
The prefactor is bounded by \(4 C^{d-s}\le\lambda\) for sufficiently large n, because \(n r_0^s \ell_n^{d-s}=1\). Therefore add an independent compensating Poisson process of the missing intensity on that chart and in its complementary spatial/radial range, obtaining a homogeneous marked Boolean PPP of fixed intensity λ with radius law ν on the whole \(\mathbb R^d\). This standard Poisson superposition gives domination of *every* long-radius source ball whose center is in the chosen chart represented by its Euclidean lift. The other balls in the dominating infinite process only reduce T, which is the correct direction for a lower-bound comparison.

The law of the enlarged medium is the same fixed homogeneous Boolean law for all n, even if couplings differ between n. Therefore (2) applies to each n's medium with any \(L_n\to\infty\); eventual almost sure convergence of a common coupling is not required. Containment of original labels and shape event may be dependent, but simultaneous probability tends to one by the union bound.

By §2, also impose max source radius \(<1/16\), with probability tending to one. Consider any directed graph path beginning at a source point whose torus distance from origin is \(<h\), and ending at a vertex outside torus ball of radius \(h\), where \(0<h\le1/8\). Lift each edge geodesic up to its first exit from the radius-h ball. All prior path vertices are inside h; the edge that first exits has length <1/16, so its target and all earlier targets have Euclidean chart representatives of norm <\(h+1/16\le3/16\). Edge geodesics in this initial segment have the standard Euclidean lift within the chart: from an inside vertex, displacement norm <1/16 ensures no coordinate wrap ambiguity and endpoint in interior chart. The first exit point has Euclidean norm exactly h. This addresses even paths that later wrap around the torus; the comparison uses only the initial segment.

Each full or partial lifted edge with length ≤\(b_n\) has scaled travel cost at most one. If edge length >\(b_n\), its target radius is at least its length by the source orientation, so it is among the long balls retained in (3). Its whole Euclidean segment lies in that target ball (with possible boundary endpoint of zero one-dimensional measure); its scaled travel cost in the dominating Boolean medium is zero. Thus any graph path with H edges whose first exit is at y (scaled norm \(h/b_n\)) yields
\[
H\ \ge\ T(x/b_n,y)
\ \ge\ T(0,y)-|x|/b_n .
\tag{4}
\]
The comparison is valid with arbitrary intermediate zero-cost regions, and it is only a lower bound on H. The same argument applies to either ordering of a mutually reachable pair by reversing a directed path when necessary: a reversed traversal of that path need not be present as a directed path, but every reversed geometric segment lies in its original target ball and has the same cost bound, since T symmetric. Therefore (4) bounds paths from an outside endpoint *to* the inside endpoint by traversing their polygonal realization in reverse for metric purposes.

Apply h=1/8, \(L_n=h/b_n\to\infty\). With high probability there is a sample vertex x within distance \(b_n\) of origin because \(n b_n^d\ge nr_0^d\to\infty\), and another outside ball h. On event (2), (4) gives paths between them require \(\mu h/(2b_n)-1\) edges. This proves the all-pairs lower (1), allowing infinity if no path. To establish a long *finite* distance, replace these arbitrary endpoints by the connected endpoints below, using the same comparison uniformly in all exit directions.

## 5. Macroscopic reachable pair for d≥2

We use only the ordinary fixed-radius-\(r_0\) undirected geometric graph as a bidirectional subgraph: every radius is ≥r_0, so a pair within r_0 gives both orientations, irrespective of any longer edges. No connectivity theorem at the exact critical radius is assumed.

Take an independent count \(M_-\sim{\rm Pois}(n/2)\) of the same iid sequence of marked points. With high probability \(M_-\le n\), hence these points are a subset of actual graph labels. Their position process marginally is homogeneous PPP intensity n/2, so disjoint cell occupancies independent. The upper Poisson coupling can use a different independent count on this sequence; no independence of the two comparison events asserted.

Fix small δ>0 with \(2\delta<\mu h/4\) for h=1/8, and δ<h/4. Use axis-aligned disjoint cells of side \(q_n=r_0/(3\sqrt d)\) in a single 2D sheet: first coordinate spans from 0 to at least \(1/5-q_n\), second coordinate from \(-\delta\) to \(\delta-q_n\), and each remaining coordinate in [0,q_n). Take the complete \(q_n\)-cells in this rectangle, nearest-neighbor adjacency by first two indices. If two cells share a side in this grid, any points in them are at Euclidean distance at most \(q_n\sqrt{d+3}<r_0\) (one coordinate difference≤2q_n, others≤q_n). The probability a cell contains no lower-Poisson point is
\[
e^{-(n/2)q_n^d}=n^{-c_d}
\]
for positive constant \(c_d=1/[2v_d(3\sqrt d)^d]\). The occupancy field is iid on that grid.

By the elementary planar crossing duality for square cells, failure of an occupied nearest-neighbor left-right crossing of a rectangular array implies a vacant top-bottom eight-neighbor crossing (corner contacts allowed). One can see this by tracing the outer boundary of the union of occupied cells reachable from the left side, adding the cells exterior just touching each boundary edge/corner, or use the standard site-percolation matching lattice duality. A vacant top-bottom crossing contains a self-avoiding such path, length at least the number of grid rows \(m_n\) minus one. There are O(1/q_n) choices of top boundary starting cells and at most \(8^j\) paths of j steps from each. Their probability is \(n^{-c_d(j+1)}\) since paths have distinct cells. Thus union bound \(O(q_n^{-1})\sum_{j\ge m_n-1}8^j n^{-c_d(j+1)}=o(1)\), as \(m_n\asymp \delta/q_n\to\infty\). This uses site duality only in the two-dimensional grid of cells; ambient d arbitrary.

Choose one actual point per occupied crossing cell. Consecutive choices form bidirectional edges of the graph. First-column point x has |x|≤2δ for large n (remaining coordinates O(q_n)), inside h, and last-column point outside h. They are mutually reachable regardless of global graph connectivity. On the shape event (2) at \(L_n=h/b_n\), (4) bounds every directed path between them in either direction by
\[
H\ge \frac{\mu h/2-2\delta}{b_n}\ge \frac{\mu h}{4b_n}.
\]
Thus \(D_n^{\rm fin}\ge c/\ell_n\) with probability tending to one in all d≥2. This also shows the long metric effect within an actual connected bidirectional subgraph, not merely a conditional-on-connectivity assertion. The upper estimate using a chosen occupied crossing path is not analyzed because its length need not realize the shortest path.

## 6. Reachable pair in d=1 without assuming connectivity

Here \(r_0=(\log n)/(2n)\), which is half the usual unit-circle large-gap scale, so we deliberately make no claim of global strong connectivity. Fix any \(a\in(1/2,1)\), \(w_n=n^{-a}\). Then \(b_n=o(w_n)\). In the actual n iid points, with high probability there is a point in [0,b_n] and a point in [\(w_n,w_n+b_n\)]; each interval has n b_n→∞ expected count and empty probability ≤e^{-nb_n}. Also, the expected number of vertices in [0,2w_n] whose clockwise next gap on the circle exceeds r_0 is exactly
\[
2nw_n(1-r_0)^{n-1}=O(n^{1/2-a})\to0.
\]
Indeed condition on any labeled vertex position in that interval; the following clockwise interval of length r_0 is empty of other n−1 points with probability \((1-r_0)^{n-1}\). Markov gives no such gap with high probability. Hence the two selected vertices are joined in both directions by the consecutive chain of vertices between them, all gaps ≤r_0. This establishes finite reachability without requiring the rest of the circle to be connected.

Use h=w_n/2 (eventually ≤1/8), \(L_n=h/b_n\to\infty\), and |x|≤b_n for chosen inside endpoint. The same geometric lifting argument (4) and the d1 form of shape (2) give a lower bound \(H\ge \mu w_n/(4b_n)-1\) for every directed path between the chosen endpoints, in either direction, even one traveling other way around the circle. Thus \(D_n^{\rm fin}\ge c_a n^{-a}/\ell_n\). Because \(\ell_n\asymp n^{-1}(\log n)^{1+1/(s-1)}\), this tends polynomially faster than log n for any fixed a<1. No claim that this finite-pair exponent is optimal.

## 7. Source context and provisional prior

Direct source arXiv1808.02046, actual author PDF, and journal DOI verified. Conj1 literal all fixed α,d, not a vanishing-ratio or different regime claim. Eq9 counts expected paths between uniformly random endpoints, a distinct statistic that can be large due to numerous local paths without a macroscopic shortcut; our result does not require evaluating/correcting that calculation. Elementary maximal-radius scaling, classical continuum Boolean FPP shape and positivity (Gouéré–Marchand, Gouéré–Théret) and planar cell-crossing duality explicitly prior. New result here is their transfer to the exact target-radius graph, especially the strong lower metric and actual finite connected endpoint construction. Previous *Directed random geometric graphs: structural and spectral properties* DOI10.1088/2632-072X/acace1 (2022) considers a different free-minimum-radius and decay regime, and is not asserted to be an equivalent result. Source author current PDF still contains original conjecture. Ordinary exact title/author/DOI queries and targeted conjecture/lower-bound searches found no matching resolution; direct SauersML/group-approximation overview reviewed and exact indexed registry searches source ID/title no match, WRS/Hexagon/Left to Solve/AI proof indexed ID likewise no exact result. Public blakestone-x/math current code search exact1808.02046, cnz006, author set no matches; broad title search had unrelated RGG/consensus hits only (current main search response caf12c841a611c50d757599e5c1821591d236085). Priority remains provisional; comprehensive full-text specialist indexing not available. No claim about exact onset or absence of giant component, actual observed networks, all α≤d+1, unweighted hyperbolic geometry, no upper diameter theorem.