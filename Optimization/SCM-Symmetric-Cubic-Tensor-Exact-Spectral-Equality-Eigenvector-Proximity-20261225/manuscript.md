# Real-complexity classification for symmetric cubic tensor eigenvectors and spectral comparisons

Private review candidate, December 25, 2026. Blake Stone (AI-assisted research). Do not treat as a priority claim until independent proof and further literature review.

## 1. Target, results, and scope

Schaefer–Cardinal–Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, arXiv:2407.18006, published in Bolyai Society Mathematical Studies (2026), DOI 10.1007/978-3-032-10503-5_5, asks at entry A27 (p. 47 of the arXiv PDF) about symmetric tensor eigenvalue complexity, at A-Open10 (p. 85) about proximity to a tensor eigenvector, and at A-Open11 (same page) about a positive tensor singular value and spectral-norm upper bound. We use explicit rational tensors and polynomial-time many-one reductions in the ordinary bit model.

For a symmetric rational order-three tensor \(A\) of dimension \(d\), write its trilinear form as \(A(u,v,w)\), its diagonal cubic as \(C_A(u)=A(u,u,u)\), and its contraction as the vector \(A(u,v,\cdot)\). Thus \(A(u,u,\cdot)=\nabla C_A(u)/3\). Its real Euclidean spectral norm is

\[
N(A)=\max_{\|u\|=\|v\|=\|w\|=1}|A(u,v,w)|.
\]

By Banach's theorem for symmetric real tensors, \(N(A)=\max_{\|u\|=1}|C_A(u)|\). Since cubic forms are odd, this is also their nonnegative maximum on the unit sphere.

We prove:

1. Deciding whether there is a nonzero real vector \(u\) with \(A(u,u,\cdot)=0\) is \(\exists\mathbb R\)-complete even for fully symmetric tensors. Imposing \(\|u\|=1\) does not change this zero-eigenvalue problem.
2. For each fixed rational \(\lambda\), including zero, deciding whether there is an eigenvector \(u\) satisfying \(A(u,u,\cdot)=\lambda u\) within Euclidean distance \(1/10\) of the fixed rational unit center \((3/5,4/5,0,\ldots,0)\) is \(\exists\mathbb R\)-complete, both with and without imposing \(\|u\|=1\).
3. For fully symmetric rational cubic tensors, deciding whether the Euclidean spectral norm is \(\ge1\) or \(>1\) is \(\exists\mathbb R\)-complete, while deciding whether it is \(\le1\) or \(<1\) is co-\(\exists\mathbb R\)-complete. Exact equality \(N(A)=1\) is complete for the intersection-of-languages class
\[
D_{\mathbb R}=\{L_1\cap L_2:L_1\in\exists\mathbb R,\ L_2\in\operatorname{co}\exists\mathbb R\}.
\]
The same classifications hold at any fixed positive rational threshold by scaling the tensor; allowing the positive rational threshold as part of the input does not change the classes. In particular, the upper-bound decision belongs to the universal rather than the existential class; calling it \(\exists\mathbb R\)-complete would require equality of those two classes.
4. Deciding existence of a unit eigenvector of a fully symmetric rational cubic tensor with prescribed fixed nonzero rational eigenvalue is \(\exists\mathbb R\)-complete. Deciding existence of three unit vectors \(u,v,w\) satisfying the three Euclidean singular equations
\[
A(v,w,\cdot)=\sigma u,\quad A(u,w,\cdot)=\sigma v,\quad A(u,v,\cdot)=\sigma w
\]
is \(\exists\mathbb R\)-complete already for fully symmetric rational tensors and a fixed positive rational \(\sigma\). These hold under the promise \(N(A)\le|\lambda|\) and \(N(A)\le\sigma\), respectively.

The following interpretation details are important. The source A-Open10 input list omits the comparison vector \(x\) that appears in its question. If both comparison vector and eigenvector are unconstrained existential choices, the proximity clause imposes nothing: take the comparison vector equal to the eigenvector. The natural specified-center formulation, as in the source's analogous A5 fixed-point proximity question, is the one in item 2; the literal free-center interpretation reduces to eigenvector existence and item 1 gives hardness already for \(\lambda=0\). Hillar–Lim's separate approximation-algorithm question is not equated to this decision problem.

