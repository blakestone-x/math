# A327978: a certified counterexample to the remaining 3-divisibility conjecture

This is an independent verification and explicit implication of a previously tabulated value, not a claim of discovering a new number.

Let D be the arithmetic derivative (D(p)=1 for primes, with the product rule). The number

    N = 922334641167462111 = 3^2 * 43054087 * 2380299617

is divisible by 3, is larger than 9, and has D(N)=614889782588491410=47#. Hence A327978 Conjecture 2, as displayed by the OEIS canonical entry on December 11, 2026, is false.

## Exact proof

The two large factors are primes: exhaustive division by every integer through their square roots 6561 and 48788 respectively establishes this without probabilistic primality assumptions. The product rule then gives

    D(N) = 6pq + 9p + 9q = 614889782588491410.

The checker generates every prime through47 by trial division and verifies their product equals this integer.

## General structural reduction

For any primorial P=p_k# with k>=2, D(n)=P implies n is odd and cubefree. If a prime r divides n to exponent1, then D(n) is nonzero modulo r, so r>p_k. If it divides n to exponent2, then r divides D(n), so r<=p_k. Thus n=s^2 t where s and t are squarefree, all primes of s are at most p_k, all primes of t exceed p_k. As n is odd, D(n) modulo2 equals Omega(n) modulo2, so t has an even number of prime factors. If 3 divides n, then3 divides s.

For cubefreeness: if exponent e>=3, D(n)=r^(e-1)*(e*m+r*D(m)) is divisible by r^2. For oddness: if n=2^e*m with m odd, e=1 makes D(n) odd; e>=2 makes D(n) divisible by4, both impossible for a primorial with v2(P)=1.

In the particular class n=9pq with distinct primes p,q>p_k, the product rule is equivalent to

    (2p+3)(2q+3) = 2P/3+9.

The accompanying exact factorization certificate checks every divisor of the right side for k=2,...,15. The first solution within this class is k=15 and the unique solution there, up to exchange, is the pair above. This is NOT a claim that no more complicated multiple of3 has derivative a smaller primorial, nor that N is the smallest counterexample globally.

More generally, for fixed squarefree s, write B=s^2 and A=D(B). Solutions with n=Bpq and distinct primes p,q outside s are exactly the divisor pairs

    (A*p+B)(A*q+B) = A*P+B^2,

subject to the displayed primality and size conditions. This gives a finite exact reconstruction rather than a search through n.

## Provenance and limitations

- A327978 canonical entry: https://oeis.org/A327978. It explicitly marks Conjecture1 (no multiples of5) refuted by Ricardo Pinho, while retaining Conjecture2 (no multiples of3 beyond9).
- Pinho's published finite counterexample is 32442711864461575=5^2*307*4227063435109, with derivative43#. This differs from the present 3-divisibility claim: https://lefttosolve.com/p/oeis-a327978.
- N is already term56 of the A366890 data mirrored at https://sequencedb.net/s/A366890. The primary A366890 entry https://oeis.org/A366890 credits Max Alekseyev for the table of122 terms (first15 primorial rows, first13 rows from Antti Karttunen). The primary b-file itself returned HTTP403 during this check. Credit that existing table; do not claim a newly discovered counterexample or exhaustive priority.
- No global minimality or infinite family is asserted; no OEIS submission was made.

## A sharp restricted minimality theorem

**Theorem.** N=922334641167462111 is the least multiple of3 beyond9 in A327978 having at most three distinct prime factors.

Indeed all such n have the structural form above. With one distinct prime, n=9. With two distinct primes, even Omega forces n=9p^2, but D(n)=6p(p+3) is divisible by4, impossible. With three distinct primes, even Omega permits only n=9pq (p,q distinct and above the largest prime in P), or n=9p^2q^2 (p,q distinct primes at most the largest prime in P). The divisor-pair certificate handles the former for P through47#. The latter has derivative 6pq(pq+3p+3q), and exhaustive checking of all364 allowed triples (k,p,q) through k=15 yields none.

This covers every possible smaller n, not merely every smaller primorial in the specified class: cubefreeness and at most three odd prime factors give

    D(n)/n <= 2/3+2/5+2/7 = 142/105 < 2.

For n<=N, D(n)<2N<53#. Therefore the primorial derivative must be at most47#, already exhaustively checked. The program independently certifies53 prime and the absence of primes48 through52, as well as the displayed bound.

This does not prove unrestricted global minimality: numbers with four or more distinct prime factors are not excluded. The existing witness's prior tabulation remains explicitly credited.

## Strengthening to four distinct prime factors

In fact the same N is the least multiple of3 beyond9 in A327978 having at most **four** distinct prime factors. For exactly four distinct primes, parity of Omega forces either n=9r^2pq, with r<=p_k and p,q>p_k distinct, or n=(3rst)^2. The latter cannot occur: D(u^2)=2uD(u), and a squarefree product u of four odd primes has D(u) even, making D(n) divisible by4.

For n=9r^2pq set U=2(r+3), V=3r and T=P/(3r). Then D(n)=P is equivalent to

    (U*p+V)(U*q+V)=U*T+V^2.

The checker enumerates all91 (k,r) profiles for k=3,...,15, certifies their full right-hand factorizations recursively, and tests every divisor pair satisfying the integrality and prime-size restrictions. All eligible pairs have a certified composite p or q. There are therefore no four-distinct-prime solutions with derivative at most47#.

For n<=N and at most four distinct odd primes, cubefreeness gives D(n)/n<=2(1/3+1/5+1/7+1/11)<2, so again D(n)<2N<53#. This proves the strengthened global minimum within the stated class. Unrestricted minimality with five or more distinct primes is NOT claimed.
