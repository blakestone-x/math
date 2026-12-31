# Complete nonresidue classification for p^x+(2q)^y=z^(2n), and three-quarters-prime classification for q=3

## Source and exact scope

Pagdame Tiebekabe, *The Diophantine equation p^x+6^y=z^(2n): a complete solution for half of the primes*, arXiv:2609.09214v1 (6 September 2026), https://arxiv.org/pdf/2609.09214. Section 8, Problems 8.2 and 8.5, printed p.12. Problem 8.5 asks to extend the method to p^x+(2q)^y=z^(2n) for odd prime q under the quadratic-nonresidue hypothesis (2q/p)=−1. Problem 8.2 asks if 5^a=3^y−2^(y−2), y odd, has only (a,y)=(2,3), with the proposed unique solution of 5^x+6^y=z² as a consequence. We answer both completely, plus classify the original q=3 equation for (6/p)=+1 in residue classes p≡5 and p≡23 mod24, uniformly over all n, which together with the author's four classes covers six of eight reduced prime residue classes. Problem 8.1 for all positive-Legendre primes is not solved; classes 1 and19 remain. No claims about density of primes represented by exponential prime sequences or odd final powers (Problems8.3/8.4). Classical elementary factorization, quadratic reciprocity, and odd-exponent lifting the exponent (LTE) are explicit antecedents. The original q=3 nonresidue theorem is source Theorem1.1; the source factorization for even y is §4.2.

## 1. Full answer to Problem 8.5 for arbitrary odd prime q

Theorem. Let p,q be odd distinct primes, x,y,z,n positive integers, and suppose (2q/p)=−1. Every solution of

  p^x+(2q)^y=z^(2n)

has y=2 and belongs to precisely one of the following three families (subject to the displayed primality requirements).

(i) x=n=1, p=4q+1 prime, z=2q+1.
(ii) x is an odd prime ≥3, p=5, q=(5^x−1)/4 prime, n=1, z=2q+1.
(iii) n is an odd prime ≥3, z=3, q=(3^n−1)/2 prime, p=2·3^n−1 prime, x=1.

These conditions are both necessary and sufficient. In particular fixed q admits a finite effective test, no Diophantine search over unbounded x,y,n. The last two families genuinely occur: (q,p,x,n,z)=(31,5,3,1,63) and (13,53,1,3,3), respectively. Family (i) includes q3,p13,z7. The theorem is a parametric primality classification, not a claim of infinitude of any family.

Proof. Put W=z^n, an odd integer because p is odd and 2q is even. Reducing the equation mod p gives W²≡(2q)^y mod p, which immediately excludes odd y; write y=2m, m≥1. Factor

  p^x=(W−(2q)^m)(W+(2q)^m).

Both factors are positive odd integers and their gcd divides their difference 2(2q)^m, which is coprime to p. Since their product is a prime power, the smaller one equals 1. Therefore

  W=(2q)^m+1,   p^x=2(2q)^m+1.                  (1)

We first prove x is odd. If x=2a, the factors p^a−1 and p^a+1 are even, and the integers U=(p^a−1)/2 and V=(p^a+1)/2 are positive coprime consecutive integers. Their product is 2^(m−1)q^m by (1). Coprimality and prime factorization force either {U,V}={1,2^(m−1)q^m}, or {U,V}={2^(m−1),q^m}. The first difference is ≥2 (since q≥3), the second difference q^m−2^(m−1)≥2 for every m≥1. Thus neither pair is consecutive.

If m≥2, (1) gives p^x≡1 mod8. As x is odd, p≡1 mod8. Also p^x≡1 modq, so the order of p modq divides odd x. Every odd-order element in the cyclic group F_q^* is a square, hence (p/q)=1. Quadratic reciprocity (p≡1 mod4) gives (q/p)=1, while the supplementary law (2/p)=1. This contradicts (2q/p)=−1. Thus m=1, and (1) reduces to

  p^x=4q+1,    z^n=2q+1.                       (2)

