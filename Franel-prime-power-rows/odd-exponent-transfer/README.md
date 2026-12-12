# Odd-exponent transfer and exact Franel valuations in eight branches

Let \(p\ge5\) be prime, \(1\le a<p,\ q\ge0,\ n_q=ap^q-1,\ b_{q,k}=\binom{n_q}k\). All entries are \(p\)-units. For an **odd** residue \(e\bmod p-1\), put
\[
 H_q(z)=\sum_{k=0}^{n_q}\omega(b_{q,k})^e\langle b_{q,k}\rangle^z
 \quad (z\in\mathbb Z_p).
\]
Here \(\omega\) is the Teichmüller factor of a unit and \(\langle b\rangle=b/\omega(b)\in1+p\mathbb Z_p\), powered by the \(p\)-adic exponential. The functions belong to the ring \(R=\mathbb Z_p\langle z\rangle\) of restricted integral power series. At positive integers \(r\equiv e\bmod p-1\), \(H_q(r)=F_{n_q}(r)=\sum_k b_{q,k}^r\). This is an ordinary odd exponent branch, not the even or signed-principal interpolation. No literature priority is asserted.

**Transfer theorem.** Put \(N=ap^q,\ R_q=2^{a(p-1)p^{q-1}}\in1+p^q\mathbb Z_p\). For each \(q\ge1\),
\[
 H_q(z)\equiv R_q^z H_{q-1}(z)\pmod {p^{d_q}R},
 \qquad d_q=q+2\quad(q\ge1).
\]
Consequently \(H_q(z)/\langle 2^{n_q}\rangle^z\) converges coefficientwise and in the restricted-series norm as \(q\to\infty\).

**Proof.** For \(0\le j<p,\ 0\le i\le n_{q-1}\), direct multiplication of \(b_{q,pi+j}=(-1)^{pi+j}\prod_{1\le t\le pi+j}(1-N/t)\) gives
\[
 b_{q,pi+j}=(-1)^j b_{q-1,i}\ G_{i,j},\qquad
 G_{i,j}=\prod_{1\le t\le pi+j,\ p\nmid t}(1-N/t).
\]
Write \(A_i=\omega(b_{q-1,i})^e\langle b_{q-1,i}\rangle^z\). The corresponding child summand is exactly \((-1)^j A_iG_{i,j}^z\) by oddness. For \(q\ge2\) one has
\[
 G_{i,j}^z\equiv 1-Nz\sum_{1\le t\le pi+j,\,p\nmid t}t^{-1}\pmod{p^{q+2}R}.
\]
Indeed \(2q\ge q+2\); the exponential terms of degree \(h\ge2\) have valuation at least \(hq-v_p(h!)\ge2q\), and likewise quadratic and higher terms in the log correction are negligible. For \(q=1\) the same display holds modulo \(p^2R\).

