# Circuit reduction bounds for narrow endpoint clusters

December 19, 2026 UTC. Independently internally checked. Fix \(d\ge3\), and uniformly sample all primitive \(0<p_1<\cdots<p_d<b\). Write \(G_b\) for the number of minimal homogeneous binomial generators. Uniformly for \(1\le k\le d\), \(1\le A<b\),
\[
 {\mathbb E}[G_b;\ p_k\le A]\ll_d \tau(b) A^{2k-1} b^{d-2k}.
\]
In particular when \(k>d/2\), this strip contributes \(o(1)\) whenever \(A\le b^{(2k-d)/(2k-1)-\varepsilon}\) for fixed \(\varepsilon>0\). For \(k=d\) the threshold is \(d/(2d-1)\), larger than \(1/2\). Reflection gives the reverse-endpoint result. Neither this theorem nor the variants below control the entire endpoint strip of batch 3889.

## Disjoint-support tree edges and global height

At each bidegree, use the common-variable graph on fiber monomials; a fiber of \(c\) components contributes \(c-1\). Choose one spanning tree on those components, then disjoint-support representative endpoints \(u^+,u^-\) for its edges. Each oriented active difference vector of \(d\) entries determines both missing true-endpoint differences (by the degree constraints), hence the entire signed difference. Its positive/negative parts recover the unique pair of disjoint-support representatives. In particular differing edge classes cannot produce the same vector.

Every disconnected fiber with a chosen edge has common height \(H\le2b\). Indeed pair entries in the two monomial multisets and subtract each pair, getting nonzero integers in \([-b,b]\) with sum zero. A proper nonempty zero submultiset would yield a third monomial by swapping those pieces, sharing support with both endpoints. To bound the length, start from a positive difference and select an unused term of opposite sign to the current partial sum until finished. Internal sums are distinct nonzero integers in \([-b+1,b]\), so their number is at most \(2b-1\). This proof is independent of weight separation.

## Capping an endpoint cluster by circuits

Let \(a=p_k\). For each \(i<k\) use the elementary homogeneous move replacing \(a\) copies of mark \(p_i\) by \(p_i\) copies of mark \(a\) and \(a-p_i\) copies of mark zero. This preserves sum and height. When \(H>a\) it is multiplied by a nonconstant monomial, so connects the old and new monomials in the common-variable graph (their common multiplier has positive support). Iteration reduces the exponent at each of the \(k-1\) capped marks to \(<a\), and never raises another capped exponent. Thus we choose such a representative in each component. When \(H\le a\), all exponents were already \(\le a\); no move is needed. The active edge difference has \(|z_i|\le a\) for \(i<k\), and \(|z_j|\le2b\) for every other active coordinate. After fixing all coordinates except \(z_k\), its congruence is \(a z_k\equiv C\bmod b\). If solvable it gives one residue class modulo \(b/\gcd(a,b)\), hence \(O(\gcd(a,b))\) candidates in \([-2b,2b]\). Therefore
\[
 G_b\ll_d a^{k-1}b^{d-k}\gcd(a,b).
\]
For each fixed \(a\), at most \(O_d(a^{k-1}b^{d-k})\) ordered marks realize it as \(p_k\). The primitive ordered sample size is \(\gg_d b^d\) at degrees admitting samples: full residues have primitive fraction at least \(1/\zeta(d)\), zero/repeated coordinates cost \(O_d(b^{d-1})\), sorting only divides by \(d!\), and the finitely many small degrees are absorbed. Finally
\[
 \sum_{a\le A}\gcd(a,b)=\sum_{e\mid b}\varphi(e)\lfloor A/e\rfloor\le A\tau(b)
\]
gives the stated mean estimate. The method can use \(a/\gcd(a,p_i)\) for each individual cap but the stated bound does not require it.

## Two endpoint clusters

Suppose \(k+\ell\le d\), the first \(k\) marks lie within \(a=p_k\) of zero, and last \(\ell\) within \(c=b-p_{d-\ell+1}\) of \(b\). For each side simultaneously cap all but the innermost mark via its reflected circuit (with true endpoint \(b\) on the right). At heights at most the individual cap a move is not needed; all other moves preserve components as before. Only the two innermost pivots are unknown after fixing the other active differences. Their congruence \(a z_k-c z_{d-\ell+1}\equiv C\bmod b\) has either no residue pairs or exactly \(b\gcd(a,c,b)\), since the combined form's image has index \(\gcd(a,c,b)\). Each residue pair gives \(O(1)\) actual pairs in the height box. Thus
\[
 G_b\ll_d a^{k-1}c^{\ell-1}b^{d-k-\ell+1}\gcd(a,c,b).
\]
There are \(O_d(a^{k-1}c^{\ell-1}b^{d-k-\ell})\) samples with fixed pivots. Also \(\sum_{a\le A,c\le C}\gcd(a,c,b)\le AC\sum_{e\mid b}\varphi(e)/e^2\ll AC\log(2b)\). Hence the contribution is
\[
 \ll_d A^{2k-1} C^{2\ell-1} b^{d-2k-2\ell+1}\log(2b).
\]
In particular for \(k+\ell=d\), \(A=C\le b^{1/2-\varepsilon}\) it vanishes as \(b\to\infty\).

