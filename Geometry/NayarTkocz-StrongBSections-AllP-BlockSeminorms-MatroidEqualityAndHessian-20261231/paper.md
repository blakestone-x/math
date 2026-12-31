# Strong \(B\)-inequalities for all powers and seminorm blocks, with exact matroid equality and Hessian

## 1. The source problem and geometric dependency

Piotr Nayar and Tomasz Tkocz, *On a convexity property of sections of the cross-polytope*, Proc. Amer. Math. Soc. 148 (2020), 1271–1278, DOI https://doi.org/10.1090/proc/14777, arXiv:1810.02038v2 https://arxiv.org/pdf/1810.02038v2, Theorem 1, proved that for any subspace \(L\subset\mathbb R^m\), the function
\[
 t\longmapsto \operatorname{vol}_L\bigl(L\cap \operatorname{diag}(e^{t_i}) B_1^m\bigr)
\]
is log-concave. Immediately following that theorem (p. 1 of the arXiv PDF) they note the Euclidean \(B_2^m\) result and explicitly conjecture the same for every \(B_p^m\), \(p>1\).

The input for the present proof is the all-dimensional origin-symmetric volume log-Brunn–Minkowski inequality
\[
 |[h_A^{1-\theta}h_B^\theta]|\ge |A|^{1-\theta}|B|^\theta,\qquad0<\theta<1, \tag{LBM}
\]
where \([f]=\{x:\langle x,u\rangle\le f(u)\ \forall u\in S^{n-1}\}\). The OpenAI manuscript *The logarithmic Brunn–Minkowski conjecture* (23 September 2026), Theorem 1.1, states this result in all dimensions, and collection family 091 documents a corresponding Lean formalization. See the pinned manuscript and scope:
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-logarithmic-Brunn-Minkowski-conjecture-September-23-2026/paper.pdf
and https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/091.md .
For the extension to an even log-concave Radon measure, use Saroglou, *More on logarithmic sums of convex bodies*, Mathematika 62 (2016), Theorem 3.1, arXiv:1409.4346, https://arxiv.org/abs/1409.4346, which transfers (LBM) in a dimension to even log-concave densities in that dimension. The singular case restricts to the linear support subspace. We use only the inequality, not its equality theorem; the conclusions below are mathematical consequences of these inputs, not an independent verification of their proofs or formalization.

OpenAI family 091 also directly proves, in Proposition 2.1 of the actual manuscript, log-concavity of the soft slab integral with common even integer power \(p\ge2\) and a fixed Gaussian regularization. Taking its regularization to zero gives the corresponding spanning linear-form case at every such even power. Thus even integer powers of the Nayar–Tkocz section conjecture are already direct consequences of a stronger-than-volume ingredient in that paper. We obtain the full remaining finite-power range, in fact every \(p>0\), arbitrary seminorm blocks, and a heterogeneous-power covariance inequality from the volume inequality alone. The exact equality and Hessian kernel are characterized by the linear dependence structure of the blocks. Explicitly, the earlier cube-section formulation equivalent to log-BM is due to Saroglou (*Remarks on the conjectured log-Brunn-Minkowski inequality*, arXiv:1311.4954; Nayar–Tkocz also discuss this formulation). The proof below starts from this simple Wulff-intersection mechanism and adds a soft threshold convolution, whose strict kernel is the basis of the equality theorem. No first claim is made for the cube, cross-polytope, Euclidean sections or the just-mentioned common even-integer linear-form case.

## 2. Statements

Let \(H\) be a finite-dimensional real Euclidean space of dimension \(n\ge1\). Let \(g_1,\ldots,g_m\) be nonzero seminorms on \(H\), and set \(V_i=(\ker g_i)^\perp\subset H^*\), using the inner product identification (equivalently, \(V_i\) is the annihilator of the kernel). Let \(p_i>0\). For a symmetric convex body \(K\subset H\) and an even log-concave measure \(\mu\) on \(H\), define
\[
 Z(t)=\int_K \exp\!\left[-\sum_{i=1}^m e^{-p_i t_i}g_i(x)^{p_i}\right]d\mu(x),\qquad t\in\mathbb R^m. \tag{1}
\]
Unless stated otherwise assume \(\mu\) has full-dimensional support; if not, restrict to that support and discard gauges zero on it. The same formula makes sense for \(K=H\), under the finiteness conditions given below.

