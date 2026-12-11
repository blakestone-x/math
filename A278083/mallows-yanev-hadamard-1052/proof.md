# Both explicit conjectures of A278083 via primitive three-square representations

## Statement, source and scope
For positive odd m=2n-1, let Q(m) be the number of ordered integer quadruples (a,b,c,d) of gcd 1 with a+b+c+d=2m and a²+b²+c²+d²=2m². Entries may be negative or zero; signs and order count separately. A278083(n)=Q(m)/6. Define b(m)=Q(m)/6 for odd m and b(m)=0 for even m.

Then

    b(m)=m product_(p|m)(1-chi(p)/p)   (m odd),
    chi(p)=(-1)^((p-1)/2).

Thus b is multiplicative, b(2^e)=0 for e>=1, and b(p^e)=p^(e-1)(p-chi(p)) for odd primes. Empty products give b(1)=1.

Also, with r_3(N)=A005875(N), counting all ordered signed three-square representations,

    b(m)=phi(m)/6 * lim_(k->infinity) r_3(m^(2k))/m^k.

These prove the two explicit assertions on https://oeis.org/A278083 (also https://oeis.org/A278083/internal): Mallows' multiplicativity/prime-power conjecture (entry authored November 14, 2016), and Velin Yanev's limit formula (October 14, 2025). Both were still labeled conjectures in the retrieved canonical source. Main-branch searches of blakestone-x/math and lefttosolve2/open-math-agents found no A278083 result; targeted web searches found no entry-specific proof. This is a bounded provenance check, not an exhaustive priority assertion.

The counting theorem underlying the answer is classical and is not claimed as new. We supply an explicit primitive-preserving bijection and its consequences for the two stated OEIS formulas.

## External theorem used
Shaun Cooper and Michael Hirschhorn, *On the number of primitive representations of integers as sums of squares*, Ramanujan Journal 13 (2007), 7–25, DOI https://doi.org/10.1007/s11139-006-0240-6 . Author-hosted primary paper: https://web.maths.unsw.edu.au/~mikeh/webpapers/paper139.pdf . Theorem 2, equation (1.19), with (1.22), specializes at the odd square m² (squarefree part 1) to

    r_3^primitive(m²)=6m product_(p|m)(1-(-1/p)/p).

The normalization counts all signs and permutations (paper p.7). Its base value r_3(1)=6 is explicit in Theorem 3. We use this established theorem, not a numerical conjecture. This is the only external mathematical dependency beyond elementary arithmetic.

## Primitive-preserving bijection
For a quadruple as above set

    x=a+b-m,  y=a+c-m,  z=a+d-m.

The sum and norm equations imply x²+y²+z²=m². Conversely, for any integer triple of norm m² set

    a=(m+x+y+z)/2,
    b=(m+x-y-z)/2,
    c=(m-x+y-z)/2,
    d=(m-x-y+z)/2.

Because m is odd and squares modulo4 are0 or1, exactly one of x,y,z is odd. Hence all four displayed numerators are even. Direct expansion verifies the required sum and norm and shows the two constructions are inverses.

Primitivity is preserved, in fact the positive gcd of the four entries equals gcd(x,y,z). The former gcd g is odd: if all quadruple entries were even their squares would sum to a multiple of4, whereas2m² is2 modulo4. Since g divides2m and is odd, it divides m; hence it divides x,y,z. Conversely let h=gcd(x,y,z). From h²|m² follows h|m, so h is odd. Each inverse numerator is divisible by h, and division by2 preserves divisibility by the odd h. Thus h divides all four entries. This proves the gcd equality, including zero coordinates and m=1.

Consequently Q(m)=r_3^primitive(m²). Apply the cited theorem to obtain the product formula. Multiplicativity and all prime-power clauses follow immediately, including even arguments by the stipulated zero extension.

## Exact finite-k formula and the limit
Every representation of M², M odd, has a unique common gcd d dividing M. Dividing its coordinates by d gives a primitive representation of (M/d)². Therefore

    r_3(M²)=6 sum_(d|M) b(d).

For m=product p^e, substituting M=m^k and the prime-power formula gives

    r_3(m^(2k))/m^k
      =6 product_(p^e||m) [(p-chi(p))/(p-1)
                           +(chi(p)-1)/((p-1)p^(ek))].

There are finitely many factors. Taking k to infinity yields6 product_(p|m)(p-chi(p))/(p-1). Multiplication by phi(m)/6 gives product p^(e-1)(p-chi(p))=b(m), proving Yanev's assertion. For m=1 every product is empty and r_3(1)=6, so the identity still holds.

## Reproducibility
Run `python3 check.py`; stdout must match replay.txt. Python3.10+ standard library only, no network or third-party packages. The checker verifies all62 displayed canonical values; independently enumerates triples and primitive quadruples for every odd m<=123; checks inverse maps, exact gcd preservation, and the all-representation divisor sum; and verifies multiplicativity and the finite-k product identity with exact fractions. These finite tests check conventions and algebra. The all-index proof is the bijection plus the explicitly cited classical theorem, which the checker does not purport to re-prove. No Lean formalization or external submission is claimed.