Likewise, Hillar–Lim (2013), Definition 6.1, equation (20), prints only nonzero vectors for its \(\ell^2\) singular equations. Without normalization any nonzero real tensor admits every positive rational singular value: a nonzero stationary maximum on the product of spheres gives a positive value \(s\); scale all three unit vectors by \(\sigma/s\). The zero tensor admits none. Their derivation by optimizing over unit spheres and their proof of Theorem 6.5 use the normalized interpretation explicitly. Item 4 answers that intended nontrivial Euclidean problem, not the unnormalized trivial one. The \(\ell^3\) singular-vector equations are a different convention and are not addressed. Similarly, a fully symmetric nonzero real cubic tensor has both signs of each nonzero rational eigenvalue in the unnormalized equation by scaling a nonzero extremizing vector; our global nonzero-eigenvalue hardness concerns unit vectors. The proximity hardness itself does not require normalization.

### Prior-art boundary

Majumdar, *Tensor Spectral Threshold is \(\exists\mathbb R\)-Hard*, arXiv:2605.00917 (April 30, 2026), gives an order-four threshold hardness reduction based on homogeneous feasibility and quartic maximization. His precise theorem 5.8 and corollary 6.3 use the nonstrict lower threshold \(\ge\). Schachter, *Two Cubic Equations over the Reals: Generic Solvability and \(\exists\mathbb R\)-Completeness*, SSRN DOI 10.2139/ssrn.7206341, posted July 30, 2026, explicitly gives symmetric order-three spectral lower-threshold hardness. The primary abstract describes exact rational sum-of-squares extraction and degree descent from quartic to cubic maximization. Its mechanism is close to our rational Gram and cubic maximum identity, and its exact saturation construction appears to imply the promised positive normalized eigen/singular hardness by stationarity. We make **no first claim for general spectral-threshold hardness, the basic degree descent, or corollaries already implicit in that construction**. Bläser–Dutta–Jindal, *Problems from Optimization and Computational Algebra Equivalent to Hilbert's Nullstellensatz*, SODA 2026, arXiv:2510.19704v2, Theorem 2.3, proves completeness for the universal theory of deciding biquadratic nonnegativity, equivalently existential completeness of strict negativity of a homogeneous biquadratic form. Composing that prior with Schachter's rational degree descent (or with the transparent identity in Section 5 below and a rational Gram factorization) yields the strict spectral lower threshold and nonstrict upper threshold too. Thus **none of the four basic norm-inequality hardness classifications is claimed new in isolation**. The distinct candidate is the exact norm equality classification and the full sign-separation construction supporting it, together with the direct symmetric zero-eigenvalue and fixed-center eigenvector proximity gadgets. Pearson–Zhang, *The Nearest Zero Eigenvector of a Weakly Symmetric Tensor from a Given Point*, Mathematics 12 (2024), 705, DOI 10.3390/math12050705, specifically treats distance bounds for the nearest zero eigenvector from a supplied point under an existence assumption; this prior fixes the natural proximity interpretation but is not an existential-complexity classification. None of these distinct claims is asserted as historical priority beyond the bounded search. The full Schachter manuscript was not accessible in the current source check; its primary abstract and the earlier Majumdar full theorem were checked.

The direct prior gate searched WRS's title/summary index for arXiv:2407.18006 (zero) and tensor eigenvector approximation, symmetric tensor eigenvalue complexity, tensor singular value real complexity, tensor spectral norm hardness (only unrelated quantum or spectrahedra results, or zero). Direct proof text queries tensor eigenvector approximation completeness, symmetric tensor eigenvalue homogeneous quadratic feasibility, tensor singular value existential completeness, and tensor spectral norm existential theory reals returned no matching pages. Targeted conventional, Zenodo and repository-indexed web searches found the above important existing norm-threshold papers. Internal repository code searches of blakestone-x/math for the named source, authors, eigenvector and singular-value complexity found no matching result. These are provisional search facts and not proof of priority.

## 2. A bounded quadratic feasibility source

We use the established \(\exists\mathbb R\)-complete ETR-INV decision problem of Abrahamsen–Adamaszek–Miltzow, *The Art Gallery Problem is \(\exists\mathbb R\)-complete*, JACM 69 (2021), arXiv:1704.06969, Definition 5 in the preprint: variables \(X_i\in[1/2,2]\) and equations \(X_i=1\), \(X_i+X_j=X_k\), \(X_i X_j=1\). Repeated indices are allowed. Assume at least one variable, without loss.

