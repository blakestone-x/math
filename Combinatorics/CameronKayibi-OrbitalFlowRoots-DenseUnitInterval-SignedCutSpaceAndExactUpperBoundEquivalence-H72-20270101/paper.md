# Orbital flow roots are dense in the unit interval: an elementary abelian cut-space construction

January 1, 2027. Candidate for independent review.

## Abstract

We give an affirmative answer to the second part of Peter Cameron's Problem 72: real univariate orbital flow roots are dense in \([0,1]\). In fact a two-parameter family of simple, planar, bipartite, 2-connected graphs suffices, with an elementary abelian 2-group fixing two vertices. Each member has an explicitly characterized, unique simple root in \((0,1)\). We express its orbital polynomial in terms of a signed binary cut-space weight enumerator and evaluate that enumerator by a two-terminal transfer matrix. Ratios of two path multiplicities then yield a dense family of roots with an elementary monotone formula. We also give an exact reduction of the first part of Problem 72 to the ordinary real flow-root upper-bound problem: the nonzero univariate orbital flow polynomial is an average of ordinary quotient flow polynomials, with zero terms for orientation obstructions. This shows that the universal upper bound, if finite, is exactly the ordinary one. The ordinary universal upper-bound question is not resolved here.

## 1. Source and statements

For a finite graph \(\Gamma\), an orientation of its edges and a finite abelian group \(A\), a nowhere-zero \(A\)-flow assigns a nonzero element of \(A\) to every oriented edge with conservation at each vertex. Changing the chosen orientation changes the corresponding sign convention, not the number of flows. Let \(G\) be a group of graph automorphisms, acting naturally on flows. The univariate orbital flow polynomial \(OF_{\Gamma,G}(z)\) is the polynomial which at positive integers \(k\) coprime to \(|G|\) gives the number of \(G\)-orbits on nowhere-zero \(A\)-flows for any abelian group of order \(k\). This is specifically the univariate specialization in Cameron–Kayibi [CK, §3.1], not an assertion about the dependence on the group structure for other orders. A polynomial is uniquely determined by these infinitely many evaluations.

The actual author list [C], Problem 72, asks both whether these real roots have a universal upper bound and whether they are dense in the interval \([0,1]\). Cameron–Kayibi [CK, Theorem 3.1 and following remarks, actual pp.8–9] establish density on the negative real half-line, using dipoles with parallel edges and subsequent subdivision to simple planar graphs. Their construction gives only reciprocal-integer limit points inside \([0,1]\), as explicitly stated in the source.

**Theorem 1 (density with restricted graphs and groups).** For every positive pair of integers \(a,b\) with \(a<b\) and \(a+b\) odd, there is a simple 2-connected planar bipartite graph \(\Gamma_{a,b}\), with an elementary abelian 2-group \(G_{a,b}\) of automorphisms, whose univariate orbital flow polynomial has exactly one real root \(\kappa_{a,b}\) in \((0,1)\), and that root is simple. It is given by
\[
 \kappa_{a,b}=\frac{2q}{1+q},\qquad
 \frac{\operatorname{arctanh}(q^3)}
      {\operatorname{arctanh}(q^2)}=\frac ab,\quad 0<q<1. \tag{1}
\]
The ratio on the left is a strictly increasing continuous bijection from \((0,1)\) to \((0,1)\). In particular these roots are dense in \([0,1]\), answering Problem 72(2), already within this restricted family.

One can choose \(\Gamma_{a,b}=K_{2,\,2(2a+3b)}\), and \(G_{a,b}\) fixes both vertices in the first bipartition part. Alternatively use length-three paths in place of its length-two paths; the roots are unchanged and the group then consists of even permutations of the vertices. No even-edge-permutation assumption is made.

