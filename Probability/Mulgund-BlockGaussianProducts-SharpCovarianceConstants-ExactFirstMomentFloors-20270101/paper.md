# Gaussian product inequalities for vector-valued blocks: sharp covariance constants and exact first-moment floors

Blake Stone — January 1, 2027

## Abstract

We consider a finite family of Euclidean Gaussian blocks, each with standard Gaussian marginal, whose joint covariance is bounded below by a prescribed positive-semidefinite matrix. For arbitrary log-concave factors on the blocks, the exact first-variation obstruction is the minimum resultant length of vectors of prescribed lengths. The obstruction is sufficient globally whenever the covariance deficit annihilates the vector of Gaussian first moments. Consequently this is an exact classification whenever the Gram matrix obtained by compressing the covariance deficit against the block first moments has rank at least two. In the remaining positive-resultant case, we give a global sufficiency theorem for rank-one deficits with monotonicity only in the indicated nondominant block directions, and an explicit counterexample without it. The proof combines a vector-valued centering potential with the centered Gaussian forward–reverse Brascamp–Lieb theorem. Its covariance geometry uses the complete block diagonal, not just the individual scalar variances. For completely arbitrary positive-semidefinite joint covariance we determine the exact centered product constant as a maximal determinant on a direct sum of block subspaces, and obtain a positive quantitative lower bound at prescribed nonzero first moments exactly when the moment vector belongs to the range of the covariance. The contracted-diagonal specialization recovers Ammari’s recent common-barycenter factor.

## 1. Statements

Let \(E=\bigoplus_{i=1}^m E_i\), where \(E_i=\mathbb R^{d_i}\), \(d_i\ge1\), and let \(I_i\) be the identity on \(E_i\). Write \(I\) for the identity on \(E\). For each \(i\) let \(g_i:E_i\to[0,\infty)\) be measurable, finite-valued and log-concave, with strictly positive standard Gaussian mass
\[
 p_i=\int g_i\,d\gamma_{d_i}>0.
\]
Constants are allowed. Define the signed vector of normalized negative first moments
\[
 a_i=-p_i^{-1}\int xg_i(x)\,d\gamma_{d_i}(x),\qquad a=(a_1,\ldots,a_m)\in E.
\]
Given \(0\preceq B\preceq I\), put \(Q=I-B\), and let
\[
 {\cal C}(B)=\{R\succeq B:R=R^{\mathsf T},\ R_{ii}=I_i\ \text{for every }i\}.
\]
For any such covariance let \(P_R=\mathbb E_{X\sim N(0,R)}\prod_i g_i(X_i)\), so \(P_I=\prod_i p_i\). No restriction on singularity is imposed.

Introduce the \(m\times m\) positive-semidefinite compressed matrix
\[
 M_{ij}=\langle a_i,Q_{ij}a_j\rangle,\qquad
 \ell_i=\sqrt{M_{ii}},\qquad
 \delta=\left(2\max_i\ell_i-\sum_i\ell_i\right)_+.
\]

**Theorem 1.** For the above class:

1. \(P_R\ge P_I\) for all \(R\in{\cal C}(B)\) requires
\[
 a^{\mathsf T}Qa=\delta^2. \tag{1}
\]
This condition is equivalent to nonnegativity of the first variation at independence along every admissible covariance segment. If (1) fails, there are strictly violating positive-definite covariances arbitrarily close to \(I\).
2. If \(Qa=0\), then \(P_R\ge P_I\) for every \(R\in{\cal C}(B)\), strictly whenever \(Ra\ne a\).
3. In particular, if \(\operatorname{rank}M\ge2\), universal product comparison holds if and only if \(Qa=0\). More generally, when \(\delta=0\), the same equivalence holds, in every rank.
4. If (1) holds with \(\delta>0\), then \(M\) has rank exactly one. Its Gram vectors have the unique dominant vector opposed to every other nonzero vector. This describes precisely the possible exceptional geometry; in general the first-order test is not sufficient in this remaining case.

The next result covers a natural part of that exception. Write a vector \(v\in E\) in its blocks \(v_i\in E_i\).