Put \(v_i=X_i/2\). Enforce the original range by introducing real slack variables \(a_i,b_i\) and two quadratic equations
\[
v_i-1/4=a_i^2,\qquad 1-v_i=b_i^2.
\]
Transform the original equations to \(v_i=1/2\), \(v_i+v_j=v_k\), \(4v_i v_j=1\). Let \(q_1,\ldots,q_h\) be the left sides of all these equations, and let \(V\in\mathbb R^m\) collect \(v,a,b\). Here \(m=3\) times the original number of variables. Every real solution has all coordinates in \([-1,1]\); conversely a solution of ETR-INV extends to one of the displayed quadratic system by taking square roots of the nonnegative slacks. All coefficients are rational of bounded bit length and there are polynomially many constraints and variables.

Multiplying each equation by a common positive integer as needed, we may assume integer coefficients. The polynomial \(f(V)=\sum_i q_i(V)^2\) is nonnegative globally, degree at most four, and zero somewhere if and only if the original instance is satisfiable. All of its real zeros lie in the closed cube \([-1,1]^m\).

For use in a homogeneous problem, introduce a scalar \(t\) and a further variable \(b\) (distinct from the bound slack coordinates). Set
\[
Q_i(t,V)=t^2 q_i(V/t),\qquad
Q_0(t,V,b)=\|V\|^2+b^2-mt^2.
\]
Expressions \(t^2q(V/t)\) mean their polynomial homogenizations, defined also at \(t=0\), independent of \(b\) in the first family. These are homogeneous quadratics. If all vanish and \(t=0\), then \(V=b=0\). Hence any nonzero common zero has \(t\ne0\) and dehomogenizes to a solution \(V/t\). Conversely a bounded solution \(V\) extends with \(t=1\), \(b=\sqrt{m-\|V\|^2}\). Thus nontrivial common zero feasibility of homogeneous quadratic forms is \(\exists\mathbb R\)-hard, with an explicit polynomial construction (the general completeness result is already credited to Schaefer 2013 and the Compendium A6). We will denote an arbitrary such homogeneous system by \(Q_j(x)=0\).

## 3. Direct symmetric zero-eigenvalue reduction

Introduce a multiplier vector \(y\) with one coordinate per constraint and an extra real scalar \(s\). Form the homogeneous cubic
\[
F(x,y,s)=\sum_j y_j Q_j(x)+s\|y\|^2+s^3/3 .
\]
Its partial derivative in \(s\) is \(\|y\|^2+s^2\). Thus a real zero of its full gradient must have \(y=s=0\). Derivatives in the \(y_j\) coordinates then give \(Q_j(x)=0\), and those in \(x\) automatically vanish. In particular,
\[
\nabla F(x,y,s)=0,\quad (x,y,s)\ne0
\quad\Longleftrightarrow\quad y=s=0,\ x\ne0,\ Q_j(x)=0\text{ for all }j.
\]
Choose the unique symmetric rational order-three tensor whose diagonal polynomial is \(3F\). Explicitly, divide the coefficient of each monomial among its one, three, or six distinct permutations of indices. This polynomial-time construction gives \(A(U,U,\cdot)=\nabla F(U)\). It establishes item 1, including normalization because the zero equations are homogeneous. Membership in \(\exists\mathbb R\) is immediate from their quadratic equations together with \(\|U\|^2>0\), or with \(\|U\|^2=1\).

The coercive derivative in the extra coordinate is essential: naive multiplier constructions would have spurious nonzero solutions supported only on multipliers. The result does not require or assume a generic or nonsingular tensor.

## 4. Fixed-center proximity, even for a positive eigenvalue and unit vectors

Use the bounded nonhomogeneous system \(q_i(V)=0\) from Section 2, not the augmented homogeneous system. Let
\[
t_0=3/5,\quad s_0=4/5,\quad L=100(m+1),\quad
c=\frac{t_0-s_0^2/(2t_0)}{t_0^2}.
\]
Writing \(v\in\mathbb R^m\) for the now scaled variables, define the homogeneous quadratics
\[
P_i(t,v)=t^2q_i(Lv/t)
\]
by polynomial homogenization. For any fixed rational \(\lambda\), define the homogeneous cubic in independent scalar variables \(t,s\) and vector variables \(v,y\) by
\[
F_\lambda(t,s,v,y)
=\frac{\lambda c}{3}t^3+
 \frac{\lambda t}{2t_0}(s^2+\|v\|^2+\|y\|^2)
 +\sum_i y_i P_i(t,v).
\]
As before define the symmetric rational tensor with diagonal cubic \(3F_\lambda\). The desired eigenvector equation is \(\nabla F_\lambda(U)=\lambda U\).

