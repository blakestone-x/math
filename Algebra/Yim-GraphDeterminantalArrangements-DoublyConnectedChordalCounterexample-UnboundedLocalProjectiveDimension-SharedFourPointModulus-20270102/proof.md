# Sharp small-clique-separator freeness and unbounded nonfree defects of graph-determinantal arrangements

January 2, 2027. Mathematical manuscript.

## 1. Exact source question

Arnold Yim, *Homological Properties of Determinantal Arrangements*, arXiv:1506.05145v2, https://arxiv.org/pdf/1506.05145v2 , associates to a graph \(G\) on \(n\) vertices the divisor
\[
 A_G=\left\{\prod_{\{i,j\}\in E(G)}[v_i,v_j]=0\right\}
                \subset\mathbb C^{2\times n},
 \qquad [v_i,v_j]=\det(v_i\mid v_j).
\]
Theorem 3.5 proves freeness implies chordality; indeed an induced chordless cycle of length \(k\) gives logarithmic projective dimension at least \(k-3\). Remark 3.6, printed page 10, explicitly notes the converse is not true and suggests that doubly-connected chordal graphs appear to give free arrangements. We refute this suggested sufficient condition even for 4-connected chordal graphs, and prove an unbounded local homological obstruction. This is not presented as a formally numbered conjecture of Yim. The older complete-graph \(D_{2,n}\) freeness theorem and the general maximal-minor question are independent antecedents.

**Theorem 1.** Suppose \(G\) has an independent set \(W\) of \(t\ge2\) vertices with the identical neighborhood \(U\) of exactly four vertices. Consider the stratum of matrices with columns on \(W\) zero and all other columns generically nonzero and pairwise projectively distinct. At its generic point the logarithmic module of \(A_G\), after removing the irrelevant smooth factors, has rank \(2t+1\), exact projective dimension \(t\), and exact minimal number of generators
\[
                     2^t+2t.                   \tag{1}
\]
In particular \(A_G\) is not free and the full logarithmic module has projective dimension at least \(t\).

For each \(t\ge2\), take \(G=K_4\vee\overline{K_t}\), the join of a clique of size four and an independent set of size \(t\). It is chordal (a split graph), and deleting fewer than four vertices leaves at least one universal clique vertex, whereas deleting the clique leaves the disconnected independent set. It is therefore 4-connected. Its graph-determinantal divisor is nonfree and has projective dimension at least \(t\). In particular \(K_6\) minus one edge gives an explicit six-vertex doubly-connected chordal counterexample. The defect is unbounded even within chordal graphs of connectivity four.

The theorem concerns full logarithmic derivations of the moving family, not just the fiber at a fixed projective configuration. Its obstruction is a common modulus of the four projective neighbor directions.

## 2. Exact local divisor

Take the columns at the vertices of \(W\) equal to zero and all other columns generic so they are nonzero with distinct projective directions. Every factor from an edge with both endpoints outside \(W\) is a unit near this stratum. There are no factors with both endpoints inside \(W\). Every remaining factor is a determinant between a zero column and one of the same four columns on \(U\).

A projective frame change and independent nonzero scalings of the four neighbor columns put their directions into the form
\[
           (1,0),\quad(0,1),\quad(1,1),\quad(1,\lambda),
                         \qquad \lambda\ne0,1 .
\]
This is a rational, locally invertible normalization after retaining as auxiliary coordinates the first three original directions and four scales: a unique element of \(\operatorname{PGL}_2\) fixes a prescribed ordered triple of distinct projective directions, and can be lifted locally to an invertible matrix; the fourth coordinate \(\lambda\) is then the one remaining independent projective direction. Apply the same invertible matrix to all the columns on \(W\). The four neighbor scales and the normalized frame directions are smooth factors, as are all other nonzero columns whose factors are units. More concretely one may choose the first two common neighbors as an invertible matrix and then use a diagonal change to set the two nonzero coordinates of the third direction to one projectively. All denominators are nonzero, and all determinant factors change only by units. The resulting reduced germ on the \(2t\) zero-column coordinates and the one moving parameter \(\lambda\) is
\[
 F=\prod_{i=1}^t a_i b_i(b_i-a_i)(b_i-\lambda a_i).
 \tag{2}
\]
This model is independent of any edges among the nonzero columns.

