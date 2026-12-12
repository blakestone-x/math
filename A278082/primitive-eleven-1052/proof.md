# A278082 via the primitive three-square theorem

## Scope and source
For positive n let Q(n) count ordered integer quadruples q=(a,b,c,d) with gcd1, sum n and sum of squares3n². Signs and zero coordinates are allowed. The canonical definition is A278082(n)=Q(n)/12. Source https://oeis.org/A278082/internal, retrieved by the parent researcher and supplied as a literal source transcript for this packet. The source conjectures multiplicativity, a(2)=1, a(2^k)=0 for k>=2, and a(p^k)=p^(k-1)a(p) at odd primes, with a(p)=p+1 at residues2,6,7,8,10 modulo11 and p-1 at residues1,3,4,5,9. It prints p(11)=11, an apparent letter typo; the theorem proves a(11)=11. All100 printed terms are checked.

**Theorem.** If4|n, a(n)=0. Otherwise write n=m or2m with m odd. Then

    a(n)=m product_(p|m)(1-(-11/p)/p).

This proves the stated arithmetic conjecture with the letter typo interpreted as a(11). Targeted entry searches and direct main proof lookup found no prior entry-specific proof; this is not an exhaustive priority claim. The primitive representation formula itself is classical, not new.

## External dependency
Cooper and Hirschhorn, *On the number of primitive representations of integers as sums of squares*, Ramanujan Journal13(2007),7–25, DOI https://doi.org/10.1007/s11139-006-0240-6 ; primary https://web.maths.unsw.edu.au/~mikeh/webpapers/paper139.pdf . Theorem2, equation(1.19) and factor(1.22), gives for odd m

    r_3^primitive(11m²)=24m product_(p|m)(1-(-11/p)/p).

The base24 consists of the signed permutations of (3,1,1). The 2-adic factor is1. We use this established theorem explicitly.

## Hadamard map and odd n
Let H have rows (1,1,1,1),(1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1). It is symmetric and H²=4I. For n odd, Hq=(n,x,y,z), with x²+y²+z²=11n². This norm is3 modulo8, so x,y,z are all odd (a sum of three square residues0,1,4 is3 only as1+1+1).

Conversely q=H(n,x,y,z)/4. All four numerators are even and are congruent modulo4: their pairwise differences are twice sums of two odd numbers. Flipping the sign of x changes each numerator by2 modulo4. It is a fixed-point-free involution on primitive triples, because x is odd and nonzero. Hence exactly half the primitive triples give integral q.

For any integral q so obtained, primitivity is preserved. Its gcd g divides the sum n, hence is odd and divides x,y,z. Conversely if h=gcd(x,y,z), h²|11n² implies h|n by squarefreeness of11. Thus h is odd and divides the inverse numerators; division by4 preserves divisibility by h. Therefore the two gcds agree. We obtain Q(n)=r_3^primitive(11n²)/2 for odd n.

## n=2m with m odd
Since sum q is even, all coordinates of Hq are even. Set Hq/2=(m,x,y,z). The triple norm is11m², so its entries are all odd. Conversely q=H(m,x,y,z)/2 is always integral. All four coordinates have the same parity, because the numerator differences are multiples of4. Sign reversal of x toggles that common parity, so exactly half the primitive triples give all-odd q.

Odd prime divisibility is preserved by H/2 and its inverse, and a triple gcd h satisfies h|m as above. Hence a primitive triple with all-odd inverse yields a primitive q; the all-even inverse is nonprimitive. Conversely a primitive q cannot be all-even and its associated triple is primitive: any odd common prime of the triple divides m and therefore all q, a contradiction. Thus Q(2m)=r_3^primitive(11m²)/2=Q(m).

## Multiples of4 and arithmetic conclusion
If4|n, the squared norm3n² is0 modulo8. Since the sum is even, the number of odd quadruple entries is0,2 or4. Two odd entries contribute2 modulo8, with the two even squares contributing0,4 or0 modulo8, never6; four odd entries contribute4 modulo8. Neither can sum to0 modulo8. All coordinates must be even, so no primitive quadruple exists.

The preceding counts and the classical theorem prove the product. Odd multiplicativity follows from its prime factors, and the two-adic rule gives full multiplicativity. For odd primes quadratic reciprocity gives (-11/p)=(p/11), yielding exactly the listed residue classes and value0 at p=11. Empty products give a(1)=a(2)=1.

The source's alternative sum3n, squared norm5n² is equivalent by replacing each coordinate q_i by n-q_i. The sum and norm transform as stated; gcd is preserved because it divides n on either side.

## Replay
Run `python3 check.py` with Python3.10+ standard library only. Stdout matches replay.txt. Every primitive quadruple is independently enumerated through n=80, the exact triple maps and half-parity counts are compared, and all100 canonical values are checked. Finite tests support the bijection and conventions; the all-index proof relies on the cited classical theorem. No Lean formalization or external submission is claimed.