**Theorem 2.** Suppose \(Q=vv^{\mathsf T}\ne0\) has rank one. When (1) holds with \(\delta>0\), reverse \(v\) globally if necessary so that there is a unique \(i_0\) with
\[
 s_{i_0}:=\langle a_{i_0},v_{i_0}\rangle>0,\quad
 s_j:=\langle a_j,v_j\rangle\le0\ (j\ne i_0),\quad
 A:=\sum_i s_i>0.
\]
Assume that for each \(j\ne i_0\), \(g_j\) is nondecreasing in the direction \(v_j\), meaning
\[
 g_j(x+t v_j)\ge g_j(x)\qquad (t\ge0)
 \tag{2}
\]
for almost every \(x\) for each fixed \(t\); the condition is automatic when \(v_j=0\). Then \(P_R\ge P_I\) for every admissible \(R\). No monotonicity assumption is needed on the dominant block. Together with Theorem 1 this gives a local-to-global principle throughout this rank-one directional class.

Without (2) there is no such general principle: already \(m=2,d_1=d_2=1\), the rank-one deficit \(Q=(1/2)\left(\begin{smallmatrix}1&-1\\-1&1\end{smallmatrix}\right)\), and \(g_1=\mathbf1_{[-4,-3]},g_2=\mathbf1_{[-2,-1]}\) satisfy (1) but violate product comparison at an admissible singular covariance. Such examples extend immediately to arbitrary dimensions by adjoining independent coordinates on which the factors are constant.

For any \(R\succeq0\) on \(E\), define
\[
 \mathfrak D(R)=
 \max_{\substack{F_i\text{ linear subspace of }E_i\\ F=\oplus_i F_i}}
 \det\!\left(P_F R|_F\right), \tag{2a}
\]
where \(P_F\) is orthogonal projection and the empty-dimensional determinant is one. This maximum exists: for each of the finitely many dimension profiles the product of Grassmannians is compact and the compressed determinant is continuous. In particular \(\mathfrak D(R)\ge1\).

**Theorem 3 (sharp centered product constant for arbitrary covariance).** For every \(R\succeq0\), without any diagonal normalization, all nonnegative log-concave factors centered with respect to the independent standard Gaussian blocks satisfy
\[
 P_R\ge \mathfrak D(R)^{-1/2}P_I. \tag{2b}
\]
The constant is optimal, even restricted to Gaussian factors, and also to indicators of origin-symmetric convex sets. For scalar blocks \(\mathfrak D(R)\) is exactly the largest principal minor (including the empty one). In arbitrary blocks, universal centered product comparison with constant one holds if and only if \(R_{ii}\preceq I_i\) for every \(i\).

**Theorem 4 (quantitative arbitrary covariance and moment compatibility).** Let \(R\succeq0\) be completely arbitrary and let the vector \(a\) consist of the given, possibly nonzero, Gaussian first moments. If \(a\in\operatorname{range}R\), then, with the Moore–Penrose inverse,
\[
 \boxed{\displaystyle
 P_R\ge \mathfrak D(R)^{-1/2}
 \exp\!\left[\tfrac12(\|a\|^2-a^{\mathsf T}R^\dagger a)\right]P_I .}
 \tag{2c}
\]
The lower bound is strictly positive relative to \(P_I\). In contrast, if \(a\notin\operatorname{range}R\), for this same prescribed vector \(a\) there exist factors that are indicators of compact Euclidean balls, of positive Gaussian mass, with precisely these first moments and \(P_R=0\). Thus membership in the range of \(R\) is the exact condition for a strictly positive uniform lower-bound constant at prescribed moments. We claim sharpness of (2c) in the centered case by Theorem 3, not necessarily for a fixed nonzero moment vector.

The equal-barycenter Gaussian intersection inequalities previously obtained by Nakamura–Tsuji and quantitatively strengthened by Ammari are recovered in §5 as special cases, not claimed as new.

These results are invariant under invertible changes of coordinates within each Gaussian block: for prescribed positive-definite marginal covariances \(S_i\), whiten the blocks, transform the floor by the same congruence, and use the whitened moments. We use standard marginals in the proof.

## 2. Exact first variation and block Gram geometry

Every admissible \(R\) has the form \(R=B+T\), where \(T\succeq0\) and the complete diagonal blocks satisfy \(T_{ii}=Q_{ii}\). The baseline is \(T=Q\). By differentiating the Gaussian density at the identity in any symmetric block-zero-diagonal direction \(H\),
\[
 \left.\frac d{dt}P_{I+tH}\right|_{t=0}
 =\tfrac12 P_I a^{\mathsf T}Ha. \tag{3}
\]
Indeed the derivative of the density is \((x^{\mathsf T}Hx-\operatorname{tr}H)/2\) times the standard density. The trace and diagonal blocks of \(H\) vanish, and each off-diagonal term factors under independent blocks into the two first moment vectors and the remaining Gaussian masses. Each log-concave factor has a global affine upper bound for its logarithm almost everywhere (as detailed in §3); the product is thus dominated by an exponential of a linear functional. This gives integrable Gaussian domination locally about the positive-definite identity.