Theorem 1. Assuming (LBM) and the measure transfer when needed, \(Z\) is log-concave on \(\mathbb R^m\) for bounded \(K\) with \(\mu(K)>0\). The inequality extends by monotone truncation to any origin-symmetric closed convex \(K\) for which the values are finite and positive. In the bounded case \(\log Z\) is smooth and its Hessian is everywhere strictly negative definite.

Theorem 2. In (1), take \(K=H\), \(\mu\) Lebesgue measure and assume \(\bigcap_i\ker g_i=\{0\}\). Then \(\log Z\) is smooth and concave. The following are equivalent for a direction \(d\in\mathbb R^m\):

(i) Equality holds along a segment in direction \(d\), with distinct endpoints and some internal interpolation parameter (or \(d=0\)).

(ii) The Hessian of \(\log Z\) vanishes quadratically on \(d\) at one point (hence every point).

(iii) For distinct values \(a\) taken by the coordinates \(d_i\), the subspaces \(W_a=\sum_{i:\,d_i=a}V_i\) form a direct sum of \(H^*\).

(iv) There is a linear one-parameter scaling group \(T_s\) on \(H\) with \(g_i(T_s x)=e^{s d_i}g_i(x)\) for all \(x,i,s\).

In this case \(\log Z(t+sd)=\log Z(t)+s\sum_a a\dim W_a\) for all \(s,t\).

If all \(p_i=p>0\), set
\[
 C_p(t)=\{x\in H:\sum_i e^{-pt_i}g_i(x)^p\le1\}.
\]
Its volume is log-concave in \(t\), with exactly the equality/Hessian characterization in Theorem 2. Taking coordinate absolute values restricted to a subspace \(L\subset\mathbb R^m\) proves Nayar–Tkocz's conjecture and its extension to \(0<p<1\) (where the sublevel set need not be convex). For \(p>0\) finite, equality in direction \(d\) is exactly invariance of \(L\) under the ambient diagonal scalings \(\operatorname{diag}(e^{s d_i})\), including coordinates identically zero on \(L\). The case \(L=\{0\}\) is trivial with zero-dimensional volume one.

Theorem 3 (covariance form). Under the smooth hypotheses of Theorem 1 or 2, let \(\nu_t\) be probability measure proportional to the integrand in (1) times \(1_K d\mu\), and put \(X_i=e^{-p_i t_i}g_i(x)^{p_i}\). Then for all real \(d_i\),
\[
 \operatorname{Var}_{\nu_t}\!\left(\sum_i p_i d_i X_i\right)
 \le \sum_i p_i^2 d_i^2\,\mathbb E_{\nu_t}X_i. \tag{2}
\]
In the bounded case equality only when \(d=0\); in the homogeneous full-space case exactly the directions of Theorem 2. The Hessian statement and hence (2) are stronger than segment strictness alone.

## 3. Hard thresholds and soft threshold convolution

Define the hard threshold volumes
\[
 F(t)=\mu\bigl(K\cap\bigcap_i\{g_i\le e^{t_i}\}\bigr). \tag{3}
\]
For bounded \(K\), \(F(t)\) is finite positive and continuous: the threshold bodies contain a relative neighborhood of zero, the full-support even log-concave measure has a positive density in the interior of its support, and each level \(\{g_i=r\}\), \(r>0\), is a convex-cylinder boundary and has Lebesgue measure zero. Dominated convergence gives continuity. A nonzero seminorm vanishes on a proper linear subspace, also null. For \(K=H\) and spanning gauges, every bounded set of threshold parameters gives uniformly bounded intersections (all gauges bound a norm), and the same properties hold for Lebesgue measure.

For \(a,b\in\mathbb R^m\), let \(A\) and \(B\) be the respective intersections in (3). Each lies in \(K\); the Wulff combination lies in \(K\), since the geometric mean of their support functions is at most \(h_K\). For every \(i\), choose the closed symmetric convex cylinder \(D_i=\{x:g_i(x)\le1\}\). The combination lies in \(e^{(1-\theta)a_i+\theta b_i}D_i\): this follows by testing its support inequalities against all linear functionals in \(V_i\), where \(D_i\) has finite support function, and using homogeneity of that support function. Those supporting halfspaces describe the entire cylinder as the preimage of a quotient norm ball. Thus
\[
 [h_A^{1-\theta}h_B^\theta]\subseteq
 K\cap\bigcap_i e^{(1-\theta)a_i+\theta b_i}D_i.
\]
(LBM) or Saroglou's transferred measure inequality shows that \(F\) is log-concave. When some intermediate body could be unbounded, first intersect \(K\) with a symmetric ball, then take the limit; a pointwise increasing limit of nonnegative log-concave functions remains log-concave by the defining inequality. In the smooth cases above no such truncation is necessary.

