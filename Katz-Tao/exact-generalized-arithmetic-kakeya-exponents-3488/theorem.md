# Exact cube exponents and two extremal phenomena for generalized arithmetic Kakeya

**Abstract.** For \(k\) affinely spanning rational directions in dimension \(d\), we prove the lower bound \(dk/(k-1)\) for the generalized arithmetic Kakeya exponent. It matches Pohoata–Zakharov's cube upper bound in every dimension. Equality is preserved by Cartesian products, giving exact exponents for products of simplices and additional circuit configurations. Among four points spanning the plane, exactly parallelograms attain the minimum \(8/3\). At the other endpoint, the exponent is \(d+1\) precisely when the augmented row matroid is disconnected. For a single full circuit, we bound the gap to \(d+1\) above and below at the same logarithmic order in its coefficient height.

## 1. Formulation and statements

Let \(R\subset\mathbb Q^d\) consist of \(k\) distinct points affinely spanning \(\mathbb Q^d\), \(d\ge1\). For an arbitrary finitely supported jointly distributed scalar \(X\) and \(d\)-vector \(Y\) over \(\mathbb Q\), put
\[
 L_r=X+r\cdot Y,\quad h_r=H(L_r),\quad M=\max_{r\in R}h_r,\quad
 U=H(Y),\quad V=H(X\mid Y),\quad J=U+V .
\]
All logarithms are natural. Following [Pohoata–Zakharov, (3)][PZ], let \(\beta(R)\) be the least exponent \(\beta\) such that \(U\le\beta M\) for every such law. This agrees with their integer-variable convention by clearing denominators. An invertible rational affine change of \(R\) does not affect the exponent: the linear part changes \(Y\) invertibly and the translation is absorbed into \(X\).

The **rows** are \((1,r)\). Since they span in dimension \(d+1\), any basis of rows determines \((X,Y)\), whence \(\beta(R)\le d+1\). Call the rows disconnected if they admit a partition into two nonempty parts whose linear spans form a direct sum. This is matroid disconnectedness.

**Theorem 1 (lower endpoint).** For all \(R\) as above,
\[
 \boxed{\displaystyle \frac{dk}{k-1}\ \le\ \beta(R)\ \le\ d+1.} \tag{1}
\]
Equality at the lower endpoint is preserved by Cartesian products. It holds for simplices, for all rational affine images of cubes by invertible maps, and for the circuit family in §3. In particular,
\[
 \boxed{\displaystyle
 \beta(\{0,1\}^d)=\frac{d\,2^d}{2^d-1}.} \tag{2}
\]
For \(d=2,k=4\), the lower endpoint \(8/3\) is attained **only** by parallelograms.

**Theorem 2 (upper endpoint).** One has \(\beta(R)=d+1\) if and only if the rows are disconnected.

Call \(R\) a **full circuit** when \(k=d+2\) and any \(d+1\) rows are independent. Then its unique primitive relation, up to sign, is
\[
 \sum_{i=1}^k c_i(1,r_i)=0,\qquad
 c\in\mathbb Z^k,\quad \gcd_i c_i=1,\quad c_i\ne0\text{ for all }i .
\]
For such a circuit,
\[
 \boxed{\displaystyle
 \beta(R)\ \ge\ d+1-
 \frac{\log\!\big(k((k-1)/k)^{k-1}\big)}
      {\log\!\big(\|c\|_2^2(k-1)/k\big)},\qquad
 d+1-\beta(R)\ \asymp_d\ \frac{1}{\log(2+\|c\|_2)} .} \tag{3}
\]
In particular for fixed \(d\) only finitely many full circuits up to rational affine equivalence can attain the lower endpoint in (1).

**Sources and scope.** [Pohoata–Zakharov, Theorem 2][PZ] already give the upper bound in (2) and suggest further investigation of exponents for general direction sets. We match that upper bound and give a product argument that also yields it independently. The homogeneous transfer used below is [the rank-envelope theorem, Theorem 2 and (6)][R], extending [Pohoata–Zakharov, Theorem 1][PZ]. The upper-gap argument uses [Tao, Example 1.2 and Theorem 1.3(i)][T] for three scalar tests, not the continuous-limit formula in that paper. References checked December 17, 2026. We do not claim a classification of all lower-endpoint configurations in every dimension, or an exact value for each nonminimizing four-point configuration.

## 2. Anchored blocks and balancing

