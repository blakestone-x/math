# A factor-degree barrier and irreducibility at every odd prime square

December 18, 2026. This strengthens the conditional prime-power criterion of the [companion ramified-packet theorem](https://github.com/blakestone-x/math/blob/a74ae57ea80a16fad47cba1f8215044d64e0a1ab/Gutkin-Billiards/ramified-factor-degrees-3620/theorem.md). The general Gutkin irreducibility conjecture is not resolved.

Let n≥5 be odd, let A=(n−1)/2 and B=(n+1)/2, and put
```
P(X)=A(X^(n+1)−1)−B(X^n−X),
Q(X)=P(X)/[(X−1)^3(X+1)].
```
The scalar normalization makes both P and Q primitive integer polynomials: P is primitive because its nonzero coefficients are ±A, ±B with gcd(A,B)=1, and the denominator is monic primitive. The roots of Q are all nonreal and on the complex unit circle by BFLT Lemmas 20–21.

**Theorem 1: universal factor-degree barrier.** Every primitive irreducible integer factor F of Q has a prime divisor q of its leading coefficient. With d=deg F, b=v_q(A)≥1, necessarily
```
q^(nb) ≤ |B^d F(A/B)| ≤ |lc(F)| n^d ≤ A n^d < n^(d+1).
```
In particular 2^n<n^(d+1). The prime q may equal 2. This does not assert equality or an optimal universal factor-degree lower bound.

**Proof.** If the leading coefficient of F had absolute value one, the algebraic integers constituting its roots, together with all their conjugates, would have modulus one, so Kronecker's theorem makes them roots of unity. No root of Q can be a root of unity: if ζ≠±1 is a root of unity, write ζ=e^(2πiρ) with rational 0<ρ<1 and ρ≠1/2. If ζ^n=−1, then P(ζ)=ζ+1≠0 directly, so the tangent at nπρ is defined for any such root of Q. The Cayley formula tan(πρ)=−i(ζ−1)/(ζ+1) translates P(ζ)=0 exactly to tan(nπρ)=n tan(πρ), excluded by Van Cyr's rational-angle theorem [arXiv:1103.5072](https://arxiv.org/abs/1103.5072). The stripped factors remove ζ=±1 entirely by BFLT Lemma 20.

Now let q divide lc(F); by Gauss's lemma q divides lc(Q)=A. Since the nonreal roots of F lie on the unit circle, conjugation sends every root to its reciprocal. The constant and leading coefficient have the same absolute value, so q divides F(0). In Q modulo q the root zero is simple: P modulo q is B(X−X^n), with B a q-unit, and the stripped divisor has q-unit constant coefficient. Thus the complementary integer factor H in Q=FH has q-unit value at zero, and F'(0) is a q-unit. Hensel gives a root α∈qℤ_q of F. Since the denominator of r=A/B is a q-unit, the exact equation
```
P(X)/B=(X−r)+(rX−1)X^n
```
shows v_q(α−r)=n v_q(α), because rα−1 is a unit. Since n>1 the left valuation exceeds v_q(α), forcing v_q(r)=v_q(α)=b. Subtraction of integral polynomial evaluations now implies v_q(F(r))≥nb. The integer B^d F(r) is nonzero because 0<r<1 whereas every complex root of F has modulus one. As each factor |r−ζ|≤r+1=n/B, the usual complex factorization bounds this integer by |lc(F)|n^d≤An^d. This proves the result at all q including 2. No estimate on the p-adic position of general roots of nonunit modulus is assumed.

**Theorem 2: prime-power application.** Q at n=p^a is irreducible whenever p≥5 is an odd prime and a≥1 satisfies p≥a log₂ p; in particular Q_{p²} is irreducible for every odd prime p. The condition p≥a log₂p is convenient rather than optimal. A sufficient exact version for a≥2 is n^(p^(a−1)−2)≤2^n; it includes p=3,a=2. If one uses the smallest effective value q^v_q(A) among primes dividing A in place of 2, the same proof gives the correspondingly stronger elementary criterion. In particular, for n≡3 mod 4 and n≥5, A is odd and one may use 3 in place of 2. Thus for p≡3 mod 4 and odd a, the simple sufficient condition improves to p≥a log₃p.

**Proof.** For a=1 and p≥5, the identity packet in the exact ramified theorem consists of one factor of degree p−3, which is all of Q. For a≥2, that theorem gives a single irreducible Q_p factor of degree p^(a−1)(p−1). If Q had a proper rational factorization, some irreducible rational factor would miss that packet and hence have d≤p^(a−1)−3. If this bound is zero, as at n=9, reducibility is already impossible. Otherwise the exact sufficient criterion yields n^(d+1)≤n^(p^(a−1)−2)≤2^n, contradicting Theorem 1. If p≥a log₂p=log₂n, then p^(a−1) log₂n≤n, which implies the exact sufficient criterion. For p≥5, 2 log₂p≤p: the inequality holds at p=5 (25<32), and x−2log₂x is increasing for x≥5 as its derivative is positive. This covers every p² with p≥5, together with n=9 as above. The elementary bound with the minimum q^v_q(A) follows by applying Theorem 1 at a q dividing the leading coefficient and observing that this q divides A.

**Prior-art scope.** [Borisov–Filaseta–Lam–Trifonov (1999)](https://doi.org/10.4064/aa-90-2-121-153) established density-one irreducibility, the complex unit-circle lemma and a coarser local-cluster criterion; [Cyr](https://arxiv.org/abs/1103.5072) supplies the rational-angle nonresonance. Neither dependency is newly proved here. The prime-square conclusion is a consequence of the companion exact ramified degree theorem and the present near-rational q-adic root plus height argument. No claim is made about all larger exponents or historical priority.
