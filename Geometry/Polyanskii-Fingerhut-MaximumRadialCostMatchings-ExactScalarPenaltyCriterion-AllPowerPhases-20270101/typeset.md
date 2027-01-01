# Maximum radial-cost matchings: the exact scalar penalty criterion in Hilbert space

Blake Stone — January 1, 2027

## Abstract

For maximum-cost bipartite assignments in a Hilbert space, we characterize the pairs of radial penalties that can be simultaneously bounded relative to every matched edge by one common center. If the matching cost of a distance \(t\) is a continuous nondecreasing function \(c(t)\), the exact universal criterion is the scalar inequality \(U(R)+V(S)\le c(\sqrt{R^2+S^2})\) for all \(R,S\ge0\), for the specified increasing differentiable endpoint penalties. This covers all positive powers of Euclidean distance, including powers less than one. For maximum-\(p\)-power matchings the exact coefficient region changes from an \(\ell^{2/(2-p)}\) quarter-ball below \(p=2\) to a square at and above \(p=2\). The result recovers the colorful Fingerhut bound at \(p=1\) and the classical common diametral-ball property at \(p=2\); these instances are credited individually. The proof also gives a stronger two-family assignment-potential shift certificate, and sharpness uses increasingly large orthogonal configurations.

## 1. Statements and assumptions

All spaces in this paper are real Hilbert spaces, with constants uniform over ambient dimension. Let \(c:[0,\infty)\to\mathbb R\) be continuous and nondecreasing. Let \(U,V:[0,\infty)\to\mathbb R\) each be continuous, and each either constant or continuously differentiable on \((0,\infty)\) with strictly positive derivative there; thus a nonconstant penalty is strictly increasing. The penalties may be bounded above, need not be convex, and need not be differentiable at zero. Additive constants in the costs and penalties are allowed.

For indexed finite red and blue point families \(r_1,\dots,r_n\) and \(b_1,\dots,b_n\), a maximum-\(c\) matching is a permutation maximizing the total value of \(c(\|r_i-b_j\|)\) over matched pairs. Relabel so that the selected matching is the diagonal. We retain indices even for coincident coordinates.

**Theorem 1 (exact universal scalar criterion).** The following are equivalent for the fixed functions \(c,U,V\):

(a) For every finite Hilbert-space configuration and every maximum-\(c\) red-blue matching, there is a common point \(z\) satisfying
\[
U(\|r_i-z\|)+V(\|b_i-z\|)\le c(\|r_i-b_i\|)\quad(1\le i\le n). \tag{1}
\]

(b) For all \(R,S\ge0\),
\[
\boxed{U(R)+V(S)\le c\big(\sqrt{R^2+S^2}\big).} \tag{2}
\]

This is an equivalence about universal constants, not a necessary condition for (1) to happen for an individual input configuration. Necessity already follows from considering families with constant cross distances and the ambient dimension tending to infinity. Sufficiency applies in each finite-dimensional Euclidean affine span, including all degenerate or tied maximum matchings.

**Theorem 2 (potential shift, stronger sufficient assertion).** Let \(p_i\), \(i\in I\), and \(q_j\), \(j\in J\), be finite nonempty indexed Hilbert-space point families. Suppose real numbers \(\alpha_i,\beta_j\) obey
\[
c(\|p_i-q_j\|)\le\alpha_i+\beta_j\quad (i\in I,\ j\in J). \tag{3}
\]
If (2) holds, there are a common point \(z\) and a real number \(t\) such that
\[
U(\|p_i-z\|)\le\alpha_i+t\quad(i\in I),\qquad
V(\|q_j-z\|)\le\beta_j-t\quad(j\in J). \tag{4}
\]
The two-family result is not an ordinary pairwise intersection theorem within either family. Only the cross-family inequalities (3) are assumed.