**Theorem 2 (universal upper-bound equivalence).** The supremum of real roots of nonzero univariate orbital flow polynomials equals the supremum of real roots of nonzero ordinary flow polynomials, allowing \(+\infty\) in both cases. The assertion is also valid if the original graphs for the orbital supremum, and those for the ordinary supremum, are required to be simple and connected. In particular Problem 72(1) is equivalent to the ordinary real flow-root universal upper-bound question, not a new stronger bound. Section 5 proves this reduction independently of Theorem 1.

We exclude identically zero polynomials, such as those from graphs with bridges, from all discussions of root sets. This is the same meaningful convention as the ordinary flow-root problem.

## 2. A cycle-count formula for orbital flows on parallel paths

Take \(N\ge2\) internally disjoint paths between two vertices \(s,t\), each oriented consistently from \(s\) to \(t\) and with all paths of the same length. Conservation at internal degree-two vertices means each path has one constant flow variable. Thus the flows are precisely
\[
       (x_1,\ldots,x_N)\in(A\setminus\{0\})^N,\qquad
                    \sum_{i=1}^N x_i=0. \tag{2}
\]
This holds on the simple length-two-path graph \(K_{2,N}\), as well as on the dipole of \(N\) parallel edges. Any permutation of paths induces a graph automorphism preserving the oriented path labels in (2).

Let \(G\) be a path-permutation group of 2-power order and \(k=|A|\) odd. Fix \(g\in G\) and write \(c(g)\) for its number of cycles on the paths. A fixed flow has one nonzero variable per cycle, the conservation equation containing the variable multiplied by the cycle length. Each cycle length divides the order of \(g\), and hence is a power of two; multiplication by that length is an automorphism of the odd-order group \(A\). Rescaling each variable independently gives exactly the count of solutions of (2) with \(c(g)\) variables instead of \(N\).

For \(c\ge1\), this ordinary count is, by a simple recurrence,
\[
       F_c(k)=\frac{(k-1)^c+(k-1)(-1)^c}{k}. \tag{3}
\]
For detail, \(F_1(k)=0\); to append the last nonzero variable to a \((c-1)\)-tuple, its value is forced by conservation and is nonzero precisely when the previous sum is nonzero. Hence \(F_c(k)=(k-1)^{c-1}-F_{c-1}(k)\), giving (3). Its numerator vanishes at \(k=0\), so (3) is a polynomial. It counts flows for every finite abelian group of order \(k\).

Define the normalized cycle polynomial \(Z_G(z)=|G|^{-1}\sum_{g\in G}z^{c(g)}\). Burnside's lemma and (3), then polynomial equality from all odd orders, give the exact orbital flow polynomial
\[
              OF_{\Gamma,G}(k)=
              \frac{Z_G(k-1)+(k-1)Z_G(-1)}{k}. \tag{4}
\]
This equation uses cycle counts on the paths; subdividing all dipole edges any fixed positive number of times preserves these path variables and the group action. In particular formula (4) applies without needing parallel edges in the final graph.

## 3. Cut space and signed two-terminal transfer

Let \(H\) be any connected auxiliary simple graph with \(E\ge1\) edges, having exactly two vertices \(u,v\) of odd degree. Create \(N=2E\) paths in the preceding construction, grouped as one pair of paths for each edge of \(H\). For a vector \(s=(s_w)_{w\in V(H)}\) of signs \(s_w=\pm1\), let \(g_s\) independently interchange the two paths corresponding to the edge \(\{i,j\}\) exactly when \(s_i\ne s_j\). The set of all \(g_s\) is a subgroup: composition multiplies the signs at each vertex, and the edge-cut indicators add mod two. Its kernel on sign vectors is the simultaneous full sign flip since \(H\) is connected. Thus
\[
       G\cong C_2^{\,|V(H)|-1}.
\]
Write \(w(s)\) for the number of edges in the cut, i.e. those with unequal endpoint signs. The permutation is a product of \(w(s)\) disjoint transpositions on the \(2E\) paths. Hence
\[
 c(g_s)=2E-w(s),\qquad
 (-1)^{c(g_s)}=(-1)^{w(s)}
             =\prod_{\{i,j\}\in E(H)}s_i s_j=s_u s_v. \tag{5}
\]
The last equality uses exactly the two odd-degree vertices. This sign is a nontrivial character on the cut group (flip just one of the odd-degree vertices), so \(Z_G(-1)=0\). Formula (4) reduces to
\[
                  OF_{\Gamma,G}(k)=\frac{Z_G(k-1)}{k}. \tag{6}
\]
This is a polynomial, since \(Z_G(-1)=0\).

