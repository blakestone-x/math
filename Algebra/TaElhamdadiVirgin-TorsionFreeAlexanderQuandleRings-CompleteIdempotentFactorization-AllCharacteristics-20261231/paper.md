# Complete idempotent factorization in torsion-free abelian Alexander quandle rings

Blake Stone — 31 December 2026

## Abstract

For the Alexander quandle of any torsion-free abelian group A and any automorphism \phi, we describe all idempotents over every integral domain, without requiring left cancellation or any finite generation condition. Apart from zero and an arbitrary translation, an idempotent factors in the ordinary group algebra into a finite orbit-constant polynomial on the subgroup of \phi-periodic elements, whose pushforward under I−\phi is the identity basis element, and, only in characteristic two, a finite indicator polynomial on the subgroup where \phi acts as division by two. Both parts have explicit descriptions. The proof shows why cancellation in noninjective pushforwards does not obstruct classification: iterating the pushforward under I−\phi eventually yields an injective stable rational span. A backward argument using Newton polytopes, a determinant-volume comparison on the roots-of-unity part, and a rational-function invariance lemma then recovers the full factorization. This extends our companion's non-inert medial theorem on the torsion-free Alexander side; it does not assert a classification of arbitrary inert medial quandles with torsion.

## 1. Setting and theorem

