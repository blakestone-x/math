# Computing the instability index of periodic elliptic operators: finite residual certificates and an obstruction from invisible leading coefficients

## Abstract

We address the periodic instability-index question posed by Marina Chugunova at the 2015 AIM workshop, specifying two different models for access to the operator. For an arbitrary-order, possibly complex, matrix-valued coercive divergence-form realization on a torus, with merely bounded measurable coefficients, a finite Fourier Galerkin matrix accompanied by finitely many residual-norm upper bounds gives an exact, rigorous certificate for the number of eigenvalues in the open right half-plane, counted algebraically. Under effective \(L^2\) coefficient access and the sole spectral promise of no imaginary-axis eigenvalues, searching for such a certificate always terminates. Without that promise, the instability index is uniformly lower semicomputable, and uniform exact computation for general computable coefficients is impossible even for a constant zeroth-order coefficient. With only exact Fourier matrix entries, even a uniform gap at the imaginary axis does not suffice for a terminating correct algorithm: two real analytic scalar divergence-form generators, one with constant leading coefficient and index one and the other with an arbitrarily high-frequency leading coefficient and index three, have identical entries on any prescribed finite Fourier block and a common uniform spectral gap. A second example shows the same failure with the principal coefficient held fixed and uniformly bounded lower-order weak-form coefficients. An exact change of coordinate and a three-dimensional trial space prove this obstruction without an asymptotic homogenization argument. On the hyperbolic class the unqualified Fourier Galerkin indices nevertheless eventually equal the true index, with no general finite stopping guarantee from those entries alone. This distinguishes convergence, verified computation with effective residual information, and impossibility for entry-only data.

## 1. Source question, setting, and result

Chugunova [1] asked when the total number of unstable eigenvalues of a non-self-adjoint differential operator can be recovered from its finite trigonometric-polynomial restrictions. Earlier work by Burchard–Chugunova [2] treats particular fourth-order coating/rimming operators through a Lyapunov quadratic form. Johnson–Zumbrun [3] prove convergence in location and multiplicity of Hill's method for broad classes of periodic operators. The present question concerns a finite certificate rather than only eventual convergence, and asks what data are sufficient or provably insufficient for such a certificate. It is closely related to, but not a substitute for, general spectral inclusion/exclusion and computational spectral theory [4–6].

Fix any spatial dimension \(n\ge1\), fibre dimension \(r\ge1\), and integer order parameter \(m\ge1\). Use the normalized Haar measure on \(\mathbb T^n=(\mathbb R/2\pi\mathbb Z)^n\). Let

\[
H=L^2(\mathbb T^n;\mathbb C^r),\qquad V=H^m(\mathbb T^n;\mathbb C^r),
\quad
\|v\|_V^2=\sum_{k\in\mathbb Z^n}(1+|k|^2)^m|\widehat v(k)|^2.
\]

Use inner products linear in the first argument and identify \(V^*\) with the continuous antilinear functionals in the second argument. Let \(\mathfrak a:V\times V\to\mathbb C\) be a sesquilinear form linear in its first argument satisfying

\[
|\mathfrak a(u,v)|\le M\|u\|_V\|v\|_V,\qquad
\operatorname{Re}\mathfrak a(u,u)\ge a\|u\|_V^2-b\|u\|_H^2,\quad a>0,\quad b\ge0.
\tag{1}
\]

The associated generator \(A\) is the negative form operator:

\[
D(A)=\{u\in V:\exists f\in H,\ \mathfrak a(u,v)=-\langle f,v\rangle_H\ \forall v\in V\},\qquad Au=f.
\tag{2}
\]

In particular we cover differential forms

\[
\mathfrak a(u,v)=
\sum_{|\alpha|,|\beta|\le m}\int_{\mathbb T^n}
\left\langle C_{\alpha\beta}(x)\partial^\alpha u(x),\partial^\beta v(x)\right\rangle_{\mathbb C^r}\,dx
\tag{3}
\]
with bounded measurable complex matrices \(C_{\alpha\beta}\), provided (1) holds. Strong ellipticity and lower-order relative bounds are typical ways to supply (1); our theorem takes the exact latter estimate as its hypothesis and does not attempt to decide it from arbitrary coefficients. No differentiability of the coefficients in (3) is required. The form operator, not a potentially invalid classical expression differentiating rough coefficients, is the realization throughout.

Let \(V_N\) span all Fourier vectors with integer frequencies \(k\) of \(\|k\|_\infty\le N\), including all \(r\) fibre coordinates. Let \(P_N\) be the orthogonal Fourier projection and \(A_N\) the finite matrix determined by \(\langle A_Nu,v\rangle=-\mathfrak a(u,v)\) for \(u,v\in V_N\). The index is

\[
\kappa(A)=\sum_{\lambda\in\sigma(A),\ \operatorname{Re}\lambda>0}
\operatorname{algmult}(\lambda).
\tag{4}
\]

We call the operator hyperbolic here if \(\sigma(A)\cap i\mathbb R=\varnothing\). This concerns the spectral axis only.

**Theorem 1 (positive result).**