For \(k\in(0,1)\), put \(x=1-k\in(0,1)\). By (5) and the two-to-one sign representation of \(G\),
\[
 \begin{split}
 Z_G(-x)
 &=2^{-|V(H)|}\sum_s (-1)^{w(s)}x^{2E-w(s)}\\
 &=2^{-|V(H)|} x^E
     \sum_s s_u s_v \prod_{\{i,j\}\in E(H)} M_{s_i,s_j}(x),
 \qquad
 M(x)=\begin{pmatrix}x&1\\1&x\end{pmatrix}. \tag{7}
 \end{split}
\]
Here \(M_{\epsilon,\epsilon}=x\) and \(M_{\epsilon,-\epsilon}=1\): the product supplies \(x^{E-w(s)}\), and all factors outside the sum are positive. This is just a signed finite transfer-matrix sum; it is also the numerator of the usual two-spin correlation in an antiferromagnetic Ising model on \(H\). No statistical-mechanics theorem is assumed.

Put
\[
      q=\frac{1-x}{1+x}=\frac{k}{2-k},\qquad t=-q.
\]
The eigenvalues of \(M(x)\) are \(1+x\) and \(x-1\), with eigenvectors \((1,1)\) and \((1,-1)\). For a path of \(L\) edges in \(H\), summing over all interior signs conditional on its endpoint signs gives
\[
   (M(x)^L)_{\epsilon,\eta}
     =\frac{(1+x)^L}{2}(1+\epsilon\eta\, t^L).
                                                               \tag{8}
\]
This is exact matrix diagonalization.

Now choose \(H=H_{a,b}\) consisting of \(a\) paths of length two and \(b\) paths of length three between \(u,v\), all internally vertex-disjoint. It is a simple connected graph with \(E=2a+3b\). Its internal vertices have degree two and its two terminals have odd degree \(a+b\), precisely as required by (5). For given terminal signs, the path sums in (8) multiply independently. The sum in (7) is consequently a strictly positive factor times
\[
           (1+q^2)^a(1-q^3)^b
              -(1-q^2)^a(1+q^3)^b . \tag{9}
\]
Indeed there are two assignments with \(s_u s_v=1\) and two with \(s_u s_v=-1\), and the sign insertion in (7) subtracts the second pair of weights. The common factor is \(2(1+x)^E 2^{-(a+b)}\). Since \(0<q<1\), all the displayed individual factors before subtraction are positive. Thus (9) vanishes if and only if
\[
   a\log\frac{1+q^2}{1-q^2}
      =b\log\frac{1+q^3}{1-q^3},
\]
which is the equation in (1). The construction graph for the flow polynomial is the parallel-path graph \(\Gamma_{a,b}\) from (2), not the auxiliary sign graph \(H_{a,b}\). This distinction also ensures simplicity and planarity of the final graph regardless of other possible auxiliary graphs.

## 4. Monotonicity, density, simplicity, and one small certificate