For \(r\ge0\),
\[
 e^{-r^{p_i}}=\int_{\log r}^{\infty} k_i(y)\,dy,\qquad
 k_i(y)=p_i e^{p_i y-e^{p_i y}}, \tag{4}
\]
with the lower endpoint \(-\infty\) at \(r=0\). Each \(k_i\) is a probability density on \(\mathbb R\); its logarithm is smooth strictly concave. Let \(k(y)=\prod_i k_i(y_i)\). Tonelli gives the exact convolution
\[
 Z(t)=\int_{\mathbb R^m} F(t+y)k(y)\,dy. \tag{5}
\]
Since the integrand is jointly log-concave in \(t,y\), Prékopa–Leindler gives log-concavity of \(Z\). The argument also works for the truncation limit described above under the stated finiteness hypotheses. For \(K=H\) with spanning gauges, \(Z(t)\) is finite: \(\max_i g_i(x)\ge c\|x\|\) for some \(c>0\), so on every compact parameter set the potential in (1) grows at least as a positive constant times \(\|x\|^{\min_i p_i}\) for \(\|x\|\ge1\). Differentiation of (1) of any order with respect to \(t\) adds polynomial factors of the gauge powers, dominated by the exponential tail. For bounded \(K\) differentiation is immediate. This proves smoothness in the stated two cases.

## 4. Strictness, including the infinitesimal equality theorem

We give an equality argument for (5) that does not require any equality theorem in (LBM) or even a multivariate Prékopa–Leindler equality classification.

For two parameters \(a,b\), let \(f(y)=F(a+y)k(y)/Z(a)\) and \(g(y)=F(b+y)k(y)/Z(b)\) be positive continuous probability densities. Their marginals and conditional densities are positive continuous, finite everywhere. For bounded \(K\), this follows from bounded \(F\) and product \(k\) by dominated convergence on compact sets of the fixed coordinates. For Lebesgue measure on \(H\) with spanning gauges, choose \(n\) independent linear functionals from the spaces \(V_i\). Since each such linear functional is bounded by a constant times its gauge, its threshold body lies inside a linear image of a box, giving \(F(y)\le C\exp(n\sum_i y_i^+)\). The product of this bound with \(k\) is integrable, and the same bound with a changed constant holds on compact parameter sets. Thus the same dominated convergence works for all required marginal integrations.

Use increasing triangular (Knothe) transport \(T=(T_1,\ldots,T_m)\) from \(f\) to \(g\), constructed by the one-coordinate monotone cumulative-distribution maps, conditionally on the first \(j-1\) entries at stage \(j\). The j-th coordinate depends only on \(y_1,\ldots,y_j\), is continuous, is a \(C^1\) increasing bijection in its last variable with positive derivative \(q_j\), and the conditional-density relations give
\[
 g(T(y))\prod_j q_j(y)=f(y).
\]
These facts require only the positivity and continuity of the conditional densities: cumulative maps and their inverses are continuous, and the inverse-function theorem in the last variable gives the derivative. Define \(S(y)=(1-\theta)y+\theta T(y)\). It too is increasing triangular and bijective with last-variable derivatives \((1-\theta)+\theta q_j\). Repeated one-coordinate changes of variables, starting from the last coordinate and using Tonelli, give the usual Jacobian product substitution for \(S\), without needing derivatives in the cross coordinates.