Write \(D=\dim E\). Any such \(T\) has a factorization \(T=VV^{\mathsf T}\) with \(V:E\to E\), blocks \(V_i:E\to E_i\), and
\[
 V_iV_i^{\mathsf T}=Q_{ii},\qquad
 a^{\mathsf T}Ta=\left\|\sum_i V_i^{\mathsf T}a_i\right\|^2,\qquad
 \|V_i^{\mathsf T}a_i\|=\ell_i .
\]
Every prescribed configuration of vectors \(w_i\in E\) with \(\|w_i\|=\ell_i\) is realizable while preserving all the blocks \(Q_{ii}\): first take any \(V_i^0:E\to E_i\) with \(V_i^0(V_i^0)^{\mathsf T}=Q_{ii}\), such as the positive-semidefinite square root acting on its own coordinate subspace of \(E\). Then independently right-multiply \(V_i^0\) by an orthogonal operator taking \((V_i^0)^{\mathsf T}a_i\) to \(w_i\) in the transposed action. A zero-length vector needs no adjustment. Assemble the resulting maps into \(V\).

The minimum resultant norm for vectors of lengths \(\ell_i\) is \(\delta\). For \(m\ge2\), \(D\ge2\) so planar configurations suffice: the attainable resultant magnitudes after adding a length \(s\) to an interval \([L,H]\) of existing magnitudes have upper endpoint \(H+s\) and lower endpoint the distance from \(s\) to \([L,H]\). The union of the intervals \([|t-s|,t+s]\) as \(t\in[L,H]\) is connected. Starting with one vector yields the polygon formula by induction. The single-block case is immediate. Thus
\[
 \min_{T\succeq0,\ T_{ii}=Q_{ii}}a^{\mathsf T}Ta=\delta^2. \tag{4}
\]
Using (3) on the admissible segment \(I+t(T-Q)\), \(0\le t\le1\), proves the first-order characterization. The matrices along this segment are positive definite for \(t<1\), so a strictly negative derivative gives strict violating covariances arbitrarily close to \(I\).

For Gram vectors of \(Q\) itself, their matrix is exactly \(M\). If \(\delta=0\), equality at \(Q\) is equivalent to \(a^{\mathsf T}Qa=0\), hence to \(Qa=0\). If \(\delta>0\), one length is strictly larger than the sum of the others; equality in the reverse triangle inequality forces every other nonzero Gram vector to be antiparallel to this unique dominant vector. Zero vectors have no effect. Thus \(M\) has rank one, and the stated rank-at-least-two condition follows.

## 3. The vector centering potential

Fix one factor \(g\) on \(\mathbb R^k\) with positive Gaussian mass \(p\). Let \(U\) be the interior of its positive support. Log-concavity and positive mass give a nonempty open convex set \(U\); \(g\) is positive and continuous there, and zero outside \(\overline U\). Boundary representatives have no effect under any of the nonsingular marginal measures used below. Put
\[
 L(s)=\log\int g(x-s)\,d\gamma_k(x),\qquad
 a=-p^{-1}\int xg(x)\,d\gamma_k(x).
\]
At any interior point of the positive support, the finite concave function \(\log g\) has a supergradient; its supporting affine function bounds \(\log g\) above throughout the support interior. Since the boundary is Lebesgue-null, this gives \(g(x)\le C e^{\langle c,x\rangle}\) almost everywhere for a vector \(c\) and finite \(C>0\). In particular all Gaussian moments are finite, and the Gaussian convolution is positive and smooth for every \(s\) by local Gaussian domination after translation. Prékopa's theorem makes \(L\) concave. If \(\mathbb E_s\) is expectation under the density proportional to \(g(x-s)\varphi_k(x)\), differentiation gives
\[
 \nabla L(s)=-\mathbb E_s X,\qquad
 I_k+\nabla^2L(s)=\operatorname{Cov}_s(X)\succ0. \tag{5}
\]
The covariance is strictly positive-definite because the support contains an open ball. In particular \(\nabla L(0)=a\).

