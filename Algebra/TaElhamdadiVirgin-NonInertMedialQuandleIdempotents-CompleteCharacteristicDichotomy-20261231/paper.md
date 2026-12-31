# A complete idempotent theorem for non-inert medial quandle rings

Blake Stone — 31 December 2026

## Abstract

We classify the idempotents of quandle rings of non-inert medial quandles over every integral domain. In characteristic different from two, every nonzero idempotent is a quandle basis element. In characteristic two, the nonzero idempotents are exactly the sums, with coefficient one, of arbitrary finite nonempty pairwise-commuting sets of quandle elements. The proof begins with the semi-latin Alexander quandle of an arbitrary torsion-free abelian group. In its ordinary group algebra, the quandle idempotent equation is a product of two linear pushforwards. The Newton polytope equation forces the two affine maps to split each exposed edge into complementary scalar contractions. Examination of the first nonzero gap in the edge support rules out every such contraction unless the two scalars equal one half and the ground ring has characteristic two. Lực Ta's recent embedding theorem then transfers the classification to all non-inert medial quandles. This is a full idempotent counterpart on the non-inert class of the zero-divisor theorem of Ta (2026), not a claim for finite or inert medial quandles.

## 1. Statement and previous work

A quandle ring k[Q] over a commutative integral domain k is the free k-module on symbols e_x, x∈Q, with the bilinear product e_x*e_y=e_{x*y}. This product is generally nonassociative. A nonzero idempotent is an element u satisfying u*u=u; the basis elements e_x are always idempotent. The term *trivial* means a basis element (we will account separately for zero). No topology or completion is involved: each element has finite support.

For a torsion-free additive abelian group A and automorphism \phi of A, write \psi=I-\phi. The associated Alexander quandle has law
\[
 x*y=\phi(x)+\psi(y),\qquad x,y\in A.
\]
It is semi-latin precisely when \psi is injective (left multiplication maps are then injective; right multiplication maps always are bijective). We do not assume it is latin, or that A is finitely generated, or that A admits an order compatible with \phi.

**Theorem A.** Let A be any torsion-free abelian group, \phi an automorphism and \psi=I-\phi injective. Define the subgroup
\[
 H=\{h\in A:2\phi(h)=h\}.
\]
For every integral domain k the idempotents in k[Alex(A,\phi)], including zero, are exactly:
* if char k≠2, zero and e_x for x∈A;
* if char k=2, zero and all sums \(\sum_{x\in S}e_x\), where S is any finite nonempty subset of a single coset of H.

Here the equality defining H is in the abelian group A, not a scalar identity in the coefficient ring. In particular H may be nonzero in characteristic two even though A is torsion-free.

A quandle is *medial* if \((a*b)*(c*d)=(a*c)*(b*d)\) for all a,b,c,d; it is *inert* if two distinct quandle elements act identically by right multiplication on some nonempty finite subset in the setwise sense specified by Ta, Definition 2.2. We use Ta's actual Theorem 4.3 (arXiv:2610.20306v1), which identifies non-inert medial quandles precisely as those that embed into a latin (equivalently for this purpose semi-latin) Alexander quandle of a torsion-free abelian group.

**Theorem B.** Let Q be any non-inert medial quandle, and k any integral domain. Then:
* If char k≠2, its only nonzero idempotents are the basis elements e_x.
* If char k=2, its nonzero idempotents are precisely the sums \(\sum_{x\in S}e_x\) for finite nonempty S⊂Q satisfying \(x*y=y*x\) for every x,y∈S.

The second condition is intrinsic and independent of any choice of Alexander embedding.

