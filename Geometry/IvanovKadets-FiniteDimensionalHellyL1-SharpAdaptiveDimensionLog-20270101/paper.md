# The sharp finite-dimensional no-dimensional Helly scale in \(\ell_1^n\)

Blake Stone — January 1, 2027

## 1. Result and prior scope

For a real normed space \(X\), let \(H_k(X)\) be the supremum, over finite families \(\mathcal F\) of convex sets in \(X\) such that every subfamily of at most \(k\) members has a common point in the unit ball \(B_X\), of
\[
 \inf_{x\in X}\ \max_{K\in\mathcal F}\operatorname{dist}(x,K).
\tag{1}
\]
Families with fewer than \(k\) members then have zero contribution. Equivalently, one may use the usual Helly-approximation convention of requiring intersections for exactly \(k\) members and considering families of cardinality at least \(k\). In finite dimension the uniform bound \(H_k\) itself is an admissible radius: given any eligible family, at least one set meets the unit ball, and replacement of each set by its intersection with that ball gives nonempty compact closures and an attained minimum of their maximal distance. This replacement preserves the local hypothesis and can only increase the infimum in (1).

**Theorem A.** There are absolute constants \(c,C>0\) such that, for \(n\ge2\) and \(1\le k\le n/2\),
\[
 c\,\min\!\left\{1,\sqrt{\frac{\log(1+n/k)}{k}}\right\}
 \ \le H_k(\ell_1^n)\le\
 C\,\min\!\left\{1,\sqrt{\frac{\log(1+n/k)}{k}}\right\}.
\tag{2}
\]
The same two-sided estimate holds uniformly on \(1\le k\le\theta n\) for each fixed \(0<\theta<1\), with a lower constant allowed to depend on \(\theta\). In particular the scale is constant until the combinatorial parameter grows past order \(\log n\), and then decays according to the *relative dimension* logarithm \(\log(1+n/k)\), not the absolute dimension logarithm \(\log n\). For example, for \(k\asymp n\) bounded away from \(n\), the correct order is \(n^{-1/2}\), not \(\sqrt{\log n/n}\). For every fixed \(\epsilon>0\) and \(k\le n^{1-\epsilon}\) the two logarithmic scales are comparable, so the ordinary \(\log n\) dependence is sharp in that regime, with the natural truncation by one.

For all \(1\le k\le n\) we also have the endpoint estimates
\[
 \frac1{\sqrt2}\sqrt{\frac1k-\frac1{n+1}}
 \le H_k(\ell_1^n)
 \le \min\!\left\{1,\frac{2(n+1-k)}{n+1},
 C\sqrt{\frac{\log(1+n/k)}{k}}\right\}.
\tag{3}
\]
For \(k\ge n+1\) the radius is zero, by the ordinary finite-dimensional Helly theorem with the ball included in the family. Thus \(H_n(\ell_1^n)\asymp n^{-1}\), while (2) applies away from the exact Helly threshold. We do not claim a sharp uniform order throughout the intermediate transition \(n-k=o(n)\).

**Theorem B (colorful average, all \(k\)).** Let \(H_k^{\rm col}(X)\) be the supremum of the least possible average radius \(k^{-1}\sum_{c=1}^k r_c\) over \(k\) nonempty finite color classes of convex sets, where each selection of one set from each color has a common point in \(B_X\), and some common center must be within radius \(r_c\) of every set of color \(c\). Then for all \(n\ge2\) and **all** \(k\ge1\),
\[
 H_k^{\rm col}(\ell_1^n)\asymp
 \min\!\left\{1,\sqrt{\frac{\log(1+n/k)}{k}}\right\}
\tag{3a}
\]
with absolute constants. Unlike the ordinary Helly radius, this stronger average-over-colors quantity has no exact cutoff at \(k=n+1\); for \(k\ge n\) it is of sharp order \(\sqrt n/k\). The proof in §7 uses a balanced selection across different color distributions rather than repeated sampling from just one.

The lower examples in (2) and the left side of (3) are already realizable by finite collections of affine halfspaces whose normal vectors have \(\ell_\infty\)-norm at most one and sum exactly to zero. Consequently the same obstructions apply to local-to-global Chebyshev regression over the \(\ell_1\) ball and to feasibility of commuting quantum measurements, with precise additive residual bounds in §6.

