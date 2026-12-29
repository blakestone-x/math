---
title: "Global prime-support restrictions on Ferris wheel numbers"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "A Ferris wheel number is an integer whose positive divisors can be placed around a regular polygon with zero weighted center of mass. Extending the known cyclotomic trace obstruction, we construct a universal rearrangement bound with rigorous analytic and Euler-product tails. This excludes every odd integer and every integer coprime to fifteen; a further fixed-support calculation proves strong necessary conditions independent of the sizes of the prime exponents."
---

# Theorem and relation to prior work

Let n>1 have k=τ(n) positive divisors. It is called Ferris if they admit an ordering f(0),...,f(k−1) with Σ_j f(j) ζ^j=0 for a primitive kth root ζ.

**Theorem.** Every Ferris wheel number is divisible by 6 or 10. If 3 does not divide it, it must have at least eight distinct prime factors. No n with at most two distinct prime factors qualifies. With exactly three primes its support must be

$$
\{2,3,q\},\quad q\in\{5,7,11,13\}.
$$

These are necessary global restrictions, with no bound on n or its exponents. Only the possibility q=5 is established by examples from the prior work. We do not assert the other three allowed supports occur, or that eight or more primes suffice.

Philip Weiss posed existence in MathOverflow 515611 (September 2026) [1]; examples were given by Vepir. Will Sawin's normalized cyclotomic field trace and Vepir's sorted negative-weight rearrangement bound are precisely the prior method underlying our proof. Follow-up 516640 [2] contains Sharky Kesa's prior examples 9,331,200 and 9,720,000, both with support {2,3,5}; the two-prime impossibility was also asserted in comments before this draft, with no displayed uniform proof in the inspected thread. Our exact global certificate supplies that obstruction and additional restrictions but does not claim to be the first assertion of minimum support three. Scoped second searches found no identical proof of the additional global restrictions; priority provisional.

# Trace and universal majorant

Let k=τ(n)>1, ζ primitive kth root. Rotate to put n at index0. Vanishing implies


$$
0=n+\sum_{j=1}^{k-1}f(j)\frac{\mu(k/\gcd(k,j))}{\varphi(k/\gcd(k,j))}.
$$

This is Sawin's normalized field trace: element of order m=k/gcd(k,j) has normalized trace μ(m)/φ(m), since restriction of units mod k onto units mod m surjects and sum of primitive mth roots is μ(m). Exactly φ(m) indices of order m for every divisor m of k. Divide by n, write f(j)/n=1/d with d=n/f(j), proper complementary divisor of n distinct and >1. Drop nonnegative μ=0,+1 terms; necessary
 1≤sum of negative trace contributions in absolute value.

Define universal weight sequence w₁≥w₂≥… as multiset union over all squarefree integers m>1 with μ(m)=−1, taking weight 1/φ(m) repeated φ(m) times. For actual k the negative weights form submultiset indexed by m|k. Sort them decreasingly, each is ≤ corresponding universal w_i. Sort available proper complementary divisors increasingly, each is ≥ corresponding member of any larger allowed integer family. By rearrangement inequality (swap inverted matches increases product sum), for any increasing sequence d₁,d₂,… listing an integer family containing all complementary divisors of n (and possibly more) we obtain


$$
1\le\sum_{i\ge1}\frac{w_i}{d_i}.
$$

If actual list finite, pad absent contributions by zero. This majorant deliberately drops positive terms, so value≥1 is *not sufficient* for Ferris existence. We prove values <1 in cases above.

# Exact enumeration of universal weights

For squarefree m, φ(m)^2≥m/2, since (p−1)^2≥p for odd primes and p=2 contributes ratio1/2. Thus to enumerate all weights ≥1/M it suffices to enumerate m≤2M², check squarefree odd number of prime factors, and φ(m)≤M. Include φ(m) copies of integer denominator φ(m); sorted denominator ascending = weights descending. Finite list exactly first L weights, including all ties at cutoff. With M100 got L2543, M200 L10265, M600 L90915, M1000 L249511. Independent trial factorization and Euclidean totient/Möbius sieve agreed M100/M200. Fixed-scale exact integer arithmetic uses scale S=10¹⁸, upper rounding ceil(S/(denominator*integer)) for each contribution; sums prove rigorous upper rational bounds.

# Arbitrary prime-count obstruction: uniform analytic tail

For any squarefree m, strengthen m<3 φ(m)^(7/6). For primes p≥5, p⁶≤(p−1)^7: ratio (p−1)^7/p⁶ increasing on p>1 and true p5 by exact 4^7=16384 >15625=5^6. Multiplicative ratio m/φ(m)^(7/6) thus maximized at possible factors 2 and3, ≤6/2^(7/6)<3. Number N(y) of weights ≥1/y for y≥1 ≤3y^(13/6) because contributing m<3 y^(7/6) and each contributes ≤y copies. If w_i=1/y with integer y then i≤N(y), so w_i≤(3/i)^(6/13). For a family d_i≥c i (c>0),