Take the specified center \(U_0=(t_0,s_0,0,0)\), of norm one. Suppose an eigenvector lies at distance \(<1/10\) from \(U_0\). Then \(t>0\) and \(s>0\). The \(s\)-derivative equation is
\[
\lambda(t/t_0)s=\lambda s .
\]
For \(\lambda\ne0\), this forces \(t=t_0\). The \(y_i\)-derivative equation is
\[
\lambda(t/t_0)y_i+P_i(t,v)=\lambda y_i .
\]
Thus \(P_i(t,v)=0\) for every \(i\); this is also immediate when \(\lambda=0\), without first pinning \(t\). Since \(t\ne0\), \(Lv/t\) solves the original bounded system. This implication did not use unit normalization.

Conversely, given a solution \(V\in[-1,1]^m\), set
\[
t=t_0,\quad v=t_0V/L,\quad y=0,\quad s=\sqrt{s_0^2-\|v\|^2}.
\]
Then \(\|v\|\le t_0\sqrt m/L<1/100\) and \(s>0\), so all expressions are real. This vector has norm one by construction and satisfies \(P_i(t,v)=0\). The derivatives with respect to \(s,v,y\) give exactly \(\lambda s,\lambda v,0\), respectively, and the derivative with respect to \(t\) is
\[
\lambda c t_0^2+\lambda(s^2+\|v\|^2)/(2t_0)
=\lambda c t_0^2+\lambda s_0^2/(2t_0)
=\lambda t_0.
\]
All terms involving \(y\) vanish. Moreover
\[
0\le s_0-s=\frac{\|v\|^2}{s_0+s}\le\|v\|^2/s_0,
\]
so the squared center distance is at most \(10^{-4}+10^{-8}/s_0^2<10^{-2}\). This verifies the required strict distance, including for \(\lambda=0\). The square root is part of an existential witness, not a number the reduction must compute.

The construction uses rational coefficients with polynomial bit length: homogenization at degree two and scaling by \(L\) produce coefficients bounded in bit length by the input coefficient length plus \(O(\log m)\), besides the fixed rational \(\lambda,t_0,c\). The center is an input of the promised fixed form. Membership is obtained by adjoining the squared-distance strict polynomial inequality and optionally the quadratic unit equation to the contraction equations. This proves item 2. The hardness persists under the promise that at least one eigenvector with the requested eigenvalue exists, even with unit normalization. Add one independent coordinate \(d\) and the term \(\lambda d^3/3\) to (F_lambda), and append a zero to the center. The dummy-only point \(d=1\) with all original coordinates zero is always a unit eigenvector with eigenvalue \(\lambda\). Any vector near the center still has \(t,s>0\) and satisfies the original contraction equations unchanged. A yes witness above extends by \(d=0\); conversely, the original reverse implication did not require that the original coordinates alone have unit norm. This directly covers the nearest-eigenvector setting even when the eigenvalue's existence is promised.

## 5. A rational cubic norm identity

Here is a convenient exact degree descent (the general lossless quartic-to-cubic method is explicitly prior to this work, as described in Section 1). Let \(B\) be any rational linear map from real \(n\times n\) matrices, with their Frobenius norm, to a real Euclidean space \(\mathbb R^r\). Define the rational cubic on the orthogonal direct sum of \(\mathbb R^n,\mathbb R^r,\mathbb R^2\) by
\[
C_B(x,z,a,b)=\frac32\{\langle B(xx^T),z\rangle+(a+b)\|x\|^2\}.
\]
Let \(A_B\) be the fully symmetric rational tensor with diagonal form \(C_B\). We have exactly
\[
N(A_B)^2=\frac{2+\max_{\|w\|=1}\|B(ww^T)\|^2}{3}. \tag{1}
\]
Indeed, put \(\rho=\|x\|^2\). When \(\rho>0\), \(x=\sqrt\rho\,w\) with \(\|w\|=1\). The remaining variables \((z,a,b)\) have squared norm \(1-\rho\) on the unit sphere. The maximum absolute value of the cubic for that \(\rho,w\) is
\[
\frac32\rho\sqrt{1-\rho}\sqrt{\|B(ww^T)\|^2+2}
\]
by the Euclidean Cauchy–Schwarz inequality, with equality by choosing the remaining vector proportional to \((B(ww^T),1,1)\). At \(\rho=0,1\) the value is zero. The maximum of \(\rho\sqrt{1-\rho}\) on \([0,1]\) is \(2/(3\sqrt3)\), attained at \(\rho=2/3\). Combine this with Banach's theorem to obtain (1). The extra two scalar variables remove the irrational threshold normalization: no square roots need appear in the rational tensor data. This is not a claim that the earlier degree descent was unknown.