Let A be an arbitrary torsion-free additive abelian group and k a commutative integral domain. Let \phi∈Aut(A) and \psi=I-\phi; we no longer assume \psi injective. The Alexander quandle has law \(x*y=\phi(x)+\psi(y)\). As in the companion, identify the underlying free k-module of its quandle ring with the ordinary group algebra k[A] on symbols e_x, where ordinary multiplication is \(e_xe_y=e_{x+y}\). For any additive endomorphism L, use the ordinary group-algebra pushforward \(L_\#(\sum c_xe_x)=\sum c_xe_{Lx}\); this may combine and cancel coefficients when L is not injective. The ordinary and quandle products are distinct, and a quandle idempotent u satisfies
\[
 u=(\phi_\#u)(\psi_\#u). \tag{1}
\]
All elements have finite support.

Define the two subgroups of A
\[
 P=\{x:\phi^n x=x\text{ for some integer }n\ge1\},\qquad
 H=\{x:2\phi(x)=x\}.
\]
The subgroup P consists of periodic elements under \phi. It is closed under addition and inverses by taking common multiples of periods, and is invariant under \phi,\phi^{-1},\psi. The subgroup H is also invariant under these maps; on H, both \phi and \psi equal division by two, well-defined as a group automorphism of H, since \(2\phi(h)=h\) and \(\phi^{-1}(h)=2h\). Their intersection is zero: if \(h\in H\) and \(\phi^n h=h\), then \(2^n\phi^n h=h\) implies \((2^n-1)h=0\), and A is torsion-free.

**Theorem.** The nonzero idempotents of the quandle ring k[Alex(A,\phi)] are exactly the following ordinary group-algebra products:
\[
 \boxed{u=e_a\,v\,w,} \tag{2}
\]
where \(a\in A\), \(v\in k[P]\) satisfies
\[
 \phi_\#v=v,\qquad\psi_\#v=e_0, \tag{3}
\]
and w is specified by the characteristic:
* If char k≠2, \(w=e_0\).
* If char k=2, \(w=\sum_{h\in S}e_h\) for an arbitrary finite nonempty S⊂H.

No uniqueness of the translation a or of this parametrization is asserted. Conversely every choice satisfying (2)–(3) gives an idempotent. The factor v is nonzero, has finite support, and is easy to describe explicitly by periodic orbits (Section 7).

For a semi-latin Alexander quandle \psi is injective, so (3) forces v=e_0. Thus the theorem reduces to the companion's exact characteristic dichotomy in that case. It also recovers the arbitrary trivial quandle \phi=I: P=A, H=\{0\}, and (3) then simply says the coefficients sum to one.

The source context is the work on idempotents in Alexander quandle algebras by Elhamdadi, Ta and Virgin (arXiv:2609.03799v1), Sangare–Ta (arXiv:2608.01550v2) and Ta (arXiv:2610.20306v1). Our companion, *A complete idempotent theorem for non-inert medial quandle rings*, proves the torsion-free semi-latin classification from Newton-polytope edge geometry and transfers it via Ta's embedding theorem. The present theorem removes the semi-latin assumption for the entire torsion-free abelian Alexander family, by a different additional argument controlling noninjective cancellations. The finite and torsion-bearing results of the preceding authors are not subsumed by this torsion-free statement.

## 2. Preliminary Newton facts and the stable-image reduction

The ordinary group algebra of any torsion-free abelian group over k is a domain: any two finite supports generate a finitely generated free abelian subgroup, whose group algebra is a Laurent polynomial ring over k. For two nonzero elements f,g, their Newton polytopes satisfy \(P(fg)=P(f)+P(g)\) in the real tensor space, because the product of any two maximizing-face subpolynomials is nonzero. This was proved in full in the companion; in particular no cancellation of an entire leading face occurs.

For an injective additive map L, \(P(L_\#f)=L P(f)\). For a noninjective L only the inclusion \(P(L_\#f)\subseteq L P(f)\) holds when \(L_\#f\ne0\); this distinction is important below.

For any nonzero finite-support element f let \(V_f\) be the rational vector subspace spanned by differences of points in its support, in \(A_\mathbb Q=A\otimes_{\mathbb Z}\mathbb Q\). It is finite-dimensional. We use the same symbol for the corresponding real vector space upon extension to real scalars when discussing polytope geometry. For convenience translations can place one support point at zero: translation by any a∈A is a quandle automorphism, because \phi+\psi=I.

If f is a nonzero idempotent, let g=\psi_\# f. Then \(g\ne0\), since (1) would otherwise give f=0. Moreover g is idempotent: \psi commutes with \phi, \psi and the quandle operation, so applying \psi_\# to (1) yields \(g=(\phi_\#g)(\psi_\#g)\). As \phi is injective, the *exact* ordinary-product Newton equality is
\[
 P(f)=\phi P(f)+P(g). \tag{4}
\]
Here P(g) is the polytope of the actual pushforward after all coefficient cancellations, not the generally larger polytope \psi P(f).

Taking spans of differences in (4) gives
\[
 V_f=\phi V_f+V_g .
\]
Indeed taking either summand fixed realizes all the differences from the other, and all differences of the Minkowski sum lie in the sum of the respective spans. As \phi is injective and \(V_f\) is finite-dimensional, this implies
\[
 \phi V_f=V_f,\qquad V_g\subseteq V_f,\qquad \psi V_f\subseteq V_f. \tag{5}
\]
Also, because the support of g is contained in the image of the support of f under \psi, \(V_g\subseteq\psi V_f\).

For any given nonzero idempotent u set \(u_j=\psi_\#^j u\), \(j\ge0\). All u_j are nonzero idempotents, by the preceding argument. Each \(V_{u_j}\) lies in \(\psi^j V_u\). The decreasing sequence of vector spaces \(\psi^j V_u\) stabilizes, at some finite N, at \(W=\psi^N V_u=\psi^{N+1} V_u\); this follows from finite dimension and invariance. Both \phi,\phi^{-1} preserve W (they commute with \psi), and \psi is invertible on W as a linear map. After translating u_N by any one of its support points, it lies in the quandle ring of the torsion-free subgroup \(B=A\cap W\) in the rational tensor space. The subgroup is \phi-invariant in both directions, and \psi is injective on it, since \psi|_W is injective. Hence the companion's semi-latin theorem applies to that translation of u_N: in characteristic different from two the element is a basis element; in characteristic two it is supported within a coset of the half-eigen subgroup with all coefficients one.

In particular \(V_{u_N}\) lies in the rational span of H in characteristic two, and is zero in other characteristics. We now prove a backward step showing that such a conclusion on the terminal pushforward recovers the complete descriptions for earlier ones, even when \psi combines many terms.

## 3. Backward linear-algebra lemma

Take any nonzero idempotent f, put \(g=\psi_\# f\), and abbreviate \(V=V_f\), \(E=V_g\). We know (4)–(5). Suppose that on E:
* if char k≠2, the restriction of \phi has finite order;
* if char k=2, the restriction is annihilated by
\[
 (2\phi-I)(\phi^m-I)
 \tag{6}
\]
for some positive integer m.

These are the inductive conditions. They hold on \(E=V_{u_N}\) in the stable-base case by the preceding discussion (taking m=1 when E is zero). All linear algebra in this section is over the rationals, regardless of char k.

Translate f by one of its support points to arrange its support in V; g then translates by the corresponding \psi-image, so both polytopes lie in V and (4) remains true. This is harmless because translations preserve the quandle idempotent identity. Project (4) onto V/E. The projected P(g) is a single point. Consequently an affine map with linear part the induced \bar\phi maps the projected P(f) bijectively onto itself. This projected polytope is full-dimensional in V/E, since the differences of the support of f span V. A bijective affine map of a finite-dimensional polytope permutes its finite vertex set, so a suitable positive power fixes every vertex. The vertices affinely span the ambient space; hence that power is the identity affine map. Its linear part is the identity as well. Thus for some n≥1,
\[
 (\phi^n-I)V\subseteq E. \tag{7}
\]
This includes the zero-dimensional quotient.

In characteristic different from two, the hypothesis on E and (7) imply that the linear map on V is annihilated by \((\phi^m-I)(\phi^n-I)\) for some m. In particular all its complex eigenvalues are roots of unity, and \(|\det(\phi|_V)|=1\).

In characteristic two, (6)–(7) imply that the linear map on V is annihilated by
\[
 (2\phi-I)(\phi^m-I)(\phi^n-I).
\]
The polynomials \(2X-1\) and \((X^m-1)(X^n-1)\) are coprime over \mathbb Q. The standard coprime-factor decomposition of an annihilated linear map (by a Bezout identity) therefore gives an invariant direct sum
\[
 V=V_{\mathrm{half}}\oplus V_{\mathrm{per}}, \tag{8}
\]
where \phi equals \frac12 I on \(V_{\mathrm{half}}\), and every complex eigenvalue of \phi on \(V_{\mathrm{per}}\) is a root of unity. We do not yet claim finite order on the latter space (the polynomial may allow nontrivial Jordan blocks). Its determinant has absolute value one. In the characteristic-different-from-two case read (8) with \(V_{\mathrm{half}}=0\) and \(V_{\mathrm{per}}=V\).

Project (4) onto \(V_{\mathrm{per}}\) along \(V_{\mathrm{half}}\). Write C for the projected P(f) and D for the projected P(g), and \phi_{\mathrm{per}} for the restriction. Because the decomposition is invariant,
\[
 C=\phi_{\mathrm{per}} C+D. \tag{9}
\]
The projected polytope C is full-dimensional in \(V_{\mathrm{per}}\). The determinant condition means \phi_{\mathrm{per}} C has the same relative Euclidean volume as C. For each d∈D, its translate \(\phi_{\mathrm{per}} C+d\) is contained in C by (9), with equal volume. Two full-dimensional compact convex sets, one contained in the other, of equal volume must be equal: any point of the larger set outside the smaller is at positive distance from it, and blending that point with an interior point of the larger produces positive interior volume outside. Thus every such translate equals C. A compact nonempty set cannot be invariant under a nonzero translation, so D has only one point. If \(V_{\mathrm{per}}\) has dimension zero, the same conclusion is automatic.

We have proved
\[
 \operatorname{supp}(g)\ \text{projects to a single point }b\in V_{\mathrm{per}}. \tag{10}
\]
In characteristic different from two this already says that g is a basis element: it has singleton support and its own nonzero idempotent equation forces its coefficient to be 1. In characteristic two it says that the support differences of g lie in \(V_{\mathrm{half}}\). On those differences \phi is division by two and the quandle product is pairwise commutative. As in the companion, cancellation of off-diagonal square terms in characteristic two then gives that every nonzero coefficient of g equals 1. This uses only the equality \(2\phi(h)=h\) for actual group-element differences, which follows by injectivity of A into its rational tensor space. At this stage g is a finite indicator supported in an affine coset of \(V_{\mathrm{half}}\).

In particular the possibly colliding pushforward in (4) has been controlled by its *actual* projection; no equality with the uncancelled image \psi P(f) has been used.

## 4. Backward factorization lemma

Continue with the coordinates chosen in Section 3, so both supports are in the rational space V of (8). For this step we work in the ordinary group algebra k[V], using V as an additive rational group. The original elements lie in its subalgebra corresponding to actual elements of A, but the projections of their individual support coordinates need not yet lie in A. The group algebra k[V] is again a domain by the torsion-free argument. We will recover the actual group coordinates explicitly before finishing.

For brevity write \(U=V_{\mathrm{per}}\), \(J=V_{\mathrm{half}}\). By (10), write
\[
 g=e_b\,G_0,\qquad b\in U,\quad G_0\in k[J].
\]
In characteristic two G_0 is a nonempty finite indicator, all nonzero coefficients 1. In characteristic different from two J=0 and \(G_0=e_0\).

Decompose f by the U-coordinates:
\[
 f=\sum_{r\in\mathcal R}e_r f_r,\qquad f_r\in k[J]\setminus\{0\},
\]
where \mathcal R is a nonempty finite subset of U. Because \phi preserves both summands, the idempotent equation \(f=(\phi_\#f)g\) gives, with \(T(r)=\phi_{\mathrm{per}}r+b\),
\[
 f_{T(r)}=(\mathrm{half}_\# f_r)G_0,\qquad r\in\mathcal R. \tag{11}
\]
Here half denotes division by two on the rational space J, and on J=0 it is the identity. Since T is injective, distinct r cannot cancel into one U-coordinate; the individual RHS is nonzero by the domain property. Thus the set of U-coordinates of the product is exactly T(\mathcal R), which equals \mathcal R by idempotence. In particular T permutes a finite set, so all its orbits therein are finite cycles.

Differences of the points of \mathcal R span U: this follows by projecting the support of f, whose differences span V. A common power of T fixes every point of \mathcal R, so the same power of its linear part \phi_{\mathrm{per}} fixes all differences and is the identity on U. Thus \phi_{\mathrm{per}} actually has finite order on U, stronger than the determinant conclusion established in Section 3.

In characteristic two define \(G=2_\#G_0\in k[J]\); then \(G=G_0^2\) in the ordinary algebra, because G_0 has coefficients 0 or 1 and mixed terms cancel under the ordinary square. Also \(\mathrm{half}_\#G=G_0\). Hence
\[
 G=(\mathrm{half}_\#G)G_0. \tag{12}
\]
In characteristic different from two set \(G=e_0\), and (12) remains valid.

Divide (11) by (12) in the fraction field of the domain k[J] to obtain
\[
 f_{T(r)}/G=\mathrm{half}_\#(f_r/G).
\]
The automorphism half of J induces an automorphism of this fraction field. Iterating around the finite T-cycle through r of length q≥1 yields
\[
 f_r/G=\mathrm{half}_\#^q(f_r/G). \tag{13}
\]
The following elementary lemma determines all such invariant ratios.

**Lemma.** Let J be any finite-dimensional rational vector space. If nonzero Laurent-group-algebra elements a,d∈k[J] of finite support satisfy \(a/d=\mathrm{half}_\#^q(a/d)\) for some q≥1, then a is a constant multiple of d, with constant belonging to the fraction field of k.

To prove this, cross-multiply the equality. Choose a rational linear functional L:J→\mathbb Q separating all the distinct points in the union of the two supports; such a functional exists by avoiding finitely many proper rational hyperplanes. Multiply L by a positive integer to make all these finitely many values integral. Its group-algebra pushforward sends a,d to nonzero Laurent polynomials A(t),D(t) with distinct support exponents for distinct input support points, and sends their half-scaled supports to the same exponents divided by \(2^q\). Apply the pushforward to the cross-multiplied equation and then substitute \(t\mapsto t^{2^q}\) to clear the fractional exponents. In the one-variable rational-function field over Frac(k), this says
\[
 A(t)/D(t)=A(t^{2^q})/D(t^{2^q}).
\]
A nonconstant rational function cannot satisfy this identity. In reduced polynomial numerator and denominator form over the coefficient field, its degree is the larger of the two polynomial degrees. Under substitution \(t\mapsto t^{2^q}\), the degrees multiply by \(2^q\), and coprimality is preserved by substituting into a polynomial Bezout identity. Equality is therefore possible only at degree zero. Thus A(t)=cD(t), and since L was injective on the union of supports, coefficient comparison implies a=cd. This proves the lemma, including the case J=0 where all ratios are constants directly. \square

Applying the lemma to (13) gives \(f_r=c_r G\), with \(c_r\ne0\). Since G has coefficient 1 at each of its support points, comparison at any such point shows \(c_r\in k\), not merely its fraction field. Substituting back into (11) and using (12) yields \(c_{T(r)}=c_r\). Put
\[
 V_0=\sum_{r\in\mathcal R}c_r e_r .
\]
Thus f is the ordinary product \(V_0 G\) in k[V], its support is exactly the Cartesian product of the U-support \mathcal R and the J-support of G (no cancellations because the direct sum coordinates are unique), and the coefficients of V_0 are constant on T-cycles.

Applying \psi_\# to this product and using \psi|_J=half gives
\[
 e_bG_0=g=(\psi|_U)_\#(V_0)\,G_0.
\]
Cancellation of the nonzero G_0 in the ordinary group-algebra domain gives
\[
 (\psi|_U)_\#(V_0)=e_b. \tag{14}
\]
The fact that the coefficient at b on the left is one implies the existence of an \(r_0\in\mathcal R\) with \(\psi(r_0)=b\). This point is fixed by T, since \(\phi r_0+b=r_0\). Choose also any \(h_0\in\operatorname{supp}G\). Because of the Cartesian product support, \(r_0+h_0\) is a support point of the original f (after its translation in Section 3), hence is an element of the actual group A. Although individual projected points r_0 and h_0 need not lie in A, their sum does.

Translate by this actual group element. The U-support of the translated ordinary factor is \(\{r-r_0:r\in\mathcal R\}\). Every such vector belongs to A, because it is the difference of the two actual support points \(r+h_0\) and \(r_0+h_0\). It belongs also to the periodic subgroup P, because \phi has finite order on U. Similarly each \(h-h_0\) with h∈supp(G) lies in A by subtracting actual support points \(r_0+h\) and \(r_0+h_0\), and lies in the subgroup H because \phi equals half on J.

The translated factors are therefore actual elements v∈k[P], w∈k[H]. Equation (14) and \psi(r_0)=b give \(\psi_\#v=e_0\). The T-cycle coefficient invariance and T(r_0)=r_0 give \(\phi_\#v=v\). The factor w is a finite nonempty indicator when char k=2, and w=e_0 otherwise. Including the earlier translation in Section 3, we obtain the claimed factorization (2)–(3) for f. This completes the one-step recovery.

The same argument shows that \(V_f\) meets the inductive hypothesis of Section 3 for the next backward step: \phi has finite order on U and is division by two on J, with J=0 in characteristic different from two. Thus, for char k=2 it is annihilated on \(V_f\) by \((2\phi-I)(\phi^m-I)\) for a suitable common period m, and otherwise it has finite order.

## 5. Completing the backward induction

For the sequence \(u_j=\psi_\#^j u\) from Section 2, the terminal \(u_N\) supplied by the stable-image argument is a basis element in characteristic different from two and a finite indicator in a coset of H in characteristic two. Either form already satisfies (2)–(3), with v=e_0, and its support difference span satisfies the required inductive restriction.

For \(j=N-1,\ldots,0\), take f=u_j, g=u_{j+1}. The condition on the latter's difference span was established at the preceding backward step, or by the base \(u_N\). Sections 3–4 therefore prove the factorization for f and give the difference-span condition for the next step. Hence the original arbitrary nonzero idempotent u has form (2)–(3). If N=0 the stable-image argument alone already gives the desired special form. All group-ring expressions are finite and their supports remain in the original torsion-free group after the indicated translations.

## 6. Converse and examples

For any factors \(e_a v w\) as in (2)–(3), the ordinary product is nonzero because k[A] is a domain. On H in characteristic two, \phi_\#w=\psi_\#w=half_\#w, and their ordinary product is w: mixed terms cancel in characteristic two and each squared basis monomial returns the original element. In other characteristics \(w=e_0\) gives the same identity. Therefore
\[
 (\phi_\#(e_a v w))(\psi_\#(e_a v w))
 =e_{\phi a+\psi a}(\phi_\#v)(\psi_\#v)(\phi_\#w)(\psi_\#w)
 =e_a v w.
\]
This is exactly the quandle idempotent equation, proving the converse.

For example, take A=\mathbb Z^2 with \(\phi(x,y)=(-x,y)\), so \(\psi(x,y)=(2x,0)\). The integral quandle ring contains the nontrivial idempotent
\[
 e_{(0,0)}+e_{(1,0)}-e_{(1,1)}+e_{(-1,0)}-e_{(-1,1)}.
\]
All these coordinates are periodic under \phi, the polynomial is \phi-invariant, and its \psi-pushforward is e_{(0,0)} (the off-axis pairs cancel). This illustrates why the noninjective case needs actual pushforward polytopes rather than simply replacing \(P(\psi_\# f)\) with \psi P(f).

For A=\mathbb Q and \phi=\frac12 I, P=\{0\}, H=A, so in characteristic two every nonempty finite indicator is idempotent, and in every other characteristic only basis elements occur. More generally the mixed factorization allows independent periodic-orbit and half-eigen phenomena in the same quandle ring.

## 7. Explicit linear parametrization of the periodic factor

Condition (3) has the following entirely explicit interpretation. Choose finitely many \phi-orbits C in P and assign a constant coefficient c_C∈k to each. The polynomial v is the sum of these constant-coefficient orbit polynomials; \phi-invariance is precisely constancy on each finite orbit. Each \psi-image of a \phi-orbit is again a \phi-orbit, because \psi and \phi commute. Moreover they have the same length: if \psi(\phi^q x)=\psi(x), then \(h=\phi^q x-x\) lies in the kernel of \psi, so \phi(h)=h. Since x is periodic, iterating the equality \(\phi^q x=x+h\) a suitable positive number of times gives \(Mh=0\); torsion-freeness implies h=0. Thus the first return time of \psi x equals that of x. The pushforward of the indicator of an orbit C is therefore the indicator of its image orbit, with no multiplicity.

Accordingly \(\psi_\#v=e_0\) means only that, for each image orbit D, the sum of the coefficients c_C over those finitely many C with \psi(C)=D equals 1 when D=\{0\}, and 0 for all other D. The latter image condition involves solely linear equations in the chosen coefficients over k. Orbits mapping to \{0\} are singleton fixed points. This yields an explicit complete parametrization of all v in (2), not an unsolved quandle-idempotent equation. If \psi is injective, the condition forces \(v=e_0\), recovering the semi-latin theorem directly.

## References and scope

* Companion manuscript: *A complete idempotent theorem for non-inert medial quandle rings* (31 December 2026). Its Newton support and exposed-edge first-gap theorem is used for the stable-image base. The extension here keeps actual pushforward polytopes and does not rely on a nonexistent injectivity in the non-semi-latin case.
* Lực Ta, *The zero divisor and augmentation conjectures for medial quandle rings*, arXiv:2610.20306v1, https://arxiv.org/pdf/2610.20306. Its Proposition 3.5 uses eventual image/retracts in finite Alexander quandles and its Theorems 4.3 and 6.7 establish distinct zero-divisor/augmentation results. We credit the eventual-image viewpoint; our stable rational span and complete idempotent backward factorization are different.
* Mohamed Elhamdadi, Lực Ta and Bryce Virgin, *Fourier Analysis and Idempotents in Quandle Algebras*, arXiv:2609.03799v1, https://arxiv.org/pdf/2609.03799, Theorems 4.3 and 5.4 on integral semi-latin Takasaki and medial commutative quandles.
* Birama Sangare and Lực Ta, *Idempotents, automorphism groups, and commutator widths of quandle algebras*, arXiv:2608.01550v2, https://arxiv.org/abs/2608.01550, DOI https://doi.org/10.1142/S0219498828501307. Their ordered midpoint coefficient argument (Theorem 3.8/Corollary 3.9) is a special-case antecedent of the companion's first-gap argument, not the backward factorization here.

* Mohamed Elhamdadi, Brandon Nunez, Mahender Singh and Dipali Swain, arXiv:2204.11288v3, https://arxiv.org/abs/2204.11288, Theorem 4.5 and Corollary 4.6 give an orbit-coefficient description for finite-type quandle coverings over bases having only trivial idempotents, and the trivial-quandle case. This is a direct antecedent for the periodic-factor mechanism in the finite-type torsion-free setting when the base has only basis idempotents. The unrestricted mixed automorphism and the characteristic-two half-eigen factor here do not follow merely from that finite-type result.

The complete statement concerns arbitrary torsion-free abelian Alexander quandles over integral domains. We do not assert it for Alexander groups with torsion, arbitrary inert medial quandles, or arbitrary noncommutative coefficient rings. The ordinary polynomial identities, rational linear decomposition, polytope volume and rational-function degree facts are standard; the new scope is their combination into the exact all-characteristic factorization above.
