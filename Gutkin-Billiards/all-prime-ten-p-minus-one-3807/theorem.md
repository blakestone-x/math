# Irreducibility of the odd Gutkin polynomial at every index 10p−1

18 December 2026. Independently cold audited. For every prime \(p\), the primitive reduced Gutkin polynomial at \(n=10p-1\) is irreducible over \(\mathbb Q\). This statement is for the exponent-one family and does not settle general odd irreducibility.

Write \(m=(n+1)/2=5p\), \(N=2(m-1)\), and use the resultant [odd evaluator](../exact-factor-evaluation-3626/theorem.md) and [refined lead congruence](../odd-refined-evaluator-and-two-adic-packets-3799/theorem.md). A proper factorization has positive coprime leads \(1<L\le M\), \(LM=m-1\), and \(L^N\equiv1\pmod m\). For each odd \(p\mid m\), the enhanced congruence is \(L^N\equiv1+2m\eta\pmod {p^{1+v_p(m)}}\), where \(\eta\in\{0,1\}\) records the initial minus-one packet membership of the smaller-lead factor.

[3791](../odd-moving-prime-orders-3791/theorem.md) covers \(p\not\equiv1\bmod 8\), so suppose \(p\equiv1\bmod8\) and first take \(p\ge23\). Then the order \(r\) of \(L\bmod p\) divides both \(p-1\) and \(N=10p-2\), hence divides 8. Orders 1 and 2 require \(L\ge p-1>\sqrt{5p-1}\), impossible. For order 4, \(p\mid L^2+1\) and \(v=(L^2+1)/p\in[1,5]\). From \(v(5p-1)=5L^2+5-v\) and \(L\mid5p-1\) we get \(L\mid5-v\). If \(v<5\), then \(L\le4\) and \(L^2+1<p\); if \(v=5\), then \(L=M\), contrary to coprimality. Thus \(r=8\).

Write \(L^4=-1+w_0\), \(p\mid w_0\). Since \(N/4\) is even, expand \(L^N=(-1+w_0)^{N/4}\) modulo \(p^2\). As \(N/4\equiv-1/2\pmod p\), the expansion gives \(L^N\equiv1+w_0/2\pmod{p^2}\). Consequently
\[
 L^4+1-20\eta p=w p^2
\]
for an integer \(w\). The left side is at least \(-19p>-p^2\), since \(L^4+1\) is a positive multiple of \(p\); it is less than \(25p^2\) since \(L^2\le5p-1\). Hence \(0\le w\le24\). Multiply the equality by 25 modulo \(L\), using \(5p\equiv1\pmod L\), to get \(L\mid w-25(1-4\eta)\). The latter is nonzero and has absolute value at most 99, so \(L\le99\).

For \(2\le L\le99\), trial factorization of \(L^4+1\) and testing \(p\equiv1\bmod8\), \(p\ge23\), and the coprime lead split leave exactly
\[
 (L,p,M)=(3,41,68),(4,257,321),(12,89,37),(12,233,97).
\]
All fail the mod-\(p^2\) congruence for both values of \(\eta\). The [exact checker](check.cjs) reconstructs the list and verifies the rejections.

The remaining prime \(p\equiv1\bmod8\) below 23 is 17. For \(m=85\) the coprime lead pairs are \((3,28),(4,21),(7,12)\). The first and last smaller leads to the power 168 are both \(16\bmod85\), so both violate the older evaluator. The remaining \(4^{168}\equiv18\bmod289\) is neither \(1\) nor \(171=1+2m\), so fails the refined evaluator. This proves irreducibility at every prime. Both enumerations were independently replayed; the finite check follows the proof of the explicit lead bound.

Previous families and the [Borisov–Filaseta–Lam–Trifonov formulation](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf) are credited in 3791 and 3799. No priority or external review claim.
