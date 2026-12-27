# The displayed quotient in Problem 6.6: exact Poincaré factor, all actual Kunz faces

27 December 2026. Two independent internal mathematical/source audits passed. Same research program as the regular cellular infinite Apéry resolution and all-monomial-ideal resolution. This theorem is specifically about Betti numbers of the exact displayed quotient in the source, not all monomial quotients or simultaneous identification of all minimal matrix entries. External priority remains provisional.

## 1. Source and theorem

Gomes, O'Neill, Sobieska, Torres Dávila, *Infinite free resolutions over numerical semigroup algebras via Apéry specialization*, Ark. Mat. 64 (2026), 67–89, DOI 10.4310/ARKIV.2026.v64.n1.a3, arXiv:2405.01700v1 §6 p.18–19 https://arxiv.org/pdf/2405.01700. Immediately before Problem 6.6, authors explicitly report preliminary computational evidence that the Betti numbers over R of M=R/⟨x_1,...,x_{m−1}⟩ are consistent across the face of the Kunz cone. They then ask for families of ideals whose resolutions share this property. The final journal author-uploaded paper retains this example on p.87, https://www.researchgate.net/publication/405348476_Infinite_free_resolutions_over_numerical_semigroup_algebras_via_Apery_specialization. This note proves their exact displayed all-Betti assertion, in fact a universal factor identity in terms of their already face-invariant residue-field series.

Let S be any numerical semigroup with multiplicity m≥2, k any field, R=k[t^s:s∈S], a_i=min(S in residue i) for 1≤i≤m−1, y=t^m, x_i=t^{a_i}. Put I=(x_1,...,x_{m−1}) and M=R/I. As source, write P_N^R(z)=∑_{j≥0} dim_k Tor_j^R(k,N) z^j, and A=R/(y). Then

 P_M^R(z)=(1−z²)P_k^A(z)=(1−z)P_k^R(z).                    (1)

Equivalently β_j^R(M)=β_j^R(k)−β_{j−1}^R(k) for all j≥0, with β_{−1}=0. This establishes exact all Betti-number consistency on each original unrefined Kunz face by source Proposition 3.5, in every characteristic and every multiplicity ≥2. If m=1, I=0 and M=R=k[t], so P_M^R=1; formula (1) then does not hold, and the separate edge case is trivial.

## 2. The finite Artin algebra and its ideal extension

A=k⊕B where B is the maximal ideal spanned by u_i=class(x_i), 1≤i≤m−1. The u_i form a k-basis because a_i are precisely the nonzero Apéry representatives. Their products are u_i u_j=u_{i+j} if i+j≠0 and a_i+a_j=a_{i+j}, and zero otherwise. Indeed residual multiples of m are positive except at exact Apéry equality, and if i+j=0 the sum is a positive multiple of m. This uses the standard Apéry convention representative0=0 for A, unlike the positive generator a_0=m in the source resolution.

Set H=min_{1≤i≤m−1}(a_i+a_{−i}); H is a strictly positive multiple of m. The ideal I has minimal exponent a_i in each nonzero residue i, and H in residue 0: an element of I is in some x_i R, and to have residue 0 its cofactor belongs to residue −i and is at least a_{−i}; the minimum is attained. Consequently M is the finite k-vector space spanned by 1,y,...,y^{H/m−1}, precisely as the source describes. In general H can differ along a fixed Kunz face.

Set J=I/yI, an A-module with k-basis e_0=t^H mod yI and e_i=t^{a_i} mod yI for nonzero i. The multiplication rules for A on J now follow directly:
* u_i e_0=0, since a_i+H exceeds a_i by at least m.
* For i,j≠0 and i+j≠0, u_i e_j=e_{i+j} if a_i+a_j=a_{i+j}, zero otherwise.
* For j=−i, u_i e_j=e_0 if a_i+a_j=H, zero otherwise. (Any positive excess is at least m.)

Thus there is an exact A-module sequence

 0→k→J→B→0,                                            (2)

where 1↦e_0, e_i↦u_i for nonzero i. It is a genuine finite module extension independent of any use of a minimal resolution. Splice with 0→B→A→k→0 to give a class θ∈Ext_A²(k,k).

## 3. A nonzero primitive degree-two extension class

