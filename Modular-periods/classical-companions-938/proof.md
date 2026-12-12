# Exact periods and preperiods for three classical count sequences

Let k be a positive modulus and let the preperiod be the least index from which some positive period works. Write k=2^e q with q odd. The following are exact.

| Sequence | Preperiod | Least eventual period |
|---|---:|---:|
| [Sets of lists, A000262](https://oeis.org/A000262) | 0 | k/2 if e=1, otherwise k |
| [Derangements, A000166](https://oeis.org/A000166) | 0 | 1 if k=1, otherwise lcm(2,k) |
| [Involutions, A000085](https://oeis.org/A000085) | 0 if e=0, otherwise 4e−2 | q |

In the proofs, the least period of a purely periodic one-sided sequence divides every period: extend the repetition to the integers and use the subgroup of its invariant shifts. An eventual period of an already pure sequence also holds from the start, by translating indices forward by multiples of a pure period.

## A000262

Write a_n=n![x^n] exp(x/(1−x)), the labeled set of nonempty labeled lists. For n≥1, coefficient extraction yields
`a_n=∑_{j=1}^n (n!/j!) binom(n−1,j−1)`, so a_n≡1 modulo n. Differentiating the EGF gives
`a_(n+1)=(2n+1)a_n−n(n−1)a_(n−1)` for n≥1, with a_0=a_1=1 and a_2=3. At n=k the recurrence resets modulo k: a_k≡a_(k+1)≡1. Periodicity of the coefficient polynomials proves period k by induction. This upper bound is the one already formalized in the [Left to Solve entry](https://lefttosolve.com/p/oeis-a000262).

Modulo an odd prime p, the least period is p since a_2−a_0=2. Modulo 2 it is 1 by (a_0=a_1=1) and the upper period 2; modulo 4 it is 4 because a_2−a_0=2. For any true period T modulo p^r with p|T, subtract the n=1 recurrence from the n=T+1 recurrence. Using the three known shifted values gives (T(1−T)≡0 modulo p^r), so p^r|T. Reduction to p (for odd p) or 4 (for r≥2 at p=2) supplies the hypothesis p|T. Taking the least common multiple of exact prime-power periods gives the table.

## A000166

Let d_n=n!∑_{j=0}^n(−1)^j/j!. Hence d_n≡(−1)^n modulo n and (d_n=n d_(n−1)+(−1)^n). Every even multiple T of k is a period: d_T≡d_0=1 modulo k, and the recurrence is compatible with shift T. Conversely d_0,d_1,d_2=1,0,1. If T is a period modulo k, the recurrence at T+2 gives (1≡(−1)^T), so T is even for k>2. Modulo 2 the displayed upper bound and d_0≠d_1 show that T is even as well. Applying the recurrence at T+1 now gives (0≡T), proving minimality. The divided-period claim is already in A000166.

## A000085

Write b_0=b_1=1 and (b_(n+1)=b_n+n b_(n−1)), by pairing or fixing the last point. For odd n every term other than the fixed-point term in the matching count is divisible by n. Indeed the term for j>0 transpositions is
`n binom(n−1,2j−1) (2j−1)!!/(2j)`;
the odd part of j appears among the factors in (2j−1)!!, so the quotient after the displayed factor n has denominator a power of 2. This proves (b_n≡1 modulo n) for odd n. For odd k, b_k and b_(k+1) thus reset to 1 modulo k, proving period k by induction. If T is any period modulo k, comparison of the n=1 and n=T+1 recurrences gives T≡0; hence k is least.

For the 2-part, the known valuation of [Amdeberhan and Moll](https://arxiv.org/abs/1406.2356) is (v_2(b_(4r+j))=r+(0,0,1,2)_j). A short replay: put (X=b_(4r)/2^r, Y=b_(4r+1)/2^r). Inductively both are odd and Y≡X modulo 8 (base X=Y=1). Then (Z=b_(4r+2)/2^r=Y+(4r+1)X) and (W=b_(4r+3)/2^r=(4r+3)Y+(4r+1)X) have valuations 1,2 respectively. The next X is ((W+(4r+3)Z)/2) and is odd. Its difference from the next Y is, up to sign, ((4r+4)W/2), a multiple of 8. This completes the induction. For e≥1 the last nonzero term modulo 2^e is at 4e−3; the tail beginning at 4e−2 is zero. No periodic tail can start earlier, since a nonzero residue would recur arbitrarily far out. CRT then gives exact preperiod 4e−2 and exact tail period q.

## A213507 companion: all multiplicative shifts

For the sequence of [batch 936](../../notes/Fathom-proof-batch-2026-12-10-936utc.md), write M=k/2 if k≡2 mod 4 and M=k otherwise. For a positive integer T, there exists c with (a_(n+T)≡c a_n modulo k) for all n≥0 exactly when M|T; then c=(−1)^T modulo k. The case k=1 is trivial. For k>1 any such c is a unit: if P is an ordinary period then iteration gives (c^P=a_(PT)=1). At an odd prime p|k the order of c modulo p divides p−1. Since the ordinary period modulo p is 2p, it follows that p|T. At 2^e with e≥2, period 4 modulo 4 and the fact every unit modulo 4 has square 1 imply 2|T. The lifting argument of 936 works unchanged after dividing the subtracted coefficient equations by the unit c: at the boundary n=0 use (a_T=c), (a_(T+1)=c), so (Q(T)a_(T−1)/c) is still divisible by p after cancelling T. At n=2 all three values have the common factor c. The same conflicting derivative residues 7 and −23 force p^e|T. Modulo 2 the sequence is constant. Conversely, the shift congruence in batch 936 applies modulo every prime-power factor of M because each divides T (use the shift by T, modulo T); if a factor 2 is omitted it is automatic. Evaluating n=0 fixes c as claimed. This states exact scalar shifts, rather than only the shifts whose multiplier is 1.

The accompanying Python 3 checker independently matches the three combinatorial definitions through n=40 and checks minimal periods, preperiods, and the A213507 scalar classification through modulus 256. These finite checks support the proofs, not replace them. No priority claim, new resolution of the already formalized A000262 upper bound, or submission to an external problem site.
