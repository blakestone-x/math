# A complete algebraic-point complexity dichotomy for the connected-set and node-reliability polynomials, even on planar bipartite graphs of maximum degree three

Blake Stone — 1 January 2027

## Abstract

Lucas Mol's 2016 thesis proved fixed-point \(\#\mathrm P\)-hardness of the connected-set polynomial away from a countable exceptional family and explicitly asked about the remaining points, including the node-reliability value at 2. We resolve all those exceptional points and the entire algebraic plane. For every fixed nonzero algebraic complex number \(z\), exact evaluation of the connected-set polynomial at \(z\) is \(\#\mathrm P\)-hard under polynomial-time Turing reductions even for connected simple planar bipartite graphs of maximum degree three; \(z=0\) is trivial. Consequently the independent-node reliability polynomial is \(\#\mathrm P\)-hard at every fixed algebraic \(p\notin\{0,1\}\) on the same restricted class, with trivial endpoints. The proof gives a uniformly bounded-degree graph interpolation framework: attach a single path to each weighted vertex, with fixed even-cycle decorations when the evaluation point is a root of unity. The resulting rooted activity values run through an infinite sequence of distinct algebraic numbers, even where the earlier lexicographic clique construction becomes periodic. A plane port replacement and a two-activity coefficient recover an exact planar Tutte evaluation. A signed cancellation at activity -1 forces the otherwise unmarkable cubic ports into every contributing subset, giving the sharp degree threshold: degree at most two is polynomial-time evaluable at every point. Positive rational normalized evaluations are \(\#\mathrm P\)-complete and all other nontrivial rational normalized evaluations are GapP-complete under Turing reductions.

## 1. Statements and prior scope

For a finite simple graph \(G=(V,E)\) define
\[
 C(G;z)=\sum_{\substack{\varnothing\ne S\subseteq V\\G[S]\ {\rm connected}}}z^{|S|}.
 \tag{1}
\]
In particular the empty set is excluded and a singleton is connected. For \(N=|V|\), the independent-node reliability polynomial is
\[
 {\rm nRel}(G;p)=\sum_{\substack{\varnothing\ne S\subseteq V\\G[S]\ {\rm connected}}}
                      p^{|S|}(1-p)^{N-|S|}.
 \tag{2}
\]
For \(0\le p\le1\), (2) is the probability that the nonempty surviving vertex set induces a connected subgraph when vertices survive independently with probability p and graph edges are perfectly reliable. The formula is also a polynomial at arbitrary complex p. It is different from all-terminal edge reliability, where all vertices survive and the random objects are edge subsets. It is also different from the connected **partition** polynomial of Simon–Tittmann–Trinks; that polynomial sums over partitions of the entire vertex set into connected blocks. Here the objects are single connected induced vertex subsets.

For a fixed algebraic complex evaluation point, exact output is represented in a fixed rational basis of its number field. The field, its structure constants, and all point-dependent finite gadgets may be fixed in the oracle problem.

