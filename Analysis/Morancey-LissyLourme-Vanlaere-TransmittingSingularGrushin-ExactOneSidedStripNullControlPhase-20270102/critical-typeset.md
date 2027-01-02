# Morancey's transmitting singular Grushin equation: exact critical one-sided-strip null-control time

## Abstract

We study the two-dimensional Grushin heat equation with an interior inverse-square potential and the exact transmitting realization of Morancey (2015), controlling on one vertical strip strictly on one side of the singularity. For the critical degeneracy \(\gamma=1\) and every \(0<\nu<1\), we prove null controllability exactly for
\[
 T>\frac{a^2}{4(1-\nu)},
 \qquad \omega=(a,b)\times(0,1),\quad0<a<b<1.
\]
The endpoint itself fails. The proof combines a global spectral inequality uniform in the transverse frequency, proved by analytic continuation and an explicit inter-Frobenius-series transmutation, with an exact lowest-singular-oscillator expansion and finite low-mode temporal separation. The spectral inequality supplies a coarse cost exponential in the transverse frequency, while the low modes alone determine the sharp threshold. We also prove noncontrollability in every finite time for the same one-sided strips when \(\gamma>1\). The result answers the critical strip problem expressly retained in the 2026 work of Lissy–Lourme; their one-dimensional inverse-square theorem and the separate 2026 boundary-singularity Grushin result of Vanlaere are credited. The companion Part II gives the complete subcritical range by a separate moment argument; arbitrary observation geometry is not claimed.

## 1. Exact operator and statements

Let \(\Omega=(-1,1)\times(0,1)\), \(0<\nu<1\), \(c_\nu=\nu^2-1/4\), and \(\gamma>0\). We use the precise selfadjoint realization specified in Morancey [1, Definition (2.5), Proposition 2.2 and Proposition 2.10], not a decoupled Friedrichs realization or a replacement by the usual nonsingular Grushin domain at \(\nu=1/2\). The \(y\)-Dirichlet sine expansion gives the orthogonal sum of one-dimensional operators
\[
 A_{q,\gamma}=-\frac{d^2}{dx^2}+\frac{c_\nu}{x^2}+q^2|x|^{2\gamma},
 \qquad q=n\pi,\quad n=1,2,\ldots .
 \tag{1}
\]
Their common operator domain has outer Dirichlet data \(u(\pm1)=0\). Writing their exact singular-domain representation as
\[
 u=u_r+c_1^\pm |x|^{\beta_+}
          +c_2^\pm |x|^{\beta_-}\quad(\pm x>0),
 \quad \beta_\pm=\tfrac12\pm\nu,
 \quad u_r\in H^2(-1,1),\quad u_r(0)=u_r'(0)=0 ,
 \tag{2}
\]
the two transmission equations are
\[
 \begin{split}
 c_1^-+c_2^-+c_1^++c_2^+&=0,\\
 \beta_+c_1^-+\beta_-c_2^-&=\beta_+c_1^++\beta_-c_2^+ .
 \end{split}
 \tag{3}
\]
We use [1]'s established selfadjointness and nonnegativity of (1), and its orthogonal-sum semigroup formulation. The underlying \(q=0\) extension with the same domain is also nonnegative, as follows from the nonnegative inverse-square extension in the proof of [1, Proposition 2.2]. Only these established domain and semigroup facts are imported from [1].

The transmission is invariant under \(x\mapsto-x\); hence on the even subspace and odd subspace, restricting to the positive half-line gives at \(x=0\) respectively
\[
 c_1=\kappa_e c_2,\quad \kappa_e=-1;\qquad
 c_1=\kappa_o c_2,\quad
 \kappa_o=\frac{\nu-1/2}{\nu+1/2}.
 \tag{4}
\]
Indeed in the even case \(c_j^-=c_j^+\) in (3), and in the odd case \(c_j^-=-c_j^+\). In particular \(\kappa_e<\kappa_o\) for every \(0<\nu<1\), and both coefficients of the regular Frobenius branch are tied to, rather than substituting for, the singular branch.

For \(0<a<b<1\), let \(\omega=(a,b)\times(0,1)\). The exact null-control problem is equivalent by Hilbert space duality to observability
\[
 \|e^{-TA}u\|_{L^2(\Omega)}^2
 \le C_T\int_0^T\|\mathbf 1_\omega e^{-tA}u\|_{L^2(\Omega)}^2\,dt
 \tag{5}
\]
for all \(u\in L^2(\Omega)\), where \(A=\bigoplus_{n\ge1}A_{n\pi,\gamma}\). In fact the control operator is bounded, the semigroup is selfadjoint and contractive, and the usual range-containment/observability duality (equivalently the standard Hilbert-space null controllability criterion) applies [5]. Since the strip contains the entire \(y\)-interval, Parseval makes (5) equivalent to
\[
 \|e^{-T A_{q,\gamma}}v\|_2^2
 \le C_T\int_0^T\|e^{-t A_{q,\gamma}}v\|_{L^2(a,b)}^2dt
 \quad\text{for all }v\in L^2(-1,1),\ q=n\pi,
 \tag{6}
\]
with one constant independent of \(q\). Necessity follows by taking a single \(y\)-mode and sufficiency by summing nonnegative inequalities. This is the exact all-mode, no external observation/communication problem.

**Theorem 1.** For \(\gamma=1\), (5) and therefore exact null controllability hold if and only if
\[
 T>T_c:=\frac{a^2}{4(1-\nu)} .
 \tag{7}
\]
In particular the critical endpoint \(T=T_c\) is not a null-control time. The result holds for every \(0<\nu<1\), including with the exact domain (3) when \(\nu=\tfrac12\).

**Theorem 2.** For \(\gamma>1\) and the same domain/transmission and one-sided strip, null controllability fails for every finite \(T>0\).

The source [1], actual 2015 publication, conclusion p.1555 asks the null-control question for this precise two-dimensional singular transmitting model after establishing approximate controllability for every nonempty open observation region. Lissy–Lourme [2], arXiv:2505.07302v2 (December 2025), published 2026, solve the one-dimensional singular heat problem. Their §5, printed preprint pp.40–41 under “Grushin equation with a singularity”, explicitly identifies the two-dimensional \(\gamma=1\), one-sided-vertical-strip problem as a remaining difficult question. Vanlaere [3], arXiv:2602.08044v2 (September 2026), Theorem 1.3 and introduction, obtains sharp times for a different domain when the singularity is at the boundary of the two-dimensional domain (or at a higher-dimensional interior singularity), using a different, Friedrichs form setting. We neither use this as a theorem about Morancey's transmitting model nor claim the first sharp Grushin time in any geometry. The classical no-potential theory [4] likewise concerns its own domains; (3) need not be that realization even at \(\nu=1/2\).

