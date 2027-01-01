# Complete algebraic-point complexity of the interlace polynomial: graphic-matroid incidence and a three-state rank-parity gadget

Blake Stone — January 1, 2027

## Abstract

For the two-variable interlace polynomial, we establish the exact fixed-algebraic-point dichotomy for finite undirected graphs with loops permitted, and the distinct dichotomy for simple loopless graphs. With loops permitted the tractable set is the diagonal \(X=Y\) and the isolated points \((0,-1),(2,-1)\); for loopless graphs the additional line \(X+Y=2\) is tractable. All other points are #P-hard under polynomial-time exact Turing reductions. The exceptional real lines in Bläser–Hoffmann's 2008 classification are resolved by two complementary mechanisms. A fundamental bipartite graph turns two class activities into a graphic Tutte evaluation, in particular resolving both exceptional \(\mu^2=1/2\) lines. The rank-parity point \(q(G;2,0)\) requires a different argument: a three-vertex looped module simulates three independently interpolable states (absent, looped, unlooped), enabling an exact reduction from two-terminal network reliability. We extend the activity shifts to complex algebraic parameters, including odd-order roots of unity. The line \(Y=1\) is obtained from represented binary-matroid bases; this uses the recently published proof of the classical announced hardness result and credits Whistler's independent stronger circle-graph result. No circle-graph hardness restriction is asserted for the new lines.

## 1. Statement and scope

All graphs here have no parallel edges; loops, when allowed, are single loops. Write \(A_G[S]\) for the principal adjacency matrix over \(\mathbb F_2\), \(r(S)=\operatorname{rank} A_G[S]\), and use \(0^0=1\). Set
\[
q(G;X,Y)=\sum_{S\subseteq V}(X-1)^{r(S)}(Y-1)^{|S|-r(S)},\qquad
P(G;\mu,\xi)=\sum_S \xi^{|S|}\mu^{r(S)}.
\]
When \(Y\ne1\), \(q(G;X,Y)=P(G;(X-1)/(Y-1),Y-1)\).

**Theorem 1.** Fix algebraic numbers \(X,Y\), real or complex. On graphs permitting loops, exact evaluation of \(q\) is polynomial-time computable on \(X=Y\) and at \((0,-1),(2,-1)\), and #P-hard everywhere else. On simple loopless graphs, evaluation is polynomial-time computable on \(X=Y\) or \(X+Y=2\), and at \((0,-1),(2,-1)\), and #P-hard everywhere else. The easy value on the first line is \(X^{|V|}\), and on the second (loopless) line it is \(Y^{|V|}\).

Equivalently, for \(P\) the easy sets are \(\xi=0\) or \(\mu=1\) with loops, and \(\xi=0\) or \(\mu^2=1\) without loops. In both cases add the isolated points \((\mu,\xi)=(\pm1/2,-2)\). All other fixed algebraic \(P\) evaluations are #P-hard. For \(Y=1\), the hardness holds even for simple bipartite graphs.