**Corollary 3 (complete all-power classification).** Fix \(p>0\) and \(A,B\ge0\). For every finite red-blue Hilbert-space configuration and every matching maximizing \(\sum_i\|r_i-b_i\|^p\), there is a point \(z\) with
\[
A\|r_i-z\|^p+B\|b_i-z\|^p\le\|r_i-b_i\|^p
\quad(1\le i\le n) \tag{5}
\]
if and only if
\[
\boxed{
\begin{cases}
 A^{\,2/(2-p)}+B^{\,2/(2-p)}\le1,&0<p<2,\\
 0\le A\le1,\quad 0\le B\le1,&p\ge2 .
\end{cases}} \tag{6}
\]
In particular the least universal symmetric multiplicative constant \(K_p\) in
\[
\|r_i-z\|^p+\|b_i-z\|^p\le K_p\|r_i-b_i\|^p
\quad(1\le i\le n)
\]
is
\[
\boxed{K_p=2^{\max(1-p/2,0)}.} \tag{7}
\]
For \(p=1\), this is the \(\sqrt2\) constant of the colorful Fingerhut question. For \(p=2\), \(K_2=1\) is the classical diametral-ball statement, since
\[
\|r-z\|^2+\|b-z\|^2\le\|r-b\|^2
\quad\Longleftrightarrow\quad
\left\|z-\tfrac{r+b}{2}\right\|\le\tfrac12\|r-b\|.
\]
For \(p>2\), this identity is not applicable to the power-\(p\) region, and no corresponding claim about the actual diametral balls is made.

Here and below, \(b_i\) denotes an indexed blue point, not a scalar coefficient.

## 2. Proof of the stronger common-center shift

Assume first that both penalties \(U,V\) are nonconstant, with the derivatives specified above. Restrict \(z\) to the finite-dimensional affine span of all points; every vector in the argument lies in its translated linear space. Define
\[
M(z)=\max_{i\in I}\{U(\|p_i-z\|)-\alpha_i\},\quad
N(z)=\max_{j\in J}\{V(\|q_j-z\|)-\beta_j\},\quad
F(z)=M(z)+N(z).
\]
These functions are continuous, but **they need not be convex**. The first-order minimum argument below will only use differentiability of the active terms. To obtain a global minimum, let \(u_\infty=\lim_{t\to\infty}U(t)\) and \(v_\infty=\lim_{t\to\infty}V(t)\), each finite or positive infinity. As \(\|z\|\to\infty\) in the finite-dimensional affine span, distances from all input points tend uniformly to infinity. As a result,
\[
F(z)\longrightarrow u_\infty+v_\infty-\min_i\alpha_i-\min_j\beta_j.
\]
If either limit is infinite, \(F\) is coercive. If both limits are finite, strict increase of both penalties gives
\[
F(z)<u_\infty+v_\infty-\min_i\alpha_i-\min_j\beta_j
\]
at every finite \(z\). Thus a sublevel set containing any fixed test point is bounded and closed. In either case \(F\) attains its minimum at a point \(z_*\). If the affine span is zero-dimensional, the existence is immediate without referring to the limiting argument.

Suppose by contradiction that \(F(z_*)>0\). Let \(I_*\) and \(J_*\) be the respective nonempty sets of maximizers defining \(M(z_*),N(z_*)\). For each \(i\in I_*,j\in J_*\), applying (3) and then (2) gives
\[
\begin{aligned}
c(\|p_i-q_j\|)
&\le\alpha_i+\beta_j\\
&=U(\|p_i-z_*\|)+V(\|q_j-z_*\|)-F(z_*)\\
&<U(\|p_i-z_*\|)+V(\|q_j-z_*\|)\\
&\le c\!\left(\sqrt{\|p_i-z_*\|^2+\|q_j-z_*\|^2}\right).
\end{aligned} \tag{8}
\]
Even if \(c\) has flat portions, monotonicity plus the strict inequality imply
\[
\|p_i-q_j\|<\sqrt{\|p_i-z_*\|^2+\|q_j-z_*\|^2}.
\]
Thus
\[
\langle p_i-z_*,q_j-z_*\rangle>0\quad(i\in I_*,j\in J_*). \tag{9}
\]
In particular neither active endpoint is the center. The unit vectors
\[
u_i=\frac{p_i-z_*}{\|p_i-z_*\|},\qquad
v_j=\frac{q_j-z_*}{\|q_j-z_*\|}
\]
are defined for all active indices and all of their cross inner products are strictly positive.

