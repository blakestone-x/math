# Counting matching cuts and friendly partitions is #P-complete on planar bipartite subcubic graphs of arbitrarily large prescribed girth

January 2, 2027. A planarity strengthening of three earlier January 2 matching-cut counting theorems, explicitly credited below.

## 1. The exact result

A matching cut of a connected simple graph is an edge cut whose edges are pairwise vertex-disjoint, with two nonempty sides. The equivalent two-coloring assigns one of two colors to each vertex, uses both colors, and has at most one differently colored neighbor at every vertex. We count unordered cuts (interchanging the two sides does not give a new cut). A friendly partition, also called an internal or satisfactory partition, requires every vertex to have at least half its neighbors on its own side.

**Theorem.** For each fixed integer \(g\ge3\), counting matching cuts is #P-complete under polynomial-time Turing reductions already for connected simple planar bipartite graphs all of whose degrees are two or three and whose girth is at least \(g\). The same holds for counting friendly partitions on precisely this input class. It also holds if the two sides are ordered instead of unordered. For comparison, both ordinary existence problems on this class are polynomial-time solvable.

No claim about the unresolved ordinary planar friendly-partition decision problem is made. The precise new strengthening is **planarity simultaneously with bipartiteness, maximum degree three, minimum degree two and arbitrary prescribed fixed girth**. Earlier January 2 companion papers [O1–O3] already establish exact and all-fixed-modulus matching-cut counting hardness on non-necessarily-planar bipartite subcubic graphs, including arbitrary prescribed girth. Their separate stable-vertex-cutset theorem already has a planar high-girth statement, but concerns a different counting function. Thus neither first subcubic matching-cut counting hardness nor first high-girth matching-cut hardness is claimed. No modular planar hardness is established here. The use of Turing reductions is essential to the proof below; it does not purport to be parsimonious.

Chvátal's classical matching-cut theorem establishes polynomial decision at maximum degree three and NP-hardness at degree four; Bonsma established planar degree-four NP-hardness. The satisfactory partition general decision hardness and maximum-degree-four polynomial algorithm are also classical; these are cited as antecedents, not reproved. At degree two or three, the friendly condition is exactly the matching-cut condition, since \(\lfloor d/2\rfloor=1\). This equality would not hold at degree one, so our minimum-degree-two assertion matters.

For a connected nonempty graph \(G\), let \(Z(G)\) count *all* valid two-colorings, including the two monochromatic ones. If \(N(G)\) counts its matching cuts, then
\[
 Z(G)=2N(G)+2.
 \tag{1}
\]
The same relation applies to unordered friendly partitions in the stated degree range. Indeed the edge cut determines the color differences along every edge, and connectivity determines the two possible global phases. An unordered cut can be certified by a valid coloring with the first vertex fixed to color zero and at least one vertex color one. This gives #P membership without double counting. With ordered sides the count is \(Z(G)-2\). It remains to prove #P-hardness for the integer \(Z\), with connected graph queries.

## 2. A positive four-spin planar counting problem

Define the symmetric Boolean signature
\[
 f(a,b,c,d)=\begin{cases}1,&a=b=c=d,\\2,&\text{otherwise}.\end{cases}
 \tag{2}
\]
The planar counting CSP with just \(f\) is #P-hard. Here variables can occur repeatedly, the plane bipartite incidence graph specifies every occurrence as a separate edge, and the partition function is the sum over independent Boolean assignments to variables of the product of the values of all constraint occurrences.

For precision we use the planar symmetric Boolean #CSP dichotomy of Guo and Williams, *The complexity of planar Boolean #CSP with complex weights*, JCSS 107 (2020), 1–27, DOI 10.1016/j.jcss.2019.07.005; the actual preprint arXiv:1212.2284v2, https://arxiv.org/pdf/1212.2284, Theorem 9.3 p.32 and §2.5 give the exact dichotomy and symmetric matchgate characterization. The result is also restated as Theorem 2.32 of Cai and Fu, arXiv:1603.07046v1, p.17, https://arxiv.org/pdf/1603.07046 (their reference [22], Theorem 19). Its antecedent for real symmetric signatures is Cai–Lu–Xia. The dichotomy says that a finite set of symmetric algebraic Boolean signatures is planar #CSP tractable only in the three listed classes: affine \(\mathcal A\), product type \(\mathcal P\), or Hadamard transforms of matchgate signatures \(\widehat{\mathcal M}\); outside them it is #P-hard in the polynomial Turing sense. The incidence-graph definition, with occurrence order and equality of all occurrences of a variable, is given explicitly in [CF, §2.3].

