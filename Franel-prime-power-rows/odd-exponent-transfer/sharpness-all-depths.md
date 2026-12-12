# Sharpness at every depth and the first missing Morley digit

For \(p\ge5,\ q\ge1\), set \(P=p^q\), \(U=P/p,\ \phi=P-U\). Specialize the ordinary odd-character interpolant to \(a=1,\ z=2\). Lucas gives \(\omega(\binom{P-1}k)=(-1)^k\), so for any odd branch
\[
 H_q(2)=\sum_{k=0}^{P-1}(-1)^k\binom{P-1}k^2=(-1)^{(P-1)/2}\binom{P-1}{(P-1)/2}.
\]
The alternating identity is the coefficient of \(x^{P-1}\) in \((1-x^2)^{P-1}\). The same formula holds at \(q=0\) with \(P=1\). Thus
\[
 M(P)=H_q(2)/(R_q^2 H_{q-1}(2))
 =(-1)^{\phi/2}\frac{\binom{P-1}{(P-1)/2}}{4^{\phi}\binom{U-1}{(U-1)/2}} .
\]

**Claim.** \((M(p^q)-1)/p^{3q}\bmod p\) is well defined and independent of \(q\). At \(p=5\) that residue is 3, so the full-series exponent \(3q\) is sharp at every depth, already on this single tower. This assertion concerns the analytic evaluation at \(z=2\) on an odd branch, not the ordinary unsigned square sum.

For \(E=\{0<v<P: p\nmid v,\ 2\mid v\}\), write \(E_j=\sum_{v\in E}v^{-j}\) and \(F_j(P)=\sum_{0<v<P,\;p\nmid v}v^{-j}\). Cancellation of the \(p\)-divisible denominator factors in the signed central-binomial quotient gives the numerator unit product \(\prod_{v\in E}(1-2P/v)\). Doubling permutes unit residues mod \(P\); dividing each integer \(2u\) by its representative in \(1,\ldots,P-1\) and multiplying gives
\[
 2^\phi=\prod_{0<t<P,\;p\nmid t,\ t\ {\rm odd}}(1+P/t)
 =\prod_{v\in E}(1-2P/v)/(1-P/v).
\]
Hence
\[
 M(P)=\prod_{v\in E}(1-P/v)^2/(1-2P/v).
\]
The logarithm of a single factor is \(x^2+2x^3\bmod pP^3\), \(x=P/v\), because for \(n\ge4\) one has \(nq-v_p(n)\ge3q+1\). Also \(F_2(P)\equiv2E_2+2PE_3\bmod pP\) by pairing \(v,P-v\); \(P^2\) is divisible by \(pP\). The usual unit group sum gives \(F_2(P)\equiv0\bmod P\). We obtain
\[
 \log M(P)\in P^3\mathbb Z_p,\qquad
 \frac{M(P)-1}{P^3}\equiv\frac{\log M(P)}{P^3}
 \equiv \frac{F_2(P)}{2P}+E_3\pmod p.
\]
This in particular recovers the prime-power case of [Cai's generalized Morley congruence, Theorem 2](https://www.impan.pl/shop/en/publication/transaction/download/product/83800).

Both quantities on the right stabilize from the very first depth. First \(E_3=2^{-3}\sum_{1\le k\le(P-1)/2,\;p\nmid k}k^{-3}\), so all complete \(p\)-blocks vanish mod \(p\) and the remainder has length \((p-1)/2\). Second,
\[
 F_2(pP)\equiv pF_2(P)\pmod {p^2P}.
\]
Expand \((u+jP)^{-2}\) over \(j=0,\ldots,p-1\). The linear correction is \(-p(p-1)P F_3(P)\), divisible by \(p^2P\) by negation mod \(p\); the quadratic term contains \(P^2\sum_jj^2\), divisible by \(p^2P\) since \(p\ge5\). Higher terms are already multiples of \(P^3\), hence of \(p^2P\). Thus \(F_2(P)/P\bmod p\) is unchanged when \(P\) is replaced by \(pP\), proving the claim. Finally \(M(5)-1=(6-256)/256=-250/256\), whose quotient by \(125\) is \(3\bmod5\). As \(R_q^2H_{q-1}(2)\) is a unit, \(v_5(H_q(2)-R_q^2H_{q-1}(2))=3q\) for every \(q\ge1\). ∎

**Bernoulli form and genuine positive odd exponents.** At \(q=1\), [Carlitz (1953), equation (4.3)](https://doi.org/10.4153/CJM-1953-035-2) gives the signed central binomial coefficient modulo \(p^4\) as \(4^{p-1}+(p^3/12)B_{p-3}\); this is also recovered in [Bencherif–Boumahdi–Garici, Corollary 3](https://publi.math.unideb.hu/paper/2245/download/10_5486_PMD_2018_7978.pdf) with \(\alpha=1/2\). Since \(4^{p-1}\equiv1\bmod p\), the depth-stability proof shows
\[
 M(p^q)\equiv1+\frac{B_{p-3}}{12}p^{3q}\pmod{p^{3q+1}}
\]
for every \(q\ge1\). Thus all non-Wolstenholme primes (\(p\nmid\operatorname{numerator}(B_{p-3})\)) give exact valuation \(3q\); Wolstenholme primes give at least one extra digit in this specialization.

More generally write \(D_q(z)=H_q(z)-R_q^z H_{q-1}(z)\) on an odd branch at \(a=1\). By the full coefficientwise theorem \(D_q/p^{3q}\in\mathbb Z_p\langle z\rangle\); hence its residue at \(r\equiv2\bmod p\) equals its residue at \(2\). The multiplicative normalization \(R_q^2H_{q-1}(2)\equiv1\bmod p\), since the signed binomial sum of an odd-length block reduces to one. Therefore for every *positive odd integer* \(r\equiv2\bmod p\), choosing \(e\equiv r\bmod(p-1)\) gives the literal Franel correction
\[
 \sum_{k=0}^{P-1}\binom{P-1}k^r
 -2^{r(P-U)}\sum_{k=0}^{U-1}\binom{U-1}k^r
 \equiv \frac{B_{p-3}}{12}\,p^{3q}\pmod {p^{3q+1}} .
\]
This supplies infinitely many positive odd exponents attaining the bound at every non-Wolstenholme prime and every depth. At exceptional primes the extra digit is asserted only on this class of inputs, not for the whole analytic transfer.