## Improved prime-degree one-sided bound with separated outer marks

For a fixed \(0<\eta_0<1/2\), let \(E=\{p_k\le A,\ \eta_0 b\le p_j\le(1-\eta_0)b\ (j>k)\}\). At prime degrees,
\[
 \mathbb E[G_b;E]\ll_{d,\eta_0} A^{k+k(k-1)/d}\, b^{-k^2/d}.
\]
In particular if \(A\le b^{k/(d+k-1)-\varepsilon}\), the contribution vanishes. For \(d=3,k=2\) this reaches \(A\le b^{1/2-\varepsilon}\), beyond the unconstrained complementary-weight bound above.

Indeed put \(R=\max(1,\lambda_d(L_b))\) for the scaled primitive congruence lattice. Every single lifted difference coordinate with mark weight in \([\eta_0,1-\eta_0]\) has absolute value \(O_d(R/\eta_0)\) in scaled units. To see this, if the midpoint of the two representatives has sufficiently large mass there, use it as the only pivot and give all other positions margin \(B=C_dR\). If the resulting weighted mean is above the pivot weight, add nonnegative mass at true mark zero to bring it down; if below, use true mark one to raise it. The added mass is \(O_d(B/\eta_0)\); withdraw it from the fat pivot and preserve both bidegrees, then round from the first endpoint along the original lattice with coordinate error below \(B\). A strictly positive fiber point would contradict disconnection. This is the one-pivot height clearing of [3889](https://github.com/blakestone-x/math/blob/db507af65c4a77bb2e89b1bf618ef362ad227ca6/Additive-Sumsets/higher-mark-shrinking-endpoint-windows-3889/theorem.md) applied to a single position, not a bound on total height. The endpoint circuits do not change these outer coordinates. Thus the same congruence count proves \(G_b\ll_{d,\eta_0} A^{k-1}b^{(d-k)/d}R^{d-k}\) on \(E\) at primes.

The joint box/cusp count for \(E\) before ordering is
\[
 \mathbb P(E,\ R\ge t)\ll_d \min((A/b)^k,(A/b)t^{-d})\qquad(t\ge1),
\]
with a harmless constant at \(t=1\). The first bound uses that \(k\) weights are small. For the other, a shortest dual witness is \(b^{1/d-1}v\) with \(v\in\mathbb Z^d\setminus0\), norm \(O_d(b^{1-1/d}/t)\) by transference. For \(t\ge1\) and sufficiently large prime \(b\), \(v\bmod b\ne0\), all coordinates nonzero because each sampled \(p_i\) is nonzero, and \(p=h v\bmod b\) for a unique unit multiplier. For each fixed \(v\), imposing one \(p_i\in[1,A]\) permits at most \(A\) multipliers, and the number of short witnesses is \(O_d(b^{d-1}t^{-d})\) whenever the witness ball contains a nonzero point (otherwise zero). Divide by the sample size; allow all possible choices of the small coordinate with a fixed factor. For \(r=d-k>0\), integrate \(r t^{r-1}\) against the joint upper tail, splitting at \(t=(b/A)^{(k-1)/d}\). This gives \({\mathbb E}[R^r;E]\ll_d (A/b)^{k-(k-1)r/d}\). For \(r=0\) the same bound is simply the first event probability. Combine with the cap to obtain the displayed powers. No claim for the missing widths \(A=b^{1-o(1)}\), or for outer marks not separated from the true endpoints in this sharper variant.


## Average small caps for a comparable cluster, and a weaker unconditional improvement

Assume \(k\ge3\), put \(m=k-1\), and for \(a=p_k\) first require
\(\eta a\le p_i\le(1-\eta)a\) for all \(i<k\), with \(0<\eta<1/2\). Then
\[
 \mathbb E[G_b;\ p_k\le A,\ \eta p_k\le p_i\le(1-\eta)p_k\ (i<k)]
 \ll_d \eta^{-m} \tau(b)\log(2A) A^{k+1} b^{d-2k}.
\]
In particular if all \(d\) interior marks form such a cluster for fixed \(\eta\), the contribution vanishes for \(A\le b^{d/(d+1)-\varepsilon}\). A further unconditional consequence for \(k\ge3\) is
\[
 \mathbb E[G_b;\ p_k\le A]\ll_d \tau(b)\log(2A)
 A^{2k-1-(k-2)/k}b^{d-2k}.
\]
The original cap also remains available; these bounds cover much thinner strips than \(A=b^{1-u}\) for arbitrarily small \(u>0\).

To prove this, use the cluster lattice
\[
 M=\{z\in\mathbb Z^m:\ \sum_{i<k}p_i z_i\equiv0\bmod a\}
\]
with last unscaled Euclidean successive minimum \(\Lambda\). Rounding any real vector to the subgroup generated by \(m\) independent lattice vectors of length \(\le 2\Lambda\) changes each coordinate by at most \(m\Lambda\). For each target position \(i\), choose a real vector having coordinate \(-C_m\Lambda/\eta\) at \(i\) and \(2m\Lambda\) elsewhere, and round it in \(M\). The result \(z\) is negative only at \(i\), positive at all other active cluster positions, and \(\sum_{j<k}z_j<0\) when \(C_m\) is large enough. Complete to a full integer homogeneous relation on the cluster by
\[
 z_a=-\sum_{j<k}(p_j/a)z_j,\qquad
 z_0=-\sum_{j<k}(1-p_j/a)z_j.
\]
Both are positive since each of the two coefficients at position \(i\) is at least \(\eta\), whereas the others are at most one. Here integrality of \(z_a,z_0\) is exactly the modulus-\(a\) lattice condition. This provides a move consuming \(O_m(\Lambda/\eta)\) copies of \(i\), producing only nonnegative exponents elsewhere, and decreasing total mass on the \(m\) capped positions. At height larger than the maximum consumption of these fixed moves, each move has a nonconstant multiplier and thus preserves components. Repeatedly apply any available move; the decreasing nonnegative integer mass makes reduction terminate and then all capped exponents are at most \(O_m(\Lambda/\eta)\). At smaller height this bound holds automatically. The old cap \(a\) may also be used, by using the first construction instead. Repeating the modulus solved-coordinate count yields the deterministic cap
\[
 G_b\ll_d \min(a^m,\eta^{-m}\Lambda^m)b^{d-k}\gcd(a,b).
\]

Average \(\Lambda^m\) over the full uniform \(m\)-tuples modulo \(a\), not the near-endpoint conditioned ones. Condition on the exact gcd \(g=\gcd(a,p_1,\ldots,p_m)\), and write \(n=a/g\); the divided tuple is uniform primitive modulo \(n\). The lattice \(M\) is exactly the unscaled rank-\(m\) congruence lattice for this divided tuple and modulus \(n\). For \(B=n^{-1/m}M\), \(T\ge1\), the uniform bound \(\Pr(\lambda_m(B)\ge T)\ll_m T^{-m}\) follows from transference and the exact-order dual count: the short vector of order \(\ell\mid n\) is \(n^{1/m}y/\ell\) with \(\|y\|\ll_m\ell/(Tn^{1/m})\), no nonzero vector if this is below one. For a fixed primitive \(y\bmod\ell\) its membership probability is \(\varphi(\ell)/J_m(\ell)\), where \(J_m(\ell)\ge\ell^m/\zeta(m)\) for \(m\ge2\); this follows by CRT and multiplication by units. Summing \(\ll_m\varphi(\ell) T^{-m}/n\) proves the bound. Also \(\lambda_m(B)\le n^{1-1/m}\) from the independent vectors \(n e_i\). Thus \(\mathbb E[\Lambda^m\mid g]\ll_m n\log(2n)\ll_m a\log(2a)\) (including \(n=1\)), uniformly in \(g\). Any restricted selection of the first \(m\) ordered marks contributes no more than the full sum \(O_m(a^{m+1}\log(2a))\). For each such selection the outer coordinates contribute at most \(b^{d-k}\). Divide by the actual ordered primitive sample size and sum over \(a\le A\) using \(\sum\gcd(a,b)\le A\tau(b)\). This gives the first bound.

For the second bound choose \(\eta=\tfrac14 a^{-v}\) separately at each \(a\), where \(v=(m-1)/(m+1)\). Among all tuples, the number violating the comparability condition is \(O_d(\eta a^m)\): each violating coordinate lies within an endpoint interval having at most \(\lfloor\eta a\rfloor\) positive choices. Use deterministic cap \(a^m\) there. On the rest use the \(O_d(\eta^{-m} a\log(2a))\) average cap just derived; since \(1+vm=m-v\), the two contributions add up to \(O_d(a^{m-v}\log(2a))\) averaged over all tuples. The same outer and divisor sums give the second displayed rate.