Here \(f\) has full support and unequal absolute nonzero values, excluding affine. Full support also makes every binary equality or disequality factor in a product-type decomposition impossible, so the only possible product type would be a product of unary functions (times a constant). But fixing the last two inputs to zero gives the matrix
\[
 \begin{pmatrix}1&2\\2&2\end{pmatrix}
\]
of determinant \(-2\), excluding that decomposition.

Finally use the unnormalized Hadamard matrix \(H=\begin{pmatrix}1&1\\1&-1\end{pmatrix}\). The transformed four-ary vector \(h=H^{\otimes4}f\) has
\[
 h_{0000}=30,\qquad h_x=-2\quad(0<|x|\text{ even}),\qquad h_x=0\quad(|x|\text{ odd}).
\]
Indeed \(f=2-\mathbf1_{\{0000,1111\}}\), and the constant transforms to 32 at the all-zero index and zero elsewhere. The arity-four matchgate identity, in the cyclic order of the four ports, is
\[
 h_{0000}h_{1111}
 = h_{1100}h_{0011}-h_{1010}h_{0101}+h_{1001}h_{0110}.
 \tag{3}
\]
Its left side is \(-60\) and right side \(4\). A common scalar normalization of \(H\) cannot affect this identity. Thus \(h\) is not a matchgate signature; equivalently \(f\notin\widehat{\mathcal M}\), since \(H^{-1}\) is a scalar multiple of \(H\). This proves the asserted #P-hardness. The identity (3) is the four-index matchgate identity, a necessary relation for every planar matchgate signature with the ports in the given cyclic order. Alternatively the actual [GW, §2.5, p.7] lists every symmetric even matchgate signature as a geometric progression on its even-index entries; this would require $h_0 h_4=h_2^2$, the same failed comparison. The exact Hadamard basis and incidence formulation are also given in [CF, §§2.2–2.3].

## 3. Two robust cofacial ports and the factor realization

Use \(K_{2,3}\) as an equality block. This is the monochromatic complete-bipartite forcing of Chen–Hsieh–Le–Le–Peng [CHLLP, §2], used in [O1] with three ports. Our planarity refinement permits only its two cofacial ports and obtains arbitrary variable fanout separately by §5. Its two degree-three hubs have no new incident edges. Each of the three degree-two vertices may have at most one external incident edge. In every matching-cut coloring the hubs have the same color: if they differed, each of the three common neighbors would produce a crossing at exactly one hub, so there would be three hub incidences of crossings, impossible when each hub permits at most one. With equal hubs, every common neighbor must have their color because otherwise it already has two differently colored neighbors. Thus the entire block is monochromatic, and conversely either monochromatic color is valid on the block for arbitrary values at all its external neighbors. There is exactly one internal assignment for either block color, and its external ports are free to have one crossing each.

Draw this block as three paths of length two between its hubs. Two of the three degree-two vertices are on the external face, and they can serve as two distinct cofacial ports. The remaining one is left unattached. We never use three external ports. Both accessible ports belong to the same side of the graph-theoretic bipartition. Consequently an equality block can be inserted in a narrow edge corridor of a planar incidence graph, with one accessible port at each end. Each occurrence of a block is an entirely new copy.

For one factor occurrence, use a path \(x-z-y\); attach \(x\) by one edge each to the outgoing ports of two equality blocks and \(y\) by one edge each to two more. There are thus four distinct port neighbors \(a,b,c,d\), with \(a,b\) at \(x\), \(c,d\) at \(y\), and cyclic order \(a,b,c,d\). Here the letters also denote their respective colors. The block colorings are independent of the value at the factor neighbor, as just proved. Each of \(x,y\) has degree three; \(z\) has degree two. For a unanimous pair \(a=b\), the color of \(x\) is forced to \(a\). For a split pair \(a\ne b\), precisely one of those external neighbors differs from \(x\) whatever its color, so its color must equal that of \(z\). The same rule applies to \(y\) with \(c,d\). The middle vertex \(z\) must equal at least one of \(x,y\). Thus:
- if both pairs are unanimous and equal to each other, all three internal colors are forced and there is one assignment;
- if both are unanimous but opposite, \(x,y\) are forced opposite and \(z\) has two choices;
- if exactly one pair splits, its center equals \(z\), the other center is forced, and \(z\) has two choices;
- if both pairs split, \(x=y=z\) and either color works.