These identities alone force the Legendre condition for odd x: p≡5 mod8 since q odd and x odd; q≡−1/4 modp, so (2q/p)=(−2/p)=−1. Hence any such power representations automatically meet the original hypothesis and y=2.

Classify the two powers in (2). If x>1, odd x gives v2(p^x−1)=v2(p−1)=2. The quotient 1+p+…+p^(x−1)>1 is odd and divides q; it must equal q, leaving p−1=4 and p=5. Then q=(5^x−1)/4. Since this full geometric sum proper-factorizes when x is composite, x must itself be an odd prime. If n is even then z odd gives z^n−1 divisible by 8, impossible since 2q has v2=1. If n>1, odd n gives odd quotient (z^n−1)/(z−1)>1 dividing q; it equals q so z−1=2 and z=3. Thus q=(3^n−1)/2 and the same geometric factorization forces n itself an odd prime.

It remains to exclude both x>1 and n>1. These would force p=5,z=3 and

  5^x+1=2·3^n.

By LTE, for odd x, v3(5^x+1)=v3(5+1)+v3(x)=1+v3(x), hence n=1+v3(x), and 5^x+1=6·3^v3(x)≤6x. This is false for x≥3 (already 5³>18 and increases faster). Thus only one of the two exponents may exceed one. The three families follow. Conversely each family satisfies (2), and then y=2 solves the original equation, with the automatic Legendre check already proved. QED.

Note: for q=3 the two high-exponent families cannot occur, recovering p13,x1,z7,n1,y2 under the source condition, without the source's extra Zsigmondy or Catalan arguments. This recovery is not a new original-q theorem.

## 2. Problem 8.2 and the original equation for p≡5 and p≡23 modulo24

For odd y=1, the expression 3^y−2^(y−2) is nonintegral. For y≥5 odd, 3^y−2^(y−2)≡3 mod8, but 5^a≡1 or5 mod8, contradiction. At y=3 the expression equals 25=5². This proves the exact proposed unique (a,y)=(2,3), Problem 8.2. We now give a broader class theorem that verifies its intended p5 consequence and classifies another full prime class.

Theorem. Let p≥5 prime, p≡5 or23 mod24, and x,y,z,n positive integers with p^x+6^y=z^(2n).

- If p≡5 mod24 the only solutions are (p,x,y,z,n)=(5,4,3,29,1), (53,2,3,55,1).
- If p≡23 mod24 all solutions have the form
  y≥5 odd, M=2^(y−2)3^y, p=M−1 prime, x=2, z=M+1, n=1.
  Conversely every odd y≥5 with M−1 prime yields such a solution.

Proof. W=z^n is odd and not divisible by 3 (since p≠3). At y=1, W²≡1 mod8 gives p^x≡3 mod8, forcing x odd and p≡3 mod8; mod3 gives p≡1 mod3. Hence p≡19 mod24, outside the claimed classes. At even y=2m the same factorization as (1) gives p^x=2·6^m+1 and W=6^m+1. The consecutive-half-factor proof above shows x odd. Then if m=1, p^x=13 gives p13, and if m≥2, p^x≡1 mod24, hence p≡1 mod24 (each unit mod24 has order ≤2 and x odd). Again neither case lies in the claimed classes. This even-y exclusion does not require the source's stronger Theorem1.3.

Thus y≥3 odd. For p≡5 or23, both classes satisfy p≡−1 mod3, and reducing p^x≡1 mod3 forces x even; write x=2a. Then

  (W−p^a)(W+p^a)=6^y.

Both factors positive even, and their gcd divides 2p^a and 6^y, hence is exactly 2 (both even and p≥5); writing them as 2U,2V, we get coprime positive U<V, UV=M=2^(y−2)3^y, V−U=p^a, W=U+V. The two possible allocations of prime powers are (U,V)=(2^(y−2),3^y) and (1,M), as in source §4.4.

In the first case, p^a=3^y−2^(y−2) is divisible by5 for every odd y≥3 (source Lemma2.4, or 3^y≡3(−1)^((y−1)/2), 2^(y−2)≡−2(−1)^((y−1)/2) mod5). Therefore p5, and Problem8.2 as just proved forces y3,a2. Here W=2+27=29 prime, so z29,n1,x4.

