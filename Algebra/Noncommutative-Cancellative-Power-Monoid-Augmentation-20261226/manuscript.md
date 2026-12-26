# Reconstruction of noncommutative cancellative monoids with an infinite-order unit from their reduced finitary power monoids

## Statement and prior scope

For a monoid H with identity 1, let P(H) be the monoid of finite subsets of H containing 1, with setwise product; write P_x={1,x}. We prove:

**Theorem.** Let H and K be cancellative monoids, not necessarily commutative. Suppose H has a unit of infinite order. Every monoid isomorphism F:P(H)→P(K) is the pointwise augmentation of a unique monoid isomorphism g:H→K. In particular the same hypothesis holds for K. For any such H, the natural map Aut(H)→Aut(P(H)) is an isomorphism. In particular this applies to every group containing an infinite-order element, without an abelian hypothesis.

The theorem removes commutativity from the infinite-order-unit cases of Rago's isomorphism theorem (arXiv:2601.22469v1, Theorem 14, with global commutative, cancellative, infinite-order-element assumptions declared immediately before Lemma 4) and Peng–Deng's augmentation theorem (arXiv:2611.10645v1, Theorem 3.3), rather than claiming the already solved group isomorphism problem as new. The torsion-unit conjecture of Peng–Deng (Conjecture 3.5) is not addressed here. Nor do we claim that all monoids, or all groups of finite exponent, satisfy augmentation rigidity.

A second conclusion proved along the way is that for arbitrary cancellative monoids H,K, each isomorphism F of their reduced finitary power monoids canonically produces an isomorphism of their unit groups; this conclusion needs no infinite-order assumption. In particular if either underlying monoid is a group then both are groups and the pullback is a group isomorphism. The all-group isomorphism existence result is prior: Tringali's survey arXiv:2602.15754v1 §1 explicitly credits Rago's private announcement, and a public Lean proof by @alireza-karimi is recorded on Left to Solve on 29 November 2026 (PR 57294, exact arbitrary-group statement). The separating-block augmentation theorem above is stronger in both conclusion and non-group scope.

## 1. Exact prior inputs and inverse preservation

We use Tringali–Yan, arXiv:2601.19592v2, Corollary 3.3, Definition 3.4, Propositions 4.1 and 4.3: the pullback g:H→K is the unique bijection such that F(P_x)=P_{g(x)}, g(1)=1, it preserves element order, and g(x^k)=g(x)^k for every integer k≥0 (both monoids cancellative). Order is cyclic submonoid cardinality, equivalently either infinite or the usual finite order of a torsion element, since a cancellative torsion element is invertible. The inverse bijection is the pullback of F^{-1}.

Let x be a unit. If x has finite order m, g(x) has order m and g(x^{-1})=g(x^{m-1})=g(x)^{m-1}=g(x)^{-1}. Suppose instead x has infinite order. Write a=g(x), b=g(x^{-1}). The identity

    P_{x²} P_{x^{-1}}² = P_x² P_{x^{-2}}

holds because both sides consist of powers x^j with −2≤j≤2. Its image is

    P_{a²} P_b² = P_a² P_{b²}.

In addition P_x P_{x^{-1}}=P_{x^{-1}}P_x gives P_a P_b=P_b P_a; hence ab=ba. Indeed ab lies in {1,a,b,ba}, and the cases ab=a or ab=b imply b=1 or a=1 by cancellation; if ab=1 then ba=1 also by cancellation (multiply by b and cancel on the right). Thus commutation follows.

Since a belongs to the right side of the displayed identity, it also belongs to {1,b,b²,a²,a²b,a²b²}. The cases a=1,a² are excluded by its infinite order; a=b or b² are excluded by injectivity and the preservation of positive powers, since x has infinite order. Necessarily a=a²b^j for j∈{1,2}. Left cancellation gives ab^j=1. The cancellative monoid property implies any right inverse is also a left inverse: if uv=1, then (vu)v=v=1v and right cancellation gives vu=1. Thus a is invertible and so is b (if j=2, b² is a unit, and a square being a unit implies the element is a unit: use b·(b(b²)^−1)=1). Symmetrically, since b lies in the left side, membership in {1,a,a²,b²,ab²,a²b²} follows by commutation on the right; more directly the right side is exactly that set. Excluding b=1,b²,a,a² by infinite order and injectivity gives b=a^i b² for i∈{1,2}, hence a^i b=1. Therefore a b^j=1=a^i b, giving a=b^{-j} and b=a^{-i}. Infinite order implies ij=1; hence i=j=1 and b=a^{-1}.

