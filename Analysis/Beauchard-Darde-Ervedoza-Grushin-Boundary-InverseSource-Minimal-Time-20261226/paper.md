# Exact minimal time of Grushin boundary inverse-source stability (all source multipliers)

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 81ba005ef9324561c23339d4809ef1e438dd6758f1d31e90888cda0ed5965719. Priority remains provisional; no external peer review or complete Lean formal verification claimed. We answer the explicit question following Beauchard–Dardé–Ervedoza Theorem 1.8 concerning the minimal time of their boundary inverse-source Lipschitz estimate. We prove failure for every strictly shorter duration and for EVERY multiplier in their original assumption (1.29), not merely a scalar-time or constant special case. Their established positive theorem supplies the strict upper-side result. Thus the minimal time as an infimum is exactly \(L_+^2/2\). The estimate at the critical equality itself is not decided here. This is a distinct 2020 source question, not the same as the 2014 interior-observation scalar-time equivalence.

## 1. Exact source and scope

K. Beauchard, J. Dardé, S. Ervedoza, *Minimal time issues for the observability of Grushin-type equations*, Annales de l'Institut Fourier 70 (2020), 247–312, DOI 10.5802/aif.3313, primary PDF https://www.numdam.org/item/10.5802/aif.3313.pdf, actual printed p.261, equations (1.27)–(1.31) and Theorem 1.8. The theorem concerns

\[
\begin{cases}
u_t-\partial_x^2u-x^2\partial_y^2u=R(t,x)k(x,y),\\
u|_{\partial\Omega}=0,\quad u(0)=u_0\in H^1_0(\Omega),
\end{cases}
\qquad
\Omega=(-L_-,L_+)\times(0,\pi),\quad L_\pm>0.
\]

Here \(k\in L^2(\Omega)\) is unknown, and the known multiplier satisfies

\[
R\in H^1((0,T);L^\infty(-L_-,L_+)),\qquad
\operatorname{essinf}_x|R(T_1,x)|>0.
\]

We retain exactly this source generality (no x-differentiability and no sign assumption). Fix \(0<T_0<T_1<T<\infty\). The observed quantity is

\[
\int_{T_0}^{T}\int_0^\pi |\partial_x\partial_tu(t,L_+,y)|^2\,dy\,dt
+\int_\Omega|(\partial_x^2+x^2\partial_y^2)u(T_1,x,y)|^2\,dx\,dy .
\tag{1}
\]

Theorem 1.8 proves that (1) bounds \(\|k\|_{L^2}^2\) up to a uniform constant whenever \(T_1-T_0>T_*:=L_+^2/2\). The sentence immediately following the theorem asks whether \(T_*\) is the minimal time. Notice that the boundary observation extends beyond \(T_1\), to \(T\), so a direct appeal to failure of homogeneous observability on \((T_0,T_1)\) does not prove this assertion. We treat the entire observed interval.

**Theorem.** Given any source-admissible \(R\) as above, if \(T_1-T_0<L_+^2/2\), there is a sequence of admissible pairs \(k_n,u_{0,n}\), with \(\|k_n\|_{L^2}=1\), whose measurement (1) tends to zero and whose terminal datum \((\partial_x^2+x^2\partial_y^2)u_n(T_1)\) is identically zero. Consequently there is no uniform Lipschitz bound at any such shorter duration, for this very \(R\). Together with the source Theorem 1.8, this gives exact minimal time in the source's strict-threshold/infimum sense for every admissible multiplier. No claim is made at \(T_1-T_0=T_*\).