At the generic zero-column stratum we work over \(K=\mathbb C(\lambda)\), in the local ring \(R=K[a_1,b_1,\ldots,a_t,b_t]_{\mathfrak m}\), where \(\mathfrak m=(a_1,b_1,\ldots,a_t,b_t)\). Crucially the absolute derivative direction \(\partial_\lambda\) remains in the logarithmic module; its coefficients are in \(R\), and its action on the equation means the inherited derivative before localization. This is the localization of the explicit \(\mathbb C[\lambda,a_i,b_i]\) polynomial logarithmic module, not the relative log module over \(K\) alone.

Unit multiplication and adjoining smooth product variables preserve local freeness; more generally the added free summands do not change positive projective dimension, and faithfully flat smooth coordinate extensions preserve the minimal generator number of the reduced module. The standard algebraic and analytic freeness tests agree at the local points of the polynomial family, by faithful flatness of completion. We shall compute the localized module exactly, which is enough for nonfreeness and the indicated homological statements at the generic stratum.

## 3. Exact logarithmic projection sequence

Let \(D\) be the absolute logarithmic module of (2). Write a vector field as
\[
       X=\zeta\partial_\lambda+
                    \sum_{i=1}^t(x_i\partial_{a_i}+y_i\partial_{b_i}).
\]
Because the factors in (2) are distinct irreducible linear forms over \(K\), the logarithmic condition \(X(F)\in(F)\) is equivalent to preservation of each factor's principal ideal. This follows by differentiating the product and reducing modulo each irreducible factor, the other factors being relatively prime to it. It remains valid in the local ring.

First impose preservation of the three fixed-direction linear forms \(a_i,b_i,b_i-a_i\) for each block. The corresponding block velocity necessarily has the exact form
\[
 (x_i,y_i)=B_i(a_i,b_i)+C_i(a_i(a_i-b_i),0)
                                    \quad(B_i,C_i\in R).
 \tag{3}
\]
Indeed the first two conditions imply \(x_i=a_i A_i,\ y_i=b_i B_i\). On the third line \(b_i=a_i\), the third condition implies \(a_i(B_i-A_i)=0\), hence \(A_i-B_i\) is divisible by \(a_i-b_i\) in the polynomial/local ring (the line quotient is an integral domain). This gives (3). Conversely (3) preserves all three lines and its coefficients \(B_i,C_i\) are unique, since its second coordinate determines \(B_i\) and then the first determines \(C_i\).

Write \(l_i=b_i-\lambda a_i\). Its absolute derivative is
\[
       X(l_i)=B_i l_i-a_i\{\lambda(a_i-b_i)C_i+\zeta\}.
\]
Reducing modulo \(l_i\), and using that \(a_i\) is nonzero in the integral-domain quotient, the fourth line is preserved exactly when
\[
       \zeta\equiv-\lambda(1-\lambda)a_i C_i\pmod{l_i}.
 \tag{4}
\]
Since \(\lambda(1-\lambda)\) is invertible in \(K\), for a given \(\zeta\) this condition can be solved for \(C_i\) if and only if
\(\zeta\in(a_i,l_i)=(a_i,b_i)\). There is no condition on \(B_i\), and all blocks' \(C_i\) can be chosen independently. Thus the image of the linear map on logarithmic modules
\[
                 \pi:D\longrightarrow R,\qquad X\longmapsto\zeta
\]
is precisely
\[
       J=\bigcap_{i=1}^t(a_i,b_i)
                      =\prod_{i=1}^t(a_i,b_i).                  \tag{5}
\]
The last equality holds in the polynomial ring because these are monomial ideals in disjoint sets of variables: a monomial is in all of them exactly when it has a positive exponent in at least one variable of every block, precisely membership in the product. Localization preserves the equality. Surjectivity onto \(J\) follows directly by expressing any element of \(J\) separately as \(a_i U_i+l_i V_i\) and taking \(C_i=-U_i/[\lambda(1-\lambda)]\) in each block.