Rago's Lemma 3 gives a shorter inverse-preservation identity under his commutative hypotheses; the cancellation argument above also works without commutativity. Applying the same argument to F^{-1} proves that g bijects H^× onto K^×, and is compatible with inversion and all integer powers on these groups. In particular a chosen infinite-order unit w0 in H maps to an infinite-order unit w0'=g(w0) in K.

## 2. Multiplicativity on units via a definable square-membership test

For any finite X containing 1 and unit z, define the predicate D_X(z) by the existence of Y∈P(H) such that

    X P_{z^{-1}} = Y P_z.                                      (1)

Then D_X(z) holds exactly when z∈X or z²∈X. Necessity: z∈YP_z=X∪Xz^{-1}; in the second case z²∈X. Sufficiency: use Y=Xz^{-1}∪{1}. Then YP_z=Xz^{-1}∪X∪{1,z}, and the two extra elements are in X∪Xz^{-1} under the stated condition. All products are in the displayed order; no commutation is used.

By the unit and inversion property, (1) is invariant under F and g: for any unit z,
 
    D_X(z) ⇔ D_{F(X)}(g(z)).                                   (2)

Let x,y be units and t=xy. Put a=g(x), b=g(y), c=g(t), S=P_xP_y={1,x,y,t}, and T=F(S)=P_aP_b={1,a,b,ab}. Suppose t has infinite order. If x or y lies in the cyclic subgroup generated by t, both do; the integer-power property proves c=ab directly. Otherwise neither x nor y lies in that subgroup. Since t∈S, (2) forces c∈T or c²∈T. Neither c nor c² can be 1,a,b by their exact preimages t,t² and the infinite-order/noncyclic assumptions. Thus c=ab or c²=ab. In the second case g(t²)=ab∈T, so D_T(g(t²)) holds and (2) gives D_S(t²). That demands t²∈S or t⁴∈S, impossible: t²,t⁴ are neither 1 nor t, and neither x nor y lies in the cyclic subgroup. Hence c=ab whenever t has infinite order.

If t has finite order but x has infinite order, t y^{-1}=x has infinite-order product, so g(x)=g(t)g(y)^{-1} and c=ab. If y has infinite order use x^{-1}t=y similarly. It remains to check both x,y finite order and t finite order. For this case precisely the torsion-element calculation of Tringali–Yan Proposition 4.7 applies: its proof uses Lemmas 4.5 and 4.6 on torsion-element pairs (x,y), (x²,y), and (x,xy), all of which are torsion-element pairs under these assumptions. For explicit detail, if c≠ab Lemmas 4.5–4.6 imply x²y²=1 and x²≠1≠y². Then x⁴y²=x²≠1, so Lemma 4.5 on x²,y forces g(x²y)=a²b≠ac. Lemma 4.5 on the torsion pair x,xy forces x²(xy)²=1, whence xyx=y by combining with x²y²=1 and cancellation. Thus P_tP_x=P_xP_y, so c lies in {1,a,b,ab}; since c≠ab, injectivity forces t=1,x,or y. The latter two contradict nonidentity x,y; if t=1, then y=x^{-1} and c=ab by inverse preservation. Contradiction. The original torsion calculation does not need to cover mixed infinite products here; those have already been proven separately.

This proves the asserted canonical unit-group isomorphism for arbitrary cancellative H,K.

## 3. Cardinalities and right autocorrelation

Under the main hypothesis, Bhowmik–Tringali arXiv:2607.23301v1, Proposition 2.4 proves that |F(X)|=|X| for every X∈P(H), for precisely the noncommutative cancellative hypotheses here (only an infinite-order element is needed). We use this prior result.

For any z∈H, define R_z(X)=|X∩Xz|. Right cancellation and inclusion-exclusion give

    |XP_z| = 2|X|−R_z(X).

Consequently R_z(X)=R_{g(z)}(F(X)) for every X∈P(H). This is the right-handed counterpart of Bhowmik–Tringali's Proposition 2.7 and does not assume that g preserves arbitrary products. For any unit w and arbitrary finite sets X, R_z(wX)=R_z(X), since left multiplication by w is injective and (wX)z=w(Xz). This identity requires no commutativity.

