# Every propagation ratio between 1 and 2: temporal-metric concentration on graphs with few simple paths

Independently internally audited mathematical manuscript, 26 December 2026. Source Darcy Camargo and Serguei Popov, *Total flooding time and rumor propagation on graphs*, arXiv:1601.07164v1, J. Stat. Phys. DOI10.1007/s10955-017-1731-0, Open Problem1.5 (printed p.3). We answer it affirmatively by explicit unicyclic maximum-degree-three graphs, using a general theorem relating information spreading under repeated Poisson edge calls to the deterministic graph distance. Source Open Problem1.6 (supremum over vertex-transitive graphs) is not solved: our interpolating graphs are not transitive. No external priority or validation claim.

## 1. Model and statement

Let G=(V,E) be a finite connected undirected simple graph with at least two vertices. Each vertex initially has its own distinct message. At every discrete step an edge is selected independently uniformly from E, and its endpoints replace both their message sets by the union. Let \(\tau_v\) be the first step when the initial message of v is known everywhere, and \(\tau_{\mathrm{all}}\) the first step when all messages are known everywhere. The source defines
\[
\mathcal R(G)=\frac{E\tau_{\mathrm{all}}}{\min_{v\in V}E\tau_v}.
\]
This is the exact repeated-edge-call model of source §1, Definition1.2; it is not an assumption that a single random static edge weight is shared across all source flooding processes.

Write \(d_G(u,v)\) for ordinary graph distance, \(D=\operatorname{diam}(G)\), \(r=\operatorname{rad}(G)=\min_v\max_u d_G(v,u)\). Let \(\mathcal P(G)\) be the finite set of all nonempty oriented simple paths, with both orientations counted; paths of different endpoints or vertex lists are separate. Put \(P=|\mathcal P(G)|\). This can be large, but the useful regime will be \(\log P=o(D)\).

**Theorem 1 (deterministic-metric approximation).** Give each edge an independent rate-one Poisson process of contact times. At each contact its endpoints exchange all information. For each ordered pair (u,v), let T(u,v) be the first continuous time when v learns the message initially at u, setting T(u,u)=0. On the common Poisson construction,
\[
E\,\max_{u,v\in V}|T(u,v)-d_G(u,v)|
\le 2\sqrt{D\,\log(2P)}+2\log(2P).
\tag{1}
\]
In particular for any graph sequence \(D\to\infty\) and \(\log P=o(D)\),
\[
\max_{u,v}|T(u,v)-d_G(u,v)|=o_{L^1}(D)
\quad\text{and}\quad
\mathcal R(G)=\frac{D}{r}+o(1).
\tag{2}
\]
The temporal arrival metric need not be symmetric; all ordered pairs are included. No claim that the joint temporal first-passage law equals a single static iid metric is needed. The estimate also controls expected flooding times uniformly over every initial source.

**Theorem 2 (answer to Open Problem1.5).** For every real α∈(1,2), there is an explicit family of connected graphs \(G_{\alpha,k}\) of maximum degree3 with exactly one cycle such that \(\mathcal R(G_{\alpha,k})\to\alpha\). In fact fix k large, take the cycle on 4k vertices, attach paths of equal length \(m_k=\lfloor(\alpha-1)k\rfloor\) to two antipodal cycle vertices (one endpoint of each path identified with its cycle vertex, all other vertices new), and set \(G_{\alpha,k}\) equal to that graph. Then
\[
\mathcal R(G_{\alpha,k})=
1+\frac{m_k}{k}+O\!\left(\sqrt{\frac{\log k}{k}}\right)
\longrightarrow\alpha.
\tag{3}
\]
The constant in this estimate can be bounded uniformly for α∈(1,2). In this family D=2k+2m_k and r=2k. The graph has 4k+2m_k vertices.

This resolves the continuum realization question with graphs having extremely sparse topology: one cycle and two pendant paths. On graph families satisfying the hypothesis of (2), the deterministic geometry exactly determines the leading propagation ratio.

