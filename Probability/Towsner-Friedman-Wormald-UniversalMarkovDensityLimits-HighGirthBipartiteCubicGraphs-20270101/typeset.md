# Universality of time-normalized heat-density limits of high-girth bipartite cubic graphs

Blake Stone — January 1, 2027

## Abstract

Every reversible pseudofinite Markov density model in Towsner's framework, including every allowable invisible heat-trace spectral defect, is a limit of accelerated continuous-time simple random walks on connected, finite, simple, bipartite 3-regular graphs whose girth tends to infinity. At every stage the ordinary heat trace at time one is exactly two. Sampled positive-time densities converge jointly, including the diagonal and the continuous time functions, and the heat traces converge locally uniformly. The proof first approximates an arbitrary finite reversible chain by a cubic graph made from expander blocks and two-terminal electrical corridors. Macrostate stationary weights are block sizes and arbitrary reversible conductances are recovered from the corridor resistances. Low eigenmodes converge to the prescribed finite generator; a uniform-on-each-construction Poincaré bound on the remaining modes forces their entire positive-time heat trace to vanish. The locally observed geometry of all the graphs tends to the same infinite cubic tree, so that local rooted graph convergence places no restriction on these normalized global Markov density limits. Degree three is optimal among connected regular unweighted graphs: the degree-two family has only finite-cycle limits and one normalized circle heat-kernel limit, with no invisible trace loss.

## 1. Precise statements and scope

For a finite connected regular simple graph G with vertex set V, write A_G for its adjacency matrix, d for its common degree, and H_G=dI−A_G for its positive combinatorial Laplacian. For any scalar a>0 the generator −aH_G is the continuous-time simple random walk run at total jump rate ad. Its stationary law is the uniform probability on V, its heat trace is

\[
 \mathcal G_{G,a}(t)=\operatorname{Tr}e^{-taH_G},
\]

and its transition density relative to that probability is \(k_{G,a,t}(v,w)=|V|(e^{-taH_G})_{v,w}\). When |V|>2, \(\mathcal G_{G,a}(1)\) decreases continuously and strictly from |V| to one as a increases; thus there is one exact normalization \(\mathcal G_{G,a}(1)=2\). We always use that normalization in the final graph sequences.

A reversible kernel model is a probability space (X,μ) and symmetric nonnegative stochastic kernels k_t, t>0, satisfying Chapman–Kolmogorov including the separately specified diagonal, with finite positive-time trace \(g(t)=\int k_t(x,x)d\mu(x)\) and positive-time L² continuity. We allow a visible model whose g(1) is less than two, as escape of some spectral dimensions may occur in a sequence of normalized finite chains. Its sampled density array is \(k_t(U_i,U_j)\), including i=j, with the U_i iid μ. The positive-time spectral version makes the time functions continuous almost surely.

**Theorem 1 (fixed degree, bipartite and arbitrarily large girth).** Let k be a reversible kernel model and let (b_j) be any finite or countable multiset of nonnegative rates such that \(\sum_j e^{-tb_j}<\infty\) for every t>0. Suppose

\[
 g(1)+\sum_j e^{-b_j}=2.
\tag{1}
\]

There is a sequence of connected simple bipartite cubic graphs G_n, with \(|V(G_n)|\to\infty\) and girth tending to infinity, and positive time scales a_n, such that the graph heat traces at time one are exactly two,

\[
 \mathcal G_{G_n,a_n}(t)\longrightarrow g(t)+\sum_j e^{-tb_j}
\tag{2}
\]

locally uniformly for t>0, and their sampled density arrays converge in law to the sampled array of k, jointly on every finite set of indices in the topology of uniform convergence on compact positive-time intervals. In particular the multiset can be empty. If the prescribed model is given by an abstract density array satisfying the finite identities in Towsner's Definition 2.15, the same conclusion holds with its continuous modification.

Our previous proof [S] establishes the genuine continuous-time finite reversible weighted-chain approximation for all these visible models and defects. The present result is the additional restriction to unweighted graphs of fixed degree, and additionally to bipartite graphs of growing girth. All finite graph constructions below are exact; arbitrary real macro rates are recovered by deterministic choices of integer corridor lengths in the limit. The extraction direction, including necessity of an integer counting-spectrum defect, was established in [E]. Consequently imposing the present restrictions on finite graphs does not change that joint array/trace limit class. Towsner's 2015 source is [T]; its Theorem 3.5 states a weighted-chain converse and does not impose an unweighted fixed-degree or high-girth graph realization.