This is exactly \(f\) from (2). These are all sixteen cases by the pair classifications. The tree gadget is planar in a disk with the ports in cyclic order, all four ports lie on the same bipartition side (opposite both \(x,y\)), and every completion count includes every matching-cut condition at the three internal vertices.

## 4. Path transfer and exact even-length extrapolation

The same independent-crossing path parity mechanism and Fibonacci recurrences are used in [O1–O3] and in He Zixuan WRS-P014032 (optimal cut recognition), explicitly credited. We use its signed transfer matrix for a purely integer extrapolation including a zero-length equality wire; this new tool is what permits planar fanout without three cofacial K2,3 ports. A path of \(L\ge1\) edges has crossing bits \(b_1,\ldots,b_L\in\{0,1\}\), where a bit is one precisely if its endpoints have different colors. Its internal vertices satisfy the matching-cut condition exactly if \(b_i b_{i+1}=0\) for all \(i\). For fixed endpoint colors \(s,t\), a sequence of allowed bits gives exactly one internal coloring if its bit sum has parity \(s+t\), and none otherwise.

For \(z\in\{1,-1\}\), let
\[
 B_z=\begin{pmatrix}1&z\\1&0\end{pmatrix}.
 \tag{4}
\]
The row is the previous bit, column the new bit; the matrix entry is the new bit's weight \(z^b\) unless consecutive ones are forbidden. For a path whose first crossing bit is fixed to \(p\), but whose last crossing bit is unrestricted, the signed sum of allowed bit words is
\[
 F_{L,p}(z)=z^p\big(B_z^{\,L-1}\mathbf1\big)_p,
 \quad
 \mathbf1=(1,1)^T.
\]
Consequently the number of completions for endpoint colors \(s,t\) and initial bit \(p\) is the integer
\[
 M_L(s,t,p)=\frac12\sum_{z=\pm1}z^{s+t}z^p
       \big(B_z^{\,L-1}\mathbf1\big)_p.
 \tag{5}
\]
No restriction on the last bit is needed if that endpoint is a robust equality block port, since that port already satisfies the matching constraint for either bit. The first endpoint will be a free-degree-two-or-three variable center, which is subject to the sum-of-incident-bits constraint.

The algebraic formula (5) extends to \(L=0\) because each \(B_z\) is invertible. Since \(B_z(1,0)^T=\mathbf1\), it gives exactly
\[
 M_0(s,t,p)=\mathbf1_{\{s=t,\ p=0\}}.
 \tag{6}
\]
This is an abstract equality wire between endpoint colors, contributing zero crossing incidence to the first endpoint's local constraint. It is not an ordinary zero-edge path in the final graph.

Here is how to recover a sum-of-products involving (6) from polynomially many evaluations using only genuine positive even path lengths. All occurrences of (5) will be replaced simultaneously by paths of length \(2j\), for positive integers \(j\). Let
\[
 \phi=(1+\sqrt5)/2,\qquad \zeta=(1+\sqrt{-3})/2.
\]
The eigenvalues of \(B_1\) are \(\phi,-\phi^{-1}\); those of \(B_{-1}\) are \(\zeta,\zeta^{-1}\). All four are nonzero and the two eigenvalues of each matrix are distinct. Hence each \(M_{2j}\) is a linear combination, with coefficients independent of \(j\), of the four scalar exponentials
\[
 (\phi^{2})^j,\quad (\phi^{-2})^j,\quad(\zeta^2)^j,\quad(\zeta^{-2})^j .
 \tag{7}
\]
This holds algebraically for every integer \(j\), including zero, by spectral decomposition of \(B_z^{2j-1}\).

If there are \(m\) wire occurrences, any finite sum of products of these same length-\(2j\) signatures and other constant local factors is therefore
\[
 P(j)=\sum_{\beta\in\mathcal B_m}c_\beta\beta^j,
 \tag{8}
\]
where \(\mathcal B_m\) is the set of distinct products of exactly \(m\) members of the four-element list in (7). The number of candidates is at most \(\binom{m+3}3\); in fact, because \(\zeta^2\) has order three, the distinct set is a subset of \(\{\phi^{2d}\zeta^{2e}:-m\le d\le m,\ 0\le e<3\}\). Either description is polynomial. The case \(m=0\) is the single base 1.