## 2. Contact time along simple paths

In the continuous model considered in Theorem1, the superposition of all independent Poisson contact clocks has rate |E|. Almost surely no contacts are simultaneous. Its sequence of edge labels is an independent sequence of uniform edges, independent of the sequence of interarrival times, which are iid Exp(|E|). Thus observing at global jump times exactly gives the source discrete process. For any of the flooding stopping indices \(\tau\), its continuous time is \(\sum_{j=1}^{\tau}W_j\), where W_j are these iid interarrival times independent of the edge labels, and \(\tau\) is a function of the labels. Therefore
\[
 E\sum_{j=1}^{\tau}W_j=\frac{E\tau}{|E|},
\tag{4}
\]
by conditioning or Tonelli; finiteness follows below. This proves the propagation ratio is unchanged by this Poissonization. It is important not to use a different independent Poisson realization for each source, as the total time involves their joint process.

For a fixed oriented simple path \(p=(v_0,\ldots,v_\ell)\), start at time0. Let t_0=0, and recursively let t_j be the first contact time of edge \(v_{j-1}v_j\) strictly after t_{j-1}. Almost surely every such time is finite. Write \(T_p=t_\ell\). Since the simple path uses distinct edges, t_{j-1} depends only on the Poisson processes of the preceding edges, all independent of the clock of the new edge. Conditioning on those preceding clocks, the additional wait t_j−t_{j-1} thus has Exp(1) law, independent of the preceding waits (stationary memorylessness at an independent random time). Induction gives
\[
T_p\stackrel{d}=\sum_{j=1}^{\ell}E_j,\qquad E_j\text{ iid Exp}(1).
\tag{5}
\]
Different paths and sources are *not* asserted to be independent.

A vertex v knows the message of u by time t iff there is a time-respecting walk of edge contacts from u to v before or at t. This follows immediately by induction over the finitely many contacts up to t. If such a walk visits a vertex twice, erase the portion between successive equal appearances; after the first visit one may harmlessly wait until the time of the next remaining contact, because information is retained. Repeat to extract a simple path with a time-respecting sequence of contacts no later than the original arrival. The greedy earliest contact traversal of that path is no later than the particular sequence being followed (induction on j using monotonicity of the next-contact time). The reverse implication is immediate since every greedy traversal is a valid chronological message transmission. Therefore simultaneously for all distinct u,v,
\[
T(u,v)=\min_{p\text{ simple path from }u\text{ to }v}T_p.
\tag{6}
\]
This holds pathwise on one common collection of edge clocks. Each ordered pair has at least one simple path; as the graph is finite there are finitely many such paths. Also all arrival, flooding and total times have finite expectation, since one may choose a fixed graph-shortest simple path for each ordered pair and bound the maximum of arrival times by the sum (or maximum) of finitely many path times of finite means. This justifies (4) with finite expectation throughout.

## 3. Uniform concentration without assuming path independence or bounded maximal path length

Let \(A=\max_{u,v}|T(u,v)-d_G(u,v)|\). We control both signs. For every distinct pair choose deterministically one shortest path \(p^*_{uv}\) of length \(l=d_G(u,v)\le D\). By (6),
\(T(u,v)-l\le T_{p^*}-l\). From (5), for \(0<\lambda\le1/2\),
\[
E e^{\lambda(T_{p^*}-l)}
=\big(e^{-\lambda}(1-\lambda)^{-1}\big)^l
\le e^{D\lambda^2},
\tag{7}
\]
since \(-\lambda-\log(1-\lambda)=\sum_{k\ge2}\lambda^k/k\le\lambda^2/[2(1-\lambda)]\le\lambda^2\).