Here is the separation principle used below. If w0 is a unit of infinite order and E is finite, there is an N such that for any n>N the sets w0^{in}E (i∈Z) are pairwise disjoint. Indeed a collision yields w0^{(i-j)n}e=e' for some fixed pair e,e'∈E. For given e,e' there is at most one integer exponent k with w0^k e=e', by right cancellation and infinite order; only finitely many such exponents exist. Choose n beyond their absolute values. The principle is available simultaneously for H and K with w=w0^n, w'=g(w0)^n=g(w). This is a direct proof of the same separation device used by Bhowmik–Tringali Lemma 2.2 and Peng–Deng Lemma 2.6.

## 4. Recover membership of units

Let S∈P(H), T=F(S), and z∈S be invertible. Choose w=w0^n so that the shifts of both S∪z^{-1}S and T∪g(z)^{-1}T by distinct integer powers of w or w'=g(w), respectively, are disjoint. Define

    A = w^{-1} S ∪ w z^{-1} S ∪ {1}.

The hypothesis z∈S gives w∈wz^{-1}S, while 1∈S. Therefore

    P_w A = w^{-1}S ∪ S ∪ wz^{-1}S ∪ w²z^{-1}S
          = P_{w^{-1}} P_{w² z^{-1}} S.                         (3)

This is Peng–Deng's unit-member construction, in the displayed order; the equality itself uses no commutation. Since g restricted to units is multiplicative, applying F to (3), with B=F(A), yields

    B∪w'B = w'^{-1}T ∪ T ∪ w'g(z)^{-1}T ∪ w'²g(z)^{-1}T.     (4)

Now 1∈B, so w'∈w'B. By separation and 1∈T, w' cannot belong to the first, second or fourth block of the right side of (4), as it lies in the layer w'(T∪g(z)^{-1}T). Thus w'∈w'g(z)^{-1}T and g(z)∈T. This uses only the one distinguished point, simplifying the full block-reconstruction step in the commutative proof.

## 5. Recover membership of nonunits

Let now z∈S be noninvertible, write z'=g(z) (also noninvertible), and choose w=w0^n, w'=g(w) such that all distinct integer-power shifts of S∪Sz and T∪Tz', respectively, are disjoint. Write

    C=P_{w^{-1}}²P_w={w^{-2},w^{-1},1,w}.
    A=w^{-1} S ∪ P_z ∪ wS.

Both 1,z lie in S. Hence A∈P(H), and

    P_{w^{-1}} A=C S.                                         (5)