1. The spectrum of \(A\) in the closed right half-plane is finite, including algebraic multiplicities. The same universal bounded rectangle contains the right-half-plane spectra of every \(A_N\).
2. The explicit finite-matrix inequalities (11) and (14) below certify \(\kappa(A)=\kappa(A_N)\). They use a finite number of dual residual-norm upper bounds, a finite matrix inverse and a finite mesh on a fixed contour.
3. For every hyperbolic \(A\) satisfying (1), such certificates exist, and \(\kappa(A_N)=\kappa(A)\) for all sufficiently large \(N\), independently of whether the form is effectively supplied.
4. If the positive coercivity constant \(a\) and bounds \(b,M\) are supplied effectively, and the Fourier form entries and residuals of finite Fourier polynomials can be approximated with arbitrarily certified precision as specified in §4, the procedure searches effectively and terminates on the entire hyperbolic class. It does not require a supplied lower bound on the distance of the spectrum from the imaginary axis. The coefficients (3) may be supplied simply by effective \(L^2\) approximation together with (1).
5. Without hyperbolicity, the index is uniformly lower semicomputable on the same effective class. The unrestricted exact integer problem is not computable, even for scalar constant-coefficient second-order generators with a computable constant perturbation.

**Theorem 2 (entry-only obstruction).** Fix \(n=r=m=1\). Among real analytic coefficients \(1\le c_1(x)\le3\), with the same uniform form bounds (1) and with spectrum uniformly separated from the imaginary axis, no terminating algorithm using only finitely many adaptive exact Fourier entries of \(A\), even with these bounds and the gap promise, can determine \(\kappa(A)\) for every input. This failure already holds for an explicit countable family of trigonometric-polynomial leading coefficients with rational Fourier entries. Each member nevertheless has eventually correct Galerkin indices. The same obstruction holds with fixed constant principal coefficient and uniformly bounded lower-order coefficients in the weak form (3), as shown in §6.1.

The two results distinguish, in particular, exact entries from norm information about coefficient tails. The second cannot be explained by an eigenvalue approaching the imaginary axis.

## 2. Shifted resolvents and a finite error certificate

Choose the real shift \(\gamma=b+2\) (or any supplied larger rational value, making \(\gamma>b+1\)). Put

\[
\mathfrak b(u,v)=\gamma\langle u,v\rangle_H+\mathfrak a(u,v).
\]

It is bounded on \(V\) and has real coercivity at least \(a\|u\|_V^2\). By complex Lax–Milgram it defines a bounded inverse \(V^*\to V\) of norm at most \(1/a\). Its restriction to \(H\) is \(R=(\gamma I-A)^{-1}\), with \(\|R f\|_V\le a^{-1}\|f\|_{V^*}\). The operator (2) is densely defined and closed: if \(u_j\to u,\ Au_j\to f\) in \(H\), then \(u_j=R(\gamma u_j-Au_j)\to R(\gamma u-f)\) in \(V\), giving closure. Density follows because the adjoint form has the analogous coercive inverse and the \(H\)-adjoint of \(R\) has zero kernel, or equivalently the standard first representation theorem for closed sectorial forms. The embedding \(V\hookrightarrow H\) is compact by its Fourier weights, so \(R\) is compact.

The finite inverse

\[
R_N=(\gamma I_{V_N}-A_N)^{-1}P_N
\tag{5}
\]
extended by zero on \(V_N^\perp\), obeys the same \(H\to V\) estimate, using the \(V^*\) norm of the original right-hand side. For an eigenvector of \(A\) or \(A_N\), normalized in \(H\), the eigenvalue identity gives

\[
\operatorname{Re}\lambda\le b-a\|u\|_V^2.
\]
Hence if \(\operatorname{Re}\lambda\ge0\), then
\[
0\le\operatorname{Re}\lambda\le b,\qquad
|\operatorname{Im}\lambda|\le|\lambda|=|\mathfrak a(u,u)|\le M b/a.
\tag{6}
\]
All such eigenvalues are within the displayed rectangle. Compactness of the resolvent gives discrete eigenvalues of finite algebraic multiplicity there. It also excludes infinitely many in this bounded region: the spectral map \(w=(\gamma-\lambda)^{-1}\) sends bounded \(\lambda\) away from zero in the compact-operator spectrum. For \(b=0\), there are no right-half-plane eigenvalues and (6) is vacuous. The same argument applies to every finite section.

Let \(0\le L\le N\) be integers and let \(\{e_j\}_{j\in J_L}\) be the orthonormal complex Fourier vectors of \(V_L\). For each \(j\in J_L\), solve exactly the finite shifted equation for \(u_{N,j}=R_N e_j\). Its dual residual is

\[
r_{N,j}(v)=\langle e_j,v\rangle-\mathfrak b(u_{N,j},v),\qquad v\in V.
\tag{7}
\]
It annihilates \(V_N\). By coercivity, subtraction of the exact equation and the Galerkin equation gives
\[
\|(R-R_N)e_j\|_H\le \|(R-R_N)e_j\|_V
\le a^{-1}\|r_{N,j}\|_{V^*}.
\tag{8}
\]
For any unit vector \(f\in H\), the high-input dual norm has the bound
\[
\|(I-P_L)f\|_{V^*}\le
(1+(L+1)^2)^{-m/2}\|f\|_H=:t_L\|f\|_H.
\tag{9}
\]
This uses only that a frequency outside \(V_L\) has Euclidean length at least \(L+1\). It does not assert high-frequency output regularity of the coefficients.