For a lower deviation, every simple path p from u to v has length \(\ell\ge l=d_G(u,v)\). Thus by (5),
\[
E e^{\lambda(l-T_p)}
=e^{\lambda l}(1+\lambda)^{-\ell}
\le e^{l(\lambda-\log(1+\lambda))}
\le e^{D\lambda^2/2},
\tag{8}
\]
using \(\lambda-\log(1+\lambda)\le\lambda^2/2\) for λ≥0. Notice that this bound does not need a length bound on arbitrary long paths: the factor \((1+\lambda)^{-\ell}\) only improves with length. Equation (6) gives \(l-T(u,v)=\max_{p:u\to v}(l-T_p)\).

The positive-deviation list includes one random quantity \(T_{p^*}-l\) for every distinct ordered pair, at most P entries, and the negative-deviation list one \(l-T_p\) for every path p, exactly P entries. Their joint maximum equals or bounds A from above; for same-vertex pairs the difference is zero, and for any distinct pair the two deviation signs already have maximum nonnegative, so no extra list entry is needed. By (7)–(8), linearity of expectation, and \(\exp(\max)\le\sum\exp\), for all \(0<\lambda\le1/2\),
\[
E e^{\lambda A}\le 2P e^{D\lambda^2}.
\]
Jensen gives \(E A\le D\lambda+\lambda^{-1}\log(2P)\). Put L=log(2P), choose \(\lambda=\min(1/2,\sqrt{L/D})\). If L≤D/4 this is at most \(2\sqrt{D L}\). If L>D/4 it is at most D/2+2L; since \(\sqrt{D L}>D/2\) in that case, this is bounded by \(2\sqrt{D L}+2L\). Hence (1) holds with the displayed constants. In addition, for any such λ and x≥0,
\[
P(A>x)\le 2P\exp(D\lambda^2-\lambda x),
\tag{9}
\]
so deviations also have exponential bounds when the diameter dominates the logarithm of the number of paths.

Define continuous flooding time \(F(u)=\max_v T(u,v)\) and total time \(F_{\mathrm{all}}=\max_{u,v}T(u,v)\). Let \(e_G(u)=\max_v d_G(u,v)\), the deterministic eccentricity. On each realization \(|F(u)-e_G(u)|\le A\) for every u and \(|F_{\mathrm{all}}-D|\le A\). Therefore
\[
|E F_{\mathrm{all}}-D|\le E A,\qquad
|\min_u E F(u)-r|\le E A
\tag{10}
\]
because the difference for each u is uniformly bounded. When L=o(D), equation (1) yields EA=o(D); because r≥D/2 by the graph triangle inequality and r≤D, both numerator and denominator are comparable to D and (4), (10) imply \(\mathcal R(G)=D/r+o(1)\). Explicitly, if EA≤D/4 then \(\min EF(u)\ge r-EA\ge D/4\), and simple quotient subtraction gives
\[
\left|\mathcal R(G)-D/r\right|
\le \frac{EA(r+D)}{r(r-EA)}
\le 12\,\frac{EA}{D},
\]
using \(D/r\le2\) and \(r-EA\ge D/4\). This proves a finite deterministic error bound, not just convergence in probability. The use of a single time-zero process and simultaneous concentration ensures the expected maximum across sources is correctly controlled.

## 4. Interpolating unicyclic graphs for all α

Fix 1<α<2 and let k be positive integer. Construct cycle C_{4k} with vertices indexed modulo 4k, and attach one path of length \(m=\lfloor(\alpha-1)k\rfloor\) at cycle vertex0 and one at vertex2k. All off-cycle vertices distinct. For sufficiently large k, m≥1; also m≤k. The maximum vertex degree is3, the graph connected and unicyclic. Its number of vertices \(N=4k+2m\le6k\).

