# Five-mark hexagonal-bipyramid witness: exact local optimality and positive inward slope

19 December 2026 UTC. Independently cold audited. The analytic result is local; a separate cone argument below gives a global lower bound. Neither gives the exact constant. The precise one-parameter problem and published witness are in batch 3827 (https://github.com/blakestone-x/math/blob/7c565734abbfc54c41a88fe5cc19c92fcc1c2727/Additive-Sumsets/five-mark-diameter-bounds-3827/theorem.md). Classical full global search framework is [Betke–Henk, theorem 2.1](https://arxiv.org/pdf/math/9909172).

Write \(N_s(x,y,z)=(|x|+|y|+|z|+|z+s y|+|x+(1-s)y|)/2\), so \(N_0=|z|+\max(|x|,|y|,|x+y|)\). Work in matrices \(W\) such that \(W\mathbb Z^3/5\) is admissible, hence \(N_s(Wn)\ge5\) for every \(0\ne n\in\mathbb Z^3\). Let
\[
 W_0=\begin{pmatrix}2&3&2\\2&-2&-3\\1&2&-2\end{pmatrix}.
\]
There is an analytic branch \(W_s=W_0+O(s)\) for all sufficiently small \(s\ge0\) with the following properties. Its lattice is admissible. Among admissible matrices in a neighborhood of \(W_0\), it is the unique determinant minimizer, and
\[
 \frac{\det W_s}{125}=\frac7{25}+\frac{12}{125}s+O(s^2).
\]
In particular \(W_0\) is a strict local minimizer even when the section shape may vary from the endpoint into the interior. This does not exclude distinct far-away lattice shapes, nor certify C5.

Six smooth contacts are listed as triples \((n, f, a)\), with \(f\) an active normal and \(a\) the coefficient of \(s e_2\) in its continuation:
\[
\begin{array}{c|c|r}
(0,0,1)&(0,-1,-1)&0\\
(0,1,0)&(1,0,1)&0\\
(1,-1,0)&(0,1,-1)&-1\\
(1,-1,1)&(1,1,-1)&-1\\
(1,0,0)&(1,1,1)&0\\
(1,0,1)&(1,0,-1)&-1
\end{array}
\]
The arguments of the affected absolute values are nonzero at these six contacts and retain their signs near \((W_0,0)\). Thus admissibility imposes six linear inequalities in W, \(A_i(s)W=(f_i+s a_i e_2)\cdot Wn_i\ge5\). Their coefficient rows in row-major coordinates are rank six, as witnessed by the three independent tangent directions spanning the nullspace via straightforward elimination:
\[
\begin{pmatrix}-1&0&1\\1&1&0\\0&0&0\end{pmatrix},\
\begin{pmatrix}3&-1&-4\\-2&0&0\\-1&1&0\end{pmatrix},\
\begin{pmatrix}-2&0&4\\1&0&-1\\1&0&1\end{pmatrix}.
\]
The determinant gradient at \(W_0\) is \(\sum_{i=1}^6\lambda_i A_i(0)\) with \(\lambda=(4,4,3,3,4,3)\), all strictly positive. On the equality tangent (coordinates \(a,b,c\) in that basis), the quadratic term of the determinant is
\[
 3a^2+22b^2+10c^2-15ab+9ac-21bc.
\]
The symmetric matrix for twice this form has leading principal minors \(6,39,240\), so the quadratic is positive definite. A rank-six affine coordinate chart by six slacks and three tangent coordinates expresses determinant near \(W_0\) as an analytic function of \(s\) and the nine coordinates. At zero slacks there is a strict constrained local minimum given by the analytic IFT on the three gradient equations, with positive-definite Hessian in a uniform small chart. The determinant increases with each slack near this branch, because the multipliers are positive at \(s=0\) and all derivatives are continuous. Thus the equality branch uniquely minimizes even among matrices satisfying only the six local inequalities. The determinant derivative equals \(-\sum_i\lambda_i A'_i(0)W_0=12\) by differentiation of the constraints.

For exact admissibility of this lower branch, the seven antipodal contact pairs of \(W_0\mathbb Z^3\) at norm 5 are the six listed plus \(n_*=(0,1,1)\). For \(W\) sufficiently near \(W_0\), \(s\) sufficiently small, any possible vector at norm \(\le5\) has coefficients in \(\{-1,0,1\}^3\): use the inverse norm bound at \(W_0\) from 3827, which bounds the coordinates by \(10/7<2\), and the continuity of the inverse and of the norm on compact sets. The remaining twelve signed directions, which have norm \(>5\) at \(W_0\), then remain strictly exterior. To check \(n_*\), differentiation of the equality KKT system gives
\[
 240 W'_0=\begin{pmatrix}-152&57&623\\8&-1153&-567\\144&-57&567\end{pmatrix},\qquad
 240\lambda'(0)=(797,1027,-2231,3144,792,-1801).
\]
These integers are directly verified by the linear equations \(A_i(0)W'_0=-A_i'(0)W_0\) and \(\nabla^2\det(W_0)W'_0=\sum_i[\lambda_i'(0)A_i(0)+\lambda_i A_i'(0)]\). Uniqueness follows from rank and positive restricted Hessian. Now \(W_0n_*=(5,-5,0)\), and \(W'_0 n_*=(17/6,-43/6,17/8)\). The right derivative of \(N_s(W_s n_*)\) is
\[
 \tfrac12\left(\tfrac{17}{6}+\tfrac{43}{6}+\tfrac{17}{8}+\left|\tfrac{17}{8}-5\right|+\left|\tfrac{17}{6}-\tfrac{43}{6}+5\right|\right)=\tfrac{47}{6}>0.
\]
Thus this last pair moves exterior, and \(W_s\mathbb Z^3/5\) is admissible. The entire result is local and does not assert optimality over all endpoint lattices.

## Explicit global lower bound

In addition to the locally minimizing branch above, the global five-mark constant satisfies
\[
 C_5\ \ge\ \frac14+\frac{41}{6075}=0.25674897\ldots .
\]
At either endpoint the same method gives critical determinant at least \(3\sqrt2/16\). Neither bound asserts that an endpoint is globally optimal.

Use the determinant-one shear of 3827, in coordinates \((X,Y,Z)\), with norm
\[
 |Y|/2+\max(|X|,(1-s)|Y|/2)+\max(|Z|,s|Y|/2).
\]
In the plane \(Z=0\), the unit section has gauge \(\max(|Y|,|X|+(1+s)|Y|/2)\). Write \(c_s=(1+s)/2\), \(r_s=\sqrt{1-c_s^2}\). The section contains the ellipse \(X^2/r_s^2+Y^2\le1\) when \(s\le1/2\): it satisfies \(|Y|\le1\), and Cauchy–Schwarz bounds \(|X|+c_s|Y|\) by \(\sqrt{r_s^2+c_s^2}=1\). The points \(\pm e_Z\) also belong. Convexity therefore includes the double cone on this ellipse, with standard cone coordinates scaled by \(r_s,1,1\). [Whitworth's circular double-cone critical determinant](https://doi.org/10.1112/plms/s2-53.6.422) is \(\sqrt6/8\) for axial radius and equatorial radius both one, as stated explicitly in [Nowak, equation (6)](https://cm.episciences.org/9470/pdf). By linear change of variables and monotonicity,
\[
 \operatorname{cd}(K_s)\ \ge\ \max\!\left\{\frac{\sqrt6}{8}\sqrt{1-\frac{(1+s)^2}{4}},
 \ \frac14+\frac{s(1-s)}{12}\right\}\qquad(0\le s\le1/2),
\]
where the second term is the exact section volume from 3827 divided by eight. For \(s\le4/45\), the first term is at least \(\sqrt{34194}/720 > 1/4+41/6075\) by squaring. For \(4/45\le s\le1/2\), the second term gives the bound since \(s(1-s)\) is increasing there. The remaining half of the parameters is obtained by swapping \(X,Z\) and replacing \(s\) by \(1-s\), a determinant-magnitude-one transformation. At \(s=0\), the first term is \(3\sqrt2/16\).

The same argument and the projected relation lattice of 3827 give the finite bound \(D_5(h)\ge(6239/24300)(h+1)^3\): divide the projected lattice by \(h+1\) using its integer-valued relation gauge and apply the same critical determinant lower bound to its normalized covolume \(b/[g(h+1)^3]\), where \(g\) is the gcd of the translated marks.

Run **node check-local.cjs** for exact KKT and lattice checks.