When \(\zeta=0\), condition (4) reduces to \(l_i\mid C_i\). Thus the kernel is free of rank \(2t\), with the two generators on every block
\[
       E_i=a_i\partial_{a_i}+b_i\partial_{b_i},\qquad
       H_i=l_i a_i(a_i-b_i)\partial_{a_i}.
 \tag{6}
\]
Their uniqueness as coefficients follows from (3) and the integral domain. We have proved the exact sequence
\[
              0\longrightarrow R^{2t}
                    \longrightarrow D\xrightarrow{\pi}J
                    \longrightarrow0.                          \tag{7}
\]
In particular \(D\) has rank \(2t+1\) over the fraction field. The same formula is exact already over the graded polynomial ring \(R_0=K[a_i,b_i:1\le i\le t]\), without localization; the construction proving (5) and (6) was polynomial over \(K\).

## 4. Exact local homological defect

Every single ideal \(I_i=(a_i,b_i)\) in its own two-variable polynomial algebra over \(K\) has the minimal two-term free resolution
\[
        0\longrightarrow K[a_i,b_i](-2)
           \xrightarrow{(-b_i,a_i)^{T}}
           K[a_i,b_i](-1)^2\longrightarrow I_i
           \longrightarrow0.
\]
The product \(J\) on disjoint variable blocks is the tensor product of the \(I_i\) over \(K\), by the natural multiplication isomorphism on monomials. Tensoring these resolutions over the field \(K\) gives an exact free resolution over \(R_0\) (the tensor product homology is the tensor product of the homologies over a field). It is minimal since every differential entry has positive degree. Its length is exactly \(t\), and it has \(2^t\) minimal generators in degree \(t\), with first syzygies all of degree \(t+1\). This also computes the minimal local resolution after localization at \(\mathfrak m\). Hence
\[
 \operatorname{pd}_R J=t,\qquad
        \dim_K J/\mathfrak m J=2^t.
\]
For \(t\ge2\), the long exact sequence of \(\operatorname{Tor}^R(-,K)\) from (7), whose left term is free, gives
\(\operatorname{Tor}_i^R(D,K)\cong\operatorname{Tor}_i^R(J,K)\) for every \(i\ge2\). Thus the \(t\)-th group is nonzero and all larger groups are zero. Over the regular local ring \(R\), finite modules have finite free resolutions, and the last nonzero Tor is their projective dimension. We conclude
\[
                       \operatorname{pd}_R D=t.               \tag{8}
\]

We also compute the exact minimum number of generators, not just a lower bound. Use the natural grading on the absolute log module over \(R_0\): if a vector field has weight \(d\), its normal coefficients \(x_i,y_i\) are homogeneous of degree \(d+1\), while \(\zeta\) has degree \(d\). This makes the projection in (7) a graded homomorphism of degree zero and the left kernel a free graded module on the \(E_i\) of weight zero and the \(H_i\) of weight two. (The latter has coefficient degree three in the normal variable.) Exactness was established over \(R_0\). The connecting map
\[
      \operatorname{Tor}^{R_0}_1(J,K)
                 \longrightarrow (\ker\pi)\otimes_{R_0}K
\]
preserves degree, but its source is concentrated in degree \(t+1\ge3\), while its target is concentrated in degrees zero and two. It is therefore the zero map. The same exact sequence of Tor gives a short exact sequence of graded K-vector spaces
\[
   0\to (\ker\pi)/\mathfrak m(\ker\pi)
       \to D/\mathfrak m D\to J/\mathfrak m J\to0 .
\]
Its dimensions are \(2t\) and \(2^t\) at the ends, proving (1). These are the local minimal generator counts by Nakayama's lemma. In particular, for the six-vertex example \(t=2\), the local module rank is five, its minimal generator number is eight, and projective dimension is exactly two. Restoring the smooth factors adds only free summands.

The statement is much stronger than a transverse nonfree arrangement argument: each individual four-line fiber in two dimensions is free, and the product of all such fixed fibers is free, whereas their shared moving projective modulus in (2) yields a highly nonfree absolute module. This also explains why chordality alone does not bound the logarithmic projective dimension by any fixed number even after strengthening connectivity to four.

## 5. Sources and scope