We calculate its metric exactly. Every pair of vertices projects to cycle attachment vertices and/or cycle positions; route lengths are at most 2k+2m, as cycle distance at most2k and each off-cycle offset at most m. Equality holds between the two pendant endpoints, whose cycle attachment distance is 2k; thus D=2k+2m. Any vertex on the cycle has some cycle vertex at distance2k, while any off-cycle vertex at height h≥1 above its attachment vertex has the opposite cycle vertex at distance h+2k≥2k. Hence every eccentricity is at least2k. The quarter-cycle vertex k has distance at most2k to all cycle vertices, and distance at most k+m≤2k to either pendant endpoint or any interior path vertex. Thus its eccentricity equals2k, proving r=2k.

Between any two vertices in a unicyclic connected graph there are at most two simple paths: the off-cycle tree segments are unique, and when two distinct cycle endpoints are needed one can take one of the two cycle arcs. For pairs in a single off-cycle tree, leaving and returning to its attachment would repeat a vertex, so there are no additional simple paths. In particular the total oriented simple paths P≤2N(N−1), so \(L=\log(2P)=O(\log k)\). Equation (1) gives \(EA=O(\sqrt{k\log k}+\log k)=O(\sqrt{k\log k})\) and (10) gives
\[
\mathcal R(G_{\alpha,k})
=\frac{2k+2m}{2k}
+O\left(\sqrt{\frac{\log k}{k}}\right),
\]
with constants uniform for α in (1,2), since D≤4k and N≤6k while r=2k. As m/k→α−1, this proves (3) and hence the exact positive answer to source Open Problem1.5.

If a sequence indexed by every sufficiently large number N of vertices is desired rather than the index k, the construction can be padded by extending one pendant path by a bounded number of edges: choose k maximal such that 4k+2⌊(α−1)k⌋≤N, so remaining number of vertices is at most5 (successive counts differ by4 or6). Adding that many vertices at one endpoint increases all old-to-new distances by at most5 relative to the old endpoint, hence D and r each change by at most5 (new vertices' eccentricities cannot lower radius, because they project to an old vertex and distances to old vertices only increase); r of any old candidate increases by at most5. Path count remains ≤2N(N−1), so the same ratio limit holds. This addresses either indexing convention without altering the topology.

## 5. Additional scope and attribution

The general theorem includes every tree sequence of diameter≫log |V|, since each ordered pair has exactly one simple path, and every unicyclic sequence with the same growth condition. It also includes graphs with bounded cycle rank if they have only polynomially many simple paths and diameter≫log |V|; the actual explicit condition used here is log P=o(D), not merely sparsity or bounded maximum degree, which do not ensure it. For every vertex-transitive sequence satisfying this condition, radius equals diameter and the propagation ratio tends to1; this class cannot address the supremum over all transitive graphs. Source complete graphs (asymptotic ratio3/2) do not satisfy the path-count condition. No upper bound narrower than the source's 2 for transitive graphs is claimed.

Primary source https://arxiv.org/pdf/1601.07164 , p2 defines the exact asynchronous repeated uniform-edge conversation and all information times; p3 Definition1.2 ratio and Open Problem1.5 continuum realization, Open Problem1.6 separate transitive supremum. Their Proposition1.3 gives ratio1 on the cycle by concentration and Proposition1.4 gives ratio approaching2 on stars; these and their complete-graph asymptotic3/2 and universal bound2 are prior and credited. Our concentration proof uses standard exponential Markov bounds and Poisson memorylessness, not a claim of a novel general concentration principle. It is the simultaneous graph-geometry approximation under path entropy and explicit interpolation family that answer their question. Note static exponential first-passage percolation describes a single-source exploration distribution but does not generally produce the correct joint multi-source temporal metric; we deliberately avoid that unjustified identification.

Conventional searches 26 Dec 2026 for exact arXiv ID, authors, Open Problem1.5 and propagation-ratio realization identified original preprint and journal DOI, not an exact prior answer or this unicyclic construction. Repository exact arXiv1601.07164 search zero. Priority screening limited; no assertion of first priority or external peer review, no Lean formalization. No claim for source Open Problem1.6, nonuniform clocks, or annihilating-rumor models.