In the second case p^a=M−1 and W=M+1. For y3, M54, p^a53 so p53,a1, W55 is not a higher perfect power (5·11), and z55,n1,x2. For y≥5, M divisible by24, so p^a≡−1 mod3 and −1 mod8. Thus a odd, p≡2 mod3, p≡7 mod8, equivalently p≡23 mod24. We show a=1. Because a odd, v2(p^a+1)=v2(p+1), and since p≡−1 mod3, LTE gives v3(p^a+1)=v3(p+1)+v3(a). The quotient (p^a+1)/(p+1) is an integer whose prime factors, as divisor of M, are only 2,3. Its 2-adic valuation is zero and its 3-adic valuation equals v3(a). Hence it equals 3^v3(a)≤a. If a>1 then a≥3, and (p^a+1)/(p+1)>p^(a−1)/2≥5^(a−1)/2>a, contradiction. Therefore p=M−1 itself.

Also n=1. If n is even, write V'=z^(n/2) (odd). Then (V'−1)(V'+1)=M, and the consecutive coprime positive halves have product M/4=2^(y−4)3^y. The only allocations are {1,M/4} or {2^(y−4),3^y}, neither with difference one, since y≥5 and 3^y>2^(y−4)+1. If n>1 is odd, z^n−1=M; mod3 implies z≡1 mod3. The quotient (z^n−1)/(z−1) is odd, and by LTE at 3 its valuation is v3(n), so as a divisor of M it equals 3^v3(n)≤n. Yet it is 1+z+…+z^(n−1)>n since z>1. Contradiction. Thus n1, as asserted. Conversely (M−1)²+6^y=(M−1)²+4M=(M+1)², so the parametrization is sufficient. QED.

Combining with source Theorem1.1 (nonresidue reduced classes 7,11,13,17 mod24), this gives an exact classification for p in six reduced residue classes 5,7,11,13,17,23, comprising three quarters of primes by the classical prime number theorem in arithmetic progressions. This means classification over those classes, NOT that three quarters of primes have no solutions; a subset of p≡23 can have solutions. The excluded classes are p≡1 or19. In p≡19, only y=1 can remain (the odd-y≥3, x-even branch reduces to p5 or23 or53; x-odd would require p≡1 mod8 since y≥3 and z odd, impossible for19). The residual equation is z^(2n)−6=p^x, x odd. In p≡1, the even y family is source Theorem1.3 and §4.2 (x=n=1 and p=2·6^m+1 prime, z=6^m+1 for m≥2); y1 impossible; odd y≥3 would force x odd (x-even branches already covered by p5,53 and23). We do not solve that residual odd-odd branch. In particular do not assert a reduction of positive-Legendre Problem8.1 to three equations that overlooks odd-odd exponents in class1; source's §4.3 excluded them only using its nonresidue hypothesis.

## 3. Priority and checks

Source arXiv2609.09214v1 literal Problems8.1/8.2/8.5, Lemma2.4, §4.2–4.4 and Thm1.1 directly checked. Author's q3 half-prime theorem and even-y factorization are fully credited. Own exact source ID2609.09214 zero, raw WRS 14,045 and AIRR 5,021 source ID/author Tiebekabe/Diophantine title phrases zero. Directed recent/90-day and historical searches for the exact 8.2/8.5, arbitrary odd prime q Legendre nonresidue, p^x+(2q)^y=z^(2n), found only the original open problems and adjacent work on p^x+q^(2y)=z^(2n) for prime q where the composite base 2q does not appear. The known 5^x+6^y and source earlier predecessor are specifically credited when appropriate; the direct elementary mod8 argument is part of the broader theorem, not a flagship novelty by itself. No novelty claim for the factorization, reciprocity laws, or LTE. Priority is scoped, not exhaustive. The named full answer to 8.5 and 8.2 and the two additional complete residue-class descriptions are the claims.