[Y] Arnold Yim, *Homological Properties of Determinantal Arrangements*, arXiv:1506.05145v2 (July 12, 2015), actual PDF page 10, Theorem 3.5 and adjacent Remark 3.6. The remark states that evidence suggests many chordal examples are free, especially doubly-connected ones. The 2-connected suggestion is the one refuted here. https://arxiv.org/pdf/1506.05145v2 .

[J] Marek Janasz, *Geometry of some determinantal arrangements*, arXiv:2610.13291v1 (October 9, 2026), https://arxiv.org/html/2610.13291v1 . This studies the product of all maximal minors (including the established \(D_{2,n}\) freeness); its different maximal-minor freeness conjecture is not the one discussed here. The present construction has selected graph minors for \(m=2\), not all minors. We make no first claim for nonfree chordal examples in general (Yim gives earlier examples with cutvertices); the contribution is the doubly-connected counterexample family, shared-modulus homological mechanism and exact unbounded defect. We do not characterize all graphs with free graph-determinantal divisors.

Independent cold verification and current-prior scope are recorded below.


## 6. A sharp positive guarantee for small clique separators

**Theorem 2.** Let \(G\) be a 2-vertex-connected chordal graph. If it admits a clique tree whose intersections between adjacent maximal cliques have at most three vertices, its graph-determinantal divisor \(A_G\) is free. In particular every 2-connected chordal graph with clique number at most four has a free graph-determinantal divisor. Together with Theorem 1 this shows that the separator-size guarantee is sharp, and that the six-vertex \(K_6\) minus an edge is a smallest-order counterexample to Yim's suggested sufficiency. For an arbitrary larger separator we do not claim a necessary-and-sufficient condition.

We prove a general edge/triangle clique-gluing theorem. We use ordinary polynomial logarithmic modules; local freeness at every point is the required conclusion. Auxiliary polynomial rings are flat over their coordinate subrings, so a log module formed using only some variables commutes with adjoining the others. Concretely this follows by writing it as the kernel of the finite linear map taking the derivatives of each defining factor modulo that factor.

### 6.1. Triangle log fields and the edge restriction module

For three generic columns \(v_1,v_2,v_3\in\mathbb C^2\), the complete-graph log module is generated by the constant common left matrix fields
\[
        v_i\longmapsto Bv_i\quad (i=1,2,3),
                  \qquad B\in M_2(\mathbb C),
\]
and the individual column scaling fields \(v_i\longmapsto s_i v_i\). Indeed choose the four matrix-unit fields and the two scale fields for \(i=1,2\) (set \(s_3=0\)). All are logarithmic by the derivative formula for a determinant, \([Bv_i,v_j]+[v_i,Bv_j]=(\operatorname{tr}B)[v_i,v_j]\). They form a basis by Saito's criterion, or its elementary determinant proof: the \(6\times6\) coefficient determinant is a homogeneous polynomial of degree six, divisible by every distinct irreducible minor since all six fields are tangent on its smooth points away from the other divisors. It is not identically zero: at a configuration of three distinct projective directions, a matrix \(B\) with \(Bv_i+s_i v_i=0\) for \(i=1,2\) and \(Bv_3=0\) must preserve all three lines and hence be scalar, then zero, forcing \(s_1=s_2=0\). The product of all three minors has degree six, so the coefficient determinant is a nonzero constant times that product. Cramer's rule now expresses any logarithmic vector field in this basis with polynomial coefficients: the same tangency rank reasoning makes each numerator determinant divisible by every defining irreducible minor. This proves the generative statement, and remains true over polynomial extensions.

On an edge \(C=\{1,2\}\), write \(L_C\) for the following submodule of the free module of vector fields on those four coordinates:
\[
 L_C=\{(Bv_1+s v_1,\ Bv_2):
              B\in M_2(R_C),\ s\in R_C\},
       \qquad R_C=\mathbb C[v_1,v_2].
 \tag{9}
\]
Allowing both column scaling coefficients would not change this module, since one can absorb the second scale into a common scalar matrix. It is exactly the restriction image of a triangle log module containing \(C\), after extending coefficients to that triangle's coordinate ring, by the preceding basis statement. If \(C\) itself is a triangle, write \(L_C=D_{2,3}\), which is free by that same statement.