**Theorem 2 (sharp degree threshold).** In a sequence of connected 2-regular simple graphs with the same time-one trace normalization, the only possible joint array/trace subsequential limits are those of a single finite normalized cycle, or the one normalized heat kernel of the unit circle described in Section 6. In the latter regime the trace is preserved and there are no invisible modes. Connected regular graphs of degree zero or one cannot be normalized as above. Thus three is the minimum degree for the universal statement of Theorem 1.

We first prove the main finite-to-cubic approximation independently of the pseudofinite theory.

## 2. Graph building blocks and electrical corridors

Fix a finite irreducible reversible continuous-time chain on the state set {1,…,m}, with stationary probabilities \(\pi_i>0\), rates \(q_{ij}\ge0\) for i≠j, and \(\pi_iq_{ij}=\pi_jq_{ji}=c_{ij}\). Its generator Q has row sums zero; write A=−Q for its positive generator on \(L^2(\pi)\). Its Dirichlet energy is

\[
 \mathcal E(x,y)=\sum_{i<j:c_{ij}>0}c_{ij}(x_i-x_j)(y_i-y_j).
\tag{3}
\]

The macrograph has one edge per positive c_{ij}; it is connected. We allow m=1 for the finite approximation lemma, though a finite normalized irreducible chain must have m≥3.

Fix a desired integer girth bound g_0≥4. We keep it fixed throughout this finite-chain construction and will subsequently let it grow by diagonalization. We use two familiar finite graph facts: Friedman's theorem [F] supplies, for every sufficiently large even N, a simple cubic graph in which all adjacency eigenvalues except 3 have absolute value at most \(2\sqrt2+\varepsilon<3\). The random-regular short-cycle theorem of Wormald [W], or its explicit girth formulation in McKay–Wormald–Wysocka [MWW], gives positive limiting probability of having no cycles of lengths less than any fixed g_0. Since the spectral event has probability tending to one, both events hold for some simple cubic graph of every sufficiently large even order. These facts are used only for block existence, not for a spectral approximation theorem.

Take the bipartite double cover with the two copies of its vertex set as color classes and each original edge lifted in both directions. It is simple and cubic; its adjacency matrix is \(\begin{pmatrix}0&A\\A&0\end{pmatrix}\), so its eigenvalues are the original eigenvalues and their negatives. The original graph is connected and nonbipartite by the strict absolute bound on nonprincipal eigenvalues, and the double cover is connected. Its Laplacian has a uniform positive gap \(3-2\sqrt2-\varepsilon\) away from zero. Its girth is at least that of the original graph: any nonbacktracking closed walk in the cover projects to a nonbacktracking closed walk of equal length in the base, which contains a cycle no longer than itself. Thus there exist simple connected bipartite cubic expander blocks of every sufficiently large order divisible by four, all with girth at least g_0 and a common positive Laplacian gap. Their existence is deterministic in the sense that one could search the finite graph list for these certified properties; efficient construction is not required here.

For a large integer N choose independent such expander blocks B_i with orders \(N_i=4\lfloor\pi_i N/4\rfloor\), sufficiently large that each has at least as many distinct edges as macro neighbors of state i. Ignore finitely many small N. In block B_i replace one distinct chosen edge for each macro neighbor j by a length-three path with two new internal vertices. They have degree two and opposite colors; call these the two ports for the macro edge i,j. Chosen edges may share old endpoints, and this causes no issue. All original vertices retain degree three; subdivision preserves bipartiteness and does not decrease girth.

Choose once for this fixed g_0 a finite connected bipartite simple cubic graph D of girth at least g_0 and a nonbridge edge with endpoints u,v. Such a graph is provided by the same family just constructed, and an edge on any cycle is a nonbridge. Delete that edge. The resulting two-terminal network D' is connected, simple and bipartite; u,v have degree two and opposite colors, and every other vertex has degree three. Let r>0 be its effective resistance between the two terminals for unit edge conductances. The usual Dirichlet principle says that for prescribed terminal values x,y the minimum sum of squared edge differences is \((x-y)^2/r\). This follows directly by solving the finite graph harmonic equations at internal vertices; equivalently the outward current at the first terminal is (x−y)/r. The minimizer lies between its terminal values by the discrete maximum principle.

