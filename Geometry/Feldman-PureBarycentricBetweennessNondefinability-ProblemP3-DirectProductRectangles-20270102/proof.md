# Betweenness is not definable in the pure barycentric language: Feldman’s Problem P3

## 1. Exact question and counterexample

David Victor Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1, 27 July 2026, https://arxiv.org/html/2607.25064v1, uses an affine language that includes both the barycentric operations \(C_\lambda(a,b)=(1-\lambda)a+\lambda b\) for every fixed \(\lambda\in[0,1]\) and the ternary betweenness relation B. His Remark 2.3 motivates including B as a separate symbol, and §12 Problem P3, restated as Question 12.1, asks explicitly whether on **every** compact full-dimensional convex body K the relation
\[
 \{(a,x,b)\in K^3:x\in[a,b]\}
\]
is parameter-free first-order definable using only the operations \(\{C_\lambda:\lambda\in[0,1]\}\).

We give a negative answer with a square, even allowing arbitrary parameters and all real barycentric operation symbols.

**Theorem.** For every \(n\ge2\), the betweenness relation on the cube \([0,1]^n\) is not first-order definable, with or without parameters, in its pure barycentric language. More generally, if \(K=A\times D\) is a Cartesian product of two convex sets each containing at least two distinct points, then betweenness on K is not first-order definable in the pure barycentric language, even with parameters. The same holds for affine images of these products.

This settles the literal universal Question 12.1 / Problem P3 negatively. The obstruction is the elementary finite direct-product version of the classical Feferman–Vaught decomposition: a fixed first-order formula can combine only finitely many coordinate tests. We include its direct proof so that the conclusion does not depend on invoking a general logical theorem.

## 2. Finite-product rectangular definability

Let \(\mathcal L\) be any language of function symbols (and equality), possibly infinitely many symbols. Let A and D be nonempty \(\mathcal L\)-structures. Their direct product has universe \(A\times D\) and interprets each operation componentwise. For any positive integer r, identify
\[
 (A\times D)^r=A^r\times D^r
\]
by grouping the first and second coordinates of the r variables.

**Lemma.** Every subset of \((A\times D)^r\) definable by a first-order \(\mathcal L\)-formula with any finite list of parameters from the product is a finite union of rectangles
\[
 U_j\times V_j,\qquad U_j\subseteq A^r,\quad V_j\subseteq D^r .
 \tag{1}
\]
One can in fact take the factors first-order definable in their respective coordinate structures, with the projected parameters.

**Proof.** Work by induction on first-order formulas, treating the finite parameters as named constants in the fixed structures. Terms are evaluated componentwise. Consequently an atomic equality \(t(\bar x)=s(\bar x)\) in the product is true exactly when the corresponding coordinate equality holds in both structures. Its solution set is a single rectangle, with definable coordinate factors.

The family of finite unions of rectangles is closed under conjunction, since intersections of rectangles are rectangles, and under disjunction. It is also closed under negation: the complement in \(A^r\times D^r\) of \(U\times V\) is
\[
 ((A^r\setminus U)\times D^r)\ \cup\
 (A^r\times(D^r\setminus V)).
\]
Distribute finite intersections and unions to obtain the same closure for complements of finite unions. These operations preserve coordinate definability.

For an existentially quantified product element \(y=(u,v)\), a rectangle in the enlarged tuple space is \(U\subseteq A^{r+1}\) times \(V\subseteq D^{r+1}\). Its projection onto the first r product variables is exactly
\[
 (\pi_A U)\times(\pi_D V),
\]
because the witnesses for the two coordinates can be selected independently, and together form an element of \(A\times D\). Each coordinate projection is existential definability in the corresponding structure. Projection distributes over finite unions. Universal quantification follows by negation and existential quantification. This completes the formula induction. Even though the operation-symbol set can be uncountable, every first-order formula is finite, so only finitely many rectangles are produced. QED.