## 6. Exact saturation and normalized critical values

Take the homogeneous quadratic system \(Q_j(w)=0\) from Section 2 on \(\mathbb R^n\). Every \(Q_j(w)=w^T H_jw\) for a rational symmetric matrix \(H_j\). In the ambient real vector space of \(n\times n\) matrices, let
\[
E=\{X=X^T: \langle H_j,X\rangle_F=0\text{ for all }j\}.
\]
Let \(P\) be the orthogonal projector to \(E\) for the Frobenius inner product, viewed as a rational matrix on the \(n^2\) matrix coordinates. Its rationality and polynomial bit complexity follow by computing a rational basis for the homogeneous linear equations defining \(E\): if \(U\) is the full-column-rank matrix of basis vectors, then \(P=U(U^TU)^{-1}U^T\); for the zero subspace set \(P=0\). Exact Gaussian elimination on polynomial-size rational matrices has polynomial bit complexity, for instance by bounding cleared-denominator minors and using fraction-free elimination.

For unit \(w\), \(\|ww^T\|_F=1\), so \(\|P(ww^T)\|_F\le1\), with equality if and only if \(ww^T\in E\). The latter is equivalent to all \(Q_j(w)=0\). Nonzero homogeneous solutions can be normalized. The sphere is compact, so either the maximum projection norm is one (yes instance) or is strictly less than one (no instance). Apply (1) with \(B=P\), obtaining a fully symmetric rational cubic tensor \(S\) such that
\[
N(S)\le1,\quad N(S)=1\ \Longleftrightarrow\ \text{instance satisfiable}. \tag{2}
\]
This proves hardness of \(N(S)\ge1\) and \(N(S)<1\) for the corresponding complementary classes; their classifications were already implicit in earlier spectral threshold hardness. The important useful feature here is the explicit upper-bound saturation promise.

On that promise, a unit eigenvector \(u\) with \(S(u,u,\cdot)=u\) implies \(C_S(u)=1\) and \(N(S)\ge1\). If \(N(S)=1\), take a maximizer of \(C_S\) on the unit sphere, equal to one by oddness. The Lagrange multiplier condition and the cubic Euler identity give \(\nabla C_S(u)=3u\), hence \(S(u,u,\cdot)=u\). This also gives a normalized singular triple \((u,u,u)\) with value one. Conversely any such unit singular triple with value one implies \(S(u,v,w)=1\) by multiplying the first equation by \(u\). Thus, under the promise \(N(S)\le1\), the two respective existence problems are equivalent to (2). Scaling by a fixed nonzero rational \(\lambda\), or a fixed positive rational \(\sigma\), gives exactly the promises and critical-value decisions stated in Section 1. These are existential real problems because all contraction equations and unit constraints are polynomial. As noted in the prior-art boundary, these consequences are also plausibly implicit in Schachter's announced saturation mechanism; we do not claim they are a first hardness primitive.

## 7. A strict-sign homogeneous quartic, with no spurious solution at infinity

To distinguish the strict from the nonstrict spectral thresholds and obtain the exact equality class, we require a two-sided strict comparison. Use \(f(x)=\sum_i q_i(x)^2\) of Section 2 on \(m\) real coordinates. We invoke the effective compact algebraic gap bound used by Schaefer–Štefankovič, *Beyond the Existential Theory of the Reals*, arXiv:2210.00571v6, Lemma 2.8, p. 18 of their PDF, with the referenced gap theorem Corollary 3.7: from the explicit polynomial \(f\) one can compute an integer \(k\ge1\), bounded by a polynomial in the binary input length, such that if \(f>0\) everywhere on \([-2,2]^m\), then
\[
\min_{x\in[-2,2]^m} f(x)>2^{-2^k}. \tag{3}
\]
Rational coefficients can be cleared first; we already arranged integer equations. This is the same compact-gap premise used in their reduction from nonnegative quartic feasibility with a witness in \([-1,1]^m\). Their Lemma 2.8 and Remark 2.9 establish strict polynomial positivity hardness using approximate repeated squaring. We adapt that device so both sides of the norm comparison will be strict, including after homogenization at infinity.

