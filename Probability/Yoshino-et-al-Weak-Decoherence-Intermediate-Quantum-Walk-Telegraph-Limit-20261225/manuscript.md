# Weak-decoherence crossover and corrected telegraph limit for the interpolating quantum walk

Working manuscript, 25 December 2026. Candidate mathematical result; independent audit and priority remain outstanding.

## Abstract

For the partially dephased nearest-neighbor quantum walk studied by Yoshino, Shiratori, Yamagami, Horisaki and Segawa (Entropy 27 (2025), 670), we prove a triangular-array limit in the previously open range between fixed positive dephasing and ballistic motion. If the horizon is \(n\), the same channel probability \(p_n\) is used on every step, \(p_n\to0\), and \(np_n\to\infty\), then \(\sqrt{p_n/n}X_n\) converges in distribution and all positive absolute moments to \(\sqrt{2rB}Z\), where \(r=|a|^2/|b|^2\), \(B\) has the arcsine distribution on \([0,1]\), and \(Z\) is an independent standard Gaussian. This includes precisely the intermediate power-law scales \(p_n=n^{-\alpha}\), \(0<\alpha<1\). If instead \(np_n\to\gamma<\infty\), we identify the ballistic limit as an angular mixture of integrated telegraph processes. In particular, the two coefficients of the exponentials in the published Proposition 3 formula are reciprocally interchanged; the corrected expression follows from a two-dimensional spectral compression. The arguments are uniform in Fourier angle, require no diagonalizability of the perturbed operator, and apply to arbitrary initial coin density matrices at the origin.

## 1. Scope and notation

Primary source: S. Yoshino, H. Shiratori, T. Yamagami, R. Horisaki and E. Segawa, "Normal Variance Mixture with Arcsine Law of an Interpolating Walk Between Persistent Random Walk and Quantum Walk", Entropy 27(7), 670 (2025), DOI 10.3390/e27070670, arXiv:2503.03021. Final PDF copy: https://inspirehep.net/files/5b3e949c7258b931841cb5fad3d746b1 . Printed page 16 asks what happens for \(p=s^{-\alpha}\), \(0<\alpha<1\), and seeks a probabilistic interpretation of Proposition 3. Their Eq. (11) defines the dephasing channel, Lemma 1 gives the characteristic function, Lemmas 2–3 analyze fixed \(p\), and Proposition 3, Eq. (25), concerns \(p=r/s\). We retain their channel model, not a model with randomly measured positions. Our \(r=|a|^2/|b|^2\) is a coin parameter, NOT their notation for \(np\), which we call \(\gamma\).

Let \(C=\begin{pmatrix}a&b\\c&d\end{pmatrix}\) be a fixed unitary coin with \(0<|a|<1\); thus \(|a|=|d|\), \(|b|=|c|\) and \(|a|^2+|b|^2=1\). Put \(P=|L\rangle\langle L|C\), \(Q=|R\rangle\langle R|C\). For a given horizon \(n\), let the dephasing parameter \(p=p_n\in[0,1]\) be fixed during that entire run. The position/coin density evolves by
\[
\rho_{j+1}(x,y)=P\rho_j(x+1,y+1)P^*+Q\rho_j(x-1,y-1)Q^*
+(1-p)\{P\rho_j(x+1,y-1)Q^*+Q\rho_j(x-1,y+1)P^*\}.
\]
Initially \(\rho_0(x,y)=1_{\{x=y=0\}}\rho\), with \(\rho\) any positive semidefinite \(2\times2\) matrix of trace one. Let \(\Pr(X_n=x)=\operatorname{tr}\rho_n(x,x)\). In particular \(|X_n|\le n\). The primary source chooses \(\rho=I/2\).