Use the normalized bar resolution of k over the augmented finite-dimensional algebra A. Its pth free term A⊗B^{⊗p}, with augmentation to k, has differential

 ∂(a⊗[b_1|...|b_p])=ab_1⊗[b_2|...|b_p]+∑_{i=1}^{p−1}(−1)^i a⊗[b_1|...|b_i b_{i+1}|...|b_p],

since each b_i is in augmentation ideal. This is the usual free bar resolution (contracting homotopy before augmentation by splitting A into k⊕B). Upon applying Hom_A(−,k), the first term is killed and the differential is the dual of signed merge terms. Products in Tor are the graded shuffle product, in degree1 represented by [b|c]−[c|b], also over characteristic two. The corresponding Hopf structure on Ext is dual to the shuffle product in Tor.

Choose the k-linear section s:B→J by s(u_i)=e_i. The cocycle f:B⊗B→k is defined by

 b s(c)−s(bc)=f(b,c)e_0.

By the preceding explicit actions, f(u_i,u_j) equals 1 precisely when i+j=0 mod m and a_i+a_j=H; otherwise 0. Consequently f is symmetric. Associativity of the action and the fact that B e_0=0 show f(bc,d)=f(b,cd), i.e. f is a bar 2-cocycle. Its cohomology class is exactly θ (up to an immaterial global sign convention): a lift of degree-1 differential A⊗B→A through J→B sends 1⊗b to s(b); composing this lifting with the degree-2 differential evaluated at 1⊗[b|c] gives b s(c)−s(bc), the usual cocycle of the spliced 2-extension. This also verifies the identification without any choice of minimal resolution.

Pick a minimizing pair (i,−i). In A we have u_i u_{−i}=0, so [u_i|u_{−i}] is a cycle of the reduced bar chain, and f evaluates 1 on it. Every bar coboundary vanishes on cycles. Thus θ≠0 over every field.

In cohomological degree2 the reduced coproduct on Ext dual to the shuffle product can only take values in Ext^1⊗Ext^1. On any two bar degree1 classes, its pairing with θ is f(b,c)−f(c,b)=0 by symmetry. Therefore θ is primitive, including in characteristic two where this difference still vanishes. The argument uses no division by 2.

## 4. The homotopy Lie PBW theorem, exactly the needed characteristic scope

The standard theory identifies the Hopf algebra Ext_A(k,k) with the universal enveloping algebra U(π_A) of the graded homotopy Lie algebra, equipped in arbitrary characteristic with the odd squaring operation. See L. L. Avramov, *Infinite Free Resolutions*, in Six Lectures on Commutative Algebra (1998), §10.1 and Theorem 10.2.1(5), printed p.98, and Hopf/divided-power construction discussion pp.100–101, direct https://people.math.sc.edu/kustin/teaching/746/Avramov-Infinite-Free-Resolutions.pdf. This uses Milnor–Moore (characteristic zero), André (positive characteristic), Sjödin (characteristic two); no characteristic-zero restriction is used. More specifically L. L. Avramov and O. Veliche, *Stable cohomology over local rings*, arXiv:math/0508021v3 https://arxiv.org/pdf/math/0508021, printed p.15 §5.1.1–5.1.4, states PBW associated graded Λ(π_odd)⊗Sym(π_even), the universal enveloping result, and in §5.1.3 the exact fact that every nonzero even element of π is both a left and right non-zero-divisor in U(π). These classical theorems are credited, not claimed new.

In positive characteristic, not every primitive element in an enveloping algebra need lie in π due to even pth powers. We need only degree2, and verify that degree explicitly. Choose an ordered homogeneous basis of π. Since π is positively graded, by PBW the elements in degree2 are the basis elements of π² together with ordered pair products e_i e_j, i<j, of distinct degree1 basis elements. Squares of odd degree1 elements are already elements of π², by the odd-squaring relation (also characteristic two). The reduced Hopf coproduct of e_i e_j is e_i⊗e_j−e_j⊗e_i, nonzero for i≠j in any characteristic and linearly independent over different unordered pairs. The reduced coproduct of π² is zero. Thus a primitive in degree2 has zero coefficient on every ordered pair, and belongs to π². Applying this to θ proves θ∈π_A²∖{0}. By the cited §5.1.3, multiplication by θ on Ext_A(k,k) is injective on either side in every degree. Equivalently, choose PBW basis of π with θ in the even basis, ordered first or last; multiplication simply raises its unrestricted exponent and is injective. This avoids any false assertion that all positive characteristic primitives coincide with π.