The normalized mean \(-a\) lies in \(U\). To see this, an expectation of an integrable random vector supported on the closed convex set \(\overline U\) belongs to that set, by separation. If it belonged to the boundary, a supporting affine hyperplane through it would be strictly separated from the random vectors in a positive-mass open subset of \(U\), while all other vectors would be on the same closed side. This contradicts the mean identity. Hence \(a\in{\cal D}:=-U\).

For \(b\in{\cal D}\), define
\[
 {\cal F}(b)=\min_{\alpha\in\mathbb R^k}\log\int
 e^{\langle\alpha,x\rangle}g(x-b)\,d\gamma_k(x)
 =\min_\alpha\{\tfrac12\|\alpha\|^2+L(b-\alpha)\}. \tag{6}
\]
The second formula is completion of the Gaussian square. Since \(b\in-U\), an open ball about zero lies inside the shifted positive support. On a smaller closed ball the continuous positive function \(g(x-b)\) has positive minimum. For \(\alpha\ne0\), a ball of fixed smaller radius centered a fixed distance along \(\alpha/\|\alpha\|\) lies in that ball and has \(\langle\alpha,x\rangle\ge c\|\alpha\|\) on it, with Gaussian measure bounded below uniformly in the direction. Thus the integral in (6) diverges as \(\|\alpha\|\to\infty\). Its logarithm is strictly convex in \(\alpha\), with Hessian the positive-definite covariance of the normalized tilted density. The minimizing vector \(\alpha(b)\) is unique and finite; the implicit function theorem makes it smooth. Stationarity and the envelope derivative give
\[
 \alpha(b)=\nabla L(b-\alpha(b)),\qquad \nabla{\cal F}(b)=\alpha(b).
 \tag{7}
\]
The potential is concave because it is the infimum over \(\alpha\) of concave functions of \(b\), and the trial \(\alpha=0\) yields \({\cal F}(b)\le L(b)\le \log C+\|c\|^2/2-\langle c,b\rangle\), an affine upper bound. At \(b=a\), \(\alpha=a\) solves the stationarity equation, so
\[
 {\cal F}(a)=\log p+\tfrac12\|a\|^2. \tag{8}
\]

At every finite boundary point \(b_0\in\partial{\cal D}\), the translated support \(b_0+\overline U\) lies in a closed halfspace \(\{x:\langle e,x\rangle\le0\}\) for some unit \(e\), by the supporting hyperplane theorem. Its boundary hyperplane has Gaussian measure zero. Thus
\[
 \int e^{t\langle e,x\rangle}g(x-b_0)\,d\gamma_k(x)\longrightarrow0
 \quad(t\to+\infty)
\]
by dominated convergence on the halfspace, dominated by the integrable Gaussian weight times the affine exponential upper bound for \(g(x-b_0)\). For each fixed \(t\) the integral is continuous as a function of \(b\), by (6). Taking \(t\) arbitrarily large first and then \(b\to b_0\) inside the domain shows \({\cal F}(b)\to-\infty\).

The optimizing factor
\[
 f_b(x)=e^{\langle\alpha(b),x\rangle}g(x-b)
 \tag{9}
\]
is log-concave with centered Gaussian first moment by stationarity, and Gaussian mass \(e^{{\cal F}(b)}\). All Gaussian absolute moments are finite because \(f_b\) is bounded above by a constant times an exponential of a linear functional. In fact it is bounded, as the following direct argument shows. For any centered log-concave \(f\) with this exponential bound, the function
\[
 s\longmapsto\log \int f(z)\varphi_k(z-s)\,dz
\]
is concave by Prékopa and differentiable with derivative zero at \(s=0\). It is therefore maximized at \(0\). Substituting \(z=(x+y)/2\) at \(s=x/2\) and using log-concavity gives
\[
 \int f(z)\varphi_k(z)\,dz
 \ge \int f(z)\varphi_k(z-x/2)\,dz
 =2^{-k}\int f((x+y)/2)\varphi_k(y/2)\,dy
 \ge 2^{-k}\sqrt{f(x)}\int\sqrt{f(y)}\,\varphi_k(y/2)\,dy .
\]
The last integral is finite and strictly positive by the exponential bound and positive mass. This bounds \(f\) uniformly, up to any immaterial boundary representative. It applies to (9).

