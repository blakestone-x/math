# Sharp \(t^{-1/2}\) stabilization and the exact transverse rank-one matrix damping dichotomy on a flat torus

## Abstract

Anantharaman and Léautaud's 2014 abstract observability theorem yields the \(t^{-1/2}\) decay rate for the square root of the energy of a damped wave system when its associated Schrödinger system is observable. Their Question (3) asks whether this exponent is optimal in that abstract setting and for the scalar torus equation. The scalar obstruction on the standard torus was excluded by Deng in 2026. We give an explicit smooth, bounded, purely local **matrix** damping on the ordinary flat two-torus which realizes the abstract rate sharply: the damping is at every point a rank-one projection, its spatial average is positive definite, its free Schrödinger system is exactly observable, and it has no nonzero purely imaginary wave-generator eigenvalue. Nevertheless, its stationary resolvent is of order \(|\lambda|\) along an unbounded real sequence and its uniform energy-space decay from the domain of the generator is exactly of order \(t^{-1/2}\). We also give actual damped-wave eigenvalues with real parts \(-c/(2n^2)+O(n^{-3})\), where \(c>0\) is an explicit transverse spectral expression. More generally we classify all smooth real positive semidefinite matrix damping fields of rank one everywhere depending on the transverse coordinate, including variable positive damping strength, nonmonotone angle, and odd winding: precisely the fields with a constant kernel line or elliptical kernel lines have undamped modes; every other field has the sharp endpoint and a spectral branch. The example has no added conservative coupling potential or nonlocal damping. It addresses the abstract sharpness question by a local polarized partial differential equation, not the scalar damping problem, and is distinguished from classical indirect stabilization of displacement- or velocity-coupled systems.

## 1. Main result and source scope

Write \(X=\mathbb T_s\times\mathbb T_y\), with each circle of length \(2\pi\) and normalized product Haar measure. We work in \(\mathscr H=L^2(X;\mathbb C^2)\). Let
\[
 H=-\partial_s^2-\partial_y^2,\qquad
 \phi(s)=s+\tfrac12\sin s,\qquad
 R(s)=\begin{pmatrix}\cos\phi(s)&-\sin\phi(s)\\
                         \sin\phi(s)&\cos\phi(s)\end{pmatrix}.
\]
Define the damping matrix
\[
 W(s)=R(s)\begin{pmatrix}0&0\\0&1\end{pmatrix}R(s)^T. \tag{1}
\]
Although \(\phi(s+2\pi)=\phi(s)+2\pi\), the rotation \(R\) and its derivatives, and hence \(W\), are smooth and genuinely periodic. At every point \(W=W^*=W^2\), \(\operatorname{rank}W=1\) and \(\|W\|=1\). There are no conservative zero-order or first-order coupling terms in the physical equation
\[
 u_{tt}+Hu+W(s)u_t=0. \tag{2}
\]
The two components have the same ordinary scalar Laplacian; the only matrix-valued coefficient is the local damping (1).

Let
\[
 P(\lambda)=H-\lambda^2+i\lambda W:H^2(X;\mathbb C^2)\to\mathscr H.
\]

**Theorem 1.** The explicit damping (1) has the following properties.

1. \(\int_{\mathbb T} W(s)\,ds/(2\pi)\) is positive definite. No nonzero eigenfunction of \(H\) is annihilated by \(W\). In particular, \(P(\lambda)\) is invertible for every real \(\lambda\ne0\).
2. The Schrödinger observation inequality holds uniformly:
\[
 \|f\|_{\mathscr H}^2\le C\int_0^{2\pi}
     \|W^{1/2}e^{-itH}f\|_{\mathscr H}^2\,dt
 \quad(f\in\mathscr H). \tag{3}
\]
3. The stationary resolvent satisfies \(\|P(\lambda)^{-1}\|=O(|\lambda|)\) for large real \(\lambda\). There are positive real \(\lambda_n\to\infty\), with \(\lambda_n\sim n\), and smooth \(u_n\) such that
\[
 \|u_n\|_2\ge1,\qquad \|P(\lambda_n)u_n\|_2\le C/\lambda_n. \tag{4}
\]
Consequently the resolvent is not \(o(|\lambda|)\).
4. On the reduced energy space (displacements modulo constants, as below), let \(\mathcal G\) denote the wave generator and \(T(t)=e^{t\mathcal G}\). There are \(c,C>0\) so that
\[
 c\,t^{-1/2}\le
 \|T(t)\|_{D(\mathcal G)\to\mathcal E}\le C\,t^{-1/2}\qquad(t\ge1), \tag{5}
\]
where the domain has its graph norm. In particular no uniform \(o(t^{-1/2})\) improvement is possible.
5. More precisely, let \(g=\phi'=1+\tfrac12\cos s\), \(D=-\partial_s^2+g^2\) and \(L=-2g\partial_s-g'\) on the circle. Let \(E\) and \(\psi\) be the lowest eigenvalue and corresponding normalized eigenfunction of \(D\). Then \(c_\psi=\|L\psi\|_2^2>0\), and from each sufficiently large positive \(y\)-Fourier mode \(n\) there is an actual eigenvalue \(z_n\) of \(\mathcal G\) with
\[
 z_n=i\sqrt{n^2+E}-\frac{c_\psi}{2n^2}+O(n^{-3}). \tag{6}
\]
The complex conjugate branch follows from the real coefficients.

The direct historical question is [1], §2C Question (3), journal p. 169, which asks whether the abstract \(t^{-1/2}\) upper bound from §2A is optimal, also mentioning the scalar torus equation. The theorem here gives an affirmative sharpness example within **smooth matrix-valued local damping** on a torus. It does not answer the scalar question affirmatively: [2] already excludes scalar endpoint quasimodes on the standard flat two-torus, and [3] asks precisely about fixed scalar damping. We expressly distinguish our local rotating projection from classical indirect stabilization of coupled hyperbolic systems, for which many polynomial decay results and sharp examples are already known [6–8]. No first general abstract sharpness claim is made. The scope is the explicit pure local vector equation (2), its exact Schrödinger observation, sharp rate and transverse spectral coefficient.

## 2. Geometry and absence of undamped eigenfunctions