Write
\[
F(z)=\max_{i,j}\{U(\|p_i-z\|)+V(\|q_j-z\|)-\alpha_i-\beta_j\}.
\]
At \(z_*\), the active pairs are exactly the cartesian product \(I_*\times J_*\), with gradients
\[
-U'(\|p_i-z_*\|)u_i-V'(\|q_j-z_*\|)v_j.
\]
For a local minimum of a finite maximum, if every active term is differentiable, the origin must lie in the convex hull of the active gradients. This necessary condition does not require the terms to be convex: otherwise strict separation of that finite convex hull from zero provides a direction along which every active term has negative derivative; for sufficiently short steps inactive terms remain strictly below the old value by their positive slacks and continuity. This would contradict local minimality.

We therefore have nonnegative weights \(\theta_{ij}\) summing to one with
\[
X+Y=0,\quad
X=\sum_{i,j}\theta_{ij}U'(\|p_i-z_*\|)u_i,\quad
Y=\sum_{i,j}\theta_{ij}V'(\|q_j-z_*\|)v_j.
\]
All the active derivative coefficients are strictly positive. The sums of the scalar weights defining \(X\) and \(Y\) are both positive. Expanding \(X\cdot Y\) gives a product-weighted sum of the strictly positive cross inner products from (9), so \(X\cdot Y>0\). But \(X+Y=0\) yields \(X\cdot Y=-\|X\|^2\le0\). This proves that \(F(z_*)\le0\).

Taking \(t\in[M(z_*),-N(z_*)]\) establishes (4). Notice that no integrality of powers, convexity of \(U,V\), uniqueness of a minimizing center, or global differentiability of their compositions has been used.

If \(U(R)=u_0\) is constant, choose an index \(i_0\) minimizing \(\alpha_i\), and set \(z=p_{i_0}\), \(t=u_0-\alpha_{i_0}\). The first inequalities in (4) hold. From (2) with \(R=0\), \(u_0+V(S)\le c(S)\), so (3) gives
\[
V(\|q_j-z\|)\le c(\|q_j-p_{i_0}\|)-u_0
\le\alpha_{i_0}+\beta_j-u_0=\beta_j-t.
\]
This also covers the case both penalties are constant. The case where only \(V\) is constant follows by symmetry. Theorem 2 is proved.

## 3. Matching potential and sufficiency

Let the diagonal matching maximize the sum of \(d_{ij}=c(\|r_i-b_j\|)\) over permutations. There exist real numbers \(\alpha_i,\beta_j\) such that
\[
d_{ij}\le\alpha_i+\beta_j,\qquad d_{ii}=\alpha_i+\beta_i. \tag{10}
\]
Although this is the classical maximum-weight assignment dual, it follows directly as well. Give the directed edge \(i\to j\) weight \(w_{ij}=d_{ij}-d_{ii}\). Every simple directed cycle has nonpositive weight by the matching maximality: cycling along it is an allowable rematching of just those indices. Consequently every closed directed walk has nonpositive weight. Adjoin a starting vertex with zero-weight edges to all indices. Define \(\beta_j\) as the maximum weight of a directed walk from the starting vertex to \(j\); deleting nonpositive cycles cannot hurt its weight, so this finite maximum is achieved among simple paths. Extending a walk to \(i\) by the edge \(i\to j\) gives \(\beta_j\ge\beta_i+d_{ij}-d_{ii}\). Put \(\alpha_i=d_{ii}-\beta_i\); this proves (10).

