# Exact rational evaluation and irreducible families of odd Gutkin indices

December 18, 2026. This is an odd-index result and does not resolve the general Gutkin irreducibility conjecture.

For odd n≥5 put A=(n−1)/2, B=(n+1)/2=A+1, r=A/B, and let
```
P(X)=A(X^(n+1)−1)−B(X^n−X),
Q(X)=P(X)/[(X−1)^3(X+1)].
```
This is the primitive normalization: gcd(A,B)=1, P is primitive, and division by the monic primitive stripped polynomial preserves primitivity. BFLT Lemmas 20–21 say that the roots of Q all lie on the complex unit circle and none is real. Thus every integer factor F with positive leading coefficient L is reciprocal, has even degree d, and has positive constant term L (pair conjugate roots).

**Theorem.** In a primitive factorization of Q, the leading coefficients L of its nonconstant irreducible rational factors are >1 and partition the complete prime-power blocks of A. For each such factor,
```
B^d F(A/B) = L^n,
L^(n−1) ≡ 1 (mod B),
L^(n−1) ≡ 1 (mod A/L).
```
Congruence modulo 1 here imposes no condition. In particular Q is irreducible whenever A is a prime power, and whenever the displayed constraints exclude every proper factor-leading block.

**Proof.** The product of the positive leading coefficients is A. For each q|A the reduction of P is B(X−X^n), with simple zero at 0. The stripped denominator has unit constant term, so Q also has simple zero there modulo q, including for q=2. Any factor with q|L has q|F(0); no two factors can have this property or the mod-q zero would be multiple. Thus q belongs to a unique factor, with the full exponent b=v_q(A)=v_q(L). Since the complementary polynomial is a unit at zero modulo q, F'(0) is also a q-unit and Hensel gives a root α in qℤ_q. The identity
```
P(X)/B=(X−r)+(rX−1)X^n
```
gives v_q(α−r)=n v_q(α)>v_q(α), so v_q(α)=v_q(r)=b. Because α and r are q-integral, polynomial subtraction gives v_q(F(r))≥nb. Hence L^n divides B^d F(r); if L=1 the assertion is vacuous. The latter integer is positive, being L times the product of |A−Bζ|² over one representative ζ of each conjugate root pair. Evaluate the full polynomial at r:
```
P(r)=B(r²−1)r^n,   Q(r)=B r^n/(r−1)^2=B³r^n,
B^(n−3)Q(r)=A^n.
```
Multiplying the positive integer divisibilities of all factors gives equality of the products, so every divisibility is equality. A hypothetical L=1 factor has each |A−Bζ|>B−A=1 (ζ lies on the unit circle and is not 1), contradicting equality to 1. Thus no monic factor exists; no cyclotomic nonresonance theorem is needed here. Modulo B, the evaluation leaves just L A^d≡L by d even, and q|L implies q|A hence gcd(L,B)=1; cancel L. Modulo A/L the evaluation leaves F(0)B^d≡L, since A is zero and B is one. Here L is a unit by the full prime-power allocation, so cancel L again. This proves all claims.

**Infinite families.** Fix any integer t≥2. Form the explicit finite set S_t of all prime divisors of L^(2t)−1 over unitary divisors L>1 of t (unitary means gcd(L,t/L)=1 and includes L=t). For every prime q not dividing t and not in S_t, and every integer b≥1, the polynomial at n=2t q^b+1 is irreducible. Indeed if it factors, choose a factor missing the unique q^b leading block. Its L>1 is a unitary divisor of t. Reducing the mod-A/L constraint modulo q gives L^(2t q^b)≡1 (mod q). Fermat or the identity x^q=x in the prime field gives L^(2t)≡1, impossible by the exclusion. In particular q>t^(2t)−1 always suffices, and there are infinitely many relevant q for each t. This covers arbitrary exponents b and does not require q itself to satisfy any other primality test.

**Explicit no-exception progressions with b=1.** For every prime q, all four polynomials at n=4q+1, 6q+1, 10q+1 and 14q+1 are irreducible. If q=t for t=2,3,5,7, A=t² and the prime-power-leading result applies. Otherwise the only possible factor leading coefficients would be t and q, and we check the finite lists of prime divisors of t^(2t)−1:
- t=2: 15=3·5; q=3 gives n=13, index prime and the identity packet of the [companion ramified theorem](https://github.com/blakestone-x/math/blob/a74ae57ea80a16fad47cba1f8215044d64e0a1ab/Gutkin-Billiards/ramified-factor-degrees-3620/theorem.md) is all of Q. q=5 gives n=21; at p=3, the only nonidentity order-seven orbit has ord₇(3)=6, so the companion theorem gives a single factor of degree 18.
- t=3: 728=2³·7·13; q=2 gives n=13 as above; for q=7,13 the residue of t^(2tq) modulo tq+1 is respectively 9,9, contrary to the theorem.
- t=5: 9765624=2³·3·11·71·521; q=2 gives n=21 as above; for q=3,11,71,521 the residues of t^(2tq) modulo tq+1 are respectively 9,25,317,25, all different from one.
- t=7: 678223072848=2⁴·3·29·113·911·4733; q=2 fails for the complementary lead L=2 because 2^28≡2 (mod 7). For q=3,29,113,911,4733 the residues of t^(2tq) modulo tq+1 are respectively 5,145,313,7,29749. All factors in these four short integer factorizations are prime by trial division up to their square roots, and residues are checked by repeated squaring.

**Prior-art scope.** [Borisov–Filaseta–Lam–Trifonov (1999)](https://doi.org/10.4064/aa-90-2-121-153), Lemmas 20–21, provides the exact stripping and unit-circle inputs. Their Theorem 4 gives O(X^(4/5+ε)) exceptions up to X. For fixed t and b=1 this implies almost all prime q are covered in proportion, by the prime number theorem. It does not provide the explicit finite exception set uniform in b, or the four all-prime progressions stated above. The exact evaluation and the stated allocation/congruence application are proved here. This is not a priority claim.
