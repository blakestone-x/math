# Wildly ramified cyclic cubic norm forms: a full basis-family classification

Generalizing the preceding complete Alkauskas Problem7 solution. The broad Problem6 in arXiv:1609.09842v1 §4 asks for pseudo-automorphisms of norm forms in arbitrary integral bases of arbitrary number fields. We give a complete infinite family: every cyclic cubic field ramified at 3, in every integral basis of the described trace-zero Galois type. The classical field theory used below is not claimed novel.

## Theorem

Let K/Q be cyclic cubic and ramified at the rational prime 3, let σ generate Gal(K/Q), and let O be its ring of integers. There exists an element α∈O of trace zero such that {1,α,σα} is an integral basis. For EVERY such α, define the cubic norm form
  T(a,b,c)=N_{K/Q}(a+bα+cσα),
and extend it as a polynomial to complex inputs. Then every f,h:Z→C satisfying
  T(f(a),f(b),f(c))=h(T(a,b,c))  for all integers a,b,c
is one of the following:
  f(n)=κ n,   h(t)=κ³t on T(Z³);
  f(n)=A,     h(t)=A³T(1,1,1) on T(Z³).
Here κ,A are arbitrary complex constants and h is arbitrary outside the norm image. Both families are sufficient. No claim for other integral bases or for the unramified-at-3 cubic fields.

The norm image in this generality also has an exact standard ideal-class description: a nonzero integer t is represented iff there exist nonnegative integers e_P for every prime ideal P above primes dividing |t| such that for every rational prime p dividing |t|,
  Σ_(P|p) f(P/p)e_P = v_p(|t|),
and the class of the product ideal ∏_P P^(e_P) is trivial. The condition is finite, handles class numbers greater than one, and follows from principality and the change of norm sign by negation. For zero representation is immediate. We do not assert class number one for the general fields.

## 1. Natural integral bases and the modulo-three algebra

The prime 3 is totally ramified in K, since the extension is Galois of prime degree and ramifies there. Thus 3O=P³ for a unique prime ideal P with residue field F₃. The ring R=O/3O is isomorphic to F₃[t]/(t³): choose an element π∈P\P², possible since P/P² is nonzero, and put t=π mod3. Its cube vanishes, while 1,t,t² are linearly independent over F₃, as seen from their distinct P-valuations 0,1,2 of any terms with nonzero coefficients; a sum congruent to zero modulo P³ would have valuation≥3, impossible for a nonempty such combination. Since R has 3³ elements, these elements form a basis and generate the displayed ring. This is a global quotient argument and does not require P principal.

Trace of multiplication by any element of O, reduced modulo 3 in an integral basis, equals the F₃-linear trace of multiplication by its residue in R. For an element a+bt+ct² the multiplication matrix in 1,t,t² is triangular with all diagonal entries a; its trace is 3a=0. Hence Tr(O)⊆3Z. As Tr(1)=3, put O₀={β∈O:Trβ=0}; then
  O=Z·1 ⊕ O₀,
since β−Tr(β)/3 has trace zero, and the intersection is zero.

The lattice O₀ is free abelian of rank2, invariant under σ with 1+σ+σ²=0 there. It is therefore a module over the Eisenstein integer ring Z[ω], ω a root of ω²+ω+1=0, with ω acting as σ. It is torsionfree as such a module: a nonzero Eisenstein integer r has nonzero rational integer norm r rbar, and if r annihilates β, so does that nonzero integer, forcing β=0. It is finitely generated since it has a finite abelian generating set. The Eisenstein integer ring is Euclidean, hence PID, so this module is free. Its Z-rank2 shows its rank over Z[ω] is one. Choose a free generator α; then α,σα is a Z-basis of O₀, and 1,α,σα an integral basis of O. Every integral basis of this type gives the norm-form structure below, so no particular generator needs to be selected.

## 2. Algebraic identities and constant-at-zero exclusion

Put Q(B,C)=B²−BC+C² and D(B,C)=N(Bα+Cσα), where N denotes the polynomial norm. Total reality holds because complex conjugation in a cyclic group of order3 is trivial. The zero trace and cyclic conjugates give
  Tr((Bα+Cσα)²)=Tr(α²) Q(B,C),
since Tr(α·σα)=−Tr(α²)/2 by squaring α+σα+σ²α=0. Therefore
  T(a,b,c)=a³−q a Q(b,c)+D(b,c),  q=Tr(α²)/2>0.
This is the coefficient formula for N(a+β)=∏_(i=0)^2(a+σ^iβ). The norm invariance under σ also gives the polynomial identity
  T(a,b,c)=T(a,−c,b−c).

If f is constant, its family in the theorem is immediate. Otherwise comparison of the equal-norm triples above, for all a at each fixed b,c, yields both
  Q(f(b),f(c))=Q(f(−c),f(b−c)),
  D(f(b),f(c))=D(f(−c),f(b−c)).
Indeed the difference is affine in at least two distinct values f(a), and q≠0.

Write D(B,C)=r(B³+C³)+u B²C+v BC², with r=N(α)≠0, using norm invariance N(σα)=r. Here u≠v: if u=v, then D(1,−1)=0 by direct expansion, contradicting N(α−σα)≠0 (the two basis elements are distinct). At c=0 the second identity gives D(B,A)=D(A,B), with A=f(0), B=f(b), since −c=0 and b−c=b. Its difference is (u−v)AB(B−A). Thus if A≠0 every f-value is 0 or A. At b=0 the first identity gives Q(A,f(c))=f(−c)². If f(c)=0, this forces f(−c)=A (the only nonzero value allowed). Applying it instead at −c then gives A²=0, contradiction. Hence f would be constant. We conclude a nonconstant solution must have f(0)=0.

