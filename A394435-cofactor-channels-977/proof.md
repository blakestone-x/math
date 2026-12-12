# A cofactor classification for the prime-factor-sum right triangles of A394435

Write S(n) for the sum of prime factors with multiplicity (S(1)=0). [OEIS A394435](https://oeis.org/A394435) asks about primes p for which S(p−1)²+S(p+1)² is a square. The infinitude conjecture remains open here. We prove the following restrictions without presupposing distribution of primes.

1. Fix A,B≥1. In the channel p−1=A r, p+1=B s with r,s prime there are O_(A,B)(log(2X)) admissible p≤X, with one explicit possible exception: A²+B² is square and A S(A)−B S(B)=2. In that exceptional case the square test holds identically on that prime channel, not asserting that infinitely many such primes exist. With A²+B² square but no alignment the potential p form an effectively computable finite list at *all* heights.
2. No exceptional channel with odd p,r,s exists when max(A,B)≤500000. Thus the union of all bounded channels within this cutoff has O(log(2X)) terms up to X. This counts sparse cofactor channels, not the full sequence; the implied constant can be large. In particular it applies when the quotients of p±1 by their respective largest prime factors are ≤500000.
3. For max(A,B)≤1000 and square A²+B² there is **no solution at any height with p,r,s odd primes**. This exact exclusion is obtained from 180 oriented pairs and five final candidates.

**Derivation.** Define u=A S(A)−1, v=B S(B)+1, D=A²+B², F=B²u+A²v, H=AB|u−v|. The two arithmetic legs are (p+u)/A and (p+v)/B. Consequently, with U=Dp+F and V=ABh for the integer hypotenuse h,
$$
 U^2-D V^2=-H^2.
$$
This identity follows by expanding, without a coprimality assumption on r and A, or on s and B. In the prime channel U,V>0 since p+u,p+v are positive. For H=0, the leg pair is a positive rational multiple of (B,A); its Euclidean length is rational exactly when D is a square, and a rational square root of an integer is integral. Thus the exceptional case is exactly as stated.

If H>0 and D=c², factor (cV−U)(cV+U)=H². Enumerate divisors L<H of H² with R=H²/L. The only possible p and h are
$$
  p=(R-L-2F)/(2D),\qquad h=(R+L)/(2cAB).
$$
Check their integrality, p≥3, p±1 divisibilities, and primality of p,r,s. This algorithm is exhaustive; it has no p cutoff.

For H>0 and D nonsquare use U=H sinh t, √D V=H cosh t with t>0. At distinct solutions the integer determinant |U_1 V_2−U_2 V_1| is nonzero (two equal slopes on this fixed hyperbola in the first quadrant give the same point). Therefore sinh |t_2−t_1|≥√D/H². Since t=arsinh((Dp+F)/H)=O_(A,B)(log(2X)) for p≤X, positive uniform separation proves the logarithmic bound by packing the parameter interval. This uses no unproved assertions about primes in linear recurrences.

**Finite certificates.** If p,r,s are odd primes then A,B are even and gcd(A,B)=2 since gcd(p−1,p+1)=2. In a square channel, therefore, (A/2,B/2) are the legs of a primitive Pythagorean triangle. Enumerate all pairs in both orientations using the classical parametrization m²−n², 2mn (coprime m>n>0 of opposite parity). For cap C, m²≤√2 C/2<C, so it suffices to loop through m≤floor(√C)+1. The standard-library checker check.py finds 44655 unordered pairs at C=500000 and the minimum |AS(A)−BS(B)| is 18, at {6,8}; thus neither orientation is aligned. Any channels with r=2 or s=2 at this cap have p≤2C+1 and add only finitely many possibilities. The case p=2 is finite as well. No claim about arbitrary cofactor caps is made.

At C=1000 the independent factorization checker channels.py yields the following complete integer candidates (p,r,s) after the displayed p,h integrality checks and p±1 divisibilities, but before primality filtering:
    
    A   B       p       r     s
    126 32      4159    33   130
    154 72     50975   331   708
     88 234    30185   343   129
    104 330    95369   917   289
    210 416   196351   935   472

Every row has a composite residual prime candidate. The two independent programs additionally verify their enumeration with exact integer arithmetic; check.py checks the transformed equation on all 33 nondegenerate sequence terms below 500000, without deriving the semiprime-channel exclusions from a finite sweep in p.

**Source scope.** The sequence definition and the infinitude conjecture are from [A394435](https://oeis.org/A394435). The arithmetic methods here are classical (primitive Pythagorean parametrization, elementary hyperbola separation and factorization). Exact-ID global GitHub and blakestone-x/math commit searches returned no prior cofactor result; this is not a global novelty certificate. The terms of the original sequence need not admit any representation in the bounded channels discussed above.
