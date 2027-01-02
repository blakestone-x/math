# The sharp constant-two barrier for graph-generated covers of the ternary cube

2 January 2027. Complete mathematical proof.

## 1. Statement and what is not claimed

Let \(G=(V,E)\) be any simple graph on \(n\) vertices, with adjacency matrix \(M\) over \(\mathbb F_2\). An even vertex set \(S\subseteq V\) is one for which every vertex of the induced graph \(G[S]\) has even degree, including the empty set. Write \(e(G)\) for the number of such sets. For a cut \(A\subset V\) put
\[
 r_G(A)=\operatorname{rank}_{\mathbb F_2}M_{A^c,A},\qquad
 L_n=\sum_{j=0}^n\binom nj2^{-\min(j,n-j)}.
\]
Kuang and Wang's *Covering the ternary cube by binary subcubes*, arXiv:2608.13252v1 (August 13 2026), actual §2 Lemmas 2.1–2.2 and §3 Theorem 1.2, construct from every \(G\) exactly \(e(G)\) binary subcubes covering \(\mathbb F_3^n\). Their upper bound \(e(G)\le 2(3/2)^n-1\) for some graph follows by averaging over the uniform random graph, establishing the order asked by Imre Leader. They leave the exact constant \(C_3=\lim_n f(n)/(3/2)^n\) for arbitrary covers open between 1.62227 and 2 (actual §4–5). We prove that this particular graph construction cannot improve that asymptotic constant. We do not assert the unrestricted value \(C_3=2\).

**Theorem 1 (cut-rank identity and intrinsic barrier).** For every simple graph,
\[
 e(G)=\sum_{A\subseteq V}2^{-r_G(A)}\ge L_n. \tag{1}
\]
Equality in the lower bound holds if and only if every cut has the maximum possible rank \(\min(|A|,n-|A|)\). In particular
\[
 L_n\le \min_{|V(G)|=n}e(G)\le 2(3/2)^n-1,\qquad
 \lim_{n\to\infty}\frac{\min_G e(G)}{(3/2)^n}=2. \tag{2}
\]
The explicit lower bound has the finite asymptotic correction
\[
 2(3/2)^n-L_n\sim
 \begin{cases}
  3\sqrt{2/(\pi n)}\,2^{n/2},&n\text{ even},\\
  2\sqrt2\sqrt{2/(\pi n)}\,2^{n/2},&n\text{ odd}.
 \end{cases} \tag{3}
\]
The correction in (3) is for the universal lower bound \(L_n\), not an assertion that the actual minimum achieves it.

**Theorem 2 (irredundancy and exact multiplicity).** Every graph-generated cover of Kuang–Wang is inclusion-minimal: each of its boxes has a point covered by that box alone. Furthermore the number of boxes covering a target \(x\in\mathbb F_3^n\) is a power of two,
\[
 m_G(x)=2^{\operatorname{null}_{\mathbb F_2}(M[Y]+I_B)},\qquad
 Y=\{v:x_v\ne0\},\quad B=\{v:x_v=2\}, \tag{4}
\]
where \(I_B\) is the diagonal indicator on \(Y\). Thus its entire multiplicity distribution is given by the global interlace polynomial
\[
 Q(G;z)=\sum_{B\subseteq Y\subseteq V}(z-2)^{\operatorname{null}(M[Y]+I_B)}. \tag{5}
\]
Specifically, for any real \(p\), \(\sum_x m_G(x)^p=Q(G;2+2^p)\). The coefficient of \((z-2)^j\) counts targets covered by exactly \(2^j\) boxes. In particular the irredundancy means the barrier (2) cannot be bypassed merely by selecting a subfamily of the boxes coming from a single graph.

## 2. The cut-rank identity

For \(T\subseteq V\), let \(\operatorname{Odd}(T)\) be the set of vertices with an odd number of neighbors in \(T\), and put \(w(T)=|T\cup\operatorname{Odd}(T)|\). The elementary parity indicator for a set \(S\) gives
\[
 \begin{aligned}
 e(G)
 &=\sum_{S\subseteq V}2^{-|S|}
             \prod_{v\in S}(1+(-1)^{d_S(v)})\\
 &=\sum_{T,U\subseteq V:T\cap U=\varnothing}
      2^{-|T|-|U|}(-1)^{e_G(T,U)}.
 \end{aligned} \tag{6}
\]
Indeed in expanding the product choose \(T\subseteq S\) and then \(U=S\setminus T\). The sign is \((-1)^{\sum_{v\in T}d_S(v)}\); edges inside \(T\) are counted twice, leaving only the number of edges from \(T\) to \(U\). Here \(e_G(T,U)\) denotes that crossing-edge count, not the number \(e(G)\).

