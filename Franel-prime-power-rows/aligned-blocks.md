# Exponent isometries on aligned odd-prime Franel blocks

This extends the [row \(p^q-1\) calculation](README.md) to aligned blocks on longer rows. It does not re-claim the repository's existing odd-prime result on row \(p^q-1\). See also [Shen and Cai](https://doi.org/10.7169/facm/1694) for related fixed-exponent block congruences, including stronger fixed-precision information for q = 1 and p ≥ 7.

## Aligned-block theorem

Let \(p\) be odd, \(P=p^q\) with \(q\ge1\), \(a\ge1\) with \(p\nmid a\), and \(L=jP\) for \(0\le j<a\). For \(0\le b<P\), set
\[
 U_b=(-1)^b\frac{\binom{aP-1}{L+b}}{\binom{aP-1}{L}}
     =\prod_{i=1}^b\left(1-\frac{aP}{L+i}\right),\qquad
 H_j(r)=P^{-1}\sum_{b=0}^{P-1}U_b^r .
\]
Each \(U_b\in1+p\mathbb Z_p\), even if the anchor binomial coefficient is not a unit. The exponent function \(H_j\) extends to an isometric bijection of \(\mathbb Z_p\), and
\[
 \frac{H_j(r)-H_j(s)}{r-s}\equiv -a\pmod p,\qquad
 H_j(r)\equiv1-ar\pmod p .
\]
In particular its unique zero is congruent to \(a^{-1}\pmod p\).

**Proof.** For integers \(r>s\ge0\), let \(d=r-s\), \(X_i=aP/(L+i)\), and \(Y_b=U_b^r-U_b^s\). Each \(Y_b\) has valuation at least \(v_p(d)+1\), by the principal-unit power congruence. Since \(p\) is odd, the binomial expansion gives
\[
 (1-X_i)^d-1\equiv-dX_i
       \pmod{p^{v_p(d)+v_p(X_i)+1}} .
\]
Indeed for every term of degree \(t\ge2\), use \(\binom dt=(d/t)\binom{d-1}{t-1}\) and \(t-1-v_p(t)\ge1\). In the difference \(Y_i-Y_{i-1}\), the contribution from multiplying \(Y_{i-1}\) by \((1-X_i)^s-1\) is in the same error ideal. The remaining term is \((1-X_i)^sU_{i-1}^r((1-X_i)^d-1)\), whose unit prefactor is 1 modulo \(p\). So \(Y_i-Y_{i-1}\equiv-dX_i\) to this precision.

Discrete summation by parts gives \(\sum_{b=0}^{P-1}Y_b=P Y_{P-1}-\sum_{i=1}^{P-1}i(Y_i-Y_{i-1})\). Divide by \(Pd\): the endpoint vanishes modulo \(p\), the error in each summand vanishes because \(v_p(i)+v_p(X_i)=q\), and \(iX_i/P=a\,i/(L+i)\equiv a\pmod p\). The result is \(a(P-1)\equiv-a\pmod p\). Since \(H_j(0)=1\), integrality and the residue formula follow. The unit divided difference extends by continuity from nonnegative integers. An isometry \(\mathbb Z_p\to\mathbb Z_p\) induces an injection, hence a permutation, modulo each \(p^t\), so it is onto.

## Full rows when the block weights do not cancel

Assume now \(1\le a<p\). Fix an even residue class \(e\bmod p-1\) and set
\[
 C_e=\sum_{j=0}^{a-1}\binom{a-1}{j}^{e}\pmod p .
\]
For nonnegative \(r\equiv e\pmod{p-1}\) define \(F(r)=P^{-1}\sum_{k=0}^{aP-1}\binom{aP-1}{k}^r\). If \(C_e\ne0\), there is a unique \(\rho_e\in\mathbb Z_p\) with \(\rho_e\equiv a^{-1}\pmod p\) and, for positive \(r\) on the class,
\[
 v_p\!\left(\sum_{k=0}^{aP-1}\binom{aP-1}{k}^{r}\right)
    =q+v_p(r-\rho_e).
\]
If \(C_e=0\), the sum is always divisible by \(p^{q+1}\) on that class; no exact valuation is asserted there.

**Proof.** The anchors \(B_j=\binom{aP-1}{jP}\) are units and reduce to \(\binom{a-1}{j}\) by Lucas's theorem. The even parity of \(r\) gives \(F(r)=\sum_j B_j^rH_j(r)\). For \(r,s\) on the same class, \((B_j^r-B_j^s)/(r-s)\in p\mathbb Z_p\) by Fermat and the principal-unit power congruence. Thus the full-row divided difference reduces to \(-aC_e\) and the values reduce to \(C_e(1-ar)\). The exponent class is dense in \(\mathbb Z_p\), so in the noncancelling case the same isometry argument gives the root and valuation. The residue formula alone gives the stated divisibility in the cancelling case.

For example \(a=2\) has \(C_e=2\) for every even class. By reflection the two block contributions coincide exactly, so their roots are the same for all even classes: the entire row \(2p^q-1\) has one even-exponent root, congruent to \(1/2\pmod p\). For example the root at \(p=3,q=1\) is 5 modulo 27, not the residue 14 of \(1/2\).

The [exact modular checker](verify_aligned_blocks.js) verifies 228 block slopes, 468 full-row slopes, 128 unique root lifts to three digits, and the 28 cancelling branches encountered for its small parameters. These are checks of the proof's consequences, not a substitute for the argument. No priority claim is made.
