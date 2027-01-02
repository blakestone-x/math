# Principal minors of matrix powers over local rings: the sharp radical-cube threshold and an exact radical-four classification

January 2, 2027. Independently audited research manuscript.

## 1. Statement, primary question, and exact prior scope

Let \(R\) be a commutative ring with identity. A matrix \(A=(a_{ij})\in R^{n\times n}\) is called principled if for every \(I\subseteq[n]\),
\[
                         \det A[I,I]=\prod_{i\in I}a_{ii}.
\]
It is \(1\)-principled if all these principal minors equal one. It is nullcyclic if the product of its entries around every nontrivial directed simple cycle is zero, and \(1\)-nullcyclic if it is nullcyclic with all diagonal entries one.

These terms are those of D. Grinberg and Hamesh, *Powers of matrices with all principal minors equal to 1*, [arXiv:2606.28976v3](https://arxiv.org/abs/2606.28976v3), revised August 2026. This paper proves the power-preservation property in many settings, notably quotients by integrally closed ideals, and proves the general implication principled \(\Rightarrow\) nullcyclic in that class (Theorem 5.1). Its Propositions 2.3 and 3.5/Corollary 3.6 establish that nullcyclicity is stable under nonnegative powers, and \(1\)-nullcyclicity under all integer powers, over an arbitrary commutative ring. We use these prior results and also give short elementary arguments for the precise implications we need.

The original question is from Grinberg, *On the principal minors of the powers of a matrix*, [arXiv:2204.07885v2](https://arxiv.org/abs/2204.07885v2), §6 Question 6.1, generalizing the 2021 Putnam B5 problem: for which rings \(R\) is every power of a \(1\)-principled matrix again \(1\)-principled? The earlier paper already proves the unrestricted diagonal conclusion and gives a negative example over a particular finite-dimensional quotient \(\mathbb Q[x,y]/(xy,x^3+y^3,(x,y)^4)\). The August 2026 paper establishes further affirmative classes; neither the original counterexample nor those affirmative classes are claimed new.

We address the local ring version, with a sharp nilpotence threshold and an exact finite ring-identity obstruction.

**Theorem 1.** Let \(R\) be a commutative local ring with maximal ideal \(\mathfrak m\).
1. If \(\mathfrak m^3=0\), every principled matrix over \(R\) is nullcyclic. Consequently every power of a \(1\)-principled matrix is \(1\)-principled, for all integer powers. This remains true for finite direct products of such local rings.
2. Suppose \(\mathfrak m^4=0\). Then the following conditions are equivalent:
   - (i) Every principled matrix over \(R\) is nullcyclic.
   - (ii) Every square of every \(1\)-principled matrix over \(R\) is \(1\)-principled.
   - (iii) Every integer power of every \(1\)-principled matrix over \(R\) is \(1\)-principled.
   - (iv) For all \(a,b,c,d,e,f\in\mathfrak m\),
\[
        af=be=cd=0,\quad abc+def=0
               \quad\Longrightarrow\quad abc=def=0.             \tag{1}
\]
If (1) fails, there exists a \(4\times4\) \(1\)-principled matrix whose square is not \(1\)-principled, constructed explicitly from the witnessing sextuple. In particular this is an exact criterion in Loewy length at most four, not a consequence stated only for rings already exhibited as quotients by integrally closed ideals.

There is no assumption on the residue characteristic, Noetherianity, or finite generation of the maximal ideal. The exponent-three universal assertion is best possible: the original Grinberg ring example has maximal ideal with fourth power zero but nonzero cube. We explicitly credit that example, and derive the general equivalence (1) and the affirmative cube-zero threshold.

## 2. The minimal-cycle principle

Let \(A\) be a principled matrix over any commutative local ring. Suppose it has a nonzero-weight nontrivial simple directed cycle. Choose one \(C\) of shortest length \(r\), and denote its vertex set by \(S\). Thus every shorter nontrivial cycle on any subset of \(S\) (indeed anywhere in the matrix) has product zero.

Expand the principal determinant on \(S\). The identity permutation contributes exactly the diagonal product. Every other permutation decomposes into cycles. Unless it is an \(r\)-cycle on all of \(S\), it contains a shorter nontrivial cycle, so its term is zero by minimality. Every \(r\)-cycle has the same sign \((-1)^{r-1}\), a unit over any ring. Principledness therefore forces
\[
                    \sum_{D\text{ Hamilton cycle on }S}w_A(D)=0. \tag{2}
\]
Because \(w_A(C)\ne0\), at least one different Hamilton cycle on \(S\) must also have nonzero weight. This observation is valid in every characteristic. In particular \(r\ne2\), since on a two-element set there is exactly one Hamilton cycle up to cyclic rotation.

An entry is either a unit or belongs to the maximal ideal \(\mathfrak m\). A nonzero cyclic product over a ring with \(\mathfrak m^q=0\) can contain at most \(q-1\) nonunit factors, since otherwise it lies in \(\mathfrak m^q\). All factors of a nonzero product are themselves nonzero, and every subproduct of its factors is nonzero: if a subproduct vanished, multiplication by the remaining factors would give zero. We will repeatedly use this elementary implication, even in the presence of zero divisors.

Write \(s\) for the number of nonunit edges of the chosen shortest cycle \(C\). For \(\mathfrak m^q=0\), we have \(0\le s\le q-1\).

### 2.1 The cases of zero or one nonunit

If \(s=0\), every edge of \(C\) is a unit. Any nonzero off-cycle edge \(i\to j\) with \(i\ne j\), not the specified successor edge of \(C\), would close a shorter nontrivial cycle with the path of \(C\) from \(j\) to \(i\). All other edges of that shorter cycle are units, so its product is nonzero. (The path has length at most \(r-2\) because \(j\) is not the successor.) This contradicts minimality, and therefore every Hamilton cycle of nonzero weight on \(S\) is \(C\) itself, contrary to (2).

If \(s=1\), remove the sole nonunit edge of \(C\). The remaining edges form a directed unit Hamilton path
\[
                          p_1\to p_2\to\cdots\to p_r .
\]
The deleted edge is \(p_r\to p_1\). A nonzero backward edge \(p_j\to p_i\), \(j>i\), other than \(p_r\to p_1\), closes a strictly shorter nontrivial cycle with the intervening unit path. This is impossible. Every nonzero-weight Hamilton cycle must have some backward edge in this total order, so it must contain \(p_r\to p_1\). All other edges must go forward, and to visit each vertex before returning, it must traverse all vertices in their increasing order. There is exactly one such Hamilton cycle, again violating (2).

These arguments place no limit on the number of nonunits in competing cycles.

### 2.2 Disjoint unit paths for \(s\ge2\)

Remove all \(s\) nonunit edges from \(C\). Its remaining unit edges partition \(S\) into \(s\) nonempty directed paths \(P_1,\ldots,P_s\), in the cyclic order of \(C\). A path can consist of a single vertex. Let its vertices be in their path order, with \(P_j\) starting at \(p_{j,-}\) and ending at \(p_{j,+}\).

We need two structural facts about the entire induced matrix on \(S\), not just original cycle edges.

**No backward nonzero edge within a path.** Any backward edge from a later vertex of \(P_j\) to an earlier one would close a simple cycle with the intervening unit subpath. The length is at most \(|P_j|\), strictly less than \(r\) because there is at least one other nonempty path. If the backward edge were nonzero, the shorter cycle product would be nonzero, a contradiction. Thus such entries vanish. In particular every nonzero unit path lying within \(P_j\) visits vertices in increasing order.

**No unit edge between different paths.** Suppose there is a unit edge \(x\to y\) from one original path to another. Follow \(C\) in its forward cyclic order from \(y\) until \(x\); together with \(x\to y\) this gives a simple directed cycle. Its length is strictly less than \(r\): otherwise \(y\) would have been the immediate successor of \(x\) in \(C\), but such a successor across the path boundary is a nonunit edge, not a unit edge. The product along the path from \(y\) to \(x\) is a subproduct of \(w_A(C)\), hence is nonzero. Multiplying by the proposed unit edge preserves nonzero product. This contradicts minimality, proving the fact.

Consequently the unit-edge graph on \(S\) has no edges between these path blocks, and has no backward edges within any block. In particular any directed unit path used by any other nonzero Hamilton cycle lies entirely in one block and follows its increasing order. If it covers a whole block, the path must be exactly its original Hamilton path (including the one-vertex case).

## 3. Excluding two-block cycles even with one extra nonunit

Suppose \(\mathfrak m^4=0\) and the chosen shortest nonzero cycle has \(s=2\). Let the original blocks be \(P_1,P_2\). Any nonzero-weight Hamilton cycle \(D\) on \(S\) uses at most three nonunit edges. It must use at least two because there are two blocks and no unit edge between them.

With exactly two nonunit edges, deleting them gives exactly two unit paths. Each lies in one block and they cover both blocks, so each covers one whole block. As shown above, those paths are unique. There is just one cyclic ordering of two distinct blocks, and the two joining edges between their prescribed endpoints are then fixed, so \(D=C\).

Suppose instead \(D\) uses three nonunit edges. After deleting them there are three nonempty unit paths covering the two original blocks. Each path lies within one block. Therefore one original block, say \(P_1\), is partitioned into two unit paths \(Q_1,Q_2\), and \(P_2\) is covered by the third. In the cyclic order of three distinct paths, the two paths in \(P_1\) are adjacent in one of the two possible directions. Relabel them so that the joining nonunit edge in \(D\) is \(Q_1\)'s last vertex to \(Q_2\)'s first vertex. This joining edge is nonzero (because the product of \(D\) is nonzero). It cannot be backward within \(P_1\), by Section 2.2, so its tail precedes its head in the increasing order of \(P_1\). Because each \(Q_i\) is increasing, every vertex of \(Q_1\) precedes every vertex of \(Q_2\). These two paths partition all vertices of \(P_1\), so their joining endpoints must be consecutive in \(P_1\). The entry on that ordered consecutive edge is a unit, by definition of \(P_1\). This contradicts the requirement that the joining edge be nonunit. Thus the three-nonunit case cannot occur.

We conclude that for \(s=2\), there is only one nonzero-weight Hamilton cycle on \(S\), contradicting (2). For \(\mathfrak m^3=0\) the same conclusion follows already from the exactly-two case (no three-nonunit competitor can exist). Together with the cases \(s=0,1\), this proves Theorem 1(1).

## 4. The exact obstruction at three nonunit edges

Suppose now \(\mathfrak m^4=0\), and assume condition (1). To prove every principled matrix is nullcyclic, suppose otherwise and take a minimal nonzero cycle \(C\) as before. Sections 2–3 force \(s=3\). Let its original unit paths in cyclic order be \(P_1,P_2,P_3\), including possible singleton paths.

Every nonzero-weight Hamilton cycle on \(S\) contains at most three nonunit edges by \(\mathfrak m^4=0\). Since no unit edge joins distinct original blocks, it must contain at least three; deleting these gives three unit paths, one covering each entire block. Their internal order is the unique original path order. There are only two cyclic orders on three distinct blocks: \(P_1,P_2,P_3\) and \(P_1,P_3,P_2\). Thus there are at most two nonzero Hamilton cycles on \(S\), with their six connecting edges specified by the original block endpoints. By (2) there must be exactly the two cycles, and their products are opposite, nonzero elements of \(R\).

Write \(U_j\) for the product of the unit edges along \(P_j\), taking \(U_j=1\) in the singleton case. It is a unit. Let \(w_{ij}=a_{p_{i,+},p_{j,-}}\) be the edge from the terminal vertex of \(P_i\) to the initial vertex of \(P_j\) for \(i\ne j\). They are nonunit (Section 2.2); moreover all six must be nonzero because they occur in the two nonzero cycles. Incorporate internal path weights into the outgoing edge values:
\[
     a=U_1 w_{12},\quad b=U_2 w_{23},\quad c=U_3 w_{31},
     \qquad
     d=U_1 w_{13},\quad e=U_3 w_{32},\quad f=U_2 w_{21}.
\]
All six lie in \(\mathfrak m\), and the two three-block cycle weights are, respectively, \(abc\) and \(def\). Equation (2) gives \(abc+def=0\) with both products nonzero.

On the other hand, the cycle using just \(P_1,P_2\) and their two opposite joins has product \(af\), and it is shorter than \(r\) because \(P_3\) is nonempty. Similarly the two-block cycles \(P_2,P_3\) and \(P_3,P_1\) have products \(be\) and \(cd\), respectively, and lengths below \(r\). These are genuine simple cycles even when a participating block is a singleton (there are two distinct vertices at minimum). Minimality gives
\[
                           af=be=cd=0 .
\]
Condition (1) now forces \(abc=def=0\), contradicting their nonzero values. This completes the proof that (iv) implies (i), with no assumption on diagonal entries.

## 5. Explicit four-by-four converse and power failure

Suppose (1) fails. Choose its witnessing elements \(a,b,c,d,e,f\in\mathfrak m\) with \(af=be=cd=0\), \(abc+def=0\), but \(abc\ne0\) (and then \(def=-abc\ne0\)). Define
\[
 N=\begin{pmatrix}
 0&1&0&0\\
 0&0&a&d\\
 f&0&0&b\\
 c&0&e&0
 \end{pmatrix},
 \qquad A=I_4+N.                                                 \tag{3}
\]
List all possible nontrivial simple cycles in its displayed support (some edges might be zero, which only deletes cycles).
- The only 2-cycle is \(3\to4\to3\), of weight \(be=0\).
- The only 3-cycles are \(1\to2\to3\to1\) and \(1\to2\to4\to1\), of weights \(af=0\) and \(dc=0\).
- The only 4-cycles are \(1\to2\to3\to4\to1\) and \(1\to2\to4\to3\to1\), of weights \(abc\) and \(def\), with sum zero.

Indeed vertex 1 has only the displayed outgoing edge toward 2, vertex 2 has outgoing edges only toward 3 or 4, and vertices 3,4 either return to 1 or go to each other. A cycle avoiding 1 also avoids 2 (the only nonzero incoming edge to 2 is from 1), so is the stated 2-cycle. This verifies the list without any additional condition on the six elements.

In each principal determinant of \(A\) the identity permutation contributes 1. Every proper cycle term listed has zero weight. A nonidentity permutation with more than one nontrivial cycle also has zero weight because at least one is shorter than four. For the full four-set, the two Hamilton terms have the common sign \(-1\) and cancel. Hence \(A\) is \(1\)-principled. It is not nullcyclic because its two Hamilton weights are nonzero.

Now \(A^2=I+2N+N^2\). All diagonal entries are one: \(N\) has zero diagonal, and each term of a diagonal entry of \(N^2\) is a 2-cycle product (or the zero loop), hence zero. Direct multiplication gives
\[
                    (A^2)_{23}=2a+de,\qquad
                    (A^2)_{32}=f .
\]
The product of the two entries is \(2af+def=def\ne0\). Therefore the principal minor on \(\{2,3\}\) is
\[
                         \det A^2[\{2,3\},\{2,3\}]
                               =1-def\ne1.                       \tag{4}
\]
No division by two is made, so this is valid even in characteristic two. This proves that failure of (iv) implies failure of (ii). It also explicitly disproves principled \(\Rightarrow\) nullcyclic in that case.

The original Grinberg counterexample is the specialization \(a=b=c=y,\ d=e=f=x\) in
\(\mathbb Q[x,y]/(xy,x^3+y^3,(x,y)^4)\). Here the ring is local, with maximal ideal generated by the images of \(x,y\): any element with nonzero constant term is invertible by a finite geometric sum, and elements of that ideal are nilpotent. The fourth power of the maximal ideal vanishes. Its cube is nonzero because \(x^3=-y^3\ne0\) (in the degree-three homogeneous quotient the sole remaining relation among the surviving pure powers is \(x^3+y^3\)). The same construction works over any ground field. Our sharp radical-three assertion together with this known example proves that no larger nilpotence-index bound alone can force preservation universally. The new formula (1) identifies precisely which local rings at the next length nevertheless remain well-behaved.

## 6. Close the equivalences, integer powers, and finite products

Condition (i) implies (iii) by the general prior power-stability of \(1\)-nullcyclic matrices. For completeness here is a direct argument. Let \(A=I+N\) be \(1\)-nullcyclic. Off-diagonal entries of \(N\) are those of \(A\), and diagonal entries are zero. Every closed walk of positive length with nonzero product would contain a directed simple nontrivial cycle of nonzero product: remove successive loops (none contribute here) and excise segments between repeated vertices until one simple cycle remains; its product divides the full walk product. This is impossible. Thus each diagonal entry of every positive power of \(N\) vanishes. Also \(N^n=0\), since any walk of \(n\) edges in \(n\) vertices repeats a vertex and has a nontrivial cycle subwalk, or a zero loop, so every summand in every entry vanishes. Consequently \((I+N)^m\) is a finite polynomial in \(N\) with constant term one for all integers \(m\), by the usual binomial formula for nonnegative powers and the finite geometric inverse for negative powers.

Its diagonal entries are one. In any nontrivial simple cycle of off-diagonal entries of this polynomial, expand each factor as a finite linear combination of entries of positive powers of \(N\) (since the identity has zero off-diagonal entries). Every monomial term is the product along a closed walk made from the concatenated paths; that walk is nonstationary because the cycle has distinct successive endpoints. It contains a nontrivial simple cycle or a zero loop, so the monomial vanishes. Hence the polynomial matrix itself is \(1\)-nullcyclic. Finally any nullcyclic matrix is principled by the determinant expansion: each nonidentity permutation contributes a nontrivial cycle product and vanishes. This proves (i)\(\Rightarrow\)(iii). Trivially (iii)\(\Rightarrow\)(ii); Section 5 gives (ii)\(\Rightarrow\)(iv), and Section 4 gives (iv)\(\Rightarrow\)(i), closing the equivalences.

For arbitrary diagonal entries the same walk-concatenation proof shows that nonnegative powers of a nullcyclic matrix are nullcyclic: stationary loops may contribute their diagonal entries, but every term in a nontrivial cycle of the powers has a nonstationary closed walk, and deleting stationary loops leaves a nontrivial simple cycle. The determinant argument then gives principledness of all those powers. This is the classical general implication in the August 2026 paper; it is not claimed new.

All assertions about principal minors, cyclic products, and matrix powers pass componentwise across finite direct products of commutative local rings. Therefore the radical-cube-zero universal threshold applies to finite products as stated, including all commutative Artinian rings whose local factors have maximal-ideal cube zero. For products of local rings of radical fourth power zero, property (ii) is exactly the separate sextuple condition (1) on every component: if a component is bad, use its example (3) in that component and identity matrices in all the others.

## 7. A nontrivial affirmative fourth-power-zero example

The sextuple criterion need not fail when the maximal-ideal cube is nonzero. For any field \(F\), take
\[
                          R=F[x,y]/(x^2,y^3).
\]
It is local with maximal ideal \(\mathfrak m=(x,y)\), since elements with nonzero constant term are invertible by the finite geometric formula. We have \(\mathfrak m^4=0\) and \(\mathfrak m^3=Fxy^2\ne0\). Its displayed defining ideal \((x^2,y^3)\) is not integrally closed in \(F[x,y]\): \(xy^2\) is not in it but its square \(x^2y^4\) belongs to the square of that ideal, which gives a monic integral equation over the ideal. We make no assertion about whether this ring could admit some other presentation as a quotient by an integrally closed ideal.

To prove it satisfies condition (1), suppose a violating sextuple existed. The two nonzero triple products imply that all six entries have nonzero linear parts in \(\mathfrak m/\mathfrak m^2\), because if any entry belonged to \(\mathfrak m^2\) its triple product would be in \(\mathfrak m^4=0\). Triple products in this ring depend only on these linear parts. Write two nonzero linear parts as \(u=\alpha x+\beta y\), \(v=\gamma x+\delta y\). Their product in the degree-two part is
\[
                   (\alpha\delta+\beta\gamma)xy+\beta\delta y^2.
\]
The two displayed degree-two monomials are linearly independent. If the product is zero, \(\beta\delta=0\). If \(\beta=0\) then \(\alpha\ne0\) and \(\alpha\delta+\beta\gamma=0\) forces \(\delta=0\); if \(\delta=0\) then \(\gamma\ne0\) and the same equation forces \(\beta=0\). Thus both linear parts are multiples of \(x\). Since each opposite pair \(af,be,cd\) vanishes, its degree-two part vanishes, so the linear parts of all six entries must be multiples of \(x\). Their triple products are zero, a contradiction. This example is affirmative in every characteristic including two, and has the same ordinary Loewy length four as the known negative example.

## 8. Sharp smallest finite counterexample: exactly 64 elements

The local criterion determines the smallest possible size of a finite commutative ring over which power preservation fails.

**Corollary 3.** Every finite commutative unital ring with fewer than 64 elements has the property that every integer power of every \(1\)-principled matrix is \(1\)-principled. The number 64 is the exact smallest counterexample size; the known Grinberg construction over the two-element field has exactly 64 elements.

### 8.1 Necessary dimension for a radical-four obstruction

Let \(R\) be any local ring with \(\mathfrak m^4=0\), such that its residue field is \(F=R/\mathfrak m\) and the successive layers
\[
 V=\mathfrak m/\mathfrak m^2,\qquad
 W=\mathfrak m^2/\mathfrak m^3,\qquad Z=\mathfrak m^3
\]
have finite dimensions over \(F\). Multiplication makes these layers \(F\)-vector spaces, since multiplying representatives by an element in \(\mathfrak m\) shifts each to the next layer, which is zero for \(Z\). If a sextuple as in (1) has nonzero triple product, then \(Z\ne0\). Also \(W\ne0\). Indeed if \(\mathfrak m^2=\mathfrak m^3\), multiplying by \(\mathfrak m\) would give \(\mathfrak m^3=\mathfrak m^4=0\), impossible.

We claim such a sextuple also requires both \(\dim_F W\ge2\) and \(\dim_F V\ge2\). Suppose to the contrary \(\dim_F W=1\). Fix a basis vector \(w\in W\). The product of two degree-one classes is \(b(u,v)w\) for a symmetric bilinear form \(b:V\times V\to F\), and multiplication of \(w\) by a degree-one class gives a linear map \(C:V\to Z\). These are well-defined induced operations on the associated graded ring: changing a representative of \(V\) by an element in \(\mathfrak m^2\) changes a product of two degree-one elements by an element of \(\mathfrak m^3\), and a product of three by an element of \(\mathfrak m^4=0\). Multiplication by the residue field is consistent with these quotient operations even in mixed characteristic; no coefficient field inside \(R\) is needed.

The form \(b\) is nonzero because products of degree-one classes span \(W\), and \(C\ne0\) because \(Z=\mathfrak m^3\) is nonzero. Associativity gives
\[
                        b(u,v)C(z)=b(v,z)C(u)                     \tag{5}
\]
for all \(u,v,z\in V\). Choose \(u_0,v_0\) with \(b(u_0,v_0)\ne0\). If \(C(u_0)=0\), (5) would make \(C=0\); hence \(C(u_0)\ne0\). Applying (5) with \(u=u_0,v=v_0\) proves that all \(C(z)\) are scalar multiples of a single nonzero vector. Write \(C(z)=\ell(z)z_*\) for a nonzero linear functional \(\ell\) and \(z_*\ne0\). Cancelling the nonzero vector in (5) gives \(b(u,v)\ell(z)=b(v,z)\ell(u)\). Choose \(z_0\) with \(\ell(z_0)=1\). Then
\[
 b(u,v)=b(v,z_0)\ell(u)=b(z_0,z_0)\ell(u)\ell(v),
\]
the second equality following from symmetry and the same identity. The scalar \(b(z_0,z_0)\ne0\) because \(b\ne0\).

The triple product of any three maximal-ideal elements is therefore a fixed nonzero vector times the product of the three \(\ell\)-values of their degree-one classes. A nonzero triple product \(abc\) and its nonzero opposite \(def\) force all six \(\ell\)-values nonzero. In particular the degree-two class of \(af\) is \(b(\bar a,\bar f)w\ne0\), contradicting \(af=0\). This proves \(\dim W\ge2\) for any bad sextuple. As \(W\) is spanned by the products of classes of \(V\), it also forces \(\dim V\ge2\): if \(V\) had dimension at most one, its symmetric bilinear products would span dimension at most one. This proves the claim.

Thus any failing local ring of radical fourth power zero has composition length at least
\[
               1+\dim_F V+\dim_F W+\dim_F Z\ \ge\ 1+2+2+1=6.
                                                                  \tag{6}
\]
For a finite local ring with residue field order \(q\), its cardinality is \(q\) to the power of this composition length, by counting the successive quotient groups in the \(\mathfrak m\)-adic filtration. It follows that every such failing ring has at least \(2^6=64\) elements.

### 8.2 The remaining small finite local rings are chain rings

Let now \(R\) be an arbitrary finite local ring of cardinality less than 64, not necessarily with radical fourth power zero. Its maximal ideal is nilpotent (as in any commutative Artinian local ring). For completeness, its descending powers eventually stabilize by finiteness; if \(\mathfrak m^j=\mathfrak m\mathfrak m^j\) at stabilization, the finite module \(\mathfrak m^j\) is zero by Nakayama's lemma. Thus the nonzero successive quotients before the nilpotence index are vector spaces over the residue field, each of positive dimension; strict decrease follows by the same argument. If that field has order \(q\), the total composition length \(L\) satisfies \(q^L=|R|<64\), hence \(L\le5\).

If \(\mathfrak m^4=0\), apply the preceding classification and (6). Otherwise the layers \(R/\mathfrak m\), \(\mathfrak m/\mathfrak m^2\), \(\mathfrak m^2/\mathfrak m^3\), \(\mathfrak m^3/\mathfrak m^4\), and \(\mathfrak m^4/\mathfrak m^5\) are all nonzero. Since \(L\le5\), every one has dimension one and \(\mathfrak m^5=0\). In particular \(\dim_F\mathfrak m/\mathfrak m^2=1\). Choose a generator \(\pi\) modulo \(\mathfrak m^2\); the finite module \(\mathfrak m/(\pi)\) is zero by Nakayama's lemma, so \(\mathfrak m=(\pi)\) is principal. The ring is a finite local principal ideal (chain) ring. We give the relevant property directly, without invoking a structure theorem about such rings as quotients of valuation domains.

More generally let the maximal ideal of a local ring be generated by \(\pi\) and have finite nilpotence index \(e\), i.e. \(\pi^e=0\) and \(\pi^{e-1}\ne0\). Every nonzero element \(a\) can be uniquely assigned the value \(v(a)=i\in\{0,\ldots,e-1\}\) such that \(a\in(\pi^i)\setminus(\pi^{i+1})\). Writing \(a=\pi^i u\), the coefficient \(u\) is a unit, since otherwise \(a\in(\pi^{i+1})\). Thus a product of nonzero elements vanishes exactly when the sum of their values is at least \(e\); if smaller, its value equals that sum. Give the zero element value \(+\infty\).

Assume a principled matrix over such a chain ring has a nonzero-weight nontrivial cycle. As in Section 2, choose its length \(r\) minimal and its vertex set \(S\), and use (2). Among all nonzero Hamilton weights on \(S\), let \(t<e\) be the minimum valuation. At least two distinct Hamilton cycles \(C_1,C_2\) must have weight of value \(t\). Otherwise (2) would be \(\pi^t\) times a unit plus an element in \((\pi^{t+1})\), which cannot be zero since a unit plus a maximal-ideal element remains a unit.

The multiset union of the directed edges of \(C_1,C_2\) is balanced (indegree equals outdegree at every vertex), has \(2r\) edges, and contains a strictly shorter nontrivial simple directed cycle. Indeed select an edge of \(C_2\) which is not the corresponding successor edge of \(C_1\); it closes a cycle with the path of \(C_1\) from its head to its tail, of length between two and \(r-1\). Remove that shorter cycle from the balanced multiset. The remaining balanced directed multigraph can be partitioned into simple directed cycles, by following edges until the first repeated vertex, removing the closed subpath, and repeating. None is a loop because the original Hamilton cycles had no loops, and all lengths are at most \(r\). Among them there must be at least one more of length below \(r\): otherwise their total length would be a multiple of \(r\), but it equals \(2r\) minus the first removed length strictly between zero and \(r\). Hence the original edge multiset decomposes into cycles of which at least two are shorter than \(r\).

Every edge in that multiset is nonzero, since both original weights were nonzero. By minimality of \(r\), the products of each of the two shorter cycles vanish, so each has the sum of its edge valuations at least \(e\). All valuations are nonnegative. Since their edges are distinct as occurrences in the multiset, the original total valuation is at least \(2e\). But the total valuation is exactly \(2t<2e\) from the two original Hamilton cycles. This contradiction proves that every principled matrix over the finite chain ring is nullcyclic. The power consequences follow from Section 6.

This completes the smaller-cardinality proof for every finite local ring. Every finite commutative unital ring is the finite direct product of its Artinian local factors, by the usual Artinian ring decomposition (or the Chinese remainder decomposition by sufficiently high powers of its distinct maximal ideals). Each factor has cardinality no larger than that of the whole ring. If the whole ring has fewer than 64 elements, every factor is covered by the local proof, so every \(1\)-principled matrix over it has \(1\)-principled powers by componentwise application. The zero ring, if included in the convention for unital rings, is trivially affirmative.

Finally the 2022 source's counterexample ring over \(F=\mathbb F_2\) has vector space basis
\[
                 1,\quad x,y,\quad x^2,y^2,\quad x^3
\]
because mixed monomials vanish, all terms of degree four vanish, and the sole relation among the two pure cubic monomials is \(x^3+y^3=0\). Therefore its cardinality is exactly \(2^6=64\). The displayed \(4\times4\) example (3) with \(a=b=c=y,\ d=e=f=x\) gives a square with principal defect \(x^3\ne0\). This establishes the sharp finite minimum, explicitly using the existing example for the upper bound and the new general exclusion for every smaller ring. It does not classify all rings of order 64 or assert the smallest possible characteristic-zero counterexample.

## References and limits

- D. Grinberg, *On the principal minors of the powers of a matrix*, Gazeta Matematică (2022), 1–13; updated primary [arXiv:2204.07885v2](https://arxiv.org/abs/2204.07885v2), §6 Question 6.1 and footnote 3, available as [author PDF](https://www.cip.ifi.lmu.de/~grinberg/algebra/princmins.pdf#page=13). The original specific radical-four counterexample is explicitly credited above.
- D. Grinberg and Hamesh, *Powers of matrices with all principal minors equal to 1*, [arXiv:2606.28976v3](https://arxiv.org/abs/2606.28976v3), August 2026, Theorems 1.2, 1.9, 4.6, 5.1–5.2, and Propositions 2.3, 3.5/Corollary 3.6. Prior integrally closed-ideal criterion, terminology, and power-preservation implications explicitly credited.

The new scope is the exact universal Loewy-length-three affirmative threshold, the necessary-and-sufficient sextuple condition for arbitrary local rings at length at most four, and the sharp minimum cardinality 64 of a finite commutative counterexample (the existing witness supplies attainment). We do not classify all local rings with higher nilpotence index, or all commutative rings, and do not claim a new solution to the already established modulus-\(d\) and integrally-closed-ideal cases.

## Verification receipt

Three independent cold reconstructions (director, combinatorics and prior-art lanes) checked the complete 32,188-byte mathematical draft, including the exact local obstruction, the two-block exception, the affirmative truncated-polynomial example and the finite minimum proof. All returned HARD, with no proof gap identified. Current searches against the authors' updated August 2026 manuscript, targeted searches for the radical threshold and minimum cardinality, and the WRS 14,045/AIRR 5,383 records found no exact competing result within this scope. The source's 2022 counterexample, including its field-of-two-elements specialization, is expressly credited. The full existing repository tree was independently checked by the director for this topic and no duplicate was found. These checks are scoped research verification, not external peer review.

The companion `LocalRingPrincipalPowers-MinimumFiniteCounterexampleExactDiagnostic-20270102.js` independently computes the credited 64-element example in exact finite-field arithmetic: all 16 principal minors of A equal one, the relevant square minor equals 1+x³, and all 262,144 associativity triples pass. The diagnostic checks attainment; the minimum proof is the argument in §8, not an enumeration of all smaller rings.