For a particularly simple exact integer interpolation, there is no need to solve Vandermonde systems. Define the Lucas integers \(\ell_0=2,\ell_1=1,\ell_{k+2}=\ell_{k+1}+\ell_k\) and the monic integer polynomial
\[
 R_m(X)=(X^3-1)\prod_{d=1}^m
       (X^6-\ell_{6d}X^3+1).
 \tag{8a}
\]
Its degree is \(D=6m+3\), and its constant term is \(-1\). Its roots include every number \(\phi^{2d}\zeta^{2e}\) for \(-m\le d\le m\) and \(0\le e<3\): the factor for \(d=0\) is \(X^3-1\); for \(d>0\), the roots of \(X^6-\ell_{6d}X^3+1\) are exactly the cube roots of \(\phi^{6d}\) and \(\phi^{-6d}\), since the Lucas closed form gives \(\ell_{6d}=\phi^{6d}+\phi^{-6d}\). Every base \(\beta\) in (8) is therefore a root. Writing \(R_m(X)=\sum_{i=0}^D r_iX^i\), we get the linear recurrence
\[
                 \sum_{i=0}^D r_i P(j+i)=0
 \tag{8b}
\]
for all integer \(j\), termwise in (8). Since \(r_0=-1\), from the \(D\) successive values \(P(j_0),\ldots,P(j_0+D-1)\) with \(j_0\ge1\) recover the preceding value by the exact integer expression \(P(j_0-1)=\sum_{i=1}^D r_i P(j_0-1+i)\), and repeat until \(P(0)\). Repeated multiplicative bases are harmless; no separation assumption about them or division by algebraic numbers is needed. The coefficients of \(R_m\) have polynomial bit length, since \(\ell_{6d}=O(\phi^{6d})\) and the product of the coefficient sums over all factors has logarithm \(O(m^2)\). The recurrence needs polynomially many integer operations; during a polynomial number of backward steps its intermediate bit length remains polynomial (each step increases the maximum previous bit length by at most \(O(m^2+\log D)\)). All path lengths are polynomial in the original size, and queried coloring counts have at most as many bits as their graph vertex counts plus one. Thus the recovery is polynomial time with purely integer arithmetic. Equivalently an ordinary Vandermonde recovery would work on the distinct nonzero bases. Using only even lengths and extrapolating to the even target zero avoids sign aliasing; replacing odd and even samples indiscriminately would not justify this argument.

## 5. Planar variable fanout with degree bound three

Now consider an instance of the planar #CSP in §2, with a plane incidence graph. If only planar incidence is promised, a plane embedding can be found in polynomial time. Since \(f\) is symmetric, we can respect the cyclic order of the incidence edges in that embedding even if it differs from the originally listed order. Each individual occurrence is given its own port and block, so repeated variables within a single constraint and parallel incidence edges do not cause graph multiple edges in the construction.

At every occurrence place the equality block of §3 along its own incidence corridor, with one port connected directly to the appropriate factor center in the factor disk as in §3. For a variable \(v\) of incidence degree \(d\), make the following local replacement in its variable disk.
- For \(d=0\), remove the isolated variable from the instance and account for its factor 2 in the partition function.
- For \(d=1\), use just its incidence equality block with the other accessible port unattached. Its spin is free and gives precisely one Boolean variable assignment each.
- For \(d=2\), introduce a single variable center of degree two and connect it to the two corresponding incidence block ports by the virtual wires (5).
- For \(d\ge3\), take a tree with \(d\) leaves and all nonleaf vertices of degree three, placing the leaves around the boundary in the cyclic order of the given incidences. Such a planar tree can be constructed by a caterpillar, successively separating the first two leaves from the rest, with a three-leaf star at the end. Use the internal vertices of the tree as free variable centers. Replace each edge between two internal vertices by a new two-port equality block and two virtual wires (5), one from each of those centers to a distinct block port. Replace a tree edge leading to a leaf simply by a virtual wire (5) from its internal endpoint to the corresponding incidence block port (the leaf itself is not a graph vertex).