Use the Hilbert–Schmidt norm for the low-input block through (8) and the two energy bounds for the high-input block. For every \(L\le N\), the operator norm on \(H\) satisfies

\[
\|R-R_N\|_{H\to H}
\le
\frac1a\left[
\left(\sum_{j\in J_L}\|r_{N,j}\|_{V^*}^2\right)^{1/2}
+2t_L\right].
\tag{10}
\]
Thus if \(U_{N,j}\) are certified upper bounds for the residual norms, put

\[
E_{N,L}=\frac1a\left[
\left(\sum_{j\in J_L}U_{N,j}^2\right)^{1/2}
+2(1+(L+1)^2)^{-m/2}\right].
\tag{11}
\]
This is a rigorous upper bound for the full resolvent error. Its number of residual columns is finite and can be much smaller than \(\dim V_N\). The estimate requires a dual residual, not differentiability sufficient to make a strong \(L^2\) residual. Errors in solving the finite shifted equations can be included by using the actual approximate residuals and then including the finite matrix error separately, or avoided by certifying \(U_{N,j}\) for the exact finite inverse through interval linear algebra, as done below.

For future use, (10) has a vanishing right side along suitable choices of \(L,N\), even for noneffective forms (1). Fix \(L\). By Galerkin coercivity and boundedness, Céa's estimate gives, for each \(j\),
\[
\|R e_j-R_N e_j\|_V
\le \frac{\|\mathfrak b\|}{a}\inf_{v\in V_N}\|R e_j-v\|_V\longrightarrow0 .
\]
Orthogonality proves the estimate directly by pairing the difference against itself and replacing the second argument with \(Re_j-v\); density of Fourier polynomials proves its convergence. Consequently the residual norms in (7) converge to zero for each of the finitely many \(j\in J_L\). First choosing \(L\) large and then \(N\) large shows that \(\|R-R_N\|\to0\) as \(N\to\infty\). In particular no additional elliptic regularity of the coefficients, or fixed uniform convergence rate, has been assumed.

## 3. Winding and an exact instability count

Fix rational numbers \(B>b\), \(T>M b/a\) and choose the real positive shift \(\gamma>B\). We can, for example, first choose \(B>b\) with \(B<b+1\), and then use a rational \(\gamma>b+2\). The construction of §2 is unchanged. Let \(\mathcal C\) be the counterclockwise boundary of the rectangle \([0,B]+i[-T,T]\). Put
\[
Q_N(\lambda)=I_{V_N}+(\lambda-\gamma)(\gamma I_{V_N}-A_N)^{-1}.
\tag{12}
\]
On all of \(H\), \(I+(\lambda-\gamma)R_N\) is \(Q_N(\lambda)\oplus I\) in the decomposition \(V_N\oplus V_N^\perp\). Therefore its smallest singular value (infimum over unit vectors in \(H\)) is \(\min\{1,s_{\min}(Q_N(\lambda))\}\).

Choose a finite mesh \(\lambda_j\) on \(\mathcal C\) with every point on \(\mathcal C\) within distance \(h\) of at least one mesh point. Let \(s_j\) be certified lower bounds for \(s_{\min}(Q_N(\lambda_j))\). Set

\[
s_*=\min\{1,\min_j s_j-h/a\},\qquad K=\max_{\lambda\in\mathcal C}|\lambda-\gamma|.
\tag{13}
\]
Since \(\|R_N\|_{H\to H}\le1/a\), singular values are 1-Lipschitz in matrix operator norm and the variation of (12) between mesh points is at most \(h/a\). Consequently the finite conditions

\[
\boxed{\quad s_*>0,\qquad K E_{N,L}<s_*\quad}
\tag{14}
\]
ensure invertibility of
\[
I+(\lambda-\gamma)((1-t)R_N+tR),\qquad
\lambda\in\mathcal C,\quad 0\le t\le1,
\]
by the Neumann perturbation lemma. All the operators \(R_t=(1-t)R_N+tR\) in this homotopy are compact. The Möbius transformation \(w=(\gamma-\lambda)^{-1}\) maps the closed rectangle to a compact region not containing zero, conformally since \(\gamma>B\), and maps the boundary to an oriented Jordan curve. Invertibility above is precisely that \(w\) lies outside the spectrum of \(R_t\). The Riesz projection of \(R_t\) onto the interior of this curve is finite rank and norm continuous in \(t\). Its rank is constant: projections of norm difference less than one restrict injectively onto each other's ranges, and subdivision gives the claim for the whole interval. Spectral mapping for the resolvent preserves generalized eigenvector multiplicity for nonzero eigenvalues: the rational functions \(w=(\gamma-\lambda)^{-1}\) and its inverse have nonzero derivative, or use directly
\((R-wI)u=wR(A-\lambda)u\) on \(D(A)\) when \(w=(\gamma-\lambda)^{-1}\), with the corresponding Jordan-chain equivalence. Therefore rank equality gives the number of eigenvalues inside the rectangle for \(A\) and \(A_N\), counted with full algebraic multiplicity. By (6), exactly the positive-real-part eigenvalues are inside, and (14) excludes neutral eigenvalues of either operator. This proves Theorem 1(2).

