# Complete classification of pseudo-automorphisms of Alkauskas's cyclic cubic norm form

## Exact source question and theorem

Giedrius Alkauskas, Algebraic functions with Fermat property, eigenvalues of transfer operator and Riemann zeros, and other open problems, arXiv:1609.09842v1 (2016), https://arxiv.org/pdf/1609.09842, §4 printed p.4 Problem7 explicitly asks for all functions f,h: Z→C such that

  T(f(a),f(b),f(c))=h(T(a,b,c))     for all integers a,b,c,

where
  T(a,b,c)=a³−b³−c³−3ab²−3ac²+3abc+6b²c−3bc².

This is the norm form of K=Q(α), α³−3α+1=0, in the integral basis {1,α,α²−2}. The source credits his earlier Functional equation related to quadratic and norm forms, Lith. Math. J.45(2) (2005), DOI10.1007/s10986-005-0019-2, for the case f=h. The author-hosted 2008 thesis https://epublications.vu.lt/object/elaba%3A1934355/1934355.pdf, §2.5 printed pp.61–63, gives the actual same polynomial (2.20), verifies the integral basis and discriminant81, and proves the diagonal classification Prop.2.8. Here the two functions may be entirely different, and the norm image is explicitly included.

Theorem. Let V=T(Z³). All solutions to Problem7 are exactly the following:
* For any complex κ, f(n)=κ n for all n, and h(t)=κ³t for all t∈V.
* For any complex c, f(n)=c for all n, and h(t)=−c³ for all t∈V.
In each family h is arbitrary on Z\V. Precisely, V consists of 0 and the nonzero integers t for which v_p(|t|) is divisible by 3 for every rational prime p≠3 with p not congruent to ±1 modulo9.

Thus all such pseudo-automorphisms f are linear homogeneous or constant, without any regularity, injectivity, multiplicativity, parity, or a priori h=f assumption. In particular this also answers Problem6 for the displayed cubic basis, but not arbitrary fields or bases.

## 1. Removing the constant-at-zero case

Suppose the functional equation holds and write A=f(0). Equal values of T on argument triples must give equal values after applying f coordinatewise. For every integer n, note
  T(n,0,0)=T(0,−n,0)=T(0,0,−n)=n³.
With U=f(n), V'=f(−n), we obtain
  T(U,A,A)=T(A,V',A)=T(A,A,V').
By direct expansion,
  T(A,V',A)−T(A,A,V')=9A V'(V'−A).
If A≠0, every value of f belongs to {0,A}, since n was arbitrary. If U=0, the first expression is T(0,A,A)=A³; the last expression is either T(A,A,0)=−3A³ or T(A,A,A)=−A³. Neither agrees, since A≠0 in C. Therefore U=A for every n: f is constant. This also verifies the constant family's value of h on the norm image. Henceforth suppose f(0)=0 and f is nonconstant. (The constant zero solution is already included.)

The same equal-norm identities now yield
  f(−n)³=−f(n)³.                                      (1)

## 2. Galois symmetry forces a nearly additive law

Define
  Q(B,C)=B²−BC+C²,    D(B,C)=−B³−C³+6B²C−3BC².
Then T(a,b,c)=a³−3a Q(b,c)+D(b,c). The cyclic Galois automorphism sends α→α²−2→−α−(α²−2)→α; equivalently the following is directly verifiable as a polynomial identity:
  T(a,b,c)=T(a,−c,b−c).                                (2)
For any fixed b,c∈Z, applying the functional equation to (2) and comparing the two T expressions at every a gives
  −3 f(a)[Q(f(b),f(c))−Q(f(−c),f(b−c))]
    + D(f(b),f(c))−D(f(−c),f(b−c))=0.
Since f has at least two distinct complex values, this affine polynomial in f(a) must have both coefficients zero. In particular
  Q(f(b),f(c))=Q(f(−c),f(b−c)).                       (3)