For fixed \(T\), the sum over \(U\subseteq V\setminus T\) factors. Every vertex outside \(T\) contributes \(1+(-1)^{d_T(v)}/2\), namely \(3/2\) or \(1/2\). If \(j=|\operatorname{Odd}(T)\setminus T|\), its contribution after including \(2^{-|T|}\) is
\[
 2^{-|T|}(3/2)^{n-|T|-j}(1/2)^j=(3/2)^n3^{-w(T)}.
\]
Thus
\[
 e(G)=(3/2)^n\sum_{T\subseteq V}3^{-w(T)}. \tag{7}
\]
Take a random subset \(A\) consisting of each vertex independently with probability \(1/3\). Then \(3^{-w(T)}\) is precisely the probability of \(T\cup\operatorname{Odd}(T)\subseteq A\). This event imposes \(T\subseteq A\) and \(M_{A^c,A}\mathbf1_T=0\) over \(\mathbb F_2\). The number of such \(T\) for fixed \(A\) is \(2^{|A|-r_G(A)}\). By finite summation,
\[
 e(G)=(3/2)^n\mathbb E_A 2^{|A|-r_G(A)}
      =\sum_{A\subseteq V}2^{-r_G(A)}.
\]
The last equality uses the precise probability \((1/3)^{|A|}(2/3)^{n-|A|}\). This proves (1). The cut has rank at most the smaller number of rows and columns, giving \(L_n\); since each summand is individually bounded below, equality holds exactly when every cut has maximum rank.

## 3. Sharp asymptotic barrier and finite correction

For a random graph with independent fair edges, each fixed nonempty \(S\), \(|S|=s\), is even with probability \(2^{-(s-1)}\): the edge-degree parity map on the complete graph on \(s\) labels is onto the even-weight vectors (each pair of vertices is the boundary of an edge and these pairs span), and its image has rank \(s-1\). For \(s=1\) the rank is zero and the statement still holds. Thus
\[
 \mathbb E_G e(G)=1+\sum_{s=1}^n\binom ns2^{-(s-1)}
               =2(3/2)^n-1.
\]
This is the already established Kuang–Wang averaging argument, included only for the matching upper bound.

Let \(X\sim\operatorname{Bin}(n,1/3)\), so that
\(\binom nj2^{-j}=(3/2)^n\mathbb P(X=j)\).
By cut symmetry,
\[
 \frac{L_n}{(3/2)^n}=
 \begin{cases}
  2\mathbb P(X<n/2)+\mathbb P(X=n/2), & n\ {\rm even},\\
  2\mathbb P(X<n/2), & n\ {\rm odd}.
 \end{cases}
\]
The probability \(X\ge n/2\) tends to zero exponentially, either by the binomial Chernoff bound or by the tail ratio computation below. This proves (2). More precisely put \(b_j=\binom nj2^{-j}\). For \(j\ge\lceil n/2\rceil\) the ratio
\[
 b_{j+1}/b_j=(n-j)/(2(j+1))\le1/2
\]
tends to \(1/2\) at each fixed offset from \(n/2\). For even \(n=2m\),
\[
 2(3/2)^n-L_n=b_m+2\sum_{j>m}b_j\sim3b_m.
\]
For odd \(n=2m+1\) the deficit is \(2\sum_{j\ge m+1}b_j\sim4b_{m+1}\). Both asymptotics follow by dominated convergence on the geometric tail after dividing by the boundary term. Stirling's formula gives \(b_m\sim\sqrt{2/(\pi n)}2^{n/2}\) in the even case and \(b_{m+1}\sim2^{-1/2}\sqrt{2/(\pi n)}2^{n/2}\) in the odd case. This gives (3), including the parity constants. The ratio squeezed by (2) therefore differs from two by at most \(O((2\sqrt2/3)^n/\sqrt n)\); it is not necessary to assume the existence of a graph attaining all cut bounds.

