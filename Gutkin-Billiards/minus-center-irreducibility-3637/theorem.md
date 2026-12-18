# Minus-center congruence for Gutkin irreducibility: twice-prime-power and many-prime cases

December 18, 2026. This proves two complete families, not the full conjecture, and makes no claim of historical priority.

Let n≥4. For odd n let A=(n−1)/2, B=(n+1)/2 and Q=[A(X^(n+1)−1)−B(X^n−X)]/[(X−1)^3(X+1)]. For even n let A=n−1, B=n+1 and Q=[A(X^(n+1)−1)−B(X^n−X)]/(X−1)^3. In both cases the positive leading coefficient of Q is A. The published odd evaluator (batch 3626) and even evaluator (3628) imply that every nonconstant proper primitive positive-leading factor F of Q is reciprocal of degree d=2h and has leading coefficient L>1. It satisfies B^d F(A/B)=L^n in odd case and B^d F(A/B)=L^n F(−1) in even case. Each irreducible has these properties by the published results, and they extend to any grouping by multiplication. In particular, writing C=F(−1)>0, C divides (n²−1)/8 for odd n, and divides n/2 for even n: the corresponding literal values are Q(−1)=(n²−1)/8 and n/2. For odd n this follows from the derivative P'(−1)=−(n²−1) divided by (−2)^3; for even n, P(−1)=−4n.

## Uniform missing-center congruence

For odd n, 2^d L^n ≡ C (mod n²), and more precisely
    2^d L^n ≡ (1−n²)^h C (mod 4n²).
For even n,
    C[L^n−(1−n²)^h] ≡ 0 (mod 4n²).
In particular n²/C divides L^n−1 for even n, so 2n divides L^n−1.

Proof: a reciprocal integral F of degree 2h has a representation F(X)=X^h H((X+1)^2/X) with H∈Z[T] of degree h. Indeed symmetric Laurent polynomials are generated over Z by X+X^(−1): X^k+X^(−k) has the recurrence S_(k+1)= (X+X^(−1))S_k−S_(k−1), S_0=2, S_1=X+X^(−1). Translate the variable by 2. Consequently H(0)=(−1)^h C and
    B^{2h}F(A/B)=(AB)^h H((A+B)^2/(AB)).
For odd n, multiply this by 4^h: the resulting terms with positive powers of H's variable are multiples of 4n² by A+B=n and 4AB=n²−1. The constant term is (1−n²)^h C. For even n, AB=n²−1 and A+B=2n, so the same conclusion without multiplication follows. Substituting the evaluations gives the asserted congruences. In the even case, (1−n²)^h≡1 mod n² and C divides n/2, so integer division by C is exact and n²/C is a multiple of 2n. In the odd case, the least nonnegative residue of 2^d L^n mod n² is the only possible positive candidate C, and must divide (n²−1)/8. All statements are necessary, not converse factorization tests.

## Complete irreducibility at even indices twice a prime power

Theorem: For every prime p and integer a≥1, Q at n=2 p^a is irreducible over Q.

Suppose, for contradiction, Q=FG with proper nonconstant primitive positive-leading factors, possible by Gauss's lemma if reducible. Let their leads be L,M>1, both odd since LM=n−1. 

If p is odd, let F(−1)=p^b and G(−1)=p^(a−b), 0≤b≤a, as their product is n/2=p^a. The congruence forces v_p(L^n−1)≥2a−b and v_p(M^n−1)≥a+b. First p∤LM because LM=2p^a−1. The order of L mod p divides gcd(2p^a,p−1)=2, and similarly for M. Standard lifting the exponent, applied to (L²)^(p^a)−1, now gives v_p(L^n−1)=a+v_p(L²−1), and likewise for M. Therefore L≡±1 modulo x=p^(a−b) when x>1, since p is odd and cannot divide both neighbors L−1,L+1. Likewise M≡±1 modulo y=p^b when y>1. Since a proper odd lead >1 congruent to ±1 modulo an odd integer x>1 must be ≥2x−1, b=0 or b=a makes one lead ≥2p^a−1=n−1, impossible. Otherwise x,y≥3, and LM≥(2x−1)(2y−1)>2xy−1=n−1, since the difference is 2(x−1)(y−1)>0.

It remains to treat n=2^s, s=a+1≥2. Then F(−1)=2^b, G(−1)=2^(s−1−b), 0≤b≤s−1. The necessary powers divide L^n−1 and M^n−1 to orders at least 2s−b and s+1+b. For an odd u>1, the elementary factorization of u^(2^s)−1 gives v_2(u^(2^s)−1)=s−1+v_2(u−1)+v_2(u+1)=s+max(v_2(u−1),v_2(u+1)); indeed exactly one of its adjacent even integers has valuation one, and u^(2^j)+1 has valuation one for j≥1. Thus L≡±1 modulo x=2^(s−b) and M≡±1 modulo y=2^(b+1). If b=0 or b=s−1, one lead ≥2^s−1=n−1 again, impossible. Otherwise x,y≥4, so LM≥(x−1)(y−1)≥9xy/16=9·2^s/8>n−1. This proves the theorem including n=4.

