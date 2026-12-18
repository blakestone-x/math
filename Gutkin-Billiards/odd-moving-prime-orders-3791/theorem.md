# Odd Gutkin irreducibility at quadratic local orders and moving prime powers

## Statements

Let odd n≥5, m=(n+1)/2, and Q be the primitive reduced Gutkin polynomial in [3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md). Then:

1. If gcd(2(m−1),p−1)=2 for every odd p|m, Q is irreducible, with arbitrary factorization of m and 2-part. For example this covers every n=4p^a−1 for prime p and a≥1.
2. Let m=cp^a, c≥2, p odd prime, a≥1. If gcd(2(c−1),p−1) is 2, 4, or 6 and p^a>c²−c+1, Q is irreducible provided c is even or the gcd is 2 or 4. There is no assumption p∤c. The same conclusion holds without that last restriction if a=1 and cp≥10000.
3. In particular all n=6p^a−1 and n=8p^a−1 are irreducible for prime p and a≥1. Also all n=10p^a−1 with p≢1 (mod 8) are irreducible.

The odd fixed-prime-support argument in [3770](https://github.com/blakestone-x/math/blob/d578481f5436e4a05beb04389289c64c348765a5/Gutkin-Billiards/fixed-prime-support-subspace-3770/theorem.md) does not give these effective results with moving p and explicit exceptions. [3764](https://github.com/blakestone-x/math/blob/aa32071d72cf7cd407d66034498c7d76c7c894b9/Gutkin-Billiards/even-small-order-and-dominant-two-power-3764/theorem.md) is the analogous even low-order argument, adapted below; 3759 is the analogous even full-order result. The primary [Borisov–Filaseta–Lam–Trifonov article](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf) gives Conjecture 3, Theorem 4 (density-one result), Lemmas 20–21 (unit circle), and Proposition 2 (p|n+1 cluster setup in its trace argument). Its introduction’s n=2p−1 and squarefree n+1 results concern the separate original polynomial f, not Conjecture 3. Targeted prior-art check Dec 18 did not identify these precise families; no priority claim.

## Congruence and cyclotomic proof

By 3626 any proper factorization can be written Q=FG with positive integer leads 1<L≤M, LM=m−1 and gcd(L,M)=1. The proper groups satisfy L^{2(m−1)}≡1 mod m and L^{2(m−1)}≡1 mod M, also symmetrically. For 1, at each odd p|m the first congruence and the order condition give L²≡1 (mod p), and because p∤m−1, LTE gives p^{v_p(m)}|L²−1. At 2 with 2|m, m−1 is odd, so v_2((L²)^{m−1}−1)=v_2(L²−1), directly. Hence m|L²−1, impossible as 1<L≤sqrt(m−1). For m=2p^a and p odd, m−1≡1 mod p−1, so this covers n=4p^a−1; p=2 is immediate.

For 2 put q=p^a and denote by r the order of L modulo p. Then r|gcd(2(c−1),p−1), since p^a≡1 mod p−1. In the factorization of L^{2(m−1)}−1 all cyclotomic factors except Phi_r(L) are p-units: p∤2(m−1) and the roots of the polynomial X^{2(m−1)}−1 mod p are simple. Thus q|Phi_r(L). If r=1 or 2 then L≥q−1 (except L=1, already excluded), impossible since q>c²−c+1 implies q≥c+2, and (q−1)²−cq=q(q−c−2)+1>0.

Otherwise Phi_r(L)=L²+bL+1 for b∈{1,0,−1}, corresponding to r=3,4,6. Put u=Phi_r(L)/q. Positivity and L²≤m−1 give Phi_r(L)≤m+L<m+q, since q>c. Hence 1≤u≤c. The identity u(m−1)=cL(L+b)+c−u gives L|c−u. If u<c then L≤c−1, so q≤Phi_r(L)≤c²−c+1, contradiction. The remaining u=c requires m=L²+bL+1, M=L+b. If b=0 this contradicts coprime leads, if b=−1 this contradicts the smaller side choice, and if b=1 then m is odd, so c must be odd. Thus the only possible omitted shape is m=L²+L+1 with b=1; it is unavailable whenever the gcd divides 4.

## Eliminate the remaining odd cofactor shape at exponent one

Assume a=1 and the standing bounds. The only unclosed case has odd c≥3, p>c²−c+1≥2c, m=cp≥10000, and m=L²+L+1. At p, v_p(m)=1, p≥5. Modulo p, the defining numerator reduces to −(X^{2c}−1)^p. Over the unramified extension containing the 2c-th roots of unity, monic Hensel splitting gives separate centered factors with nonzero degrees p−3 at 1, p−1 at −1, and p elsewhere. Each centered factor is Eisenstein: Q(1)=n(n²−1)/24 has p-adic valuation 1; Q(−1)=m(m−1)/2 has valuation 1 (differentiate numerator and denominator at −1); at other roots ζ of order dividing 2c, Q(ζ)=m(ζ−ζ^{-1})/[(ζ−1)^3(ζ+1)] has valuation 1. Each other Hensel factor evaluates to a unit at the center. As p is odd and p∤2c, the non±1 roots have reductions distinct from ±1 and their own inverses. Therefore every rational factor degree is congruent to 0, −1, −3, or −4 modulo p, since the factor over the unramified extension is a union of these irreducible factors.

Let d=deg F and H=n log L/log(n/2). The [odd height window](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md), also written explicitly in 3651, gives (1/3)<F(1)(n/2)^d/L^n≤1. Since 1≤F(1)≤Q(1)<n³ and n≥19999, this gives H−5<d≤H. In the remaining shape,
m−H=1/2 + ((n/2)/log(n/2)) log(1+1/L+1/(2L²)).
Here L≥99. Using x/2≤log(1+x)≤x for 0≤x≤1, the lower bound is >L/(4 log(L+1))>5 (function increasing, and log100<4.95). For the upper bound, (n/2)=(L²+L+1/2)<(L+1)² and x≤(1.01)/L, so the second term is at most 1.04 L/log(n/2), implying m−H<L. Finally L<sqrt(cp)≤p/sqrt2 and p≥sqrt(2m)>140 give L+5<p. It follows that m−p<d<m−4, impossible for any permitted residue. This eliminates the final case for a=1. For arbitrary a, the precise unresolved remaining shape when c odd and the gcd is 6 is m=L²+L+1; no claim made there.

## Exact small exceptions for the listed examples

For c=3 and p=2 or 3 use assertion 1; all larger odd q≤7 are 5 and 7. For c=4 and p=2 use assertion 1; odd q≤13 are 3,5,7,9,11,13. For c=5 and p=2 use 1 (the only odd prime divisor of m is 5 and m is even); the remaining odd q≤21 with p≢1 mod8 are 3,5,7,9,11,13,19. For the resulting m, the complete list of coprime candidate splits L,M>1 is in this table, with a residue not equal to 1 stated for each; missing m have no coprime split (m=12,20,28,44,65).

| m | (L,M) | excluded by |
|---|---|---|
|15|(2,7)|L^{2(m−1)}=2 mod M|
|21|(4,5)|L^{2(m−1)}=4 mod m|
|25|(3,8)|L^{2(m−1)}=11 mod m|
|35|(2,17)|L^{2(m−1)}=11 mod m|
|36|(5,7)|L^{2(m−1)}=13 mod m|
|45|(4,11)|L^{2(m−1)}=31 mod m|
|52|(3,17)|L^{2(m−1)}=15 mod M|
|55|(2,27)|L^{2(m−1)}=36 mod m|
|95|(2,47)|L^{2(m−1)}=66 mod m|

The exponents and residues are verified by repeated squaring with integer arithmetic. Lead allocation, not numerical polynomial factorization, excludes the finite exceptions. This is not the unrestricted Gutkin irreducibility conjecture or a new billiard-angle disjointness claim. The main argument and every listed finite split passed independent cold audit. Run `node check.cjs` to reproduce the exact small checks.