For integer h≥1, a corridor with h copies of D' consists of those copies in a row, joining successive opposite-color terminals by a single edge, and joining the two end terminals by single edges to prescribed opposite-color external ports. Every vertex internal to the corridor then has degree three. The resistance between the ports is exactly

\[
 R(h)=hr+(h+1)=h(r+1)+1.
\tag{4}
\]

Indeed the h subnetwork resistances and h+1 connector edges are in series. The equality alternatively follows by minimizing the sum of conductance-weighted squared terminal differences with fixed outer difference, by Cauchy–Schwarz; the minimizer has equal current through each segment. Note that a connected bipartite network path between opposite-color terminals has odd length. Choosing orientations of the copies along the corridor gives precisely the required coloring of all connector edges. The corridor has O(h) internal vertices and graph distances O(h) from the starting port, with constants depending on the fixed D'. As a small explicit case when no high girth is requested beyond four, D=K_{3,3}, D' is K_{3,3} minus one edge, and r=5/4: for terminal potentials 1,0 the internal values on the other two vertices in the first and second color classes are 2/5 and 3/5, respectively. The current from the 1 terminal is 4/5.

Put \(\ell=\lfloor\sqrt N\rfloor\). For each macro edge i,j use **two** corridors of the same length h_{ij}=h_{ij}(N), joining the first-color port of block i to the second-color port of block j and vice versa. Choose positive integer h_{ij} so that

\[
 {2\ell\over R(h_{ij})}\longrightarrow c_{ij}.
\tag{5}
\]

For example take the nearest positive integer to \(2\ell/(c_{ij}(r+1))\). All these lengths are \(\Theta(\ell)\) for the fixed finite chain and fixed gadget, with constants allowed to depend on them. Each used port now has degree three. The resulting graph G_N is finite, connected, simple, bipartite and exactly 3-regular. No edge of the construction can create a multiple edge or a loop, because the internal vertices of each corridor and each original block are disjoint, all subdivisions have distinct new vertices, and every port is used exactly once. There are \(O(\ell)\) corridor vertices and finitely many ports in addition to the original total \(N+O(1)\) vertices, so

\[
 M_N=|V(G_N)|=N+O(\ell).
\tag{6}
\]

Every cycle wholly in a subdivided block or a gadget has length at least g_0. A simple cycle using a connector edge of a corridor cannot enter and leave the same corridor port without repeating that connector edge, because each connector separates the serial parts of that corridor within its own network. Thus if the cycle is not wholly in a single block or gadget, it must traverse some complete corridor between two macro ports, and its length is at least the number of connectors in that corridor. This tends to infinity for each used macro edge. Consequently G_N has girth at least g_0 for all sufficiently large N. If m=1, no corridor is necessary and the same assertion is immediate.

## 3. Energy convergence and spectral separation

The graph chain will initially have per-edge jump rate

\[
 a_N=M_N\ell .
\tag{7}
\]

This is an accelerated simple random walk, with all edge rates equal; the degree is exactly three, not growing. Denote by \(\mu_N\) the uniform probability on its vertices and by \(\mathcal E_N\) the scaled \(L^2(\mu_N)\) energy. Since the vertex probability is 1/M_N, for real functions f,h,

\[
 \mathcal E_N(f,h)=\ell\sum_{\{v,w\}\in E(G_N)}
                       (f(v)-f(w))(h(v)-h(w)).
\tag{8}
\]

The large scale makes each expander block nearly constant in a bounded-energy low mode, while the long resistive corridors retain finite effective macro energies.

Let C_i be the subdivided block, including its ports but not corridor vertices, and \(\bar f_i\) the unweighted mean of f over C_i. We claim that uniformly for large N (for this fixed chain and g_0),

\[
 \sum_{v\in C_i}|f(v)-\bar f_i|^2
       \le C\sum_{\{v,w\}\in E(C_i)}|f(v)-f(w)|^2.
\tag{9}
\]