Introduce real variables \(z\in\mathbb R^m\), \(y_1,\ldots,y_k\) and define the rational polynomial of total degree four
\[
g(x,z,y)=y_k^2(1-y_k^2)
 -400\sum_{i=1}^k(y_i-y_{i-1}^2)^2
 -f(x)
 -\sum_{j=1}^m(x_j^2+z_j^2-1)^2,\qquad y_0=1/4.
\tag{4}
\]
Only indices \(1,\ldots,k\) are variables in the repeated-squaring sum. The double-exponential number is not written into the input: all fixed coefficients are rational constants and the chain has polynomial length.

If the ETR-INV instance is satisfiable, choose a zero \(x\in[-1,1]^m\) of \(f\), take \(z_j=\sqrt{1-x_j^2}\), and \(y_i=(1/4)^{2^i}\). All the subtracted terms are zero and \(0<y_k<1\), hence \(g>0\).

Suppose instead it is not satisfiable, and assume for contradiction some real choice has \(g\ge0\). Because each subtracted term is nonnegative, \(y_k^2(1-y_k^2)\ge0\), so \(|y_k|\le1\). If \(|y_k|=0\) or \(1\), all squared terms vanish and the exact recurrence with start \(1/4\) would force \(0<y_k<1\), a contradiction. Put \(\delta=|y_k|\in(0,1)\). Each repeated-squaring error satisfies strictly
\[
|y_i-y_{i-1}^2|<\delta/20, \tag{5}
\]
since the right side in (4) is \(\delta^2(1-\delta^2)<\delta^2\).

If some \(|y_i|<\delta/2\), (5) gives
\[
|y_{i+1}|\le |y_i|^2+\delta/20
<\delta^2/4+\delta/20<\delta/2
\]
whenever \(i<k\). Inducting to \(k\) contradicts \(|y_k|=\delta\). Thus every \(|y_i|\ge\delta/2\). Because \(y_{i-1}^2\ge0\) and \(y_i>-\delta/20\), none can be negative. Then (5) implies
\[
y_{i-1}^2>y_i-\delta/20\ge (9/10)y_i.
\]
Consequently \(y_i<(10/9)y_{i-1}^2\), and iteration of this elementary inequality gives
\[
0<y_k<(9/10)\big((10/9)(1/4)\big)^{2^k}
=(9/10)(5/18)^{2^k}<2^{-2^k}.
\]
In particular \(y_k^2<2^{-2^k}\). The inequalities from (4) also give \(|x_j^2+z_j^2-1|<\delta<1\), whence \(|x_j|<\sqrt2<2\), and \(f(x)\le\delta^2<2^{-2^k}\), contradicting (3). Thus on no instances \(g<0\) everywhere in its full real domain, not merely \(g\le0\).

Now homogenize (4) to degree four using a new scalar \(t\):
\[
G(t,x,z,y)=t^4g(x/t,z/t,y/t)
\]
with the polynomial extension at \(t=0\). For \(t\ne0\), \(G\) has the sign of \(g\). For \(t=0\), its value is the degree-four homogeneous part of \(g\):
\[
G(0,x,z,y)=-y_k^4-400\sum_{i=1}^{k-1}y_i^4
  - f_4(x)-\sum_{j=1}^m(x_j^2+z_j^2)^2,
\tag{6}
\]
where \(f_4(x)\ge0\) because it is the sum of the squares of the homogeneous quadratic parts of the \(q_i\). If \(k=1\) the middle sum is empty but \(y_1^4\) remains. Every nonzero \((x,z,y)\) makes (6) strictly negative. Therefore \(G\) is strictly negative at every nonzero point on no instances. On yes instances it is positive at a point with \(t=1\). Homogeneity and compactness now give the strict alternatives:
\[
M_G:=\max_{\|w\|=1}G(w)>0 \ \text{if yes},\qquad
M_G<0 \ \text{if no}. \tag{7}
\]
The construction of (4) is a variation of the prior approximate-squaring method; the independent squared-radius penalties in (4) are what guarantee that the negative sign is strict even at the projective hyperplane \(t=0\). This is necessary for the equality reduction to follow. No claim of a polynomial-size explicit numerical separation between the two values is made.