The finite count may be obtained as the winding number of the polynomial \(\det Q_N(\lambda)\) around zero on \(\mathcal C\), since its roots are the eigenvalues of \(A_N\) with exact algebraic multiplicities, and the normalized shifted determinant is a nonzero constant times their characteristic polynomial. One can also integrate its logarithmic derivative \(\operatorname{Tr}(Q_N(\lambda)^{-1}(\gamma I-A_N)^{-1})\) and round the rigorously enclosed real integer, avoiding the computation of individual roots. Nonnormality or defective Jordan eigenvalues inside the contour do not affect the proof. The conditions use singular values, not only distances from approximate eigenvalues.

When \(A\) is hyperbolic, (6) means that \(I+(\lambda-\gamma)R\) is invertible on all of \(\mathcal C\), with a uniform positive lower singular bound. The norm convergence proved after (11) implies the same uniformly for large \(N\). By choosing \(L\) sufficiently large, then \(N\) sufficiently large, and finally choosing sufficiently sharp residual upper bounds and a fine enough singular-value mesh, (14) holds strictly. This proves existence of certificates for every hyperbolic input. Norm convergence also proves eventual correct index for **every** sufficiently large \(N\), whether or not a certificate is available at that \(N\). The distinction between existence and effective verification will matter in §6.

## 4. Effective data requirements and termination

We make the algorithmic assertion explicit. By an effective real or complex number we mean access to rational enclosures of arbitrarily small prescribed error; for a matrix, entrywise access is enough. Bounds in (1) may be supplied as positive rational \(a\), rational \(b,M\), since weakening them slightly preserves the hypotheses. For our abstract form, assume that its Fourier entries are effective and that, for any finite Fourier polynomial \(u\) with effective coefficients and any finite Fourier right-hand side \(f\), the number

\[
\|v\mapsto\langle f,v\rangle-\mathfrak b(u,v)\|_{V^*}
\tag{15}
\]
can be approximated from above to arbitrarily small error. Both hypotheses include effective information about the input, not a permission to assume an unknowable tail norm. The finite inverse (5) can be enclosed to arbitrary precision, since coercivity supplies a known positive lower singular bound in the \(H\)-orthonormal finite basis: \(\operatorname{Re}\langle(\gamma I-A_N)u,u\rangle\ge a\|u\|_V^2\ge a\|u\|_H^2\). Finite matrix entries, inverses, singular values and determinants are effective with interval bounds. The form bound controls the change in (15) under a perturbation of \(u\) in \(V_N\), so approximate finite solutions suffice to give upper bounds for the exact-column residuals in (7).

For differential forms (3) it suffices to supply approximating finite matrix-valued trigonometric polynomials \(C_{\alpha\beta}^{(p)}\) with explicit \(L^2\) errors tending to zero. This is the standard effective \(L^2\) description of the coefficients. To verify (15), for a finite \(u\) consider the vector products \(g_{\alpha\beta}=C_{\alpha\beta}\partial^\alpha u\) in \(L^2\). Approximating the coefficient in \(L^2\) by the supplied polynomial gives a certified \(L^2\) product error no greater than
\(\|C_{\alpha\beta}-C_{\alpha\beta}^{(p)}\|_{L^2}\|\partial^\alpha u\|_{L^\infty}\), with the finite-dimensional matrix norm chosen consistently (the Frobenius norm suffices). The latter supremum is bounded explicitly by the finite sum of absolute Fourier coefficients with derivative weights. The weak functional \(v\mapsto\langle g_{\alpha\beta},\partial^\beta v\rangle\) has dual norm at most \(\|g_{\alpha\beta}\|_{L^2}\), since the Fourier multiplier for \(\partial^\beta:H^m\to L^2\) has norm at most one. The analogous bound applies to the mass term. Consequently these weak residuals are approximable in \(V^*\) with certified error by finite Fourier sums, whose dual norm is exactly

\[
\|r\|_{V^*}^2=\sum_k(1+|k|^2)^{-m}|\widehat r(k)|^2
\tag{16}
\]
including the component sum. Formula (16) is valid for all the dual residuals by Riesz representation, and can be evaluated on the approximate finite sums using ordinary finite arithmetic with square-root bounds. The reverse triangle inequality and the certified residual error give upper bounds as accurate as requested. This proves the data-access assertion without computing distributional derivatives of rough coefficients.

A useful equivalent way to provide such effective \(L^2\) coefficient names is to give each coefficient's individual Fourier entries to arbitrary precision **and** its \(L^2\) norm to arbitrary precision. Parseval gives the squared tail norm by subtracting the finite partial sum from the norm squared. Searching at increasing cutoffs with certified subtraction gives a trigonometric polynomial approximation of any requested positive accuracy. A fixed nonsharp upper bound on the norm is not in general an effective name of this kind. In particular this model does not follow from raw Fourier entries and a uniform ellipticity bound alone.