In the original expander B_i, this is the spectral-gap inequality with its original edge set and original mean. On each unsubdivided edge the difference is unchanged; on each edge replaced by the length-three path, the old endpoint difference squared is at most three times the sum of the three path-edge difference squares. Hence the sum of deviations on old vertices from their old mean is at most a fixed constant times the new internal energy. Each new port differs from a neighboring old endpoint by one edge difference or, at worst, by two adjacent edge differences; the total number of ports is fixed here. Squaring and summing this bound gives the same estimate on all the new vertices relative to the old mean. The new mean minimizes the sum of squared deviations over all block vertices, which proves (9). In particular each port's squared deviation from its block mean is bounded by the right side of (9).

For a corridor P with starting port u and h=\(\Theta(\ell)\) gadgets, the elementary path Cauchy–Schwarz inequality gives

\[
 \sum_{v\text{ internal to }P}|f(v)|^2
 \le C\ell |f(u)|^2+C\ell^2
             \sum_{\{v,w\}\in E(P)}|f(v)-f(w)|^2.
\tag{10}
\]

Each internal vertex can be joined to u by a path of length at most \(C\ell\), using only corridor edges; then \(|f(v)|²\le2|f(u)|²+2C\ell\sum_{E(P)}|\Delta f|²\). There are at most \(C\ell\) vertices, proving (10).

Use \(\mathcal W_N=\{f:\bar f_i=0\ \forall i\}\), a subspace of codimension m. Equations (9) and (10), applied to all the disjoint blocks and corridors, imply

\[
 \|f\|_{L^2(\mu_N)}^2
 \le {C\ell^2\over M_N}\sum_{E(G_N)}|\Delta f|²
 = {C\ell\over M_N}\mathcal E_N(f,f),
 \qquad f\in\mathcal W_N .
\tag{11}
\]

There are finitely many corridors for the fixed chain; each start-port value is controlled by (9) on \(\mathcal W_N\). The min–max principle therefore bounds the (m+1)-st and every subsequent positive-generator eigenvalue of \(a_NH_{G_N}\) below by \(M_N/(C\ell)\). We index the first eigenvalue 0 by j=1. This bound is important: it makes all artificial spectral dimensions collectively disappear from the positive-time trace, not merely each fixed high eigenmode separately.

We now analyze bounded-energy f_N with L²(μ_N) norms bounded. Its internal unscaled graph energy is \(O(1/\ell)\) by (8). Thus (9) shows that each port differs from its block mean by \(O(\ell^{-1/2})\) and that the sum of squared deviations on each entire block is \(O(1/\ell)\). The block means are bounded because \(|C_i|/M_N\to\pi_i>0\), and (10) implies that the total squared L²(μ_N) mass on corridor vertices is \(O(\ell/M_N)\), tending to zero. It follows that along any subsequence where the block means converge to a vector x, the norms converge to \(\|x\|_{L²(\pi)}\); the same applies to inner products of finitely many such sequences. On each corridor the minimum energy bound at the actual two port values gives a lower bound for the total energy. In view of (5) and convergence of the port values, it yields

\[
 \liminf_N\mathcal E_N(f_N,f_N)\ge\mathcal E(x,x).
\tag{12}
\]

Two corridors per macro edge combine to its coefficient c_{ij}. The internal block energy can only increase the left side.

Conversely for any vector x∈ℝ^m, extend it to a function \(\mathcal J_N x\) on G_N by making block C_i constant x_i and giving each corridor its minimum-energy harmonic interpolation between those two constants. The maximum principle bounds its absolute value by \(\max_i|x_i|\). Therefore its norm and its energy satisfy

\[
 \begin{split}
 \langle\mathcal J_Nx,\mathcal J_Ny\rangle_{L²(\mu_N)}
       &\longrightarrow\langle x,y\rangle_\pi,\\
 \mathcal E_N(\mathcal J_Nx,\mathcal J_Ny)
       &=\sum_{i<j}{2\ell\over R(h_{ij})}
                    (x_i-x_j)(y_i-y_j)
        \longrightarrow\mathcal E(x,y).
 \end{split}
\tag{13}
\]

The sums include only positive macro edges. No rationality restriction on π or c was used.

