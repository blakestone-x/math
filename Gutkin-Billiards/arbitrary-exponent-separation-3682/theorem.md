# Arbitrary-exponent criteria for even Gutkin indices

Dependency: batch 3642 reduced even factor identities and assumptions, not a proof of unrestricted Gutkin irreducibility. For all n=2^s ∏p^e≥4 considered here assume gcd(n,p−1)=2 for each odd p|n. Primary prior work is [Borisov–Filaseta–Lam–Trifonov, Acta Arith. 90 (1999), §2 Conj. 3 and Thm. 4](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/en/publishing-house/journals-and-series/acta-arithmetica/all/90/2/110772/classes-of-polynomials-having-only-one-non-cyclotomic-irreducible-factor). Search did not establish priority. Keep independent internal audit separate from formal or external verification.

## Common exact factor certificate

If reducible, [3642](https://github.com/blakestone-x/math/blob/843ca3663d9128ff699b50035ef45a45bb6a237a/Gutkin-Billiards/repeated-index-prime-irreducibility-3642/theorem.md) supplies odd L>1 with L²≤n−1 and L|(n−1), and D=n/W with D|L²−1. Here H=max(0,⌊(s−1)/2⌋−1), U=2^H∏p^⌊e/2⌋, W|U and W|D. This uses j_p≥⌈e/2⌉ and h=v₂(W)≤H. Then k=(L²−1)/D satisfies 0<k<W, and L|W+k. Set a=(W+k)/L positive integral. We have
a²(1+kD)=(W+k)², and W|k²−a².
For s=1, W odd, 4|k (since v₂(D)=1), and a odd. Put T=n/U², R=D/W≥T, x=k/W. Thus R<(1+x)²/x<1/x+3 for 0<x<1, so when T>3, x<1/(T−3). Also a²/W²<(1+x)²/(kD)<4/(kD) and D≥TU.

## Test I: rational separation for arbitrary powers

Set B=2^max(0,3H−s)∏p^max(0,3⌊e/2⌋−e). If T≥2B+4, Q_n is irreducible. Indeed r=D/W²=n/W³ lies in (1/B)ℤ because W|U. The quantity `a² k r−1 = 2x + x² − a²/W²` lies on the same grid. Its positive bound is less than 2/(2B+1)+1/(2B+1)²<1/B, and negative magnitude is at most a²/W²<4/(TU)≤2/T<1/B (U≥W≥2 in every hypothetical factorization). Both force zero. Then a²=2kW+k², and 1=a²kD/W² implies W/D=2k²+k³/W≥2, absurd since W|D and D>0.

The bounded-index alternative n≥2^14 B^6 also follows exactly as in the previous cube draft: a² k r < 4 implies r<4, k<4B and a²<4B. If W>16 B², use the displayed error identity to bound its magnitude strictly below 1/B; contradiction as above. So a hypothetical factor gives n=rW³<4(16B²)³.

## Test II: modular-square separation

If T≥4 and U≤(T−3)², we obtain k² < W²/(T−3)² ≤ W and a²<4W/(kT)≤W. Divisibility by W therefore forces k=a.
- If s=1, 4|k and odd a immediately contradict this equality.
- If s≥2, put E=∏_{e even}p^{e/2}. The additional sufficient condition T>2E+2 rules out equality: t=W/k=k²R−2 has v₂(t)=1 because s−2h≥2. Also gcd(t,R) divides 2. An odd prime in t divides W and not R=n/W², so it occurs in W at a fully balanced even exponent of n. Hence t≤2E, yet k²R=t+2≥T.

For s=1 this alone covers n=2m₃³m₅⁵b with pairwise coprime odd squarefree m₃,m₅,b. If m₃m₅≥3, then U=m₃m₅²≤(m₃m₅)²≤(2m₃m₅b−3)²; otherwise use the W=1 exclusion. Pure fifth-power products with no squarefree complement fail the old n≥U³ sufficient condition. With multiple square blocks n=2A²m₃³m₅⁵b, the criterion applies when A m₃m₅²≤(2m₃m₅b−3)² and 2m₃m₅b≥4. The theorem is only conditional on the index-prime gcd property throughout.

## Cold audit of earlier multi-square dominance

For n=2^s A²m³b, pairwise coprime odd squarefree A,m,b, the previous draft's W=2^h u v with u|A,v|m is correct. So r=n/W³∈(KA)⁻¹ℤ, K=2^max(0,3H−s). Its x<2/m follows from 2H−s+2≤1 and W≤2^H A m. The bound a²/W²<2/(Am²) follows from D≥2^(s−H)Am²b. Thus the error magnitude <4/m+6/m² is valid, and m≥8KA suffices strictly. There is no missing parity or primitivity premise beyond 3642. Test I improves this dominance numerically whenever T=2^(s−2H)mb≥2KA+4; Test II is sometimes stronger, including pure fifth powers and relatively smaller squarefree/cube complements.

## Reproducible finite cross-check

In exact JS integer arithmetic (all intermediate necessary checks here under 2^53), enumerate even n=4..200000 and its factorization. Retain gcd(n,p−1)=2. Compute H,U,T,B. For the union of Test I T≥2B+4 and Test II T≥4, U≤(T−3)² conditional on either s=1 or s≥2 with T>2E+2, 46,005 indices pass. Of those, 46,002 already pass Test I or the s=1 part of Test II. For every odd L≥3 with L²<n and L|(n−1), every divisor W≥2 of U, reject if D=n/W fails to divide L²−1; 18,568 candidate triples and zero survivors. No primality claims depend on this range. No public write.