Let \(t_\theta=(1-\theta)a+\theta b\),
\[
 \Delta=\log Z(t_\theta)-(1-\theta)\log Z(a)-\theta\log Z(b),
 \quad G_\theta(x,y)=\log k((1-\theta)x+\theta y)
 -(1-\theta)\log k(x)-\theta\log k(y).
\]
Using log-concavity of \(F\) and the triangular substitution shows
\[
 \begin{aligned}
 e^\Delta
 &=\int\frac{F(t_\theta+S(x))k(S(x))}{Z(a)^{1-\theta}Z(b)^\theta}
       \prod_j((1-\theta)+\theta q_j(x))\,dx\\
 &\ge\int f(x)e^{G_\theta(x,T(x))}
       \prod_j\frac{(1-\theta)+\theta q_j(x)}{q_j(x)^\theta}\,dx\\
 &\ge 1+\int f(x)G_\theta(x,T(x))\,dx. \tag{6}
 \end{aligned}
\]
The last step is positive scalar AM–GM and \(e^z\ge1+z\). The kernel is strictly log-concave, so if \(\Delta=0\) then \(T(x)=x\) almost everywhere and \(f=g\). As \(k>0\) and both densities continuous, this is the global identity
\[
 F(b+y)=\frac{Z(b)}{Z(a)}F(a+y)\quad(y\in\mathbb R^m). \tag{7}
\]

For the exact Hessian kernel, fix \(t,d\), take \(a=t-hd,b=t+hd,\theta=1/2\). The kernel gap has the explicit quadratic representation
\[
 G_{1/2}(x,y)=\frac12\sum_i
       \bigl(e^{p_i x_i/2}-e^{p_i y_i/2}\bigr)^2. \tag{8}
\]
Indeed the linear terms \(p_i y_i\) in \(\log k_i\) cancel, and the remaining exponential midpoint gap is the square difference. Thus (6) is a quantitative transport estimate between the normalized threshold distributions: the squared coupling cost in the Euclidean coordinates \(e^{p_i y_i/2}\) is bounded by \(2(e^\Delta-1)\).

Suppose \(d^{\mathsf T}\nabla^2\log Z(t)d=0\). By twice differentiability, \(\Delta=o(h^2)\). For every \(\psi\in C_c^\infty(\mathbb R^m)\), the function
\(\widetilde\psi(w)=\psi((2/p_i)\log w_i)_{i=1}^m\) is globally Lipschitz on the positive orthant: its support and nonzero derivatives are confined in a compact rectangle bounded away from all coordinate hyperplanes, so the gradient bound extends to the whole convex orthant. Therefore by the pushforward identity, (6), (8), and Cauchy–Schwarz,
\[
 \left|\int \psi(y)\frac{F(t+hd+y)k(y)}{Z(t+hd)}\,dy
       -\int \psi(y)\frac{F(t-hd+y)k(y)}{Z(t-hd)}\,dy\right|
 \le \operatorname{Lip}(\widetilde\psi)\sqrt{2(e^\Delta-1)}=o(|h|).
\]
Each expectation is differentiable in the parameter by the change of variable \(x=t+y\), which moves differentiation onto the compactly supported smooth factor \(\psi k\) and the smooth denominator. Hence the expectation of every such test has directional derivative zero at \(t\). Writing \(c=\partial_d\log Z(t)\), it follows that
\[
 -\int F(t+y)\,\partial_d(\psi k)(y)\,dy
       =c\int F(t+y)\psi(y)k(y)\,dy.
\]
Since \(\psi k\) ranges over all compactly supported smooth tests (the kernel is smooth positive), this is the distributional identity \(\partial_d F=cF\) on \(\mathbb R^m\). Convolve locally with compactly supported smooth approximate identities. Their mollifications satisfy the same directional ODE, so they transform by \(e^{cs}\) under translation by \(sd\). Passing to the limit locally uniformly, using continuity of \(F\), proves
\[
 F(y+sd)=e^{cs}F(y)\qquad(y\in\mathbb R^m,\ s\in\mathbb R). \tag{9}
\]
This is the exact consequence of Hessian degeneracy. Conversely such an exponential translation identity gives the same identity for \(Z\) by (5), hence equality along every such segment and zero directional second derivative. In particular finite equality (7) and infinitesimal equality can be treated via a structural characterization of threshold growth.

For bounded \(K\), neither can occur for a nonzero direction. Indeed \(F(y+r{\bf 1})\to\mu(K)\in(0,\infty)\) as \(r\to\infty\), and the same limit holds after any fixed translation. Equation (7) therefore forces \(F(y+d)=F(y)\), where \(d=b-a\). If \(d\ne0\), choose positive or negative integer multiples of \(d\) for which some coordinate tends to \(-\infty\). Along such a sequence
\(F(y+jd)\le\mu(K\cap\{g_i\le e^{y_i+jd_i}\})\to0\), since \(\ker g_i\) is null. This contradicts invariance and positivity of \(F\). The same argument applies to (9) with any nonzero \(d\), first taking the all-positive limit to force \(c=0\). Thus in the bounded case the smooth concave \(\log Z\) has strictly negative definite Hessian everywhere.