The recent work of Elhamdadi, Ta and Virgin, *Fourier Analysis and Idempotents in Quandle Algebras*, arXiv:2609.03799v1, Theorems 4.3 and 5.4, proves triviality of idempotents over Z for semi-latin Takasaki quandles and medial commutative quandles, respectively, using Fourier methods and reduction to finite groups. Ta's *The zero divisor and augmentation conjectures for medial quandle rings*, arXiv:2610.20306v1, Theorem 4.3 establishes the zero-divisor theorem and the embedding just stated, and Theorem 6.7 establishes the separate augmentation conjecture for medial quandles over an appropriate class of coefficient rings. Those results concern different properties; augmentation one does not imply an element is a basis element. We use the embedding as an antecedent to pass to all non-inert medial quandles. The present theorem addresses the idempotent property itself for the entire non-inert medial class, with the exact characteristic-two alternative. No result about arbitrary finite semi-latin quandles is asserted.

## 2. Newton polytope identities over torsion-free groups

We use the ordinary associative group algebra k[A] only as a device to express the quandle product. It has the same underlying free k-module, with ordinary product \(e_x e_y=e_{x+y}\). If f and g are nonzero finite-support elements of k[A], their product is nonzero. Indeed their finite supports generate a finitely generated torsion-free abelian subgroup B of A; by the structure theorem, B is free abelian of finite rank, and k[B] is a Laurent polynomial ring over the integral domain k, hence a domain. This also proves the nonvanishing assertion without any finite generation hypothesis on A.

Since A is torsion-free, the natural map \(A\to A\otimes_{\mathbb Z}\mathbb Q\) is injective. For a nonzero finite-support f, define its Newton polytope \(P(f)\) as the real convex hull of its support in \(A\otimes_{\mathbb Z}\mathbb R\). All polytopes under discussion lie in a finite-dimensional real subspace, generated by the finite supports and the images necessary for the argument.

For any two nonzero elements of k[A],
\[
 P(fg)=P(f)+P(g), \tag{1}
\]
where the right side is the Minkowski sum. We give a proof that includes coefficient cancellation. Fix a real linear functional l on a finite-dimensional subspace containing both supports. The maximum l-value of any nonzero product term is at most the sum of the maxima for f and g. Let f_l and g_l denote the nonzero subpolynomials supported on these maximizing faces. Their ordinary product is nonzero by the preceding group-algebra argument. Every product term achieving the sum of the maxima necessarily comes from a pair of maximizing support points, so the maximizing-face subpolynomial of fg is exactly f_l g_l. Consequently it does achieve that maximum. Thus the support functions of P(fg) and P(f)+P(g) agree for every l, proving (1) by the standard separation characterization of compact convex sets. We have also proved the maximizing-face product identity:
\[
 (fg)_l=f_l g_l. \tag{2}
\]

