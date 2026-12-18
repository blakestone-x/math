# Gutkin irreducibility from small-order groups at a divisor of (n+1)/2

December 18, 2026. Let n≥5 be odd, B=(n+1)/2, and Q_n the primitive reduced Gutkin polynomial of [3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md). Suppose B=u q^b, where q is prime, b≥1, u≥1 and q∤u. Set M=q^b. Each of these cases implies irreducibility over Q:

1. q is odd, gcd(q−1,2(u−1))=2, and M≥u+2.
2. q is odd, gcd(q−1,2(u−1))=4, and M≥max(u+2,u²+1).
3. q=2 and M≥4(u+1).

In particular n=2·q^b−1 is covered for q∈{2,3,5}, b≥1 and n≥5, with n=7 covered separately by the prime-power-leading case of 3626. For each fixed u≥2, all sufficiently large primes q≡−1 modulo 2(u−1) with q∤u are covered for every exponent b≥1.

**Proof.** If Q_n factors, group its primitive positive-lead irreducibles into two nonempty groups and let L,R be the leads of the products. The exact evaluator gives L,R>1, LR=B−1=uM−1, gcd(L,R)=1 and L^{2(B−1)}≡R^{2(B−1)}≡1 modulo B. The congruences multiply over factors, and LR≡−1 modulo M.

For q odd, q∤2(B−1). By Lagrange, both orders modulo M divide gcd(φ(M),2(B−1))=gcd(q−1,2(u−1)), since q^b≡1 modulo q−1. In case 1 the units square to 1 modulo M and hence each is ±1 there: q cannot divide both adjacent-by-two factors of X²−1. Any positive integer >1 in these classes is ≥M−1. This gives LR≥(M−1)²>uM−1, since the difference is M(M−u−2)+2>0.

In case 2 both orders divide four. If one is at most two then so is the other by LR≡−1 and the preceding product bound applies. Otherwise both have order four and their squares are −1, the unique residue of order two at an odd prime power. Then R≡−L⁻¹≡L modulo M. They are unequal as integers by coprimality. Exchange them if necessary so R≥L+M. Since L²+1≥M, we have L≥sqrt(M−1)≥u. This yields LR≥L(L+M)>uM−1.

For q=2, u is odd and M≥8. Since B−1 is odd, Lagrange and the power congruences imply L²≡R²≡1 modulo M. One of x−1,x+1 for odd x has 2-adic valuation one, while the other is divisible by M/2 whenever x²≡1 modulo M (the assertion for x=±1 is direct). Any L,R>1 in those classes is therefore at least M/2−1. Their product is ≥(M/2−1)², exceeding uM−1 by M(M/4−u−1)+2>0.

At u=1 the size requirements hold for q=3 or 5, and for q=2 when b≥3; b=2 has prime lead B−1=3, and b=1 has n<5. For fixed u≥2 the stated class of q gives gcd(q−1,2(u−1))=2 and the size hypothesis holds once q≥u+2. Dirichlet's theorem gives infinitely many primes in this class.

**Scope and prior work.** [Borisov–Filaseta–Lam–Trifonov (1999)](https://doi.org/10.4064/aa-90-2-121-153), Conjecture 3 and Theorem 4, formulates the general claim and proves density-one irreducibility with a power-saving exceptional bound. This does not imply every exponent in the fixed-prime thin families above. A targeted December 18 search found the original conjecture and density theorem but no exact prior statement of these criteria. This application uses the exact evaluator of 3626 and does not assert priority or settle general irreducibility.