## 8. Rational Gram extraction with bit complexity and all inequality comparisons

Let the dimension of \(w\) in (7) be \(n\). Each monomial of a rational homogeneous quartic can be split into two quadratic monomials in the original variables, so one can compute a rational symmetric \(n^2\times n^2\) matrix \(Q\) such that
\[
G(w)=\operatorname{vec}(ww^T)^T Q\operatorname{vec}(ww^T).
\]
For instance distribute any coefficient between a chosen pair of tensor-coordinate indices and its transpose; a diagonal pair needs no division by two. Summing these assignments accounts for every coefficient, with polynomially bounded bit lengths. Let \(R=\max_i\sum_j|Q_{ij}|\) and \(\eta=1/(2(1+R))>0\). By the symmetric matrix row-sum spectral bound, \(\|\eta Q\|_2\le R/(2(1+R))<1/2\). Hence \(K=I+\eta Q\) is rational positive definite.

We need a rational matrix \(B\), possibly rectangular, with \(B^TB=K\), and polynomially many explicitly encoded rational entries. Ordinary exact \(LDL^T\) elimination gives \(K=HDH^T\), with \(H\) unit lower triangular rational, \(D\) positive diagonal rational. Its intermediate and final bit lengths are polynomial: after clearing denominators the leading principal minors have polynomial bit lengths by Hadamard's bound, and the pivots and Schur complement entries can be expressed as ratios of minors. Fraction-free rational arithmetic computes the factors accordingly in polynomial time.

Each positive rational \(D_{ii}=p/q\) in lowest terms is a sum of polynomially many rational squares, by writing \(pq\) in binary. A set bit \(2^{2j}\) is a square \((2^j)^2\); a set bit \(2^{2j+1}\) is the sum of two such squares. Dividing the resulting summands by \(q\) before squaring gives a rational-square decomposition of \(p/q\), with at most twice the bit length of \(pq\) terms. This argument requires no prime factoring or algebraic square-root extraction. Collect one row per term in a rectangular rational matrix \(D_*\) supported in the appropriate column, so \(D_*^TD_*=D\). Take \(B=D_* H^T\). Then \(B^TB=K\) and its dimensions and all coefficient bit lengths are polynomial.

For any unit \(w\),
\[
\|B(ww^T)\|^2
= \|ww^T\|_F^2+\eta G(w)
=1+\eta G(w).
\]
Applying (1) yields the fully symmetric rational tensor \(T\) with
\[
N(T)^2=1+(\eta/3)M_G.
\]
Thus \(N(T)>1\) on satisfiable instances and \(N(T)<1\) on unsatisfiable ones, with **no equality case at all** for this family. This gives hardness of the strict lower threshold and nonstrict upper threshold for \(\exists\mathbb R\) and its complement, respectively; it also supplies an independent proof of the earlier nonstrict lower and strict upper threshold classifications.

Membership in \(\exists\mathbb R\) of \(N(A)>1\) and \(N(A)\ge1\) follows by existentially quantifying three unit real vectors and imposing respectively \(A(u,v,w)>1\) or \(A(u,v,w)\ge1\); sign symmetry allows the absolute value to be omitted. Compactness ensures the nonstrict case is attained. Their complementary decisions are in co-\(\exists\mathbb R\). Hence all four inequality comparisons in item 3 are complete for the claimed classes (these classifications also follow from the cited prior lower-threshold and strict-negativity results).

## 9. Exact norm equality, rather than merely a threshold

Let \(L_1\in\exists\mathbb R\) and \(L_2\in\operatorname{co}\exists\mathbb R\). For a common input \(I\), take polynomial-time ETR instances \(I_1,I_2\) such that \(I_1\) is satisfiable exactly when \(I\in L_1\) and \(I_2\) is satisfiable exactly when \(I\notin L_2\). Reduce both to ETR-INV. Construct the saturation tensor \(S\) from Section 6 for \(I_1\) and strict-sign tensor \(T\) from Section 8 for \(I_2\).