Finally, if \(g(x+t v)\ge g(x)\) almost everywhere for each \(t\ge0\), then \({\cal F}(b-t v)\ge{\cal F}(b)\) for such \(t\), and \(b-tv\in{\cal D}\) whenever \(b\in{\cal D}\). The pointwise monotonicity says \(g(x-b+t v)\ge g(x-b)\), so a neighborhood of zero remains in the essential positive support and all the integrals before minimization increase. Taking the infimum over the same \(\alpha\)-space gives the asserted inequality.

## 4. Evaluating the exact centered block product constant

We use Milman–Nakamura–Tsuji, *The Gaussian Conjugate Rogers–Shephard Inequality*, arXiv:2602.07981v1, Theorem 1.10. In that forward–reverse Brascamp–Lieb theorem take the input dimensions \(d_i\), weights \(c_i=1\), standard covariance on each input, one output with \(L_1=\operatorname{Id}_E,d_1^{\rm weight}=1,\Gamma_1=R,\mathcal Q=0\), and output function \(h_1(x)=\prod_i f_i(x_i)\). Its pointwise condition is equality for these centered input functions. The Gaussian saturation constant in the estimate \(\prod_i\int f_i\,d\gamma_{d_i}\le C_R\mathbb E_R\prod_i f_i(X_i)\) is the supremum of
\[
 \left(\frac{\det(I+RH)}{\prod_i\det(I_i+A_i)}\right)^{1/2}
\]
over \(A_i\succeq0,H\succeq0\) with \(H\preceq A=\operatorname{diag}(A_i)\). Since \(\det(I+RH)=\det(I+R^{1/2}HR^{1/2})\), determinant monotonicity shows that for every fixed \(A\) the maximum occurs at \(H=A\). Thus the squared constant is exactly
\[
 C_R^2=\sup_{A=\operatorname{diag}(A_i),\ A_i\succeq0}
          \frac{\det(I+RA)}{\det(I+A)}. \tag{10}
\]
The cited theorem allows semidefinite output covariances, so no Gaussian density for \(R\) is needed. This is the exact block version of the saturation input used in Mulgund's Appendix B.1.

We now evaluate (10). Write \(W=A(I+A)^{-1}\), which ranges over all symmetric block-diagonal matrices \(0\preceq W\prec I\). Right multiplying \(I+RA\) by \((I+A)^{-1}\) gives
\[
 \frac{\det(I+RA)}{\det(I+A)}
 =\det(I-W+RW)=\det(I+(R-I)W).
\]
By continuity the supremum is unchanged on the compact closure \(0\preceq W\preceq I\). In any fixed orthonormal eigenbasis of the individual blocks \(W_i\), denote all the eigenvalues by \(w_1,\ldots,w_D\), \(0\le w_j\le1\), and express \(R\) in the same orthonormal basis. The \(j\)-th column of \(I+(R-I)W\) equals \(e_j+w_j(R-I)e_j\). Hence the determinant is affine separately in each \(w_j\). Its value on the cube is a convex combination of its values at cube vertices (successive affine interpolation in each coordinate). In particular it is at most one of these vertex values. At such a vertex, \(W=P_F\) is orthogonal projection onto a direct sum of subspaces of the blocks. Relative to \(F\oplus F^\perp\), the matrix \(I+(R-I)P_F\) is block triangular, with diagonal blocks \(P_F R|_F\) and the identity on \(F^\perp\). Its determinant is therefore exactly the compressed determinant in (2a), including when \(R\) is singular and when \(F\) is empty.

Conversely every block projection \(P_F\) is the limit of \(W=t(1+t)^{-1}P_F\) with \(t\to\infty\), arising from \(A=tP_F\). This proves
\[
 C_R^2=\mathfrak D(R). \tag{10a}
\]
Combining this elementary saturation-constant evaluation with the established centered forward–reverse theorem proves (2b).

The sharpness follows already from centered Gaussian test factors \(f_i(x)=\exp[-t\|P_{F_i}x\|^2/2]\) for any maximizing \(F=\oplus_iF_i\). The squared ratio of independent to joint integrals is exactly the determinant quotient in (10). Letting \(t\to\infty\) gives \(\mathfrak D(R)\). The centered inequality is also sharp for indicators of symmetric convex cylinders: choose the maximizing \(F\), which has nonsingular compressed covariance if nonempty because its determinant is at least one. For each \(i\) use the cylinder \(\{x\in E_i:\|P_{F_i}x\|\le\epsilon\}\). Its joint event is the product of the small balls in \(F_i\) under the Gaussian on \(F\), and its independent counterpart is the same product under the standard Gaussian on \(F\). Their ratio converges as \(\epsilon\downarrow0\) to the ratio of the two continuous positive densities at zero, \(\mathfrak D(R)^{-1/2}\). Empty block subspaces impose no condition. If the entire maximizing \(F\) is empty, constant factors or whole-space indicators attain equality. Compact symmetric convex sets can alternatively approximate these cylinders by increasing bounded truncations.