For the edge case \(L_C\) has a free resolution of length at most one. To see this, consider its displayed surjection \(R_C^5\to L_C\) and put \(v_1=(a,b)^T,v_2=(c,d)^T,\Delta=[v_1,v_2]=ad-bc\). In its kernel \(Bv_2=0\). Since \(c,d\) are relatively prime polynomials, each row of \(B\) annihilating \(v_2\) is a multiple of \((-d,c)\), so \(B=u(-d,c)\) for a column vector \(u\) of polynomials. The other kernel equation reads
\[
           -\Delta u+s v_1=0.
\]
The irreducible \(\Delta\) divides neither \(a\) nor \(b\), so it divides \(s\). Thus the kernel is precisely the free rank-one set
\[
           u=h v_1,\qquad s=h\Delta,\qquad h\in R_C .
\]
This gives an exact resolution \(0\to R_C\to R_C^5\to L_C\to0\). Under any polynomial extension and localization \(L_C\) continues to have projective dimension at most one. No freeness of the standalone \(2\times2\) determinant divisor is used or asserted.

### 6.2. Gluing a complete clique along an edge or triangle

Suppose the old graph has a free logarithmic module at every point and contains a triangle that includes a specified edge or triangle \(C\). Attach a new complete clique \(K_s\), \(s\ge3\), which meets the old graph exactly in \(C\) (of size two or three), with no other edges between its new vertices and the old graph. Work over the full polynomial ring of the union, extending old modules, new-clique modules, and \(L_C\) to this ring.

Every old log derivation restricts on \(C\) to the module \(L_C\): restrict first to the old triangle containing \(C\) and use §6.1. Therefore the velocity of every column in \(C\) can be written as \(Bv_i+s_i v_i\), using one common matrix \(B\) and individual scale coefficients, with all coefficients polynomial in the full coordinate ring. Extend the old derivation to every new column \(w\) by setting its velocity to \(Bw\). It then preserves each newly imposed determinant factor: for an edge involving one column in \(C\) the factor is multiplied by \(\operatorname{tr}B+s_i\), and between two new columns by \(\operatorname{tr}B\). This proves that restriction from the union log module onto the extended old log module is surjective. This argument uses the chain rule only for the defining polynomial factors; no derivatives of the coefficients of \(B\) enter the first-order action.

The kernel of the restriction is identified with the kernel of the map
\[
                  D(K_s)\longrightarrow L_C
 \tag{10}
\]
taking the velocities of the new clique's columns in \(C\), with all rings extended as above. Indeed a field in the kernel of the union restriction is zero on every old column, including \(C\), and its new-column velocities must and need only preserve the new clique factors. Conversely every member of the kernel in (10) extends by zero to such a field.

The map (10) has image exactly \(L_C\). Inclusion follows by restricting to any triangle in the new clique containing \(C\); surjectivity follows from common left matrix fields and column scaling fields on the complete clique, which realize every displayed generator of \(L_C\). The domain \(D(K_s)\) is free by Yim's complete \(2\times s\) theorem for \(s\ge3\). The target has projective dimension at most one by §6.1, hence the kernel is locally free. Explicitly localize at any prime; for every \(i\ge1\) the long exact Tor sequence with the local residue field identifies \(\operatorname{Tor}_i(\ker(10),k)\) with \(\operatorname{Tor}_{i+1}(L_C,k)=0\). The finite kernel is therefore free over the local ring (minimal free resolutions exist, or one uses the local projective criterion). Finally the surjection of the union log module to the old log module has locally free kernel and locally free target, so it splits over each local ring, making the union log module locally free.

This establishes the claimed clique-gluing principle for arbitrary complete-clique sizes. In particular no unproved lifting statement about general projective moduli on larger intersections is assumed.

### 6.3. Chordal clique trees

