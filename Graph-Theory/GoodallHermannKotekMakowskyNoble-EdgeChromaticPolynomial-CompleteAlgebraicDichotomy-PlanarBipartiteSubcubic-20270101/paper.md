# The edge-chromatic polynomial: complete algebraic evaluation dichotomy on planar bipartite subcubic graphs

Blake Stone — January 1, 2027

## 1. Historical question and theorem

For a simple graph \(G\), the edge-chromatic polynomial is
\[
 \chi_{\rm edge}(G;x)=\chi(L(G);x),
\]
where \(L(G)\) is its line graph. At a positive integer \(k\), this is the number of proper edge colorings using the \(k\) labeled colors. Goodall, Hermann, Kotek, Makowsky and Noble [1, Problems 5.4 and 7.1(i)] expressly asked for its full complexity spectrum, in particular at nonnatural rational and complex points. They knew the discrete hardness from Cai, Guo and Williams [2] but could not adapt the ordinary chromatic shift trick to line graphs. The later Cai–Govorov [3] result proves discrete hardness even for planar regular simple graphs. We give a complete answer in the standard binary model for fixed algebraic points, with a stronger restriction to planar bipartite simple graphs of maximum degree three.

**Theorem 1.** Fix an algebraic number \(x\) (real or complex). Exact evaluation of \(\chi_{\rm edge}(G;x)\) in the fixed number field \(\mathbb Q(x)\) is polynomial-time computable at \(x=0,1,2\) and \(\#\mathsf P\)-hard at every other such number, under deterministic polynomial-time Turing reductions. In every hard case the oracle graphs may be restricted to planar bipartite simple graphs of maximum degree at most three. On graphs of maximum degree at most two, evaluation is polynomial-time computable for **all** fixed algebraic \(x\).

In particular, subcubic degree is sufficient for every hard point; no arbitrary-degree oracle for the line-graph problem is required. At positive integer hard points the problem belongs to \(\#\mathsf P\) and is complete under the stated reductions. At noninteger and negative points no \(\#\mathsf P\)-membership claim is made. The new proof gives the entire fixed algebraic spectrum rather than merely excluding finitely many nonnatural points, and an explicit reduction from the ordinary chromatic polynomial with all intermediate identities valid at formal color dimension \(x\). It does not replace [2,3]'s stronger **regular** graph restrictions in the positive integer cases, and is not claimed as the first discrete hardness proof.

The mechanism is a small exact algebraic gadget calculus. A two-port gadget supplies every interaction \(I+tJ\) by a polynomial-time interpolation even when \(1-x\) is a root of unity. An all-different ternary vertex, with an exact change of its three terminal interactions, becomes an all-equal tensor plus a constant. A triangle of three such vertices, with a variable internal interaction, produces a genuinely nonconstant one-parameter family of all-equal-plus-constant tensors. One more polynomial interpolation simulates the all-equal tensor itself. Thus arbitrary vertex-color constraints can be copied inside an edge-color model.

## 2. Formal color partition tensors

First use an integer color size \(k\) large enough for all the following counting identities. Each incidence of a vertex with an edge has a halfedge label in \(\{1,\ldots,k\}\). A local vertex of degree \(d\) is assigned its all-different tensor
\[
 {\rm AD}_d(a_1,\ldots,a_d)=1_{\{a_1,\ldots,a_d\ {\rm pairwise\ different}\}}.
\]
A binary edge interaction \(I(a,b)=1_{\{a=b\}}\) equates the two halfedge labels. The sum over all halfedge colors of the product of these local tensors is exactly the proper edge-coloring count. Write \(J(a,b)=1\) for the constant interaction and \(M=J-I={\rm AD}_2\), the different-color interaction.

We will also use networks with edge transfers \(I+tJ\), and some vertices given other tensors that depend only on the equality pattern of their port labels. These networks and their replacements can be interpreted directly at an arbitrary algebraic color dimension \(x\). To see why, group the assignments of all finitely many halfedge labels into their set partitions (equality patterns). A partition with \(r\) blocks has exactly \((k)_r\) assignments of distinct labels to its blocks; each factor of the network is constant on that equality pattern. Hence the closed network value is a polynomial in \(k\) and the coefficient parameters whenever the tensors are polynomial in them. This definition at \(x\) is the same as ordinary edge-chromatic evaluation when every vertex is \({\rm AD}_d\) and every edge transfer is \(I\).

The corresponding interpretation for an open gadget is equally exact. Fix one equality pattern of its external port labels, with \(r_0\) distinct external colors. Every partition of the internal labels compatible with this fixed pattern, using \(r\) additional label classes, gives \((k-r_0)_r\) assignments. Thus each open signature entry (one per external partition pattern) is polynomial in \(k\) and formal coefficient parameters. A gadget identity proved at every sufficiently large integer \(k\) is therefore a polynomial identity in the dimension parameter, with formal parameters retained. For rational-function coefficients we first clear denominators, and subsequently specialize only at points where those denominators are nonzero. Replacing an open gadget by a signature with equal entries on every external equality pattern preserves closed network values: this is the ordinary grouping of internal labels conditional on the external pattern, valid at every sufficiently large integer dimension and then as a polynomial/rational identity. Nothing in this calculus treats a nonintegral dimension as a literal finite color set.

We use the notation \(I,J\) from ordinary matrices and their contractions, with the dimension replaced by \(x\); in particular \(J^2=xJ\). If two interactions meet along a single internal color label, the product of their matrices is the resulting transfer. The identity
\[
 (I+aJ)(I+bJ)=I+(a+b+xab)J
\tag{1}
\]
will allow consecutive port transfers to be merged. These are formal structure identities of the equality-pattern tensors, not approximate numerical matrix operations.

The values at any fixed algebraic \(x\) and rational-basis parameter representations require ordinary exact arithmetic in the fixed number field. We consider deterministic Turing reductions between such exact functions, with the standard bit encoding. Every oracle graph constructed below has only ordinary all-different vertices and ordinary equality edges, so the auxiliary weighted transfers are *simulated* rather than assumed part of the input.

## 3. Simulating arbitrary two-port interactions in bipartite planar subcubic graphs

Assume throughout §§3–6 that \(x\notin\{0,1,2\}\). In particular \(x\ne0\), and \(1-x\ne0\). For a path with \(\ell\) new degree-two vertices between two external terminal vertices, its internal all-different constraints give the transfer \(M^\ell\) between the two labels at the terminal vertices. Using \(J^2=xJ\), or direct diagonalization for integer dimension followed by the formal identity, this is
\[
 M^\ell=(-1)^\ell(I+t_\ell J),\qquad
 t_\ell=\frac{(1-x)^\ell-1}{x}.
\tag{2}
\]
The actual path has \(\ell+1\) edges; the external vertices are not part of the gadget. We want all replacement edges to have external vertices in the same part of a bipartite graph, so choose \(\ell\) odd. If \(1-x\) is not a root of unity, the points \(t_\ell\) for distinct positive odd \(\ell\) are all distinct, since equality would require a nonzero power of \(1-x\) to equal one. Each path is simple, planar, and even in length, and its internal vertices have degree two.

There remains the exact resonance case \(x=1-\zeta\) with \(\zeta\) a root of unity. Here \(\zeta\ne1,-1\) because \(x\ne0,2\). Let \(h\) be its finite order; this is a constant for the fixed evaluation point. Take \(\ell=2h\) in (2). The transfer is exactly \(I\), with scalar \(+1\), through an odd-length simple path. Thus arbitrary uses of identity couplings in the next gadget are actual paths, not a parallel-edge oracle.

Make a two-port gadget with two new degree-three vertices, one external port at each, and join these vertices by two internally vertex-disjoint odd-length paths of the identity type just constructed. Both internal paths have distinct internal vertices, so the graph is simple. The two new degree-three vertices are in opposite bipartition parts. Their port transfer is a symmetric two-color-pattern matrix \(B\): its diagonal entry and off-diagonal entry are, respectively,
\[
 d=(x-1)(x-2),\qquad o=(x-2)(x-3).
\tag{3}
\]
Indeed the two paths have identity transfers, so their two internal colors must agree with the corresponding labels at both vertices; the two colors must be distinct from one another, and must avoid the external color(s). There are \(k-1\) possible first inner colors and \(k-2\) second ones in the equal-external case; in the unequal case there are \(k-2,k-3\), which proves (3) formally.

Write \(B=aI+bJ\), so \(a=d-o=2(x-2)\ne0\), \(b=o\). Its two algebraic transfer eigenvalues (on the identity-minus-average and average formal subspaces) are \(a\) and \(a+xb\), and their ratio is
\[
 r_B=\frac{a+xb}{a}=\frac{(x-1)(x-2)}2.
\tag{4}
\]
When \(x=1-\zeta\), the modulus of (4) is \(|1+\zeta|/2\), strictly between zero and one. This is because \(\zeta\) lies on the unit circle and is neither \(1\) nor \(-1\). Consequently \(r_B^j\) are nonzero and all distinct for distinct positive integers \(j\). The two matrices \(M,B\) commute, being in the span of \(I,J\); their series product satisfies
\[
 MB^j=-a^j\left(I+\frac{(1-x)r_B^j-1}{x}J\right).
\tag{5}
\]
This follows from the corresponding eigenvalues, or from (1); the scalar is nonzero. The transfer points in (5) are pairwise distinct. Its actual gadget is a chain of \(j\) copies of the two-path gadget, linked by single edges, together with one additional degree-two vertex in series. For \(B^j\) alone every path through each copy between its two degree-three vertices has odd length, and there are \(j-1\) links between copies and two external connecting edges, so the parity between the two external terminal vertices is \(j+(j-1)+2=2j+1\), odd. Adding the single degree-two vertex subdivides a connecting edge and changes the parity to even. Every component gadget is bipartite; along the series chain its two external vertices can therefore be assigned the same part. The gadget is planar, simple, and has maximum internal degree three. Its size is \(O_x(j)\).

The root-of-unity case split requires no search of unbounded input size; \(x\) is a fixed parameter. If desired, for its standard algebraic representation whether \(1-x\) is a root of unity and its order can be found by testing the finitely many cyclotomic polynomials of degree at most \([\mathbb Q(x):\mathbb Q]\) (Euler's totient tends to infinity). In the fixed-parameter complexity statement these choices and the constant \(h\) may be built into the reduction.

### 3.1. Finite-palette interpolation

Suppose a finite network has only all-different vertices of degree at most three, and its edges carry proposed transfers \(I+t_iJ\) from some list of \(p\) values, where \(p\) is bounded independently of the input graph size. These \(p\) values are allowed to be exact number-field functions of the current outer interpolation parameter. If \(m_i\) edges are of type \(i\), the closed formal network value is a polynomial in the \(p\) parameters, of degree at most \(m_i\) in \(t_i\), because each edge factor is affine-linear in its parameter and the color-partition sum is finite. Use (2) or (5) independently for every type, selecting \(m_i+1\) distinct available transfer points for that type. Replace every edge of a given type by a fresh copy of the same corresponding simple gadget. Divide the resulting oracle value by the known prefactors in (2) or (5), one factor per replaced edge. Multivariate Vandermonde interpolation on the product grid recovers the polynomial, and hence its value at the proposed tuple of parameters.

There are at most \((1+\sum_i m_i)^p\) queries, polynomial because \(p\) is bounded. Each gadget is of size \(O_x(\sum_i m_i+1)\). All oracle graphs are simple: even if the original network had parallel edges, each is replaced by its own gadget with fresh interior vertices and no direct external-external edge. For the specific networks below there are no loops. If the network is drawn planar, choose each gadget in a disjoint neighborhood of the corresponding edge; it has a planar realization with both external ends on its boundary, hence preserves planarity. Furthermore all network vertices can be put in the same bipartition part because each two-port replacement permits those vertices to be in the same part. The internal vertices of different gadgets are fresh, so the colorability by two graph parts agrees globally. Degree at the network vertices is unchanged, while all new degrees are at most three. This is a bipartite *graph* restriction; the edge color labels used in the formal arithmetic are separate.

A transfer of the form \(M=J-I=-(I-J)\) differs from a member of this palette by a known scalar \(-1\). Such explicit nonzero scalars per transfer can be kept outside the oracle calculation. Compositions of consecutive transfers are merged using (1), still giving members of this family (with any known scalar recorded). Thus we can compute any fixed finite palette of such interactions on subcubic all-different networks using only the unweighted simple planar bipartite subcubic edge-coloring oracle.

All prefactors, grid entries and exact interpolation arithmetic have polynomial bit lengths. In the fixed field the eigenvalue and transfer bases are constants; their powers of exponents \(O(N)\), where \(N\) is the network size, have rational-coordinate bit length \(O_x(N+1)\). Differences and inverses likewise have polynomial bit bounds by fixed-field arithmetic and norm/determinant formulas. Query graphs have polynomial size, and their chromatic evaluations have polynomial-size rational-basis representations by the ordinary chromatic falling-factorial formula (at most \(D^D\) partitions for a \(D\)-vertex line graph). Vandermonde interpolation with degree \(O(N)\) and a fixed number of parameters has polynomial bit complexity, by exact linear algebra or the explicit Lagrange formula. No approximate evaluations or ill-conditioned floating-point inversions are used.

## 4. Turning all-different into all-equal-plus-constant

For three port labels \(a,b,c\), denote by \(E(a,b,c)\) the all-equal indicator, by \(\Delta(a,b,c)=1_{\{a=b\}}+1_{\{a=c\}}+1_{\{b=c\}}\), and by \(\mathbf1\) the constant tensor one. All identities below are identities on the three possible kinds of equality patterns of the labels (with the three choices of equal pair included symmetrically). The elementary inclusion-exclusion identity is
\[
 {\rm AD}_3=2E-\Delta+\mathbf1.
\tag{6}
\]
We need one elementary change-of-port calculation. Let a ternary signature be \(AE+B\Delta+C\mathbf1\). Apply \(I+tJ\) on each of its three legs, meaning sum over each old incident color with the specified transfer to the corresponding new color. Then the coefficients of the resulting signature are
\[
 \begin{split}
 A'&=A,\\
 B'&=At+B(1+xt),\\
 C'&=A(3t^2+xt^3)+3B(2t+xt^2)(1+xt)+C(1+xt)^3 .
 \end{split}
\tag{7}
\]
For the \(E\) term all three old colors are equal: expanding the three transfers gives \(E+t\Delta+(3t^2+xt^3)\mathbf1\). For one pair-equality term, sum the two transfers on the equal old colors to obtain \(\delta+(2t+xt^2)\mathbf1\), and the independent third color contributes \(1+xt\). The constant term transforms by \((1+xt)^3\). This proves (7) initially by ordinary finite color sums, then formally as in §2.

If \(A\ne0\) and \(D=A+xB\ne0\), set \(t=-B/D\). The pair coefficient \(B'\) is then zero, the coefficient \(A'\) remains \(A\), and after division by \(A\) the new signature is
\[
 E+\gamma\mathbf1,\qquad
 \gamma=\frac{A^2 C-3AB^2-xB^3}{(A+xB)^3}.
\tag{8}
\]
This follows by substituting \(1+xt=A/D\) into (7). In particular for (6), \(A=2,B=-1,C=1\), choose
\[
 t_0=\frac1{2-x},\qquad c_0=-\frac1{(x-2)^2}.
\tag{9}
\]
An all-different vertex with the same transfer \(I+t_0J\) applied on its three legs has exactly twice the signature \(E+c_0\mathbf1\), by (7),(8). All denominators are nonzero for the allowed \(x\). This does not assume any actual equality-constraint oracle; this tentative tensor is a single all-different vertex with virtual transfers, simulated by §3.1.

## 5. A triangle produces a nonconstant exact family, hence pure equality

Make a triangle of three vertices each with signature \(E+c_0\mathbf1\), one external leg per vertex, and internal edge transfers \(I+sJ\) on the three triangle edges. Here \(s\) is a variable in \(\mathbb Q(x)\). Put \(c=c_0\), and write the resulting symmetric external signature as \(A(s)E+B(s)\Delta+C(s)\mathbf1\). Then
\[
 \begin{split}
 A(s)&=1+3s,\\
 B(s)&=s^2+c(1+xs)^2,\\
 C(s)&=s^3+3cs(1+xs)^2+c^2 x(3+cx^2)(1+xs)^3 .
 \end{split}
\tag{10}
\]
To verify, expand each vertex into its \(E\) and constant choices. If all three vertices use \(E\), the external colors determine their incident triangle labels and the factor is \(\prod_{\{i,j\}\subset\{1,2,3\}}(\delta_{ij}+s)=(1+3s)E+s^2\Delta+s^3\mathbf1\). If two vertices use \(E\), their direct edge contributes \(\delta_{ij}+s\); each edge to the constant vertex contributes its summed transfer \(1+xs\), and that vertex contributes \(c\). Sum the three choices to obtain \(c(1+xs)^2(\Delta+3s\mathbf1)\). If exactly one vertex uses \(E\), two edge transfers each sum to \(1+xs\), and the edge between the two constants, with both endpoint labels free, contributes \(x(1+xs)\). The three choices give \(3xc^2(1+xs)^3\mathbf1\). If none uses \(E\), the three free edges each give \(x(1+xs)\), giving \(x^3c^3(1+xs)^3\mathbf1\). Thus (10) is exact. In particular no non-integer count is inferred by counting nonexistent colors; the formal identities of §2 justify (10).

Apply the port transformation (8) to this triangle, at any parameter with \(A(s)\ne0,D(s)=A(s)+xB(s)\ne0\). Its three additional equal port transfers have parameter \(t(s)=-B(s)/D(s)\). The transformed triangle, divided by \(A(s)\), yields the normalized signature
\[
 E+\gamma(s)\mathbf1,\qquad
 \gamma(s)=\frac{A(s)^2 C(s)-3A(s)B(s)^2-xB(s)^3}{(A(s)+xB(s))^3}.
\tag{11}
\]
The following nonconstancy is what makes a finite exact reduction possible at every allowed algebraic point.

### 5.1. Nonconstancy including complex and resonant dimensions

First take \(x\notin\{0,1,2,3\}\). At \(s_*=-1/x\), the factor \(1+xs\) vanishes. By (10) one has
\[
 A=\frac{x-3}{x},\quad B=\frac1{x^2},\quad C=-\frac1{x^3},
 \quad D=\frac{x-2}{x},
 \qquad A'=3,\ B'=-\frac2x,\ C'=\frac3{x^2},\ D'=1 .
\]
In particular \(A,D\ne0\). Put \(N(s)=A^2C-3AB^2-xB^3\). At that same point direct substitution and the product rule give
\[
 N=-\frac{x^2-3x+1}{x^5},\qquad
 N'=\frac{3(x^2-4x+2)}{x^4}.
\]
Consequently the derivative of (11) is
\[
 \gamma'(s_*)=\frac{N'}{D^3}-\frac{3ND'}{D^4}
   =\frac{3(x-3)(x-1)^2}{x(x-2)^4}\ne0 .
\tag{12}
\]
This works for arbitrary complex \(x\) in the stated range and does not use any ordering or modulus argument beyond the earlier root-of-unity transfer.

At \(x=3\), (9) gives \(c=-1\). Equation (10) at \(s=0\) has \(A=1,B=-1,C=-18,D=-2\), yielding \(\gamma(0)=9/4\). At \(s=1\) it has \(A=4,B=-15,C=-1199,D=-41\), yielding \(\gamma(1)=11759/68921\ne9/4\). Both points have \(A,D\ne0\), so the family is also nonconstant here. This covers every \(x\notin\{0,1,2\}\). The special positive integer \(3\) is not an exception to the simulation.

### 5.2. Simultaneous interpolation of all equality vertices

Consider any fixed subcubic network containing \(R\) ternary \(E\)-vertices, degree-one constant vertices, and a bounded list of other binary equality/disequality transfers. Replace each \(E\) by the same \(E+\gamma\mathbf1\) signature. The resulting formal value \(Z(\gamma)\) is a polynomial of degree at most \(R\), since the factor at each replaced vertex is affine-linear in \(\gamma\), and the network's equality-partition sum is finite. Its value at \(\gamma=0\) is exactly the originally desired pure-equality network.

The numerator and denominator of (11), as polynomials in \(s\), have degree at most six. Since \(\gamma\) is nonconstant, each fixed value has at most six finite preimages away from excluded poles: otherwise the polynomial numerator minus that value times its denominator would be identically zero. The additional excluded roots \(A=0,D=0\) number at most three. Enumerating \(O(R+1)\) distinct small nonnegative integer \(s\)'s, omitting these roots and retaining distinct exact \(\gamma(s)\)'s, therefore gives at least \(R+1\) valid distinct interpolation arguments (for instance \(6(R+1)+4\) available candidates suffice). Equality and non-equality of all these algebraic quantities is decided exactly in the fixed number field.

At each selected \(s\), expand every ternary gadget into the triangle (10), the external transforms \(I+t(s)J\), and the individual \(E+c\mathbf1\) vertices of (9). This gives a network solely of \({\rm AD}_3\) and \({\rm AD}_1\) vertices with the binary transfers from §3. All the transforms compose into single edge transfers by (1); no virtual degree-four or equality vertex remains. Keep outside the calculation the known factor \(2^3A(s)\) for each normalized triangle. This scalar is nonzero by the parameter exclusions. For example an internal triangle edge sees the two \(t_0\) endpoint transforms and its \(s\) transfer; an edge leaving a triangle sees \(t_0\), its external \(t(s)\) transform, the originally proposed equality or signed disequality transfer and the corresponding transforms at its other end if any. The resulting list of edge types is bounded by an absolute constant, independent of the graph size, since these are all fixed roles in a single fixed gadget and original edges have only the equality/disequality types. Known scalar signs from \(M\) are retained as explained in §3.1.

Use the finite-palette interpolation from §3.1 on this expanded network to compute its exact value. Divide by \((8A(s))^R\) and any separately recorded scalars, obtaining \(Z(\gamma(s))\) at that outer argument. Finally interpolate \(Z\) from these \(R+1\) values and evaluate it at zero. This is a deterministic polynomial-time Turing procedure because the inner palette count is constant, every graph and parameter has polynomial size, and the number of outer arguments is polynomial. Rational functions \(t(s),\gamma(s)\) at the selected small integers have polynomial bit length in the fixed field; the remaining bit bounds are as in §3.1. Thus the pure ternary equality signature is simulated simultaneously at arbitrarily many positions. No exponential expansion of a separate linear combination for each position is required.

Planarity of the expanded network is immediate at a ternary location drawn in a disk with three prescribed boundary legs: the triangle with one external leg at each corner can be drawn in that disk in the given cyclic order, and the port transfers use existing edges. Replacing the network edges by the two-port gadgets of §3.1 preserves planarity. Although the coarse triangle itself is not bipartite, all its edges (and every other coarse edge) are replaced by gadgets whose terminal vertices have the same bipartition part, so the **actual oracle graph** is bipartite. All triangle vertices retain degree three; additional two-port gadget degrees are at most three. There are no loops since the triangle uses three distinct vertices and the source equality network below is constructed with distinct copies. Fresh vertices on replacement edges ensure simplicity.

## 6. Reduction of the ordinary planar chromatic evaluation

Let \(G\) be an arbitrary planar simple graph given as input. Its ordinary chromatic count at nonnegative integer \(k\) can be written as a network with an all-equal vertex tensor of arity \(d_v\) at every vertex of degree \(d_v\ge1\), and a different-color transfer \(M=J-I\) on every edge. The all-equal tensor ensures that the incident halfedge labels of a vertex record exactly its color, and the transfer \(M\) checks the old edge endpoints have different colors. Each isolated vertex contributes a separate factor \(k\). Thus its closed value is \(\chi(G;k)\), and the formal extension is \(\chi(G;x)\) by §2.

We represent every equality tensor by a subcubic network of ternary \(E\)-vertices and degree-one constant vertices joined with equality \(I\)-transfers:

* Arity one is the constant tensor \({\rm AD}_1=1\).
* Arity two is obtained from one ternary \(E\)-vertex and one degree-one constant vertex attached to its third leg by an \(I\)-edge: summing that last color gives \(\delta_{12}\).
* For arity \(d\ge3\), use a tree of \(d-2\) ternary \(E\)-vertices with \(d\) external legs. Along every internal \(I\)-edge the labels are forced equal, then every port label throughout the connected tree must be the same. If the external labels agree there is exactly one internal coloring, and otherwise none. A chain of \(d-2\) trivalent vertices provides such a tree (for \(d=3\) it is a single vertex); one may route its legs in any prescribed cyclic order by a planar embedded tree in a disk. This last assertion can also be seen by inductively splitting off two consecutive external legs into a ternary vertex attached to the smaller tree, which does not cross the other legs.

Remove the isolated vertices and record the factor \(x^{\#\text{isolates}}\). The resulting network has size \(O(|V(G)|+|E(G)|)\), bounded degree three and a planar drawing inherited by local replacement of each vertex in a planar embedding. Such an embedding of a planar graph can be found in polynomial time by a planar embedding algorithm, or supplied in the input to the hardness reduction. Its only non-all-different vertices are the ternary equality vertices, and the only edge types are \(I\) and \(M\). Apply §5.2, retaining the isolated factor. We have thereby computed \(\chi(G;x)\) exactly by polynomially many edge-chromatic oracle calls on planar bipartite simple subcubic graphs. The construction covers graphs with no edges too, either by the separate isolated factor or the trivial empty network.

Vertigan [4] proves exact Tutte evaluation on planar graphs hard at each fixed algebraic pair outside the two curves \((u-1)(v-1)=1,2\) and four isolated easy points \((1,1),(-1,-1),(\omega,\omega^2),(\omega^2,\omega)\), \(\omega=e^{2\pi i/3}\). The ordinary chromatic identity
\[
 \chi(G;x)=(-1)^{|V(G)|-k(G)}x^{k(G)}T_G(1-x,0)
\tag{13}
\]
holds on every graph, with \(k(G)\) its component count. At \((1-x,0)\), the curve parameter is \(x\), and none of the four isolated points has second coordinate zero. The factor in (13) is nonzero for \(x\ne0\). Thus exact planar ordinary chromatic evaluation is \(\#\mathsf P\)-hard at every fixed algebraic \(x\notin\{0,1,2\}\). If this planar hardness is stated for multigraphs, chromatic values on graphs with loops vanish and parallel edges can be replaced by a single edge without altering the coloring count; hence the same simple planar restriction follows directly. Combining with our reduction proves the hard part of Theorem 1, including \(x=3\) and all higher positive integers independently (with the earlier integer theorems [2,3] credited).

## 7. The easy points and sharp degree threshold

At \(x=0\), there is exactly one coloring if the edge set is empty, and zero otherwise. At \(x=1\), the edge set must be a matching, verified by maximum degree at most one, and then there is one coloring. At \(x=2\), a vertex of degree at least three precludes all proper edge colorings. Otherwise the graph is a union of paths, cycles and isolated vertices. A nontrivial path of edges has two alternating edge colorings; an even cycle has two, an odd cycle none; isolated vertices do not affect the count. Products over components give a polynomial-time exact computation.

For maximum degree two, at arbitrary algebraic \(x\), the line graph of each nonempty-edge path is a path and that of each cycle a cycle. Their chromatic polynomial formulas for a path of \(m\ge1\) vertices and a cycle of \(m\ge3\) vertices are
\[
 x(x-1)^{m-1}, \qquad (x-1)^m+(-1)^m(x-1).
\]
Products over nonempty-edge components compute the full edge-chromatic evaluation in polynomial time. This proves the sharp two-versus-three maximum-degree threshold for every hard point. Membership in \(\#\mathsf P\) at positive integer points follows by guessing legal edge labels and testing distinctness at each vertex.

## 8. Exact gadget diagnostic

The companion `EdgeChromaticFormalTensorDiagnostic.py` uses direct finite integer-color sums and exact symbolic polynomial identities. Its replay checks 48 finite AD3/triangle/equality transformation instances, the full symbolic derivative (12) and the special dimension-three values, 25 finite two-port transfer checks, and exact cyclotomic shifted-root fixtures of orders 3, 4 and 6. It exits successfully. The finite tests diagnose the displayed identities; the arbitrary-dimension proof uses the formal equal-pattern argument in §2, not an extrapolation from sample values.

## References and scope

[1] A. Goodall, M. Hermann, T. Kotek, J. A. Makowsky and S. D. Noble, *On the complexity of generalized chromatic polynomials*, Advances in Applied Mathematics 94 (2018), 71–102, DOI 10.1016/j.aam.2017.04.005, primary preprint https://arxiv.org/pdf/1701.06639. Actual printed preprint pages 21–22, Problem 5.4 explicitly asks the full edge-chromatic complexity spectrum at rational and complex evaluations after the discrete theorem; p.28 Problem 7.1(i) repeats it. Their Theorem 5.2 credits earlier discrete counting hardness.

[2] J.-Y. Cai, H. Guo and T. Williams, *The complexity of counting edge colorings and a dichotomy for some higher domain Holant problems*, Research in the Mathematical Sciences 3 (2016), 18, arXiv:1404.4020 https://arxiv.org/abs/1404.4020. The discrete \(k\)-color edge problem is hard over planar \(r\)-regular multigraphs for all \(k\ge r\ge3\). This is a prior positive-integer result about stronger regularity restrictions; not reasserted as novel. Its all-different signature viewpoint is also a direct antecedent to the elementary formal tensor calculus here.

[3] J.-Y. Cai and A. Govorov, *The complexity of counting edge colorings for simple graphs*, Theoretical Computer Science 889 (2021), 14–24, DOI 10.1016/j.tcs.2021.07.033, primary https://arxiv.org/abs/2010.04910. Exact earlier result proves hardness on planar \(r\)-regular simple graphs for \(r\in\{3,4,5\}\) and every integer \(k\ge r\). The present scope does not claim a first simple-graph integer hardness theorem or a full replacement for the regularity result.

[4] D. Vertigan, *The computational complexity of Tutte invariants for planar graphs*, SIAM Journal on Computing 35 (2005), 690–712, DOI 10.1137/S0097539704446797, primary publisher https://epubs.siam.org/doi/10.1137/S0097539704446797. The abstract explicitly covers every pair of algebraic numbers and lists the two easy curves and four isolated points. This is the exact ordinary planar chromatic hardness input via (13); it is not claimed here as new.

The current scope is the originally unresolved nonnatural **algebraic** edge-chromatic evaluations and the uniform simple planar bipartite subcubic reduction, with the discrete prior fully credited. We do not claim a classification of noncomputable complex exact-value oracles, or of approximate edge-chromatic values, or of planar regular graphs at nonnatural color dimension. The proof uses a finite tensor partition calculation and exact interpolations, not any higher-domain Holant dichotomy theorem. The proof received completed independent internal mathematical review. Broad own source-ID and theorem-name searches returned unrelated chromatic work; the exact current algebraic edge-chromatic and line-graph evaluation searches located the discrete Cai results and ordinary Vertigan theorem, not this extension.