When \(R_{ii}\preceq I_i\), block Hadamard–Fischer applied to \(I+A^{1/2}RA^{1/2}\) gives
\[
 \det(I+RA)\le\prod_i\det(I_i+A_i^{1/2}R_{ii}A_i^{1/2})
 \le\prod_i\det(I_i+A_i),
\]
so \(\mathfrak D(R)=1\) by (10a). Conversely if some \(R_{ii}\) has an eigenvalue greater than one, choose its eigenline as the only nonzero subspace \(F_i\) in (2a); this gives \(\mathfrak D(R)>1\), and sharpness excludes constant one. For scalar blocks the subspace choices are exactly coordinate subsets, proving the stated principal-minor formula. The full block subspace formulation is needed for rotation invariance in the higher-dimensional blocks.

## 5. A general variational trial criterion

For any \(R=CC^{\mathsf T}\) with possibly rectangular \(C\), let \({\cal F}_i\) and \({\cal D}_i\) be the block potentials and domains above. Suppose \(y_0\) is any vector such that \(b_0=Cy_0\) belongs blockwise to the domains. Then
\[
 P_R\ge \mathfrak D(R)^{-1/2}\exp J(y_0),\qquad
 J(y)=\sum_i{\cal F}_i((Cy)_i)-\tfrac12\|y\|^2. \tag{11}
\]
In the normalized marginal case of Theorems 1–2, \(\mathfrak D(R)=1\), so a trial with \(J(y_0)\ge\log P_I\) proves product comparison.

Indeed maximize \(J(y)=\sum_i{\cal F}_i((Cy)_i)-\|y\|^2/2\) on the open convex preimage of the product domain. The trial lies inside this nonempty domain. Each potential has an affine upper bound, so the negative quadratic is coercive at infinity, and at any finite boundary point of the preimage at least one block reaches a boundary of its domain, giving \(J\to-\infty\). Hence the superlevel set at \(J(y_0)\) is compact inside the domain and an interior maximizer \(y_*\) exists. Set \(b=Cy_*,\alpha_i=\nabla{\cal F}_i(b_i)\). Stationarity gives
\[
 y_*=C^{\mathsf T}\alpha,\quad b=R\alpha,\quad
 \|y_*\|^2=\alpha^{\mathsf T}R\alpha .
\]
Apply (2b) to the centered factors \(f_{b_i}\) from (9). The exact Gaussian shift identity is
\[
 e^{\alpha^{\mathsf T}R\alpha/2}P_R
 =\mathbb E_R\!\left[e^{\langle\alpha,X\rangle}\prod_i g_i(X_i-b_i)\right]
 \ge \mathfrak D(R)^{-1/2}\exp\!\left(\sum_i{\cal F}_i(b_i)\right).
\]
Completion of the square with \(X=CZ\) for a standard Gaussian lift proves the equality even if \(R\) is singular. Therefore \(P_R\ge \mathfrak D(R)^{-1/2}e^{J(y_*)}\ge\mathfrak D(R)^{-1/2}e^{J(y_0)}\), proving (11).

When \(Qa=0\), write \(R=B+VV^{\mathsf T}\) and choose \(C=[B^{1/2}\ V]\) and \(y_0=(B^{1/2}a,0)\). Then \(Cy_0=Ba=a\), \(\|y_0\|^2=a^{\mathsf T}Ba=\|a\|^2\). Formula (8) gives \(J(y_0)=\log P_I\). The trial criterion proves Theorem 1(2). Moreover the gradient at this trial is
\[
 \nabla J(y_0)=C^{\mathsf T}a-y_0=(0,V^{\mathsf T}a).
\]
If \(Ra\ne a\), then \(Ta\ne0\), where \(T=VV^{\mathsf T}\), so \(V^{\mathsf T}a\ne0\). The trial is interior and cannot maximize \(J\), giving strict comparison. The first-variation analysis completes the classification.