## 5. All Betti numbers from exact sequence and dimension shifting

Write E^j=Ext_A^j(k,k), b_j=dim_k E^j=β_j^A(k), with b_{−1}=0. From 0→B→A→k→0, B is the first syzygy of k under the free augmentation. The connecting morphisms give Ext_A^j(B,k)≅E^{j+1} for all j≥0, including j=0 because the restriction Hom_A(A,k)→Hom_A(B,k) is zero. For j≥1 this is the usual dimension shift since A is free.

Apply contravariant Ext_A(−,k) to (2). The connecting map E^j→Ext_A^{j+1}(B,k)≅E^{j+2} is Yoneda composition with the class of (2), and the dimension shift splices with the augmentation sequence. Hence it is multiplication by θ on one side (sign convention immaterial), and is injective by §4. Exactness then gives

 Ext_A^j(J,k)≅coker(E^{j−1}→E^{j+1}) for j≥0,

where for j=0 the domain is zero. In particular

 β_j^A(J)=b_{j+1}−b_{j−1},   j≥0.                      (3)

Indeed finite-dimensional Tor and Ext with residue field have the same dimensions, as computed from a minimal free resolution. The formula does not depend on which opposite pairs attain H; it uses only that their symmetric 2-class is nonzero. Summing (3) yields

 P_J^A(z)=(P_k^A(z)−1)/z − zP_k^A(z).                  (4)

## 6. Base change, exact formula over R, and source face consistency

Work at the homogeneous monomial maximal ideal of R if desired. Localization there preserves residue-field Betti numbers of I, M and k; A is already finite-dimensional local. The element y is nonzero and a non-zero-divisor on R (a domain) and on I (a nonzero submodule of R). Therefore Tor_j^R(A,I)=0 for j>0 from the two-term free resolution 0→R —y→R→A→0. Tensor a minimal R-free resolution of I by A: it remains exact with augmented module J, and remains minimal since maximal-ideal matrix entries map into the maximal ideal of A. Thus β_j^R(I)=β_j^A(J). Here we mod out the regular element on I, not on M (on M it is nilpotent, so that direct base change would be invalid).

The proper ideal I⊂m_R gives β_0^R(M)=1 and β_{j+1}^R(M)=β_j^R(I), via appending its minimal resolution to 0→I→R→M→0. Thus (4) gives

 P_M^R(z)=1+zP_I^R(z)=1+zP_J^A(z)=(1−z²)P_k^A(z).

Finally y is a minimal generator of the homogeneous maximal ideal: m is the smallest positive semigroup element, and not a sum of two positive elements. Therefore y∉m_R². The classical Nagata regular-linear-element Poincaré identity, stated for example as Avramov *Infinite Free Resolutions*, Proposition 3.3.5(1) p.32, gives P_k^A(z)=P_k^R(z)/(1+z). Substituting proves (1).

Source Proposition 3.5 already proves P_k^R(z) identical for numerical semigroups in the same face of C_m (fixed field), equivalently same labeled Kunz poset. Accordingly P_M^R is identical on those faces, with no additional partition by minimizing H. This proves exactly the numerical consistency asserted as preliminary evidence just before Problem 6.6, for all multiplicities m≥2 and all fields. It yields equality of ranks in each degree, not identification of grading shifts or all minimal matrix coefficients. In fact H can differ within a face, so graded shifts cannot be expected numerically identical. The all-ideal regular cellular companion gives a finer chamber criterion but is not used for the present PBW proof.

## 7. Priority and scope

Live repository exact source 2405.01700 returned zero before parent and companions. Current conventional exact-title and example-quotient Poincaré searches found source itself and no exact formula. The final author-uploaded 2026 paper retains explicit preliminary evidence. Older PBW theory, Hopf structure, regular parameter and dimension shifting fully credited above. Direct specialist prior archive availability limited; indexed exact terms gave no match, not evidence of historical priority. This is a new candidate application and explicit quantitative identity, not a new homotopy Lie algebra result. No assertion of full Problem 6.6 for all ideals, no claim about all minimization matrices or change of ring on M itself.