This statement is the finite-product elementary special case of the classical Feferman–Vaught theory of first-order properties of products (S. Feferman and R. Vaught, *The first order properties of products of algebraic systems*, Fundamenta Mathematicae 47 (1959), 57–103). Our little proof is all that is needed here; no general product theorem is claimed as new.

## 3. Applying the lemma to convex products

Let A and D be convex sets each containing two distinct points, choose \(a_0,a_1\in A\) with \(a_0\ne a_1\), and \(d_0,d_1\in D\) with \(d_0\ne d_1\). The ordinary barycentric operations on \(K=A\times D\) are componentwise:
\[
 C_\lambda((a,d),(a',d'))=
       (C_\lambda(a,a'), C_\lambda(d,d')) .
\]
Thus K, with its pure barycentric signature, is exactly the direct product of its factor structures. This applies to the signature with every \(\lambda\in[0,1]\), not just rational operations or the midpoint.

Fix the two elements \(p=(a_0,d_0)\) and \(q=(a_1,d_1)\). Their geometric segment is
\[
 [p,q]=\left\{\big((1-t)a_0+t a_1,\ (1-t)d_0+t d_1\big):0\le t\le1\right\}.
 \tag{2}
\]
Both coordinate parametrizations in (2) are injective, by distinctness of the respective endpoints. In particular (2) is the graph of a bijection between the two factor segments. Every nonempty rectangle \(U\times V\subseteq A\times D\) that is contained in (2) consists of a single point: for any fixed \(v\in V\), the graph condition permits at most one u in U, and for any such u it permits at most one v in V.

The segment (2) is uncountably infinite, so it cannot be a finite union of rectangles. Indeed if such a union equals the segment, every individual rectangle in the union must be contained in it, and the preceding observation makes the union finite.

Were whole betweenness definable by a pure barycentric formula \(\varphi(a,x,b)\), even with an arbitrary finite list of parameters, substituting the fixed parameters \(a=p,b=q\) would define exactly the segment (2) by a formula in the single product variable x. The direct-product lemma excludes this. Thus no such formula exists.

In particular \(A=D=[0,1]\) gives the square counterexample: the segment from \((0,0)\) to \((1,1)\) is the diagonal \(\{(t,t):t\in[0,1]\}\), which cannot be defined by any pure barycentric first-order formula. For an n-dimensional cube, \(n\ge2\), partition its axes into two nonempty groups to apply the same product argument. Affine bijections preserve all barycentric operations and carry betweenness to betweenness, so the failure transfers to all affine images of these products.

The theorem concerns first-order definability, not definability by infinitary disjunctions. If an infinitary disjunction over all real \(\lambda\) were permitted, the displayed identities \(x=C_\lambda(a,b)\) would describe each segment exactly; ordinary first-order formulas cannot perform that disjunction. This is precisely the distinction motivating Feldman's question. Our result also does not assert that every indecomposable convex body has nondefinable betweenness, or that the entire pure barycentric theory cannot classify some particular bodies; it gives a decisive counterexample to the universal assertion.

## 4. Source and scope

Primary exact statement: Feldman arXiv:2607.25064v1, Remark 2.3 (HTML lines 119–121), §12 Problem P3 (lines 1031–1032), and Question 12.1 (lines 1049–1051), https://arxiv.org/html/2607.25064v1. The source explicitly asks for parameter-free definability over every compact convex body; the square is compact, full-dimensional, and gives failure even with parameters. The product-obstruction proof is an elementary application of classical direct-product definability, credited above, not a new general logical composition theorem. Own/current broad Feldman/pure barycentric priority gate and independent cold audits pending. No Lean verification claim.

## 5. Nonetheless, midpoint-only elementary equivalence determines every compact convex body

The answer to Problem P3 is negative, but it does **not** follow that including B in the affine language is necessary for categoricity of the class of standard convex bodies. We prove the converse logical phenomenon: even the single midpoint operation
\[
 m(x,y)=\frac{x+y}{2}
\]
already determines the affine equivalence class of every compact full-dimensional convex body from its first-order theory, with no real scalar operation symbols and no betweenness relation. The argument is independent of our counterexample and avoids defining coordinates or affine independence inside the language.