For all wires choose the common actual length \(2j\), \(j\ge1\). The variable centers have degree two or three, with one incident path for every intended incidence at that center. Their local matching-cut condition is just that at most one of the first path crossing bits is one. Every equality block is robust as shown in §3, so all last path bits are unconstrained at their block endpoints. The factor occurrences have exactly the local completions (2). No additional edge or vertex is shared between path interiors, blocks, centers, or factor gadgets beyond the listed attachments.

Every actual query graph \(G_j\) is simple: each incidence and tree-edge block has its own vertices, all paths have fresh interior vertices, and only the explicitly distinct block ports or centers are shared. It is planar, by using the variable disks and factor disks of the plane incidence graph, drawing the variable tree inside each disk, and installing the two-cofacial-port blocks and paths along their separate thin corridors. The factor tree \(x-z-y\) has its four leaf edges emerging in the required order; no crossing arises inside its disk. For repeated incidences use their respective parallel embedded corridors, which have disjoint interiors.

All equality-block degree-two vertices (including unused ones) can be put on the same side \(A\) of a bipartition; the hubs lie in the other side. All variable centers are assigned side \(A\). Every wire has even length, so its interior is consistently alternated. The centers \(x,y\) of each factor lie outside \(A\), and \(z\) lies in \(A\), which is consistent with all four direct port edges. Thus the graph is bipartite. Every vertex has degree two or three: factor centers three, middle two, variable centers two or three, hubs three, block neighbors two internally plus at most one external, and path interior vertices two. If the incidence component is connected and contains at least one constraint, the graph \(G_j\) is connected since each replacement disk and corridor is connected, including the degree-one variable case. Isolated variables are handled separately and different nontrivial incidence components can be counted separately and multiplied.

For fixed colors of all variable centers and equality blocks, sum over their incident first wire bits satisfying the local sum-at-most-one constraint at each variable center. Each wire independently contributes its value (5). Multiply by the factors (2) of all factor occurrences and then sum over all those colors and first bits. This is exactly \(Z(G_j)\), since all internal colorings of different wire paths, factor gadgets, and monochromatic blocks have the enumerated independent choices. It is a sum-of-products of the form (8).

At \(j=0\) the extrapolated wires impose equality of their two endpoint colors and first bit zero by (6). Each variable-center condition is automatically satisfied. For every \(d\ge2\), the connected variable-tree structure forces all its internal centers, tree-edge blocks and incidence blocks to have one common spin. Each possible spin has exactly one assignment to these abstract variables. For \(d=1\) the free incidence block already supplies the spin, also uniquely. Thus after extrapolation the sum is precisely the planar #CSP partition function (with the independent factors 2 of isolated variables). The factors still contribute exactly (2); no multiplicity is introduced by the tree expansion.

Given the matching-cut oracle, (1) returns \(Z(G_j)\) for connected components. Use (8) with \(j_0=1\) and the polynomially many genuine even lengths to recover the planar #CSP value. This proves hardness on connected planar bipartite graphs of degrees two or three. It remains to eliminate the small cycles of the equality blocks without changing the recovered values (compare the already proved high-girth transfer [O3], §2).

## 6. Preserving planarity through arbitrarily large fixed girth, using a second interpolation

The high-girth matching-cut edge-replacement mechanism is already established in [O3], via a Fibonacci period modulo the numerical modulus and CRT. We give here a simpler independent integer-recurrence proof which applies directly to the planar queries, rather than claim a new nonplanar edge-subdivision principle.

Let \(G\) be any connected simple graph of degrees two or three. Replace every edge by a new path of a common **odd** length \(L=1+2j\), \(j\ge0\), and call the result \(G^{(L)}\). The old vertices still have the same degrees, new vertices degree two, and connectedness and simplicity are preserved. If \(G\) was bipartite, odd subdivision preserves its bipartition (with the old colors on their original graph-theoretic sides); if it was planar, it preserves planarity. Every simple cycle in \(G^{(L)}\) is the subdivision of a simple cycle of \(G\), since whenever an internal degree-two vertex lies on a cycle the whole original edge path must occur. Thus its length is at least \(3L\) for simple \(G\), and at least \(4L\) if \(G\) is bipartite. Choosing \(j\) large enough for the fixed prescribed girth \(g\) suffices.