## 5. The exact threshold growth and linear dependence criterion

Now take \(K=H\), \(\mu\) Lebesgue, \(\bigcap\ker g_i=\{0\}\). For each block choose a basis of \(V_i\) consisting of nonzero real linear functionals \(\ell_{i,j}\). On the quotient \(H/\ker g_i\), finite-dimensional norm equivalence gives constants \(a_i,b_i>0\) such that
\[
 a_i\max_j|\ell_{i,j}(x)|\le g_i(x)\le b_i\max_j|\ell_{i,j}(x)|.
\]
The entire finite list of functionals spans \(H^*\); keep repeated functionals in separate list positions. For each independent \(n\)-element sublist \(B\) (a basis of \(H^*\)), let
\(T_B(t)=\sum_{(i,j)\in B}t_i\). We claim that some constants \(0<c<C<\infty\) depending only on these fixed gauges satisfy
\[
 c\exp\bigl(\min_B T_B(t)\bigr)\le F(t)\le
 C\exp\bigl(\min_B T_B(t)\bigr)\quad(t\in\mathbb R^m). \tag{10}
\]

It is enough to prove (10) for the box constraints \(|\ell_{i,j}(x)|\le e^{t_i}\). The norm-equivalence constants then multiply the comparison constants, since they uniformly fit between all-coordinate dilations of those boxes. For the upper bound use any basis sublist: its coordinate map is a linear isomorphism, and the volume of its box is exactly \(2^n|\det L_B|^{-1}e^{T_B(t)}\). There are finitely many such determinants.

For the lower bound order the entire list by nondecreasing assigned weight \(t_i\) (ties arbitrarily), and greedily take a form precisely when it is independent of previously taken forms. This yields a basis minimizing the sum of the assigned weights: for every prefix of weight levels it has as many selected forms as the rank of the prefix, which is the maximum possible for any independent list; telescoping weighted sums by successive weight differences proves minimization. Each nonselected form is a linear combination of selected forms with weights no larger than its own, by construction. There are only finitely many possible bases, ordering patterns and coefficients expressing a list form in a chosen basis; choose a universal fixed small \(\eta>0\) such that the sum of absolute values of every such coefficient vector times \(\eta\) is at most one, also \(\eta\le1\). Then the shrunken box on the selected basis, with coordinate half-widths \(\eta e^{t_i}\), satisfies every omitted form bound. Its volume is a fixed positive factor times \(e^{\min_B T_B(t)}\), with the factor bounded below uniformly over the finite choice of bases. This proves (10).

If finite equality (7) holds in direction \(d=b-a\), then \(F(y+jd)=c_0^j F(y)\) for all integers \(j\), with \(c_0>0\). Comparison (10) as \(j\to+\infty\) gives \(\log c_0=\min_B T_B(d)\); comparison as \(j\to-\infty\) gives \(\log c_0=\max_B T_B(d)\). Therefore
\[
 T_B(d)\text{ has the same value for every basis sublist }B. \tag{11}
\]
The same is true from (9) for Hessian equality, or simply its restriction to integer \(s\).

We characterize (11) explicitly. List the distinct coordinate values of \(d\) increasingly, \(a_1<\cdots<a_r\), and put \(W_j=\sum_{i:d_i=a_j}V_i\). Let \(P_j=W_1+\cdots+W_j\), \(S_j=W_{j+1}+\cdots+W_r\). The minimum weighted basis sum from the ascending greedy algorithm is
\[
 na_r-\sum_{j<r}(a_{j+1}-a_j)\dim P_j .
\]
Indeed a basis of each prefix has its rank many entries, and counting each selected weight as \(a_r\) minus the subsequent differences gives the formula. Likewise the descending greedy selection maximizes the sum, and has exactly \(\dim S_j\) entries in the suffix above level \(a_j\); its sum is
\[
 na_r-\sum_{j<r}(a_{j+1}-a_j)(n-\dim S_j).
\]
Since \(P_j+S_j=H^*\), their difference gives
\[
 \max_B T_B(d)-\min_B T_B(d)
  =\sum_{j<r}(a_{j+1}-a_j)\dim(P_j\cap S_j). \tag{12}
\]
Thus (11) holds exactly when every prefix and suffix are complementary, equivalently \(H^*=W_1\oplus\cdots\oplus W_r\). To see equivalence, a zero sum of vectors \(w_j\in W_j\) has \(w_1\) in the first intersection and hence zero, then \(w_2\) in the next, and so forth. This is Theorem 2(iii), with no matroid machinery beyond the rank-greedy argument.