Let \(A(q)=\operatorname{arctanh}(q^3)\), \(B(q)=\operatorname{arctanh}(q^2)\). Their derivatives are strictly positive for \(q\in(0,1)\), and
\[
     \frac{A'(q)}{B'(q)}
        =\frac{3}{2}\frac{q(1+q^2)}{1+q^2+q^4}.
\]
The derivative of the last rational fraction has the sign of
\[
 (1+3q^2)(1+q^2+q^4)-(q+q^3)(2q+4q^3)
 =1+2q^2-2q^4-q^6=(1-q^2)(1+3q^2+q^4)>0.
\]
As \(A(0)=B(0)=0\), the ratio \(A(q)/B(q)\) is the weighted average over \(0\le y\le q\) of \(A'(y)/B'(y)\), with positive weight \(B'(y)\,dy\). For \(q>0\) it is strictly smaller than \(A'(q)/B'(q)\), proving that its derivative is strictly positive. As \(q\downarrow0\), the ratio is asymptotic to \(q\), hence tends to zero. As \(q\uparrow1\), the logarithmic divergence of both functions has the same leading term \(-\tfrac12\log(1-q)\); their ratio tends to one. This establishes the asserted bijection.

For every positive \(a<b\) the equation \(A(q)/B(q)=a/b\) has exactly one solution. At that point the derivative of \(aB(q)-bA(q)=B(q)(a-bA(q)/B(q))\) is nonzero. Equation (9) is a positive nonzero analytic factor times \(\exp(2aB(q)-2bA(q))-1\), so its zero is simple. All other prefactors in (6)–(8) are strictly positive for \(0<k<1\), and \(q=k/(2-k)\) is an increasing analytic bijection with positive derivative. Therefore the zero of the orbital polynomial is unique and simple in this interval.

The fractions \(a/b\in(0,1)\) with \(a+b\) odd are dense. For example take even \(b\to\infty\) and choose odd \(a\) within distance at most one of \(rb\) for a given \(0<r<1\); eventually \(0<a<b\) and the ratio tends to \(r\). Since the inverse of the strictly increasing continuous function \(A/B\) is continuous, the roots (1) are dense in \((0,1)\) and have both endpoints as limit points. The resulting simple graphs \(K_{2,2E}\) are planar, bipartite and 2-connected because \(2E\ge2\). If all paths instead have length three, the resulting graph retains these properties (for bipartiteness color the two endpoints oppositely); each path-pair interchange becomes two disjoint transpositions of interior vertices, so all elements of \(G\) are even on the vertex set. Flows and (4) are unchanged.

As a concrete example take \(a=1,b=2\). The auxiliary graph has paths \(0-2-1\), \(0-3-4-1\), \(0-5-6-1\), hence seven vertices and eight edges. The cut group has order \(64\). Its cut-size enumeration, fixing the sign at vertex 0 to \(+1\), is
\[
 \begin{array}{c|rrrrrrrrr}
 w&0&1&2&3&4&5&6&7&8\\\hline
 \#&1&0&7&18&15&12&9&2&0
 \end{array}
\]
as can be verified by enumerating the \(2^6\) remaining signs. Accordingly
\[
 64Z_G(z)=z^{16}+7z^{14}+18z^{13}+15z^{12}
                  +12z^{11}+9z^{10}+2z^9.
\]
At \(k=2/3\) and \(k=3/4\), respectively, the numerator \(64 Z_G(k-1)\), multiplied by \(3^{16}\) or \(4^{16}\), is \(64\) and \(-5391\). Thus the exact simple root lies strictly between \(2/3\) and \(3/4\), not at the reciprocal of an integer. The same follows directly from (9), which here reduces to \(2q^2(1-2q+q^6)\) and changes sign between \(q=1/2\) and \(q=3/5\). The supplementary exact JavaScript certificate CameronKayibi-OrbitalFlowRoots-ExactSmallCutAndFlowCertificate.js enumerates all 64 cuts, reproduces the integer signs, and independently enumerates all binary masks of 16 nonzero entries in \(\mathbb Z/3\mathbb Z\) to count flow orbits by least orbit representative. It returns PASS, with direct and Burnside counts both 2,208. This finite diagnostic is supplementary to the all-parameter proof.

## 5. The first historical question reduces exactly to the ordinary one

We give the quotient calculation for all finite graphs, permitting loops and multiple edges when the automorphism acts on the edge incidences. In particular the argument uniformly handles all simple input graphs.

For a fixed automorphism \(g\in G\), partition vertices and edges into orbits under \(\langle g\rangle\). An edge orbit may return to its starting unoriented edge with endpoints interchanged (for a loop, interchange of the two incidence ends). If it does, any \(g\)-fixed flow on that edge has value equal to its own negative. The automorphism then has even order, and every positive \(k\) coprime to \(|G|\) is odd. Multiplication by two is invertible on every abelian group of order \(k\), so such a flow value must be zero. There are no fixed nowhere-zero flows in this case.

Otherwise choose an orientation of one edge in each orbit and transport that orientation using \(g\). The absence of any orientation reversal on orbit return makes this consistent. This orientation is preserved by \(g\); choosing it merely changes coordinates of flows by possible sign inversions. Form a quotient multigraph \(Q_g\) whose vertices are vertex orbits and whose edges are edge orbits, with orientation and endpoints inherited as usual. Loop edges occur if the endpoints of an original edge belong to the same vertex orbit. Write \(d_i\) for the size of vertex orbit \(i\) and \(m_e\) for the size of edge orbit \(e\). These positive numbers divide the finite order of \(g\), and hence are units as multiplicative integers on \(A\).

Every fixed flow has one nonzero variable \(x_e\) per edge orbit. Each vertex in a given orbit receives the same signed total, because the transported orientation and variable assignment are invariant. For an edge orbit from vertex orbit \(i\) to another vertex orbit, precisely \(m_e/d_i\) of its oriented edge incidences leave a given vertex in \(i\): its \(m_e\) tails are partitioned uniformly over all \(d_i\) vertices by equivariance. Incoming edge orbits give the same count with the opposite sign. If both endpoints lie in \(i\), the numbers of incoming and outgoing incidences at any vertex of \(i\) are equal, so this quotient loop contributes zero to its conservation relation. Thus multiplying the original conservation law at one representative vertex in \(i\) by \(d_i\) gives exactly
\[
       \sum_{e\text{ out of }i}m_e x_e
          -\sum_{e\text{ into }i}m_e x_e=0.
\]
Since \(d_i\) acts invertibly, the multiplied conservation law is equivalent to the original one. Set \(y_e=m_e x_e\). This also acts bijectively on the nonzero choices of each edge variable, giving all and only the nowhere-zero flows of the ordinary quotient graph \(Q_g\). Therefore for every \(k\) coprime to \(|G|\), the number of flows fixed by \(g\) is exactly the ordinary flow count \(F_{Q_g}(k)\), or zero in the orientation-reversing case.

By Burnside and polynomial uniqueness,
\[
       OF_{\Gamma,G}(z)=\frac1{|G|}
           \sum_{\substack{g\in G\\ \text{no reversing edge orbit}}}
                      F_{Q_g}(z).                                 \tag{10}
\]
The identity contributes \(F_\Gamma\). This proves the promised exact average formula without appealing to the multivariate orbital polynomial. Some quotients may have bridges, in which case their ordinary polynomial vanishes identically. If the original graph has a bridge then all nowhere-zero flows are absent and its orbital polynomial is identically zero as well. In the nonzero case \(F_\Gamma\) is itself nonzero.

Recall that every nonzero ordinary flow polynomial is monic (including the graph with no edges, whose polynomial is 1). One direct verification for a bridgeless graph is the standard inclusion-exclusion formula
\[
  F_Q(z)=\sum_{S\subseteq E(Q)}(-1)^{|E(Q)\setminus S|}
                       z^{|S|-|V(Q)|+c(S)},
\]
where \(c(S)\) counts components in the spanning subgraph with edge set \(S\). The full edge set contributes the highest degree uniquely: deleting any edge of a bridgeless graph decreases the cycle-space dimension, and further deletions cannot increase it. If a bridge is present it must carry zero flow; this is the identically zero case. The formula itself follows by counting unconstrained flows on \(S\) using a spanning forest and applying inclusion-exclusion over the forbidden zero coordinates, and is valid equally for loops and multiple edges.

Let \(R\) be the supremum of the real roots of the nonzero ordinary flow polynomials. If \(R\) is finite, then at any real \(z>R\) every such polynomial is strictly positive by its positive leading coefficient and absence of zeros there. Formula (10), with at least the identity nonzero, implies every nonzero orbital polynomial is strictly positive at every real \(z>R\). Conversely ordinary flow polynomials are exactly the orbital ones for the trivial group, giving the reverse supremum inequality. The same argument works if \(R=+\infty\), since the trivial group transfers arbitrary large ordinary roots.

Finally the ordinary supremum need not include non-simple or disconnected graphs: replace each nonloop edge by a length-two path with a distinct new vertex and each loop by a length-three simple cycle through its incident vertex and distinct new interior vertices. The resulting graph is simple with exactly the same flows by conservation on the new degree-two vertices. For a disconnected graph the flow polynomial is the product of those of its components, and hence any real root already occurs in one nonzero component's polynomial. Consequently the ordinary supremum is unchanged by requiring simple and connected graphs. Equation (10) bounds all simple connected orbital inputs by the same supremum, while every such ordinary graph realized under the trivial group supplies the reverse inequality. This proves Theorem 2.

The reduction is an equivalence, not a solution of the ordinary conjecture. In particular it does not assert the formerly conjectured numerical bound four or five, both known false for ordinary real flow roots. No upper-bound conjecture is needed anywhere in the density argument.

## 6. References and precise scope

[C] Peter J. Cameron, *Problems*, actual historical Problem 72, https://cameroncounts.github.io/web/QM/oldprob.html . The two parts explicitly ask universal upper bound and density in \([0,1]\).

[CK] P. J. Cameron and K. K. Kayibi, *Orbital chromatic and flow roots*, Combinatorics, Probability and Computing **16** (2007), 401–407, DOI 10.1017/S0963548306008200, author preprint https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf#page=8 . Actual §3.1–3.2 pp.8–9 defines the same univariate specialization, states Theorem 3.1 on density in the negative real half-line, uses a dipole's ordinary polynomial (3) and explains the simple subdivision. Their following remark about accumulation only at reciprocals of positive integers in \([0,1]\) motivates Problem 72(2). These facts, the ordinary dipole count, and subdivision invariance are prior.

[CJR] P. J. Cameron, B. Jackson and J. Rudd, *Orbit-counting polynomials for graphs and codes*, Discrete Mathematics **308** (2008), 920–930, DOI 10.1016/j.disc.2007.07.108. Prior general multivariate orbit-count polynomial. We use its univariate coprime-order setting exactly as in [CK]; the direct Burnside/quotient proof above does not rely on any unresolved conjecture about the multivariate polynomial.

[CS] P. J. Cameron and J. Semeraro, *The cycle polynomial of a permutation group*, EJC **25**(1) (2018), #P1.14, https://arxiv.org/abs/1701.06954 . The cycle polynomial is prior, and our \(Z_G\) is its normalized version.

[JS] J. L. Jacobsen and J. Salas, *Is the five-flow conjecture almost false?*, JCTB **103** (2013), 532–565, https://arxiv.org/abs/1009.4062 . Ordinary real flow-root upper numerical conjectures already fail beyond five; we make no finite universal bound claim. The distinction between ordinary and orbital roots in our two conclusions is essential.

Current targeted source searches identify the above antecedents but no matching density on \((0,1)\) via the signed cut-space construction. Independent scoped current and raw prior searches found no matching interval-density or ordinary-bound-equivalence result in WRS (14,045 records), AIRR (5,212 records and 47 latest deltas), or the fresh own repository tree of 87,218 paths. These are scoped negative checks, not proof of absolute priority. The root and an independent prior-audit worker reconstructed the full proofs and quotient reduction without gap (HARD). The interval question is the complete part solved here; the ordinary upper-root-bound equivalence is a structural reduction only.