For a given input, enumerate integers \(L,N\) with \(N\ge L\), rational meshes of the fixed contour with spacing tending to zero, and accuracy requests tending to zero. This can be done by dovetailing all finite parameter choices so that each needed accuracy at any finite \(L,N\) and mesh is eventually tried. Compute upper bounds in (11), and lower bounds in (13), using errors tending to zero for each fixed choice. Test the strict inequalities (14) by rational interval endpoints. If both pass, compute the finite winding number. The latter is effective, for example by interval approximations to the derivative of the determinant and a sufficiently fine polygon approximation whose homotopy avoids zero, or by approximating the contour integral of the logarithmic derivative using the certified inverse bound and its derivative. Compactness of the contour, and the strict positive singular values, make these finite steps terminate. Return the integer.

No failed check is reported as evidence that the operator is stable or unstable. For a hyperbolic input, §3 proves that some finite choice has a strict margin even for exact data, so the enumeration eventually verifies it with interval bounds. This is a terminating algorithm on the promised class, not an algorithm requiring a pre-known spectral gap or a uniform dimension bound on the Galerkin matrix. Arbitrarily small nonzero gaps can consume arbitrarily much computation.

## 5. Neutral spectrum and exact lower semicomputability

For arbitrary effective input satisfying (1), including potential imaginary-axis eigenvalues, the full index remains lower semicomputable. Replace the left edge of the contour by any rational \(q>0\) with \(q<B\). All positively shifted contours have the same exterior bounds (6); if the line \(\operatorname{Re}\lambda=q\) contains no eigenvalues, §3–§4 certify the exact number with real part \(>q\). Dovetail the certificate searches for all such positive rational \(q\); successful searches give integers no greater than \(\kappa(A)\). Report their running maximum, starting at zero. By finiteness (6), there exists a positive rational \(q\) below the minimum real part of every unstable eigenvalue when at least one exists, and this contour avoids the spectrum. Its search eventually succeeds, so the integer sequence is nondecreasing and eventually equals \(\kappa(A)\). If no unstable eigenvalue exists then every successful number is zero. There is no uniform rule announcing that this limit is final in general.

Indeed, suppose there were a uniformly terminating algorithm for the exact index even with neutral eigenvalues. For a Turing machine with halting time \(T\in\{1,2,\ldots\}\), define the computable real
\[
\eta=\begin{cases}2^{-(T+1)},&\text{if it halts},\\0,&\text{otherwise}.\end{cases}
\]
Its rational approximations are supplied uniformly in the program: simulate it for sufficiently many steps, output the exact dyadic if it halts by then and otherwise output zero with the remaining dyadic error bound. On the circle let \(A_\eta=\partial_x^2+\eta I\), with the ordinary periodic self-adjoint realization. Its eigenvalues are \(\eta-k^2\), \(k\in\mathbb Z\). Because \(0\le\eta\le1/4\), its index is zero if \(\eta=0\), and one if \(\eta>0\). The constants in (1) are uniform, and this constant effective coefficient satisfies every requirement of §4. An algorithm that returned the exact index on these inputs would solve the halting problem, a contradiction. This proves Theorem 1(5). It is the familiar undecidability of exact comparison at a computable real zero, here embedded in the precise periodic-instability question. We do not claim a new general theorem of undecidability of spectra.

## 6. Why raw Fourier entries cannot certify even a common positive gap