For Theorem 4 suppose \(a\in\operatorname{range}R=\operatorname{range}C\), without any diagonal restrictions. Choose the minimum-norm solution \(y_0\) of \(Cy_0=a\). The ordinary pseudoinverse identity gives \(\|y_0\|^2=a^{\mathsf T}R^\dagger a\) (for example, expand a singular-value decomposition of \(C\)). Thus (8) and (11) give (2c). This also ensures that the linear support of each Gaussian marginal intersects the interior of \(g_i\)'s support, since it contains \(-a_i\). Changes of indicator boundary representatives are then harmless even for these contracted singular marginals: the boundary of a full-support-dimensional convex set intersects this subspace in a relative-null set whenever its interior meets the subspace. More explicitly, every ray from the interior point inside the subspace meets the boundary in at most one finite point, so relative polar coordinates give zero measure. The same reasoning applies to the optimizing centered factors on marginal subspaces; their interiors contain the origin. More generally, the trial condition in (11) ensures each original marginal support contains the interior point (- (Cy_0)_i) of the corresponding positive support. Thus the shift equality and all comparisons in that argument are independent of null boundary representatives.

To prove the converse compatibility assertion in Theorem 4, let the prescribed \(a\) lie outside the closed subspace \(L=\operatorname{range}R\). Set \(\eta=\operatorname{dist}(-a,L)>0\). For each block and each radius \(\epsilon>0\) there exists a ball \(K_i=B(c_i,\epsilon)\) whose normalized standard Gaussian barycenter is exactly \(-a_i\). Indeed let \(m_i(c)\) be that barycenter for the ball of center \(c\). It depends continuously on \(c\) by dominated convergence for the moving balls, whose boundaries have Gaussian measure zero. Also \(\|m_i(c)-c\|\le\epsilon\) because the ball is convex. The continuous map \(c\mapsto -a_i+c-m_i(c)\) sends the closed \(\epsilon\)-ball about \(-a_i\) into itself. Brouwer's fixed point theorem supplies \(c_i\) with \(m_i(c_i)=-a_i\). Consequently \(K_i\subset B(-a_i,2\epsilon)\) and has positive Gaussian mass. Choose \(2\epsilon\sqrt m<\eta\). Then the product of the \(K_i\) is disjoint from \(L\). Taking their indicators gives exactly the desired moments and \(P_R=0\). This establishes the claimed sharp qualitative compatibility threshold.

**Common-barycenter specialization and prior.** If \(K_i\subset\mathbb R^n\) have common Gaussian barycenter \(b\) under positive-definite covariances \(S_i\), and positive-definite \(S_0\preceq S_i\) for all \(i\), let \(g_i(z)=\mathbf1_{K_i}(S_i^{1/2}z)\) and take the joint blocks \(X_i=S_i^{-1/2}S_0^{1/2}Z\) with one standard \(n\)-dimensional Gaussian \(Z\). Then \(R_{ii}=S_i^{-1/2}S_0 S_i^{-1/2}\preceq I\), \(a_i=-S_i^{-1/2}b\), and \(Cy_0=a\) with \(y_0=-S_0^{-1/2}b\). This lift has full column rank, so its solution is unique and of minimum norm. Since its diagonal blocks are contracted, \(\mathfrak D(R)=1\) by Theorem 3. Formula (2c) is exactly
\[
 \gamma_{S_0}\!\left(\bigcap_i K_i\right)
 \ge
 \exp\!\left[
 \tfrac12 b^{\mathsf T}\left(\sum_i S_i^{-1}-S_0^{-1}\right)b
 \right]\prod_i\gamma_{S_i}(K_i).
\]
The case without the factor for two sets of common barycenter was previously proved by Nakamura–Tsuji (solving Szarek–Werner Problem 2), and this quantitative inequality for general covariances and common barycenter is precisely Ammari's Theorem 4.4, with Corollary 4.3 its two-standard-marginal version. Our contribution here is the arbitrary block joint-covariance comparison (2c), which permits different block dimensions and arbitrary compatible first moments, and the covariance-floor classification. We do not claim a first proof of the common-barycenter theorem or its sharp factor.

## 6. Rank-one directional exception and counterexample