By Theorem 2 there exist \(z,t\) fulfilling (4) with \(p_i=r_i,q_i=b_i\). Adding the two inequalities for an individual matched pair and using (10) gives (1). Thus Theorem 1(b) implies (a). The argument applies to all optimal matchings, not just one selected by a particular algorithm.

## 4. Necessity of the scalar criterion

Suppose a scalar pair \(R,S\ge0\) violates (2). By continuity of all three functions, we can assume \(R,S>0\), replacing zero radii by sufficiently small positive radii if needed while preserving the strict violation. For each integer \(n\) take \(2n\) mutually orthogonal unit vectors \(e_1,\dots,e_n,f_1,\dots,f_n\) and define
\[
r_i=R e_i,\qquad b_j=S f_j .
\]
All \(2n\) points are distinct, and every cross distance is \(\sqrt{R^2+S^2}\). Consequently every matching is maximum-cost, regardless of the particular nondecreasing cost function.

For every \(z\) and \(0<\eta<1\), at most \(\eta^{-2}\) red indices have
\[
|\langle z,e_i\rangle|>\eta\|z\|.
\]
Indeed this follows from Bessel's inequality \(\sum_i|\langle z,e_i\rangle|^2\le\|z\|^2\); when \(z=0\) there are no such indices. For all other indices,
\[
\|r_i-z\|^2
=R^2+\|z\|^2-2R\langle z,e_i\rangle
\ge(1-\eta)(R^2+\|z\|^2)
\ge(1-\eta)R^2. \tag{11}
\]
The same assertion holds for blue indices with \(S\) in place of \(R\). Set \(\eta=n^{-1/4}\) for \(n\ge2\) and \(\delta=n^{-1/2}\). Monotonicity of \(U,V\), and their finite respective lower bounds \(U(0),V(0)\), therefore give, uniformly for every choice of \(z\),
\[
\begin{aligned}
\frac1n\sum_i U(\|r_i-z\|)
&\ge(1-\delta)U(\sqrt{1-\eta}R)+\delta U(0),\\
\frac1n\sum_j V(\|b_j-z\|)
&\ge(1-\delta)V(\sqrt{1-\eta}S)+\delta V(0).
\end{aligned} \tag{12}
\]
Here the number of exceptional indices can be smaller than \(\eta^{-2}\), but replacing the good terms by the displayed lower values and the exceptional terms by their minima only lowers the averages. This remains true even when the functions take negative values. For \(n\to\infty\) the sum of the two right hand sides tends to \(U(R)+V(S)\) by continuity. Since the latter strictly exceeds \(c(\sqrt{R^2+S^2})\), choose one finite \(n\) so large that the same strict inequality holds for the displayed lower bound.

If the common-center property (1) held for this configuration, averaging the \(n\) matched-pair inequalities would bound the sum of the two averages in (12) above by \(c(\sqrt{R^2+S^2})\), a contradiction. Hence (a) implies (b), completing the exact criterion. The construction demonstrates sharpness with distinct points and coincident cross edge costs; no assumption about uniqueness of the maximizing matching is required in the universal theorem.

Notice that the orthogonal construction is needed for the below-one powers in Corollary 3 and for arbitrary nonconvex penalties, whereas simpler opposite-point configurations already suffice for many convex penalties. It gives a uniformly quantitative finite-dimensional counterexample whenever the scalar violation is strict: any \(n\) meeting the explicit continuity threshold in (12) works.

## 5. Powers and the exact coefficient transition

Take \(c(t)=t^p\), \(U(R)=A R^p\), \(V(S)=B S^p\), \(p>0\) and \(A,B\ge0\). These penalty functions meet all the assumptions, including when a coefficient vanishes, since a zero coefficient gives a constant penalty. By homogeneity, the scalar condition (2) is equivalent to
\[
\sup_{x\in[0,1]}[A x^{p/2}+B(1-x)^{p/2}]\le1. \tag{13}
\]
Here \(x=R^2/(R^2+S^2)\) for \((R,S)\ne(0,0)\), and the zero pair is trivial.