## 3. Reduction to an additive or centered-residue function

For f(0)=0, the first identity at b=0 gives f(−c)²=f(c)². The second at b=0 gives
  r f(c)³ = D(f(−c),f(−c)) = −r f(−c)³,
because α+σα=−σ²α and the norm has odd degree. Since r≠0 this combines with the square relation to prove oddness.

With B=f(b), C=f(c), X=f(b−c), the quadratic comparison becomes
  (X+B)(X−B+C)=0.
Swapping b,c and using oddness gives also (−X+C)(−X−C+B)=0. If X≠B−C, these imply X=−B=C, with B nonzero. Exactly as in the preceding specific-field proof, f obeys the addition law
  f(x+y)=f(x)+f(y)
except that for f(x)=f(y)=u≠0 the alternative f(x+y)=−u is allowed. If there is no exceptional pair, additivity on Z gives f(n)=κn. If there is an exceptional pair, any value w=f(z) outside {−u,0,u} would force
  f((x+y)+z)=−u+w,  f(x+(y+z))=2u+w,
a contradiction. Thus the range lies in that three-point set. Identifying these values with Z/3Z via ±u↔±1 gives an additive nonzero homomorphism, by the addition law. Consequently the only nonadditive candidates are f(n)=κ r(n), κ≠0, where r(n) is the centered representative −1,0,1 of n modulo3.

## 4. Excluding the three-periodic case uniformly

We now use the ramification at 3, instead of the numerical norm identity for the original specific field. In the ring R of section1, the induced automorphism σ preserves the unique maximal ideal (t) and takes
  σ(t)=a t+b t²,
where a∈F₃^×, b∈F₃. It has order dividing3, so a³=1 and a=1. Moreover b≠0: if b=0 then σ acts identically on all of R, contrary to the fact that the distinct integral basis elements α,σα have linearly independent residues modulo3. Write α mod3 = c+d t+e t². Then σα−α = d b t² in R, with d≠0 since otherwise their residues would coincide. Thus this difference spans the line F₃ t².

For each sign ε=±1 choose γ∈O with residue 1+ε t, a unit of R, and choose β∈O whose residue is its inverse. The actual algebraic integers βγ and βσγ have equal field norms by multiplicativity and Galois invariance. Their residues in R are
  βγ ≡1,
  βσγ ≡(1+ε t)^(-1)(1+ε t+ε b t²)=1+ε b t².
The equality follows since multiplying t² by the inverse of 1+ε t leaves t² unchanged modulo t³. As d∈F₃^× and ε ranges over both signs, the second residues run exactly over 1±(σα−α). Hence in the integral basis the first residue triple is (1,0,0), and the second centered residue triples are (1,1,−1) and (1,−1,1), in some order. No equality of norms modulo 3 is being substituted for real equality: these pairs are lifts with EXACT equal integer norms as above.

If a three-periodic candidate f(n)=κr(n), κ≠0, satisfied the equation, each of these two pairs would require, by coordinatewise centered residues and homogeneity,
  T(1,0,0)=T(1,1,−1)=T(1,−1,1).
But T(1,0,0)=1, Q(1,−1)=Q(−1,1)=3, and D(1,−1)+D(−1,1)=0 by cubic homogeneity. The average of the last two T values is therefore 1−3q≠1. This is a contradiction, excluding the exceptional family.

Every nonconstant f is hence linear, and h on represented integers is forced by homogeneity as claimed. The constant case also follows from homogeneity, and both are sufficient by direct substitution. The ideal-class description follows from the factorization of principal ideals and the change of sign by multiplication by −1, since the degree is odd. This proves the theorem.

## Infinite-family scope and prior

The field class is infinite, for instance choose a primitive order-three Dirichlet character modulo9 and multiply by an order-three character modulo a varying prime ℓ≡1 mod3; the character of conductor 9ℓ defines a cyclic cubic subfield of Q(ζ_(9ℓ)), ramified at both3 and ℓ by the nontrivial character on each factor of the inertia group in the cyclotomic Galois group. Infinitely many such primes by Dirichlet's theorem, and distinct ℓ give distinct fields. The basis construction uses only elementary trace and Eisenstein-module structure and applies irrespective of class number.

The source §4 Problem6 is broad across fields and arbitrary integral bases; this theorem gives a whole explicitly characterized basis family, not a complete answer to that unrestricted question. It specializes to the preceding complete Problem7 theorem in conductor nine (the original polynomial corresponds to α=ζ9+ζ9^−1 and σα=α²−2 for a suitable generator σ); the explicit arithmetic norm image in that field is due to its class number one and classical splitting. Direct Alkauskas 2005 author PDF §5 Prop3 only proves the diagonal one-function case of that specific cubic field; author's thesis §2.5 confirms the same scope; neither claims this two-function family. Historical/current exact cyclic-cubic pseudo-automorphism and trace-zero norm-form searches found these original sources but no matching classification. WRS/AIRR exact source IDs and relevant norm pseudo-automorphism terms zero except an unrelated Alkauskas Gauss-map entry. Classical Galois norm symmetry, Eisenstein module freeness, ideal-class description and cyclotomic splitting are antecedents; the distinct result is the pseudo-automorphism classification via near-additivity and the uniform exact equal-norm residue-pair exclusion.