$$
\sum_{i>L} \frac{w_i}{d_i}\le\frac{13}{6c}(3/L)^{6/13}.
$$

Tail certificate comparing this with 1/K uses exact integer power inequality
 [13*cden*K]^13 *3^6 ≤ [6*cnum]^13 *L^6
 if c=cnum/cden. No root rounding or approximate tail.


- Odd n: every proper complementary divisor is odd >1. Take d_i=2i+1≥2i. M100, L2543. Head upper S×0.764885645782779796 exactly, tail ≤1/10 via integer power comparison. Total <0.865<1. Thus all Ferris even.

- If 3∤n and 5∤n: take all integers >1 coprime to15. For d_i, note among integers 2,…,d_i at most 2d_i/3 avoid divisibility by3 (count d_i−floor(d_i/3)−1≤2d_i/3), so d_i≥(3/2)i. M600, L90915, head ≤0.982101314841296846; exact tail ≤1/80, total ≤0.994601314841296846<1. Higher M1000 independently gives ≤0.992802255469692426. Thus 3 or5 divides any Ferris, combined with evenness yields 6|n or10|n.

# Fixed-support obstruction: smooth reciprocal tail

Let P be a fixed set of primes. Take d_i increasing P-smooth integers >1 (all prime factors in P). For any actual ordered prime set Q with ≤|P| primes coordinatewise ≥ corresponding primes of P, map each actual integer's exponent vector injectively to same exponents on P and trailing zero exponents. Each mapped integer ≤ original, so kth P-smooth integer≤kth actual. Thus bound for P dominates all such Q regardless of exponents.

Enumerate all P-smooth d≤D (D=10⁶) exactly with nested multiplication loops, no duplicate factorization. With H such integers and H≤L universal weights available, head sum upper via integer ceil. Tail use w_i≤1 and exact Euler product
 sum_{i>H}1/d_i=∏_{p∈P}p/(p−1)−1−∑_{i≤H}1/d_i.
Bound outward with total upper ceil and partial reciprocals lower floor at S scale. Head and tail rational integer bounds combine. Exact outcomes:

- P={2,3}: ≤0.975569973445242351. All ≤2 prime supports dominated, no examples.

- P={2,5,7}: ≤0.905684326908273066. Three prime supports missing2 or3 dominated (also implied by wider results).

- P={2,3,17}: ≤0.995964566162191331. All supports {2,3,q} q≥17 excluded.

- P={2,5,7,11,13,17,19}: ≤0.994335990334729073. All ≤7-prime supports missing3 dominated (choose ordered smallest seven primes excluding3, pad with exponent zero), so absence of3 forces ≥8 primes.

- P={2,5,7,11,13,17,19,23} fails this majorant test (>1); not a witness. This is a principled limit, not exclusion for ≥8 primes.

The attached exact verifier and output supply all integer checks. The exact verification uses BigInt scaled arithmetic. All integer power checks true for asserted tails. No floating-point claim.

# Exponent-block closure (optional elementary extension, not needed above)

If n=∏p_i^{a_i} is Ferris, then n'=∏p_i^{b_i} with b_i+1 divisible by a_i+1 for each original prime and any new primes of arbitrary exponents is Ferris. Every divisor of n' decomposes uniquely into product of divisor of n and a block scale by Euclidean division of exponent modulo a_i+1, plus factors of new primes. Suppose there are R blocks of size k=τ(n); fix Ferris ordering f_j, j=0,…,k−1, and scale c_h for blocks h=0,…,R−1. Place c_h f_j at index h+Rj on regular kR-gon. Sum for block h is c_h ζ_{kR}^h∑ f_j ζ_k^j=0. Summing blocks zero. Includes prior coprime multiplication law and preserves same prime support, hence existing {2,3,5} examples yield infinite families with exactly three primes and arbitrarily large exponents. Prior independent variants not fully searched; not a significant novelty claim by itself.


# Verification and limits

Two independent referees reconstructed the normalized trace and reordered universal multiset, verified the exact integer tail inequalities, and independently reproduced the fixed-support and arbitrary-prime certificates. One used a distinct φ^(3/4) bound and a larger independent universal truncation to prove the prime support restrictions, and supplied a short analytic two-prime bound 851/864<1 using the seven largest trace weights. Both prior 210-divisor orderings for support {2,3,5} were checked by exact polynomial division by Φ_210 with zero remainder. The provided checker reproduces the full scaled rational values. A failed majorant for eight primes is deliberately preserved; a bound above one is not evidence for existence. No formal theorem-prover result or external referee acceptance.

# References

[1] Philip Weiss, Do Ferris wheel numbers exist?, MathOverflow 515611 (29 September 2026); answers by Will Sawin and Vepir. https://mathoverflow.net/questions/515611.

[2] Philip Weiss, Can a Ferris wheel number have exactly three distinct prime factors?, MathOverflow 516640 (3 November 2026); answers/comments by Sharky Kesa and Vepir. https://mathoverflow.net/questions/516640.