**Theorem B (midpoint-only affine categoricity).** Let \(K\subset\mathbb R^n\) and \(L\subset\mathbb R^m\) be compact convex sets with nonempty interiors, where \(n,m\ge1\). Their structures with the single binary midpoint operation are elementarily equivalent if and only if \(n=m\) and there is an invertible affine map sending K onto L.

In fact the affine-image preorder is already detected by a restricted positive quantifier fragment: there exists an affine surjection \(T:K\to L\) if and only if every first-order midpoint sentence of the form \(\exists\bar v\,\forall\bar x\,\exists\bar y\,\Psi\), true in K, is true in L, where \(\Psi\) is a finite formula built from atomic equalities of midpoint terms using only conjunction and disjunction (no negation). In particular, equality of the theories in just this fragment implies affine equivalence of the standard compact bodies. No assertion about all nonstandard models of the midpoint theory is made.

We explicitly credit Feldman's complete affine categoricity theorem for arbitrary compact convex bodies (Theorem 1.1 / 8.6) in the stronger language \(\mathcal L_{\rm aff}\), including B and every fixed real barycentric operation. The present theorem proves the same standard-body classification in a strictly smaller signature using a different net-cover argument. The rectangle obstruction above proves that B itself cannot be recovered as a first-order relation in that smaller signature, so the distinction between elementary categoricity and relation definability is substantive.

### 5.1 Rational affine equalities are midpoint equations

For any finite tuple of variables \(u_1,\ldots,u_s\) and rational coefficients \(c_1,\ldots,c_s\) such that \(\sum_i c_i=0\), the vector equality
\[
 \sum_i c_i u_i=0
 \tag{3}
\]
is expressible by a single equation between terms in the midpoint language, valid in any convex subset of a real vector space. Clear denominators to replace the coefficients by integers. If all coefficients vanish the formula is tautological. Otherwise the total of the positive integers equals the total of the absolute negative integers, say M. Choose a power of two \(N=2^k\ge M\). Form two lists of length N, placing \(c_i\) copies of \(u_i\) on the left for positive coefficients, \(-c_i\) copies on the right for negative coefficients, and padding each list with \(N-M\) copies of one common reference variable, say \(u_1\). A balanced iteration of the midpoint operation on each list gives its average with weight \(1/N\) per entry. The equality between these two terms is exactly (3), since the common padding cancels. All intermediate terms are convex combinations of the listed points and therefore lie in the given convex set. This proves the claimed encoding, even if the original affine coefficients are not dyadic.

In particular, every relation asserting that one variable is a rational affine combination of other variables, or a prescribed rational affine relation among variables, is expressible by this construction whenever the variables themselves belong to the convex set. No evaluation of an exterior point as a term is needed.

### 5.2 The finite net-cover sentences

Fix an affinely independent tuple \(v_0,\ldots,v_n\in K\) as an affine frame in the ordinary Euclidean geometry. We will **not** try to define independence of its transferred witnesses. Use
\[
 g=\frac1{n+1}\sum_{j=0}^n v_j \in\operatorname{int}K
\]
as an interior point. It belongs to the interior because the simplex spanning the affinely independent vertices is full-dimensional and is contained in K. Choose \(r>0\) with the Euclidean closed ball \(B_r(g)\subset K\).

For each positive rational \(\epsilon\), choose a finite list \(z_1,\ldots,z_N\in\operatorname{int}K\) whose affine coordinate vectors with respect to the frame v have rational entries, such that every point \(p\in K\) satisfies \(|p-z_i|<\epsilon r\) for at least one i. This is possible because rational affine coordinates are dense in the ambient space, the interior of K is dense in K, and K is compact. Let \(d_{ij}\in\mathbb Q\) be the affine coefficients of \(z_i\), with \(\sum_j d_{ij}=1\).