Taking b=0 in (3), and using Q(0,C)=C² and Q(V',V')=(V')², gives f(−c)²=f(c)². In conjunction with (1) this proves f(−c)=−f(c): when f(c)=0 the square identity gives f(−c)=0; otherwise the square ratio is ±1 and the cube ratio is −1, so it is −1.

Write B=f(b), C=f(c), X=f(b−c). Now equation (3) reads
  B²−BC+C²=C²+CX+X²,
or
  (X+B)(X−B+C)=0.                                    (4)
So either X=B−C or X=−B. Apply (4) to the swapped pair c,b. Oddness gives f(c−b)=−X, so either −X=C−B or −X=−C. If the first option holds, X=B−C as desired. If a genuinely nonadditive case X≠B−C holds, the second option forces X=C, and the original (4) forces X=−B. Thus C=−B and B≠0. Translating from differences to sums using oddness, we obtain an exact necessary law:
  f(x+y)=f(x)+f(y), except that when f(x)=f(y)=u≠0,
  the alternative f(x+y)=−u is allowed.                 (5)
If the alternative never occurs, f is additive on Z and hence f(n)=n f(1), one of the asserted homogeneous solutions.

## 3. Associativity collapses every nonadditive candidate to period three

Suppose there are integers x,y such that f(x)=f(y)=u≠0 but f(x+y)=−u. We claim every value of f belongs to {−u,0,u}. If not, let z∈Z with w=f(z) outside this set. Applying (5) to (x+y)+z uses distinct values −u and w and gives −u+w. Applying it to x+(y+z) first gives f(y+z)=u+w (because w≠u), and then f(x+y+z)=2u+w (because w≠0 makes f(y+z)≠u). Associativity contradicts u≠0 in C. Therefore f(Z)⊆{−u,0,u}.

Associate −u,0,u respectively to −1,0,1 in Z/3Z. Equation (5) now says precisely that the resulting map Z→Z/3Z is additive: when two equal nonzero values are added, their ordinary sum lies outside the set, and only the alternative with the correct residue is possible. It is nonzero, hence onto; every homomorphism of Z to Z/3Z is multiplication by its value on 1. Writing r(n)∈{−1,0,1} for the centered residue of n modulo3, every nonadditive candidate thus has the exact form f(n)=κ r(n) for one κ≠0.

A final equal-norm identity excludes this entire family, not merely particular coordinates. Direct arithmetic gives
  T(−2,−2,−1)=1=T(1,0,0),      T(1,1,−1)=−17.
But r(−2)=1, r(−1)=−1, r(1)=1 and r(0)=0. The required equation at the two equal norms would give
  −17 κ³ = T(f(−2),f(−2),f(−1))
          = T(f(1),f(0),f(0)) = κ³,
impossible. Consequently the alternative in (5) never occurs. Every nonconstant solution f with f(0)=0 is linear homogeneous, which by cubic homogeneity determines h(t)=κ³t at every t∈V. The converse for both linear and constant families follows immediately from the polynomial T (whose value at (1,1,1) is −1). There is no requirement on h outside V.

## 4. Exact arithmetic description of the norm image

The original problem specifies the integral norm form; the author's thesis §2.5 proves that the displayed basis is integral and the field discriminant is81. To describe V, use α=ζ+ζ^(−1) for ζ a primitive ninth root of unity, since α³−3α=ζ³+ζ^(−3)=−1. Thus K is the maximal real subfield of Q(ζ), a cyclic extension of degree3. The standard cyclotomic splitting law gives, for p≠3, residue degree the order of p in (Z/9Z)^×/{±1}; hence p splits completely exactly when p≡±1 mod9, and is inert otherwise. The prime3 is totally ramified, as follows from total ramification in Q(ζ)/Q and passage to the real cubic subfield.

By the classical Minkowski ideal-class bound for a totally real cubic field of discriminant81, each ideal class has an integral ideal of norm at most
  (3!/3³)√81 =2 .
Since 2 is inert there is no ideal of norm2, and an ideal of norm1 is the unit ideal. Thus every ideal class is trivial and the ring of integers OK is a principal ideal domain.

For any nonzero algebraic integer β, the absolute integer norm is the norm of its principal ideal, and its prime exponents are sums of residue degrees times prime-ideal exponents. For an inert rational prime the residue degree is3, so its exponent is a multiple of3. Conversely, every split prime and the totally ramified prime3 have a prime ideal of norm p, which is principal. A generator has norm ±p, and multiplication by −1 changes the sign of norm in degree3, so p itself is a norm. For every inert prime p, the rational integer p has field norm p³. Taking finite products gives an algebraic integer of norm any positive integer satisfying the inert divisibility condition, and multiplying by −1 gives every corresponding negative integer. Zero is the norm of zero. The norm form T in an integral basis takes exactly these values. This proves the final assertion, and completes the full classification.

As a consistency check, in the previously studied special case f=h, for a homogeneous solution at t=1 we have κ=κ³, yielding κ∈{−1,0,1}. For a constant solution at t=0 we have c=−c³, yielding c∈{0,i,−i}. This exactly recovers the five solutions in the earlier source Prop.2.8.

## Priority and boundaries

Primary 2016 §4 Problem7 current exact and thesis §2.5 Prop.2.8 checked directly. The latter solves only the one-function diagonal equation and is explicitly credited; the thesis given polynomial, integral basis and discriminant are also antecedents. Historical and current targeted searches for Alkauskas Problem7, cubic two-function norm forms and their pseudo-automorphisms yielded the original 2005/2008 diagonal work and 2016 problem list, not a subsequent complete two-function classification. The author's current institutional research list still lists the 2005 article and the 2016 open-problem list, no separate solution found. Own exact source ID had zero hits before the separate contemporaneous A220420 result. Raw WRS/AIRR exact source ID, DOI and cubic norm-form terms zero (sole AIRR Alkauskas mention unrelated Gauss map). The norm-image arithmetic uses standard cyclotomic splitting and Minkowski ideal-class theory, not novel number-field facts. There is no claim to classify Problem6 for any different integral basis or field.