**Theorem 1.** For every fixed algebraic \(z\ne0\), exact evaluation \(G\mapsto C(G;z)\) is \(\#\mathrm P\)-hard under polynomial-time Turing reductions on connected simple planar bipartite graphs of maximum degree at most three. It belongs to \(\mathrm{FP}^{\#\mathrm P}\), taking its exact number-field output into account. For \(z=0\) it is identically zero. Hence these are complete algebraic-point complexity alternatives even on planar bipartite subcubic graphs. For graphs of maximum degree at most two, exact evaluation is polynomial at every algebraic point.

**Theorem 2.** For every fixed algebraic \(p\notin\{0,1\}\), exact evaluation \(G\mapsto {\rm nRel}(G;p)\) is \(\#\mathrm P\)-hard under the same reductions and same graph restrictions, and belongs to \(\mathrm{FP}^{\#\mathrm P}\). For \(p=0\) it is zero, and for \(p=1\) it is the indicator that the graph is nonempty and connected. Maximum degree at most two is polynomial-time evaluable at every algebraic p.

If \(z=a/b\ne0\) is rational in lowest terms with b positive, \(b^N C(G;z)\) is a \(\#\mathrm P\)-complete function when a is positive, or a GapP-complete function under polynomial-time Turing reductions when a is negative. If \(p=a/b\notin\{0,1\}\) is rational in lowest terms with b positive, \(b^N{\rm nRel}(G;p)\) is \(\#\mathrm P\)-complete when \(0<a<b\), and GapP-complete under Turing reductions otherwise. Completeness throughout is with respect to exact-function Turing reductions, not parsimonious reductions or approximation.

**Historical question.** The source is Lucas Mol, *On Connectedness and Graph Polynomials*, PhD thesis, Dalhousie University, April 2016 [M16]. Definition 4.0.1 defines (1), and §4.1, Theorem 4.1.2 (printed pp.91–92) proves \(\#\mathrm P\)-hardness for fixed z with \(z\ne-1\) and \(1+z\) not a root of unity, via clique lexicographic products \(C(G[K_t];z)=C(G;(1+z)^t-1)\). It explicitly leaves the two real cases \(-1,-2\) unresolved (apart from trivial zero). Section 6.4 (printed p.166) asks whether node reliability at \(p=2\) is polynomial-time evaluable and more generally asks about connected-set evaluations when \(1+z\) is a root of unity. Our theorem answers those questions by exact hardness, including all algebraic exceptional points, and strengthens the graph restrictions. The equivalence (2) with (1) at a transformed argument is already given in that thesis (printed p.85); we use it, not claim it as original. The ordinary connected-set count \(C(G;1)\) was already proved \(\#\mathrm P\)-complete, including planar and bipartite restrictions, by Sutner–Satyanarayana–Suffel [SSS91]. Our reductions instead start from the exact planar Tutte evaluations \(T_G(1,2)\) and \(T_G(1,1/2)\), credited to the planar evaluation dichotomy [V05]; no first hardness claim at z=1 is made.

The only new mathematical mechanisms needed are the rooted activity construction at all complex nonzero points and a planar bounded-degree weighted extraction. They avoid the isolated exceptional angles in the earlier clique product and avoid creating arbitrarily large degree.

## 2. Rooted activity by an attached path

Fix \(z\ne0\). If a connected graph \(T\) has a specified vertex \(r\), call
\[
 F(T,r;z)=\sum_{\substack{r\in S\subseteq V(T)\\T[S]\ {\rm connected}}}z^{|S|-1}
 \tag{3}
\]
its root-normalized connected-set polynomial at z. Attach T to a previously existing vertex v by the single bridge vr, keeping all vertices of T private. In a connected set that contains v and has a nonempty intersection with T, its intersection with T must contain r and be connected in T; otherwise some selected component in T has no path to v. Conversely every such intersection gives a connected extension. Thus the multiplicative change in the weight of a selected v is
\[
 1+z F(T,r;z).
 \tag{4}
\]
The term 1 is the empty selection of T. If v is absent but a selected set meets another original vertex, no T vertex can be selected. If the entire selected set lies in T it contributes \(C(T;z)\), independently of the rest of the original graph.

We will build, for every fixed \(z\ne0\), a sequence \(T_t\), \(t=1,2,\ldots\), of connected planar bipartite rooted graphs, with maximum degree at most three, root degree at most two and size \(O_z(t)\), for which the corresponding activity multipliers
\[
 A_0=1,\qquad A_t=1+zF(T_t,r_t;z)\quad(t\ge1)
 \tag{5}
\]
are pairwise distinct. The symbol \(t=0\) denotes no attachment; its contribution \(C(T_0;z)\) is zero. Once the bridge is added, the root degree stays at most three.

### 2.1. Generic point and the point 1

If z is not a root of unity, let \(T_t\) be an ordinary path on t vertices rooted at an endpoint. A selected subset containing v can extend along an initial segment of the path, so
\[
 A_t=\sum_{i=0}^t z^i=\frac{1-z^{t+1}}{1-z}.
 \tag{6}
\]
The case z=1 is dealt with by the same path but gives \(A_t=t+1\). When z is neither zero nor a root of unity, two equal values in (6) would imply \(z^{t+1}=z^{s+1}\), hence \(z^{t-s}=1\), a contradiction for \(t\ne s\). This covers all complex nonzero z other than roots of unity distinct from 1. We next treat every one of those roots uniformly.

### 2.2. Root-of-unity points

Let z be a root of unity of order \(h\ge2\). Choose a fixed even integer \(l\ge4\) divisible by h; we will take it sufficiently large. Let \(D_l\) be the cycle on l vertices with a designated root r. A nonempty proper connected vertex subset of the cycle is a single consecutive arc; for any size \(1\le j\le l-1\) exactly j distinct such arcs contain the root. The full cycle is a single set. Therefore
\[
 F_l=F(D_l,r;z)=\sum_{j=1}^{l-1}jz^{j-1}+z^{l-1}.
 \tag{7}
\]
Since \(z^l=1\) and \(z\ne1\), differentiating the finite polynomial identity \(\sum_{j=0}^{l-1} X^j=(1-X^l)/(1-X)\) at \(X=z\) gives
\[
 F_l=-\frac{l z^{l-1}}{1-z}+z^{l-1},\qquad
 1+z F_l=2-\frac{l}{1-z}.
 \tag{8}
\]
Set
\[
              \lambda=z(1+zF_l)=z\left(2-\frac{l}{1-z}\right).
 \tag{9}
\]
Because \(|z|=1\) and \(1-z\ne0\), \(|\lambda|\to\infty\) as l tends to infinity through even multiples of h. Fix one l with \(|\lambda|>1\). For example \(l\ge12\) is sufficient: \(|1-z|\le2\) implies \(|2-l/(1-z)|\ge l/2-2>1\) if \(l>6\). Any fixed even multiple of h at least 12 works.

Let \(T_t\) consist of a spine path with vertices \(s_1,\ldots,s_t\), rooted at \(s_1\), and at each spine vertex attach one private copy of \(D_l\) by a single bridge from that spine vertex to the root of its own cycle. The cycles are even, so each attached graph is bipartite; the entire graph is planar and bipartite. Spine vertices have at most two spine neighbors and a single cycle bridge; the first spine vertex has degree at most two. A cycle root has its two internal cycle neighbors and its bridge, so degree three; all other cycle vertices have degree two. Thus the stated degree bounds and size \(t(l+1)\) hold.

A connected subset meeting the base v extends into exactly an initial segment \(s_1,\ldots,s_j\) for some \(0\le j\le t\). In each chosen spine vertex, the cycle attachment is independently either absent or a rooted connected set; each spine vertex plus its optional cycle therefore has weight precisely \(\lambda\) by (4) and (9). This proves
\[
                        A_t=\sum_{j=0}^t\lambda^j.
 \tag{10}
\]
Since \(|\lambda|>1\), \(\lambda\ne0,1\) and \(\lambda\) is not a root of unity. The same geometric-sum argument as in (6) shows all these activities are distinct. Unlike adding independent leaves at v, which raises its degree and fails at some cancelling values, this construction uses exactly one new incidence at v and works for every root-of-unity evaluation point.

Note that all graphs in this construction are ordinary simple graphs, with no edge weights and no loops. The argument is a weighted counting identity for unweighted graphs evaluated at a fixed complex z. It does not assume that the weights (9) are real or positive. The complex arithmetic is exact.

## 3. Independent interpolation on two vertex classes

Let H be a connected simple planar bipartite graph, with a specified disjoint partition \(V(H)=U\sqcup W\), where either class may be empty. Define
\[
 P_H(X,Y)=\sum_{\substack{\varnothing\ne S\subseteq V(H)\\H[S]\ {\rm connected}}}
                         X^{|S\cap U|}Y^{|S\cap W|}.
 \tag{11}
\]
This is a bivariate degree-marked connected-subset polynomial, not the connected-partition polynomial. Put \(n_0=|U|\), \(n_1=|W|\). For each \(0\le r\le n_0,\ 0\le s\le n_1\), form \(H_{r,s}\) by attaching the rooted gadget \(T_r\) from §2 by one bridge to every vertex of U, and \(T_s\) to every vertex of W. Distinct attached copies have disjoint new vertex sets; no attachments are made when the parameter is zero. The added graphs can be embedded in small disjoint neighborhoods incident with the old vertex, choosing any open face sector, so \(H_{r,s}\) is planar. Each private gadget is bipartite and its bipartition can be flipped independently so its added bridge joins opposite colors. Thus the new graph is also bipartite. It is simple and connected. Every old vertex increases in degree by at most one, and all new vertices have degree at most three.

Any connected induced vertex subset of \(H_{r,s}\) either has nonempty intersection S with the original vertices, or lies entirely in a single private gadget. In the first case H[S] must be connected: the private attachments are joined by one bridge and cannot connect different components of H[S]. Conversely, if H[S] is connected, each selected old vertex may use any allowed rooted extension into its attachment independently, and no attachment at an unselected old vertex can be touched. Consequently
\[
 C(H_{r,s};z)=P_H(zA_r,zA_s)
             +n_0 C(T_r;z)+n_1 C(T_s;z).
 \tag{12}
\]
The last two summands arise exactly from selections that avoid the original graph. They can be evaluated by extra queries to the same oracle on the connected gadgets \(T_t\) (or simply set to zero for \(t=0\)); those gadgets meet the promised graph class. There is no need to count any private sets by an exponential enumeration.

Because all \(A_t\) are distinct and \(z\ne0\), the lists \(zA_0,\ldots,zA_{n_0}\) and \(zA_0,\ldots,zA_{n_1}\) have distinct entries. Equation (12) gives the values of (11) on the full Cartesian product of these two lists. Univariate Vandermonde inversion in the first variable for each fixed value of the second, followed by inversion in the second variable for each resulting coefficient, recovers all coefficients of (11) exactly. The degrees are at most \(n_0,n_1\) respectively. This needs polynomially many oracle calls and arithmetic operations in the fixed number field \(\mathbb Q(z)\). The number of vertices in any query is \(O_z((n_0+n_1)^2)\); this follows from the linear gadget size and \(r,s\le n_0+n_1\).

We check bit complexity explicitly. Choose a fixed rational power-basis representation for \(\mathbb Q(z)\), with fixed coordinate denominators for z and fixed rational structure constants for multiplication, and a common fixed integer L clearing these denominators. All coordinates of \(z^j\) for \(j\le M\) have \(O_z(M)\) bits after common-denominator representation; this follows by iterating multiplication by a fixed rational matrix. Hence every polynomial with integer coefficients bounded by \(2^M\) and degree at most M evaluated at z has coordinates of \(O_z(M+\log(M+1))\) bits after clearing a common denominator. The oracle outputs on graphs of M vertices have this form by (1). The activities (6) and (10) are evaluations of polynomials from rooted connected sets of \(O_z(t)\) vertices, hence have polynomial bit size; the Vandermonde entries, consisting of powers of those values up to the displayed bidegrees, do also. Replace any algebraic linear system by a rational linear system using the fixed multiplication matrices in a rational field basis. This only multiplies its size by the fixed field degree. Clear denominators and use exact rational Gaussian elimination with fraction-free or equivalent polynomial-bit arithmetic; the needed numerator and denominator sizes are polynomial by determinant bounds on polynomial-size matrices of polynomial-bit entries. Therefore recovering (11) is genuinely a polynomial-time Turing reduction with number-field output, not just an algebraic-oracle model with unit-cost unbounded numbers.

## 4. Bounded-degree planar reduction from connected spanning edge subsets

Let G be an arbitrary loopless connected plane multigraph. There may be parallel edges, given individual labels, and n original vertices. We wish to compute the number
\[
 B(G)=\#\{A\subseteq E(G):(V(G),A)\ {\rm connected}\}.
 \tag{13}
\]
The input may be assumed connected since the answer is zero for a disconnected nonempty graph, and any loops can be removed with a known factor 2 per loop in (13). For one vertex and no nonloop edges the answer is 1. The plane embedding needed here can be supplied by a polynomial-time planarity/embedding algorithm. The planar hardness source concerns the ordinary planar graph class, so using a computed embedding does not change the computational model.

For each vertex v of degree \(d(v)>0\), place a sequence of \(d(v)\) distinct ports on a small disk neighborhood of v in the cyclic order of the incident edges. Join consecutive ports by an internally disjoint length-two path, using one new separator vertex between each neighboring pair. This makes one private connected path for v, including all its ports, using no added wraparound edge. Each old vertex is replaced by its own path. If G consists of an isolated single vertex, use one private core vertex. The path can be embedded within the disk, following the boundary on the inside between consecutive ports, leaving the original edge-incidence corridors outside it.

For each original edge e=uv, now join its two designated ports by a length-two path through a unique new midpoint \(w_e\), along the original edge corridor. Let H be the resulting graph, and classify into:
- U: all vertices of the private paths (ports and separators);
- W: the \(m=|E(G)|\) edge midpoints \(w_e\).

Every edge of H joins a port to either a separator or a midpoint. Thus H is bipartite, with all ports in one side and all separators and midpoints in the other. Its maximum degree is three: a port has one old edge incidence, now to its midpoint, plus at most two neighbors on its private path; the new separators and midpoints have degree two. The graph is simple even if G has parallel edges: different original edge incidences have distinct assigned ports and every original edge has its own unique midpoint. It is connected and planar by construction, and \(|V(H)|=O(n+m)\).

For any \(A\subseteq E(G)\), put
\[
                         S_A=U\cup\{w_e:e\in A\}.
 \tag{14}
\]
These are exactly the subsets of H containing every core vertex U, by the class partition. Every private path of every original vertex is present connected in \(H[S_A]\). If \(w_e\) is present, both its ports are present and the length-two path connects those private paths; if it is absent, the two paths have no link from that edge corridor. Contract every private path to the corresponding vertex of G, and every present edge-midpoint path to an edge. This preserves connectedness and gives exactly the spanning graph \((V(G),A)\), with individual parallel-edge choices preserved. Hence
\[
           [X^{|U|}]\,P_H(X,Y)
                   =\sum_{\substack{A\subseteq E(G)\\ (V(G),A)\ {\rm connected}}}Y^{|A|}.
 \tag{15}
\]
Evaluating the recovered polynomial in Y at 1 therefore yields B(G). Notice that no requirement that the connected vertex sets be **induced by the selected edge set** has been confused with the edge-subset problem: H[S_A] is induced on its selected vertices, and its edge incidences are completely determined by the midpoint choices.

For completeness, the classical Tutte expansion for a connected graph G yields
\[
 T_G(1,2)=\sum_{A\subseteq E(G)}
            (1-1)^{c(A)-1}(2-1)^{|A|-n+c(A)}=B(G).
 \tag{16}
\]
Here \(c(A)\) denotes the number of components, with the usual value \(0^0=1\). The planar Tutte point \((1,2)\) is \(\#\mathrm P\)-hard by Vertigan's exact planar Tutte dichotomy [V05]. If the planar source includes loops or disconnected inputs, those are removed via their known factors in the Tutte evaluation and the connected components can be evaluated independently; this proves the same hardness for connected loopless planar inputs. We may therefore use (13) as a \(\#\mathrm P\)-hard source.

Apply §3 to H of maximum degree three. All its oracle-query graphs \(H_{r,s}\) have maximum degree at most **four** (and remain connected, simple, planar, and bipartite). Equation (15) then computes the hard quantity (13). This proves the degree-four preliminary hardness result for every fixed nonzero algebraic z. The next subsection improves the bound to three. Importantly, the graph degree cap is independent of z; even if l in §2.2 is large, every added cycle has maximum degree two except its bridge root, and each spine vertex has at most three incident edges. No numerical experiment is needed for the reduction.

### 4.1. The sharp subcubic bound by signed cancellation

We refine the previous reduction to maximum degree three, which will also prove that this degree threshold is optimal. The key is to force every degree-three port without attaching anything to it, using a cancelling free-leaf choice on an absent port.

The same two-variable interpolation of §3 works when there is a third, unmarked set R of original vertices: attach gadgets only to U and W and hold all vertices of R at the fixed original activity z. Thus the recovered polynomial is
\[
 P_{H,z}(X,Y)=\sum_{\substack{\varnothing\ne S\subseteq V(H)\\H[S]\ {\rm connected}}}
       X^{|S\cap U|}Y^{|S\cap W|}z^{|S\cap R|},\qquad
 V(H)=U\sqcup W\sqcup R .
 \tag{16a}
\]
The identical disjoint-attachment argument gives (12) with \(P_{H,z}\) in place of \(P_H\): vertices of R retain activity z, all private sets contribute only at U or W, and no connectivity changes. Its bidegrees and interpolation complexity are unchanged. If every U and W vertex has degree at most two and every R vertex degree at most three, all query graphs have maximum degree three.

Start again from a loopless connected plane multigraph G with \(n\ge2\) vertices and \(m\ge1\) edges. For each original vertex v of degree \(d(v)\ge2\), create a cycle of \(2d(v)\) vertices within its small vertex disk, alternating \(d(v)\) distinct ports \(p_{v,e}\) and \(d(v)\) private separators. These ports are arranged in the same cyclic order as incident edges of the fixed embedding of G. All consecutive pairs are joined once around the cycle. For \(d(v)=2\) this is an ordinary four-cycle. For \(d(v)=1\), use one port joined to one private separator by an edge, instead of a length-two cycle. There are no isolated vertices since G is connected and has at least two vertices. Call these graphs the private vertex cores. Each core is connected if all its ports and separators are present.

For each original edge \(e=uv\), create a new vertex \(q_e\) in its original edge corridor. Join the port \(p_{u,e}\) to \(q_e\) by a length-two path through a new vertex \(h_{u,e}\), and similarly join \(p_{v,e}\) to \(q_e\) through another new vertex \(h_{v,e}\). This is a four-edge path from one port to the other via \(q_e\). All named vertices are private to their indicated incidence, edge or core. The resulting graph H has three classes:
\[
 R=\{p_{v,e}\}\quad\text{(ports)},\qquad
 U=\{\text{all separators}\}\cup\{q_e\},\qquad
 W=\{h_{v,e}\}.
 \tag{16b}
\]
The maximum degree of a port in R is three (two core neighbors and one half-edge-path neighbor, or just one core neighbor for a degree-one original vertex). Every separator, every \(q_e\), and every \(h_{v,e}\) has degree at most two. Thus interpolation (16a) is available using only subcubic query graphs. The graph H itself is connected, simple and planar by embedding each new core in a vertex disk with original edge corridors outside it and each four-edge path in its own corridor. A bipartition places all ports and \(q_e\)'s in one side, and all separators and \(h_{v,e}\)'s in the other side. Parallel original edges have distinct ports and distinct corridors, midpoint vertices and half-edge vertices; they do not produce parallel edges in H. There are \(2m\) ports, \(2m\) separators, m vertices \(q_e\), and \(2m\) vertices \(h_{v,e}\), so H has \(7m\) vertices.

Recover (16a) from the oracle at z, and consider its coefficient
\[
                       D(Y)=[X^{|U|}]P_{H,z}(X,Y).
 \tag{16c}
\]
Every connected selection counted in this coefficient contains all of U. In particular every \(q_e\) is selected and every separator is selected. The port selection is still arbitrary with weight \(z^{|S\cap R|}\).

**Cancellation of absent ports.** Evaluate (16c) at \(Y=-1\). Fix any port selection \(R'\subsetneq R\), and choose one omitted port \(p_{v,e}\) canonically, for instance the first in a fixed port ordering. The corresponding half-edge vertex \(h_{v,e}\) is adjacent only to that absent port and to \(q_e\), which is mandatory. If all the other selections are fixed, toggling the presence of \(h_{v,e}\) is exactly toggling a potential leaf at the selected vertex \(q_e\). The induced subgraph on all other selected vertices is nonempty (it contains U); adding or removing this leaf neither connects two different components nor disconnects the remaining graph. Therefore it is connected in one of the two choices if and only if it is connected in the other. The canonical omitted port does not change under the toggle. The signs differ by a factor \(-1\) from the single Y-weight, whereas the X-degree and port weight are unchanged. The two resulting terms cancel. This is a sign-reversing involution of all contributing selections with \(R'\ne R\), valid even if a core with absent ports is internally disconnected or some midpoint \(q_e\) has other neighbors absent. No assertion that absent-port cores stay connected is needed.

Only the selections with every port present survive in \(D(-1)\). For such a selection all private vertex cores are connected and have the common port factor \(z^{2m}\). Every mandatory \(q_e\) must select at least one of its two incident half-edge vertices in W to avoid being isolated; outside \(q_e\) there are many other mandatory vertices since \(m\ge1\) and n≥2. For each edge e:
- selecting both half-edge vertices joins its two original vertex cores through \(q_e\), with Y-weight \(Y^2=1\);
- selecting exactly one half-edge vertex makes \(q_e\) and the selected half-edge vertex a pendant path from one original core, not a link between cores. There are exactly two choices, each with Y-weight \(-1\), for combined signed weight \(-2\);
- neither selected makes the entire selection disconnected because \(q_e\) is isolated, so this case does not contribute.

Let A be the set of original edges in the first category. Contracting private vertex cores and the fully selected half-edge paths shows that the selection is connected exactly when \((V(G),A)\) is connected. The partial edges contribute only pendant paths, hence neither change this criterion nor impose any constraints on the choices at other edges. It follows exactly that
\[
 \begin{aligned}
 D(-1)&=z^{2m}\sum_{\substack{A\subseteq E(G)\\(V(G),A)\ {\rm connected}}}
                            (-2)^{m-|A|}\\
      &=z^{2m}(-2)^{m-n+1} T_G(1,1/2).
 \end{aligned}
 \tag{16d}
\]
For the last equality, the connected-graph Tutte subset formula at \(x=1,y=1/2\) gives \(T_G(1,1/2)=\sum_{A\ {\rm connected}}(-1/2)^{|A|-n+1}\). Indeed multiplying this by \((-2)^{m-n+1}\) produces the first line after division by \(z^{2m}\). Every factor is nonzero, since z is fixed nonzero. The value \(T_G(1,1/2)\) is \(\#\mathrm P\)-hard on planar graphs by the exact same primary classification [V05]: \((1-1)(1/2-1)=0\) and \((1,1/2)\) is not one of the four named exceptional points, so it is outside the tractable points. Loops and disconnected components, if initially allowed, contribute known factors \(y=1/2\) and multiplicative component products, so one may again use connected loopless planar instances. The excluded one-vertex input can be computed directly.

The construction and exact bivariate interpolation (16a) are polynomial-time, and the queries are now all connected, simple, planar bipartite graphs of **maximum degree three**, including attachments at U and W only. Equation (16d) proves the claimed sharper hardness of Theorem 1. It also applies to all special algebraic points without any restriction on the sign of z: the signed cancellation is performed at an *interpolated* activity \(Y=-1\), not at the fixed oracle activity z, and the residual factor \(z^{2m}\) is never zero.

### 4.2. Optimality of the degree threshold

For a connected nonempty simple graph of maximum degree at most two the graph is a path or a cycle (with an isolated single vertex included as a path). On a path with N vertices, a connected induced subset of size k is a consecutive interval, and there are \(N-k+1\) of them. On a cycle with \(N\ge3\) vertices, a proper nonempty connected induced subset is a consecutive arc, with N choices for each size \(1\le k<N\); the full graph contributes once. Hence
\[
  C(P_N;z)=\sum_{k=1}^{N}(N-k+1)z^k,\qquad
  C(C_N;z)=N\sum_{k=1}^{N-1}z^k+z^N .
 \tag{16e}
\]
For disconnected graphs, a connected induced subset lies in a unique component, so the connected-set polynomial is the sum of its component polynomials. These expressions are polynomial-time evaluable at all fixed algebraic z. The reliability result follows from (17) for \(p\ne1\), and the endpoint rule for \(p=1\). This establishes the exact maximum-degree threshold: all nontrivial algebraic points are \(\#\mathrm P\)-hard already on connected simple planar bipartite graphs of maximum degree three, while degree at most two is tractable with no planarity or bipartiteness assumption needed. The argument makes no promise that all vertices have degree exactly three; the subcubic class is the stated sharp threshold.


## 5. Reliability and exact function classes

For \(p\ne1\) put \(z=p/(1-p)\). From (1)–(2) one gets the exact relationship
\[
                    {\rm nRel}(G;p)=(1-p)^N C(G;z).
 \tag{17}
\]
For fixed algebraic \(p\notin\{0,1\}\), z is nonzero algebraic, and the known scalar factor is nonzero and exactly removable in polynomial bit complexity, as above. Thus Theorem 1 immediately implies Theorem 2 on the same restricted graph class. At \(p=2\), the argument is \(z=-2\), so (17) gives \({\rm nRel}(G;2)=(-1)^N C(G;-2)\). At \(z=-1\) the connected-set evaluation itself is covered by the decorated spine (for example the even cycle length 12 gives \(\lambda=4\)); this z has no finite p counterpart in (17). At \(p=0\) every nonempty selection in (2) has zero weight; at \(p=1\) only the full selection survives, so the endpoint values stated in Theorem 2 are immediate. Empty graphs, if allowed, have both polynomials zero by convention.

For arbitrary fixed algebraic z, let \(c_k(G)\) count the k-subsets inducing a connected graph. Each such number is in \(\#\mathrm P\) by nondeterministically selecting the bit vector of a subset, checking its cardinality, and using a graph search to test connectedness and nonemptiness. Polynomially many \(\#\mathrm P\) queries therefore determine the entire coefficient list; evaluation by exact field arithmetic has polynomial bit complexity. This proves the \(\mathrm{FP}^{\#\mathrm P}\) membership in both theorems.

For positive rational z=a/b, the normalized value is
\[
 b^N C(G;a/b)=\sum_{k=1}^N c_k(G)a^k b^{N-k}.
 \tag{18}
\]
A nondeterministic polynomial-time verifier can select the vertex subset, check its connectedness, and then choose an independent multiplicity among a possibilities per selected vertex and among b possibilities per unselected vertex. These are fixed positive integers and can be encoded by fixed binary-choice blocks with rejected surplus codes. Thus (18) is in \(\#\mathrm P\). If a is negative, use \(|a|\) instead and separate even and odd k to realize (18) as a difference of two \(\#\mathrm P\) functions. For rational p=a/b, the analogous expression has factors \(a^k(b-a)^{N-k}\); when \(0<a<b\) both are positive, otherwise separating the sign gives GapP membership. In every nontrivial case normalization is reversible in polynomial time, so the established \(\#\mathrm P\)-hardness yields the stated completeness claims. Indeed any GapP function, as a difference of two \(\#\mathrm P\) functions, is also Turing reducible to a \(\#\mathrm P\)-hard function. There is no claim that a necessarily signed normalization belongs to \(\#\mathrm P\) without qualification.

## 6. Exact finite diagnostic, scope and prior-art gate

The standalone Node.js diagnostic `MolConnectedSetPolynomialDiagnostic.js` compares the cycle root-normalized coefficients and decorated-spine activity polynomials against exhaustive induced connected-set enumeration, checks (12) with integer evaluation points of both signs including the cancelling point -1, and verifies (14)–(15) for every edge subset of numerous small connected base graphs, including a parallel-edge example. In the cubic construction it enumerates all 82,960 port and half-edge choices on ten small base graphs with all mandatory vertices fixed, including parallel edges, and checks that every lower port-degree coefficient vanishes at Y=-1 and that the surviving coefficient agrees with the signed spanning edge-subset sum. Exact receipt: `PASS cycles 6 decorated spine polynomials 7 two-class evaluations 1010 port selections 407 cubic graphs 10 signed selections 82960`. These finite tests check the combinatorial bookkeeping and signed identities; the theorem for every algebraic point follows from §§2–5, not the tests.

The source's open evaluations are fully resolved over the algebraic numbers. The earlier clique product already handled \(1+z\) outside roots of unity and \(z\ne-1\), even at many complex points; it is important not to reattribute that prior hardness to this result. At \(z=1\), the original counting theorem [SSS91] is primary prior. Here we prove a uniform planar bipartite maximum-degree-three restriction even for the entire previously exceptional set. The reduction formally gives an interpolation identity over any nonzero complex z; we claim the exact computational dichotomy only at algebraic points, where number-field arithmetic has a conventional polynomial-bit meaning.

Broad fresh own GitHub searches for connected-set polynomial, node reliability, Lucas Mol, connected induced subgraphs, and residual node connectedness found no matching fixed-evaluation dichotomy. They returned connected-set extremal results (including Kelvin's marked connected-set equality), which concern graph-specific inequalities, and fault reliability models involving dependent shocks or random networks, not the present independent-node polynomial complexity. Raw WRS (14,045 entries) and AIRR (5,183 entries) searched on the polynomial names, author and residual node connectedness. The sole relevant title WRS-P010473 concerns real roots of node reliability and the cost of real-rootedness, tied to Brown–Mol [BM16], not exact evaluation complexity. Current narrowly targeted primary/author search found Mol's explicit 2016 open questions, the earlier counting hardness, and later analytic/algorithmic reliability work, but no matching complete algebraic-point dichotomy. These are scoped prior searches, not exhaustive priority assertions.

## References

[M16] Lucas Mol, *On Connectedness and Graph Polynomials*, PhD thesis, Dalhousie University, April 2016. Actual indexed full-text PDF pages 96, 101–102, 176 (printed pp.86,91–92,166): https://dalspaceb.library.dal.ca/server/api/core/bitstreams/42938e10-2ef1-4c00-a222-139c7449c91b/content . Definition 4.0.1, Theorem 4.1.2, and §6.4. Institutional defense notice https://cdn.dal.ca/content/dam/dalhousie/pdf/fgs/thesesanddefences/notices/20160404-lucasmol.pdf ; author publication list https://faculty.tru.ca/lmol/Research.html .

[SSS91] Klaus Sutner, Appa Satyanarayana, and Charles L. Suffel, *The Complexity of the Residual Node Connectedness Reliability Problem*, SIAM Journal on Computing 20(1), 149–155 (1991), DOI 10.1137/0220009, actual publisher abstract https://epubs.siam.org/doi/10.1137/0220009 . Primary connected induced subgraph counting and residual-node reliability hardness, expressly including split, planar and bipartite graphs.

[V05] Dirk Vertigan, *The Computational Complexity of Tutte Invariants for Planar Graphs*, SIAM Journal on Computing 35(3), 690–712 (2005 issue; online 2006), DOI 10.1137/S0097539704446797, actual publisher classification https://epubs.siam.org/doi/10.1137/S0097539704446797 . The point (1,2) is outside the explicitly listed polynomial-time planar exceptions.

[BM16] Jason I. Brown and Lucas Mol, *On the roots of the node reliability polynomial*, Networks 68(3), 238–246 (2016), DOI 10.1002/net.21697, https://onlinelibrary.wiley.com/doi/10.1002/net.21697 . Analytic roots, distinct from fixed evaluation complexity. The earlier clique-composition approach also appears in this research program.

Independent cold audit requested before public integration.