Let \(0=\alpha_1\le\cdots\le\alpha_m\) be the eigenvalues of A on \(L²(\pi)\), and \(0=\lambda_{N,1}\le\cdots\le\lambda_{N,M_N}\) those of \(a_N H_{G_N}\); all multiplicities are counted. Equation (13) and finite-dimensional min–max using the span of the first j macro eigenvectors yield \(\limsup_N\lambda_{N,j}\le\alpha_j\) for j≤m. For the reverse bound take any subsequence realizing the lower limit of λ_{N,j}, and first j orthonormal real graph eigenvectors along it. Their norms and energies are bounded, so their block means have a further convergent subsequence. The limiting j macro vectors are orthonormal by the preceding bounded-energy norm calculation. For any linear combination, (12) bounds the macro energy by the lower limit of its graph energy, which is at most the limiting λ_{N,j} times the coefficient squared norm. The macro min–max principle then gives the reverse inequality. We conclude

\[
 \lambda_{N,j}\longrightarrow\alpha_j\ (1\le j\le m),\qquad
 \lambda_{N,j}\ge c_0 M_N/\ell\ (j>m)
\tag{14}
\]

with c_0>0 depending on the fixed finite construction. The displayed bound for j>m is empty if the graph has no additional modes, though for large N it has many.

We also need identification of the limiting eigenvectors, especially when eigenvalues repeat. Take simultaneously graph eigenvectors \(\psi_{N,1},\ldots,\psi_{N,m}\), orthonormal in \(L²(\mu_N)\), along any subsequence on which their block means converge to vectors \(\phi_1,\ldots,\phi_m\). They form an orthonormal macro basis. For a corridor P, the discrete integration by parts identity for the harmonic interpolation h=\(\mathcal J_N y\) reads

\[
 \sum_{E(P)}\Delta f\,\Delta h
   = {(f(u)-f(v))(y_i-y_j)\over R(h_{ij})},
\tag{15}
\]

where u and v are the two external ports in blocks i and j. This holds for any f, not just harmonic f: summing the Laplacian of h against f leaves only the two boundary currents, all internal currents balancing. By (8), (15) and the port convergence, the left side of the graph eigen-equation tested on \(\mathcal J_N y\) converges to \(\mathcal E(\phi_j,y)\). Its right side converges to \(\alpha_j\langle\phi_j,y\rangle_\pi\) by (14), block mean convergence, and the vanishing corridor mass for both factors. Thus \(\phi_j\) is an eigenvector of A with the correct eigenvalue. This verifies eigenvector identification without selecting a canonical basis in degenerate eigenspaces.

## 4. Sampled heat kernels, diagonals and trace

The high-mode contribution to the trace obeys, for every a>0,

\[
 \sup_{t\ge a}\sum_{j>m}e^{-t\lambda_{N,j}}
 \le M_N e^{-ac_0 M_N/\ell}\longrightarrow0.
\tag{16}
\]

The last limit holds for \(\ell=\lfloor\sqrt N\rfloor\) and (6). The finite modes in (14) then give locally uniform convergence of graph heat traces to \(\sum_{j=1}^m e^{-t\alpha_j}\), the ordinary heat trace of the original finite chain. In particular we have recovered all of its trace, not just the visible sampled part.

We describe the sampled kernel convergence explicitly. Label each block vertex v by i(v)=i when v∈C_i. Assign arbitrary labels to corridor vertices (their proportion tends to zero). Along each subsequence of graph eigenvectors with converging block means as above,

\[
 \|\psi_{N,j}-\phi_j(i(\cdot))\|_{L²(\mu_N)}\longrightarrow0,\quad j\le m.
\tag{17}
\]

Indeed the block deviations and the differences of block means tend to zero in this norm; the eigenvectors' corridor mass tends to zero by (10), and the macro functions are bounded. The graph density at t relative to μ_N has spectral expansion \(\sum_j e^{-t\lambda_{N,j}}\psi_{N,j}(v)\psi_{N,j}(w)\). On the product probability space, (17) and the elementary product estimate \(\|f\otimes f-g\otimes g\|_2\le(\|f\|_2+\|g\|_2)\|f-g\|_2\) control its first m terms. Their limit, in the sense of label kernels, is

\[
 k_t(i(v),i(w))=\sum_{j=1}^m e^{-t\alpha_j}
                                  \phi_j(i(v))\phi_j(i(w)).
\tag{18}
\]

It is independent of the chosen eigenbasis. The high-mode tail squared L²(product) norm is its trace tail at 2t, tending to zero by (16).