Below §§2–6 prove Theorem 1; §7 treats Theorem 2.

## 2. Positive-side analytic series and mode count

Throughout §§2–6 put \(A_q=A_{q,1}\). All constants in this block can depend on \(\nu,a,b\), but not \(q=n\pi\) or the spectral cutoff \(\Lambda\).

The half-line restrictions in (4) are ordinary limit-circle singular Sturm–Liouville operators with one condition at zero and Dirichlet at one. They have compact resolvent. One way to see this and bound their eigenvalue count is to compare each with the Friedrichs restriction (coefficient \(c_2=0\)). Friedrichs has form domain \(H^1_0(0,1)\) with its Hardy-controlled inverse-square potential, and
\[
 \int_0^1(|v'|^2+c_\nu x^{-2}|v|^2)\,dx
 \ge \min(1,4\nu^2)\int_0^1 |v'|^2\,dx
\]
by the classical one-dimensional Hardy inequality; with \(q^2x^2\ge0\) the same bound holds uniformly. Its eigenvalue count at \(\Lambda\) is at most \(C(1+\sqrt\Lambda)\) by comparison with the Dirichlet interval Laplacian. The resolvent difference between the fixed half-line realization (4) and the Friedrichs one has rank at most one, at any common real point below both spectra: the difference solves the homogeneous differential equation with the common outer Dirichlet value and thus belongs to a one-dimensional space. At such a point their compact selfadjoint resolvents therefore differ by at most rank one. Eigenvalue-count interlacing under a rank-one selfadjoint perturbation implies the two counts below \(\Lambda\) differ by at most one (or use a slightly larger threshold to include endpoint equality). This follows directly by intersecting a spectral subspace with the kernel of the perturbation and applying the min–max principle. In particular the parity resolvents are compact and the total number of eigenvalues, counted with multiplicity, satisfies
\[
 \dim \mathbf1_{[0,\Lambda]}(A_q)L^2(-1,1)
 \le C(1+\sqrt\Lambda).
 \tag{8}
\]
Here the two half-line realizations are nonnegative by restriction of [1]'s operator. No uniform eigenvalue gap is assumed in this coarse bound.

For \(\sigma\in\{-,+\}\), put \(\eta_\sigma=\sigma\nu\) (i.e. \(\eta_-=-\nu,\eta_+=\nu\)). The regular normalized entire-in-\(x^2\) Frobenius function \(F_\sigma(t;\lambda,q)\), \(t=x^2\), is defined by
\[
 x^{\beta_\sigma}F_\sigma(x^2;\lambda,q),\qquad
 F_\sigma(t;\lambda,q)=\sum_{k=0}^\infty a_{\sigma,k}(\lambda,q)t^k,\quad a_{\sigma,0}=1 .
\]
It solves \((-d_x^2+c_\nu/x^2+q^2x^2)u=\lambda u\) for \(x>0\). Substitution gives, with \(a_{\sigma,-1}=0\),
\[
 4(k+1)(k+1+\eta_\sigma)a_{\sigma,k+1}
 =-\lambda a_{\sigma,k}+q^2 a_{\sigma,k-1}.
 \tag{9}
\]
All denominators are positive and nonzero since \(0<\nu<1\). In particular these are two linearly independent solutions, with distinct leading exponents and Wronskian \(2\nu\) in a suitable sign order. They represent the coefficients (2) exactly: the omitted higher series terms of \(x^{\beta_-}\) start at \(x^{\beta_-+2}\), whose second derivative is square-integrable at zero since \(\beta_->-1/2\), and have zero value and first derivative there; the same holds for the plus branch. Thus the regular remainder is of the required \(H^2\) type. Every eigenfunction has such a Frobenius expansion on each half-line by uniqueness of the two-dimensional ODE solution space away from zero.

We record explicit analytic estimates for (9). For any fixed \(R_0>0\), real \(0\le\lambda\le\Lambda\),
\[
 \sup_{|t|\le R_0}|F_\sigma(t;\lambda,q)|
 \le C_{R_0}\exp(C_{R_0}(1+q+\sqrt\Lambda)).
 \tag{10}
\]
For example let \(G(x)=F_\sigma(x^2)\), which solves
\(G''+2\beta_\sigma x^{-1}G'=(q^2 x^2-\lambda)G\), \(G(0)=1\). Along each radial segment in the complex \(x\)-plane parametrized by a positive radius, its integral equation starts at 1 and has the double Volterra integral with weights \(r^{-2\beta_\sigma}s^{2\beta_\sigma}\). These are integrable at zero since \(2\beta_\sigma>-1\). Taking absolute values on \(|x|\le\sqrt{R_0}\), the forcing multiplier is at most \(q^2R_0+\Lambda\). Successive double integrals of 1 have coefficients bounded by \((C(q^2R_0+\Lambda)|x|^2)^k/(k!)^2\) using the same denominators as in (9) with only constant forcing. This series is bounded by an exponential in \((q+\sqrt\Lambda)|x|\), since \(\sum y^{2k}/(k!)^2\le e^{2y}\). The integral construction also shows analyticity of the series and its convergence on every fixed disc, which proves entire dependence in \(t\). This gives (10).

A useful bound on the Frobenius coefficients of any \(L^2\)-normalized eigenfunction is polynomial in \(1+q+\sqrt\Lambda\). To see it choose \(r=c(1+q+\sqrt\Lambda)^{-1}\) with a fixed sufficiently small \(c>0\). The Volterra bound gives \(F_\sigma(r^2s^2)=1+O(c^2)\), uniformly for \(1/2\le s\le1\). The functions \(s^{\beta_-}\) and \(s^{\beta_+}\) are linearly independent in \(L^2(1/2,1)\); hence the Gram matrix of these two perturbed functions has its smallest eigenvalue bounded below by a positive constant for small \(c\). Since the squared norm of the eigenfunction on \(r/2<x<r\) is at most one, after the change \(x=rs\) this shows
\[
 |c_j^+|\le C (1+q+\sqrt\Lambda)^{C_\nu},
 \qquad j=1,2.
 \tag{11}
\]
More explicitly the powers can be chosen \(\beta_\pm+1/2>0\) for their respective coefficients. The coefficient bounds on the other side follow from the fixed linear transmission maps (3), which are invertible since \(\beta_+-\beta_-=2\nu>0\).

For any finite spectral sum
\(v=\sum_{\lambda_j\le\Lambda} b_j \phi_j\) in an orthonormal eigenbasis of \(A_q\), define entire functions
\[
 \begin{split}
 A(t)&=\sum_j b_j c_{2,j}^+ F_-(t;\lambda_j,q),\\
 B(t)&=\sum_j b_j c_{1,j}^+ F_+(t;\lambda_j,q).
 \end{split}
 \tag{12}
\]
Then on \(x>0\)
\[
 v(x)=x^{\beta_-}\bigl(A(x^2)+(x^2)^\nu B(x^2)\bigr).
 \tag{13}
\]
By (8), (10)–(11) and Cauchy–Schwarz, on any fixed disc
\[
 \sup_{|t|\le R_0}(|A(t)|+|B(t)|)
 \le \exp(C_{R_0}(1+q+\sqrt\Lambda))\,\|v\|_{L^2(-1,1)}.
 \tag{14}
\]
This is an upper bound for the two analytic functions, not yet a lower observation estimate. A subtlety of transmission is that on the other side the \(c_1^+\) and \(c_2^+\) are mixed, so simply recovering \(A,B\) does not by itself recover the negative-side function. The next lemma handles this exactly.

## 3. Inter-Frobenius transmutation and the global spectral inequality

### 3.1 Exact series connection

For a sign \(\sigma\), put
\[
 D_{\sigma,k}=4^k k!(1+\eta_\sigma)_k,\qquad
 p_{\sigma,k}=D_{\sigma,k}a_{\sigma,k},
\]
where \((c)_k=c(c+1)\cdots(c+k-1)\), \((c)_0=1\). The recurrence (9) reads
\[
 p_{\sigma,k+1}=-\lambda p_{\sigma,k}+q^2 A_{\sigma,k}p_{\sigma,k-1},
 \qquad A_{\sigma,k}=4k(k+\eta_\sigma),
 \quad p_{\sigma,0}=1,\quad p_{\sigma,-1}=0.
 \tag{15}
\]
For either ordered pair of signs \(\sigma,\tau\) there are constants \(d_{k,l}\) depending only on the two signs and \(\nu\) such that
\[
 p_{\sigma,k}=\sum_{l=0}^{\lfloor k/2\rfloor}
                  d_{k,l}q^{2l}p_{\tau,k-2l}.
 \tag{16}
\]
Indeed \(d_{0,0}=1\), and substituting the two recurrences yields the exact recursion (out-of-range terms are zero)
\[
 d_{k+1,l}=d_{k,l}
           -A_{\tau,k-2l+2}d_{k,l-1}
           +A_{\sigma,k}d_{k-1,l-1}.
 \tag{17}
\]
This follows by replacing \(-\lambda p_{\tau,j}\) with
\(p_{\tau,j+1}-q^2 A_{\tau,j}p_{\tau,j-1}\). In zero or negative index terms the convention \(p_{\tau,-1}=0\) is consistent.

A simple path bound suffices for the norm of this connection. At most three recursive choices occur at each step of (17), each decreases the first index by at least one, and precisely \(l\) of the nonzero factors along a contributing path lower the second index until it reaches zero. Every such factor has absolute value at most \(C(k+1)^2\), with \(d_{j,0}=1\). Thus
\[
 |d_{k,l}|\le 3^k(Ck^2)^l\quad(k\ge1).
\]
The same bound follows by direct induction with enlarged \(C\), but the path count also makes clear that no factor depending on \(q\) or \(\lambda\) enters these coefficients. Dividing (16) by \(D_{\sigma,k}\) gives
\[
 a_{\sigma,k}=\sum_{l=0}^{\lfloor k/2\rfloor}
      e_{k,l}q^{2l}a_{\tau,k-2l},
 \qquad |e_{k,l}|\le \frac{C^{k+1}}{(l!)^2}.
 \tag{18}
\]
For the last inequality, the Gamma ratio estimate for fixed \(\eta_\sigma\in(-1,1)\) gives
\(D_{\sigma,k}\) comparable to \(4^k(k!)^2(k+1)^{\eta_\sigma}\). The polynomial factors in the ratio of \(D_{\tau,k-2l}\) to \(D_{\sigma,k}\) are absorbed into \(C^{k+1}\). Also
\[
 \frac{(k-2l)!}{k!}\le (e/k)^{2l}\quad(k\ge1,\ 0\le2l\le k).
\]
Indeed the last \(2l\) factors in \(k!\) have geometric mean at least that of all its factors, which is at least \(k/e\) by the integral lower bound for \(\log(k!)\). Combining this ratio squared with the path bound gives an extra factor \((C/k^2)^l\le C^l/(l!)^2\). This proves (18), including \(k=0\) separately.

Consequently, if
\[
 f_\tau(t)=\sum_j h_j F_\tau(t;\lambda_j,q)
\]
is any finite linear combination with any coefficients \(h_j\), the corresponding \(f_\sigma(t)=\sum h_jF_\sigma(t;\lambda_j,q)\) is recovered from the Taylor coefficients \(f_{\tau,j}\) by the exact connection (18). By Cauchy's estimate on a fixed sufficiently large disc \(|t|\le R_*\), for \(|t|\le1\) we have
\[
 \begin{split}
 |f_\sigma(t)|
 &\le \|f_\tau\|_{\infty,R_*}
       \sum_{j,l\ge0}\frac{C^{j+2l+1}q^{2l}}{(l!)^2}R_*^{-j}\\
 &\le C'e^{C'q}\,\|f_\tau\|_{\infty,R_*},
 \qquad R_*>2C .
 \end{split}
 \tag{19}
\]
Here \(j=k-2l\). The two sums converge by the choice of fixed \(R_*\) and \(\sum x^{2l}/(l!)^2\le e^{2x}\). We may choose one \(R_*\) and constants for both sign orders. This is an explicit analytic-series transmutation independent of the positions, spacings, and number of spectral parameters. It is the ingredient needed when the transmission mixes the two branches.

### 3.2 Quantitative recovery of the two entire functions

We prove for every \(v\) in the spectral subspace \([0,\Lambda]\)
\[
 \boxed{\quad
 \|v\|_{L^2(-1,1)}
 \le C e^{C(1+q+\sqrt\Lambda)}\|v\|_{L^2(a,b)} .
 \quad}
 \tag{20}
\]
Take \(A,B\) as in (12) and define the lifted holomorphic function
\[
 g(t)=A(t)+t^\nu B(t)
\]
on the logarithmic covering of \(t\ne0\), with the initial branch real on the positive axis. On \(t\in(a^2,b^2)\), (13) gives its \(L^2\) norm comparable to the observed norm \(E:=\|v\|_{L^2(a,b)}\), since both the Jacobian and the prefactor there are bounded above and away from zero. Pick a compact lifted annulus of radii \(0<r_0<a^2/2\) and \(R_1>2R_*\) large enough to contain the initial interval and two windings of the circle \(|t|=R_*\), together with fixed neighborhoods of the paths connecting them. On a slightly larger such lifted open set, (14) gives
\[
 |g(t)|\le M:=e^{C(1+q+\sqrt\Lambda)}\|v\|_2 .
 \tag{21}
\]
The factor \(t^\nu\) is uniformly bounded on the selected compact lifts. The two windings are deliberately kept on the cover, not identified as a single-valued function.

We spell out the propagation of smallness used here. For a holomorphic function bounded by \(M\) on a fixed neighborhood of a real interval, Cauchy's derivative bound implies that on a smaller closed interval its supremum is at most \(C M^{1/3}E^{2/3}\), where \(E\) is the original interval's \(L^2\) bound (after a harmless fixed enlargement of constants). Indeed at an interior point of magnitude \(r\), the Lipschitz bound \(CM\) makes the magnitude at least \(r/2\) on an interval of length at least \(c r/M\) within the original interval, as \(r\le M\). Integrating its square gives \(E^2\ge c r^3/M\). Next take a fixed upper half-disc with diameter in the smaller interval. The two-constants theorem for the subharmonic function \(\log|g|\), applied to the base diameter and the circular arc, gives on a fixed interior smaller disc
\[
 \sup |g|\le C M^{1-\theta_0}E^{\theta_0}
\]
for some \(\theta_0>0\); the harmonic measure of the diameter is bounded below on that disc. Zeros cause no problem, using the subharmonic maximum principle or a positive regularization. If \(E=0\) the identity theorem gives the same conclusion with zero.

Now connect the latter disc to the two lifted circles by fixed finite chains of overlapping discs entirely within the lifted analytic neighborhood of (21). At each overlap use the usual three-circle inequality between a disc where a smallness bound is known and a fixed larger disc where (21) holds. For example, when radii \(r,2r,4r\) lie in the neighborhood, the intermediate bound is the geometric mean of the inner and outer bounds to a fixed positive power. Centers can move by at most \(r\) on each step. A fixed compact path and fixed compact circle admit finitely many such uniformly interior discs; finitely many endpoints cover the circles. Thus iteration gives on both lifted circles a uniform bound \(C M^{1-\theta}E^\theta\) for a fixed \(\theta>0\) independent of \(q,\Lambda,v\). The constants depend only on the chosen compact geometry, hence ultimately on \(a,b,\nu\).

On the first lift of the circle and its lift after one winding, respectively,
\(g_0=A+t^\nu B,\ g_1=A+e^{2\pi i\nu}t^\nu B\). Since \(0<\nu<1\), \(e^{2\pi i\nu}\ne1\). Subtracting the two values on each point of the circle recovers \(B\), then \(A\). Their entire extensions and the maximum modulus principle give
\[
 \sup_{|t|\le R_*}(|A(t)|+|B(t)|)
       \le C M^{1-\theta}E^\theta .
 \tag{22}
\]

### 3.3 Transfer to the other half and closure of the estimate

The equations (3) give a fixed real matrix \(C\) satisfying
\[
 (c_1^-,c_2^-)^{\mathsf T}=C(c_1^+,c_2^+)^{\mathsf T}.
 \tag{23}
\]
Its existence and invertibility follow from \(2\nu\ne0\) in the two coefficient rows, exactly as in [1, equation (2.7)]. Thus the negative-side Frobenius series are fixed linear combinations of \(A,B\) and the sums \(\sum b_j c_{1,j}^+F_-(t;\lambda_j,q)\) and \(\sum b_j c_{2,j}^+F_+(t;\lambda_j,q)\). These latter sums are exactly the transmutations of \(B\) and \(A\) in (19), respectively. Hence by (19),(22), both Frobenius series on both sides have on \(|t|\le1\) the bound \(C e^{Cq} M^{1-\theta}E^\theta\). Since \(x^{\beta_\pm}\in L^2(0,1)\), (13) and its negative analogue imply
\[
 \|v\|_2\le C e^{Cq} M^{1-\theta} E^\theta .
\]
Substitute (21); if \(v\ne0\), divide by \(\|v\|_2^{1-\theta}\) and take the \(1/\theta\) power. This gives (20), and if \(E=0\) the preceding bound already gives \(v=0\). Thus (20) is a genuine global spectral inequality in this transmitting realization, including possible near-degenerate parity eigenvalues. No eigenvalue spacing estimate was used in obtaining it.

## 4. Coarse uniform heat observability cost

The spectral inequality (20) supplies a coarse cost that is exponential, not superexponential, in \(q\). For each fixed \(S>0\),
\[
 \|e^{-S A_q}v\|_2^2
 \le \exp(C(1+q+S^{-1}))
       \int_0^S\|e^{-t A_q}v\|_{L^2(a,b)}^2\,dt
 \tag{24}
\]
for \(0<S\le1\), with constants independent of \(q\). For larger fixed \(S\), one may use (24) at a shorter time and contract. We give a short telescoping proof to control the parameter dependence.

Write \(u(t)=e^{-tA_q}v\), \(F(t)=\|u(t)\|_2^2\), and let \(P_\Lambda\) be the nonnegative spectral projection up to \(\Lambda\). With \(\delta=t_1-t_0\in(0,1]\), for every \(t\in[t_0+\delta/2,t_1]\), contractivity and (20) give
\[
 \|P_\Lambda u(t_1)\|\le \|P_\Lambda u(t)\|
 \le K_\Lambda\bigl(\|u(t)\|_{L^2(a,b)}
                     +e^{-\Lambda\delta/2}\|u(t_0)\|\bigr),\qquad
 K_\Lambda=C e^{C(1+q+\sqrt\Lambda)} .
\]
The last term uses the high spectral portion at \(t\); the high part at \(t_1\) has squared norm at most \(e^{-2\Lambda\delta}F(t_0)\). Squaring the preceding estimate, adding the high part and averaging over the last half of the interval yields
\[
 F(t_1)\le
 \frac{4K_\Lambda^2}{\delta}
          \int_{t_0}^{t_1}\|u(t)\|_{L^2(a,b)}^2dt
 + (2K_\Lambda^2+1)e^{-\Lambda\delta}F(t_0).
 \tag{25}
\]
Take \(\Lambda=L(q/\delta+\delta^{-2})\), with fixed \(L\) large. Since
\(\sqrt{q/\delta}\le(q+\delta^{-1})/2\), the first coefficient in (25) is at most \(\exp(K(q+\delta^{-1}))\) with \(K=O(1+\sqrt L)\) (using \(q\ge\pi,\delta\le1\) to absorb constants and the factor \(1/\delta\)). The second is at most \(\exp(-B(q+\delta^{-1}))\), where \(B=L-O(1+\sqrt L)\). Choose \(L\) large enough that \(B\ge K\). Put \(t_j=S\,2^{-j}\), \(\delta_j=t_j-t_{j+1}=S\,2^{-j-1}\), and multiply (25) on \([t_{j+1},t_j]\) by \(w_j=\exp(-K(q+\delta_j^{-1}))\). Then \(w_j\) times its observation coefficient is at most one, and \(w_j\) times its error coefficient is at most \(w_{j+1}\), since \(\delta_{j+1}^{-1}=2\delta_j^{-1}\). Summing telescopes; \(w_jF(t_j)\to0\) by boundedness of \(F\) near zero. We obtain \(w_0 F(S)\le\int_0^S\|u(t)\|_{\omega_x}^2 dt\), which is (24) after adjusting constants. This argument is valid for all \(v\), by the spectral calculus and density. It is the ordinary Lebeau–Robbiano step, with the \(q\)-dependence checked explicitly.

The coarse estimate alone would yield a large but not sharp critical time after Fourier summation. For the sharp coefficient we use the exact low-energy asymptotics of the oscillator.

## 5. Low-energy oscillator: exact spectral and tunnelling estimates

Set \(r=\sqrt q\,x\) on the positive half-interval \(0<x<1\), so \(L_q=\sqrt q\) is its outer endpoint and the operator divided by \(q\) is
\[
 B=-\frac{d^2}{dr^2}+\frac{c_\nu}{r^2}+r^2,\qquad 0<r<L_q .
 \tag{26}
\]
The unitary factor on the half-line is \(u(x)=q^{1/4}w(\sqrt q x)\). Thus the boundary condition (4) at zero changes exactly to
\[
 C_1=\kappa_e q^{-\nu} C_2
 \quad\hbox{or}\quad C_1=\kappa_o q^{-\nu} C_2,
 \tag{27}
\]
because \(\beta_+-\beta_-=2\nu\). The difference between the two parities tends polynomially, not exponentially, to zero. The boundary at \(r=L_q\) remains Dirichlet.

We establish precise estimates for any fixed finite band of scaled eigenvalues \(\mu=\lambda/q\). The standard confluent hypergeometric solution decaying at infinity of (26) at energy \(\mu\) is
\[
 f_\mu(r)=r^{\beta_-}e^{-r^2/2}
          U\!\left(\alpha_\mu,\,1-\nu,\,r^2\right),\qquad
 \alpha_\mu=\frac{2-2\nu-\mu}{4}.
 \tag{28}
\]
This is verified directly by substitution into Kummer's equation; here \(U\) is the classical Tricomi confluent hypergeometric function. We use the standard connection and asymptotic formulas [6, DLMF §§13.2 and 13.7]:
\[
 \begin{split}
 U(\alpha,1-\nu,t)
  &=\frac{\Gamma(\nu)}{\Gamma(\alpha+\nu)}
          {}_1F_1(\alpha;1-\nu;t)
    +\frac{\Gamma(-\nu)}{\Gamma(\alpha)}t^\nu
          {}_1F_1(\alpha+\nu;1+\nu;t),\\
 U(\alpha,b,t)&=t^{-\alpha}\bigl(1+O(t^{-1})\bigr)
       \qquad (t\to+\infty).
 \end{split}
 \tag{29}
\]
These formulas are valid since \(0<\nu<1\), and the asymptotic is uniform for \(\alpha\) in a fixed compact complex parameter set. Analytic dependence in \(\alpha\), the connection coefficients, and their derivatives on compact parameter neighborhoods follow from these same standard formulas.

For a real fixed band \(\mu\in[0,M]\), extend it to a fixed compact complex neighborhood. At large \(r\) we have
\[
 f_\mu(r)=r^{(\mu-1)/2}e^{-r^2/2}(1+O(r^{-2}))
 \tag{30}
\]
uniformly on that neighborhood. In particular choose \(r_0\) so large that \(f_\mu(r)\ne0\) for all \(r\ge r_0\) there. A second solution on this ray is given by reduction of order
\[
 g_\mu(r)=f_\mu(r)\int_{r_0}^r f_\mu(s)^{-2}\,ds ,
 \tag{31}
\]
with Wronskian one. Its initial values at \(r_0\) are analytic in \(\mu\), so it extends analytically in the parameter to positive \(r\) by the initial value ODE. The two Frobenius coefficients of \(g_\mu\) at zero are analytic and bounded on the compact neighborhood since the two local normalized Frobenius solutions from (9) (now oscillator frequency one) are analytic in \(\mu\) with nonzero Wronskian. Uniformly at large \(r\),
\[
 g_\mu(r)=\tfrac12 r^{-(\mu+1)/2}e^{r^2/2}(1+O(r^{-2})).
 \tag{32}
\]
This follows from (30)–(31): the integral of \(e^{s^2}s^{1-\mu}(1+O(s^{-2}))\) is \(\tfrac12 e^{r^2} r^{-\mu}(1+O(r^{-2}))\) by elementary integration by parts, uniformly for the compact complex values of \(\mu\). The lower-limit contribution is exponentially smaller. In particular (32) is nonzero at \(L_q\) for large \(q\).

The exact solution vanishing at the outer endpoint \(r=L_q\) is a nonzero multiple of
\[
 W_{\mu,q}(r)= f_\mu(r)-\frac{f_\mu(L_q)}{g_\mu(L_q)}\,g_\mu(r).
 \tag{33}
\]
It is nonzero by the Wronskian and the uniqueness of an ODE solution with a prescribed endpoint value and derivative. By (30),(32),
\[
 \left|\frac{f_\mu(L_q)}{g_\mu(L_q)}\right|
 \le C e^{-q} q^C ,
 \tag{34}
\]
uniformly on the compact complex band, as also for its derivatives on smaller parameter neighborhoods by Cauchy's estimate.

Let \(C_1(\mu,q),C_2(\mu,q)\) denote the plus and minus Frobenius coefficients of \(W_{\mu,q}\) at zero. Equations (29),(33)–(34) imply
\[
 C_1(\mu,q)=\frac{\Gamma(-\nu)}{\Gamma(\alpha_\mu)}
                  +O(e^{-q}q^C),\qquad
 C_2(\mu,q)=\frac{\Gamma(\nu)}{\Gamma(\alpha_\mu+\nu)}
                  +O(e^{-q}q^C),
 \tag{35}
\]
uniformly analytically on smaller compact neighborhoods. These are precisely the coefficients of the powers \(r^{\beta_+}\), \(r^{\beta_-}\) by the connection formula (29).

### 5.1 Exact eigenvalue expansions and finite-band separation

For each parity the characteristic equation of the finite interval is exactly \(C_1(\mu,q)-\kappa q^{-\nu}C_2(\mu,q)=0\), by (27),(33). Its uniform limit on bounded \(\mu\) sets is
\[
 C_1^0(\mu)=\Gamma(-\nu)/\Gamma(\alpha_\mu).
\]
This entire function has the simple zeros
\[
 E_k=4k+2-2\nu,\qquad k=0,1,\ldots,
 \tag{36}
\]
since \(1/\Gamma\) has simple zeros at the nonpositive integers. At these zeros
\(C_2^0(E_k)=\Gamma(\nu)/\Gamma(\nu-k)\ne0\) since \(0<\nu<1\). Thus for each fixed finite band one can choose disjoint small complex circles around its contained \(E_k\); Rouché gives exactly one zero per parity inside each circle for all sufficiently large \(q\). Away from these circles in the bounded band, the uniform limit is bounded away from zero. By nonnegativity of \(A_q\) there are no negative scaled eigenvalues. Thus for \(M>0\) not equal to any \(E_k\), for large \(q\) this exhausts the eigenvalues with \(\mu\le M\). They are real, alternatively by the selfadjoint domain or the reality and uniqueness within each circle.

The ratio of the limiting coefficients is
\[
 R(\mu)=\frac{\Gamma(-\nu)\Gamma(\alpha_\mu+\nu)}
                   {\Gamma(\nu)\Gamma(\alpha_\mu)} .
\]
Its derivative at \(E_k\) is
\[
 R'(E_k)
 =-\frac14\frac{\Gamma(-\nu)\Gamma(\nu-k)}{\Gamma(\nu)}
             (-1)^k k!>0.
 \tag{37}
\]
Indeed \(\Gamma(-\nu)<0\), \(\Gamma(\nu)>0\), and
\(\operatorname{sgn}\Gamma(\nu-k)=(-1)^k\). Near these simple zeros (35) is uniform analytically and the denominator \(C_2(\mu,q)\) stays bounded away from zero. Hence the two eigenvalues for the \(k\)-th pair obey
\[
 \begin{split}
 \mu_{k,\kappa}(q)
 &=E_k+\frac{\kappa}{R'(E_k)}q^{-\nu}
       +O(q^{-2\nu})+O(e^{-q}q^C),\\
 \lambda_{k,\kappa}(q)&=q\mu_{k,\kappa}(q),\qquad
 \kappa\in\{\kappa_e,\kappa_o\}.
 \end{split}
 \tag{38}
\]
This follows by Taylor expansion of the ratio and analytic local inversion, using first \(|\mu-E_k|=O(q^{-\nu}+e^{-q}q^C)\) from the simple derivative. The error constants may depend on the fixed band, sufficient here. For fixed \(k\) the two parities differ in scaled energy by
\[
 \mu_{k,\kappa_o}-\mu_{k,\kappa_e}
   =\frac{\kappa_o-\kappa_e}{R'(E_k)}q^{-\nu}+o(q^{-\nu}),
 \tag{39}
\]
whose leading constant is strictly positive. Distinct \(k\)'s stay uniformly separated. In particular in any fixed band the scaled eigenvalues have a uniform lower separation \(c_M q^{-\nu}\) for large \(q\), and a uniformly bounded number of modes. The lowest even eigenvalue is
\[
 \lambda_{0,e}(q)=q(2-2\nu)-c_\nu' q^{1-\nu}
                     +o(q^{1-\nu}),\qquad c_\nu'=[R'(E_0)]^{-1}>0 .
 \tag{40}
\]
Notice that the negative correction is specific to the exact boundary coefficient \(\kappa_e=-1\) of (3), and will exclude the threshold endpoint.

### 5.2 Sharp observed size of the low modes

For fixed \(M\) as above, representatives of all low eigenfunctions on the positive side are \(q^{1/4}W_{\mu,q}(\sqrt q\,x)\), normalized by the half-line \(L^2(0,L_q)\) norm of \(W_{\mu,q}\) and the factor \(1/\sqrt2\) for a full-interval even or odd normalized eigenfunction. The half-line norm converges to the finite strictly positive norm of \(f_{E_k}\) along each fixed branch in (38). To verify this, on bounded positive intervals \(W_{\mu,q}\to f_{E_k}\) by (34) and continuous ODE coefficients, with an integrable uniform squared majorant near zero from the Frobenius coefficients and \(\beta_->-1/2\). On \(r\ge r_0\), the \(f_\mu\)'s are uniformly polynomial-times-Gaussian by (30); the correction term has squared integral at most a polynomial in \(L_q\) times \(e^{-L_q^2}\) by (32),(34). This proves norm convergence by dominated convergence and the growing term estimate. In particular all relevant normalizing constants are bounded above and below away from zero.

For any fixed interval \(0<a_0<b_0<1\), uniformly on it the growing-solution correction relative to \(f_\mu(\sqrt q\,x)\) is bounded by \(C q^C e^{-q(1-b_0^2)}\) by (30),(32),(34). The first term has nonzero leading factor and its magnitude is comparable to \(r^{(\mu-1)/2}e^{-r^2/2}\) for real bounded \(\mu\). Using the preceding normalization, there are constants \(C,c,K>0\) such that every full normalized eigenfunction \(\phi_j\) with \(\lambda_j\le Mq\) satisfies
\[
 c q^{-K}e^{-q x^2/2}
     \le|\phi_j(x)|\le Cq^K e^{-q x^2/2}
       \qquad (a_0\le x\le b_0,\ q\ \hbox{large}).
 \tag{41}
\]
No nodal cancellation can spoil this fixed-forbidden-region bound because the coefficient of the decaying branch tends to a nonzero normalized value and the relative wall correction is exponentially small. For every fixed \(a<a'<b\), choosing the interval \([a,a']\subset(0,1)\), (41) yields
\[
 \|\phi_j\|_{L^2(a,b)}^2\ge c q^{-K'} e^{-q(a')^2}
      \quad(\lambda_j\le Mq),
 \tag{42}
\]
by integrating over \((a,a')\). Conversely for the ground even eigenfunction we may use the upper bound on \([a,b]\), giving
\[
 \|\phi_{0,e}\|_{L^2(a,b)}^2\le C q^{K'} e^{-qa^2}.
 \tag{43}
\]
Here and below polynomial powers may be enlarged; only the exponential coefficient and the strict sign in (40) matter.

## 6. The exact critical time: necessity, endpoint and sufficiency

### 6.1 Failure at and below the threshold

Test (6) on the normalized even ground mode in (40)–(43). The left side equals \(e^{-2T\lambda_{0,e}(q)}\). The right side without its putative common constant is at most
\(T C q^{K'}e^{-qa^2}\), since the eigenvalue is nonnegative and the observation of the mode has the size (43). For \(T<T_c\), the ratio tends to infinity because \(2T(2-2\nu)<a^2\). At \(T=T_c>0\) the leading linear \(q\) exponents exactly cancel; by (40) the ratio is bounded below up to a positive polynomial inverse by
\(\exp(2T_c c_\nu' q^{1-\nu}+o(q^{1-\nu}))\), which tends to infinity faster than any polynomial since \(0<\nu<1\). Thus a uniform constant in (6) is impossible also at equality. This proves the necessary part of Theorem 1 and the endpoint assertion.

### 6.2 Finite-band temporal separation

We next prove the matching sufficient threshold. Fix \(T>T_c\), and choose \(a<a'<b\) and \(t_0>0\), with \(t_0<T\) and \((t_0/2)\le1\), sufficiently close to \(a\) and zero respectively that
\[
 2(2-2\nu)(T-t_0)>(a')^2 .
 \tag{44}
\]
For a given \(q\) set \(u(t)=e^{-tA_q}v\) and denote its total observation integral by
\(I_q=\int_0^T\|u(t)\|_{L^2(a,b)}^2dt\). Apply (24) at time \(t_0/2\):
\[
 \|u(t_0/2)\|_2^2\le e^{C_0q} I_q ,
 \tag{45}
\]
where \(C_0\) is a fixed constant absorbing the fixed time factors and \(q\ge\pi\). Choose once and for all \(M>0\) not equal to any \(E_k\), large enough that \(M t_0>C_0+1\). Let \(P\) denote the spectral projection to \(\lambda\le Mq\) and \(u_H=(1-P)u\). Heat damping from \(t_0/2\) to \(t_0\) gives
\[
 \|u_H(t)\|_2^2\le e^{-(M t_0-C_0)q} I_q
 \le e^{-q}I_q\qquad(t\ge t_0).
 \tag{46}
\]
This controls the high spectral portion by the actual observed solution, not by unobserved initial data.

For large \(q\), \(t_0+1/q<T\), and the low-band list \(\lambda_j=q\mu_j,\ 1\le j\le K\) is finite of fixed cardinality and scaled separation at least \(c q^{-\nu}\) by §5.1. Denote by \(\phi_j\) its orthonormal normalized eigenfunctions and by \(b_j\) its coefficients at \(t_0\). For \(0<\tau<1\) we have
\[
 Pu(t_0+\tau/q,x)=\sum_{j=1}^K
                      b_j e^{-\mu_j\tau}\phi_j(x).
 \tag{47}
\]
We need only a polynomial estimate for separating these fixed many time exponentials. Choose a fixed nonnegative smooth \(\chi\) compactly supported in \((0,1)\), of positive integral, and set
\[
 \theta_j(\tau)=
 \frac{\prod_{i\ne j}(\partial_\tau-\mu_i)\chi(\tau)}
 {\left[\prod_{i\ne j}(\mu_j-\mu_i)\right]
      \int_0^1\chi(\tau)e^{-\mu_j\tau}\,d\tau}.
 \tag{48}
\]
Integration by parts without boundary terms gives
\(\int_0^1 \theta_j(\tau)e^{-\mu_k\tau}d\tau=\delta_{jk}\).
The denominator is at worst a fixed polynomial inverse in \(q\), by the lower separation \(\mu_j-\mu_i\) in (39), and the last integral is uniformly positive since \(0\le\mu_j\le M\). All derivatives of \(\chi\) and the \(\mu_i\) factors in the numerator are uniformly bounded, so
\[
 \|\theta_j\|_{L^2(0,1)}\le C_M q^{C_M}.
 \tag{49}
\]
This explicit dual family handles even and odd modes in one-sided observation without assuming their spatial traces are independent or their scaled energies stay uniformly separated.

Applying (48) to (47) in the observed space \(L^2(a,b)\) and using Cauchy–Schwarz gives
\[
 \begin{split}
 |b_j|^2\|\phi_j\|_{L^2(a,b)}^2
 &\le C q^C \int_0^1\|Pu(t_0+\tau/q)\|_{L^2(a,b)}^2\,d\tau\\
 &\le C q^C\left(q I_q+
          \sup_{t\ge t_0}\|u_H(t)\|_2^2\right)
 \le C' q^{C'} I_q .
 \end{split}
 \tag{50}
\]
The second inequality writes \(Pu=u-u_H\), uses the time scaling \(d\tau=q\,dt\), and (46). Combining (42),(50),
\[
 |b_j|^2\le C q^C e^{q(a')^2} I_q .
 \tag{51}
\]

At time \(T\), by orthogonality and \(\min_{\mu_j}\mu_j=2-2\nu+o(1)\) from (38)–(40),
\[
 \begin{split}
 \|Pu(T)\|_2^2&=\sum_j e^{-2\lambda_j(T-t_0)}|b_j|^2\\
 &\le C q^C
 \exp\bigl(q[(a')^2-2(2-2\nu+o(1))(T-t_0)]\bigr) I_q
 \le C' I_q .
 \end{split}
 \tag{52}
\]
The last bound is uniform in large \(q\), since (44) makes the exponent strictly negative and beats every polynomial. The high portion is bounded by (46) at time \(T\). This proves (6) for all sufficiently large \(q\), with one constant. For the finitely many transverse modes below that threshold, (24) at a positive time not greater than \(T\) and contractivity give a constant for each mode, so taking a finite maximum completes the uniform estimate. Fourier summation gives (5) and Hilbert-space duality gives null control. Theorem 1 is proved.

The mechanism of (45)–(52) is important: the coarse global spectral inequality and early observation pay for all high modes at an arbitrarily small initial time; then only a fixed finite number of low oscillator modes determine the sharp exponential coefficient. A coarse full-spectrum cost is not falsely identified with the sharp threshold.

## 7. Every finite time fails when \(\gamma>1\)

Here \(A_{q,\gamma}\) uses exactly the same domain (2)–(3). It has compact resolvent for each \(q\), as in §2 by bounded potential perturbation of the singular interval realization. Choose a nonzero normalized smooth test function supported in a fixed positive subinterval of \((0,\infty)\) away from zero, dilate it to length scale
\(q^{-1/(1+\gamma)}\) inside \((0,1)\), and extend by zero to \((-1,1)\). This test is in the exact operator domain because it vanishes near zero and at both outer endpoints. Its quadratic energy is bounded by \(C q^{2/(1+\gamma)}\), by direct scaling of all three terms \(|u'|^2,\ c_\nu x^{-2}|u|^2,\ q^2x^{2\gamma}|u|^2\); the fixed rescaled test has finite integrals and the sign of \(c_\nu\) does not affect an upper bound. By the min–max principle the lowest eigenvalue \(\lambda_q\) of \(A_{q,\gamma}\) satisfies
\[
 0\le \lambda_q\le Cq^{2/(1+\gamma)}=o(q)
 \qquad(\gamma>1).
 \tag{53}
\]
Let \(u_q\) be a normalized real eigenfunction.

For completeness we give the direct observation-tail bound with no assertion about the behavior at the singular point. On \(x\ge a/4\), for large \(q\),
\[
 q^2 x^{2\gamma}+c_\nu x^{-2}-\lambda_q\ge c_a q^2>0
 \tag{54}
\]
by (53) and fixed \(a>0\). Choose smooth cutoff \(\chi\) equal to zero for \(x\le a/4\) and one for \(x\ge a/2\), and choose Lipschitz weight \(\Phi(x)=\kappa q(x-a/2)_+\) with \(\kappa>0\) so small that \(\kappa^2<c_a/2\). Thus \(\Phi=0\) on the support of \(\chi'\) and \(\Phi'\chi'=0\) almost everywhere. Multiplying the eigenvalue equation by \((\chi e^\Phi)^2\overline{u_q}\) is legitimate on the positive side away from zero and uses Dirichlet data at one. The real weighted identity gives
\[
 \int_0^1 |(\chi e^\Phi u_q)'|^2
 +\int_0^1(q^2x^{2\gamma}+c_\nu x^{-2}-\lambda_q-|\Phi'|^2)
                \chi^2e^{2\Phi}|u_q|^2
 =\int_0^1|\chi'|^2 |u_q|^2\le C.
\]
The cross term in the derivative of \(\chi e^\Phi\) is zero by their disjoint derivative supports. On \(x\ge a\), \(\Phi\ge \kappa q a/2\), so (54) implies
\[
 \|u_q\|_{L^2(a,b)}^2\le C q^{-2}e^{-\kappa q a}.
 \tag{55}
\]
This proof does not need any uniform domain estimate near the interior singularity and applies to every normalized eigenfunction with such a low eigenvalue. Testing (6) on \(u_q\) then gives left side \(e^{-2T\lambda_q}=e^{-o(q)}\) for every fixed finite \(T>0\), whereas the observation integral is at most \(C T q^{-2}e^{-\kappa q a}\). Their ratio tends to infinity. Thus uniform observability and null control are impossible in any finite time. This proves Theorem 2.

## 8. References, scope and proof status

[1] M. Morancey, *Approximate controllability for a 2D Grushin equation with potential having an internal singularity*, Ann. Inst. Fourier 65 (2015), 1525–1556, DOI 10.5802/aif.2966. Direct full source https://www.numdam.org/item/10.5802/aif.2966.pdf ; exact transmission domain (2.5) printed p.1533, Proposition 2.2, Proposition 2.10 and concluding null-control open question. We import the selfadjoint nonnegative realization and its orthogonal decomposition, not its approximate-control arguments as exact null control.

[2] P. Lissy and T. Lourme, *Null controllability of the 1D heat equation with interior inverse square potential*, arXiv:2505.07302v2 (17 December 2025), J. Differential Equations 463 (2026), 114221, DOI 10.1016/j.jde.2026.114221. Actual full https://arxiv.org/pdf/2505.07302v2 , §5 preprint pp.40–41, explicitly retains the one-sided-strip \(\gamma=1\) two-dimensional singular Grushin question. Their one-dimensional spectral and moment theorem is a credited antecedent, not replaced here.

[3] R. Vanlaere, *Observability properties of the singular Grushin equation*, arXiv:2602.08044v2 (22 September 2026). Actual https://arxiv.org/pdf/2602.08044v2 , introduction and Theorem 1.3; boundary-singularity and higher-dimensional interior Friedrichs models, distinct from (3).

[4] K. Beauchard, P. Cannarsa and R. Guglielmi, *Null controllability of Grushin-type operators in dimension two*, J. Eur. Math. Soc. 16 (2014), 67–101; K. Beauchard, L. Miller and M. Morancey, *2D Grushin-type equations: Minimal time and null controllable data*, J. Differential Equations 259 (2015), 5813–5845. Ordinary Grushin observability, including known time thresholds in their specified observation geometries; our proof does not silently identify its domain with (3).

[5] Standard Hilbert-space heat null-controllability/observability duality, e.g. M. Tucsnak and G. Weiss, *Observation and Control for Operator Semigroups*, Birkhäuser, 2009. The particular uniform-mode equivalence is proved above via Parseval.

[6] NIST Digital Library of Mathematical Functions, Chapter 13, particularly §§13.2 and 13.7 (Tricomi and Kummer functions, connection formula and asymptotics). https://dlmf.nist.gov/13 . The finite-wall and characteristic corrections used here are derived in §5.

This manuscript proves the exact strip classification for \(\gamma=1\) and \(\gamma>1\) only. The \(\gamma=1\) proof uses the \(x^2\) analytic oscillator and the two exact Frobenius branches. See Part II (`subcritical-proof.md`) for the separate proof for arbitrary real subcritical powers. Arbitrary observation geometry and quantitative optimal control-cost dependence on \(T-T_c\) are likewise outside scope. The prior/current searches found the actual primary 2015, 2026 one-dimensional and 2026 boundary-singularity papers and the distinct ordinary Grushin results, but no matching exact critical transmitting strip theorem. Cached all-record WRS/AIRR scans of broad Morancey/singular Grushin transmitting aliases found no match; the raw WRS near item P004445 concerns a different radial cusp model. Three cold adversarial mathematical reviews reconstructed the complete proof, including the transmutation, endpoint expansion, sharp temporal separation, and supercritical Agmon estimate. A fourth director check reconstructed the same and directly inspected the exact published domain (2.5), Proposition 2.2, and the current open-question source, with the full 2026 boundary-singular result distinguished.