The chosen list has the following exact finite covering property:
\[
 K\subseteq\bigcup_{i=1}^N [z_i+\epsilon(K-g)].
 \tag{4}
\]
Indeed for \(p\in K\) choose the nearby \(z_i\); then \(y=g+(p-z_i)/\epsilon\) belongs to \(B_r(g)\subset K\), and \(p=z_i+\epsilon(y-g)\).

The following is therefore a true first-order sentence of the midpoint structure K:
\[
 \begin{split}
 \exists w_0,\ldots,w_n,h,z'_1,\ldots,z'_N\ \forall p\ \exists y:\quad&
 h=\frac1{n+1}\sum_{j=0}^n w_j,\\
 &z'_i=\sum_{j=0}^n d_{ij}w_j\quad(1\le i\le N),\\
 &\bigvee_{i=1}^N\left(p=z'_i+\epsilon(y-h)\right).
 \end{split}
 \tag{5}
\]
All displayed equalities are intended as the fixed midpoint term equations supplied by (3), with rational coefficients summing to zero when brought to one side. The matrix is the conjunction of the first two lines and the final disjunction, with no negation. The witnesses \(w_j=v_j\), \(h=g\), \(z'_i=z_i\) satisfy it, using (4) for the universal variable p. Importantly, no independence, Euclidean distance, order, collinearity, betweenness, or quantification over coefficients appears in the first-order sentence. Its finite coefficient list is fixed for each chosen net.

### 5.3 Transfer and the limiting affine map

Suppose all positive sentences of the indicated quantifier fragment true in K are also true in L. In particular, for each \(\epsilon_k\downarrow0\) rational, sentence (5) transfers to L. Choose witnesses \(w_{0,k},\ldots,w_{n,k},h_k,z'_{i,k}\in L\). Since the original frame \(v\) is affinely independent in \(\mathbb R^n\), for each k there exists a unique affine map \(T_k:\mathbb R^n\to\mathbb R^m\) taking \(v_j\) to \(w_{j,k}\). It need not be injective or surjective. The midpoint equations in (5) nevertheless imply the actual affine equalities
\[
 h_k=T_k g,\qquad z'_{i,k}=T_k z_{i,k}.
 \tag{6}
\]
Indeed (3) is exact in a real vector space, and the affine coefficient identities determine the images under every affine map, including degenerate ones.

Because the original frame is fixed and all \(w_{j,k}\) lie in the fixed compact set L, the linear parts \(A_k\) of \(T_k\) are uniformly bounded: if \(V\) is the invertible matrix with columns \(v_j-v_0\) for \(j=1,\ldots,n\), then \(A_k=W_k V^{-1}\), where the columns of \(W_k\) are the bounded \(w_{j,k}-w_{0,k}\). The affine constant terms are likewise bounded.

From the finite samples and (6), for any \(x\in K\) we have
\[
 \operatorname{dist}(T_k x,L)
 \le \|A_k\|\min_i |x-z_{i,k}|
 \le C\epsilon_k r ,
 \tag{7}
\]
because each \(T_k z_{i,k}=z'_{i,k}\) belongs to L. Conversely, for every \(p\in L\) the last clause in (5) gives an i and \(y\in L\) with
\[
 p=T_k z_{i,k}+\epsilon_k(y-h_k),\qquad
 \operatorname{dist}(p,T_k K)\le\epsilon_k\operatorname{diam} L.
 \tag{8}
\]
Here \(h_k\in L\) was one of the existential witnesses. Thus \(T_k K\to L\) in Hausdorff distance. Compactness of the tuple set \(L^{n+1}\) gives a subsequence of the frames \(w_{j,k}\) converging simultaneously to points \(w_j\in L\). The corresponding affine maps converge coefficientwise to an affine map \(T\) taking \(v_j\) to \(w_j\), hence uniformly on the compact K. Equations (7)–(8) imply
\[
 T(K)=L .
 \tag{9}
\]
This is the required affine surjection. There is no need to ensure the transferred frames are nondegenerate in advance. Surjectivity on the full-dimensional target forces the linear part to have rank m and hence \(m\le n\).

Conversely every affine surjection \(T:K\to L\) preserves all positive \(\exists\forall\exists\) midpoint sentences: apply T to the first existential witnesses in K. For any assignment to the universal variables in L, choose preimages in K by surjectivity, and then map the final existential witnesses forward by T. Since T commutes with midpoint, true atomic equations remain true after the map; conjunctions and disjunctions preserve truth. Thus all such sentences true in K are true in L. This proves the exact positive-fragment affine-image criterion.

If K and L are elementarily equivalent in the midpoint-only language, apply (9) in each direction. The opposite surjection gives \(n\le m\); consequently \(n=m\) and the first T is invertible as an affine map. Conversely an invertible affine equivalence is an isomorphism of the midpoint structures. Theorem B follows.

Observe that the construction would also work with an affine frame in the affine hull when one of the convex sets is lower-dimensional, using its intrinsic dimension. We state the full-dimensional version matching the source, and the different-dimension assertion above is already enough for standard finite-dimensional bodies.

## 6. Bounded open convex sets in the pure midpoint language

The same argument gives an open-body theorem stronger than the literal P5 open-ball question in the original source.

**Theorem C.** Let \(K\subset\mathbb R^n\) be a nonempty bounded open convex set, and \(L\subset\mathbb R^m\) any nonempty open convex set, \(n,m\ge1\). If their pure midpoint structures are elementarily equivalent, then \(n=m\) and K and L are affinely equivalent. In particular an open convex set elementarily equivalent to the open unit ball in the pure midpoint language must be an open ellipsoid. This does not assume semialgebraicity, boundedness of L in advance, or primitive betweenness.

First we check that boundedness is a first-order property among open convex subsets, in this tiny language. The sentence
\[
 \exists a,b\ \bigl(a\ne b\ \land\
             \forall x\,\exists y\ [m(x,b)=m(y,a)]\bigr)
 \tag{10}
\]
asserts precisely that some nonzero vector \(v=b-a\) translates the set into itself, since its last equality is \(y=x+v\). A bounded set cannot have that property: repeatedly apply the translation starting at any point of the set, producing \(x+kv\) for all positive integers k.

Conversely let L be an unbounded open convex set with nonempty interior, and let \(D=\overline L\), a closed unbounded full-dimensional convex set. There is a nonzero recession direction v of D, in the elementary sense that \(D+t v\subset D\) for all \(t\ge0\). To see this, fix \(x_0\in D\), choose \(x_j\in D\) with \(|x_j-x_0|\to\infty\), and extract a limit v of the unit vectors \((x_j-x_0)/|x_j-x_0|\). For every \(x\in D\) and \(t\ge0\), take the convex combinations of x and \(x_j\) with coefficients \(t/|x_j-x_0|\) on the latter (for large j this coefficient lies in [0,1]); these converge to \(x+t v\). Closedness gives \(x+t v\in D\). Also \(L=\operatorname{int}D\), as for any full-dimensional open convex set. Translating any small interior ball in D by \(t v\) proves that \(L+t v\subset L\) for all \(t\ge0\). Choose a sufficiently small positive t so that \(a\) and \(b=a+t v\) both lie in an interior ball of L. The sentence (10) holds with that pair. Hence its negation exactly detects boundedness within the class of open convex sets.

If \(K\equiv L\) in the midpoint language and K is bounded open, (10) is false in K and therefore in L; the argument just given proves L is bounded. The finite net-cover construction of §5 now works for their **compact closures** with the witnesses still all in the original open sets. Indeed choose the frame \(v_j\) and g in K with an interior ball \(B_r(g)\subset K\), and choose the finite rational-coordinate samples \(z_i\in K\) that are an \(\epsilon r\)-net for \(\overline K\). This is possible by boundedness, rational density and density of K in its closure. The covering equation (4) holds for every p in K (in fact for every p in its closure), with \(y=g+(p-z_i)/\epsilon\) strictly inside that ball; hence (5) is a sentence true in the open K. It transfers to L. The witness tuples now live in L, but they are uniformly bounded and therefore have a convergent subsequence in \(\overline L\). Equations (7)–(8) applied to the closures show that the corresponding affine maps give
\[
 T(\overline K)=\overline L.
\]
For the second estimate, it initially holds for every \(p\in L\), and extends to \(p\in\overline L\) by continuity of distance to the compact \(T_k\overline K\). The first estimate holds on \(\overline K\) by the chosen net. All other bounds are those in the compact proof. The reverse transfer yields the opposite dimension inequality, so \(n=m\) and T is invertible. It sends the interiors of the two closures onto each other, thus \(T(K)=L\).

This proves the open-body assertion, and resolves Feldman §12 Problem P5 in a much weaker language than the original one (the original P5 assumes both open convex and \(\mathcal L_{\rm aff}\)-elementarily equivalent to the open ball). The theorem does not assert a classification of arbitrary unbounded open convex sets in the midpoint-only language, or of bounded convex sets that are neither open nor closed.

## 7. Additional scope and sources

The midpoint-only categoricity theorems are independent of the earlier virtual-projective interpretation. They work by finite rational affine identities and compactness of actual samples, not by naming betweenness, scalar ratios or independent frames in the language. The original source's Lemma 8.1 already encodes rational affine equalities using the full barycentric operation family; the padding argument above shows such equalities require only the midpoint. The source's Theorem 8.6 classifies arbitrary compact convex bodies using the richer affine language and stationary-simplex coordinates, and its P5 asks about open affine-ball categoricity (arXiv HTML lines 1037–1039). We credit these antecedents explicitly. Our distinct contribution is the full affine-image criterion by a positive midpoint-only \(\exists\forall\exists\) fragment on compact bodies and the corresponding categorical conclusions for all compact bodies and bounded open bodies. Section 2's product obstruction remains valid in every pure barycentric signature, so none of these theory-classification results should be confused with definability of the betweenness relation within one body.

Current broad midpoint-only/affine categoricity and P3 priority gate, and independent cold audits of §§5–6, pending.

## 8. A second obstruction: every full-dimensional polytope

The direct-product counterexample already settles P3 negatively. There is also an independent obstruction covering every polytope, including affine indecomposable simplices.

**Theorem D.** Let \(K\subset\mathbb R^n\), \(n\ge2\), be a convex set with nonempty interior that is semilinear, meaning that it is a finite Boolean combination of real affine linear equality or inequality conditions. This includes all full-dimensional polytopes, as well as open or unbounded convex polyhedral regions. Then geometric betweenness on K is not first-order definable, even with parameters, in the pure barycentric language containing all real \(C_\lambda\).

To prove this, note first that every pure barycentric term on K is a real affine linear expression in its tuple variables and parameters. Although the signature has symbols for all real \(\lambda\), any fixed formula uses only finitely many of them. Translating that formula to the ordinary coordinate space \(\mathbb R^n\), its atomic equalities become affine linear equations with fixed real coefficients, and its quantifiers over K become coordinate quantifiers restricted by the semilinear predicate defining K. Hence its definable relations, viewed in real coordinate spaces, are semilinear.

The last assertion is the classical quantifier elimination of linear real arithmetic (equivalently ordered real vector spaces with multiplication by fixed real constants), and can be verified by elementary Fourier–Motzkin elimination: finite Boolean combinations of affine equalities and inequalities are closed under complement and finite union; projecting a conjunction of linear constraints eliminates one coordinate by pairing its finitely many lower and upper bounds (with strictness whenever a bound is strict), while an exact equality permits substitution. Iterating and passing to disjunctive normal form at each finite Boolean step eliminates all quantified coordinates. Fixed arbitrary real coefficients and named parameters do not change this argument. Consequently definable sets are finite unions of convex polyhedral pieces, with strict or weak inequalities allowed on the pieces.

Choose an interior point o in K and two orthonormal directions \(e_1,e_2\), and choose a fixed \(\delta>0\) so that all the points in the following parameter family lie in a sufficiently small ball about o contained in K. For \(s,t,z\in(0,1)\), put
\[
 a=o,\qquad b=o+\delta(s e_1+e_2),\qquad
 x=o+\delta(z e_1+t e_2).
\]
Here \(\delta\sqrt 2\) less than the radius of that interior ball suffices. The actual betweenness condition is exactly
\[
 x\in[a,b]\quad\Longleftrightarrow\quad z=st
 \qquad(0<s,t,z<1).
 \tag{11}
\]
Indeed a point on the segment from a to b has displacement \(\theta\delta(se_1+e_2)\) with \(0\le\theta\le1\); comparison of the second coordinate forces \(\theta=t\), and the first gives \(z=st\).

If B were definable on K in the pure barycentric language, its restriction to this affine parameter family would be semilinear, because affine substitutions and restrictions by linear inequalities preserve semilinearity. But the multiplication graph in (11) is not semilinear. One elementary proof is that any convex subset of that graph cannot contain two points whose s-coordinates and t-coordinates both differ: the product of the averaged coordinates differs from the average of their products by the nonzero quantity \((s_1-s_2)(t_1-t_2)/4\), up to sign, so their midpoint lies outside the graph. It follows that on each nonempty convex subset of the graph, either s is constant everywhere or t is constant everywhere. Indeed if there are two different s-values, their t-values must coincide; a third point with different t would have to share its s-value with both, impossible. Thus the projection of any convex piece to the (s,t)-plane is contained in a single vertical or horizontal line. A finite union of such pieces cannot project onto the entire open square \((0,1)^2\), whereas (11) does. This contradicts semilinearity and proves Theorem D.

This second counterexample mechanism is distinct from the product argument: it covers, in particular, all full-dimensional simplices, which need not be affine products of lower-dimensional convex sets. Neither mechanism asserts nondefinability on every arbitrary nonpolyhedral indecomposable convex body. Classical ordered-vector-space / linear constraint elimination is credited; the new conclusion is its exact application to geometric betweenness. This does not conflict with Theorems B and C, which classify standard bodies by their midpoint-only theories without defining the betweenness relation itself.

## Final verification and priority receipts (January 2, 2027)

The exact original 8,114-byte rectangle/product counterexample was independently cold audited by comb, discovery, prior and the director. The additional midpoint-only and positive-fragment categoricity and bounded-open extension of §§5–6 were independently cold audited by comb, prior and the director, and §8 polyhedral/semilinear nondefinability by comb, prior and the director; no gap was found in the final 27,749-byte integrated mathematical text. The audits explicitly reconstructed rational affine equations via balanced midpoint terms with dyadic padding, positive ∃∀∃ net-cover sentences, limiting affine maps and reverse-dimension argument, recession direction and boundedness detection, and the multiplication-graph obstruction. The live 11:10 UTC WRS (14,045 records) and AIRR (5,377 records) title/abstract gate searching pure barycentric betweenness definability, midpoint categoricity/elementary equivalence and related broad aliases returned no matching result; the exact Feldman source, classical Feferman–Vaught product antecedent and ordered-vector-space linear quantifier elimination were verified and credited. The stronger language compact categoricity of the original source is explicitly distinguished from midpoint-only categoricity here. The article resolves literal P3 negatively, additionally all polyhedral domains, and supplies an independent positive pure-midpoint standard-body affine categoricity/positive affine-image preorder and bounded open analogue (P5 in an even weaker language). No claims about categoricity of nonstandard models or arbitrary unbounded open sets are made. These are independent internal mathematical and scoped priority checks, not external peer review or machine-checked formalization.
