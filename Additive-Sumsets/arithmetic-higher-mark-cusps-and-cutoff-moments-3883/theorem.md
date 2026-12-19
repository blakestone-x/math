# Uniform arithmetic cusp bounds and convergent cutoff moments

December 19, 2026 UTC. Independently internally audited. Let \(d\ge3\), choose primitive ordered interior marks \(p=(p_1,\ldots,p_d)\) with endpoints \(0,b\), and put
\[
 L_b=b^{-1/d}\{v\in\mathbb Z^d:p\cdot v=0\bmod b\},\qquad
 L_b^*=b^{1/d}(\mathbb Z^d+\mathbb Zp/b).
\]
At every integer degree with a nonempty sample, and for every \(1\le j\le d\) and positive \(\rho_i\),
\[
 \mathbb E\,\#\{(v_1,\ldots,v_j)\in (L_b^*)^j:
 \text{independent},\,\|v_i\|\le\rho_i\}
 \ \ll_{d,j}\ \prod_i\rho_i^d .
\]
In particular the one-short-vector and two-short-vector Haar cusp upper bounds have uniform arithmetic counterparts. No exact Haar mean-value identity or unrestricted arithmetic generator mean convergence is asserted.

## Rank-by-rank count

First sample all primitive vectors modulo \(b\), with no ordering. Each dual vector has a unique coefficient \(k\bmod b\) in its rational residue \(kp/b\bmod\mathbb Z^d\), since primitivity makes this cyclic subgroup have order \(b\). Given the coefficient tuple \(k=(k_1,\ldots,k_j)\), let \(g=\gcd(b,k_1,\ldots,k_j)\), \(\ell=b/g\), and \(k'=k/g\bmod\ell\). This gives precisely \(J_j(\ell)\) coefficient tuples for each \(\ell\mid b\), where \(J_a(\ell)\) is the number of primitive \(a\)-tuples mod \(\ell\).

An allowed array of columns has entries \(b^{1/d}Y_{hi}/\ell\), with integer matrix \(Y\). Its row \(h\) lies in the lattice
\[
 \Gamma=\{y\in\mathbb Z^j:y\bmod\ell\in(\mathbb Z/\ell) k'\}.
\]
The row residue determines \(p_h\bmod\ell\) uniquely, since \(k'\) has joint gcd one with \(\ell\); \(\Gamma\) has index \(\ell^{j-1}\). CRT and equal prime-power fiber counts give uniform primitive \(p\bmod\ell\), so the probability that a fixed matrix with these rows occurs is at most \(1/J_d(\ell)\). This also covers \(\ell=1\).

Each row is in the rectangle \(|y_i|\le \ell b^{-1/d}\rho_i\). If this rectangle has no \(j\) independent \(\Gamma\)-points, no rank-\(j\) matrix occurs. Otherwise scale the rectangle to a cube; the \(j\)-th successive minimum for that cube is at most one. The successive-minimum point bound and Minkowski's second theorem bound the row count by a dimension-dependent constant times the original rectangle volume divided by \(\det\Gamma\), namely \(O_j(\ell b^{-j/d}\prod_i\rho_i)\). Taking its \(d\)-th power overcounts the rank-\(j\) matrices and is an upper bound. Divide by \(J_d(\ell)\ge\ell^d/\zeta(d)\), sum over coefficient tuples, and use \(\sum_{\ell\mid b}J_j(\ell)=b^j\). The latter identity partitions all coefficient tuples by their joint order. Combining the factors gives the asserted estimate. The joint event and count are invariant under coordinate permutations, and zero or repeated coordinates among the primitive vectors exclude only \(O_d(b^{d-1})\) out of \(\gg_db^d\) tuples; sorting the remaining tuples does not change the bound except by a dimension-dependent constant, with small degrees absorbed.

By transference, for \(1\le j\le d\),
\[
 \Pr\big(\lambda_{d+1-i}(L_b)\ge R_i,\ 1\le i\le j\big)
 \ll_{d,j}\prod_{i=1}^jR_i^{-d}.
\]
Indeed the dual vectors at the corresponding successive minima may be chosen independently with lengths at most \(C_d/R_i\). Additionally, deterministically \(\prod_{i=1}^j\lambda_i(L_b^*)\ge b^{j/d-1}\): write unscaled columns as \(a_i=k_ip+b z_i\) and expand a nonzero minor. All terms with two copies of \(p\) vanish, so the minor is divisible by \(b^{j-1}\); apply Hadamard after the rescaling. In particular the two-short event is impossible if \(R_1R_2>C_db^{1-2/d}\).

## Generator moments at polynomial cutoffs

Let \(G_b\) be the finite count of defining equations and \(G\) its limiting law. Write \(\alpha=1/(3d)\) and \(\eta=1/[8(4d^3+1)]\). [The limiting survival bound](../higher-mark-finite-haar-generator-mean-3880/theorem.md) is \(\Pr(G\ge N)\ll_dN^{-1-\alpha}\); [the adaptive total-variation estimate](../adaptive-betti-smoothing-and-local-law-3878/theorem.md) is \(\ll_db^{-\eta}\log(2b)\). For \(0<s<1+\alpha\) and \(M\ge1\), a bounded test and integration of the limit tail give
\[
 \big|\mathbb E[\min(G_b,M)^s]-\mathbb E G^s\big|
 \ll_{d,s} M^s b^{-\eta}\log(2b)+M^{s-1-\alpha}.
\]
The same bound holds for \(\mathbb E[G_b^s\mathbf1_{G_b\le M}]\) by instead testing the sharp cutoff. For \(M=b^\kappa\), \(0<\kappa<\eta/s\), these moments therefore converge; moreover the untruncated \(s\)-moment has limiting lower bound at least \(\mathbb E G^s\). The estimate is not an upper bound on the missing high-count part. While the cusp estimate applies to the arithmetic lattice without smoothing, it does not control the orientation or the weight-dependent normalization in the limiting proof.

## Sources and regression

[Rogers](https://doi.org/10.1007/BF02392493) provides the continuous independent-tuple comparison and [Banaszczyk](https://doi.org/10.1007/BF01445125) the transference inequalities. [El-Baz–Huang–Lee](https://arxiv.org/abs/1811.04019) provide the effective joint-equidistribution input used in the separate adaptive total-variation theorem. The cutoff inference and arithmetic matrix count passed separate internal review. Run `node check-tuples.cjs` to reproduce 68,054 exact coefficient tuples and 1,159,093 row-residue checks, including nonprime degrees. This checks the order stratification, not an empirical claim about the moments or priority.