## 4. Exact multiplicities and private points

For each even set \(S\), define its center as in Kuang–Wang:
\[
 a_v(S)=
 \begin{cases}
 0,&v\in S,\\
 1,&v\notin S,\ d_S(v)\ {\rm odd},\\
 2,&v\notin S,\ d_S(v)\ {\rm even}.
 \end{cases}
\]
Its box consists of the targets differing from \(a(S)\) in every coordinate. Fix any target \(x\), and define \(Y,B\) as in (4). Such a box contains \(x\) if and only if \(S\subseteq Y\) and the vector \(s=\mathbf 1_S\) satisfies over \(\mathbb F_2\)
\[
 (M[Y]+I_B)s=\mathbf1_B. \tag{8}
\]
For \(v\notin Y\), one must have \(v\notin S\), and the outside center is automatically 1 or 2. For \(v\in Y\setminus B\), a vertex in \(S\) has even induced degree and if outside it must have center 2: both require \(d_S(v)=0\bmod2\). For \(v\in B\), membership in \(S\) again gives even degree and nonmembership requires center 1, so \(d_S(v)+s_v=1\bmod2\). Conversely these conditions imply both evenness of every \(v\in S\) and box containment. This is an if-and-only-if form of the parity argument in their Lemmas 2.1–2.2.

The system is always solvable: if \(z\) lies in the kernel of the symmetric matrix \(M[Y]+I_B\), then multiplying by \(z^T\) gives
\[
 0=z^T M[Y]z+z^T I_Bz=\sum_{v\in B}z_v=z^T\mathbf1_B,
\]
since \(M[Y]\) is alternating and \(z_v^2=z_v\). Hence the right side is perpendicular to the kernel and belongs to the image. The solution space is an affine translate of the kernel and has cardinality \(2^{\operatorname{null}}\). The center map is injective because its zero coordinates recover \(S\); consequently solution counts are exactly box multiplicities. This proves (4), including the empty \(Y\) convention, and establishes (5) by the bijection \(x\leftrightarrow(B\subseteq Y)\). The classical global interlace polynomial is exactly the sum in (5) (Aigner and van der Holst, 2004, see [2,3]); its already known evaluation \(Q(G;4)=2^n e(G)\) can also be recovered from (4) by counting all box-target incidences. The present refinement is the full multiplicity interpretation and the graph-cover barrier, not the first polynomial evaluation.

To show irredundancy, let \(S\) be any even set. There is a subset \(B\subseteq S\) for which \(M[S]+I_B\) is nonsingular. One elementary proof is that the polynomial
\(\det(M[S]+\operatorname{diag}(b_v:v\in S))\) is multilinear in the variables \(b_v\) and has coefficient one on the full monomial \(\prod_{v\in S}b_v\). Nonzero multilinear polynomials over \(\mathbb F_2\) cannot vanish on the entire Boolean cube: by splitting in the last variable, an induction shows that vanishing at both 0 and 1 forces both coefficient polynomials to vanish. Therefore some binary diagonal gives determinant one. This also works for \(S=\varnothing\), when the empty determinant is one.

Choose target \(x_v=0\) for \(v\notin S\), \(x_v=2\) for \(v\in B\), and \(x_v=1\) on \(S\setminus B\). Then \(Y=S\), and \(\mathbf1_S\) is a solution of (8) since the induced graph on \(S\) is even. By invertibility it is the unique solution. Thus \(x\) is private to this box. No box can be deleted while retaining a cover, proving Theorem 2.

## 5. Coding/entanglement interpretation