At v=w the diagonal tail is nonnegative, and its L¹(μ_N) norm equals its trace tail at t, also tending to zero. The first m diagonal terms converge in L¹ by \(\|f²-g²\|_1\le(\|f\|_2+\|g\|_2)\|f-g\|_2\). Thus both diagonal and off-diagonal entries converge in probability in the coupling where graph vertices are iid uniform, and their labels are compared to iid stationary macro labels, the latter by a coupling with mismatch probability tending to zero since the finite label probabilities tend to π. The full sequence conclusion follows from the subsequence principle: every subsequence admits a further one with the verified macro eigenbasis and identical kernel limit.

For time functions, compact-interval convergence in probability can be proved either by the same finite-mode bounds and positivity of diagonal tails, or by a grid. For clarity, at t≥a>0 the derivative of the graph spectral kernel is bounded in absolute value by

\[
 C_a\big(k_{G_N,a_N,a/2}(v,v)+k_{G_N,a_N,a/2}(w,w)\big).
\tag{19}
\]

This follows from \(\lambda e^{-t\lambda}\le C_a e^{-a\lambda/2}\) and \(2|xy|\le x²+y²\), term by term. Expected diagonal values under μ_N equal the already convergent trace at a/2. Thus the random Lipschitz bound for any finite iid sample is tight, and the finite time grid and pointwise convergence give compact-time convergence in probability. The finite macro model has the corresponding continuous kernel. In particular the rare corridor states do not create a diagonal bias hidden by off-diagonal convergence: their possible high-density contribution to the micro-mode diagonal is accounted for by (16), while the first m modes have vanishing corridor L² mass.

We have proved a constructive finite approximation lemma for any finite irreducible reversible chain and any requested fixed girth:

For fixed macro data, there are connected simple bipartite cubic graphs of unbounded sizes and the common-edge rates (7), for which sampled arrays converge to the macro array and heat traces converge locally uniformly, with all additional eigenmodes escaping to infinite rates. The geometry and all estimates above apply also when the finite stationary law or conductances are irrational.

## 5. Exact normalization and the full pseudofinite closure

Suppose now the fixed finite macro chain is already normalized, with heat trace G(1)=2. Since it is irreducible and finite, \(m\ge3\), its nonconstant eigenvalues are strictly positive, and \(G(t)\) is continuous and strictly decreasing. For any fixed ε∈(0,1/2), one has \(G(1-\varepsilon)>2>G(1+\varepsilon)\). By the trace convergence in Section 4, for all sufficiently large N the same strict inequalities hold for \(\mathcal G_{G_N,a_N}\) at the two indicated times. Since the finite graph has more than two vertices and is connected, its trace has a unique time \(\theta_N>0\) where it equals two. The inequalities give \(1-\varepsilon<\theta_N<1+\varepsilon\), for each ε eventually. Hence θ_N→1; replace a_N by \(a_N\theta_N\). This produces exact normalization, with the same finite macro limit, both for the traces and the array time functions. Compact-time convergence justifies this substitution without a uniform bound on derivatives over all finite macro chains.

For Theorem 1, use the genuine continuous-time converse and defect construction of [S] to choose a sequence of finite irreducible reversible chains, already normalized exactly at 1, whose trace limits and sampled arrays are the prescribed ones. The result in [S] works even when g+H is flat at two, and includes the abstract array version. For the nth such finite chain run the construction of Sections 2–4 with desired girth \(g_0=n+4\). Within that construction choose N sufficiently large that after the preceding exact normalization:

* the girth is at least n+4 and the graph has at least n vertices;
* its heat trace differs from the finite chain's trace by at most 1/n on [1/n,n];
* the joint law of the first n sample indices on [1/n,n] is within 1/n of the corresponding finite-chain law in any metric for weak convergence on this finite product of continuous-function spaces (for example bounded Lipschitz distance).

The choices exist by the fixed-chain convergence and finite-chain time normalization just proved. No uniform spectral gap or fixed graph-size bound across the changing macro chains is assumed. In particular when the eventual limiting trace is flat, one makes the individual graph's trace error smaller than the specific finite macro chain's strictly positive trace decrement; all scaling arguments are done at the correct order of limits. Diagonalization gives (2) and the sampled kernel convergence of Theorem 1. The finite-degree assumption is respected at every stage, and the girth tends to infinity.

