# Two-dimensional subalgebras of infinite restricted Lie algebras in characteristics two and three and over fields of bounded form dimension

## Abstract

Zusmanovich conjectured in 2019 that every infinite-dimensional restricted Lie algebra has a two-dimensional ordinary Lie subalgebra. We prove this in characteristics two and three over arbitrary fields, and in every positive characteristic over any field on which anisotropic forms of degree p−1 have bounded dimension (in particular every C_i field). The main observation is that absence of two-dimensional subalgebras makes the restricted p-operation radial: $x^{[p]}$=λ(x)x. We strengthen this observation by showing that λ restricts to an anisotropic homogeneous polynomial of degree p−1 on every finite-dimensional vector subspace, including over the prime field. In characteristic three its polarization determines a normed vector cross product on the entire Lie algebra; adjoining a unit then produces a possibly infinite-dimensional composition algebra. Hurwitz's classification in its dimension-free formulation bounds the dimension of the original Lie algebra by seven. The unrestricted conjecture in characteristics p>3 over arbitrary fields is not asserted.

## 1. Source and statement

Pasha Zusmanovich, *On Lie p-algebras of cohomological dimension one*, Indagationes Mathematicae 30 (2019), 288–299, DOI 10.1016/j.indag.2018.11.005, arXiv:1601.00352v4, https://arxiv.org/pdf/1601.00352v4 . In §2, printed p. 6 of the author version, Conjecture 2.4 asks whether every infinite-dimensional Lie p-algebra contains a two-dimensional subalgebra. The subalgebra here is an ordinary Lie subalgebra, not necessarily restricted. The ground field is arbitrary unless stated otherwise. The source's Lemma 1.6 already settles algebraically closed fields, and Proposition 2.1 classifies the finite-dimensional exceptions: nonsplit three-dimensional simple Lie algebras in characteristic p>3; those and the nonsplit seven-dimensional form of psl(3) in characteristic three; and no finite-dimensional exception of dimension greater than one in characteristic two. We use its initial observation $x^{[p]}$ proportional to x and credit these earlier results. The new dimension bounds below require no finite-dimensionality hypothesis.

For d≥1 and a field K, write u_d(K) for the supremum of dimensions of finite-variable homogeneous degree-d polynomials over K having only the zero vector as a zero, allowing the value ∞. This notation concerns forms of degree d, not just quadratic forms; no assumption on existence of an anisotropic form in each dimension is made.

**Theorem.** Let L be any restricted Lie algebra over a field K of characteristic p>0. Suppose L has no two-dimensional ordinary Lie subalgebra. Then:

1. For p=2, dim_K L≤1.
2. For p=3, dim_K L≤7, over every field K.
3. For any p, if u_{p−1}(K)<∞, then dim_K L≤max(1,u_{p−1}(K)−1). In particular if K is C_i, then dim_K L≤max(1,(p−1)^i−1). This includes finite fields, algebraic extensions of finite fields, and every field covered by a finite-index C_i condition.
4. If dim L>1, its scalar p-power function, defined by $x^{[p]}$=λ(x)x for x≠0 and λ(0)=0, is anisotropic on every nonzero finite-dimensional vector subspace, in the precise sense that it is given there by a homogeneous polynomial of degree p−1 with no nonzero zero.

Consequently Conjecture 2.4 holds in characteristics two and three without restriction on the field, and in every characteristic under the form-dimension hypothesis. For the finite exceptional algebras the classification given in the source's Proposition 2.1 is prior. We do not claim a new classification of finite-dimensional Lie algebras.

The notation C_i is in the usual sense of Lang: every degree-d form over K in more than d^i variables has a nontrivial zero; see S. Lang, *On quasi algebraic closure*, Ann. of Math. 55 (1952), 373–390. Only its defining property is used.

## 2. Consequences of having no two-dimensional subalgebra

Write ad x(y)=[x,y]. Throughout the proof suppose L is nonzero and has no two-dimensional ordinary Lie subalgebra. For any x≠0, its centralizer consists exactly of Kx, since otherwise two independent commuting elements would generate a two-dimensional abelian subalgebra. In particular [x,$x^{[p]}$]=0 forces
$$x^{[p]}=\lambda(x)x. \tag{1}$$
This observation is already present in Zusmanovich's equation (1.1); our first added step is its polynomial strengthening over all fields.