The hardness is exact-value polynomial-time Turing hardness in the binary Turing model, representing fixed-field numbers in a rational basis of a fixed number field. No approximation claim is made. For completeness every fixed point belongs to \(\mathrm{FP}^{\#P}\): count subsets of each size and adjacency rank with a #P oracle. The easy formulas follow from the binomial theorem, since alternating matrices have even rank in characteristic two.

**Historical scope.** Bläser and Hoffmann, *On the Complexity of the Interlace Polynomial*, STACS 2008, arXiv:0707.4565, use the same change of coordinates. Their expanded Theorems 4.9 and 4.11 leave the negative rank sign, the two exceptional real values \(\mu=\pm1/\sqrt2\), and the horizontal axis \(Y=1\) apart from the stated easy cases. Their clone, comb and triangle activity transformations (Theorems 3.3, 3.5, 3.7) are prior. The printed four-cycle identity in arXiv:0707.4565 omits terms; we do not use it. The classical evaluation at \(q_N(-1)\) requires correcting the corresponding exceptional point set. The three-state reduction in Section 4 is the principal new mechanism needed for the looped negative-rank-sign line. Section 3 supplies a direct graphic Tutte reduction covering both exceptional square-root lines and all other nonzero \(\mu^2\ne1\). Section 2 verifies activity interpolation for complex algebraic parameters beyond the real setting of the original source. The binary bases point in Section 5 credits prior results by Vertigan and Knapp–Noble and the 2026 circle-graph hardness result by Whistler.

## 2. Uniform activity access, including complex roots of unity

Put \(t=\mu^2\), initially \(t\ne0\). A false-twin replacement of each vertex by \(k\) vertices uses no mutual edges for a nonlooped vertex, and loops and all mutual edges for a looped vertex. Edges between two blocks are complete exactly when their original vertices are adjacent. A nonempty selected group of identical rows and columns has the same rank effect as one chosen vertex (delete duplicate rows and columns). Consequently
\[
 P(G^{[k]};\mu,\xi)=P(G;\mu,(1+\xi)^k-1). \tag{2.1}
\]
The replacement can be applied by vertex class with different \(k\). The following rooted transformations (leaf and triangle already in Bläser–Hoffmann) attach a private graph at each old vertex, identifying only its root with that vertex and retaining the old root loop status:
\[
 P(G';\mu,\xi)=p^{|V|}P(G;\mu,q/p),\quad p\ne0,
\tag{2.2}
\]
with respectively
\[
\begin{array}{c|cc}
 &p&q\\\hline
\text{leaf}&1+\xi+t\xi^2&\xi\\
\text{triangle}&1+2\xi+3t\xi^2&\xi+t\xi^3\\
\text{rooted two-edge path (root endpoint)}&1+2\xi+2t\xi^2&\xi+\xi^2+t\xi^3.
\end{array}
\tag{2.3}
\]
Here is the rank verification. An isolated private selected vertex adjacent to the root eliminates the root by an invertible rank-two block; its other root adjacencies disappear without further changes to the outside matrix. Two adjacent private vertices have an alternating invertible matrix, and eliminating them adds rank two without toggling the root loop, regardless of whether the root sees one or both. For a leaf, root absent contributes \(1+\xi\), root present with leaf selected contributes \(t\xi^2\) to the absent class, root alone contributes \(\xi\) to the selected class. For the triangle, root absent contributes \(1+2\xi+t\xi^2\), root present with just one of the two private vertices contributes \(2t\xi^2\) to the absent class, and root alone or with both contributes \(\xi+t\xi^3\) to the selected class. For the rooted two-edge path, the root sees just one private vertex; root absent contributes \(1+2\xi+t\xi^2\), root with that singleton contributes \(t\xi^2\) to the absent class, and root alone, with the non-neighbor singleton, or with both contributes \(\xi+\xi^2+t\xi^3\) to the selected class. These rank arguments also hold for looped roots.

A fourth construction, needed only for loopless graphs, replaces each vertex by an adjacent pair of unlooped true twins, with cross-complete edges between corresponding blocks. A selected pair has invertible alternating adjacency matrix, and its coupling to the outside is the all-ones column times a single external row, so its elimination adds rank two without modifying the outside matrix. Singletons are ordinary proxies. Thus the shift has \(p=1+t\xi^2,q=2\xi\). This is not the false-twin shift (2.1).

**Lemma 2.** If \(t\ne0,1\), and \(\xi\ne0\), and \((t,\xi)\ne(1/4,-2)\), then a finite sequence of these transformations on loopless graphs gives access to a shifted activity \(\xi'\) for which \(1+\xi'\ne0\) is not a root of unity. If \(t=1\), the same holds for \(\xi\ne0,-1\) on graphs with loops permitted, without adjacent-pair replacement.

**Proof.** Write \(v=1+\xi\). If already suitable there is nothing to do. If \(v=0,\ t\ne1\), the leaf shift gives \(\xi'=-1/t\), hence \(v'=1-1/t\) nonzero and unequal to 1. If it is still a root of unity, proceed as follows.

If \(v\) is a nontrivial root of unity of even order, false twins give \(v'=-1\), so suffice to treat \(\xi=-2\). The rooted two-edge path gives
\[
 v'=\frac{1}{z},\qquad z=3-8t,
\]
provided \(z\ne0\). If \(z\ne0\) and \(|z|\ne1\), this is suitable. If \(z=0\) then \(t=3/8\); the triangle gives \(p=3/2,\ p+q=-7/2\), hence \(v'=-7/3\). For \(|z|=1\), the triangle gives
\[
 p=\tfrac32(1-z),\qquad p+q=-\tfrac12(7+z).
\]
For \(z\ne1\), the numerator is nonzero. Equality of the moduli would require
\(50+14\operatorname{Re}z=18-18\operatorname{Re}z\), hence \(z=-1\). At \(z=-1\), \(t=1/2\), and the adjacent-pair shift gives \(v'=1-4/3=-1/3\). At \(z=1\), \(t=1/4\), exactly the excluded activity. For \(t=1\), this construction uses only the rooted path, with \(z=-5\).

If \(v\) is a root of odd order \(h\ge3\), first use false twins to choose any nonidentity power of \(v\). For a unit point \(v\ne1\) the leaf shift has
\(p=v+t(v-1)^2\), \(p+q=2v-1+t(v-1)^2\). The failure conditions are
\[
\begin{array}{ll}
p=0 &\Longleftrightarrow t=1/[2(1-\operatorname{Re}v)],\\
p+q=0 &\Longleftrightarrow t=(2-\overline v)/[2(1-\operatorname{Re}v)],\\
|p+q|=|p| &\Longleftrightarrow \operatorname{Re}(t(v-1))=-1.
\end{array}
\tag{2.4}
\]
The last equivalence follows by subtracting squares, obtaining \(2|v-1|^2[1+\operatorname{Re}(t(v-1))]\). The first fails only at positive real \(t\); the second map is injective in \(v\) and is nonreal for the nonidentity odd-order roots, since the real part determines \(\operatorname{Re}v\) and the imaginary part its sign. The last equation cuts the unit circle in at most two points.

For nonreal \(t\) and \(h\ge5\), at most three nonidentity powers fail, and there are at least four. For real \(t\) and \(h\ge7\), the first and last failures each occupy at most one conjugate pair, while the second is impossible. At \(h=5\), failure of both pairs would require the ratio of \(1-\cos(2\pi/5)\) and \(1-\cos(4\pi/5)\) in one order to equal 2; neither ratio equals 2, since the larger is \((3+\sqrt5)/2\). For \(h=3\) and real \(t\), the only failures are \(t=1/3,2/3\). Using \(v^2+v+1=0\), \((v-1)^2=-3v\), \((v-1)^3=3+6v\), the triangle gives \(p=v^2,q=3v\) at \(t=1/3\), so \(|1+q/p|=\sqrt7\); at \(t=2/3\) it gives \(p=-1-4v,q=1+5v\), so \(1+q/p=-v/(1+4v)\) has modulus \(1/\sqrt{13}\). Finally for \(h=3\) and nonreal \(t\), both conjugate powers cannot satisfy the last equation of (2.4) (subtract the equations). If neither power is suitable, one must have \(p+q=0\), hence \(t=(3+v)/3\). The leaf shift then gives activity \(-1\), and a second leaf shift gives \(v'=1-1/t=v/(3+v)\), of modulus \(1/\sqrt7\). This finishes the odd-order case.

There is one subtlety if the original activity \(-1\) shifts to the excluded point \((t,\xi')=(1/4,-2)\): that would require \(1/t=2\), impossible at \(t=1/4\). Likewise an even-order root other than \(-1\) could have \(t=1/4\), for which the even-root shift to \(-2\) cannot be used. In that case use the leaf directly at the initial unit \(v\ne\pm1\): the first failure in (2.4) requires \(\operatorname{Re}v=-1\), and the last requires \(\operatorname{Re}v=-3\), so neither holds; the second is impossible because \(t\) is real and \(v\) nonreal. Thus all cases meet the stated exceptions. \(\square\)

With a suitable activity, (2.1) and the nonroot property make \((1+\xi')^k-1\) distinct for all positive integers \(k\). For any fixed number of vertex classes, replace each class independently with the chosen false-twin multiplicity, query the uniform oracle after the fixed sequence of transformations, and interpolate in each class variable. The degree in a class is at most its number of original vertices. This yields any desired class activities, including 0 and \(-1\), in polynomial time.

## 3. Direct Tutte hardness outside the rank-sign cases

For \(\mu=0\), only rank-zero induced subgraphs contribute. On simple loopless graphs these are exactly independent sets. Clique replacement by a \(k\)-clique at every vertex, with cross-complete edges, gives activity \(k\xi\) because at most one member of a clique can be selected. At \(\xi\ne0\) these activities are distinct, giving ordinary independent-set counting by interpolation. Valiant's #P-hardness gives the assertion.

Now \(t=\mu^2\ne0,1\). Take a graphic matroid \(M\) represented over \(\mathbb F_2\) by the incidence matrix of a graph, remove dependent rows, and by row operations and column reordering put the representation in the form \([I_r\mid B]\). Form a simple bipartite graph \(H\) with left vertices indexed by the basis and right vertices by the remaining columns, adjacency \(B\). For selected index sets \(R,C\) on the two sides, the adjacency rank is \(2\operatorname{rank}B[R,C]\). In \(M\), the subset consisting of the basis columns *not* in \(R\) and the nonbasis columns in \(C\) has rank \(r-|R|+\operatorname{rank}B[R,C]\), by eliminating the retained identity columns. Put separate activities \(a,b\) on the sides. Therefore whenever \(ab t=1\),
\[
\begin{aligned}
P(H;\mu,a,b)
 &=\sum_{R,C}a^{|R|}b^{|C|}t^{\operatorname{rank}B[R,C]}\\
 &=\sum_{R,C}a^{|R|-\operatorname{rank}B[R,C]}
 b^{|C|-\operatorname{rank}B[R,C]}\\
 &=T_M(1+a,1+b).
\end{aligned}
\tag{3.1}
\]
Choose \(a=2,b=1/(2t)\). The graphic Tutte point has first coordinate 3, so is none of the isolated easy points in Jaeger–Vertigan–Welsh's classification, and its hyperbola parameter is \(1/t\ne1\). Their exact evaluation theorem (over algebraic numbers, with the usual fixed number-field representation) gives #P-hardness. Lemma 2 produces the two activities from the fixed uniform oracle, except at the two isolated \(t=1/4,\xi=-2\) points. All constructed graphs can be loopless. The fundamental graph itself is bipartite; the shifts need not preserve bipartiteness.

## 4. The looped negative-rank-sign line: exact three-state modules

For \(\mu=-1,\xi=-1\), the oracle directly gives
\[
P(G;-1,-1)=\sum_S(-1)^{|S|+r(S)}.
\]
We show that it can realize a three-state rank-sign polynomial by interpolation, then encode network reliability. The construction is for graphs permitting loops, and cannot apply to the loopless sign line, which is easy.

### 4.1. Rank proxy

Replace a vertex by a private block and make its external adjacency complete to each neighboring block. Fix the selected private vertices of a block, with private symmetric adjacency \(D\), and let \(e\) be their all-ones vector. With the outside matrix \(C\) and external neighbor indicator \(b\), the rank in question is that of
\[
\begin{pmatrix}D&e b^\top\\b e^\top&C\end{pmatrix}.
\tag{4.1}
\]
The following three cases hold, over \(\mathbb F_2\).

(i) \(e\in\operatorname{im}D\) and \(e^\top z=0\) for a solution \(Dz=e\): rank is \(r(D)+r(C)\). This is an absent proxy.

(ii) \(e\in\operatorname{im}D\) and \(e^\top z=1\): rank is \(r(D)-1+r\begin{pmatrix}1&b^\top\\b&C\end{pmatrix}\). This is a looped proxy.

(iii) \(e\notin\operatorname{im}D\): rank is \(r(D)+r\begin{pmatrix}0&b^\top\\b&C\end{pmatrix}\). This is an unlooped proxy.

To prove the rule, split \(D\) by congruence into an invertible block \(D_0\) plus its radical. Eliminate \(D_0\), adding \(r(D)\), and modifying the outside by \(\eta bb^\top\), \(\eta=e_0^\top D_0^{-1}e_0\) with \(e_0\) the invertible-part coordinate of the transformed \(e\). If the radical component is zero, then \(\eta=e^\top z\) (independent of the solution by symmetry) and this proves (i),(ii), since a looped proxy contributes one rank upon elimination and the same outside update. In case (iii), reduce its nonzero radical component to one coordinate, leaving the unlooped proxy and any zero rows. The update \(\eta bb^\top\) does not change the unlooped-proxy rank: if \(b=0\) this is immediate; otherwise, transform the outside coordinates to make \(b\) the first coordinate and eliminate the proxy and this coordinate by an invertible alternating-off-diagonal two-by-two block, whose inverse has bottom-right entry zero. The remaining outside matrix is unchanged. This also proves the rank identity with any outside loop pattern. For the empty selected set, \(e=0,D\) empty, case (i) has rank offset zero.

Importantly the proxy is *retained*, rather than changing the outside after each processing step. Thus blocks can be processed sequentially even with cross-complete adjacency, and the remaining blocks continue to have a single common external vector.

### 4.2. Exact module with three independently interpolable weights

Take the private three-vertex module whose edges are \(01,02\), with one loop at vertex 1; the binary adjacency rows, written as bitmasks with least-significant column first, are \(6,3,1\). For each selected private subset, use weight \((-1)^{|S|+r(D)}\), and sum it in the three respective rank categories (i),(ii),(iii). The complete table is
\[
\begin{array}{c|rrc}
\text{subset bitmask}&r(D)&w&\text{case}\\\hline
0&0&1&i\\
1&0&-1&iii\\
2&1&1&ii\\
3&2&1&ii\\
4&0&-1&iii\\
5&2&1&i\\
6&1&-1&iii\\
7&3&1&i
\end{array}
\tag{4.2}
\]
Hence the category sums are \(3,2,-3\).

Use \(k\) disjoint copies inside one block, all having the same external connections. Their selected private matrix is a direct sum, so if any copy is in (iii), the whole block is in (iii). Otherwise the parity of the number of (ii) copies gives (i) or (ii). The pre-offset weights sum to \((5^k+1)/2,(5^k-1)/2,2^k-5^k\). Including the additional minus sign from the \(r(D)-1\) rank offset for the looped proxy in (ii), the effective absent, looped, and unlooped proxy weights are
\[
 a_k=(5^k+1)/2,\qquad b_k=-(5^k-1)/2,\qquad c_k=2^k-5^k.
\tag{4.3}
\]

For a simple loopless base graph \(H\) whose vertices fall into a fixed number of classes \(V_j\), define a polynomial in triples \((a_j,b_j,c_j)\), summing over the three states per vertex and giving each chosen state its class weight and an extra factor \((-1)^{\operatorname{rank}}\) for the resulting principal graph on the selected vertices with the specified loops. It is homogeneous of degree \(n_j=|V_j|\) in each triple. By the proxy lemma, replacing every vertex of class \(j\) by the module of \(k_j\) copies gives exactly its value at the triples (4.3). All original adjacency is realized by cross-complete edges, with no extra edges within a module. The linear change
\[
 (a,b,c)=((Z+W)/2,-(Z-W)/2,V-Z)
\]
is invertible, and (4.3) evaluates it at \(Z=5^k,W=1,V=2^k\). By homogeneity, the transformed polynomial at \(W=1\) has monomials \(Z^\alpha V^\gamma\) for \(\alpha+\gamma\le n_j\), each of which is evaluated at \((5^\alpha2^\gamma)^k\). The bases are distinct nonzero integers by unique prime factorization. Use \(k=1,\ldots,(n_j+1)(n_j+2)/2\) to invert this Vandermonde system. Recover the full homogeneous polynomial, including the missing power of \(W\). Tensor grids in the fixed number of classes therefore recover all desired triples. All queries have polynomial size, and the Vandermonde arithmetic is exact.

### 4.3. Network reliability

Counting edge subsets of an undirected graph that connect specified distinct vertices \(s,t\) is #P-hard by Valiant (1979), Problem 10 and its reduction from S-set connectedness. The statement continues to hold for simple bipartite graphs with \(s,t\) on opposite sides: replace each edge by a private even-length path of length \(\ell=2,4,\ldots,2(m+1)\) and append one new edge from the old terminal \(t\) to a new terminal \(t'\). Under independent retention probability \(1/2\) on these graphs, connectivity of \(s,t'\) has probability \(\tfrac12 R_G(2^{-\ell})\), where \(R_G(p)\) denotes the original two-terminal reliability polynomial of degree at most \(m\). Indeed only a fully retained private path links two old vertices. Recover \(R_G\) by exact rational interpolation, then evaluate \(2^mR_G(1/2)\). The new graphs are simple, all old vertices lie on the same side, and \(t'\) lies on the opposite side. The construction works also if the initial graph has parallel edges.

Let \(G,s,t\) be an instance of the restricted problem, \(D\) its binary vertex-edge incidence matrix, and \(d=e_s+e_t\). The linear functional \(\ell\) indicating one side of the bipartition satisfies \(\ell(d)=1\) and \(\ell(D_e)=1\) for every edge. Choose a basis \(h_2,\ldots,h_N\) of the annihilator of \(d\) in the dual vector space. The rows \(\ell,\ell+h_2,\ldots,\ell+h_N\) form an invertible matrix \(L\), with \(Ld=\boldsymbol1\). The matrix \(B=LD\) has its first row all ones. These conditions are exact and computable by elimination.

Construct a simple bipartite graph on the rows and columns of \(B\), and add one more vertex \(w\) adjacent to every row and column vertex. This is the loopless base graph for the three-class proxy interpolation. Set the row weights to \((0,0,1)\) (forced unlooped), the column weights to \((1,0,1)\) (optional unlooped), and the single vertex \(w\) to \((0,1,0)\) (forced looped). For a subset \(J\) of columns, let
\[
 M=\begin{pmatrix}0&B_J\\B_J^\top&0\end{pmatrix}.
\]
The rank of the resulting graph with \(w\) is \(1+r(M+ee^\top)\), where \(e\) is the all-ones vector on its rows and selected columns. Since \(M\) is alternating, \(r(M)\) is even. If \(e\in\operatorname{im}M\), choose \(Mz=e\), then \(e^\top z=z^\top Mz=0\), so \(I+ze^\top\) is invertible and \(M+ee^\top=M(I+ze^\top)\) has unchanged rank. If \(e\notin\operatorname{im}M\), the kernel of the update is exactly \(\ker M\cap\{x:e^\top x=0\}\), since \(Mx=e(e^\top x)\) cannot hold with \(e^\top x=1\). This hyperplane has codimension one in the old kernel, by symmetry. The rank rises one. Thus the full rank sign is \(-1\) in the first case and \(+1\) in the second.

The condition \(e\in\operatorname{im}M\) is precisely that the all-ones row vector belongs to \(\operatorname{im}B_J\) (on row coordinates) and the all-ones column vector belongs to \(\operatorname{im}B_J^\top\) (on selected column coordinates). The second is automatic because the first row of \(B\) is all ones, including the empty-column case. The first is equivalent to \(d\in\operatorname{im}D_J\), which is equivalent to connectivity of \(s,t\) in the selected edges: a connecting path sums to \(d\), and otherwise the sum of coordinates within the component of \(s\) would be odd for \(d\) but even for every incidence column. Thus the desired interpolated oracle value is
\[
2^{|E|}-2\,\#\{J\subseteq E:s\text{ connected to }t\}.
\tag{4.4}
\]
This proves hardness at \(P(-1,-1)\), and Lemma 2 plus class activity access extends to every \(\xi\ne0\) when \(\mu=-1\). The case \(\mu=1\) is easy throughout.

## 5. The line \(Y=1\): prior foundations and bipartite strengthening

Here only nonsingular principal submatrices contribute. Knapp and Noble, *The Complexity of the Greedoid Tutte Polynomial*, EJC 32(3) (2025), #P3.3, Appendix, give a proof (Theorem 55, p. 40, characteristic two) of #P-completeness of counting bases of represented binary matroids, crediting Vertigan's earlier announced result. Use their fixed binary representation as the input, put it in basis form \([I_r|B]\), and form the fundamental simple bipartite graph from Section 3.

The selected principal adjacency is nonsingular precisely when \(|R|=|C|=\operatorname{rank}B[R,C]\): this is equivalently that the matroid subset (basis minus \(R\), plus \(C\)) is a basis. Therefore \(q(H;2,1)\) is exactly the number of bases. For a fixed \(X\ne1\), false-twin replacement by \(k\) copies permits at most one vertex per surviving block in a nonsingular principal matrix (identical rows from multiple selected twins imply singularity). It yields
\[
q(H^{[k]};X,1)=q(H;1+k(X-1),1).
\tag{5.1}
\]
This is the prior activity argument of Bläser–Hoffmann Theorem 4.11(2); interpolation recovers \(q(H;2,1)\). The graph remains simple bipartite. Whistler, arXiv:2607.19713v2, independently proves hardness at \(q(2,1)\) on looped circle graphs even with supplied framed chord representation, and extends along this line at fixed rational \(X\ne1\); we credit that stronger different restriction. We assert no first proof of this line's hardness.

## 6. The isolated easy points

The classical loopless formula at the vertex-nullity point \(q_N(G;-1)\) was established in early work by Aigner–van der Holst and Balister–Bollobás–Cutler–Peabody. Here both isolated values have short affine-system evaluations for arbitrary symmetric binary adjacency, allowing loops.

Let \(A=A_G\), \(n=|V|\), \(\delta=\operatorname{diag}A\), and \(1=\boldsymbol1\). For \(q(0,-1)\), the subset summand is \((-1)^{|S|}2^{\operatorname{null}A[S]}\). Write the power of 2 as the number of kernel vectors; extend them by zero off \(S\). For a fixed \(x\in\mathbb F_2^n\), its support \(T\) must lie in \(S\), and \(S\) must lie in the zero set \(Z=\{i:(Ax)_i=0\}\). The alternating subset sum over \(T\subseteq S\subseteq Z\) vanishes unless \(T=Z\), when it equals \((-1)^{|T|}\). This gives
\[
q(G;0,-1)=\sum_{(A+I)x=1}(-1)^{1^\top x}.
\tag{6.1}
\]

For the other point we need a binary symmetric-matrix identity. If \(D\) is symmetric with diagonal \(d\), then \(d\in\operatorname{im}D\): for each \(z\in\ker D\), \(d^\top z=z^\top Dz=0\). For every solution \(Dy=d\), \(d^\top y\equiv r(D)\pmod2\). To check it, split by congruence into one-dimensional blocks \([1]\), two-dimensional alternating invertible blocks, and zero blocks. This is achieved by a nonzero diagonal pivot whenever available, otherwise by an off-diagonal alternating pivot. The diagonal vector transforms under congruence by the same transpose as the right-hand side, since in characteristic two the diagonal quadratic form is linear. Each one-dimensional block contributes one, each alternating block zero, giving the asserted parity. Hence
\[
(-1)^{r(D)}2^{\operatorname{null}D}=\sum_{Dy=d}(-1)^{d^\top y}.
\]
At \(q(2,-1)\), the subset sign is \((-1)^{|S|+r(A[S])}\). Apply this identity and again extend every solution to zero off \(S\). The allowable sets satisfy \(T\subseteq S\subseteq Z\) with \(Z=\{i:(Ax)_i=\delta_i\}\); the sign apart from \((-1)^{|S|}\) is fixed as \((-1)^{\delta^\top x}\). Cancellation again forces \(T=Z\), now \((A+I)x=1+\delta\). Thus
\[
q(G;2,-1)=\sum_{(A+I)x=1+\delta}(-1)^{(1+\delta)^\top x}.
\tag{6.2}
\]
Both signed sums are elementary affine-linear computations: if no solution, zero; otherwise write \(x=x_0+z\) with \(z\) in the homogeneous kernel. If the sign functional is nonzero on that kernel the sum cancels in pairs, and otherwise the value is the fixed sign times \(2^{\dim\ker(A+I)}\). The standard loopless formula is recovered when the two sums coincide. This proves tractability of both points and completes Theorem 1.

### Source correction concerning the four-cycle

The expanded arXiv version of Bläser–Hoffmann gives \(p_4=1+3\xi+\xi^2+2t\xi^2+t\xi^3,\ q_4=\xi^2+2t\xi^3+t\xi^4\). This cannot hold even for an isolated old unlooped root: at \(\xi^1\) the sum \(p_4+q_4\) has coefficient 3 although the resulting four-vertex graph has coefficient 4. The exact rooted four-cycle calculation gives
\[
p_4=1+3\xi+(1+4t)\xi^2+2t\xi^3,\qquad
q_4=\xi+\xi^2+2t\xi^3+t\xi^4.
\]
Indeed write the three private vertices as \(a,b,c\), with root adjacent to \(a,c\). Root absent contributes the private path polynomial; singleton \(a,c\) selections with root give \(2t\xi^2\) in the absent coefficient, the pair \(\{a,c\}\) with root gives \(t\xi^3\) there, and the other selected configurations retain the root with the weights in \(q_4\). At \(\xi=-2\), these exact expressions give \(p_4=-1,q_4=2\), not the advertised shift to \(-4\). In the printed STACS version (DOI 10.4230/LIPIcs.STACS.2008.1337), Proposition 4.8 and Theorem 4.9(2) exclude the additional point \((1/2,-2)\) on the \(\xi=-2\) line, unlike the corresponding arXiv summary; our exact result does not rely on that reduction or the original classification of the isolated points. This is why the separate rooted path and adjacent-pair calculations above are included. The two isolated easy points must be retained regardless of the original edition.

## 7. Complexity and references

At fixed algebraic parameters, all operations are in a fixed number field. Values of graphs of polynomial size have polynomial binary length, since powers have exponents at most the graph size and there are at most \(2^N\) terms. The interpolation grid has a polynomial number of points because the number of classes is fixed. Its entries (including \(5^\alpha2^\gamma\) raised to polynomial powers) have polynomial height; rational-coordinate linear algebra or standard fixed-field elimination has polynomial bit complexity. Each gadget construction has polynomial size even with complete adjacency between blocks. The reduction uses exact oracle evaluations, not approximate numerical interpolation. #P-hardness of graph Tutte evaluation at the chosen point and of the two-terminal edge-subset count are ordinary Turing hardness. This closes the stated fixed-algebraic-point classification, not an approximation classification.

Primary sources:
- M. Bläser and C. Hoffmann, *On the Complexity of the Interlace Polynomial*, STACS 2008, pp. 97–108, DOI https://doi.org/10.4230/LIPIcs.STACS.2008.1337; expanded arXiv https://arxiv.org/abs/0707.4565 (Theorems 3.3, 3.5, 3.7, 4.9, 4.11).
- F. Jaeger, D. L. Vertigan, D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Phil. Soc. 108 (1990), 35–53, https://doi.org/10.1017/S0305004100068936.
- L. G. Valiant, *The Complexity of Enumeration and Reliability Problems*, SIAM J. Comput. 8 (1979), 410–421, https://doi.org/10.1137/0208032, actual PDF https://www.math.cmu.edu/~af1p/Teaching/MCC17/Papers/enumerate.pdf.
- C. Knapp and S. Noble, *The Complexity of the Greedoid Tutte Polynomial*, EJC 32(3) (2025), #P3.3, https://doi.org/10.37236/11718, Appendix on represented binary-matroid bases; earlier announcement of Vertigan credited there.
- W. Whistler, *Counting spanning quasi-trees of ribbon graphs: determinants and #P-completeness*, arXiv:2607.19713v2, https://arxiv.org/abs/2607.19713.
- M. Aigner and H. van der Holst, *Interlace polynomials*, Linear Algebra Appl. 377 (2004), 11–30, https://doi.org/10.1016/j.laa.2003.06.010; early proof of the power-of-two evaluation of the vertex-nullity polynomial at \(-1\).

- P. Balister, B. Bollobás, J. Cutler, L. Pebody, *The Interlace Polynomial of Graphs at −1*, European Journal of Combinatorics 23(7) (2002), https://www.memphis.edu/msci/people/pbalistr/interlace.pdf, Theorem 1. The familiar loopless signed power-of-two formula is prior; Section 6 simply supplies the two required affine evaluation formulas, including loops.

## Reproduction and scope check

The standalone exact integer diagnostic `InterlacePolynomialDiagnostic.js` checks 41,175 private-rank proxy cases, all eight private module subsets, 14 whole-module substitutions, 1,099 pairs of isolated affine evaluations, 704 rooted rank identities (including the corrected square), and 682 incidence-reliability rank signs. Running `node InterlacePolynomialDiagnostic.js` returned PASS. These finite diagnostics supplement, rather than replace, the complete proofs.

Current-source screening included the original STACS printed Theorems 4.9 and 4.12, the expanded arXiv edition Theorems 4.9 and 4.11, Hoffmann's later thesis, Knapp–Noble Theorem 55, Whistler's recent line result, and current searches for exact remaining point complexity, including the adjacent 2026 interlace-polynomial conjecture paper arXiv:2612.28130 (different question). Broad existing repository search found no matching theorem; raw World Research State (14,045 records) and AIRR (5,188 records) title/metadata queries for interlace, authors/source IDs, rank/nullity, and binary-matroid bases yielded no match. The novel scope is the exact remaining-line classification and complex algebraic extension, not the already-known \(Y=1\) hardness or classical loopless evaluations. Independent mathematical cold reviews reconstructed the complete argument.
