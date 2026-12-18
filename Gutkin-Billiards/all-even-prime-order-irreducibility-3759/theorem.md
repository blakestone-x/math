# The even Gutkin irreducibility conjecture under the full prime-order condition

For even \(n\ge4\), define
\[
 Q_n(X)=\frac{(n-1)(X^{n+1}-1)-(n+1)(X^n-X)}{(X-1)^3}.
\]
If \(\gcd(n,p-1)=2\) for every odd prime \(p\mid n\), then \(Q_n\) is irreducible over \(\mathbb Q\). There are **no restrictions on prime exponents, the number of prime divisors, or spacing of the primes**. For example this includes all powers of two in range and \(n=2\prod p_i^{a_i}\) for arbitrary positive exponents on distinct odd primes chosen in any single interval \([T,2T)\): no odd \(p_i\) can divide any \(p_j-1\) in this situation because \(p_j-1\) is even and smaller than \(2p_i\). It also includes previously exceptional balanced shapes such as \(n=4(7\cdot11)^2\). The full conjecture, including even indices failing the gcd hypothesis, is not proved.

## Proof

Write \(A=n-1,\ B=n+1\). By the [even factor evaluator, 3628](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/even-factor-evaluation-3628/theorem.md), every positive-leading nonconstant proper primitive integral factor \(F\) is reciprocal, with degree \(2h\), positive leading coefficient \(L>1\), and \(C=F(-1)>0\). It satisfies \(B^{2h}F(A/B)=L^n C\). Let \(F(X)=X^h H((X+1)^2/X)\), with \(H\in\mathbb Z[T]\), as in the [minus-center congruence, 3637](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md). Since \(H(0)=(-1)^h C\), this gives
\[
 L^n=(1-n^2)^h\frac{H(t)}{H(0)},\qquad t=\frac{4n^2}{n^2-1}.
\]

Fix \(p\mid n\), and normalize \(v_p(p)=1\), including on an algebraic closure. The leading and constant coefficients of \(Q_n\) are \(p\)-units, so all its roots \(\zeta\) are \(p\)-units. Neither \(1\) nor \(-1\) is a root of \(Q_n\): the third Taylor coefficient of the numerator at \(1\) is \(n(n^2-1)/6\), and \(Q_n(-1)=n/2\). Thus the roots of \(F\) pair under inversion, and the roots of \(H\) are the associated \(\beta=(\zeta+1)^2/\zeta\), with multiplicity.

At odd \(p\), the [Newton polygon at \(-1\), 3638](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/even-index-odd-prime-packets-3638/theorem.md), gives \(v_p(\zeta+1)\le1/(p+1)\). Namely roots not reducing to \(-1\) have zero valuation there, and the negative-slope sides at \(-1\) all have height one with widths at least \(p+1\). So \(v_p(\beta)\le 2/(p+1)\le1/2\). At \(p=2\), the [polygon at \(+1\), 3640](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/even-index-two-adic-packets-3640/theorem.md), gives \(v_2(\zeta-1)\le1/2\) when \(\zeta\) reduces to \(1\), since the negative-slope sides have height one and width at least two (or there are none). Then \(v_2(\zeta+1)=v_2(\zeta-1)\) by the ultrametric inequality and \(v_2(2)=1\). The other roots have \(v_2(\zeta+1)=0\), so \(v_2(\beta)\le1\).

Write \(e=v_p(n)\). For odd \(p\), each factor \(1-t/\beta\) differs from 1 by valuation at least \(2e-1/2\). Their product \(H(t)/H(0)\) has the same congruence and is rational, so its difference from 1 has integer valuation at least \(2e\). At \(p=2\), \(v_2(t)=2e+2\) so the same product differs from 1 by valuation at least \(2e+1\). Because \((1-n^2)^h\equiv1\pmod{p^{2e}}\) in either case, the evaluator proves
\[
 n^2\mid L^n-1.
\]
This last conclusion requires **no gcd hypothesis**, and holds for every purported proper positive-leading factor at every even \(n\).

Now apply the hypothesis. At odd \(p\mid n\), the order of \(L\bmod p\) divides \(\gcd(n,p-1)=2\); odd-prime lifting of the exponent applied to \(L^n=(L^2)^{n/2}\) gives \(v_p(L^2-1)=v_p(L^n-1)-v_p(n)\ge v_p(n)\). At \(p=2\) the lead is odd and the same exponent identity, applied to the base \(L^2\equiv1\pmod8\), gives \(v_2(L^2-1)\ge v_2(n)+1\). Thus every such lead satisfies \(n\mid L^2-1\). If a proper factorization existed, take \(F\) to be the side with the smaller leading coefficient. The two positive leads multiply to \(n-1\) and both exceed 1, giving \(0<L^2-1<n\), a contradiction.

More generally, without the gcd hypothesis the same argument gives \(p^{v_p(n)}\mid L^{\gcd(n,p-1)}-1\) at every odd \(p\mid n\), and \(2^{v_2(n)+1}\mid L^2-1\). These are necessary arithmetic tests, not claims of rational factorization or universal irreducibility.

## Relation to prior work and verification

This combines the already audited factor evaluator and exact local Newton-side statements. The new step is to compare each Cayley root to the evaluator argument before taking the product; it removes the dependence on how \(-1\) packets were split between factors. In scope it subsumes the earlier prime-repeat and clustered-prime sufficient criteria in batches 3642, 3753 and 3756 that assumed the same gcd condition, and removes their spacing/square exceptions. It does not subsume results with different hypotheses. See [Borisov–Filaseta–Lam–Trifonov, *Acta Arithmetica* 90 (1999), Conjecture 3](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9023.pdf) for the historical statement and their unconditional almost-all-index result. The present argument guarantees each individual index in the stated class; a current targeted prior-art search is not a priority clearance. This is distinct from the billiard-angle disjointness conjectures.