Under the hypotheses of Theorem 2, choose \(R=B+VV^{\mathsf T}\) as before. Since \(V_iV_i^{\mathsf T}=v_i v_i^{\mathsf T}\), each nonzero block map has the form \(V_i=v_i w_i^{\mathsf T}\) for a unit vector \(w_i\) in the common factorization space: its image is contained in the span of \(v_i\), and its squared singular value is \(\|v_i\|^2\). If \(v_i=0\), take \(V_i=0\) with any unit \(w_i\). Since \(s_{i_0}>0\), the dominant block is nonzero. Put
\[
 y_0=(B^{1/2}a,A w_{i_0}),\qquad C=[B^{1/2}\ V].
\]
Here \(Qa=Av\), \(a^{\mathsf T}Qa=A^2\), so \(\|y_0\|^2=a^{\mathsf T}Ba+A^2=\|a\|^2\). Its block images are
\[
 (Cy_0)_i=a_i-A(1-\langle w_i,w_{i_0}\rangle)v_i.
\]
The dominant image is exactly \(a_{i_0}\). Every other image is a nonnegative displacement along \(-v_j\) away from \(a_j\). By (2) and the last assertion of §3, it belongs to the potential domain and its potential is at least \({\cal F}_j(a_j)\). Hence \(J(y_0)\ge\log P_I\) by (8), and the trial criterion proves Theorem 2.

For the counterexample in Theorem 1, \(a_1,a_2>0\) are the negatives of the standard Gaussian conditional means on the two negative intervals. With \(B=J_2/2\), \(Q=I-B\), the two Gram vectors are opposed and
\[
 a^{\mathsf T}Qa=(a_1-a_2)^2/2=\delta^2 .
\]
The singular correlation \(R=J_2\succeq B\) identifies the two coordinates almost surely. The supports are disjoint, hence \(P_R=0<P_I\). The failure also persists along admissible positive-definite covariances tending to \(J_2\), by weak convergence and the fact that all interval boundaries have zero mass under the standard Gaussian marginals. Thus the exceptional first-order geometry cannot by itself prove universal comparison without directional restrictions.

## 7. Scope and sources

Theorem 1 classifies every block-deficit configuration having either vanishing polygon minimum or compressed rank at least two. The remaining positive polygon-minimum case has compressed rank one; Theorem 2 addresses the natural globally rank-one directional-monotonicity regime, but does not classify every nonmonotone family in that regime, or every covariance floor whose compressed moment matrix has rank one. Those limitations are essential in view of the counterexample. The block dimensions and the entire positive-semidefinite floor are otherwise unrestricted.

- S. Nakamura, H. Tsuji, *The Gaussian correlation inequality for centered convex sets and the case of equality*, arXiv:2504.04337v3, centered and common-barycenter Gaussian correlation, solving Szarek–Werner Problem 2.
- B. Ammari, *Sharp Gaussian Brunn-Minkowski inequalities*, arXiv:2611.22749v1, https://arxiv.org/html/2611.22749v1 , Corollary 4.3 and Theorem 4.4 explicitly establish the quantitative common-barycenter intersection theorem recovered in §5, with equality discussion in Theorem 4.6.
- E. Milman, S. Nakamura, H. Tsuji, *The Gaussian Conjugate Rogers–Shephard Inequality*, arXiv:2602.07981v1, https://arxiv.org/html/2602.07981v1 , Theorem 1.10 gives the centered Gaussian forward–reverse Brascamp–Lieb principle used in §4, including semidefinite output covariance.
- A. Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, https://arxiv.org/html/2607.14087v4 , Lemma 4.1, Appendix B.1, Proposition 5.3 and §5.3 give the scalar centered product and truncated-exponential centering mechanism; Open Problem 8.3 concerns a scalar rank-one covariance floor.
- Our preceding scalar orthant, monotone log-concave, and nonmonotone active-rank notes prove the scalar Gram and centering classification; the present paper extends the conditional geometry, potential and trial arguments to genuinely vector-valued marginal blocks. The previous disjoint-interval example is reproduced to show the same scope boundary.
- Classical Prékopa marginal log-concavity, the Hadamard–Fischer determinant inequality, completion of the Gaussian square and differentiation at independence are used directly.

The centered forward–reverse Gaussian product inequality and Gaussian saturation, along with the prior common-barycenter comparison, are established antecedents. The scope of this paper is the explicit block-subspace determinant evaluation of that saturation constant, its extension to quantitative compatible noncentered first moments and the covariance-floor classification. Current and historical priority review did not locate an equivalent arbitrary block floor criterion or an explicit block-subspace maximum formula for this saturation.