Write \(C=\sum_{1\le t<p,\ t\ {\rm even}}1/t\). In the alternating sum over \(j=0,\ldots,p-1\), a reciprocal from a preceding whole block survives once; a reciprocal \(1/(pi+t)\) from the current block survives exactly once if \(t\) is even and not at all if \(t\) is odd. For \(q\ge2\) each preceding full block contributes zero modulo \(p^2\): \((pu+t)^{-1}\equiv t^{-1}-pu\,t^{-2}\bmod p^2\), the sum of \(t^{-2}\) is zero modulo \(p\) over \(\mathbb F_p^\times\), and \(\sum_{t=1}^{p-1}1/t\equiv0\bmod p^2\) by pairing \(t,p-t\) and using the same reciprocal-square identity. The even-index second-power sum also vanishes mod \(p\), because negation pairs even indices with odd ones. Hence \(\sum_{t\ {\rm even}}(pi+t)^{-1}\equiv C\bmod p^2\). For \(q=1\) these identities are needed only mod \(p\). For the moment write \(d'_1=2,\ d'_q=q+2\) for \(q\ge2\). We have proved
\[
 H_q(z)\equiv (1-NzC)H_{q-1}(z)\pmod{p^{d'_q}R}.
\]
The scalar is independent of \(e\). Evaluate at \(e=1,z=1\): \(H_{q-1}(1)=2^{n_{q-1}}\) is a unit, and \(H_q(1)/H_{q-1}(1)=R_q\). Thus \(1-NC\equiv R_q\bmod p^{d'_q}\); the same exponential estimate gives \(R_q^z\equiv1+z(R_q-1)\) at this precision. This already proves the claimed precision for \(q\ge2\), and precision \(p^2\) at \(q=1\). We now gain the missing digit.

**The extra bottom digit.** Set \(N=ap\), \(g_j=\prod_{t=1}^j(1-N/t)\), and \(\epsilon_j=(-1)^j\). Every complete unit block in \(\log G_{i,j}\) vanishes modulo \(p^3\), by the reciprocal and reciprocal-square identities above and \(p\ge5\). The partial block differs from \(\log g_j\) by \(Npi\sum_{t=1}^j t^{-2}\bmod p^3\); indeed the shift in the quadratic log term vanishes modulo \(p^3\). Taking exponentials only multiplies this order-two perturbation by \(zg_j^z\equiv z\bmod pR\). Thus summing over \(j\) kills it, since the alternating sum of these partial reciprocal-square sums is \(\sum_{t\ {\rm even}}t^{-2}\equiv0\bmod p\). Consequently
\[
 H_1\equiv T(z)H_0\bmod p^3R,\qquad T(z)=\sum_{j=0}^{p-1}\epsilon_j g_j^z .
\]
Write \(D=\sum_j\epsilon_j\log g_j\), and \(K_j=\sum_{t=1}^j1/t\bmod p\). As \(\log g_j\equiv-NK_j\bmod p^2\), we have
\[
 T(z)\equiv1+Dz+\tfrac12 N^2 z^2\sum_j\epsilon_j K_j^2\bmod p^3 R,\qquad D\equiv-N C\bmod p^2.
\]
In fact \(\sum_j\epsilon_j K_j^2=C^2\bmod p\). In the square expansion a pair survives with weight 1 exactly when its maximum is even. Pairs of two evens give \(C^2\). The remaining contribution is \(2\sum_{o<e}1/(oe)\) over odd \(o\) and even \(e\le p-1\). Substitute \(k=e-o\), pair \((o,k)\) with \((k,o)\), and obtain \(\sum_{o,k\ {\rm odd},\,o+k\le p-1}1/(ok)\). Put \(j=p-o-k\), also positive and odd. By cyclic symmetry three times this sum is the sum of \((o+k+j)/(okj)\equiv0\bmod p\). Since \(p\ge5\), the cross term vanishes. Hence \(T(z)\equiv1+Dz+D^2z^2/2\equiv T(1)^z\bmod p^3R\). Using the literal \(e=1\) binomial sum at \(z=1\) as before gives \(T(1)\equiv R_1\bmod p^3\), proving the full bottom precision. The normalization in the convergence statement telescopes because the ratio \(2^{n_q}/2^{n_{q-1}}=R_q\) is a principal unit. ∎

**All-level examples.** In this table \(a=p-1\). The entries \(A,B\) are the constant and linear terms of \(H_0(z)/p\bmod p\), an affine polynomial for all listed branches. In a row with \(B\ne0\) there is a unique root \(\rho_q\in\mathbb Z_p\) of \(H_q\), in the indicated residue class, and
\[
 v_p(F_{(p-1)p^q-1}(r))=1+v_p(r-\rho_q)
 \quad(q\ge0,\ r>0,\ r\equiv e\bmod p-1).
\]
For \(q\ge1,\ \rho_q\equiv\rho_{q-1}\bmod p^{q+1}\). The row with \(B=0\) instead has **constant valuation one**, with no root at any level.

| \(p\) | \(e\) | \(A\) | \(B\) | \(\rho_q\bmod p\) |
|---:|---:|---:|---:|---:|
|17|7|13|16|13|
|31|9|14|7|29|
|31|19|17|24|29|
|37|31|17|4|5|
|41|19|40|1|1|
|43|13|3|0|none|
|43|27|26|24|24|
|59|43|43|33|13|

**Proof of table implications.** At level zero evaluate the two sums \(\sum\omega(b)^e\) and \(\sum\omega(b)^e(\langle b\rangle-1)\bmod p^2\); higher coefficients vanish modulo \(p^2\) by \(j-v_p(j!)\ge2\) for \(j\ge2\). In each listed row both sums are multiples of \(p\) and their quotients mod \(p\) give \(A,B\). The transfer, and \(R_q^z\equiv1\bmod pR\), propagate \(H_q/p\equiv A+Bz\bmod pR\) to every level including \(q=1\). If \(B=0\), then \(A\ne0\), proving the constant valuation. Otherwise the normalized restricted series has a unique simple Hensel lift \(\rho_q\); factoring out \(z-\rho_q\) leaves an integral restricted series whose reduction is \(B\), hence it is a unit on the entire disc. Explicitly a series \(\sum c_j z^j\) vanishing at \(\rho\) has quotient coefficients \(\sum_{j>i}c_j\rho^{j-i-1}\) in degree \(i\). This gives the exact valuation formula. Evaluating the normalized transfer at \(\rho_{q-1}\) gives a value divisible by \(p^{q+1}\) for \(q\ge1\), so the exact factorization gives the stated precision of root motion. We do not claim those motions have *exactly* that order.

**Two quadratic branches, including a fixed exact root.** For \((p,a,e)=(43,32,21)\) and \((79,8,39)\) one instead has, at every \(q\ge0\),
\[
 H_q/p^2\bmod p=
 \begin{cases}28z+5z^2 & (p=43),\\4z+7z^2 & (p=79).\end{cases}
\]
Both roots are simple. The root above zero is exactly zero at every level. The other root \(\sigma_q\) is \(3\bmod43\) or \(22\bmod79\), respectively. For every positive \(r\equiv e\bmod p-1\),
\[
 v_p(F_{ap^q-1}(r))=2+v_p(r)+v_p(r-\sigma_q),\qquad
 \sigma_q\equiv\sigma_{q-1}\pmod{p^q}\quad(q\ge1).
\]
Indeed \(e=(p-1)/2\), so \(H_0(0)\) is the sum of \(a\) signs and the checker obtains integer zero. The block identity and \(\sum_{j=0}^{p-1}(-1)^j=1\) give the exact equality \(H_q(0)=H_{q-1}(0)\). At level zero degrees \(j\ge3\) are divisible by \(p^3\) since \(j-v_p(j!)\ge3\). Evaluate the three literal sums at \(z=0,1,2\) modulo \(p^3\). They vanish modulo \(p^2\), and their unit Vandermonde interpolation after division gives the asserted quadratics. The transfer at its **full bottom precision** \(p^3\) propagates them to every level. Hensel lifting and restricted-series division as above give the valuation formula. Evaluating at \(\sigma_{q-1}\), the zero at the origin contributes no valuation; after dividing by \(p^2\) the transfer gives the stated precision of root congruence. No claim of exact drift order or nonrationality of either moving root is made.

**Finite audit.** For example the \(p^3\) bottom precision cannot be raised uniformly to \(p^4\): at \(p=5,a=1,e=1,z=2\) the residual modulo \(5^4\) is \(3\cdot5^3\). The accompanying script independently checks the table both by literal small bottom rows and by ordinary positive exponents on higher rows; it also exercises the transfer on noncancelling and cancelling branches. The characterization across every level rests on the coefficientwise proof, not a finite extrapolation.

See also the [full-depth coefficientwise precision theorem](deeper-precision.md).

**Prior work.** [Shen and Cai, Theorem 1 and Remarks 1–2](https://doi.org/10.7169/facm/1694) give the odd positive-integer exponent congruence modulo \(p^3\) on individual blocks for \(p\ge7\); summing gives the same fixed-exponent transfer at that precision. The [coefficientwise result here](deeper-precision.md) gives growing precision \(p^{2q+1}\) at depth \(q\), also handles \(p=5\), and is used for the named all-level valuations. See [the rational-zero follow-on](../odd-quadratic-rational-zeros/README.md) for the two quadratic branches.