As a consequence, every sequence produced in Theorem 1 has the same local rooted graph limit, the infinite 3-regular tree: when the girth exceeds 2R+1 every radius-R rooted neighborhood in the graph is the corresponding tree ball. The arbitrary global time-normalized density and trace limits therefore cannot be identified from this local graph geometry alone. This is not a statement that time-normalized heat kernels on an expander sequence by itself retain nontrivial macro dynamics; the sparse corridors enforce the global slow modes.

Theorem 1 combined with [E] also shows that escape of spectral dimensions is possible even for uniform stationary probabilities and vertex degrees exactly three: a small set of vertices can carry a finite trace contribution after the global time normalization while being absent in a fixed iid sample with probability tending to one. It is the global dynamics and the sampling topology, not nonuniform stationary weights or large vertex degrees, that permit the phenomenon.

## 6. The sharp degree-two classification

A connected regular simple graph of degree zero or one has at most two vertices. Its time-one trace is at most two and strictly less than two at any positive time scale when it consists of one edge, so cannot satisfy the prescribed normalization. Every connected simple 2-regular graph is a cycle C_N, N≥3.

Let a_N be the unique exact time scale for C_N. Its scaled positive generator has eigenvalues \(4a_N\sin²(\pi j/N)\), \(j=0,\ldots,N-1\). If a sequence of these graphs has bounded N, any convergent subsequence has a further subsequence of a single N and hence the identical normalized finite cycle law. It remains to treat N→∞. Put \(s_N=a_N/N²\). If s_N had a subsequence tending to zero, the j=1 and j=N−1 terms of the trace would both tend to one, making the total trace at time one at least three in the limit, contradiction. If s_N had a subsequence tending to infinity, use \(\sin(\pi j/N)\ge2\min(j,N-j)/N\) for 0≤j≤N. The trace is then bounded by

\[
 1+2\sum_{j\ge1}\exp(-16s_N j²)\longrightarrow1,
\]

again impossible. Thus s_N remains in a compact positive interval for all sufficiently large N. Along every subsequence with limit s>0, dominated convergence using the same sine bound gives

\[
 2=\lim_N\mathcal G_{C_N,a_N}(1)
    =1+2\sum_{j=1}^\infty e^{-4\pi^2sj²}.
\tag{20}
\]

The right hand side is a continuous strictly decreasing function of s, from infinity to one, so there is a unique positive s_* satisfying (20). Hence the whole s_N sequence tends to s_*.

Writing the vertex coordinate as x=v/N mod 1, the normalized density of the cycle is the Fourier sum of its scaled eigenvalues times \(\exp(2\pi i j(v-w)/N)\). Group frequencies j and N−j, treating the midpoint if N is even as a single term. For fixed frequencies their coefficients converge to those of

\[
 k_t^{\rm circ}(x,y)
 =1+2\sum_{j=1}^\infty e^{-4\pi^2s_*tj²}\cos(2\pi j(x-y)),
\tag{21}
\]

the periodic heat kernel with respect to uniform probability on the unit circle. The Gaussian tail bound above makes the convergence uniform over all pairs of discrete vertex coordinates and all t in any compact positive-time interval. Independent uniform discrete vertex coordinates can be coupled to independent uniform circle coordinates by rounding; (21) is continuous, so this proves the sampled-array convergence. The traces converge to the sum of the same visible eigenvalues, locally uniformly for t>0, and no spectral dimension disappears. This proves Theorem 2.

For an explicit universality obstruction, the constant-one visible kernel with one invisible rate zero satisfies (1). It is attainable by Theorem 1 but impossible for degree two: every exactly normalized cycle has sampled diagonal at t=1 identically two by vertex transitivity, while the proposed visible diagonal is identically one. Thus degree three is genuinely necessary, not only sufficient for our construction.

## 7. Scope and references

We use the standard spectral graph gap of cubic expanders, basic two-terminal resistor reduction, and finite Rayleigh min–max. Neither individual ingredient is claimed new. The substantive construction is their simultaneous use to recover an arbitrary finite reversible generator including its entire positive-time heat trace, then realize all joint pseudofinite array/trace limits with one fixed unweighted degree, bipartiteness, and girth tending to infinity. We distinguish this time-rescaled sampled-density topology from ordinary local weak graph limits and from spectral-edge limits without time acceleration.