**Theorem 1.** If \(p_n\to0\) and \(np_n\to\infty\), then
\[
\sqrt{p_n/n}\,X_n\Longrightarrow \sqrt{2rB}\,Z,\qquad r=|a|^2/|b|^2,
\]
where \(B\sim{\rm Beta}(1/2,1/2)\) and \(Z\sim N(0,1)\) are independent. The convergence includes every positive absolute real moment and every signed nonnegative integer moment. In particular \(p_n\operatorname{Var}(X_n)/n\to r\). The limiting characteristic function is
\[
\Phi(\xi)=e^{-r\xi^2/2}I_0(r\xi^2/2),
\]
where \(I_0\) is the modified Bessel function specified by \(I_0(z)=(2\pi)^{-1}\int_0^{2\pi} e^{z\cos t}\,dt\).

**Theorem 2.** Suppose \(np_n\to\gamma\in[0,\infty)\). For each uniform angle \(k\in[0,2\pi)\), write \(a=|a|e^{i\sigma}\), \(\det C=e^{i\delta}\), \(\ell=k+\sigma-\delta/2\), and
\[
\cos\theta=|a|\cos\ell,\quad \theta\in(0,\pi),\qquad
\alpha(k)=-|a|\sin\ell/\sin\theta,\qquad \beta(k)=(1-\alpha(k)^2)/2.
\]
Let \(P_\pm(k)\) project onto the eigenvectors of \(e^{-i\delta/2}\operatorname{diag}(e^{ik},e^{-ik})C\) with eigenvalues \(e^{\pm i\theta}\). Conditional on \(k\), start a sign \(S(0)\in\{-1,1\}\) with probabilities \(\Pr(S(0)=\pm1\mid k)=\operatorname{tr}(P_\pm(k)\rho)\); flip the sign at constant rate \(\gamma\beta(k)\). Then
\[
X_n/n\Longrightarrow \int_0^1\alpha(k)S(t)\,dt.
\]
The distribution includes convergence of all moments. For mixed initial coin \(I/2\), conditional characteristic function is
\[
e^{-\gamma\beta(k)}\left\{\cosh d+\gamma\beta(k)\frac{\sinh d}{d}\right\},\qquad d^2=(\gamma\beta(k))^2-\xi^2\alpha(k)^2.
\]
The expression is defined by entire power series in \(d^2\); no square-root branch or degeneracy convention is needed. At \(\gamma=0\) it is \(\cos(\xi\alpha(k))\), the ordinary ballistic mixture. Average over \(k\) to obtain the unconditional law.

## 2. Exact finite matrix and uniform dissipative gap

Equip the complex space \(\mathcal H=M_2(\mathbb C)\) with Hilbert–Schmidt inner product \(\langle X,Y\rangle=\operatorname{tr}(X^*Y)\). Put \(U(k)=\operatorname{diag}(e^{ik},e^{-ik})C\), \(L_k X=U(k)XU(k)^*\), and let \(\Pi\) project orthogonally onto coin off-diagonal entries. Set
\[
e_0=I/\sqrt2,\quad z_0=\operatorname{diag}(-1,1)/\sqrt2,\quad
D X=\operatorname{diag}(-1,1)X,\quad T_p=(I-p\Pi)L_k,\quad H_p(u,k)=e^{iuD}T_p.
\]
Here \(L_k\) is unitary, \(D\) self-adjoint, \(T_p e_0=e_0\), \(T_p^*e_0=e_0\), and \(T_p\) is a contraction. The Fourier representation is
\[
\mathbb E e^{iuX_n}=\int_0^{2\pi}\operatorname{tr}[H_p(u,k)^n\rho]\,\frac{dk}{2\pi}. \tag{1}
\]
Indeed, taking the Fourier transform with \(e^{i(sx+ty)}\), each left shift \(x+1\) contributes \(e^{-is}\), and similarly on the right. Restrict to \((s,t)=(u-k,k)\), giving left factors \(\operatorname{diag}(e^{-iu+ik},e^{iu-ik})\) and right factors \(\operatorname{diag}(e^{-ik},e^{ik})\). The off-diagonal suppression multiplies exactly the \(P(\cdot)Q^*\) and \(Q(\cdot)P^*\) terms by \(1-p\), and commutes with left diagonal multiplication. Integration in \(k\) forces \(x=y\) and leaves \(e^{iux}\). Formula (1) also holds for complex \(u\), because every position density has finite support.