Fix endpoint colors \(s,t\) and both endpoint crossing bits \(p,q\) of one such edge path. For \(L\ge1\) the parity-filtered number of internal completions is
\[
 W_L(s,t,p,q)=\frac12\sum_{z=\pm1}z^{s+t}z^p
                  (B_z^{\,L-1})_{p,q}.
 \tag{9}
\]
This follows by the same bit-word calculation as (5), keeping the last bit fixed. At \(L=1\), the matrix is the identity, so
\[
 W_1(s,t,p,q)=\mathbf1_{\{p=q,\ p=s+t\bmod2\}}.
\]
It is exactly the ordinary single-edge constraint, with no internal vertex. At \(L=1+2j\), the matrix is \((B_z^2)^j\); thus each (9) is a linear combination of the same four exponentials (7), including \(j=0\).

At each old vertex enforce that the sum of its incident crossing bits is at most one. Summing over old vertex colors and both endpoint bits of each edge, with the product of (9) and these local constraints, gives \(Z(G^{(1+2j)})\). This is again (8), now with \(m=|E(G)|\), and at \(j=0\) gives precisely \(Z(G)\). Query \(D\) successive integers starting at \(j_0\) sufficiently large for the prescribed girth. The integer recurrence recovery returns \(Z(G)\) exactly in polynomial time with only large-girth graphs. This second interpolation may be nested into the polynomial-time Turing computation of §5; two polynomial reductions compose. It replaces even the fixed equality-block cycles, while preserving the simultaneous graph-class conditions of the query graphs. At the end all oracle graphs are connected, simple, planar, bipartite, of degrees two or three, and have girth at least \(g\). Equations (1) and the equality of matching-cut and friendly-partition conditions on this degree range prove the full theorem.

## 7. Scope and sources