We invoke the classical clique-tree characterization of a connected chordal graph: its maximal cliques can be arranged in a tree such that for each vertex the cliques containing it form a connected subtree (the running-intersection property). Root the tree at any maximal clique and add cliques one at a time, with a parent already added before its descendants. The intersection of a newly added clique with the previously added union is exactly its intersection \(C\) with its parent, by the running-intersection property. There are no edges between its new vertices and the old union outside \(C\): if such an edge existed, some maximal clique would contain both vertices; the subtree property for the new vertex confines those containing it to the newly added clique's subtree, but the subtree for the old vertex includes a previously added clique outside that subtree, forcing the old vertex to lie in the parent intersection. This is a contradiction.

For a 2-connected chordal graph every clique-tree intersection has size at least two: deleting the intersection between adjacent tree cliques separates the nonempty exclusive parts on the two sides, again by the running-intersection property, and a separator of size zero or one would violate connectivity or 2-connectivity. Every maximal clique has size at least three (an edge not lying in any triangle would separate through a clique-tree intersection of size at most one, unless the entire graph were a single edge; 2-connectivity here assumes at least three vertices). Under the theorem's hypothesis each intersection is therefore an edge or triangle, itself contained in a triangle in the parent and in the new clique. Start with the free complete root clique and apply §6.2 successively. This proves Theorem 2.

When clique number is at most four, distinct maximal cliques have intersection size at most three automatically. The separator-size guarantee cannot be relaxed to four, since the two maximal cliques of \(K_6\) minus an edge are copies of \(K_5\) whose intersection is \(K_4\), and Theorem 1 proves nonfreeness there. For a 2-connected chordal graph on at most five vertices, either its clique number is at most four and Theorem 2 applies, or it is the complete graph \(K_5\), free by Yim. Thus the displayed six-vertex counterexample has the smallest possible graph order among 2-connected chordal graphs.

We credit the classical clique-tree characterization (equivalently the perfect elimination ordering theorem and running intersections for chordal graphs), Saito's criterion, and Yim's complete-graph freeness. The new positive mechanism is the precise projective-dimension-one separator restriction module together with logarithmic clique gluing. The results prove a sharp sufficient separator-size condition but do not classify all larger-separator graphs.


### 6.4. Vertex separators

The same proof also permits intersections consisting of a single vertex, as long as each maximal clique involved has at least three vertices. The restriction of the triangle log module to a vertex \(v=(a,b)^T\) is exactly
\[
         L_v=\{Bv:B\in M_2(\mathbb C[a,b])\}
                    =(a,b)\mathbb C[a,b]^2 .
\]
The equality holds coordinatewise, and the triangle basis of §6.1 proves the restriction assertion over every polynomial extension. The ideal \((a,b)\) has a free resolution of length one, so \(L_v\) has projective dimension at most one; common left matrix fields realize all its elements. Thus precisely the argument of §6.2 glues arbitrary complete cliques along a vertex as well. This gives the following further positive case: every connected chordal graph whose maximal cliques all have size at least three and whose clique-tree intersections have size at most three has a free graph-determinantal divisor. Disconnected unions of these graphs, together with isolated vertices, are also free because their factors depend on disjoint sets of coordinates (the log module is the direct sum of extended component modules and the free isolated coordinate fields). No statement for arbitrary bridges or maximal cliques of size two is asserted.

## 7. Current prior and verification scope

The actual arXiv 2015 v2 PDF, Theorem 3.5 and printed page 10 Remark 3.6, was consulted directly. The author's later May 2016 Purdue dissertation of the same title is indexed and its abstract available at https://docs.lib.purdue.edu/open_access_dissertations/731/ ; its full PDF link was inaccessible through our direct lookup. We accordingly do not claim an exhaustive historical absence of every possible unpublished antecedent. Present searches under graph-determinantal arrangements, chordal, doubly connected, clique-separator/clique-tree, and log-module gluing returned Yim's original paper, Janasz's full maximal-minor paper and adjacent graphic hyperplane, matrix-completion or binomial-edge-ideal work, not the present graph-minor shared-modulus or separator theorems. The earlier fresh broad WRS 14,045 and AIRR 5,377 scan on January 2, 2027, 11:36 UTC, covered author and determinantal-freeness aliases without an exact matching result. Independent director, prior-art, and combinatorics cold checks reconstructed the negative result and the algebraic mechanism of the positive gluing theorem; the exact restricted claims were retained. Neither external peer review nor Lean formalization is claimed.