**Prior scope.** Grigory Ivanov, *No-dimensional results of combinatorial convexity. Dimension strikes back*, [arXiv:2602.20035](https://arxiv.org/abs/2602.20035), Problem 4.1, asked for the characterization of Banach spaces with the Helly approximation property. Ivanov's own subsequent *On Banach Spaces with the Helly Approximation Property*, [arXiv:2603.22743v2](https://arxiv.org/pdf/2603.22743v2), Theorems 1.1–1.3, completely proves that characterization via nontrivial type of the dual (equivalently nontrivial type of the space), and proves the colorful result too. We do not reassert either as new. On its printed page 3, this same paper discusses the finite-dimensional estimate
\[
 H_k(\ell_1^n)\le C\sqrt{\log n/k}
\]
and expressly conjectures its optimality. Ivanov and Vladimir Kadets, *Optimality of no-dimensional bounds in Banach spaces*, [arXiv:2607.04093](https://arxiv.org/pdf/2607.04093), establish the sharp infinite-dimensional exponent at the supremal dual type via the Maurey–Pisier theorem, and in their final finite-dimensional discussion give an \(\ell_1^n\) obstruction of constant order when \(k\) is comparable to \(\log n\). This earlier logarithmic threshold is credited. The new conclusion here is the matched **full relative-dimension scale (2)** throughout the long region away from the exact Helly threshold, not merely a fixed positive obstruction at its logarithmic beginning.

The adaptive upper approximation ingredient itself is not new: Victor Reis and Thomas Rothvoss, *Approximate Carathéodory bounds via Discrepancy Theory*, [arXiv:2207.03614v2](https://arxiv.org/pdf/2207.03614v2), Corollary 5, already prove the equal-weight approximate Carathéodory bound with the logarithm \(\log(2m/k)\) in the \(\ell_\infty^m\) ball. We apply it, with an extra coordinate recording the dual support values, to the Helly problem. The argument below also records the short deduction of this approximation bound from Spencer's discrepancy theorem, for clarity, not as a new approximation theorem. The other central ingredient is a matching sparse-combination obstruction based on genuinely arbitrary positive coefficients, not just sign vectors or equal-weight samples.

## 2. Two elementary dual reductions

Work first in finite-dimensional \(X\). Replace the family by the compact convex nonempty sets
\[
 L_i=\overline{K_i\cap B_X},\qquad i=1,\ldots,M.
\]
It suffices to bound the attained minimum
\[
 r=\min_{x\in X}\max_i\operatorname{dist}(x,L_i).
\tag{4}
\]
Existence follows from continuity and coercivity, since all \(L_i\subseteq B_X\). Each \(k\)-member intersection of the \(L_i\) meets \(B_X\).

On the product \(X^M\) use the maximum of the factor norms, with dual norm the sum of the factor dual norms. Let \(D=\{(x,\ldots,x):x\in X\}\) be the diagonal subspace. Equation (4) equals the distance from the compact convex product \(\prod_iL_i\) to \(D\). For \(r>0\), apply finite-dimensional convex separation in the quotient \(X^M/D\) to its compact convex image and the open radius-\(r\) ball. The quotient norm is the induced distance to \(D\), and the dual of the quotient is the annihilator of \(D\). Therefore there are \(g_i\in X^*\) with
\[
 \sum_i g_i=0,\qquad \sum_i\|g_i\|_*=1,\qquad
 \sum_i\inf_{x\in L_i}g_i(x)\ge r .
\tag{5}
\]
This is just the supporting functional of the distance problem, with its sign chosen so the compact product lies above the separating level. The inequality is actually equality, by testing a minimizing diagonal and closest product points, but we only need the displayed inequality. The case \(r=0\) needs no bound.

Discard \(g_i=0\). Put \(\omega_i=\|g_i\|_*\), \(f_i=g_i/\omega_i\), and \(a_i=\inf_{L_i} f_i\). Then
\[
 \|f_i\|_*=1,\quad -1\le a_i\le1,\quad
 \sum_i\omega_i=1,\quad \sum_i\omega_i f_i=0,\quad
 A:=\sum_i\omega_i a_i\ge r .
\tag{6}
\]
For any probability vector \((t_i)\) supported on at most \(k\) of these indices, take a common point of the corresponding original \(K_i\) in \(B_X\), and hence a common point of the \(L_i\). Evaluating the corresponding support inequalities at this point yields
\[
 \sum_i t_i a_i\ \le\left\|\sum_i t_i f_i\right\|_* .
\tag{7}
\]
The indices may repeat in an equal-weight average; their distinct support still has size at most \(k\).

This gives a useful upper principle: any sparse convex combination of the points \((f_i,a_i)\) approximating \((0,A)\) with maximum-norm error \(\eta\) (where the first factor is the norm on \(X^*\)) must satisfy
\[
 r\le A\le 2\eta.
\tag{8}
\]
Indeed the scalar coordinate is at least \(A-\eta\), whereas (7) bounds it above by \(\eta\). Notice the scalar support coordinate is essential; approximating only the zero-mean functional coordinate would not preserve its positive witness value. Restricting to \(B_X\) first made this extra coordinate uniformly bounded.

Conversely, suppose given \(f_1,\ldots,f_M\in B_{X^*}\) with \(0\) in their convex hull, and
\[
 \left\|\sum_i t_i f_i\right\|_*\ge \alpha>0
 \quad\text{for every probability vector supported on at most \(k\) indices}.
\tag{9}
\]
For each \(i\) define the closed halfspace
\[
 K_i=\{x\in X:f_i(x)\ge\alpha\}.
\tag{10}
\]
For a fixed subset \(J\) of size at most \(k\), the compact convex hull of \(\{f_i:i\in J\}\) has distance at least \(\alpha\) from zero. Separation from the open dual ball of radius \(\alpha\) gives a supporting \(x_J\in B_X\) with \(f_i(x_J)\ge\alpha\) for every \(i\in J\) (here finite dimension identifies \(X^{**}\) with \(X\)). Thus the family in (10) satisfies the local hypothesis exactly.

For any \(x\in X\), at least one \(f_i(x)\le0\), because \(0\) is a convex combination of the \(f_i\). For such an index, every \(y\in K_i\) has \(\|x-y\|\ge f_i(y-x)\ge\alpha\), using \(\|f_i\|_*\le1\). Therefore
\[
 H_k(X)\ge\alpha .
\tag{11}
\]
In particular the construction transfers arbitrary-positive-weight approximate Carathéodory *lower* bounds to Helly lower bounds, even for halfspaces and without restricting the global candidate point to the unit ball.

## 3. Adaptive upper bound

For \(X=\ell_1^n\) the points \((f_i,a_i)\) in (6) lie in \(B_{\ell_\infty^{n+1}}\), and \((0,A)\) is in their convex hull. The Reis–Rothvoss Corollary 5, with \(p=\infty\) and \(m=n+1\), gives an average of exactly \(k\) points (repetition allowed), whose error in this maximum norm is bounded by
\[
 \eta\le C\sqrt{\frac{\log(2(n+1)/k)}{k}},
 \qquad 1\le k\le n .
\tag{12}
\]
We recall the direct discrepancy argument, which also explains why the *relative dimension* logarithm appears. By the Spencer signing theorem, for any \(m\times N\) matrix with entries in \([-1,1]\), there are signs whose signed row sums have magnitude at most
\[
 D(N,m)\le C_0\sqrt{N\log(2+m/N)}.
\tag{13}
\]
For \(N\le m\) this is the standard rectangular Spencer bound (equivalently use partial coloring). For \(N>m\), first move in the kernel of the row matrix in the \(N\)-cube, starting at its center, until at most \(m\) coordinates remain fractional; these can be rounded with error \(O(\sqrt m)\) by linear discrepancy, in turn bounded by hereditary discrepancy. For completeness, the latter elementary rounding implication follows by dyadic approximation of every fractional coordinate: at each binary precision round the coordinates with odd numerators up or down, with the signs chosen by the discrepancy bound for that submatrix. The error at that step is bounded by the discrepancy times the dyadic step. Their sum is at most a constant times the maximum hereditary discrepancy. For submatrices with at most \(m\) columns, this maximum is \(O(\sqrt m)\) by the rectangular bound. Taking limits of the initial dyadic approximations proves the real-coordinate rounding statement. Thus (13) holds in the large-column regime as well.

Apply (13) to the columns of any even-size multiset of points in \(B_{\ell_\infty^{n+1}}\), and include one extra row all of whose entries are one. The discrepancy bounds the imbalance of the two numbers of signs by \(D=D(N,n+2)\). By parity, flipping at most \(D/2\) signs of the more numerous sign makes both numbers exactly \(N/2\); the change in each original signed sum has magnitude at most \(D\). The average of the first half thus differs from the whole average by at most \(2D/N\) in \(\ell_\infty\). Approximating the desired convex combination arbitrarily closely by an empirical multiset of size \(2^L k\) and repeating this balanced halving until exactly \(k\) remain gives total difference at most
\[
 C_1\sum_{j=1}^{L}
 \sqrt{\frac{\log(2+(n+2)/(2^j k))}{2^j k}}
 \le C_2\sqrt{\frac{\log(2+(n+2)/k)}{k}} .
\tag{14}
\]
The sum is bounded by a geometric series because its logarithms are no larger than the final logarithm. The empirical approximation error tends to zero as \(L\to\infty\); there are only finitely many candidate \(k\)-term averages, giving one with the claimed limiting bound. For \(k\le n\) (14) is equivalent up to an absolute factor to (12). This is the stated prior approximate Carathéodory theorem in the case needed here.

From (8), (12) and \(\log(2(n+1)/k)\le C_3\log(1+n/k)\) for \(1\le k\le n\), we obtain the upper bound in (2). The truncation by one follows simply because every member of the family meets the unit ball, so the point \(x=0\) is at distance at most one from every member.

Here is an additional upper estimate particularly near the exact Helly threshold. Among probability vectors \(\omega'_i\) subject to \(\sum_i\omega'_i f_i=0\) maximize \(\sum_i\omega'_i a_i\). The feasible simplex slice is nonempty by (6), compact, and a maximizing vertex has at most \(n+1\) positive coordinates by elementary linear programming (the equality matrix has at most \(n+1\) rows). Equivalently, a point with more positive coordinates admits a nonzero feasible line through it, so cannot be a vertex. Write \(M'\le n+1\) for the number selected and \(A'\ge A\ge r\) for its scalar value. If \(M'\le k\), (7) gives \(A'\le0\), so \(r=0\). Otherwise retain the \(k\) largest masses and discard a total mass \(u\le(M'-k)/M'\). Renormalize the retained masses by \(1-u\). Their functional norm is at most \(u/(1-u)\), since all the functionals have norm at most one and their full weighted sum was zero. Their scalar value is at least \((A'-u)/(1-u)\), since every discarded value is at most one. Equation (7) then gives \(A'\le2u\), and
\[
 r\le 2\frac{M'-k}{M'}
 \le\frac{2(n+1-k)}{n+1}.
\tag{15}
\]
This is the second upper estimate in (3). If \(k\ge n+1\), the same support argument gives \(r=0\), in agreement with the exact Helly theorem.

## 4. Matching lower bound by uniform sparse-coefficient obstruction

We prove the following finite-dimensional construction: there are absolute \(c_0>0,C_0>1\) such that whenever \(n\ge C_0k\ge C_0\), there are \(M=2k\) points \(f_i\in B_{\ell_\infty^n}\) with \(\sum_i f_i=0\) and
\[
 \left\|\sum_{i=1}^M t_i f_i\right\|_\infty
 \ge c_0\min\!\left\{1,\sqrt{\frac{\log(1+n/k)}{k}}\right\}
\tag{16}
\]
for every probability vector supported on at most \(k\) indices. The continuum of all coefficient choices is important: a lower bound merely for equal averaging or sign vectors does not imply this assertion.

We will use the elementary uniform binomial lower tail
\[
 \mathbb P\left\{\sum_{\ell=1}^k\varepsilon_\ell\ge4k t\right\}
 \ge c_1\exp(-C_1 k t^2),\qquad 0<t\le1/16,
\tag{17}
\]
where the \(\varepsilon_\ell\) are independent uniform signs and \(c_1,C_1\) are absolute. Here and below constants can be enlarged or decreased without changing the estimates. To see (17), for \(k\) sufficiently large choose all integers of the appropriate parity between \(4kt+\sqrt k/2\) and \(4kt+\sqrt k\); there are at least \(c\sqrt k\) such integers, and they lie in \([0,k/2]\). For any such integer \(s\), the binomial mass
\[
 2^{-k}\binom{k}{(k+s)/2}\ge c k^{-1/2}\exp(-Cs^2/k)
\]
follows from the standard factorial bounds (or Stirling's inequalities), since the success fraction \((1+s/k)/2\) lies in \([1/2,3/4]\) and its entropy deficit from \(1/2\) is at most \(C(s/k)^2\) by Taylor's theorem on that compact interval. The displayed range of \(s\) has \(s^2/k\le C'(kt^2+1)\). Summing the masses gives (17). The finitely many smaller \(k\) are covered by decreasing \(c_1\), since the all-positive signs have strictly larger sum than \(4kt\) and probability \(2^{-k}\).

Let \(R\) be one uniform random row in \(\{-1,1\}^{M}\), and let \(w=(w_i)\) be any \(k\)-supported probability vector. With \(\bar e=(1/M,\ldots,1/M)\), set \(v=w-\bar e\). At least \(k\) indices have \(v_i=-1/(2k)\); choose one set \(J\) of exactly \(k\) such indices. Decompose
\[
 R\cdot v=T+S,\qquad T=-\frac1{2k}\sum_{j\in J}R_j ,
\]
with \(S\) the sum over the other indices. Conditional on \(S\), the random variable \(T\) is symmetric and independent of it. If \(S\ge0\), the event \(T\ge2t\) implies \(|T+S|\ge2t\); if \(S<0\), the event \(T\le-2t\) has the same implication. Hence (17) yields a uniform estimate independent of the coefficients \(w\):
\[
 \mathbb P\{|R\cdot(w-\bar e)|\ge2t\}
 \ge p(t,k):=c_1e^{-C_1kt^2}.
\tag{18}
\]
This estimate remains valid when some of the selected nonzero coefficients tend to zero.

Next we simultaneously hit all of these probability-\(p\) events using \(n\) independent rows. We include a short proof of the required finite-dimensional range-space bound. For every \(w\), the set of rows
\[
 E_w=\{R:|R\cdot(w-\bar e)|\ge2t\}
\]
is a union of two affine halfspaces in \(\mathbb R^M\). On any ordered list of \(N\) points, affine halfspaces have at most \(\sum_{j=0}^{M+1}\binom{N}{j}\) possible traces by the usual VC dimension \(M+1\) and the Sauer counting lemma. This applies also to coincident points and closed halfspaces. A union of two halfspaces has at most the square of this many traces; for \(N\ge M+1\) this is at most \((eN/(M+1))^{2(M+1)}\).

Suppose the first independent sample of \(n\) rows misses at least one of the sets \(E_w\) of probability at least \(p=p(t,k)\). Conditional on this sample, choose any one missed set; there are only finitely many distinct subsets of the finite sign cube, so no measurability issue arises. A second independent sample of \(n\) rows has at least \(pn/2\) points in the missed set with probability at least \(1/2\), provided \(pn\ge 8\), by the elementary binomial variance estimate or Chernoff inequality (enlarging the numerical condition if necessary). It follows that the first-sample failure probability is at most twice the probability that some set misses the first sample and contains at least \(pn/2\) points of the second.

Condition on the pooled multiset of \(2n\) rows, regarding their positions as distinguished, and form the first \(n\) by a uniformly random size-\(n\) subset of the positions (by exchangeability, the same sampling law). For any fixed trace of size \(q\ge pn/2\) the probability that no position in it belongs to the first half is zero if \(q>n\), and otherwise
\[
 \frac{\binom{2n-q}{n}}{\binom{2n}{n}}
 \le\left(1-\frac{q}{2n}\right)^n
 \le e^{-q/2}\le e^{-pn/4}.
\]
There are at most \((2en/(M+1))^{2(M+1)}\) traces, for \(2n\ge M+1\). A union bound, followed by removal of the conditioning, proves that the probability of any missed \(E_w\) is at most
\[
 2\,\exp\left\{2(M+1)\log\frac{2en}{M+1}-\frac{pn}{4}\right\}.
\tag{19}
\]
In particular some \(n\)-tuple of rows hits every such \(E_w\) whenever \(pn\ge C M\log(en/M)\) for a sufficiently large absolute constant. The bound (19) is the reason no extraneous \(\log k\) loss from a coefficient net is needed.

Set \(h=n/k\), and take
\[
 t=b\min\{1,\sqrt{\log(1+h)/k}\},
\tag{20}
\]
where \(b>0\) is sufficiently small that \(t\le1/16\) and \(C_1 b^2\le1/4\). Then \(kt^2\le b^2\log(1+h)\), so \(p(t,k)\ge c_1(1+h)^{-1/4}\). Consequently
\[
 \frac{pn}{k}\ge c_1h(1+h)^{-1/4}.
\]
This quantity exceeds every fixed constant multiple of \(\log(eh)\) for all sufficiently large \(h\), uniformly in \(k\). Since \(M=2k\), increasing \(C_0\) once ensures that (19) is strictly less than one and all the earlier conditions hold whenever \(h\ge C_0\). Fix one successful matrix \(T\) of \(n\) sign rows.

Define \(f_i\in\mathbb R^n\) as half the \(i\)-th column of \(T\) minus half its average column:
\[
 f_i=\tfrac12 T(e_i-\bar e).
\tag{21}
\]
Coordinatewise \(|f_{i,j}|\le1\), and \(\sum_i f_i=0\). For every admissible \(w\), some row from the successful sample gives \(|R\cdot(w-\bar e)|\ge2t\), whence
\[
 \left\|\sum_i w_i f_i\right\|_\infty
 =\tfrac12\|T(w-\bar e)\|_\infty\ge t .
\]
This proves (16), including arbitrary real probability weights. Applying the exact halfspace construction (9)–(11) with \(\alpha=t\) proves the desired lower Helly estimate for \(n/k\ge C_0\).

## 5. The proportional-dimensional and exact-threshold lower bounds

To cover every remaining range bounded away from \(k=n+1\), we use a deterministic finite construction. Set \(M=n+1\), and let \(Q\) be a real \(n\times M\) matrix whose rows form an orthonormal basis of the mean-zero subspace of \(\mathbb R^M\), with all entries bounded by \(\sqrt{2/M}\). Such a basis is explicitly given by the nonconstant real Fourier modes of the cyclic group with \(M\) elements: for each non-paired frequency use the usual normalized sine and cosine pair, and when \(M\) is even include the normalized alternating sign mode. Orthogonality follows from the finite geometric sum of roots of unity.

Let \(T=\sqrt{M/2}\,Q\). Its entries have modulus at most one, and the sum of its columns is zero. For every \(v\) of coordinate sum zero, Parseval gives
\[
 \|Tv\|_\infty\ge n^{-1/2}\|Tv\|_2
 =\sqrt{\frac{M}{2n}}\,\|v\|_2\ge 2^{-1/2}\|v\|_2 .
\tag{22}
\]
Use the \(M\) columns \(f_i\) of \(T\) as the dual points. If \(w\) is any probability vector supported on at most \(k\) indices, \(v=w-\bar e\) has sum zero and
\[
 \|v\|_2^2=\sum_i w_i^2-\frac1M
 \ge\frac1k-\frac1M
\]
by Cauchy–Schwarz on its support. Since \(T\bar e=0\), (22) gives (9) with
\[
 \alpha=2^{-1/2}\sqrt{1/k-1/(n+1)} .
\tag{23}
\]
This proves the left side of (3) for all \(1\le k\le n\). It is of order \(k^{-1/2}\) whenever \(k\le\theta n\) for a fixed \(\theta<1\). If also \(n/k<C_0\), this is at least a fixed constant (depending on \(\theta\)) times the right side of (16), because \(\log(1+n/k)\le\log(1+C_0)\). The random-row bound of §4 and this Fourier construction together prove all lower estimates in (2). For \(k=n\), (23) and (15) give
\[
 \frac1{\sqrt{2n(n+1)}}\le H_n(\ell_1^n)\le\frac2{n+1}.
\]
This verifies the claimed endpoint order. For \(k\ge n+1\) (15) proves zero.

The last estimates intentionally leave a possible gap when \(1\ll n+1-k\ll n\). Neither the logarithmic lower construction with \(2k\) columns nor (23) proves the precise scale in that whole threshold window; no such assertion is needed for the sharp relative-dimension rate (2).

## 6. Local-to-global regression and commuting quantum constraints

Here we formulate concrete consequences using exactly the normal vectors constructed in §§4–5. Define the worst possible additive residual gap for \(\ell_1^n\) regression to be the supremum over finite systems of slabs \(|f_i(x)-b_i|\le t\) with \(\|f_i\|_\infty\le1\), common tolerance \(t\ge0\), such that each subsystem of at most \(k\) slabs is feasible in \(B_{\ell_1^n}\), of
\[
 \inf_{x\in\mathbb R^n}\ \max_i |f_i(x)-b_i|-t .
\tag{24}
\]
Equivalently one may restrict to systems for which this gap is positive. An unrestricted global candidate is allowed, making the lower bound more robust. If the global candidate is required in the unit ball, the same upper below is not claimed without explicitly using the ball-constrained version; see the next paragraph.

For the upper estimate, apply the Helly upper proof to the slab sets truncated by the unit ball. This gives a point \(x\in\mathbb R^n\) at distance at most \(H\) from every truncated slab, where \(H\) is the upper bound in (2) or (3). Each \(f_i\) is one-Lipschitz in \(\ell_1\), so its residual at \(x\) is at most \(t+H\). Furthermore, since every truncated slab lies inside \(B_{\ell_1^n}\), \(\operatorname{dist}(x,B_{\ell_1^n})\le H\). Replacing \(x\) by \(x/\max(1,\|x\|_1)\) moves it by at most \(H\) in \(\ell_1\), and gives a point in the ball with residuals at most \(t+2H\). These estimates use compact closures and the continuous residuals; no nonattainment issue occurs.

For the lower estimate, let \(f_i\) be the columns from either preceding construction, with zero sum, and take \(\alpha\) as in (16) or (23). For every local subset of size at most \(k\), (9) provides \(x_J\in B_{\ell_1^n}\) with \(f_i(x_J)\ge\alpha\) on its indices. As also \(f_i(x_J)\le1\), setting all targets and tolerances to
\[
 b_i=b=\frac{1+\alpha}{2},\qquad
 t=\frac{1-\alpha}{2}
\tag{25}
\]
makes the local slabs exactly feasible in the ball: they ask that \(\alpha\le f_i(x)\le1\). But every global \(x\), even outside the ball, has some \(f_i(x)\le0\), since \(\sum_i f_i=0\). For that index, \(|f_i(x)-b|\ge b=t+\alpha\). Thus the optimal additive gap is at least \(\alpha\). Formula (2) therefore also yields the sharp worst-case order for (24) throughout \(k\le n/2\), and with constants depending on \(\theta\) throughout \(k\le\theta n\). The same order holds for the ball-restricted global optimum, by the upper factor-two radial correction. This answers the dimensional sharpness issue for the \(\ell_1\)-Chebyshev-regression application in Ivanov's original survey, rather than just giving a lower example for abstract convex sets.

The same lower examples give a quantum measurement obstruction which already occurs for commuting observables. Work in Hilbert dimension \(D=2n\) and for each \(f_i=(f_{i,1},\ldots,f_{i,n})\) set
\[
 A_i=\operatorname{diag}(f_{i,1},\ldots,f_{i,n},
                         -f_{i,1},\ldots,-f_{i,n}).
\]
Then the \(A_i\) are real diagonal Hermitian, \(\|A_i\|_{\rm op}\le1\), and \(\sum_iA_i=0\). Each \(x\in B_{\ell_1^n}\) is represented by a diagonal density matrix \(\rho_x\) with its first \(n\) masses \(x_j^+\), second \(n\) masses \(x_j^-\), and the remaining probability mass \(1-\|x\|_1\) split equally between one opposite pair. This prescription has nonnegative diagonal entries, trace one, and exactly \(\operatorname{Tr}(A_i\rho_x)=f_i(x)\) for every \(i\). Thus each local subsystem of
\[
 |\operatorname{Tr}(A_i\rho)-b|\le t
\]
with (25) is feasible in density matrices. For every global density matrix, diagonal or not, some expectation is nonpositive because the observables sum to zero. Its residual is at least \(t+\alpha\). The positive semidefinite requirement and possible off-diagonal entries do not mitigate this obstruction.

Conversely, for any commuting Hermitian system in dimension \(D\) choose the common eigenbasis of the observables. The vector of diagonal entries of any density matrix is a probability vector in \(\mathbb R^D\), and all probability vectors are realized as diagonal densities. The constraints are precisely slabs on that simplex, and their coordinate functional norms are bounded by the operator norm bound of the observables. Apply the Helly upper proof to the truncated slab sets inside the probability simplex, itself a subset of \(B_{\ell_1^D}\). The global center found is within \(H\) of the simplex because it is within \(H\) of each truncated set. Choose a closest point of the simplex (compactness) and move to it, increasing each residual by at most \(H\). We obtain a valid density with all residuals at most \(t+2H\). In particular (2) determines the sharp commuting order away from the exact Helly threshold, e.g. for \(k\le D/4\) using the lower construction with \(n=\lfloor D/2\rfloor\) (pad by zero observables in one additional coordinate if \(D\) is odd only with care: an extra coordinate could null expectations, but still enforces a nonpositive expectation, so the lower obstruction persists and the same local witnesses embed). More generally for \(k\le\theta D\) with fixed \(\theta<1/2\) the same proof applies, adjusting constants. No adaptive upper for arbitrary noncommuting Hermitian measurements is asserted here; the commuting proof reduces to vectors, whereas matrix discrepancy would be a separate issue.


## 7. Sharp colorful average radii for all combinatorial parameters

We use exactly the average-of-radii colorful convention of Ivanov arXiv:2603.22743v2, Theorem 1.2. There are \(k\) nonempty finite families \(\mathcal F_c\), \(c=1,\ldots,k\), and every rainbow choice has a common point in \(B_X\). A candidate center \(x\in X\) has required color radii \(\max_{K\in\mathcal F_c}\operatorname{dist}(x,K)\), so the quantity to minimize is their average. As before, replace each member by the compact convex closure of its intersection with \(B_X\). Every rainbow intersection remains nonempty, and the resulting average objective has an attained minimum \(r\), which is an upper bound for the original one.

### 7.1. The dual colorful support values

Index the truncated sets by \((c,i)\), so \(L_{ci}\) denotes the \(i\)-th set of color \(c\). On the product of all these copies of \(X\) introduce the norm
\[
 \|u\|_{\rm col}=\frac1k\sum_{c=1}^k
     \max_i\|u_{ci}\|.
\]
Its dual norm is \(k\max_c\sum_i\|g_{ci}\|_*\): this follows first from the duality of the finite maximum norm and finite sum norm within a color, then of the finite sum norm and maximum norm across colors. Again \(r\) is the distance of the compact product \(\prod_{c,i}L_{ci}\) to the diagonal. The same quotient separation as in (5), when \(r>0\), gives
\[
 \sum_{c,i}g_{ci}=0,\qquad
 \sum_i\|g_{ci}\|_*\le\frac1k\quad(1\le c\le k),\qquad
 \sum_{c,i}\inf_{L_{ci}}g_{ci}\ge r .
\tag{26}
\]
For nonzero \(g_{ci}\) put \(f_{ci}=g_{ci}/\|g_{ci}\|_*\) and \(a_{ci}=\inf_{L_{ci}}f_{ci}\). On each color separately take the probability distribution of the points \((f_{ci},a_{ci})\) with their masses \(k\|g_{ci}\|_*\). Add one dummy point \((0,0)\) of mass \(1-k\sum_i\|g_{ci}\|_*\), which is nonnegative. Points with zero mass can be discarded. These are distributions in the unit maximum-norm ball of \(X^*\times\mathbb R\). Denote their means by \(z_c\). By (26),
\[
 \frac1k\sum_{c=1}^k z_c=(0,A),\qquad A\ge r.
\tag{27}
\]
For every selection of one point \((f_c,a_c)\) from each color distribution, fill in an arbitrary actual set from each color for which the chosen point is dummy. There is then a rainbow collection of actual sets with a common \(x\in B_X\); the actual chosen support inequalities give \(f_c(x)\ge a_c\), while the dummy inequality is \(0\ge0\). Thus
\[
 \frac1k\sum_c a_c\le
 \left\|\frac1k\sum_c f_c\right\|_* .
\tag{28}
\]
Consequently, as in (8), if there is one selection per color whose average approximates (27) within maximum-norm error \(\eta\), then \(r\le2\eta\). The dummy masses preserve the exact equal-color averaging without requiring the separator to have maximal dual mass in every color.

### 7.2. Relative-dimension discrepancy for one choice per color

For \(X=\ell_1^n\) each of these distributions is in \(B_{\ell_\infty^{n+1}}\). We prove a colored form of the same discrepancy-halving bound, keeping exactly one choice per color at the end. This selection argument uses the classical Spencer bound as did §3. Start with independent empirical approximations of each finite distribution by multisets of exactly \(2^L\) points, with mean errors tending to zero as \(L\to\infty\). At a step each color has the same even size \(P\). Pair the points arbitrarily *within each color*, and choose one from every pair. If \(v_{c,j},v'_{c,j}\) are a pair and \(\epsilon_{c,j}=\pm1\) is its choice sign, the change of the combined average over all colors, from \(kP\) points to \(kP/2\) points, is precisely
\[
 \frac1{kP}\sum_{c,j}\epsilon_{c,j}(v_{c,j}-v'_{c,j}).
\tag{29}
\]
There are \(N=kP/2\) pairs, and each difference vector lies in \(2B_{\ell_\infty^{n+1}}\). Apply Spencer discrepancy to all their half-differences simultaneously. The choices in (29) preserve the exact halving count separately in each color, without a balancing row. When \(N\le n+1\), the possible error norm in (29) is at most \(C\sqrt{N\log(2+(n+1)/N)}/N\). When \(N>n+1\), use the stronger large-column estimate \(O(\sqrt{n+1})\) for the signed sum following (13), so that the average error is at most \(C\sqrt{n+1}/N\). These two bounds together are at most
\[
 C\sqrt{\frac{\log(1+(n+1)/N)}{N}}
\tag{30}
\]
throughout: for \(N>n+1\), use \(\log(1+x)\ge x/2\) for \(0\le x\le1\); otherwise the two logarithms are comparable.

Repeat until \(P=1\), leaving exactly one point of each color. The \(N\)'s are \(k,2k,\ldots,2^{L-1}k\). Summing (30) yields
\[
 \eta\le C\sum_{j=0}^{L-1}
 \sqrt{\frac{\log(1+(n+1)/(2^jk))}{2^jk}}
 \le C'\sqrt{\frac{\log(1+(n+1)/k)}{k}} .
\tag{31}
\]
The last inequality is again the geometric sum after bounding all logarithms by their \(j=0\) value. Taking \(L\to\infty\), the finite set of possible one-per-color selections ensures the existence of one attaining this limiting estimate from the exact mean (27). Equations (27)–(28) give \(r\le2\eta\). The trivial radius one follows from the point zero and the fact that every actual set meets \(B_X\), and \(\log(1+(n+1)/k)\le C\log(1+n/k)\) for all \(n\ge2,k\ge1\). Hence the upper bound of (3a) holds uniformly for every positive integer \(k\), without a restriction relative to \(n\).

### 7.3. Matching colorful examples

If \(1\le k\le n/2\), let every color class be a copy of a single hard ordinary Helly family from §§4–5. Every rainbow choice contains at most \(k\) distinct sets and is therefore locally feasible; the average of the required color radii is exactly the ordinary maximal required radius of that single family. The lower bound of (2) applies.

If \(k>n/2\), take \(\ell=\lfloor n/2\rfloor\) hard colors, all copies of a hard ordinary family for \(\ell\)-local intersections, and make each remaining color the singleton family consisting of \(X\) itself. Every rainbow collection imposes at most \(\ell\) distinct actual hard constraints, and hence meets \(B_X\). The last colors have radius zero at every \(x\); the average required radius from the hard colors is at least
\[
 \frac{\ell}{k}\,c\min\{1,\sqrt{\log(1+n/\ell)/\ell}\}
 \ge c'\frac{\sqrt n}{k},
\tag{32}
\]
including \(n=2,3\) after an absolute constant adjustment since \(\ell\ge n/3\) for \(n\ge2\). For \(k>n/2\), \(\sqrt n/k\) is comparable to \(\sqrt{\log(1+n/k)/k}\) since \(0<n/k<2\). This proves the remaining lower bound of (3a) and completes Theorem B. There is no contradiction with the classical colorful Helly theorem, which guarantees some color of radius zero under appropriate hypotheses, not that the average of all the radii is zero. In fact the inactive colors in (32) already have radius zero.

## 8. Literature and exact boundary of the result

The full qualitative Banach-space characterization is Ivanov's Theorem 1.3, not the present theorem. The infinite-dimensional type exponents are Ivanov–Kadets's results. Their finite-dimensional obstruction proves the necessity of a logarithmic term in general at \(k\) comparable to \(\log n\), while our matched estimate (2) identifies the entire relative-dimension dependence in the much wider range. The upper adaptive approximate Carathéodory rate itself is Reis–Rothvoss Corollary 5; the passage by (5)–(8) uses the extra bounded support coordinate. The lower construction uses the classical binomial mass estimate, the standard Sauer trace count and an explicit double-sampling proof of the elementary epsilon-net principle. Its sign-row input is closely related to classical discrepancy and to the random-sign anti-concentration mechanism of Mirrokni, Paes Leme, Vladu and Wong, *Tight Bounds for Approximate Carathéodory and Beyond*, ICML 2017, but here the uniform lower bound concerns arbitrary convex weights and the range \(\log(1+n/k)\), and is turned into an exact local feasibility obstruction by (9)–(11). We claim neither a first discrepancy theorem nor a first approximate Carathéodory estimate.

Direct current searches under Ivanov's exact sources, finite-dimensional Helly approximation, relative-dimension logarithms and discrepancy found these antecedents but no exact adaptive Helly statement (2), the sharp colorful average scale (3a) for all (k), or the regression/commuting feasibility transfer with a matching lower throughout the respective regimes. Own exact source and broader theorem searches were negative apart from unrelated Helly work. The exact scope is dimension \(n\) with \(k\) bounded away from the classical threshold \(n+1\), the endpoint \(k=n\) itself and the rigorous bounds (3) in the remaining window. This is not a claim that the simple \(\sqrt{\log n/k}\) upper is sharp uniformly all the way to \(k=n\), nor a solution of the noncommuting matrix discrepancy question.