Under this direct decomposition, define the linear map \(D\) on \(H^*\) which acts on \(W_j\) as multiplication by \(a_j\), and let \(T_s\) on \(H\) be the dual of \(e^{sD}\). Every functional in \(V_i\) then satisfies \(\ell(T_s x)=e^{s d_i}\ell(x)\). Since \(g_i\) depends only on the quotient by \(\ker g_i\) and is positively homogeneous, this gives \(g_i(T_s x)=e^{s d_i}g_i(x)\). Consequently the threshold body with parameter \(t+sd\) is precisely \(T_s\) applied to that with parameter \(t\), and its volume is multiplied by
\(\det T_s=\exp(s\sum_j a_j\dim W_j)\). The same change of variables works in the original integral (1) for every \(p_i>0\), yielding the announced affine direction and equality/zero Hessian. Conversely, if such a one-parameter scaling group exists, (1) changes by its determinant, hence is affine in log along that direction (a continuous one-parameter group has multiplicative positive determinant, exponential in \(s\)); the preceding finite equality argument already forces the direct decomposition. This proves all equivalences.

If the seminorms are coordinate absolute values on \(H=L\subset\mathbb R^m\), a direction \(d\) satisfies the direct-decomposition criterion exactly when \(\operatorname{diag}(e^{sd_i})L=L\) for all real \(s\): the constructed \(T_s\) agrees coordinate by coordinate with that diagonal map, proving necessity; conversely invariance gives a change of variables and finite equality. Coordinates that vanish identically on \(L\) have no effect and may be discarded.

A useful special check is \(p_i=2\) and single linear forms: the integral reduces to the inverse square root of a determinant, and Cauchy–Binet gives a log-sum-exponential with precisely the basis supports in (10). Theorem 2 recovers that elementary equality statement and extends it to arbitrary positive powers and seminorm blocks.

## 6. Common powers: the section-volume conjecture

For all \(p_i=p>0\), the function \(Q_t(x)=\sum_i e^{-pt_i}g_i(x)^p\) is positive away from zero, homogeneous of degree \(p\). Its sublevel sets are dilates of \(C_p(t)\). Therefore layer cake and scalar dilation give the exact identity
\[
 \begin{aligned}
 Z(t)&=\int_0^\infty e^{-r}|\{x:Q_t(x)\le r\}|\,dr\\
 &=|C_p(t)|\int_0^\infty e^{-r}r^{n/p}\,dr
 =\Gamma(1+n/p)|C_p(t)|.
 \end{aligned}
\]
The body \(C_p(t)\) is compact and has positive volume, even for \(p<1\), by the spanning hypothesis and continuity. Hence Theorem 2 applies verbatim to its log volume, including equality and Hessian kernel.

For \(H=L\subset\mathbb R^m\), \(g_i(x)=|x_i|\) restricted to \(L\), this sublevel set is exactly \(L\cap\operatorname{diag}(e^{t_i})B_p^m\). The conclusion covers every finite \(p>0\), in particular the entire \(p>1\) conjecture of Nayar–Tkocz. The \(\ell_\infty\) case is the hard threshold statement (3), already a classical equivalent formulation of log-BM; its equality cases need not satisfy the same strictness because the smoothing kernel is absent (redundant hard constraints can create flat pieces). No such strictness claim is made at \(p=\infty\).

## 7. Density extensions, product strong B, and covariance

Direct differentiation of (1) under the stated smooth hypotheses gives
\[
 \partial_{t_i}\log Z=p_i\mathbb E X_i,\qquad
 \partial^2_{t_i,t_j}\log Z=p_i p_j\operatorname{Cov}(X_i,X_j)
       -\delta_{ij}p_i^2\mathbb E X_i.
\]
Here differentiation of \(X_i\) itself contributes the diagonal term. Negative semidefiniteness of the Hessian proves (2); Sections 4–5 give its exact equality cases.