If L:A→A is injective additive, define the ordinary group algebra map \(L_\# f=\sum_x c_x e_{Lx}\) when \(f=\sum_x c_xe_x\). Injectivity prevents any collisions of individual support points; hence \(P(L_\#f)=L P(f)\). Exposed faces of the latter polytope are exactly images of maximizing faces of P(f) under the pulled-back functional. This is valid equally for real linear extensions on the finite-dimensional subspaces.

For an Alexander quandle, its bilinear product can be written, on this underlying module, as
\[
 f*g=(\phi_\# f)(\psi_\# g)
\]
using the ordinary product on the right. This follows directly on basis pairs and hence by bilinearity. A nonzero idempotent u therefore satisfies the ordinary-product equation
\[
 u=(\phi_\# u)(\psi_\# u). \tag{3}
\]
Both factors are nonzero since \phi and \psi are injective. Writing P=P(u), (1) and (3) give the exact polytope identity
\[
 P=\phi P+\psi P. \tag{4}
\]

A translation by any a∈A, \(x\mapsto x+a\), is a quandle automorphism since \phi+\psi=I. We may thus translate a point of the support to zero before analyzing (4), without changing idempotence or support differences. Assume from now on that 0∈supp(u). Because both \phi P and \psi P contain zero, (4) implies \phi P⊂P and \psi P⊂P. In particular the rational linear span of supp(u) and its corresponding finite-dimensional real span V are invariant under \phi and \psi. The extended maps are injective on the respective spans: for rational vectors this is immediate by clearing denominators, and the real matrices of these rational linear maps have the same rank. Thus their restrictions to V are invertible linear maps (not necessarily determinant-one or integral on a chosen lattice). All subsequent arguments take place on this one finite-dimensional V.

## 3. Complementary contractions on every exposed edge

Assume P is not a single point, and let E=[v,w] be any one-dimensional face of P; if P has dimension one, allow E=P itself. Every face of a polytope is exposed, so choose a real linear functional l whose maximizing face on P is exactly E. In the dimension-one case l=0 on V is allowed. Write e=w-v≠0 for its direction. Let F and G respectively be the maximizing faces of the same P for the pulled-back functionals l∘\phi and l∘\psi.

For each x∈E, \phi+\psi=I and (4) give
\[
 l(x)=h_P(l)=h_P(l\circ\phi)+h_P(l\circ\psi)
       =l(\phi x)+l(\psi x).
\]
Each summand on the right is separately at most the corresponding maximum. Equality of their sum forces equality in both inequalities. Thus every x∈E lies in both F and G.

The maximizing face of a Minkowski sum equals the sum of the respective maximizing faces; this follows from the same equality-of-maxima argument for pairs. By (4),
\[
 E=\phi F+\psi G. \tag{5}
\]
Since F and G contain E, each has dimension at least one. Fix a point of \psi G in (5); a translate of \phi F is contained in the one-dimensional segment E. Since \phi is injective on V, F has dimension at most one. The same argument for \psi shows that G has dimension at most one. Hence F and G are one-dimensional faces of P containing the edge E. They must both equal E (a face cannot properly contain a different face of the same dimension; here each is a segment, and a proper face of a segment is an endpoint).

In particular, the cross point \phi w+\psi v lies in E by (5), and equals \(v+\phi e\). Therefore, for some real \lambda∈[0,1],
\[
 \phi e=\lambda e,\qquad \psi e=(1-\lambda)e.
\]
The injectivity of both maps and e≠0 force
\[
 0<\lambda<1. \tag{6}
\]
This conclusion holds for every edge of P, even though the value of \lambda could at this point depend on the edge.

## 4. The first-gap obstruction

Let u_E be the nonzero subpolynomial of u with support on E. Its endpoint coefficients c_v and c_w are nonzero because the vertices of the convex hull of a finite set belong to that set. Every support point on E has the form v+t e, 0≤t≤1, with a finite collection of parameters t that includes 0 and 1. Let
\[
 \delta=\min\{t>0:v+te\in\operatorname{supp}(u_E)\}.
\]
Its coefficient c_\delta is also nonzero.

By (2), applied to the ordinary-product expression (3) using the functional l of Section 3, the exposed-face equality of signed coefficient polynomials is
\[
 u_E=(\phi_\# u_E)(\psi_\# u_E). \tag{7}
\]
Indeed the maximizing faces in the two factors are respectively \phi F=\phi E and \psi G=\psi E, with no support collisions because the maps are injective. Equation (7) is an equality of coefficients in the ordinary group algebra, and its product support is indexed along E by the parameters \lambda t_1+(1-\lambda)t_2 from two support parameters of u_E. The parameter zero has coefficient c_v². We focus on positive parameters strictly smaller than \delta, none of which can occur on the left.

If \lambda<1/2, the smallest positive parameter possible on the right is \lambda\delta<\delta, and it comes from exactly one ordered pair: \(t_1=\delta,t_2=0\). This is because the smallest nonzero contribution from the second factor is \((1-\lambda)\delta>\lambda\delta\), and a larger positive parameter from the first factor or two positive terms cannot equal \lambda\delta. Its coefficient is \(c_\delta c_v\ne0\) in the integral domain. This contradicts (7). If \lambda>1/2, the same argument with the two factors reversed gives the identical contradiction.

Hence \lambda=1/2. The right side of (7) now has at parameter \delta/2 exactly the two pairs \((t_1,t_2)=(\delta,0),(0,\delta)\), with coefficient
\[
 2c_\delta c_v.
\]
Both factors c_\delta and c_v are nonzero, and k is an integral domain. This coefficient is nonzero unless char k=2. As \delta/2<\delta, it again contradicts (7) in all characteristics other than two.

Thus a nonsingleton support is impossible in characteristic different from two. A nonzero singleton-support element has the form c e_x, and idempotence says c²=c; in an integral domain this gives c=1. The zero element is also idempotent. This proves the first part of Theorem A.

## 5. Exact characteristic-two classification

Suppose now char k=2. Sections 3–4 show that for every edge direction e of P one has \phi e=e/2 in the ambient real vector space. Edge directions of a polytope span its translation space V: the graph of vertices and edges of a polytope is connected, so differences of vertices lie in the span of edge directions; as the vertices affinely span the polytope, this span is all of V. Therefore \phi equals \frac12 I on V, and likewise \psi equals \frac12 I on V. Since A injects into its rational tensor space, the resulting relation \(2\phi(x-y)=x-y\) holds in A for every pair x,y of support points. Undoing the translation from Section 2, the support is contained in a single coset of the subgroup H of Theorem A. This conclusion also holds for a singleton support.

Conversely, on any such coset, the quandle product is pairwise symmetric. Indeed for arbitrary x,y∈A,
\[
 (x*y)-(y*x)=(2\phi-I)(x-y).
\]
It vanishes exactly when x-y∈H. Consider any finite-supported element \(u=\sum_{x\in S}c_xe_x\) with S in a coset of H. All off-diagonal terms in its quandle square occur in equal pairs e_{x*y}=e_{y*x} with equal coefficient c_xc_y. In characteristic two these paired terms cancel. The diagonal terms remain because e_x*e_x=e_x. Consequently
\[
 u*u=\sum_{x\in S}c_x^2e_x.
\]
The equality u*u=u is now equivalent to c_x²=c_x for each x. In an integral domain each nonzero such coefficient is 1. Thus the idempotents supported in a coset are precisely the sums in Theorem A, and every such sum is indeed idempotent. Necessity was already proved by the edge argument, completing Theorem A in all characteristics.

This alternative is nonvacuous. For example, let A=(\mathbb Q,+), \phi=\frac12 I, and k have characteristic two; this is the commutative midpoint quandle, semi-latin and latin, and H=A. Every nonempty finite sum of distinct basis elements is then idempotent. In contrast, when \phi=-I (the Takasaki/core quandle of a torsion-free abelian A), H=\{h:3h=0\}=\{0\}, so no nontrivial idempotents occur even in characteristic two. The latter recovers the torsion-free part of the integral Takasaki result in a larger coefficient-ring scope. In the original question about Core of an infinite field, characteristic-zero additive groups are torsion-free; the conclusion here does not apply to the positive-characteristic additive groups used by Churchill et al. for their counterexamples.

## 6. Passing to all non-inert medial quandles

Let Q be a non-inert medial quandle. If Q is empty, its quandle ring consists of zero, and the conclusion is vacuous. Otherwise Ta's Theorem 4.3 yields an injective quandle homomorphism \(\iota:Q\hookrightarrow Alex(A,\phi)\) for some torsion-free abelian A and semi-latin Alexander operation (indeed a latin embedding is available). This extends, by sending \(e_x\mapsto e_{\iota(x)}\), to an injective k-linear quandle-ring homomorphism: preservation of product holds on basis pairs and injectivity follows from linear independence of distinct basis elements. An idempotent in k[Q] is therefore represented by an idempotent of the ambient Alexander quandle ring with the same coefficients and support size.

If char k≠2, Theorem A implies that every nonzero such element has only a single nonzero coefficient, equal to 1. Pulling back, it is a basis element of k[Q].

If char k=2, Theorem A implies that every nonzero such element is a finite sum of distinct basis elements with coefficient 1 whose support images are pairwise commuting, since they lie in a coset of H. Since \iota is an injective quandle homomorphism, \iota(x)*\iota(y)=\iota(y)*\iota(x) implies x*y=y*x in Q. Thus the original support is a pairwise-commuting set. Conversely, any finite nonempty pairwise-commuting set S in Q gives an idempotent \(\sum_{x\in S}e_x\) in characteristic two by the same off-diagonal pairing cancellation used in Section 5, without requiring any embedding. This proves Theorem B.

In particular, for a non-inert medial Q and characteristic-two domain k, every nonzero idempotent is trivial if and only if no distinct pair x,y commutes in the quandle. For every characteristic other than two, no such additional condition is needed. This is the precise class restriction: inert medial quandles (including all nontrivial finite ones) are not covered by the theorem.

## References and exact scope

* Lực Ta, *The zero divisor and augmentation conjectures for medial quandle rings*, arXiv:2610.20306v1, 14 October 2026, https://arxiv.org/pdf/2610.20306. Actual Definition 2.2; Proposition 3.1; Theorem 4.3, p.8 (non-inert/embedding/zero-divisor characterizations); Theorem 6.7, p.12 (augmentation conjecture, distinct property). The embedding theorem is essential antecedent work, not part of our new proof. Ta's Fourier identity for finite Alexander quandles, Proposition 5.1, is another representation of the standard product identity used here.
* Mohamed Elhamdadi, Lực Ta and Bryce Virgin, *Fourier Analysis and Idempotents in Quandle Algebras*, arXiv:2609.03799v1, 3 September 2026, https://arxiv.org/pdf/2609.03799. Actual Theorems 4.3 and 5.4 establish the integral idempotent conjecture for semi-latin Takasaki and medial commutative quandles. Their results are credited and no first integral Takasaki or commutative result is claimed. The full torsion-free semi-latin Alexander result for arbitrary automorphisms and coefficient domains, followed by the non-inert medial classification, is the scope here.
* Birama Sangare and Lực Ta, *Idempotents, automorphism groups, and commutator widths of quandle algebras*, arXiv:2608.01550v2, 11 August 2026, https://arxiv.org/abs/2608.01550, DOI https://doi.org/10.1142/S0219498828501307. Actual Theorem 3.8 and Corollary 3.9 prove the ordered commutative-quandle idempotent result in characteristic different from two by a second-largest midpoint argument. This is a direct antecedent of the first-gap coefficient mechanism in the commutative special case; the extension to arbitrary complementary Alexander maps via exposed-face geometry and the full non-inert medial classification are the scope here.
* Valeriy Bardakov and Mohamed Elhamdadi, *Idempotents and Powers of Ideals in Quandle Rings*, arXiv:2601.07057v3, https://arxiv.org/abs/2601.07057, proves triviality for Core(Z) over integral-domain coefficient rings. This is a special antecedent; no first such result is claimed.
* Gregory Churchill, Indu Rasika Churchill, Neranga Fernando and Bhitali Kousik, *A further study of quandles and quandle rings*, arXiv:2608.09149v2, https://arxiv.org/pdf/2608.09149, Question 1.7 as reported from Bardakov–Elhamdadi, and Example 3.1 / Remark 3.2: positive-characteristic infinite-field core rings can have nontrivial idempotents. Our characteristic-zero additive-field consequence is compatible with those examples; no new negative answer to the already-refuted unrestricted question is claimed.
* The ordinary Newton-polytope Minkowski formula and face-product identity, finite-domain group-algebra fact, and elementary polytope geometry are standard. The new mechanism here is the exact complementary-edge contraction reduction to a first-support-gap obstruction (whose midpoint case is antecedent in Sangare–Ta), and its idempotent classification and embedding consequence.

No assertion of triviality for arbitrary semi-latin quandles with torsion, no assertion of the full (false) integral semi-latin idempotent conjecture, and no claim of a new general zero-divisor or augmentation theorem are made.