For any fixed nonzero vector \(a\in\mathbb C^2\), the scalar \(\langle a,W(s)a\rangle\) is nonnegative and continuous. If its integral were zero, \(a\) would be in every kernel \(\ker W(s)=\mathbb C R(s)e_1\). These lines rotate through every real direction because \(\phi'(s)=g(s)\ge1/2>0\) and \(\phi\) has winding one. Two nonparallel such lines already have trivial complex intersection, a contradiction. Thus the spatial mean matrix is positive definite.

Let \(J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)\). Since \(R'=RJg\) and \(J^2=-I\), we have exactly
\[
 R^T H R
 =-\partial_y^2 I+
 \begin{pmatrix}D&-L\\L&D\end{pmatrix},\qquad
 D=-\partial_s^2+g^2,\quad L=-2g\partial_s-g'. \tag{7}
\]
This follows by twice differentiating \(Rv\): \(R^T\partial_s^2(Rv)=v''+2gJv'+g'Jv-g^2 v\). On the periodic circle \(D=D^*>0\), and \(L\) is formally skew-adjoint, i.e., \(\langle f,Lh\rangle=-\langle Lf,h\rangle\) for periodic \(H^1\) functions; integrate by parts, using the real periodic \(g\). In particular the matrix in (7) is symmetric, as it must be by the unitary multiplication \(R\).

Suppose \(Hu=\mu u\), \(Wu=0\) with \(u\in H^2(X;\mathbb C^2)\). In the \(R\)-frame this means that the second component vanishes. Expand the first component in \(y\)-Fourier series. For each integer \(n\), its coefficient \(V(s)\in H^2(\mathbb T)\) must solve
\[
 L V=0,\qquad D V=(\mu-n^2)V. \tag{8}
\]
Because \(g>0\), the first equation is equivalent to \((\sqrt g\,V)'=0\), so \(V=C_0 g^{-1/2}\). This shape cannot be an eigenfunction of \(D\). Indeed
\[
 \frac{D(g^{-1/2})}{g^{-1/2}}
 =g^2+\frac{g''}{2g}-\frac34\left(\frac{g'}{g}\right)^2. \tag{9}
\]
At \(s=0\), \(g=3/2,\ g'=0,\ g''=-1/2\), and the ratio in (9) is \(9/4-1/6=25/12\). At \(s=\pi\), \(g=1/2,\ g'=0,\ g''=1/2\), and the ratio is \(1/4+1/2=3/4\). These are different. Thus \(C_0=0\) for every \(n\) in (8), proving the assertion. In particular the same argument excludes a nonzero \(W\)-annihilated eigenfunction of \(-\partial_s^2\) alone.

For any real \(\lambda\ne0\), if \(P(\lambda)u=0\), the imaginary part of its pairing with \(u\) gives \(\lambda\|Wu\|_2^2=0\), because \(W\) is an orthogonal projection. Hence \(Wu=0\) and \(Hu=\lambda^2 u\), so \(u=0\). The compact resolvent of \(H\), the boundedness of \(W\), and the Fredholm alternative show \(P(\lambda)\) is invertible. This proves property 1.

## 3. Exact Schrödinger observation

The absence of exact undamped eigenfunctions is not by itself a uniform observation bound. Here the special \(y\)-invariance and the integer circle spectrum allow a direct verification.

For \(\ell\in\mathbb Z_{\ge0}\), let \(F_\ell\) be the scalar eigenspace of \(-\partial_s^2\) for eigenvalue \(\ell^2\), tensored with \(\mathbb C^2\). Explicitly \(F_0\) consists of constant vectors and
\[
 F_\ell=\{a e^{i\ell s}+b e^{-i\ell s}:a,b\in\mathbb C^2\}\qquad(\ell\ge1).
\]
For each fixed \(\ell\), the Hermitian quadratic form
\[
 Q_\ell(v)=\int_\mathbb T\langle v(s),W(s)v(s)\rangle\,ds/(2\pi),
 \qquad v\in F_\ell,
\]
is positive definite, since \(Q_\ell(v)=0\) would imply \(Wv=0\) and \(v\) an undamped free eigenfunction, already excluded by (8). Finite dimensionality yields a positive lower bound relative to \(\|v\|_2^2\) on each such eigenspace.

These constants are uniformly positive. Let \(W_0\) be the spatial mean matrix and \(W_k\) the matrix Fourier coefficients. For \(\ell\ge1\), the quadratic form on \((a,b)\) has both diagonal blocks \(W_0\) and off-diagonal blocks \(W_{2\ell},W_{-2\ell}\) in one order or the other, with adjoint symmetry. It follows that
\[
 Q_\ell(v)\ge
 (\lambda_{\min}(W_0)-\|W_{2\ell}\|)(|a|^2+|b|^2).
\]
By the Riemann–Lebesgue lemma entrywise, \(\|W_{2\ell}\|\to0\) (indeed \(W\) is smooth), whereas \(W_0\) is positive definite. Thus all sufficiently large eigenspaces have a common positive lower bound, and taking the minimum with the finitely many small ones yields a number \(\gamma>0\) such that
\[
 Q_\ell(v)\ge\gamma\|v\|_2^2\quad\text{for all }\ell\ge0,\ v\in F_\ell. \tag{10}
\]

For an arbitrary \(f\in\mathscr H\), first suppose it has finite Fourier support, and write its \(y\)-mode \(n\) and \(s\)-energy coefficient \(f_{n,\ell}\in F_\ell\). Then
\[
 e^{-itH}f=\sum_{n\in\mathbb Z,\ \ell\ge0} e^{iny} e^{-it(n^2+\ell^2)} f_{n,\ell}(s).
\]
Since \(W\) is independent of \(y\), different \(n\)'s are orthogonal in the observed norm. For fixed \(n\), integration in time over \([0,2\pi]\) eliminates all products with differing \(\ell\), since distinct nonnegative \(\ell\)'s have distinct integer squares. Hence
\[
 \int_0^{2\pi}\|W^{1/2}e^{-itH}f\|_2^2\,dt
 =2\pi\sum_{n,\ell} Q_\ell(f_{n,\ell})
 \ge2\pi\gamma\sum_{n,\ell}\|f_{n,\ell}\|_2^2
 =2\pi\gamma\|f\|_2^2. \tag{11}
\]
Finite Fourier sums are dense, and the observation map is bounded \(L^2(X)\to L^2([0,2\pi];\mathscr H)\) by unitarity of the group and boundedness of \(W^{1/2}\). Thus (11) extends to all \(f\), establishing (3).

## 4. The sharp stationary bound and quasimodes

The observation (3) implies the standard stationary free observability inequality; here it follows directly by Duhamel. For \(u\in D(H)\) and a real number \(\mu\),
\[
 e^{-itH}u-e^{-it\mu}u
 =-i\int_0^t e^{-i(t-r)H}e^{-ir\mu}(H-\mu)u\,dr.
\]
Its norm is at most \(t\|(H-\mu)u\|\). Apply (3) to \(u\) and estimate the observed norm by the sum of \(W^{1/2}e^{-it\mu}u\) and the observed difference. This yields a constant \(C_0\) independent of \(\mu,u\) such that
\[
 \|u\|_2\le C_0\big(\|(H-\mu)u\|_2+\|W^{1/2}u\|_2\big). \tag{12}
\]
Take \(\mu=\lambda^2\), \(|\lambda|\ge1\), \(\|u\|_2=1\), and \(f=P(\lambda)u\). By the imaginary part of the equation,
\[
 \|Wu\|_2^2=\|W^{1/2}u\|_2^2\le \|f\|_2/|\lambda|.
\]
Also \(\|(H-\lambda^2)u\|\le\|f\|+|\lambda|\|Wu\|\). Thus, for a constant \(C_1\),
\[
 1\le C_1\big(\|f\|_2+\sqrt{|\lambda|\|f\|_2}\big). \tag{13}
\]
It follows that \(\|f\|_2\ge c_1/|\lambda|\): otherwise the right side is strictly below one, by choosing \(c_1>0\) small enough independent of \(\lambda\). Invertibility was already shown, so \(\|P(\lambda)^{-1}\|\le c_1^{-1}|\lambda|\).

For the matching lower bound, let \(\psi\) be the normalized lowest eigenfunction of \(D=-\partial_s^2+g^2\), with eigenvalue \(E>0\). The scalar periodic Sturm–Liouville ground eigenvalue is simple and its eigenfunction is smooth (for instance a nonnegative minimizer of the Rayleigh quotient is strictly positive by ordinary differential uniqueness, and simplicity follows from the Wronskian). The inequality \(E\ge1/4\) follows from \(g^2\ge1/4\). By (8)–(9), \(L\psi\ne0\).

Let \(\lambda_n=\sqrt{n^2+E}\) for positive integers \(n\). Define
\[
 u_n(s,y)=e^{iny}R(s)
   \binom{\psi(s)}{i\lambda_n^{-1}L\psi(s)}. \tag{14}
\]
The two scalar components in the rotated frame are orthogonal in the internal norm, so \(\|u_n\|_2^2=1+\lambda_n^{-2}\|L\psi\|_2^2\ge1\). In the rotated frame and the \(y\)-mode \(n\), the stationary operator is
\[
 R^TP(\lambda_n)R=
 \begin{pmatrix}D-E&-L\\L&D-E+i\lambda_n\end{pmatrix}. \tag{15}
\]
Applying the right side to the two-component vector in (14), and using \((D-E)\psi=0\), gives exactly
\[
 \binom{-i\lambda_n^{-1}L^2\psi}
       {i\lambda_n^{-1}(D-E)L\psi}. \tag{16}
\]
In particular the \(L\psi\) term in the second component is canceled by \(i\lambda_n(i\lambda_n^{-1} L\psi)=-L\psi\). Both remaining numerator functions are fixed smooth periodic functions, so this proves (4). Because \(P(\lambda_n)\) is invertible, \(\|P(\lambda_n)^{-1}\|\ge c\lambda_n\). This proves property 3.

## 5. Exact energy-space rate and the zero-mode quotient

The natural reduced energy space is
\[
 \mathcal E=(H^1(X;\mathbb C^2)/\mathbb C^2)\oplus L^2(X;\mathbb C^2),
 \quad
 \|([u],v)\|_{\mathcal E}^2=\|\nabla u\|_2^2+\|v\|_2^2.
 \tag{17}
\]
Displacement constants have zero energy and are quotiented out. Define
\[
 \mathcal G([u],v)=([v],-Hu-Wv),\qquad
 D(\mathcal G)=(H^2/\mathbb C^2)\oplus H^1.
\]
This is the standard generator of (2) on \(\mathcal E\), with contraction semigroup. In particular its energy identity on the domain is
\[
 \operatorname{Re}\langle\mathcal G([u],v),([u],v)\rangle_{\mathcal E}
 =-\|W^{1/2}v\|_2^2.
\]
One may construct the generator by bounded perturbation of the free wave group and then use the energy identity to obtain the contraction, extending by density. Equivalently this is the reduced space in [1, §4], canonically equivalent isometrically to the quotient of the full displacement/velocity space by the stationary displacement constants.

For completeness zero is in the resolvent of this reduced generator in the present example. Given \(F=([f],h)\in\mathcal E\), choose the zero-mean representative \(f\in H^1\). To solve \(\mathcal G([u],v)=F\), first put \(v=f+a\) for a constant vector \(a\), and solve \(-Hu=h+W(f+a)\). The zero-mean solvability condition for this last equation is
\[
 W_0 a=-\int h-\int W f ,
\]
which has a unique solution because \(W_0>0\). Then the free Laplacian on zero-mean functions solves uniquely for \([u]\), with \(H^2\) bounded in terms of \(\|F\|_{\mathcal E}\). Hence the inverse at zero exists and is bounded. For nonzero imaginary \(i\lambda\), the invertibility of \(P(\lambda)\) gives invertibility of \(i\lambda-\mathcal G\) by eliminating \(v\) from its two equations, choosing the representative of the first equation appropriately. Alternatively it is exactly the abstract resolvent correspondence of [1, Proposition 2.4 and Lemma 4.2]. There are no nonzero imaginary eigenvalues.

The system is in the exact setting of Anantharaman–Léautaud [1, §2A]: \(H\) is a nonnegative selfadjoint operator with compact resolvent, the control space can be \(\mathscr H\), and the bounded control operator is \(W^{1/2}=W\). Its Schrödinger observation is (3). Therefore [1, Theorem 2.3], with the energy-space reduction above, gives the upper bound
\[
 \|T(t)\|_{D(\mathcal G)\to\mathcal E}=O(t^{-1/2}).
\]
Their abstract generator-domain estimate on representatives is equivalent here to the graph norm after choosing zero-mean displacement, since the elliptic \(H^2\) norm modulo constants is controlled by the energy norm and \(\|Hu+Wv\|_2\), and the latter differs from \(\|Hu\|_2\) by at most \(\|W\|\|v\|_2\); the \(H^1\) norm of \(v\) is controlled by its \(L^2\) norm and the first component of \(\mathcal G\). Thus no issue arises from the zero-mode quotient or choice of graph norm.

For the matching lower bound at **every sufficiently large time**, use the quasimodes (14). Their \(y\)-mode \(n\ge1\) gives zero displacement mean. Put
\[
 X_n=([u_n],i\lambda_n u_n)\in D(\mathcal G),\qquad
 Y_n=X_n/\|X_n\|_{\mathcal E}.
\]
The energy norm of \(X_n\) is at least \(\lambda_n\|u_n\|_2\ge\lambda_n\). A direct calculation yields
\[
 (\mathcal G-i\lambda_n)X_n=(0,-P(\lambda_n)u_n).
\]
Using (16), for a fixed \(C_2>0\),
\[
 \|(\mathcal G-i\lambda_n)Y_n\|_{\mathcal E}\le C_2/\lambda_n^2,\qquad
 \|Y_n\|_{D(\mathcal G)}\le 1+\lambda_n+C_2/\lambda_n^2. \tag{18}
\]
Duhamel for the contraction semigroup gives
\[
 \|T(t)Y_n-e^{i\lambda_n t}Y_n\|_{\mathcal E}
 \le t\, C_2/\lambda_n^2. \tag{19}
\]
For example differentiate \(T(t-r)e^{i\lambda_n r}Y_n\) on \(0\le r\le t\); \(Y_n\) belongs to the domain, and the norm of \(T(t-r)\) is at most one. Therefore whenever \(\lambda_n^2\ge2 C_2 t\), one has \(\|T(t)Y_n\|\ge1/2\).

For all sufficiently large \(t\), choose \(n=\lceil\sqrt{2C_2 t}\rceil\) (or increase it by a fixed constant to ensure \(n\ge1\)). Then \(\lambda_n^2=n^2+E\ge2C_2t\) and \(\lambda_n\le C_3\sqrt t\). Dividing the output lower bound \(1/2\) by the domain norm in (18) proves
\[
 \|T(t)\|_{D(\mathcal G)\to\mathcal E}\ge c\,t^{-1/2}
\]
for all sufficiently large \(t\). The remaining compact interval \(1\le t\le t_0\) can be treated by using a single sufficiently large \(n\) in (19); decrease the positive constant if necessary. This proves (5), including failure of a uniform little-\(o\) improvement.

## 6. Actual spectral branch and its coefficient

We now strengthen the quasimode indication to genuine eigenvalues. All operators in this section act on the \(s\)-circle with its normalized Haar measure; scalar inner products are taken conjugate-linear in the first argument. Fix a small closed disk \(\mathbb D_E\) centered at the simple eigenvalue \(E\) of \(D\), containing no other eigenvalue of \(D\). Choose a slightly larger such disk so the differentiations and holomorphy assertions below hold on a neighborhood of \(\mathbb D_E\). For \(e\) in this neighborhood define
\[
 \zeta_n(e)=\sqrt{n^2+e},
\]
using the analytic branch close to \(n>0\) for large \(n\). Uniformly on the disk it satisfies \(\zeta_n=n+O(1/n)\), so \(\operatorname{Re}\zeta_n\) is large positive and \(\operatorname{Im}\zeta_n=O(1/n)\).

In the rotated frame and the \(y\)-mode \(n\), the stationary matrix pencil at this complex frequency is
\[
 \mathcal P_n(e)=
 \begin{pmatrix}D-e&-L\\L&D-e+i\zeta_n(e)\end{pmatrix}. \tag{20}
\]
Let \(R_n(e)=(D-e+i\zeta_n(e))^{-1}\). By the spectral theorem for \(D\), uniformly in the fixed disk,
\[
 \|R_n(e)\|_{2\to2}\le C/n,\qquad
 \|D^{1/2}R_n(e)\|_{2\to2}\le C/\sqrt n. \tag{21}
\]
For the first bound, each spectral denominator \(r-e+i\zeta_n(e)\), \(r\in\sigma(D)\subset[1/4,\infty)\), has imaginary part at least \(n/2\) for large \(n\). For the second, if \(r\le n\) the numerator \(\sqrt r\) is at most \(\sqrt n\), and if \(r>n\) the real part of the denominator is at least \(r/2\) for large \(n\) because \(e\) is bounded and \(\operatorname{Im}\zeta_n=O(n^{-1})\). These bounds give (21). Since \(\|Lh\|_2\le C\|D^{1/2}h\|_2\) on \(H^1\), they imply \(\|L R_n(e)\|\le C/\sqrt n\).

Eliminating the second component of (20) gives the exact Schur operator on \(H^2\):
\[
 S_n(e)=D-e+T_n(e),\qquad T_n(e)=L R_n(e)L. \tag{22}
\]
Indeed the second component of a null vector is \(-R_n(e)Lv\), and substitution in the first equation gives (22). The perturbation \(T_n\) is holomorphic as an operator \(H^2\to L^2\), and
\[
 \|T_n(e)\|_{H^2\to L^2}=O(n^{-1/2}) \tag{23}
\]
uniformly, by (21). All inverse resolvents map \(L^2\) to \(H^2\) by ellipticity, so the eliminated vector belongs to the correct operator domain.

Denote by \(\Pi^\perp\) the orthogonal projection onto \(\psi^\perp\) in \(L^2\), preserving \(H^2\). By simplicity and spectral isolation, \(\Pi^\perp(D-e)\Pi^\perp\) has uniformly bounded inverse \(L^2\cap\psi^\perp\to H^2\cap\psi^\perp\) for \(e\) in the disk. By (23) the same is true for \(\Pi^\perp S_n(e)\Pi^\perp\), by the Neumann series. Hence the candidate for the first component of an actual eigenvector can be fixed to have ground coefficient one:
\[
 v_n(e)=\psi+w_n(e),\qquad
 w_n(e)=-(\Pi^\perp S_n(e)\Pi^\perp)^{-1}\Pi^\perp T_n(e)\psi. \tag{24}
\]
The \(w_n(e)\) are analytic. In fact \(\|w_n(e)\|_{H^2}=O(n^{-1})\). To verify this stronger bound, note that \(h=L\psi\) is a fixed smooth function. The exact resolvent identity
\[
 R_n(e)h=(i\zeta_n)^{-1}h-
             (i\zeta_n)^{-1}R_n(e)(D-e)h
\]
and (21) imply
\[
 \|T_n(e)\psi\|_2
 \le |(i\zeta_n)^{-1}|\big(\|Lh\|+
             \|L R_n(e)\|\,\|(D-e)h\|\big)=O(n^{-1}),
\]
which proves the estimate on (24).

The remaining scalar equation for a null vector of (22) is thus
\[
 F_n(e)=E-e+\langle\psi,T_n(e)(\psi+w_n(e))\rangle=0. \tag{25}
\]
This is a holomorphic scalar equation. Using the skew adjoint identity of \(L\) and the preceding resolvent identity,
\[
 \begin{aligned}
 \langle\psi,T_n(e)\psi\rangle
 &=-\langle L\psi,R_n(e)L\psi\rangle\\
 &=-\frac{\|L\psi\|_2^2}{i\zeta_n(e)}+O(n^{-2})
 =\frac{i c_\psi}{\zeta_n(e)}+O(n^{-2}). 
 \end{aligned} \tag{26}
\]
The second-order remainder is uniform since the \(L^2\to L^2\) norm of \(R_n(e)\) is \(O(n^{-1})\) and \(h,(D-e)h\) are uniformly bounded. The other scalar term is also \(O(n^{-2})\):
\[
 |\langle\psi,T_n(e)w_n(e)\rangle|
 =|\langle L\psi,R_n(e)Lw_n(e)\rangle|
 \le C n^{-1}\|w_n(e)\|_{H^2}=O(n^{-2}). \tag{27}
\]
Consequently
\[
 F_n(e)=E-e+\frac{i c_\psi}{\zeta_n(e)}+O(n^{-2}). \tag{28}
\]
On the boundary of the fixed disk about \(E\), the last terms are uniformly \(O(n^{-1})\), strictly smaller for large \(n\) than \(|E-e|\). Rouché's theorem gives a root \(e_n\) of (25) in the disk, indeed one root counted with multiplicity of that scalar equation. At this root (28) yields
\[
 e_n=E+\frac{i c_\psi}{n}+O(n^{-2}). \tag{29}
\]
The vector \((v_n(e_n),-R_n(e_n)Lv_n(e_n))\) has nonzero first component and belongs to \(H^2(\mathbb T;\mathbb C^2)\); it is a null vector of (20). Multiplying by \(e^{iny}R(s)\) gives an actual nonzero null vector of the full stationary pencil at frequency \(\zeta_n(e_n)\). Its \(y\)-mode is nonzero, so its displacement class in (17) is nonzero. The wave-state vector with velocity \(i\zeta_n(e_n)\) times this displacement is an actual eigenvector of \(\mathcal G\) with eigenvalue \(z_n=i\zeta_n(e_n)\).

Finally
\[
 \zeta_n(e_n)-\sqrt{n^2+E}
 =\frac{e_n-E}{\zeta_n(e_n)+\sqrt{n^2+E}}
 =\frac{i c_\psi}{2n^2}+O(n^{-3}),
\]
using (29). Multiplication by \(i\) proves (6) with the required negative real part to leading order. Here \(c_\psi>0\) was proved in §4. This spectral calculation does not assert simplicity on the full torus (the \(-n\) mode, for example, is separate). The local scalar root and the explicit eigenvector suffice.

As an alternative proof of the all-time lower bound in (5), normalize these actual generator eigenvectors in energy. Their graph norms are \(1+O(n)\), and their exact evolution has norm \(e^{t\operatorname{Re} z_n}\). Taking \(n\) proportional to \(\sqrt t\) in (6) leaves this norm bounded below uniformly. This gives again the \(t^{-1/2}\) lower bound on the domain-to-energy operator norm. The quasimode proof in §5 does not depend on the spectral asymptotic.

## 7. Complete dichotomy for all smooth transverse rank-one damping fields

The example (1) is one member of an exact class. Let \(W:\mathbb T_s\to\operatorname{Sym}_2(\mathbb R)\) be **any** smooth real positive semidefinite matrix field, of rank exactly one at every point, extended independently of \(y\). Its positive eigenvalue \(d(s)=\operatorname{tr}W(s)\) is smooth and strictly positive and hence satisfies \(0<d_-\le d(s)\le d_+<\infty\). The rank-one orthogonal projection \(W/d\) can always be represented as (1) by a smooth angle lift \(\phi\in C^\infty(\mathbb R;\mathbb R)\) with
\[
 \phi(s+2\pi)=\phi(s)+m\pi,\qquad g(s)=\phi'(s),\qquad
 m\in\mathbb Z.
 \tag{30}
\]
To verify this, put \(K=I-W/d\), a real rank-one orthogonal projection. The function \(K_{11}-K_{22}+2i K_{12}\) is smooth, periodic and of modulus one: locally it is \(e^{2i\phi}\) by writing the kernel line as \(\mathbb R(\cos\phi,\sin\phi)\). Lifting the circle-valued function along the simply connected real line gives a smooth angle \(\phi\) with the indicated winding. This yields \(K=R e_1e_1^T R^T\) and
\[
 W(s)=d(s)R(s)\begin{pmatrix}0&0\\0&1\end{pmatrix}R(s)^T. \tag{30a}
\]
Thus \(W\) is periodic, \(g\) is periodic, and \(R(s+2\pi)=(-1)^m R(s)\). No monotonicity or nonzero speed assumption is imposed.

**Theorem 2 (complete rank-one damping dichotomy).** For every such field \(W\), exactly one of the following alternatives holds:

* Either the kernel line of \(W\) is constant, or there exist an integer \(k\ge1\) and linearly independent real vectors \(a,b\in\mathbb R^2\) such that the kernel line of \(W(s)\) is the line spanned by \(a\cos(ks)+b\sin(ks)\) for every \(s\). In both cases there are exact nonzero undamped eigenfunctions of the free Laplacian. Consequently the Schrödinger observation fails and uniform energy decay to zero fails. The nonconstant exceptional case is necessarily of even winding \(m=2k\,\operatorname{sign}\det(a,b)\).
* In every other case (in particular every odd \(m\), every nonconstant kernel line with a point of zero rotation speed, and every nonconstant winding-zero kernel line), the spatial mean of \(W\) is positive definite, the Schrödinger observation holds, \(P(\lambda)\) is invertible for \(\lambda\ne0\), the stationary endpoint is attained, and the exact two-sided rate (5) holds.

In the second alternative let \(D=-\partial_s^2+g^2\) and \(L=-2g\partial_s-g'\) be defined on the scalar circle with periodic boundary conditions if \(m\) is even and antiperiodic ones if \(m\) is odd. Write \(E\) for the lowest eigenvalue of \(D\), \(\Pi_E\) for the corresponding orthogonal projection, and
\[
 A_E=\Pi_E L^*d^{-1}L\Pi_E\big|_{\operatorname{ran}\Pi_E}.
 \tag{31}
\]
This is a positive definite finite-dimensional Hermitian matrix. For each distinct eigenvalue \(c\) of \(A_E\), there are actual damped-wave generator eigenvalues in every sufficiently large positive \(y\)-Fourier mode \(n\), with
\[
 z_{n,c}=i\sqrt{n^2+E}-\frac{c}{2n^2}+O(n^{-3}). \tag{32}
\]
The finite-dimensional construction gives the indicated eigenfrequency clusters even if \(E\) is multiple; no simplicity of the full two-dimensional generator is asserted.

*Proof of the dichotomy.* If the kernel line is constant (even if \(d\) varies), choose a nonzero constant vector in it and multiply by any scalar Laplacian eigenfunction, for example \(e^{iy}\). This is a nonzero undamped mode of positive energy. Henceforth suppose the kernel line is nonconstant. The mean matrix of \(W\) is positive definite: a nonzero vector with vanishing mean quadratic form would be in the kernel at every point by continuity and nonnegativity, forcing the same kernel line everywhere.

The physical vector \(u\) is periodic; its rotated coordinates \(R^T u\) are periodic for even \(m\) and antiperiodic for odd \(m\). In the latter case the \(s\)-boundary conditions for \(H^2\) mean \(V(s+2\pi)=-V(s)\) and \(V'(s+2\pi)=-V'(s)\); \(H^1\) has the corresponding trace condition for \(V\). Because \(g\) is periodic, formula (7) and the skew-adjoint integration by parts for \(L\) are unchanged: the two endpoint signs cancel in products. Both boundary choices give a selfadjoint nonnegative \(D\) with compact resolvent. Its lowest eigenvalue is strictly positive for a nonconstant kernel line: a zero eigenvalue would make both the first derivative and \(gV\) vanish in the quadratic form, hence \(V\) would be a nonzero constant and \(g=0\) almost everywhere, which is impossible. This also gives \(\|Lh\|_2\le C\|D^{1/2}h\|_2\), using boundedness of \(g,g'\) and the positive lowest eigenvalue.

An undamped free eigenfunction again satisfies (8) on each \(y\)-mode, with the appropriate \(s\)-boundary conditions.

First suppose \(g\) has a zero and is not identically zero. Some connected component of the open set \(\{s:g(s)\ne0\}\) on the real cover is a nonempty interval with a finite endpoint at which \(g\) vanishes: the zero set is nonempty and periodic, hence the components lie between its repeated points. On this interval the first equation of (8) gives \(V=C_0|g|^{-1/2}\), because \((\sqrt{|g|}\,V)'=0\). A solution \(V\in H^2\) is continuous across the finite endpoint, whereas \(|g|^{-1/2}\) tends to infinity there. Thus \(C_0=0\) on this component. The second equation of (8) is a scalar second-order equation with smooth coefficients; \(V=0\) on a nonempty open interval implies \(V=V'=0\) at an interior point, and ordinary differential uniqueness yields \(V=0\) on the whole cover. This excludes every invisible mode when the rotation speed has a zero. It includes winding-zero nonconstant kernel lines, since a continuous periodic nowhere-zero \(g\) has fixed sign and nonzero integral.

It remains to consider \(g\) nowhere zero. Then its sign \(\varepsilon_g\in\{1,-1\}\) is fixed, and \(LV=0\) on the real cover has exactly \(V=C_0|g|^{-1/2}\). This function is periodic, so for odd \(m\) it obeys the antiperiodic boundary condition only for \(C_0=0\). Hence no invisible mode occurs for odd winding in any case.

For even \(m\), put \(v(s)=|g(s)|^{-1/2}R(s)e_1\), a real periodic vector. By (7), the condition that \(|g|^{-1/2}\) be an eigenfunction of \(D\) with eigenvalue \(\mu\) is exactly
\[
 -v''=\mu v, \tag{33}
\]
since \(L(|g|^{-1/2})=0\). The real Wronskian is
\[
 \det(v(s),v'(s))=|g(s)|^{-1}g(s)=\varepsilon_g. \tag{34}
\]
In particular \(v,v'\) are linearly independent. A nonzero periodic real solution of (33) with this Wronskian has \(\mu=k^2\) for a positive integer \(k\), and
\[
 v(s)=a\cos(ks)+b\sin(ks),\qquad k\det(a,b)=\varepsilon_g.
 \tag{35}
\]
Indeed \(-\partial_s^2\) on the periodic circle has eigenvalues \(k^2\); \(\mu=0\) would give constants and contradict (34). The determinant condition follows by differentiating (35). In particular the kernel line is the stated ellipse line. Its full vector angle winds \(k\,\operatorname{sign}\det(a,b)\) times over \(2\pi\), since an invertible real linear transformation of the unit circle has degree given by its orientation sign. The line-field angle lift (30) therefore has \(m=2k\,\operatorname{sign}\det(a,b)\).

Conversely, if the kernel line admits the stated elliptical representation, put \(h(s)=a\cos(ks)+b\sin(ks)\). This vector never vanishes by independence of \(a,b\). It is a periodic real vector field lying in the kernel at all points and satisfies \(-h''=k^2 h\) componentwise. Thus \(e^{iny}h(s)\) gives an exact undamped free eigenfunction for every integer \(n\), with eigenvalue \(n^2+k^2\). The orientation formula may also be seen by differentiating its polar angle: \(\phi'(s)=k\det(a,b)/|h(s)|^2\), since two continuous lifts of the same line angle differ by a constant multiple of \(\pi\). Taking nonzero \(n\) makes an explicit mean-zero state of positive energy. The observation integral is zero on this eigenfunction and its undamped wave oscillation has constant energy. This proves failure of observation and decay in the first alternative and identifies every possible undamped case.

For every field in the second alternative, the Schrödinger proof in §3 uses only periodicity of \(W\), its positive definite mean, its bounded matrix Fourier coefficients tending to zero, and the lack of undamped free eigenfunctions. These have all just been proved. In particular the \(s\)-energy spaces \(F_\ell\) are still the **physical periodic** eigenspaces of the free Laplacian; the rotating-frame boundary condition does not change this observation argument. Since \(W^2\le d_+ W\), the stationary upper-bound proof is likewise unchanged except for this harmless uniform constant in the imaginary-part estimate, and Fredholm invertibility follows from the no-undamped-mode condition. The abstract upper bound for the energy and the zero-frequency quotient argument use only the observation, positive definite mean and absence of invisible modes, so remain valid.

For the lower bound take any normalized ground eigenfunction \(\psi\) of \(D\) in the chosen periodic or antiperiodic domain. It has \(L\psi\ne0\), since the opposite condition would give an undamped eigenfunction. Put \(\lambda_n=\sqrt{n^2+E}\) and replace the rotated quasimode vector in (14) by
\[
 \binom{\psi}{i\lambda_n^{-1}d^{-1}L\psi}.
\]
The physical product with \(R\) is periodic with all its derivatives, since the two factors have the same endpoint sign. In the rotated stationary matrix the lower right entry is \(D-E+i\lambda_n d\). Its application to the trial vector gives exactly
\[
 \binom{-i\lambda_n^{-1}L(d^{-1}L\psi)}
       {i\lambda_n^{-1}(D-E)(d^{-1}L\psi)}. \tag{35a}
\]
The two leading terms in the second component cancel, since \(i\lambda_n d(i\lambda_n^{-1}d^{-1}L\psi)=-L\psi\). The residual is \(O(\lambda_n^{-1})\), with norm of the trial vector at least one. Thus the quasimode argument in §5 proves the matching lower bound at every large time, completing the rate assertion in this alternative.

It remains to justify the eigenfrequency coefficient with the variable damping strength and a possibly multiple ground eigenvalue of the antiperiodic operator. On the same fixed complex disk near \(E\) and branch \(\zeta_n(e)=\sqrt{n^2+e}=n+O(n^{-1})\), replace the inverse and Schur operator of §6 by
\[
 R_n^d(e)=(D-e+i\zeta_n(e)d)^{-1},\quad
 T_n^d(e)=L R_n^d(e)L,\quad S_n^d(e)=D-e+T_n^d(e). \tag{35b}
\]
The uniform resolvent bounds of (21) follow also for variable \(d\), now from quadratic forms instead of the scalar spectral calculus. For \(A_n(e)=D-e+i\zeta_n(e)d\), on its periodic or antiperiodic \(H^2\) domain,
\[
 \operatorname{Im}\langle h,A_n(e)h\rangle
 =-\operatorname{Im}e\,\|h\|^2+\operatorname{Re}\zeta_n(e)\langle h,d h\rangle
 \ge c n\|h\|^2
\]
for large \(n\), uniformly on the complex disk. This uses \(d_->0\) and bounded \(e\). Thus \(A_n(e)\) is injective with \(\|A_n(e)h\|\ge c n\|h\|\). It is a Fredholm operator of index zero by composition with \((D+1)^{-1}\) and boundedness of the remaining multipliers, and is therefore invertible. In particular \(\|R_n^d(e)\|\le C/n\). If \(h=R_n^d(e)f\), the real part of the same pairing gives
\[
 \langle h,Dh\rangle
 \le\|h\|\|f\|+
 \big(|\operatorname{Re}e|+|\operatorname{Im}\zeta_n(e)|d_+\big)\|h\|^2
 \le C n^{-1}\|f\|^2.
\]
Hence \(\|D^{1/2}R_n^d(e)\|\le C/\sqrt n\), and also \(\|L R_n^d(e)\|\le C/\sqrt n\). These bounds are uniform for complex \(e\) in the disk. The adjoint inverse has the same \(L^2\) norm, either by taking adjoints of the bounded inverse or from the negative imaginary form. The family \(A_n(e):H^2\to L^2\) is holomorphic and invertible, so its inverse is holomorphic \(L^2\to H^2\). The Schur equation in (35b) is exactly equivalent to the original two-component pencil by elimination of the damped component.

Thus \(T_n^d=O(n^{-1/2})\) as \(H^2\to L^2\). On fixed smooth functions \(h\), we have the exact identity
\[
 R_n^d(e)h=(i\zeta_n)^{-1}d^{-1}h
 - (i\zeta_n)^{-1}R_n^d(e)(D-e)d^{-1}h. \tag{35c}
\]
Both \(d^{-1}\) and its derivatives are smooth and bounded. This follows by applying \(A_n(e)\) to \(d^{-1}h\) and multiplying by its inverse, so it remains valid on the stated domains without assuming that \(D\) and \(d\) commute.

The ground eigenspace \(F=\operatorname{ran}\Pi_E\) of \(D\) has finite dimension \(r\le2\) by uniqueness of the second-order scalar ODE at each pair of initial values. It consists of smooth functions. The map \(L\) is injective on \(F\) by the already excluded joint eigenfunction condition, so \(A_E\) in (31), defined equivalently by the Gram pairing \(\langle f,A_Eh\rangle=\langle Lf,d^{-1}Lh\rangle\) for \(f,h\in F\), is positive definite.

On a fixed disk near \(E\) containing no other eigenvalues of \(D\), write \(\Pi^\perp=I-\Pi_E\). As before, the complement block \(\Pi^\perp S_n^d(e)\Pi^\perp\) is uniformly invertible \(L^2\cap F^\perp\to H^2\cap F^\perp\) for large \(n\). Define an analytic linear correction
\[
 w_n(e):F\to H^2\cap F^\perp,\qquad
 w_n(e)f=-(\Pi^\perp S_n^d(e)\Pi^\perp)^{-1}\Pi^\perp T_n^d(e)f .
\]
Identity (35c) and \(\|L R_n^d(e)\|\le C/\sqrt n\) show that \(\|T_n^d(e)f\|_2=O(n^{-1})\) uniformly for unit \(f\in F\) (all derivatives of these finitely many basis functions are bounded). Thus \(\|w_n(e)\|_{F\to H^2}=O(n^{-1})\). The reduced equation is
\[
 M_n(e)=(E-e)I_F+\Pi_E T_n^d(e)(I_F+w_n(e)).
\]
For basis vectors \(f,h\in F\), the skew identity and (35c) give
\[
 \langle f,T_n^d(e)h\rangle
 =-\langle Lf,R_n^d(e)Lh\rangle
 =\frac{i}{\zeta_n(e)}\langle Lf,d^{-1}Lh\rangle+O(n^{-2})
\]
uniformly. The remainder bound follows from \(\|R_n^d(e)\|\le C/n\) and smoothness of the fixed basis vectors and \(d\). The correction term is bounded by
\(\left|\langle Lf,R_n^d(e)L w_n(e)h\rangle\right|=O(n^{-2})\),
using again the \(L^2\) inverse norm and the \(H^2\) bound of \(w_n(e)\). Consequently, uniformly in the disk,
\[
 M_n(e)=(E-e)I_F+i A_E/\zeta_n(e)+O(n^{-2})
       =(E-e)I_F+i A_E/n+O(n^{-2}) . \tag{36}
\]
These bounds are in operator norm on \(F\), whose dimension is fixed.

Put \(e=E+\tau/n\). On every bounded \(\tau\)-disk, for large \(n\),
\[
 nM_n(E+\tau/n)=-\tau I_F+i A_E+O(n^{-1}),
\]
uniformly. For each distinct eigenvalue \(c>0\) of \(A_E\), choose a small fixed circle around \(ic\), disjoint from the other eigenvalues of \(i A_E\). The determinants converge uniformly on these circles to \(\det(-\tau I_F+i A_E)\), which is nonzero on them. Rouché gives the same positive number of zeros in each circle, counted with multiplicity. At any such zero \(\tau_n\), take a unit vector in the kernel of the reduced matrix and use its norm equation. Because \(i A_E\) is normal,
\[
 {\rm dist}(\tau_n,\sigma(i A_E))\le C/n.
\]
For the zeros in the selected circle the closest eigenvalue is \(ic\) once \(n\) is large; hence \(e_n=E+ic/n+O(n^{-2})\). Lifting any nonzero kernel vector through \(w_n\) and the eliminated second component of (20) produces a nonzero exact physical periodic eigenvector by the same boundary-sign cancellation as before. The square-root expansion then gives (32).

This completes the classification of all smooth real positive semidefinite \(2\times2\) matrix damping fields of rank exactly one on the transverse circle, including variable positive strength, odd winding, and changing-sign or vanishing rotation speed. Precisely the fields with a constant kernel line and the elliptical line fields admit exact undamped waves; outside them the same sharp abstract rate and spectral mechanism hold. \(\square\)

## 8. Interpretation and antecedents

This example differs from a scalar indicator or a scalar vanishing damping profile. The effective undamped polarization is a line that rotates with transverse position. Weak damping loss arises when its transverse motion couples to the heavily damped orthogonal polarization with amplitude of order \(1/\lambda\). This is consistent with a positive spatial mean of the damping matrix and exact Schrödinger observation; these conditions do not force scalar-like endpoint exclusion for matrix-valued damping. In particular, the proof does not contradict Deng's scalar result.

The change of rotating frame (7) creates first-order coupling, but (2) itself contains no conservative matrix potential or spatial coupling beyond the scalar Laplacian. Thus (1) is a purely damping-generated mechanism in the physical coordinates, distinct from the classical displacement-coupled models where the conservative part is deliberately a coupled operator. We credit the established vectorial wave framework, the indirect stabilization literature, and the abstract observability-to-decay theorem in full. We do not assert priority for all abstract examples of optimal \(t^{-1/2}\) stabilization.

## References

[1] N. Anantharaman and M. Léautaud, with appendix by S. Nonnenmacher, *Sharp polynomial decay rates for the damped wave equation on the torus*, Anal. PDE 7 (2014), 159–214. §2A, Theorem 2.3, Proposition 2.4; literal open Question (3) in §2C, printed p. 169. https://msp.org/apde/2014/7-1/apde-v7-n1-p06-p.pdf

[2] Z. Deng, *Endpoint Exclusion for Bounded Damping on the Standard Flat Two-Torus*, arXiv:2611.26631v1, Theorem 1.1, scalar damping exact endpoint exclusion. https://arxiv.org/html/2611.26631v1

[3] P. Kleinhenz, *Quasimodes for the Stationary Damped Wave Operator: Sharp Decay from Schrödinger Observability*, CIRM 2024, Question 1, scalar \(W\). https://nsa.fjfi.cvut.cz/problems/06_CIRM_2024/2024-01/2024-01_CIRM_Kleinhenz.pdf

[4] G. Klein, *Best exponential decay rate of energy for the vectorial damped wave equation*, arXiv:1707.07893, SIAM J. Control Optim. (2018), DOI10.1137/17M1142636. This is the direct general smooth matrix-damping framework and its exponential/strong stabilization theory; we discuss exact polynomial saturation in a particular local model rather than claiming to introduce vectorial damping. https://arxiv.org/pdf/1707.07893

[5] A. Borichev and Y. Tomilov, *Optimal polynomial decay of functions and operator semigroups*, Math. Ann. 347 (2010), 455–478. Classical abstract polynomial stability machinery imported through [1]; the lower bound here also has a direct contraction-Duhamel proof.

[6] F. Alabau-Boussouira, P. Cannarsa and V. Komornik, *Indirect internal stabilization of weakly coupled evolution equations*, J. Evol. Equ. 2 (2002), 127–150. DOI:10.1007/s00028-002-8083-0. Classical indirect internal stabilization and polynomial decay; different conservative coupling framework.

[7] F. Alabau-Boussouira and M. Léautaud, *Indirect stabilization of locally coupled wave-type systems*, ESAIM Control Optim. Calc. Var. 18 (2012), 548–582, DOI:10.1051/cocv/2011106. Localized zero-order coupling in the conservative part. https://www.numdam.org/item/COCV_2012__18_2_548_0/

[8] C. Kassem, A. Mortada, L. Toufayli, A. Wehbe, *Local indirect stabilization of N–d system of two coupled wave equations under geometric conditions*, C. R. Math. 357 (2019), DOI:10.1016/j.crma.2019.06.002. Velocity-coupled systems and optimal polynomial eigenvalue examples in one space dimension, a distinct setup. https://numdam.org/articles/10.1016/j.crma.2019.06.002/

The prior and discovery lanes independently cold-reconstructed the complete local matrix proof, including the quotient dynamics, actual eigenfrequency calculation, complete line-field classification, variable-strength complex form inverse, and finite-dimensional ground compression. The direct current exact-scope searches found the credited Klein vectorial theory and the distinct coupled-wave and scalar precedents, but no matching transverse rank-one matrix classification. Live registry screening (WRS 14,045 records; AIRR 5,302 records) returned no exact matching model or classification. The fresh full own-repository tree at commit d5537a3ff914ba07e943458b2e7c3820b0704288 returned no broad matching rotating rank-one, vectorial damped-wave, or Anantharaman–Klein–Léautaud alias. These are scoped independent proof and literature checks, not a claim of external peer review. The stated novelty target is the local transverse rank-one damping classification, with an explicit fixed smooth coefficient, exact observation, no invisible eigenmode in the nonexceptional class, quantitative sharp rate and actual spectral coefficients. No generic first abstract example claim and no scalar counterexample claim.