The absence of neutral eigenvalues is not enough if the evaluation set itself is weaker. Here we prove a stronger and genuinely different obstruction. On the circle use the fixed generator family
\[
A_0=2\partial_x^2+cI,\qquad
A_K=\partial_x\bigl(a_K(x)\partial_x\bigr)+cI,\quad a_K(x)=2+\cos Kx,\quad c=7/4,
\tag{17}
\]
for integers \(K\ge3\). All are real self-adjoint examples of the class under study with the same analytic and boundedness properties relevant here: \(1\le a_K\le3\), all coefficients are real analytic trigonometric polynomials; the zeroth-order coefficient is fixed. With \(\|u\|_{H^1}^2=\|u\|_H^2+\|u'\|_H^2\), we may use the same (1) constants \(a=1,b=1+c=11/4,M=3+c<5\) for every member, including \(A_0\). No fixed derivative or complex-strip bound is supplied for the varying coefficients.

For \(A_0\) the eigenvalues are \(c-2k^2\), so \(\kappa(A_0)=1\), and the spectral distance to the imaginary axis is \(1/4\). We determine the index of every \(A_K\) exactly, rather than asymptotically. Write \(H_K=-\partial_x(a_K\partial_x)\ge0\). Its harmonic-mean coefficient is

\[
\bar a_H=\left(\frac1{2\pi}\int_0^{2\pi}\frac{dx}{2+\cos Kx}\right)^{-1}=\sqrt3.
\tag{18}
\]
The last identity follows, for example, from the substitution \(t=\tan(x/2)\) for the single-period integral, and integer \(K\) gives the same normalized average. Define the increasing real analytic change of coordinate on the lifted line by
\[
y(x)=\sqrt3\int_0^x \frac{dt}{a_K(t)}.
\]
Then \(y(x+2\pi)=y(x)+2\pi\), and more strongly \(y(x+2\pi/K)=y(x)+2\pi/K\). It is a diffeomorphism of the circle, with \(y'=\sqrt3/a_K(x)>0\). The inverse Jacobian
\[
w(y)=\frac{dx}{dy}=\frac{a_K(x(y))}{\sqrt3}
\]
is \(2\pi/K\)-periodic and has mean one on the circle.

Consider the three-dimensional complex trial space
\[
\mathcal U_K=\{u(x)=f(y(x)):f\in\operatorname{span}\{1,e^{iy},e^{-iy}\}\}.
\]
For every \(u\) in this space the absolute square of \(f\) has Fourier frequencies only in \(\{-2,-1,0,1,2\}\), all nonzero frequencies of \(w\) are integer multiples of \(K\), and \(K\ge3\). Thus the following mass equality is exact:
\[
\int |u(x)|^2\,dx=\int |f(y)|^2 w(y)\,dy=\int|f(y)|^2\,dy .
\tag{19}
\]
Here either normalized or unnormalized Haar measure can be used consistently. The energy equality, for every differentiable periodic \(f\), is also exact:
\[
\int a_K(x)|u'(x)|^2\,dx
=\int a_K(x)\frac{3}{a_K(x)^2}|f'(y)|^2 \frac{a_K(x)}{\sqrt3}\,dy
=\sqrt3\int|f'(y)|^2\,dy .
\tag{20}
\]
For \(f\) in the selected trial space, \(\int|f'|^2\le\int|f|^2\). The min–max principle now shows that the third eigenvalue of \(H_K\), with the ordering started at the constant zero eigenvalue and including multiplicities, is at most \(\sqrt3\). On the other hand \(H_K\ge-\partial_x^2\) as forms, so its fourth eigenvalue is at least \(4\). In particular its first three eigenvalues lie below the fixed \(c=7/4>\sqrt3\) (the last inequality follows from \(49/16>3\)), and every subsequent eigenvalue lies above \(c\). It follows that
\[
\kappa(A_K)=3,\qquad
\operatorname{dist}(\sigma(A_K),i\mathbb R)\ge
\min\{7/4-\sqrt3,4-7/4\}=7/4-\sqrt3.
\tag{21}
\]
This is a positive uniform **known** lower bound; for example \(7/4-\sqrt3>1/100\) since \((7/4-1/100)^2=(87/50)^2>3\). The same bound \(1/100\) holds for \(A_0\). Thus the entire family (17) obeys a single spectral gap promise, with the same common form bounds, even though the instability indices differ. Equations (19)–(20) realize the harmonic-mean mechanism exactly on a low trial space, and avoid any limiting spectral theorem or homogenization error bound.

Now inspect the Fourier matrix entries. In the complex exponential basis they are
\[
\langle A_K e_j,e_i\rangle=-ij\,\widehat a_K(i-j)+c\,\delta_{ij}.
\]
The sign of the derivative term follows either from the negative form or integration by parts, since \(u'=ij_{\rm freq}e_j\) and the test conjugate derivative has opposite imaginary sign; the product is the real integer product \(i_{\rm freq}j_{\rm freq}\). More unambiguously, for integer indices \(p,q\),
\[
 (A_K)_{pq}=-pq\left(2\delta_{p,q}
+\tfrac12\delta_{p-q,K}+\tfrac12\delta_{p-q,-K}\right)
+c\delta_{p,q}.
\tag{22}
\]
The corresponding entries of \(A_0\) are exactly those without the last two offdiagonal Kronecker terms. Every entry with \(|p-q|<K\) is identical, and all entries are rational. For any chosen cutoff \(N\), take \(K>2N\); then the entire finite Fourier matrix \(A_{K,N}\) equals \(A_{0,N}\), despite the true indices three versus one and the uniform spectral gap.

Even granting adaptive queries of arbitrary matrix entries does not help a generally terminating exact algorithm. Run such an algorithm on the constant-coefficient member \(A_0\). By termination it has queried only finitely many pairs of integer indices; keep the same common constants and gap promise in the input data. Choose \(K\ge3\) strictly larger than the maximum of \(|p-q|\) over all those pairs. The answers returned by \(A_K\) to every queried entry are identical to those from \(A_0\), by (22). By induction on the algorithm's query sequence, it follows exactly the same choices and terminates with the same reported integer. This integer cannot be correct for both (17). Thus no such algorithm exists. The argument also covers algorithms using approximated entries instead of exact ones, since their replies may be supplied identically on all these queries. For a randomized algorithm required to halt and be certainly correct on every random branch, the same contradiction applies after fixing a branch; we make no claim here about weaker distributional correctness models.

The obstruction assumes only the specified entry oracle and common bounds, not the stronger coefficient \(L^2\) names of §4. In particular \(\|a_K\|_{L^2}^2=4+1/2\), whereas \(\|a_0\|_{L^2}^2=4\), so exact effective norm data of the kind described in §4 detect a difference even before resolving the high Fourier frequency. If instead one is given the explicit finite formula (17), the index can of course be determined directly using (21). The data distinction is essential.

Finally each member (17), being hyperbolic, has eventually correct Galerkin indices by §3. Indeed the entire hyperbolic class (1) admits a sequence of finite-section instability indices that is eventually the target integer as a mathematical statement. There is also an effective sequence converging to the integer for computable Fourier entries alone, even if deciding exact neutrality of a particular finite matrix is problematic: compute a rational complex matrix \(\widetilde R_N\) within operator norm \(1/N\) of the shifted inverse (5) on \(V_N\), and extend by zero. The same coercivity bound as in §4 makes this possible from the finite entries alone. Count the eigenvalues of \(\widetilde R_N\) lying strictly inside the image of the fixed rectangle under \(w=(\gamma-\lambda)^{-1}\), counted algebraically. The entries and chosen contour parameters are rational, so the finite count is decidable using ordinary real-algebraic root isolation (the region is described by rational inequalities after substituting \(\lambda=\gamma-1/w\), with \(w=0\) excluded). Norm convergence \(\widetilde R_N\to R\) and hyperbolicity imply the exact count for all sufficiently large \(N\), by the same projection argument as §3. This does not give a computable stopping rule from the entry-only data. In the explicit family (17), even the unmodified finite rational matrices suffice for the sequence. Theorems 1 and 2 establish precisely this separation.

### 6.1. Fixed principal coefficient variant of the entry-only obstruction

The preceding example changes the leading coefficient while keeping its bounds fixed. The following strengthens the statement to a fixed leading coefficient, within the weak divergence-form class (3) in one dimension, where the lower-order **form** coefficients are bounded but their derivatives need not have a common bound. The actual expanded zeroth-order potential is not uniformly bounded, which is essential to the scope.

For \(K\ge3\) integer put \(b_K(x)=\tfrac12\cos Kx\) and define the self-adjoint form on periodic \(H^1\)
\[
 q_K(u,v)=\int\left(u'\overline{v'}+
             b_K(u'\bar v+u\overline{v'})\right)\,dx .
\]
Let \(T_K\) be its form operator, \(A_K=-T_K+(31/32)I\), and take the comparison operator \(A_0=\partial_x^2+(31/32)I\), corresponding to \(b=0\). These forms have the same constant principal coefficient one; the cross coefficients have modulus at most \(1/2\). The associated differential expression is \(T_K=-\partial_x^2-b_K'(x)\), so the derivative-dependent expanded potential is not uniformly bounded. We are not claiming an obstruction for a separately uniformly bounded expanded zeroth-order potential with fixed derivatives absent.

All forms satisfy common (1), for example \(a=1/2,\ b=1+31/32,\ M=3\) for the *negative generator form* \(q_K-(31/32)\langle\cdot,\cdot\rangle\). Indeed Young's inequality gives
\[
q_K(u,u)\ge\tfrac12\|u'\|^2-\tfrac12\|u\|^2
\]
using \(2|b_Ku'u|\le \frac12|u'|^2+2|b_K|^2|u|^2\), and the boundedness constants follow by Cauchy–Schwarz in \(H^1\).

To compute the exact instability count set \(B_K(x)=\sin(Kx)/(2K)\), so \(B_K'=b_K\). Completing the square and writing \(u=e^{-B_K}f\) yields
\[
 \|u\|^2=\int e^{-2B_K}|f|^2,\qquad
 q_K(u,u)=\int e^{-2B_K}(|f'|^2-b_K^2|f|^2).
\]
The weights \(e^{-2B_K}\) and \(b_K^2e^{-2B_K}\) are \(2\pi/K\)-periodic. For \(f\) in the three-dimensional space \(\operatorname{span}\{1,e^{ix},e^{-ix}\}\), both \(|f|^2\) and \(|f'|^2\) have Fourier frequencies at most two, so their weighted integrals equal their ordinary integrals multiplied by the corresponding mean weight. Thus exactly
\[
\frac{q_K(e^{-B_K}f,e^{-B_K}f)}{\|e^{-B_K}f\|^2}
=\frac{\|f'\|^2}{\|f\|^2}-
 \frac{\int b_K^2e^{-2B_K}}{\int e^{-2B_K}}\le1-\frac1{24}=\frac{23}{24}.
\]
Indeed the ratio of the last two integrals is at least
\(\tfrac18 e^{-2/K}\ge\tfrac18(1-2/K)\ge1/24\), since \(\int b_K^2\) has mean \(1/8\) and \(|2B_K|\le1/K\). The third eigenvalue of \(T_K\) is at most \(23/24\). Its fourth eigenvalue is at least \(3/2\) by the form lower bound above and the fourth eigenvalue \(4\) of \(-\partial_x^2\). It follows that \(A_K\) has exactly three positive eigenvalues with multiplicity, and no eigenvalue within distance \(1/96\) of the imaginary axis, since \(31/32-23/24=1/96\). The comparison \(A_0\) has exactly one positive eigenvalue, and spectral distance \(1/32\) from the axis. All are real analytic.

In the complex Fourier basis the matrix is
\[
 (A_K)_{pq}=(31/32-p^2)\delta_{pq}
       +i(p-q)\widehat b_K(p-q),\qquad p,q\in\mathbb Z.
\]
Here \(\widehat b_K(\ell)=\tfrac14(\delta_{\ell,K}+\delta_{\ell,-K})\) and the cross-term sign follows by differentiating each test exponential. Thus all entries with \(|p-q|<K\) are exactly the same as the comparison matrix, with rational real and imaginary parts. The adaptive finite-query argument of §6 applies verbatim, now with the constant principal coefficient fixed for every input and uniform known axis gap \(1/96\). This strengthens, rather than alters, the original data-access distinction. The positive residual theorem still applies when effective lower-order form coefficients are supplied as in §4.

## 7. Scope and antecedents

This paper addresses the specific right-half-plane algebraic count for a compact-resolvent coercive periodic form, including matrix-valued and all even form orders, with a direct residual certificate. It does not claim convergence of Hill's method in general for the first time: [3] explicitly establishes convergence in location and multiplicity for substantial periodic systems. Nor is the use of verified resolvent computations or the need to specify information access new: [4] treats eigenvalue exclosures, [5] studies convergence of nonself-adjoint resolvents and spectra, and [6] develops a much broader systematic computational spectral theory, with exact information-class distinctions and rigorous spectral algorithms. Our finite residual construction for a known coercive shift and the explicit entry-only obstruction (17)–(22) are specific to the instability-index question under the detailed assumptions above. The obstruction is particularly independent of spectral sensitivity: it uses self-adjoint operators and a fixed known positive gap. The second example keeps the principal coefficient fixed while allowing rough lower-order weak-form coefficients; its expanded zeroth-order potential is not uniformly bounded.

We do not claim a complete classification for arbitrary non-elliptic periodic differential expressions, nor any effective bound on the iteration count, nor a result about all Bloch fibres simultaneously. The actual 2015 source gives the broad question rather than a single specified operator family, so the data-sensitive positive and negative statements here supply an explicit rigorous answer for the substantial elliptic-form class stated.

## References

[1] M. Chugunova, *Computations of the instability index for non-self-adjoint operators*, 2015 AIM workshop *Mathematical aspects of the physics with non-self-adjoint operators*, [actual problem sheet](https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-07/2015-07_AIM_Chugunova.pdf).

[2] A. Burchard and M. Chugunova, *On computing the instability index of a non-self-adjoint differential operator associated with coating and rimming flows*, SIAM J. Math. Anal. 43 (2011), [DOI 10.1137/090759495](https://doi.org/10.1137/090759495), [arXiv:0905.1834](https://arxiv.org/abs/0905.1834). Earlier fourth-order Lyapunov-form reduction.

[3] M. A. Johnson and K. Zumbrun, *Convergence of Hill's method for nonselfadjoint operators*, SIAM J. Numer. Anal. 50 (2012), [DOI 10.1137/100809349](https://doi.org/10.1137/100809349), [arXiv:1009.3908](https://arxiv.org/abs/1009.3908). Periodic-coefficient ODE spectral convergence in location and multiplicity.

[4] Y. Watanabe, K. Nagatou, M. Plum and M. T. Nakao, *Verified computations of eigenvalue exclosures for eigenvalue problems in Hilbert spaces*, SIAM J. Numer. Anal. 52 (2014), 975–992, [DOI 10.1137/120894683](https://doi.org/10.1137/120894683). Verified exclusion for self-adjoint and non-self-adjoint problems.

[5] S. Bögli, *Convergence of sequences of linear operators and their spectra*, Integral Equations and Operator Theory 88 (2017), [arXiv:1604.07732](https://arxiv.org/abs/1604.07732). Generalized strong resolvent convergence and spectral exactness.

[6] M. J. Colbrook and A. C. Hansen, *The foundations of spectral computations via the Solvability Complexity Index hierarchy*, J. Eur. Math. Soc. 25 (2023), 4639–4718, [DOI 10.4171/JEMS/1289](https://doi.org/10.4171/JEMS/1289), especially §2 on information models and §3.3, Thm 3.3 on differential operators with quantitative coefficient information, as well as the separate discrete-spectrum results in §3.4. Direct antecedent to the importance of information access and stopping guarantees, not a claim of first general computational spectral classification.

Two independent cold mathematical reviews reconstructed the entire argument and the fixed-principal variant, including the full coercive-resolvent certificate, compact Riesz rank argument, effective residual data, both uniform-gap examples and the finite-query obstruction, without finding a gap. Focused current primary-source searches, the full WRS registry (14,045 records), the live AIRR registry (5,287 records), and the repository screen found no exact matching scoped result. The classical convergence and spectral-computability antecedents are cited above. The accompanying exact arithmetic diagnostic `Chugunova-InstabilityIndex-ExactInvisibleCoefficientDiagnostic-20270101.py` checks the rational gap margins and 21,320 identical finite Fourier entries over both example families and forty cutoffs; it is only a finite consistency diagnostic, not the proof.