For a graph state
\[
 |G\rangle=2^{-n/2}\sum_{x\in\mathbb F_2^V}(-1)^{\sum_{\{i,j\}\in E}x_ix_j}|x\rangle,
\]
let \(\rho_A\) be its reduced density on the qubits indexed by \(A\). The standard bipartite graph-state spectrum, cf. Hein–Eisert–Briegel (2004), yields \(\operatorname{Tr}\rho_A^2=2^{-r_G(A)}\). For completeness remove the within-side quadratic phases by diagonal unitaries and write the remaining coefficient phase as \((-1)^{x_{A^c}^T M_{A^c,A}x_A}\). Tracing over \(A^c\), the entries of the reduced matrix are \(2^{-|A|}\) precisely when \(M_{A^c,A}(x_A+x_A')=0\), by binary character orthogonality. On each coset of the kernel we have an all-one block of size \(2^{|A|-r_G(A)}\) multiplied by \(2^{-|A|}\). The nonzero eigenvalues are all \(2^{-r_G(A)}\) with multiplicity \(2^{r_G(A)}\), giving the claimed purity. Combining with (1) gives the exact bridge
\[
 e(G)=\sum_{A\subseteq V}\operatorname{Tr}\rho_A^2.
\]
The same lower bound \(L_n\) holds for the sum of reduced purities of every pure \(n\)-qubit state: the reduced matrix has rank at most \(2^{\min(|A|,n-|A|)}\) and trace one, so Cauchy–Schwarz on the eigenvalues yields the bound termwise. Equality requires exactly the maximally mixed reduced states on all subsets of size at most \(n/2\), the standard absolutely maximally entangled (AME) condition. For graph states this is exactly the maximum cut-rank condition in Theorem 1. We make no claim of a new quantum purity-rank inequality or first graph-state Schmidt-rank characterization; the new bridge uses parity counting to explain the sharp combinatorial obstruction.

## 6. Scope and references

[1] Peiru Kuang and Yan Wang, *Covering the ternary cube by binary subcubes*, arXiv:2608.13252v1, August 13 2026, https://arxiv.org/html/2608.13252v1 . Theorem 1.2 and Lemmas 2.1–2.2 give the graph family and upper bound. Their unrestricted exact constant \(C_3\), and their fixed larger alphabet existence problem in §5, are not solved here.

[2] Martin Aigner and Hein van der Holst, *Interlace polynomials*, Linear Algebra and its Applications 377 (2004), 11–30, DOI https://doi.org/10.1016/j.laa.2003.06.010 . Classical global interlace polynomial \(Q\) and Theorem 5 exact count \(Q(G;4)/2^n=e(G)\).

[3] Sang-il Oum, *Vertex-minors of graphs*, 2023 survey, §12 Theorems 12.6–12.8, https://dimag.ibs.re.kr/home/sangil/wp-content/uploads/sites/2/2023/04/2023vertexminors-survey.pdf (p.22). States the rank formula for the global interlace polynomial and explicitly attributes its Eulerian induced-subgraph evaluation to [2]. Local equivalence invariance of the even-set count is established and not claimed as new.

[4] Marc Hein, Jens Eisert and Hans J. Briegel, *Multiparty entanglement in graph states*, Phys. Rev. A 69, 062311 (2004), arXiv:quant-ph/0307130, actual p.7 bipartite Schmidt-rank calculation, https://arxiv.org/pdf/quant-ph/0307130#page=7 . This is the standard graph-state cut-rank antecedent; our direct purity calculation is supplied to make the application self-contained.

No universal lower bound \(f(n)\ge(2-o(1))(3/2)^n\) for arbitrary ternary covers is asserted. The rigorous obstruction is specifically any complete Kuang–Wang graph-generated family, its coordinate relabelings, and any subfamily (which cannot be a proper cover), together with the exact cut-rank and multiplicity formulas.

Current adjacent antecedent: *Exact Quantum Boolean and Bohr Radii ... Purity-Weight-Enumerator Law*, AIRR record ARR-2026-5K98PSN11S9CCTYE, version 1 dated December 8, 2026, https://airr.science/ . The catalogue abstract states an exact purity weight-enumerator identity for arbitrary pure states; this is adjacent to the graph-state purity calculation in §5, not a new quantum identity claimed here. The ternary cube cover barrier and private-box statement concern the combinatorial construction of [1].


## Independent verification receipt

Root, combinatorics, and discovery independently cold-reconstructed the exact parity and cut-rank formulas, lower bound and parity correction, affine solvability and private target for every box, and reduced-state purity interpretation: all HARD, no gap. The mathematical core (13,159 bytes) was unchanged by the adjacent AIRR credit; root audited the complete 13,668-byte source. Two separately designed native claim-only searches at 15:46 UTC examined the live AIRR catalogue (5,402 records) and WRS last complete accessible snapshot (14,045 records; native live index returned 403), with direct current primary searches and the exact Kuang–Wang source. Scoped GREEN for this graph-generated family barrier and irredundancy, not for the unrestricted ternary-cover conjecture or for the classical interlace and purity identities.