Let \(\mathcal H_0=e_0^\perp\) and \(T=T_p|_{\mathcal H_0}\). There is \(c>0\), depending on the fixed coin but not \(k\), such that for sufficiently small positive \(p\)
\[
\|T^2\|\le1-cp. \tag{2}
\]
To prove this, for \(v\in\mathcal H_0\) use exactly
\[
\|T_p^2v\|^2=\|v\|^2-(2p-p^2)\{\|\Pi L_kv\|^2+\|\Pi L_k T_pv\|^2\}.
\]
At \(p=0\) the expression in braces is strictly positive for any unit \(v\). Otherwise \(L_kv\) would belong to the diagonal traceless line \(\mathbb Cz_0\), and \(L_kz_0\) would also be diagonal. But the off-diagonal entries of \(C\operatorname{diag}(-1,1)C^*\) have modulus \(2|ab|>0\), by row orthogonality, and the diagonal phases in \(U(k)\) do not affect their moduli. Compactness of the unit sphere and angle circle yields a positive uniform lower bound. Uniform continuity extends half that lower bound to sufficiently small \(p>0\), proving (2) after reducing \(c\).

## 3. Uniform isolated eigenvalue and damping

Let \(P_0\) be the orthogonal projection onto \(\mathbb Ce_0\), \(Q_0=I-P_0\). On the circle \(|z-1|=\eta p\), choose \(0<\eta<c/8\). Since \(|z|\ge1-\eta p\), (2) and \(\|T\|\le1\) imply
\[
\|(zI-T)^{-1}\|\le \sum_{j\ge0}|z|^{-j-1}(1-cp)^{\lfloor j/2\rfloor}\le C/p.
\]
The series converges by summing even and odd terms separately, with common ratio \((1-cp)/|z|^2\le1-c'p\). The scalar \(e_0\) block is also bounded by \(1/(\eta p)\). Thus the full unperturbed resolvent is bounded by \(C/p\), uniformly in \(k\). The circle encloses precisely \(1\) for \(T_p\), because (2) bounds every eigenvalue of \(T\) by \(\sqrt{1-cp}\le1-cp/2\).

The perturbation satisfies \(\|H_p(u,k)-T_p\|\le C|u|\) for complex \(|u|\le1\). For \(|u|\le\varepsilon p\) and small fixed \(\varepsilon>0\), resolvent Neumann inversion yields a rank-one Riesz projection \(P(u)\), analytic in \(u\), and simple eigenvalue \(\lambda(u)\) inside the same circle. The rank is one by continuous deformation from \(u=0\). Resolvent identity integrated over the circle gives
\[
\|P(u)-P_0\|\le C|u|/p,\qquad |\lambda(u)-1|\le\eta p. \tag{3}
\]
Reduce \(\varepsilon\) so the first bound is less than \(1/4\). The complementary invariant subspace \(\operatorname{ran}(I-P(u))\) is the graph \(g(v)=v+h(v)e_0\) over \(\mathcal H_0\), with \(\|h\|\le C|u|/p\). In fact, for a vector \(f\) in that complementary subspace, \(P_0f=(P_0-P(u))f\), so the restriction of \(Q_0\) to this subspace is injective, has uniformly bounded inverse, and is onto by equal dimensions.

The induced operator on \(\mathcal H_0\) is \(R(u)=Q_0H_p(u)g\). Since \(Q_0T_pe_0=0\),
\[
\|R(u)-T\|\le C|u|+C|u|^2/p.
\]
Hence \(\|R(u)^2\|\le1-cp/2\) after a further coin-dependent reduction of \(\varepsilon\): expand \(R^2-T^2\) and use \(\|T\|\le1\). The graph isomorphism and its inverse have uniformly bounded norms, so for all integers \(m\ge0\)
\[
H_p(u,k)^m=\lambda(u)^mP(u)+E_m(u),\qquad \|E_m(u)\|\le C e^{-c''mp}. \tag{4}
\]
All these bounds hold also for complex \(u\) in the disk. In particular the argument controls possible collisions or nonnormal behavior among the remaining modes without ever diagonalizing them.

## 4. The second derivative and the weak-noise limit

Normalize a local analytic eigenvector \(v(u)\) by \(\langle e_0,v(u)\rangle=1\), with \(v(0)=e_0\); it can be obtained by normalizing \(P(u)e_0\). Differentiating the eigenvector equation at zero yields \(\lambda'(0)=i\langle e_0,De_0\rangle=0\) and \(v'(0)=i(I-T)^{-1}z_0\). Differentiating twice, taking the \(e_0\)-component and dividing by two gives
\[
\lambda_2(p,k):=\lambda''(0)/2=-\tfrac12-\langle z_0,T(I-T)^{-1}z_0\rangle. \tag{5}
\]
Here \(D^2=I\) and \(\langle e_0,DY\rangle=\langle z_0,Y\rangle\). By the analytic bound (3) and Cauchy's estimates, for \(|u|\le\varepsilon p/2\),
\[
\lambda(u)=1+\lambda_2(p,k)u^2+O(|u|^3/p^2),\qquad
|\lambda(u)-1|\le C |u|^2/p. \tag{6}
\]
For clarity, the \(j\)-th Taylor coefficient of \(\lambda-1\) is bounded by \(\eta p/(\varepsilon p)^j\); summing the geometric tails starting at \(j=3\) and \(j=2\), respectively, gives both bounds.

To compute (5), remove the determinant phase of \(U(k)\). The resulting \(SU(2)\) matrix has eigenvalues \(e^{\pm i\theta}\), \(\cos\theta=|a|\cos\ell\), and \(\sin\theta\ge |b|>0\). Its spectral projections give \(w=(P_+-P_-)/\sqrt2\in\mathcal H_0\), a unit vector. The diagonal of \(w=(e^{-i\delta/2}U-e^{i\delta/2}U^*)/(2i\sqrt2\sin\theta)\) is \((|a|\sin\ell,-|a|\sin\ell)/(\sqrt2\sin\theta)\). Consequently
\[
\langle w,z_0\rangle=\alpha(k),\quad g_0:=\langle w,\Pi w\rangle=1-\alpha(k)^2=
\frac{|b|^2}{\sin^2\theta}\ge |b|^2.
\]
On the orthogonal complement of \(w\) in \(\mathcal H_0\), \(L_k\) is unitary with eigenvalues \(e^{\pm 2i\theta}\); their distance from \(1\) is at least \(2|b|\), whether or not they collide with one another. In the orthogonal splitting \(\mathcal H_0=\mathbb Cw\oplus w^\perp\), the matrix \(I-T\) has upper-left block \(pg_0\), off-diagonal blocks of order \(p\), and lower-right block uniformly invertible with bounded inverse for small \(p\). Schur complementation gives upper scalar \(pg_0+O(p^2)\), whose modulus is bounded below by \(p|b|^2/2\). The block inverse therefore satisfies, uniformly in angle,
\[
p(I-T)^{-1}=\frac{|w\rangle\langle w|}{g_0}+O(p).
\]
Since \(T(I-T)^{-1}=(I-T)^{-1}-I\), equation (5) gives
\[
p\lambda_2(p,k)\longrightarrow-\frac{\alpha(k)^2}{1-\alpha(k)^2}=-r\sin^2\ell. \tag{7}
\]
All uniform constants in the splitting follow from the explicit uniform gap and the bound \(\|\Pi\|\le1\); no global continuous choice of eigenvectors is required, because \(P_\pm\) and \(w\) are uniquely defined.

Set \(u=\xi\sqrt{p_n/n}\) in (3)–(7). Then \(|u|/p_n=|\xi|/\sqrt{np_n}\to0\), and
\[
n(\lambda(u)-1)=-r\xi^2\sin^2\ell+o(1),\quad
n|u|^3/p_n^2=|\xi|^3/\sqrt{np_n}\to0,\quad
n|\lambda(u)-1|^2=O(1/n).
\]
Thus \(\lambda(u)^n\to e^{-r\xi^2\sin^2\ell}\) uniformly, by the local analytic logarithm at \(1\). Also \(P(u)\to P_0\), \(\operatorname{tr}(P_0\rho)=1\), and (4) tends to zero. Integrating (1) proves convergence of characteristic functions. The limiting integrand is the conditional Gaussian characteristic function with variance \(2r\sin^2\ell\). A uniform angle has \(\sin^2\ell\sim{\rm Beta}(1/2,1/2)\), proving the asserted limit, and writing \(\sin^2\ell=(1-\cos2\ell)/2\) gives \(I_0\).

For any fixed real \(\tau>0\), set \(\xi=\pm i\tau\) above. Formula (6) gives \(|\lambda(u)|^n\le\exp(Cn|u|^2/p_n)=\exp(C\tau^2)\); (3)–(4) give bounded projection and remainder. Therefore the expectations of \(\exp(\pm\tau\sqrt{p_n/n}X_n)\) are uniformly bounded (include finitely many early horizons by finite support), hence so are the expectations of \(\exp(\tau|\sqrt{p_n/n}X_n|)\). All positive absolute powers are uniformly integrable, and convergence of every stated moment follows, including the variance.

## 5. Critical ballistic window and telegraph law

Let \(np_n\to\gamma\in[0,\infty)\) and set \(u=\xi/n\) for fixed real \(\xi\). Uniformly in \(k\),
\[
H_{p_n}(\xi/n,k)=L_k+\frac1n(i\xi D-\gamma\Pi)L_k+o(1/n).
\]
The unperturbed \(L_k\) has eigenvalue \(1\) of multiplicity two, on \(E=\operatorname{span}(e_0,w)\), while the other eigenvalues remain separated from \(1\) by at least \(2|b|\). Isolate the entire two-dimensional space by a fixed Riesz circle of radius \(|b|\) about \(1\). The perturbed projection \(P_n\) satisfies \(\|P_n-P_E\|=O(1/n)\), with \(P_E\) the orthogonal projection onto \(E\). The map \(V_n=P_n|_E:E\to\operatorname{ran}P_n\) has uniformly bounded inverse, and \(P_E V_n=I_E+O(1/n)\). Since \(P_E(L_k-I)=0\),
\[
V_n^{-1}H_{p_n}V_n
=I_E+(P_EV_n)^{-1}P_E(H_{p_n}-I)V_n
=I_E+\frac1n P_E(i\xi D-\gamma\Pi)|_E+o(1/n).
\]
Uniform boundedness of the compressed perturbation and the elementary finite-matrix exponential limit imply convergence of its \(n\)-th power to the matrix exponential of \(A=P_E(i\xi D-\gamma\Pi)|_E\). For instance, telescoping comparison with \((I+A/n)^n\) costs at most \(no(1/n)e^{O(1)}=o(1)\), followed by the convergent exponential series. In the ordered orthonormal basis \(e_0,w\), the matrix \(A\) is
\[
\begin{pmatrix}0&i\xi\alpha(k)\\ i\xi\alpha(k)&-\gamma g_0\end{pmatrix}.
\]
Indeed \(\Pi e_0=0\), \(\langle e_0,De_0\rangle=0\), \(\langle e_0,Dw\rangle=\alpha(k)\), and \(\langle w,Dw\rangle=\operatorname{tr}(\operatorname{diag}(-1,1)w^2)=0\) because \(w^2=I/2\). The other invariant subspace makes only \(O(1/n)\) contribution to the trace: \(P_n\) commutes with \(H_{p_n}\), \(e_0^*(I-P_n)=O(1/n)\), and the norm of every power of \(H_{p_n}\) is at most one for real \(u\). Thus (1) converges uniformly to the angular integral of the first component of
\[
e^A\begin{pmatrix}1\\ \operatorname{tr}(P_+\rho)-\operatorname{tr}(P_-\rho)\end{pmatrix}.
\]
The normalization follows from \(\langle e_0,\rho\rangle=1/\sqrt2\), \(\langle w,\rho\rangle=(\operatorname{tr}(P_+\rho)-\operatorname{tr}(P_-\rho))/\sqrt2\), and \(\operatorname{tr}Y=\sqrt2\langle e_0,Y\rangle\).

A two-state sign process with flip rate \(q=\gamma g_0/2\) and speed \(\alpha S\) has forward tilted probability evolution with diagonal entries \(-q\pm i\xi\alpha\) and off-diagonal entries \(q\). In the sum/difference coordinates, that tilted generator is exactly \(A\). The first coordinate is its characteristic function for integrated velocity; this follows either by conditioning on a first jump during an infinitesimal interval or the finite-state Feynman–Kac formula. The initial sum is one and the initial difference is the displayed probability difference. This proves the claimed telegraph interpretation for any coin state. For mixed initial coin, the first component is \((e^A)_{11}\). Write \(A=-qI+M\) with \(M^2=(q^2-\xi^2\alpha^2)I\); its exponential gives precisely the stated formula by separating even and odd powers. At \(q=0\) the sign is fixed and the formula becomes the symmetric ballistic mixture. Since both original and limiting scaled displacements are bounded absolutely by one, distribution convergence gives every positive absolute and signed integer moment.

## 6. Correction to the printed critical characteristic function

In the notation of Proposition 3, with its ballistic scaling \(p=\gamma/n\), the two weights in printed Eq. (25) multiplying \(e^{-q+d}\) and \(e^{-q-d}\) are \((1+d/q)/2\) and \((1-d/q)/2\), respectively. Our result instead gives \((1+q/d)/2\) and \((1-q/d)/2\). The corrected pair follows directly from the preceding exponential and is interpreted at \(d=0\) by the entire formula. A difference of Fourier-phase or speed sign convention cannot account for the discrepancy, since \(d\) depends on squared speed.

For any fixed \(\gamma>0\), choose nonzero real \(\xi\) sufficiently small that \(|\xi\alpha(k)|<q(k)\) for every angle; this is possible since \(q(k)\ge\gamma|b|^2/2>0\). Then \(d(k)>0\) and \(d(k)<q(k)\) whenever \(\alpha(k)\ne0\). The printed integrand minus the corrected integrand is
\[
e^{-q}\left(d/q-q/d\right)\sinh d,
\]
which is strictly negative at all such angles and zero only at zero speed. Since \(|a|>0\) and the zero-speed angles have measure zero, integration yields a strict discrepancy. This proves the printed Eq. (25) does not equal the actual channel limit under its stated conditions. We do not assert an externally accepted erratum.

## 7. Priority and limitations

The fixed-\(p\) diffusive variance mixture in Yoshino et al. is prior, not claimed as new. Brun, Carteret and Ambainis, "Quantum random walks with decoherent coins", Phys. Rev. A 67, 032304 (2003), arXiv:quant-ph/0210180, studies moments and diffusive behavior under fixed decoherence; earlier decoherent walk work likewise motivates the setting. The contribution here is a uniform weak-decoherence triangular-array limit at the precise open horizon-dependent scales, a critical-window stochastic interpretation, and correction of the printed exponential weights. We do not study decoherence probabilities that vary with the step index inside a single run; the source's open problem uses a probability dependent on total horizon. We do not claim physical device validation, hardware performance, or a general result for position measurements or arbitrary higher-dimensional coins.

Priority screen on 25 December 2026: the final primary PDF and exact question were checked directly; indexed searches for title, DOI, weak-decoherence crossover and telegraph limit located the original and background fixed-noise studies, not a matching theorem. A second worker searched the direct World Research State corpus by exact DOI (zero works), title "Normal Variance Mixture with Arcsine Law" (zero), and full text "Yoshino Shiratori Yamagami interpolating walk" (zero pages among 12,635 PDF versions). This is a provisional search, not proof of priority. All source wording and proof scope remain subject to independent review before classification.