Prior: the same 2020 primary paper Proposition 5.1 records \(\lambda_{n,q}=nq'(0)+O(\sqrt n)\) for ground eigenvalues of the separated oscillator and Proposition 5.2 gives the Agmon bound on boundary derivative, exponent \(\int_0^{L_+}q(s)ds\) for the homogeneous problem. These are credited explicitly; below we include a simple quadratic-potential weighted proof sufficient for our new argument. Its Theorem 1.4 already identifies the exact strict-threshold homogeneous minimum time. The 2014 Beauchard–Cannarsa–Yamamoto work arXiv:1309.0950, actual interior derivative observation with unknown \(L^2\) initial data, is distinct. The related private scalar-time companion proves abstract equivalence for bounded observation operators, but does not handle this unbounded boundary trace or spatial multiplier.

Direct targeted searches for the 2020 exact open question, authors, Eq (1.31), inverse source sharp lower time, and current 2026 preprints found the primary and related homogeneous observability work (e.g. arXiv:2604.01419, multi-dimensional ball geometry, and arXiv:2602.08044, singular Grushin). No exact all-multiplier boundary inverse-source lower threshold found. Current public repo commit search for Grushin returned zero. These checks are provisional and do not establish priority. The distinctive argument is inversion of a spatially noncommuting terminal-response operator in an exponentially weighted norm, followed by cancellation using the actual unknown initial state and a controlled trace on the residual throughout \((T_0,T)\).

## 2. Ground modes and the weighted semigroup

Write \(I=(-L_-,L_+)\) and
\[
A_n=-\frac{d^2}{dx^2}+n^2x^2
\]
with Dirichlet realization on \(L^2(I)\), domain \(H^2(I)\cap H^1_0(I)\). Let \(\phi_n\) be its real, normalized positive first eigenfunction and \(\lambda_n\) the corresponding eigenvalue. The whole-line harmonic oscillator inequality, obtained for compactly supported smooth \(v\) by expanding \(\|v'+nxv\|_2^2\), yields \(A_n\ge n I\) after zero extension. Its upper trial function \(\chi(x)e^{-nx^2/2}\) with \(\chi\) smooth compactly supported in \(I\) and equal to one near zero gives \(\lambda_n=n+o(1)\): the Rayleigh excess is
\[
\frac{\int_I |\chi'|^2e^{-nx^2}\,dx}{\int_I \chi^2 e^{-nx^2}\,dx}
\le C\sqrt n e^{-c n}.
\]
The constants depend only on the fixed interval. The identity follows by integration by parts using the exact full-line ground Gaussian. This is the elementary special case of source Proposition 5.1.

Choose \(\delta\in(0,1)\) so that
\[
2(T_1-T_0)<(1-\delta)L_+^2.
\tag{2}
\]
This is possible by the strictly subcritical assumption. Let
\[
\psi_n(x)=\frac{(1-\delta)n x^2}{2},\qquad
W_n=e^{\psi_n},\qquad \sigma_\delta=\sqrt{1-(1-\delta)^2}>0.
\]
Multiplication \(W_n\) and its inverse are individually bounded operators on \(L^2(I)\) for each fixed \(n\), though their sup norms are not required uniformly bounded. The conjugated operator is
\[
A_{n,\psi}:=W_n A_n W_n^{-1}
=-\partial_x^2+2\psi_n'\partial_x+\psi_n''-(\psi_n')^2+n^2x^2,
\tag{3}
\]
with unchanged Dirichlet domain since the weight is smooth on the bounded interval. For \(z\) in the Dirichlet domain, integration by parts makes the real quadratic form
\[
\Re\langle A_{n,\psi}z,z\rangle
=\|z'\|_2^2+\sigma_\delta^2 n^2\|xz\|_2^2
\ge \sigma_\delta n\|z\|_2^2 .
\tag{4}
\]
In fact \(\Re\int 2\psi_n' z'\bar z=-\int\psi_n''|z|^2\), canceling the displayed \(\psi_n''\) term; the final oscillator inequality follows by expanding \(\|z'+\sigma_\delta n xz\|^2\) with Dirichlet endpoints. Thus the conjugated semigroup \(\widetilde S_n(t):=W_ne^{-tA_n}W_n^{-1}\) satisfies
\[
\|\widetilde S_n(t)\|_{2\to2}\le e^{-\sigma_\delta n t},\qquad t\ge0.
\tag{5}
\]
To justify (5), begin with a domain datum, differentiate the squared norm and use (4) and Gronwall, then extend by dense domain and boundedness of the conjugated semigroup for each fixed \(n\). The uniform estimate follows independently of the norm of either separate multiplier.

We also need uniform weighted localization of the normalized ground function:
\[
\|W_n\phi_n\|_2\le C_\delta .
\tag{6}
\]
Let \(w_n=W_n\phi_n\). Its equation \(A_{n,\psi}w_n=\lambda_n w_n\) and (4) before the last inequality imply
\[
0=\|w_n'\|_2^2+\int_I (\sigma_\delta^2 n^2x^2-\lambda_n)|w_n|^2dx .
\]
For large \(n\), \(\lambda_n\le2n\). Choose a constant \(K\) so that \(\sigma_\delta^2K^2\ge3\). Then the coefficient is at least \(n\) on \(|x|\ge K/\sqrt n\), while its negative part is at most \(2n\) everywhere. On the complementary interval \(W_n(x)\le e^{(1-\delta)K^2/2}\), so the norm of \(w_n\) there is uniformly bounded by normalization of \(\phi_n\). Dropping the nonnegative derivative term yields a uniform bound on the exterior weighted mass by twice the interior weighted mass. This proves (6).

As a direct trace consequence we may also use
\[
|\phi_n'(L_+)|^2\le C_\delta(1+n)^4 e^{-(1-\delta)n L_+^2}.
\tag{7}
\]
Indeed (6) and the real form identity give \(\|w_n'\|_2^2\le \lambda_n\|w_n\|_2^2=O(n)\). Equation (3) for this eigenfunction, with \(\|\psi_n'\|_\infty=O(n)\), \(\|\psi_n''-(\psi_n')^2+n^2x^2\|_\infty=O(n^2)\), gives \(\|w_n''\|_2=O(n^2)\). The elementary endpoint trace for \(w_n'\in H^1(I)\) bounds \(|w_n'(L_+)|^2\le C_I(\|w_n'\|_2^2+\|w_n''\|_2^2)\). Since \(w_n(L_+)=0\), \(\phi_n'(L_+)=e^{-\psi_n(L_+)}w_n'(L_+)\). This proves (7), a polynomial-loss version of source Proposition 5.2, fully sufficient strictly below the threshold.

## 3. Invert terminal forcing response in the weighted norm

All multiplication operators below act in the x variable; denote \(M_s f=R(s,\cdot)f\), and \(M_s'f=\partial_sR(s,\cdot)f\). The \(H^1_t L^\infty_x\) assumption gives a continuous absolutely continuous \(L^\infty(I)\)-valued representative, bounded \(M_s\) on the full compact time interval, and \(\|M_s'\|\in L^2(0,T)\). The source's lower bound makes \(M_{T_1}\) invertible with bounded inverse. No multiplication is differentiated in x.

For a separated source \(f\in L^2(I)\) and initial state \(u_0\), let \(S_n(t)=e^{-tA_n}\). The mild solution at \(T_1\) has
\[
A_n u(T_1)=A_n S_n(T_1)u_0+\mathcal B_n f,
\quad
\mathcal B_n=M_{T_1}-S_n(T_1)M_0-\int_0^{T_1}S_n(T_1-s) M_s'\,ds.
\tag{8}
\]
This formula follows by integration by parts in time on individual spectral components (or via the bounded operators in the right side); it is important that the order of the semigroup and multiplication is preserved. To see domain validity, expand into the eigenbasis of \(A_n\) and integrate the scalar coefficient of the Bochner absolutely continuous map \(M_s f\). The resulting right side is in \(L^2\); hence the Duhamel term is in \(D(A_n)\) and the identity holds. The same argument applies at any positive time.

All multiplication operators commute with \(W_n\). From (5),
\[
\|W_n \mathcal B_n W_n^{-1}-M_{T_1}\|
\le e^{-\sigma_\delta n T_1}\|R(0)\|_\infty
+\left(\int_0^{T_1}e^{-2\sigma_\delta n(T_1-s)}ds\right)^{1/2}
\|\partial_t R\|_{L^2_tL^\infty_x}
=O_\delta(n^{-1/2}).
\tag{9}
\]
As \(n\to\infty\), this tends to zero. The ordinary operator norm also gives the same estimate without weights by \(A_n\ge nI\). Thus for sufficiently large \(n\), \(\mathcal B_n\) is invertible, its inverse is uniformly bounded in ordinary norm and in the weighted norm, by the perturbation Neumann series around the invertible \(M_{T_1}\). The ordinary and weighted inverses are the same after conjugation since \(W_n\) is an invertible bounded similarity for each fixed \(n\).

Define
\[
f_n=\mathcal B_n^{-1}\phi_n .
\tag{10}
\]
Since the multipliers are bounded, \(\sup_n\|\mathcal B_n\|<\infty\), and \(\|\phi_n\|_2=1\), there is a uniform \(c>0\) such that \(\|f_n\|_2\ge c\) for large \(n\). Moreover (6), (9) give \(\|W_nf_n\|_2\le C_\delta\). Thus the true unknown spatial factor, not just the homogeneous testing mode, is exponentially localized in the weighted sense. Equation (10) is the step that handles arbitrary spatial inhomogeneity of the source; for \(R\) depending on x, simply multiplying a homogeneous mode by \(R^{-1}\) would not suffice to cancel the terminal datum exactly.

## 4. Exact terminal cancellation and actual observation

Choose the initial x-mode
\[
v_{0,n}=-\frac{e^{\lambda_n T_1}}{\lambda_n}\phi_n.
\tag{11}
\]
For each \(n\) this is a smooth Dirichlet function, in particular in \(H^1_0(I)\). Its norm is allowed to grow very large across \(n\), because source Theorem 1.8 is uniform in arbitrary unknown \(u_0\). Let \(v_n\) be the true mild solution of \(v_n'+A_nv_n=M_t f_n\) with this initial state. By (8)–(11),
\[
A_n v_n(T_1)=-\phi_n+\phi_n=0.
\tag{12}
\]
Thus \(v_n(T_1)=0\) also, though only its operator value is required.

The actual time derivative for positive time is
\[
\partial_t v_n(t)=e^{\lambda_n(T_1-t)}\phi_n + F_n(t),
\quad
F_n(t)=S_n(t)M_0 f_n+\int_0^t S_n(t-s)M_s'f_n\,ds .
\tag{13}
\]
This follows from the usual Duhamel derivative for absolutely continuous forcing: \(\partial_t S_n(t)v_{0,n}=-A_n S_n(t)v_{0,n}\) gives the first term, while the forcing derivative is obtained by changing integration variable and differentiating the absolutely continuous \(M_s f_n\). It may equally be checked by scalar spectral integration by parts as in (8). The formula holds on the entire \((0,T)\), including after \(T_1\).

The observed boundary derivative of the first term has squared \(L^2(T_0,T)\) norm
\[
|\phi_n'(L_+)|^2\int_{T_0}^T e^{2\lambda_n(T_1-t)}dt
\le \frac{|\phi_n'(L_+)|^2}{2\lambda_n}e^{2\lambda_n(T_1-T_0)}
\longrightarrow0
\tag{14}
\]
by (2), (7), and \(\lambda_n/n\to1\). The bound already integrates the entire observation interval; extending \(T\) after the terminal measurement does not remove this exponential obstruction.

It remains to control the residual without assuming boundary observation bounded in the interior Hilbert space. Put \(z_n(t)=W_n F_n(t)\). It is the mild solution of the conjugated equation
\[
z_n'+A_{n,\psi}z_n=g_n,\quad
z_n(0)=W_n M_0 f_n,\qquad g_n(t)=W_n M_t'f_n.
\]
The weighted bounds above imply
\[
\|z_n(0)\|_2+\|g_n\|_{L^2(0,T;L^2(I))}\le C_\delta .
\tag{15}
\]
Using (5) in its mild formula shows \(\sup_{0\le t\le T}\|z_n(t)\|_2\le C_{\delta,T}\). Also, the form energy inequality (4) gives
\[
\int_0^T \|(z_n)_x(t)\|_2^2dt\le C_{\delta,T}.
\tag{16}
\]
Indeed integrate \(\frac12\frac d{dt}\|z_n\|^2+\|(z_n)_x\|^2+\sigma_\delta^2 n^2\|x z_n\|^2=\Re\langle g_n,z_n\rangle\), bounding the right integral by the product of \(L^1_t\|g_n\|\) and \(\sup_t\|z_n\|\). To justify the energy identity for rough data, first approximate the conjugated initial datum by domain elements and forcing by smooth functions with domain values, use the identity for the resulting classical solution, pass to uniform-in-time \(L^2\) convergence for fixed \(n\) using (5), and use weak lower semicontinuity for the derivative term. Uniform bounds (15)–(16) are preserved.

Let \(\chi(t)\) be a fixed smooth time cutoff, zero near 0 and one on \([T_0,T]\). This is possible since source assumes \(T_0>0\). Set \(Z_n=\chi z_n\). It has zero initial condition and homogeneous Dirichlet boundary values in the weak sense. Rearrange its equation as
\[
\partial_t Z_n-\partial_x^2 Z_n
=-2\psi_n'\partial_xZ_n
-(\psi_n''-(\psi_n')^2+n^2x^2)Z_n+\chi g_n+\chi'z_n=:J_n.
\tag{17}
\]
The coefficients have sup norms of order \(n\) and \(n^2\), respectively. By (15)–(16), \(\|J_n\|_{L^2(0,T;L^2(I))}\le C_{\delta,T,T_0}(1+n)^2\). For the classical Dirichlet heat equation with zero initial condition and \(J_n\in L^2\), the \(L^2\) estimate
\[
\|\partial_x^2 Z_n\|_{L^2(0,T;L^2(I))}\le\|J_n\|_{L^2(0,T;L^2(I))}
\]
follows directly by expanding the Dirichlet Laplacian eigenbasis and applying Young to the one-sided convolution kernel \(\mu_j e^{-\mu_j t}\), of integral at most 1. This also proves validity for the weak solution in (17) by uniqueness of the homogeneous Dirichlet heat equation. Consequently \(Z_n\in L^2(0,T;H^2(I)\cap H_0^1(I))\), and the elementary one-dimensional trace bound on \(\partial_x Z_n\) yields
\[
\int_{T_0}^T |\partial_x Z_n(t,L_+)|^2dt
\le C_I\int_0^T(\|\partial_x Z_n\|_2^2+\|\partial_x^2 Z_n\|_2^2)dt
\le C_{\delta,T,T_0}(1+n)^4.
\]
On the observation interval \(\chi=1\), and the trace \(Z_n(t,L_+)=0\). Therefore the actual unweighted residual satisfies
\[
\int_{T_0}^T |\partial_x F_n(t,L_+)|^2dt
=e^{-2\psi_n(L_+)}\int_{T_0}^T|\partial_x Z_n(t,L_+)|^2dt
\le C_{\delta,T,T_0}(1+n)^4e^{-(1-\delta)nL_+^2}\to0.
\tag{18}
\]
This establishes the trace rigorously even though \(R\) has no spatial regularity and the initial residual in (13) need not satisfy a Dirichlet trace at time zero. All observations are at positive times as in the source. Combining (13), (14), (18) proves decay of the true observed boundary signal.

## 5. Embed in the original rectangle, normalize, and conclude

Let \(Y_n(y)=\sqrt{2/\pi}\sin(ny)\). Set
\[
k_n(x,y)=\frac{f_n(x)Y_n(y)}{\|f_n\|_2},
\qquad
u_{0,n}(x,y)=\frac{v_{0,n}(x)Y_n(y)}{\|f_n\|_2},
\qquad
u_n(t,x,y)=\frac{v_n(t,x)Y_n(y)}{\|f_n\|_2}.
\]
Then \(\|k_n\|_2=1\), \(u_{0,n}\in H^1_0(\Omega)\) for each \(n\), and since \(R\) does not depend on \(y\) the displayed \(u_n\) is exactly the source mild solution of (1.27)–(1.28). Equation (12) gives the terminal observation identically zero. The boundary time derivative in (1) has squared norm \(\|f_n\|_2^{-2}\int_{T_0}^T|\partial_x\partial_t v_n(t,L_+)|^2dt\), because \(Y_n\) has unit norm. This tends to zero by (13)–(18) and the uniform positive lower bound on \(\|f_n\|_2\).

Thus no Lipschitz constant can exist for any fixed source-admissible \(R\) and any strict subcritical \(T_1-T_0\), in the actual original measurement setup including the extra time after \(T_1\). The contradiction uses neither \(R\) varying with \(n\) nor an initial-data class beyond the source. The upper strict duration statement is the established Theorem 1.8. Therefore \(T_*=L_+^2/2\) is exactly the minimal duration as an infimum, in the source's own strict-threshold convention exemplified by its Theorem 1.4. If a fixed overall experiment happens to have \(T_1\le T_*\), then every allowed \(T_0>0\) gives a shorter duration and none is stable; the infimum statement is understood across experiments/durations admitting both sides as usual. At equality (2) is impossible, so this argument gives no assertion there.

The proof is rigorous finite-mode weighted estimates, no unknown regularity of \(R\) in x, no assumption that \(\partial_x\) is a bounded observation, no new homogeneous threshold claim. Potential extension to other source geometries or critical equality is not part of this manuscript. Two independent internal cold audits passed; priority provisional.