For the product measure of densities proportional to \(e^{-|x_i|^{p_i}}\) on \(\mathbb R^m\), and a bounded symmetric convex body \(K\), write \(D_t=\operatorname{diag}(e^{t_i})\). Change variables from \(D_tK\) to \(K\): its measure is a positive constant times \(e^{\sum t_i}Z(-t)\), where the background in (1) is Lebesgue measure and \(g_i(x)=|x_i|\). Theorem 1 gives the strong \(B\)-property and, indeed, negative definite log-mass Hessian for this compact-body case. Strict bounded-body Hessian in the standard strong Gaussian B-theorem has earlier equality antecedents, notably Herscovici–Livshyts–Rotem–Volberg, *Stability and the equality case in the B-theorem*, arXiv:2305.17794; the Gaussian case is not a new strictness claim. This transfer extends the familiar Gaussian and certain Gaussian-mixture cases to all positive powers, including non-log-concave product densities with powers below one and powers above two.

One may also replace \(e^{-r^{p_i}}\) by any positive continuous nonincreasing \(\varphi_i(r)\) on \(r>0\) with \(s\mapsto\log\varphi_i(e^s)\) concave, assuming the resulting integrals finite and positive. To prove the inequality (not a general equality theorem), set \(A_i(s)=-\log\varphi_i(e^s)\), convex nondecreasing. Layer cake represents the factors by \(\int_{A_i(\log g_i(x)-t_i)}^\infty e^{-u_i}\,du_i\). The level constraint is \(g_i(x)\le e^{t_i+R_i(u_i)}\), where \(R_i(u_i)=\sup\{s:A_i(s)\le u_i\}\) is an extended concave increasing inverse, with empty supremum \(-\infty\) and possibly \(+\infty\). Its hypograph is the convex sublevel relation \(A_i(s)\le u_i\), with endpoint changes immaterial to the volume of positive finite threshold levels. As above, empty or zero thresholds give zero measure for a nontrivial gauge; infinite thresholds remove the corresponding constraint. Concavity and monotonicity of \(R_i\) now show that the intersection mass is jointly log-concave in \(t,u\), using (3) and its coordinatewise monotonicity (with infinite thresholds handled by monotone limits). Multiplication by \(\prod e^{-u_i}\) and integration via Prékopa–Leindler yields the claimed log-concavity. Values at \(g_i=0\) can be defined by limits, since their set is null on the full support for nonzero gauges. Compact support in a factor, such as a uniform interval density, can be treated by decreasing-threshold limits; for the exponential class the stronger equality theory above already applies.

## References and scope

- P. Nayar, T. Tkocz, *On a convexity property of sections of the cross-polytope*, Proc. Amer. Math. Soc. 148 (2020), 1271–1278, DOI 10.1090/proc/14777, arXiv:1810.02038v2. Theorem 1 \(p=1\), discussion immediately after it conjectures all \(p>1\), credits the elementary \(p=2\) case.
- C. Saroglou, *Remarks on the conjectured log-Brunn-Minkowski inequality*, arXiv:1311.4954, and *More on logarithmic sums of convex bodies*, arXiv:1409.4346, Mathematika 62 (2016); cube/box formulation and the volume-to-even-measure log-BM transfer are essential antecedents.
- Cordero-Erausquin, Fradelizi, Maurey, strong Gaussian \(B\)-theorem; Eskenazis–Nayar–Tkocz, *Gaussian mixtures: entropy and geometric inequalities*, Ann. Probab. 46 (2018), DOI 10.1214/17-AOP1242, Theorem 14 and examples on Gaussian mixtures, including product powers \(0<p\le1\); and Cordero-Erausquin–Rotem on rotation-invariant strong \(B\). These results cover important prior subranges, not the new unrestricted block section equality theorem.
- Herscovici–Livshyts–Rotem–Volberg, *Stability and the equality case in the B-theorem*, arXiv:2305.17794. Earlier standard strong Gaussian equality and stability.
- OpenAI, *The logarithmic Brunn–Minkowski conjecture*, 23 September 2026, Theorem 1.1 and family 091 exact formalization scope, pinned in Section 1. Proposition 2.1 also already gives the common even-integer power linear soft slab case (with Gaussian regularization, then monotone limit).

We emphasize the conditional full named section conjecture for finite powers, arbitrary block seminorm extension, exact linear-dependence equality criterion, and infinitesimal covariance rigidity. The hard box-section criterion, classical Gaussian/product-mixture subranges, common even-integer linear-form inequality from OpenAI Proposition 2.1, and original log-BM are not first results claimed here.