Take their orthogonal direct sum \(A=S\oplus T\); its symmetric diagonal form is \(C_S(u)+C_T(v)\) on disjoint coordinate blocks. We have
\[
N(S\oplus T)=\max(N(S),N(T)).
\]
For the upper bound use Banach's theorem and, on the direct sum unit sphere, \(|C_S(u)+C_T(v)|\le \max(N(S),N(T))(\|u\|^3+\|v\|^3)\le \max(N(S),N(T))\), since \(\|u\|^2+\|v\|^2=1\) and both norms at most one. For the reverse bound use either block's unit maximizer with the other block zero. If \(I_2\) is satisfiable then \(N(T)>1\), hence the direct sum norm exceeds one. If \(I_2\) is unsatisfiable then \(N(T)<1\), so the direct sum norm equals one exactly when \(N(S)=1\), i.e. \(I_1\) is satisfiable. Therefore
\[
N(A)=1\quad\Longleftrightarrow\quad I\in L_1\cap L_2 .
\]
This is a polynomial-time many-one reduction to exact equality, since the two tensors and their dense direct sum have polynomial size. The exact equality problem belongs to \(D_{\mathbb R}\) because it is the intersection of the nonstrict lower-threshold and nonstrict upper-threshold languages. This proves completeness for the explicitly defined class, and proves item 3 in full. We do **not** assert membership of the unrestricted exact equality problem in \(\exists\mathbb R\) alone or any separation between these complexity classes.

For a positive rational threshold \(\tau\), the replacement \(A\mapsto A/\tau\) reduces the variable-threshold decision to threshold one and multiplication by \(\tau\) carries the fixed-one hardness to any fixed \(\tau>0\). This applies to exact equality and all inequalities.

## References and exact source checks

- Schaefer, Cardinal, Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, arXiv:2407.18006 (direct PDF pp. 42, 47, 85 for A6, A27, A-Open10 and A-Open11), DOI 10.1007/978-3-032-10503-5_5.
- Abrahamsen, Adamaszek, Miltzow, *The Art Gallery Problem is \(\exists\mathbb R\)-complete*, arXiv:1704.06969, Definition 5 and main ETR-INV theorem. Author-hosted paper and journal copy directly confirm the precise three equation types and interval [1/2,2].
- Schaefer, Štefankovič, *Beyond the Existential Theory of the Reals*, arXiv:2210.00571v6, Lemma 2.7 (approximate repeated squaring), Lemma 2.8 (effective compact gap and strict positivity), Remark 2.9 (degree-four improvement), DOI 10.1007/s00224-023-10151-x. This prior is directly credited for the repeated-squaring mechanism and strict-positivity complexity.
- Hillar and Lim, *Most tensor problems are NP-hard*, JACM 60 (2013), arXiv:0911.1393, Definition 6.1, Eqs. (20) and (21), Theorems 6.5, 6.9 (Banach), Definition 6.6, and proof of Theorem 6.5 explicitly employing product unit spheres. Their Thm 1.10 statement concerns exact spectral norm equality, while the proof uses a max-clique family and polynomially many queries.
- Majumdar, *Tensor Spectral Threshold is \(\exists\mathbb R\)-Hard*, arXiv:2605.00917 (Apr 30, 2026), Thm 5.8 and Cor 6.3. Explicit prior lower-threshold hardness at order four.
- Bläser, Dutta, Jindal, *Problems from Optimization and Computational Algebra Equivalent to Hilbert's Nullstellensatz*, SODA 2026, arXiv:2510.19704v2, Theorem 2.3, full proof in Section 6. Strict biquadratic negativity completeness is a prior ingredient; no first claim for strict spectral threshold by composition.
- Pearson and Zhang, *The Nearest Zero Eigenvector of a Weakly Symmetric Tensor from a Given Point*, Mathematics 12 (2024), 705, DOI 10.3390/math12050705. Explicit nearest-zero-eigenvector distance problem and quantitative bounds assuming existence, not the complexity classification.
- Schachter, *Two Cubic Equations over the Reals: Generic Solvability and \(\exists\mathbb R\)-Completeness*, SSRN DOI 10.2139/ssrn.7206341, Jul 30, 2026. Primary abstract explicitly gives symmetric cubic lower-threshold hardness via rational SOS extraction and lossless linearization. The full manuscript was not accessible in the current search, so no priority inference about its unstated details is made.

**Status:** mathematical proof candidate, separate fresh independent audits required. Named questions are interpreted only as stated above. No statement about non-Euclidean singular equations, arbitrary tensor rank approximation, bounded approximation precision, or equality of complexity classes is made.