The graph reductions are exact and unweighted. The spectral explanation uses fixed algebraic nodes, but the actual interpolation is a purely integer recurrence outside the counting oracle. The argument does not rely on any approximate numerical tests, and the interpolation count is polynomial in the input length for any fixed girth. The ordinary existence problem stays polynomial (Chvátal's maximum-degree-three theorem), so the result establishes an exact decision-versus-counting separation on a particularly sparse planar class. It does not settle ordinary planar friendly partition; it does not assert hardness on cubic regular graphs, three-connected graphs, or arbitrary connectedness constraints on both sides of a cut.

[Ch] Vašek Chvátal, *Recognizing decomposable graphs*, Journal of Graph Theory 8 (1984), 51–53. The maximum-degree-three existence algorithm and maximum-degree-four NP-hardness antecedents. [Bo] Paul Bonsma, *The complexity of the matching-cut problem for planar graphs and other graph classes*, Journal of Graph Theory 62 (2009), 109–126; earlier WG 2003 version. Planar maximum-degree-four and planar girth-five decision antecedents. [BTV] Cristina Bazgan, Zsolt Tuza, Daniel Vanderpooten, *The satisfactory partition problem*, Discrete Applied Mathematics 154 (2006), 1236–1245; also their survey *Satisfactory graph partition, variants, and generalizations*, European Journal of Operational Research 206 (2010), 271–280. [BP] Kristóf Bérczi and Zoltán Paulovics, *Triangle-free Eulerian planar graphs are friendly*, EGRES Quick-Proof 2018-02, actual https://egres.elte.hu/qp/egresqp-18-02.pdf, p.2 stresses open planar ordinary friendly-partition complexity; this is a separate question and our result concerns only exact counting. 

[GW] Heng Guo and Tyson Williams, *The complexity of planar Boolean #CSP with complex weights*, Journal of Computer and System Sciences 107 (2020), 1–27, DOI https://doi.org/10.1016/j.jcss.2019.07.005. [CF] Jin-Yi Cai and Zhiguo Fu, *Holographic Algorithm with Matchgates Is Universal for Planar #CSP Over Boolean Domain*, SIAM J. Computing (2019), DOI 10.1137/17M1131672, actual arXiv:1603.07046v1 https://arxiv.org/pdf/1603.07046. In particular [CF] Theorem 2.32 p.17 explicitly quotes [GW] Theorem 19 for symmetric functions, and §§2.2–2.3 specify the Hadamard basis and plane incidence interpretation. The imported theorem is the planar counting dichotomy, not a claim that the present graph problem was in its original statement. The new reduction combines the credited robust K2,3 block, the planar majority-tree signature (2), and two same-parity exact extrapolations of the independent-crossing path transfer matrix. Only the simultaneous planarity strengthening and the specific proof mechanism are asserted as additions to the following antecedents.

[CHLLP] Chen, Hsieh, Le, Le and Peng, *Matching Cut in Graphs with Large Minimum Degree*, Algorithmica (2021), DOI https://doi.org/10.1007/s00453-020-00782-8, §2 monochromatic complete-bipartite forcing. He Zixuan, *When inclusion-minimal and inclusion-maximal matching cuts have optimal size*, WRS-P014032 v1 Dec30 2026, https://worldresearchstate.com/research/papers/WRS-P014032/v/1/ , pp.1–2, path compression via independent crossing index subsets with endpoint XOR parity.

[O1] B. Stone, *Exact counting of matching cuts and stable cutsets: sharp subcubic hardness despite polynomial decision*, January 2, 2027, Theorem 1 and §§2–3, immutable https://github.com/blakestone-x/math/blob/7abb396f9b48e4896f4e8a63d397f2aec87b23d4/Graph-Theory/ChvatalLeMoscaMuller-XiaZhangZhao-MatchingCutStableCutsetCounting-SharpSubcubicHardness-BipartitePlanarLineGraphs-20270102/proof.md . Its exact MC reduction uses arbitrary Tutte-point source graphs and a three-port K2,3 block; neither input planarity nor cofacial port placement is required. The planar SC theorem in the same work is for stable vertex cutsets, not MC edge cuts.

[O2] B. Stone, *Counting matching edge cuts modulo every fixed modulus: sharp modular hardness on bipartite subcubic graphs*, January 2, 2027, Theorem 1, immutable https://github.com/blakestone-x/math/blob/7abb396f9b48e4896f4e8a63d397f2aec87b23d4/Graph-Theory/Chvatal-MatchingCutModularCounting-AllFixedModuli-SharpSubcubicBipartiteHardness-FibonacciPeriodCenterPath-20270102/proof.md . This gives nonzero-residue hardness under many-one reductions on non-necessarily-planar bipartite subcubic graphs using general formula/independent-set source graphs, and explicitly does not assert planar MC hardness.

[O3] B. Stone, *Arbitrarily large girth in modular and exact matching-cut and stable-cutset counting*, January 2, 2027, Theorems 1–2 and §2, immutable https://github.com/blakestone-x/math/blob/7abb396f9b48e4896f4e8a63d397f2aec87b23d4/Graph-Theory/ChvatalLeMoscaMuller-MatchingStableCutsetCounting-ArbitrarilyLargeGirth-AllFixedModuli-FibonacciEdgeAmplification-20270102/proof.md . This transfers the prior MC theorem to arbitrary fixed girth via modular Fibonacci edge substitution and CRT; the planar high-girth theorem there is only for the distinct SC problem. Thus its high-girth MC transfer is prior, while the present planar CSP source and two-cofacial-port variable simulation yield simultaneous planarity for MC itself.

## 8. Verification receipt

Three independent mathematical cold reconstructions passed, including the full planar factor/tree construction, endpoint bit signatures, signed transfer extrapolation, Lucas recurrence, and nested high-girth reduction. The portable exact diagnostic `MatchingCut-FriendlyPartition-ExactCountingPathTransferDiagnostic-20270102.js` (2,894 bytes) passed 8 robust-block checks, all 16 factor cases, 96 endpoint parity/flag identities by direct enumeration through path length 12, and 27 integer-recurrence recovery checks on stars and cycles. The scoped current-primary and native prior searches (15:51 UTC January 2, 2027, AIRR 5,404 / WRS 14,045 cached complete index after fresh HTTP403) located the explicit antecedents above, plus distinct modern He WRS-P014016 (4-regular bipartite high-girth decision) and WRS-P014031 (subcubic maximum-cut approximation); both closest actual primary texts were examined and do not claim the present exact planar count. The own immutable tree review identified and is now explicitly credited by [O1–O3]. Neither those papers' actual MC theorem statements nor their general nonplanar source/three-port constructions preserve planarity. A fourth independent root reconstruction passed (HARD), including the exact own-source distinction and all interpolation and graph-class assertions.