For \(0<p<2\), write \(\gamma=p/2\in(0,1)\). Hölder's inequality, with conjugate exponents \(1/(1-\gamma)\) and \(1/\gamma\), gives
\[
\sup_x[A x^\gamma+B(1-x)^\gamma]
=(A^{1/(1-\gamma)}+B^{1/(1-\gamma)})^{1-\gamma},
\]
with equality by \(x\) proportional to \(A^{1/(1-\gamma)}\), including the endpoint and zero cases. This is the first part of (6). For \(p\ge2\), the objective in (13) is convex as a function of \(x\), so its maximum over the interval is \(\max(A,B)\), proving the second part. Taking \(A=B=1/K_p\) proves (7). All sharpness statements follow from the converse in §4. In particular, below-one powers require no convex optimization premise; the exact coefficient region remains valid.

For \(0<p<2\) and \(A,B>0\) one may also use the elementary first-order equality between the two nonlinear summands in (13) to locate the scalar obstacle, with the same result. At \(p=2\), the coefficient condition tends to the square region continuously as the exponent \(2/(2-p)\) tends to infinity.

The sufficient assertion also applies to every maximum-\(c\) *uncolored* perfect matching with an arbitrary opposite coloring of its own matched endpoints: after the coloring the chosen matching remains optimal among the smaller collection of admissible bipartite matchings. Necessity for that uncolored family is not asserted; the sharpness configurations in §4 are used for the full red-blue problem, and other edge lengths can affect the uncolored optimum.

## 6. Source and attribution

The case \(p=1,A=B=1/\sqrt2\) is Open Problem 16 in A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1, §4.2, [primary text](https://arxiv.org/html/2506.13451v1). Its planar version was proved in P. Pérez-Lantero and C. Seara, *Center of maximum-sum matchings of bichromatic points*, Discrete Mathematics 347(3) (2024), 113822, [DOI 10.1016/j.disc.2023.113822](https://doi.org/10.1016/j.disc.2023.113822), Theorem 1.1. Our preceding all-dimensional Fingerhut proof, *Colorful maximum-sum matchings in Hilbert space: exact weighted Fingerhut bounds*, [immutable manuscript](https://github.com/blakestone-x/math/blob/261b535394cc7812d3d94163b0db32cb054f94e6/Geometry/Polyanskii-Fingerhut-ColorfulMaxSumMatching-AllDimensionalExactAsymmetricEllipsoidTradeoff-20270101/paper.md), uses the assignment-potential active-gradient argument for the linear penalties; the present theorem extends precisely this mechanism to arbitrary radial costs, general endpoint penalty functions and all power orders, and proves a full scalar converse by a distinct large orthogonal construction. No novelty is asserted for the planar case. The \(p=2\) symmetric common-diametral-ball implication is the earlier theorem for maximum squared-distance assignments; see O. Pirahmad, A. Polyanskii and A. Vasilevskii, *Intersecting diametral balls induced by a geometric graph*, Discrete & Computational Geometry, [DOI 10.1007/s00454-022-00457-x](https://doi.org/10.1007/s00454-022-00457-x), and the survey §4.1. The assignment dual and regular simplex/orthogonal configurations are classical tools. Adjacent maximum-sum matching characterizations are O. Chacón-Rivera and P. Pérez-Lantero, *On maximum-sum matchings of bichromatic points*, [arXiv:2403.08977v2](https://arxiv.org/abs/2403.08977v2), Theorem 2.3 for continuous semimetric distance-difference sets and Theorem 3.4 for the planar squared-distance case; and O. Chacón-Rivera, *Characterization and equilibrium of bichromatic max-sum matchings*, [arXiv:2607.10070v1](https://arxiv.org/abs/2607.10070v1), Theorem 2.3 for the directed-cycle optimality characterization. In particular, the cycle criterion used in §3 is not new. The present claim is the exact scalar criterion with the specified penalty hypotheses, and its all-power asymmetric classification.