## Many-prime irreducibility theorem

Let n=2^s m≥4, where s≥1, m is an odd squarefree positive integer and gcd(n,p−1)=2 for each prime p dividing m. Then Q is irreducible. In particular, for s=1 this includes m formed from any subset of the odd primes in (T,2T) for any real T≥2: for p,q in that interval, q cannot divide p−1. In fact an odd prime q dividing the even positive integer p−1 would give p≥2q+1>2T. This gives families with arbitrarily many distinct odd prime divisors of the index (by the prime number theorem).

Suppose again that Q=FG, with leads L,M>1, product n−1 and L≤M. For each odd p|m, the two positive values C=F(−1) and K=G(−1) multiply to 2^(s−1)m, so at least one is a p-unit. The even congruence applied to that factor makes its lead a solution of u^n≡1 mod p, hence of u²≡1 mod p by gcd(n,p−1)=2 and Fermat. Since LM≡−1 mod p, both leads have squares congruent to one. Thus L²≡1 mod m.

Write b=v_2(C), so v_2(K)=s−1−b. The same elementary 2-adic calculation as in the twice-prime-power proof applies because n has odd cofactor m: for any odd u, the valuation of u^n−1 is that of u^(2^s)−1 (factor the difference with odd exponent). Consequently L≡±1 mod 2^(s−b), M≡±1 mod 2^(b+1). Since LM≡−1 mod 2^s, both leads are congruent to ±1 modulo 2^j for j=max(s−b,b+1)≤s, not necessarily with the same sign. One of L−1,L+1 is therefore divisible by 2^j and the other by 2, so v_2(L²−1)≥j+1. If j+1≥s, n divides L²−1, contradicting 0<L²−1<L²≤LM=n−1. If j+1<s, put q=2^(s−j−1), so n/q=2^(j+1)m divides L²−1. Write L²−1=k(n/q); the same size bound gives 1≤k<q. From k(n−1)=q(L²−1)−k and L|n−1 we get L|q+k. But L≡±1 mod 2^j and L>1 imply L≥2^j−1. Since j≥ceil((s+1)/2), we have s≤2j−1 and q≤2^(j−2); hence 0<q+k≤2q−1<2^j−1≤L, impossible. For m=1 the hypotheses are vacuous and the claim agrees with the prime-power case. No assumption on the prime factors of the leading coefficient n−1 is needed.

## Two-sided factor-height window (both parities)

For any rational factor above, define ρ(F)= C_1(n/2)^d/L^n for odd n and C_1 n^d/(L^n C) for even n, with C_1=F(1)>0. Then 
    R_n ≤ ρ(F) ≤ 1,  R_n=(1−1/n²)(1−1/n)^(−n)/3.
The expression R_n approaches e/3, and is fully rational for each n. Proof: for each unit-circle root ζ, U=(ζ−1)/(Bζ−A) solves (A+B)|U|²=2 Re U from |AU−1|=|BU−1|, so |(A+B)U/2|≤1. The product of these absolute values over roots of F is ρ(F) by the exact evaluator and the root-product expression for F(1). The product similarly over all roots of Q is R_n: use Q(1)=n(n²−1)/24 for odd n and n(n²−1)/6 for even n by P'''(1) and stripping. Thus ρ(F)≥R_n since the complementary product is ≤1. For example the necessary tests can be combined by enumerating even d, unitary leading blocks L, and positive divisors C and C_1 of the full values, enforcing congruences and the window for F and its complement as well as the local degree-packet constraints. At odd primes an identity-cluster Newton packet with slope −1/w contributes valuation one to F(1) when selected, while any root with distance valuation zero from 1 contributes zero. Any prime dividing a factor's leading coefficient has the reciprocal exterior root, whose negative valuation cancels that of the lead. Existing ramified degree data can therefore refine the C_1 filter; no exact 2-adic packet classification is asserted here.

## Earlier work and attribution

[BFLT 1999](https://doi.org/10.4064/aa-90-2-121-153), [primary author PDF](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf), provide the original conjecture, unit-circle input (Lemmas 20–21), local residue clusters (Propositions 2–4) and density-one irreducibility bound (Theorem 4). BFLT's bound does not imply all n=2p^a, since a density-one theorem is not an all-index guarantee, and the higher-exponent sequences are smaller than its possible exceptional set. Do not claim originality without further screening. [Odd evaluator](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md), [even evaluator](https://github.com/blakestone-x/math/blob/08ac11f7747ec6a854b95b01e73e3281e2138106/Gutkin-Billiards/even-factor-evaluation-3628/theorem.md), and [ramified local degrees](https://github.com/blakestone-x/math/blob/a74ae57ea80a16fad47cba1f8215044d64e0a1ab/Gutkin-Billiards/ramified-factor-degrees-3620/theorem.md) are dependencies or direct comparisons. The even local sieve treats all even indices as a necessary filter and proves the twice-prime-power and stated many-prime families, not the full conjecture.