The homogeneous transfer gives, for \(\beta=\beta(R)\),
\[
 U+(\beta-d)V\le\beta M. \tag{4}
\]
Indeed apply [the rank-envelope theorem, (6)][R] and drop its nonnegative maximum. We will also use that universal linear entropy inequalities persist under nonnegative sums of profiles, and that (4) persists on the closed cone of finite profiles \((U,V,(h_r)_r)\) despite its maximum. To verify the latter, concatenate independent copies and encode each coordinate word by the same sufficiently large integer base after clearing common denominators. All of \(Y,(X,Y)\) and every tested scalar then retain their word entropies: the finitely many distinct digits of each rational form can be separated by taking the base large enough after scaling the form to integers. Thus sums of profiles are realized, rational mixtures follow by common scaling, and real mixtures and limits follow by continuity.

For each \(r\in R\) take \(Y\) uniform on \(\{0,\ldots,n-1\}^d\) and \(X=-r\cdot Y\). Then \(U=d\log n,\ V=h_r=0\), and for \(s\ne r\),
\[
 \log n\le h_s\le\log n+O_R(1).
\]
The lower bound follows by conditioning on all except one coordinate of nonzero coefficient; the upper follows by clearing denominators and counting an interval of length \(O_R(n)\). Divide by \(\log n\) and pass to the limit. This gives an **anchor** with \(U=d,\ V=0\), test \(r\) zero and all other test entries one. Summing all \(k\) anchors gives the lower bound in (1). For the cube this proves (2) together with [Pohoata–Zakharov, Theorem 2][PZ] and the elementary one-dimensional case \(k=2\).

In fact equality at the lower endpoint of (1) is equivalent to the following single inequality for all laws:
\[
 \boxed{\displaystyle
 \sum_{r\in R} h_r\ \ge\ V+\frac{k-1}{d}U.} \tag{5}
\]
Sufficiency follows by \(\sum h_r\le kM\) and \(V\ge0\). Conversely suppose \(\beta=dk/(k-1)\). Given any law put \(h_*=\min_r h_r\), and add \(h_r-h_*\) copies of the \(r\)-anchor in the cone for each \(r\). If \(a=\sum_r(h_r-h_*)\), the new profile has output \(U+da\), unchanged \(V\), and every test equal to \(h_*+a\). Substitution into (4) gives (5).

## 3. Products and circuit examples

For a simplex \(k=d+1\), the two endpoints coincide. Now suppose \(R_j\subset\mathbb Q^{d_j}\) satisfy (5), with cardinalities \(k_j\), for \(j=1,2\). Write \(d=d_1+d_2,\ Y=(Y_1,Y_2)\), and \(s_j=(k_j-1)/d_j\). Relabel the factors if necessary to have
\(H(Y_1)\ge(d_1/d)H(Y)\); at least one block works by subadditivity.

For each fixed \(r_2\) apply (5) to the first factor with scalar \(X+r_2\cdot Y_2\). Sum, then apply (5) for the second factor conditionally on \(Y_1\), averaging over its values. This gives
\[
 \begin{aligned}
 \sum_{r_1,r_2} H(X+r_1\cdot Y_1+r_2\cdot Y_2)
 &\ge k_2s_1 H(Y_1)+\sum_{r_2}H(X+r_2\cdot Y_2\mid Y_1)\\
 &\ge V+k_2s_1H(Y_1)+s_2H(Y_2\mid Y_1)\\
 &\ge V+\frac{k_1k_2-1}{d}H(Y).
 \end{aligned}
\]
Indeed \(s_1\ge1,\ s_2<k_2\), and \(d_1 k_2s_1+d_2s_2=k_1k_2-1\). This proves product closure.

Here is another sufficient criterion for full circuits. Suppose the indicators of all subsets \(I\subseteq\{1,\ldots,k\}\) satisfying \(\sum_{i\in I}c_i=0\) span \(c^\perp\) over \(\mathbb Q\). Then (5) holds.

To see this, put \(Z_i=c_i L_{r_i}\). These variables sum to zero and jointly have entropy \(J\). A partial sum \(Z_I\) is determined both by its own block and by the complementary block, so
\[
 H(Z_I)\le I((Z_i)_{i\in I};(Z_i)_{i\notin I})\le\sum_i h_{r_i}-J,
\]
where the middle expression denotes mutual information. For the indicated subsets these sums are functions of \(Y\) alone. The linear map \((X,Y)\mapsto Z\) is an isomorphism onto the sum-zero hyperplane, and changing \(X\) alone moves along the line of \(c\). Thus the indicated linear forms span the dual of the \(d\)-dimensional quotient by that line; the all-ones row vanishes on the hyperplane. Choose \(d\) of the partial sums determining \(Y\), giving \(U\le d(\sum_i h_{r_i}-J)\), exactly (5) when \(k=d+2\).