[T] Henry Towsner, *Limits of sequences of Markov chains*, Electron. J. Probab. 20 (2015), paper 77, [DOI 10.1214/EJP.v20-4188](https://doi.org/10.1214/EJP.v20-4188), [arXiv:1404.3815v3](https://arxiv.org/abs/1404.3815v3), Definitions 2.1, 2.6, 2.15 and Theorems 3.4–3.5. The source weighted reversible chain converse is credited.

[S] B. Stone, *Genuine continuous-time approximation of Markov density arrays, and exact attainability of invisible trace spectra*, January 1, 2027, companion manuscript. We use Theorems 1–2, including the rare-state exact normalization. This is the only nonclassical dependency of the pseudofinite extension; Sections 2–4 above are independent. [Immutable companion](https://github.com/blakestone-x/math/blob/3edec53e05da73a0543597ad33963b12d67a8e7c/Probability/Towsner-MarkovDensityArrays-GenuineContinuousTimeConverse-ExactInvisibleSpectralDefect-20270101/paper.md).

[E] Previous repository result, *Analytic extraction of reversible Markov density arrays, with the exact trace-normality repair*, December 28, 2026, [immutable text](https://github.com/blakestone-x/math/blob/306d74e27c7a06b7a923c9efe6c2b6d05346c7fe/Probability/Towsner-Aldous-Zhang-Markov-Density-Limits-Trace-Normality-Repair-20261228/Analytic-Extraction-and-Repair.md). The necessity side of counting-spectrum defect and corrected extraction are credited.

[F] Joel Friedman, *A proof of Alon's second eigenvalue conjecture and related problems*, Memoirs of the AMS 195 (2008), no. 910, [arXiv:cs/0405020](https://arxiv.org/abs/cs/0405020). For the uniform simple regular graph formulation see also J. Friedman and D. Kohler, and J. Friedman and D. Puder, *A note on the trace method for random regular graphs*, [arXiv:2006.13605](https://arxiv.org/abs/2006.13605), introduction.

[W] N. C. Wormald, *The asymptotic distribution of short cycles in random regular graphs*, J. Combin. Theory Ser. B 31 (1981), 168–182, [DOI 10.1016/S0095-8956(81)80022-6](https://doi.org/10.1016/S0095-8956(81)80022-6).

[MWW] B. D. McKay, N. C. Wormald and B. Wysocka, *Short cycles in random regular graphs*, Electron. J. Combin. 11 (2004), R66, [DOI 10.37236/1819](https://doi.org/10.37236/1819).

For the separate topological realization question, Z. He, *A continuous Polish realisation of reversible density-array limits*, [WRS-P007995/v/1](https://worldresearchstate.com/research/papers/WRS-P007995/v/1/paper.pdf), Theorem 1, December 12, 2026, and J. Zhang, *Topological Realization, Ray-Knight Compactification, and Branch-Point Obstructions for Pseudofinite Reversible Markov Chains*, [arXiv:2612.34790v1](https://arxiv.org/abs/2612.34790v1), provide prior Feller/topological results. Those are not graph approximation results, and no new topological realization is claimed here.

The complete construction was independently reconstructed in two internal cold reviews, including high-girth expander existence, bipartite paired ports, corridor resistance, block and corridor estimates, the micro-mode heat-trace bound, macro eigen-equation testing, diagonal/time-function convergence, exact normalization and the cycle threshold. Direct current and historical source checks, untruncated relevant own repository category trees, and WRS/AIRR catalog screening found no matching fixed-degree density-array universality theorem outside the credited weighted framework. This is a scoped review, not external peer review or absolute priority certification.

The supplementary exact diagnostic `TowsnerCubicCorridorElectricalDiagnostic.py` and its reference `TowsnerCubicCorridorElectricalDiagnostic-output.json` check graph simplicity, connectedness, bipartiteness, degree three, and harmonic interpolation on 27 finite graphs, with 432 exact rational bilinear energy identities. Run `python TowsnerCubicCorridorElectricalDiagnostic.py`. These finite checks illustrate the electrical gadget only; the asymptotic statement is proved above.