If dim L>1, then λ(x) cannot be zero for x≠0. Indeed, if $x^{[p]}$=0, the restricted identity (ad x)^p=ad($x^{[p]}$) makes ad x nilpotent. Take y linearly independent of x, and choose the least m≥1 with (ad x)^m y=0. If m=1, x and y commute. If m≥2, the vector y'=(ad x)^{m−2}y satisfies [x,y']≠0 and [x,[x,y']]=0. Thus [x,y'] is a nonzero scalar multiple of x and y' is independent of x. The span of x and y' is a two-dimensional Lie subalgebra, a contradiction in either case. This is the nilpotent-centralizer mechanism of the source's Lemma 1.5, restated here with its short proof.

The remaining argument is needed only when dim L>1. In that case λ(x)≠0 for every nonzero x. Also
$$\big((\operatorname{ad}x)^{p-1}-\lambda(x)I\big)y\in Kx \qquad(y\in L), \tag{2}$$
because applying ad x to the left-hand side gives zero by the restricted identity (ad x)^p=λ(x)ad x, and the centralizer is Kx.

In characteristic two this already gives the result: for independent x,y the vector z=[x,y]≠0 satisfies [x,z]=λ(x)z by (ad x)^2=λ(x)ad x. Since λ(x)≠0, z is independent of x, and span{x,z} is a two-dimensional subalgebra. Thus dim L≤1 in characteristic two.

## 3. The homogeneous form λ on any finite-dimensional vector subspace

This step is independent of a finite-dimensional algebra structure on L or on any chosen vector subspace W. Take a finite-dimensional vector subspace W with ordered basis e_1,…,e_m. By the restricted-algebra axioms (Jacobson's formula for the p-operation), the p-power
$$(x_1e_1+\cdots+x_me_m)^{[p]}$$
is represented, as a function on K^m, by an L-valued homogeneous polynomial of degree p with coefficients in a finite-dimensional space U containing W: only finitely many basis p-powers and length-p Lie monomials in the e_i occur. There is no assertion that W is closed under Lie bracket.

We use an elementary evaluation fact. Over an infinite field a polynomial vanishing on all field points is the zero polynomial. Over a finite field F_Q, the same is true for any polynomial whose degree in each variable is less than Q (by interpolation one variable at a time). Moreover, a *homogeneous* polynomial of positive total degree d≤Q that vanishes on all field points is zero. For d<Q this is the previous fact. At d=Q the only monomials with exponent at least Q in one variable are the pure monomials X_j^Q; replacing these by X_j produces a polynomial of individual degrees <Q with the same values. Its degree-Q terms and its degree-one terms cannot cancel as polynomials, because Q≥2. So every original coefficient vanishes. These observations hold also in zero variables, with the trivial interpretation for homogeneous positive degree.

Since the characteristic is p, every finite K has Q≥p. Choose a basis of U extending the given basis of W, and take coordinates of the p-power polynomial in that basis. The coordinates outside W vanish at all points by (1); by the evaluation fact for homogeneous degree p, they are zero polynomials. Write F_i(x_1,…,x_m) for its i-th coordinate in W, a homogeneous degree-p polynomial. By (1) it vanishes at all field points with x_i=0; by the same evaluation fact on that coordinate hyperplane, it is divisible by X_i as a formal polynomial. Thus
$$F_i(X)=X_i \lambda_i(X) \tag{3}$$
with each λ_i a homogeneous polynomial of degree p−1. When x_i≠0, (1) immediately gives λ_i(x)=λ(x).

We now show that the agreement also holds at all nonzero x on the coordinate hyperplane x_i=0. The coefficient of t in the formal p-power expansion of x+t y is
$$\frac{d}{dt}\Big|_{t=0}(x+t y)^{[p]}=(\operatorname{ad}x)^{p-1}y. \tag{4}$$
This is the corresponding coefficient in Jacobson's formula. Equivalently one can use the standard restricted Poincaré–Birkhoff–Witt embedding of L into its restricted universal enveloping algebra: the coefficient of t in (x+ty)^p is the sum of all p terms with one factor y, which equals (ad x)^{p−1}y since the signed binomial coefficients of order p−1 are one modulo p. This is a formal polynomial identity, not an inference from the values of t over a finite field.

Apply (4) with y=e_i. Equation (2) shows that its i-th coordinate, when x_i=0, is exactly λ(x). On the other hand the derivative of (3) in the e_i direction at such a point is λ_i(x). Hence λ_i(x)=λ(x) for all nonzero x. At zero both sides vanish because p−1>0.

All λ_i agree as functions on K^m. Their degree is p−1, which is less than Q when K is finite; the elementary evaluation fact thus shows that they agree as formal polynomials. Over infinite fields the same conclusion follows without this degree restriction. Denote the common polynomial by λ_W. This proves that the global scalar function λ restricted to W is a homogeneous degree-(p−1) polynomial, including over K=F_p where the degree of the original p-operation equals the field size. As λ(x)≠0 for nonzero x, it is anisotropic.

This proves assertion 4. In the excluded one-dimensional case, (1) is still valid, with x=ae yielding λ(ae)=a^{p−1}λ(e). If $e^{[p]}$=0 the function is the zero polynomial and not anisotropic, but the subalgebra and dimension conclusions already hold. For all assertions about anisotropy we henceforth require dim L>1.

There is a useful additional restriction on the values of λ. For nonzero x, λ(x) cannot be a nonzero (p−1)st power in K. If λ(x)=b^{p−1} for some b≠0, then ad x is annihilated by T(T^{p−1}−b^{p−1}). This polynomial splits in K with distinct roots, namely 0 and b times the nonzero elements of the prime field. The resulting eigenspace direct-sum decomposition holds even on infinite-dimensional L: the Lagrange polynomial projectors sum to the identity and have images in the corresponding eigenspaces. Since centralizer Kx is proper, ad x is nonzero, so there is some nonzero eigenvalue c and a nonzero vector z with [x,z]=cz. The vector z is independent of x, and their span is a two-dimensional Lie subalgebra, a contradiction.

It follows that the homogeneous polynomial λ_W(X)−T^{p−1} in dim W+1 variables is anisotropic for every finite-dimensional W: when T=0 anisotropy of λ_W forces X=0; when T≠0 the value restriction rules out λ_W(X)=T^{p−1}. Thus whenever dim L>1 and u_{p−1}(K) is finite, every finite-dimensional W inside L satisfies dim W+1≤u_{p−1}(K). This yields dim L≤u_{p−1}(K)−1. Including dimensions zero and one gives the stated max(1,u_{p−1}(K)−1) bound. In a C_i field the defining property bounds u_{p−1}(K) by (p−1)^i. For a finite field this includes the C_1 property by the Chevalley–Warning theorem, and for an algebraic extension of a finite field it follows by applying the finite-field statement to a finite subfield containing all coefficients of any specified form. This proves assertion 3.

## 4. Characteristic three: constructing the composition algebra

Assume now p=3, and as before dim L>1. The preceding section applies on every finite-dimensional vector subspace, so the scalar function λ is a quadratic form on L in the dimension-free sense. Define the bilinear symmetric form
$$B(x,y)=\lambda(x+y)-\lambda(x)-\lambda(y). \tag{5}$$
Its bilinearity on L follows by applying the polarization identity for each quadratic polynomial on the span of the finitely many vectors involved. Also in characteristic three,
$$B(x,x)=2\lambda(x)=-\lambda(x),$$
which is nonzero whenever x≠0. Thus B is nondegenerate even if L were infinite-dimensional. Let
$$n(x)=B(x,x)=-\lambda(x).$$

From the formal derivative identity (4), or by expanding the common coordinate formula $(x+ty)^{[3]}$=λ(x+t y)(x+t y) on the span of x and y, its coefficient of t yields
$$[x,[x,y]]=\lambda(x)y+B(x,y)x
=-n(x)y+B(x,y)x. \tag{6}$$
(The coordinate identity is a formal polynomial identity by Section 3, so the derivative is valid over F_3 too.)

### 4.1. Orthogonality and norm identity

For any x,y, apply (6) with y replaced by [x,y], and also apply ad x to (6) itself. Comparing the two expressions for (ad x)^3 y gives
$$B(x,[x,y])x=0,$$
hence B(x,[x,y])=0 (also obvious at x=0). By interchanging x and y one obtains B(y,[x,y])=0. Polarizing the first identity in x shows
$$B(x,[z,y])+B(z,[x,y])=0.$$
By symmetry and antisymmetry of bracket this is the usual skew-adjointness identity for each fixed y:
$$B([y,x],z)+B(x,[y,z])=0. \tag{7}$$
Now (7) and (6) give the exact norm identity
$$\begin{aligned}
n([x,y])
&=B([x,y],[x,y])=-B(y,[x,[x,y]])\\
&=n(x)n(y)-B(x,y)^2.
\end{aligned}\tag{8}$$
Thus the Lie bracket is a two-fold vector cross product relative to B: it is orthogonal to its two arguments and satisfies the Gram determinant norm formula. No dimension bound has yet been assumed.

### 4.2. Adjoin a unit

On the vector space A=K⊕L define the bilinear multiplication
$$(a,x)(b,y)=\big(ab-B(x,y),\ ay+bx+[x,y]\big). \tag{9}$$
This is an algebra over K with unit (1,0); it need not be associative. Give it the quadratic form
$$N(a,x)=a^2+n(x). \tag{10}$$
Its associated polar form is 2ab+2B(x,y), which is nondegenerate since char K=3≠2 and B is nondegenerate. This is nondegeneracy in the usual sense of zero radical; no assertion that the polar map onto the full dual is surjective in an infinite-dimensional vector space is needed.

For a,b∈K and x,y∈L, set z=[x,y]. Orthogonality from Section 4.1 and the norm identity (8) yield
$$\begin{aligned}
N((a,x)(b,y))
&=(ab-B(x,y))^2+n(ay+bx+z)\\
&=a^2b^2-2abB(x,y)+B(x,y)^2\\
&\qquad+a^2n(y)+b^2n(x)+2abB(x,y)+n(z)\\
&=a^2b^2+a^2n(y)+b^2n(x)+n(x)n(y)\\
&=N(a,x)N(b,y).
\end{aligned}$$
All cross terms involving z vanish because B(x,z)=B(y,z)=0. Equation (8) cancels the remaining B(x,y)^2. Therefore N is a multiplicative nondegenerate quadratic form on a unital K-algebra, with no initial dimensionality assumption. This is exactly a composition algebra in the dimension-free formulation.

### 4.3. Apply the dimension-free Hurwitz theorem

We now use the classical Hurwitz classification as stated in R. D. Schafer, *An Introduction to Nonassociative Algebras*, Academic Press, 1966, Theorem 3.25; direct author text https://math.mit.edu/~hrm/palestine/schafer-nonassociative-algebras.pdf#page=84 . This theorem explicitly allows an algebra with identity of possibly infinite dimension over a field of characteristic different from two. The existence of a nondegenerate quadratic form permitting composition makes it isomorphic to the base field, a split or separable quadratic algebra, a quaternion algebra, or a Cayley algebra. In particular its dimension is 1, 2, 4 or 8. The zero-radical notion of nondegeneracy in this theorem and its proof is the usual one applicable to infinite-dimensional spaces.

Apply this theorem to (9)–(10). Since dim A=1+dim L, the algebra L must have dimension at most seven. In fact it has dimension 3 or 7 in the case dim L>1. This proves assertion 2 without any initial finite-dimensional classification hypothesis. The earlier source's Proposition 2.1 then describes its possible finite-dimensional isomorphism types, but that classification is not needed for the dimensionality result and is not claimed as new.

## 5. Scope and references

The new result settles the infinite-dimensional conjecture in characteristic three over arbitrary fields by transporting it to Hurwitz's dimension-free theorem. The elementary characteristic-two proof is included as well; it is consistent with the source's finite-dimensional result. The anisotropic-form argument (including the value restriction excluding nonzero (p−1)st powers) applies in all positive characteristics on fields with a bounded dimension of anisotropic degree-(p−1) forms, and in particular on all C_i fields. These conclusions are genuinely about potentially infinite-dimensional Lie algebras, not just the source's finite-dimensional classification. The algebraically closed case is already addressed in the source's Lemma 1.6.

No unrestricted solution in arbitrary fields of characteristic p>3 is claimed. The normed-cross-product construction specifically uses p=3, where the degree-(p−1) form is quadratic. It cannot simply be reused for larger p. The theorem does not assert that every restricted Lie algebra without two-dimensional restricted subalgebras is finite-dimensional; the absence of ordinary two-dimensional subalgebras is essential to the centralizer argument. The one-dimensional p-nilpotent algebra is permitted, and no claim of anisotropy is made for its zero p-operation.

Primary source identification: actual arXiv:1601.00352v4 §2, Conjecture 2.4 and Proposition 2.1, and Schafer's original book Theorem 3.25, including its explicit “possibly infinite dimension” scope, were verified. Classical Jacobson p-map identities, anisotropic-form field definitions, Chevalley–Warning and Hurwitz classification are antecedents rather than new results. The source's radial p-map and algebraically closed proof are credited explicitly. Current and historical exact prior screening is required for the narrower new scope before publication.