Examples include equal numbers of \(+1\) and \(-1\) coefficients: indicators of opposite-sign pairs already span \(c^\perp\), since a vector orthogonal to them is proportional to \(c\). For every \(d\ge2\) another example is \(c=(1,\ldots,1,-1,-(d-1))\) with \(d\) initial ones. The \(d\) opposite-sign pairs using the displayed \(-1\), together with the all-ones row, span \(c^\perp\). Any such nonzero-coefficient relation summing to zero can be realized by taking an affine basis for the first \(k-1\) points and solving for the last.

## 4. Characterizing the upper endpoint

Fix a basis of \(d+1\) rows and write the corresponding scalar variables as \(Z_1,\ldots,Z_{d+1}\). Connect \(i,j\) if some test, written as \(\sum_\ell a_\ell Z_\ell\), has \(a_i a_j\ne0\). This graph is disconnected exactly when the rows are disconnected. Indeed if the graph splits, every row uses only basis elements from one component. Conversely in a direct-sum partition the chosen basis must contain a basis of each summand, and there are no edges between them.

In the disconnected case, independently assign basis values uniform in \(\{0,\ldots,n-1\}\) on one summand and uniform in \(n\{0,\ldots,n-1\}\) on the other. Invert the basis map to obtain \(X,Y\). Every test uses just one scale, so \(M\le\log n+O_R(1)\). Equal \(Y\)-values require the two lists of basis values to differ by a common scalar, since each row has first coefficient one. This scalar is a multiple of \(n\) on the large scale and has absolute value less than \(n\) on the small scale, hence is zero. Therefore \(U=(d+1)\log n\), proving the upper endpoint is attained.

Now suppose the graph is connected, and fix a spanning tree. For each tree edge \(i,j\) choose a witnessing test, with coefficients \(a_\ell\) as above. Let \(B\ge1\) be the maximum of the absolute reduced numerators and denominators of \(a_i/a_j\) over the chosen edges. We show
\[
 d+1-\beta(R)\gg_d \frac{1}{\log(2+B)}. \tag{7}
\]

For any law put \(\eta=(d+1)M-J\ge0\). On a tree edge let \(W\) collect the basis variables other than \(Z_i,Z_j\). Then
\[
 H(Z_i,Z_j)\ge 2M-\eta,\qquad I((Z_i,Z_j);W)\le\eta
\]
by subadditivity and the basis property. Consequently
\[
 H(a_iZ_i+a_jZ_j)\le H(a_iZ_i+a_jZ_j\mid W)+\eta\le M+\eta
\]
because given \(W\) the scalar is a translate of the witnessing test.

Use \(S=a_iZ_i,\ T=a_jZ_j\). The output \(Z_i-Z_j\) is proportional to \(S-(a_i/a_j)T\). If this is proportional to \(S+T\), its entropy is already bounded by \(M+\eta\). Otherwise let \(\rho\) be the ordinary sum–difference exponent for tests \(S,T,S+T\) and this output. [Tao, Example 1.2 and Theorem 1.3(i)][T] give \(2-\rho\gg1/\log(2+B)\). The homogeneous three-test inequality [Pohoata–Zakharov, Theorem 1][PZ] gives
\[
 (2-\rho)H(Z_i-Z_j)+(\rho-1)H(Z_i,Z_j)\le\rho(M+\eta).
\]
Indeed use the output as one coordinate and a complementary coordinate as the other. Each test has a nonzero complementary coefficient, so after rescaling it is of the form required there. Since \(\rho\ge1\), it follows that
\[
 H(Z_i-Z_j)\le M+\frac{2\rho-1}{2-\rho}\eta
 \le M+C\log(2+B)\eta
\]
for an absolute \(C\), enlarged to cover the proportional case.

The \(d\) tree differences determine \(Y\), since they determine all basis values up to a common scalar. Thus \(U\le d M+Cd\log(2+B)\eta\). Substituting \(\eta\le(d+1)M-U\) proves (7) on rearrangement. If \(M=0\), then \(U=0\) and there is no constraint on the exponent.

For a full circuit the single nonbasis row has coefficients \(-c_i/c_k\) in the basis of the first \(k-1\) rows. All edges are present and \(B\le\|c\|_2\). This proves the lower bound on the gap in (3).

## 5. A Gaussian lower bound for circuits

Continue with a full circuit and use the rescaled variables \(Z_i=c_i L_{r_i}\) from §3. They live in the sum-zero hyperplane \(H\subset\mathbb R^k\). We construct integer \(Z\) there; inversion to \(X,Y\) is rational.