To see this, expand A∪w^{-1}A: the two outer copies of S yield all four blocks w^i S for i=-2,-1,0,1, while P_z and w^-1 P_z are already in those blocks. Let B=F(A), C'=P_{w'^{-1}}²P_{w'}. Applying F gives

    B∪w'^{-1}B = C'T = w'^{-2}T ∪ w'^{-1}T ∪ T ∪ w'T.        (6)

Every solution B∈P(K) of (6) necessarily has the form

    B = w'^{-1}T ∪ V ∪ w'T,     1∈V⊂T.                       (7)

Indeed B lies in the union of the four disjoint blocks on the right. It cannot meet w'^-2 T, because multiplication by w'^-1 would then give a point in w'^-3 T outside the right side. Since the entire block w'^-2 T must be covered by w'^-1 B, this forces w'^-1 T⊂B. The entire largest block w'T must lie in B, since if a point of w'T were in w'^-1B, the corresponding point in B would lie in w'^2T outside the four allowed blocks. The only remaining possible block is T, whose intersection V with B contains 1 by separation. Conversely every B of the form (7) solves (6).

Since |S|=|T| and |A|=|B|, disjointness gives 2|S|+2=2|T|+|V|, hence |V|=2. Write V=P_v for nonidentity v∈T. The three-block right autocorrelations are additive, because cross-layer intersections of each shifted block and each right-translated block are empty by our separation choice. More explicitly, P_z⊂S, P_z z⊂Sz, and V⊂T, Vz'⊂Tz'. Therefore

    R_z(A)=2 R_z(S)+R_z(P_z),
    R_{z'}(B)=2 R_{z'}(T)+R_{z'}(P_v).

By the right correlation invariance of §3 both left sides agree and R_z(S)=R_{z'}(T). It follows that R_{z'}(P_v)=R_z(P_z)=1. In fact z is noninvertible, so 1,z,z² are distinct (z²=1 would make z a unit; z²=z would imply z=1 by cancellation). Consequently R_z(P_z)=|{1,z}∩{z,z²}|=1. Likewise z',vz' cannot equal 1 if z' noninvertible (a one-sided inverse in a cancellative monoid is two-sided), and vz'=v implies z'=1. Thus a nonempty intersection {1,v}∩{z',vz'} forces v=z'. We have proved g(z)∈T for every nonunit z∈S, completing the noncommutative adaptation of Peng–Deng's construction. The use of RIGHT rather than left correlation is essential here: it commutes with the left shifts without a commutativity hypothesis on H.

## 6. Conclusion

By §§4–5, g[S]⊂F(S) for every finite identity-containing S. Since g is bijective and F preserves cardinalities, equality follows. In particular

    {1,g(x),g(y),g(xy)} = F(P_xP_y)
                        = {1,g(x),g(y),g(x)g(y)}.

If x=1 or y=1 the multiplicativity is immediate. Otherwise xy≠x,y by cancellation. If xy=1, both are units, and multiplicativity follows from §2. If xy≠1, its image does not equal 1,g(x),g(y) by injectivity; the equality forces g(xy)=g(x)g(y). Thus g is a bijective monoid homomorphism, whose augmentation is F. Uniqueness follows from the images of P_x. The automorphism-group assertion follows by composition of augmentations, and includes all non-torsion groups (every group that is not torsion contains an infinite-order unit).

## Primary sources and priority caveats

1. S. Tringali and W. Yan, *Torsion groups and the Bienvenu–Geroldinger conjecture*, arXiv:2601.19592v2 (8 March 2026), Bull. Lond. Math. Soc. 58 (2026), e70439, DOI 10.1112/blms.70439. Corollary 3.3 and Propositions 4.1, 4.3, Lemmas 4.5–4.6 credited.
2. B. Rago, *The isomorphism problem for reduced finitary power monoids*, arXiv:2601.22469. Commutative cancellative classification, including nontrivial units, and Lemma 3 on inverse preservation in that setting credited; this paper does not assert a new solution of that class. The global hypotheses are explicitly stated in the source before Lemma 4.
3. A. Bhowmik and S. Tringali, *On the automorphisms of numerical power monoids*, arXiv:2607.23301v1. Proposition 2.4 exact cardinality invariance for arbitrary cancellative monoids; Proposition 2.7 left autocorrelation. These are prior inputs, not claimed new.
4. Y. Peng and G. Deng, *Automorphism of reduced finitary power monoids*, arXiv:2611.10645v1 (7 November 2026), Theorem 3.3 (commutative cancellative monoids with infinite-order unit), Theorem 3.4 (abelian groups except Klein four), Conjecture 3.5 (torsion unit group). Their separating-block constructions in both cases of Theorem 3.3 are the direct foundation of §§4–5; the noncommutative proof changes orientation of correlation and proves the missing multiplicative reconstruction without presupposing g a homomorphism.
5. S. Tringali, *Power monoids and their arithmetic: a survey*, arXiv:2602.15754v1, §1: Rago's private announcement on arbitrary-group isomorphism reconstruction.
6. Left to Solve, @alireza-karimi (AI-assisted proof), 29 November 2026: exact all-group isomorphism existence result checked in Lean, https://lefttosolve.com/p/arxiv-2601.19592, https://github.com/lefttosolve2/open-math-agents/pull/57294. This is prior for the group existence part. We do not claim this prior result was externally peer-reviewed.

Conventional primary-source and indexed searches undertaken on 26 December 2026 for noncommutative reduced finitary power monoid isomorphism/automorphism, infinite-order-unit hypotheses, Peng–Deng source and Tringali–Yan arbitrary groups returned the credited commutative results and known all-group isomorphism solution, but no exact matching noncommutative all-monoid augmentation theorem. A negative search is not a proof of novelty. The reconstruction for arbitrary groups is not counted as a new named conjecture resolution; the principal theorem is a noncommutative extension of the precise published hypotheses and conclusion above. The manuscript has passed two independent internal mathematical audits. No formal verification or external expert acceptance is claimed.