The integer lattice \(\Lambda=H\cap\mathbb Z^k\) has a basis \(e_i-e_k,\ 1\le i<k\), whose Gram determinant is \(k\). The vector \(c\) is primitive in this lattice, so we can choose a lattice basis with last column \(c\): its coordinates in the displayed basis are \(c_1,\ldots,c_{k-1}\), of gcd one since \(\sum c_i=0\), and integer elementary operations reduce these to a unit vector. Let \(A\) be the \(k\)-by-\((k-1)\) matrix of the new basis and write \(Z=A Q\) with \(Q\) integer-valued. The first \(d\) coordinates of \(Q\) determine \(Y\) and conversely, because their kernel in \(H\) is exactly the line of \(c\). Every row of \(A\) is primitive, since the corresponding coordinate on \(\Lambda\) takes the value one.

Consider the centered Gaussian for \(Q\) with covariance \(K=(A^{\mathsf T}A)^{-1}\). Then \(\det K=1/k\), the principal \(d\)-by-\(d\) minor on the first \(d\) coordinates has determinant \(\|c\|_2^2/k\) by the cofactor formula for \(K^{-1}\), and \(A K A^{\mathsf T}\) is orthogonal projection onto \(H\). In particular every scalar test \(Z_i\) has variance \((k-1)/k\).

To justify the differential-entropy calculation, first approximate this Gaussian by smooth compactly supported probability densities and sample each on a grid, with mass at \(Q=j\in\mathbb Z^{k-1}\) proportional to \(f(j/n)\). As \(n\to\infty\), joint entropy minus \((k-1)\log n\), first-block entropy minus \(d\log n\), and each test entropy minus \(\log n\) converge to their respective differential entropies. This follows from Riemann summation, completing a primitive test row to a unimodular integer matrix for each scalar projection; the rescaled marginal masses converge uniformly on bounded supports and \(-x\log x\) is continuous at zero. To remove the cutoffs, take smooth factors in \([0,1]\) tending pointwise to one and normalize. All normalized densities and fixed projections are eventually bounded by twice their Gaussian counterparts, so the entropy integrals converge by domination using \(|x\log x|\ll\sqrt{x}\) on bounded ranges.

Consequently in (4), with \(h_*=\frac12\log(2\pi e)\) and \(a=(k-1)/k\), the common scale cancels and we can substitute the limiting centered entropies
\[
 U=d h_*+\tfrac12\log(\|c\|_2^2/k),\qquad
 J=(k-1)h_*-\tfrac12\log k,\qquad
 V=h_*-\log\|c\|_2,\qquad M=h_*+\tfrac12\log a.
\]
The statement concerns \(H(Y)\) via its bijection with the first \(d\) lattice coordinates, not differential entropy in a different choice of quotient coordinates. Since \(M-V=\tfrac12\log(a\|c\|_2^2)>0\), (4) gives
\[
 \beta(R)\ge \frac{U-dV}{M-V}
 =d+1-\frac{\log(k a^{k-1})}{\log(a\|c\|_2^2)} .
\]
The numerator of the gap is positive: \((1-1/k)^{k-1}>1-(k-1)/k=1/k\) for \(k\ge3\). This proves the remaining assertion in (3) together with (7). In particular, attaining the lower endpoint in (1) requires
\[
 \|c\|_2^2\le k\big(k((k-1)/k)^k\big)^{k-2}.
 \tag{8}
\]
This leaves finitely many relation vectors at fixed \(d\). Each determines the configuration up to a rational affine change, since the first \(k-1\) points give an affine basis and the relation fixes the last.

## 6. Four points in the plane

If three points are collinear, the corresponding rows span a plane and the remaining row is separate, giving \(\beta(R)=3\) by §4. Otherwise the four points form a full circuit. For a parallelogram (2) gives \(\beta=8/3\). In the converse direction (8) requires
\[
 \|c\|_2^2\le 4\big(4(3/4)^4\big)^2=6561/1024<7 .
\]
All four coefficients are nonzero integers, so each must be \(1\) or \(-1\); even one coefficient of magnitude two gives squared norm at least seven. Their sum is zero, so two have each sign. The equality of the corresponding two pair sums is exactly the parallelogram condition for these four distinct, noncollinear points. This proves the classification. \(\square\)

[PZ]: https://arxiv.org/pdf/2411.13395v1#page=2
[R]: https://github.com/blakestone-x/math/blob/c08e2e1d675b3438b937eac4b1a1dde09d4d3517/Katz-Tao/rank-envelope-homogenization-3486/theorem.md
[T]: https://arxiv.org/pdf/2511.15135v1#page=3
