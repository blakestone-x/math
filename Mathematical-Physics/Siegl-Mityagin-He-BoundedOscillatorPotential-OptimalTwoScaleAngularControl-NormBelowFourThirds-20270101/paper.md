# Optimized two-scale phase control for bounded PT-symmetric oscillator counterexamples below norm \(4/3\)

## Abstract

The earlier sparse-annulus counterexample of He shows that a bounded multiplication perturbation of the harmonic oscillator need not admit a Riesz eigensystem, at norm at most four. Our adjacent-reflection companion lowers the norm to $\pi/2$ and forces real algebraically simple eigenvalues with divergent individual spectral projections in a purely imaginary odd potential. We now introduce a genuinely different two-scale profile in the same annular framework: the fast oscillation is modulated by a slowly changing angular threshold. Its local Hermite window converges to a first-order reflection differential operator on an antiperiodic circle. At a critical strength
$$
M_*=\frac{2}{\pi}\int_0^{\pi/2}
\frac{d\chi}{\frac{1}{2\pi}\int_0^{2\pi}|\cos\phi+\cos 2\chi|\,d\phi}
=\int_0^{\pi/2}\frac{du}{\sin u+(\pi/2-u)\cos u},
\qquad 1<M_*<4/3,
$$
its nonlinear angular transfer reaches an exact defective central eigenvalue. We establish its two real simple eigenbranches approaching the collision by a complex shooting angle expansion with a sign-definite quadratic term. The finite-window construction then gives a single odd imaginary bounded multiplication potential of norm at most $M_*$ (approximately $1.26496$) with infinitely many real algebraically simple eigenvalues whose individual spectral projections diverge. Smooth examples exist within every strictly larger norm bound. The constant is the exact minimum strength for reaching the centered eigenvalue by the real even-fast-profile angular control class introduced here; this is not a claim of sharpness among all bounded multiplication potentials. The proof credits the common annulus and resolvent machinery of He, and the existing sufficient small norm bound strictly below one.

## 1. The target and the strengthened result

Let $H_0=-d^2/dx^2+x^2$ on its usual domain in $L^2(\mathbb R)$. Problem 15.1 of the 2015 AIM workshop [1] asks whether every bounded complex multiplication perturbation admits a Riesz eigensystem. The current Mityagin–Siegl paper [2, p. 3] recalls the known norm bound strictly below one and discusses the still open higher norm range. He [3, Theorem 1] already gives a norm-four counterexample using fast Hermite-phase multiplication on sparse annuli and a reflection on shifted Hermite indices. Our companion [4] replaces its integer-centered reflection by an adjacent one and the fast cosine by its sign to obtain the norm $\pi/2$, odd imaginary PT symmetry and a real simple obstructing sequence. The present paper further changes the local high-energy model by allowing a slow angular dependence of the fast profile, so that both its mean and first cosine harmonic act on the shifted Hermite window.

For real $\chi$, define
$$
G(\chi)=\frac1{2\pi}\int_0^{2\pi}|\cos\phi+\cos 2\chi|\,d\phi .
\tag{1}
$$
It is positive, symmetric under $\chi\mapsto-\chi$ and $\chi\mapsto\pi/2-\chi$, and periodic with period $\pi/2$. For $0\le\chi\le\pi/2$ its exact formula is
$$
G(\chi)=\frac2\pi\left[\sin 2\chi+(\pi/2-2\chi)\cos2\chi\right].
\tag{2}
$$
The formula follows by integrating the absolute value on the positive and negative parts of $\cos\phi+\cos 2\chi$, with transition angles $\phi=\pi-2\chi, \pi+2\chi$. Define
$$
M_*=\frac2\pi\int_0^{\pi/2}\frac{d\chi}{G(\chi)}.
\tag{3}
$$

**Theorem 1.** For any prescribed sequence $L_j\to\infty$ there is one real odd measurable $W$ with $\|W\|_\infty\le M_*$ such that $H_0+iW$ has infinitely many pairwise distinct pairs of real algebraically simple eigenvalues tending to $+\infty$ with pair separations tending to zero, and both respective individual Riesz projection norms exceeding $L_j$ at stage $j$. No system of individual root vectors forms a Schauder basis in any ordering or normalization. For every $M>M_*$ the same holds for an odd $C^\infty$ function $W$ with $\|W\|_\infty<M$. The construction is PT symmetric, and no assertion is made that the entire spectrum is real. Tensor extension to every oscillator dimension gives unbounded individual spectral-space projections and no Riesz basis of individual root vectors there, with the same norm bounds; the higher-dimensional eigenvalues need not be simple and no conditional Schauder-basis exclusion is asserted there.

**Theorem 2 (exact angular control threshold).** Consider real even-fast-profile functions $F(\theta,\phi)$ on $0\le\theta\le\pi$, periodic and even in $\phi$, with $|F|\le1$. Let
$$
a_0(\theta)=\frac1{2\pi}\int F(\theta,\phi)\,d\phi,\quad
a_1(\theta)=\frac1{2\pi}\int F(\theta,\phi)\cos\phi\,d\phi.
$$
For the high-energy model $D+iM[\widehat a_0(k-l)+\widehat a_1(k+l-1)]$ defined precisely below, the minimum $M\ge0$ for which its center $1$ can be an eigenvalue is exactly $M_*$. This allows all measurable real even-fast profiles in the class, even without the parity condition in the proof of Theorem 1. The optimal profile we construct is odd under the physical PT involution. This is a claim about the stated limiting angular control class and the center eigenvalue only; it is **not** a universal lower bound for all possible multipliers or all possible spectral-instability mechanisms.

We have the rigorous analytic bounds $1<M_*<4/3$. The approximate decimal above is only for orientation; the exact constant is (3). In particular the construction disproves unrestricted basis behavior at all prescribed upper norm bounds strictly greater than $M_*$, including bounds below $4/3$, using real simple eigenpairs.

## 2. A modulated Hermite-window limit

Use $E_N=2N+1$, the momentum $p_N(x)=\sqrt{E_N-x^2}$, the phase $\Phi_N(x)=\int_0^x p_N(u)\,du-N\pi/2$, and angular coordinate $\theta=\arccos(x/\sqrt{E_N})$. By the normalized bulk computation in [4, §§4–5] (also the unshifted analogue in [3, Appendix A]), uniformly on fixed compact allowed subintervals in scaled coordinate $t=x/\sqrt{E_N}$ and for fixed offsets $k,l$,
$$
\sqrt{E_N}h_{N+k}(\sqrt{E_N}t)h_{N+l}(\sqrt{E_N}t)
=
\frac{\cos((k-l)\theta)+\cos(2\Phi_N(\sqrt{E_N}t)-(k+l)\theta)}
{\pi\sqrt{1-t^2}}+o(1).
\tag{4}
$$
The same companion proves that the mass of each fixed offset outside
$\{\delta<|t|<1-\delta\}$ is arbitrarily small as $\delta\downarrow0$ followed by $N\to\infty$, using exact normalization and bulk integration. This provides a uniform bound on every contribution by any bounded potential outside the annulus, not just a chosen truncated potential.

Put $\Psi_N(t)=2\Phi_N(\sqrt{E_N}t)-\theta$. On the annulus prescribe the imaginary potential
$$
V_N(x)=iM F(\theta,\Psi_N(t)),
\tag{5}
$$
where $F$ has the first two coefficients above and its sine first harmonic vanishes by evenness. In all our constructions $F$ will be either continuous or a sign of $\cos\phi+u(\theta)$ with continuous $u\in[-1,1]$. The oscillatory averaging in [4, §5] extends to these profiles as follows. On each fixed scaled bulk interval, the derivative of $\Psi_N$ has magnitude comparable to $E_N$ and its second derivative is $O(E_N)$. Thus every nonzero fixed fast Fourier mode has weighted integral tending to zero by integration by parts. This extends to continuous functions of $\theta$ and the periodic fast variable jointly, by uniform approximation by finite sums of products of continuous slow factors and trigonometric polynomials in the fast variable. Continuous slow factors in turn are uniformly approximable on the compact interval by smooth factors. The convergence limit is the slow integral of the fast mean.

For $F(\theta,\phi)=\operatorname{sgn}(\cos\phi+u(\theta))$ the extension is justified without any uniform separation from sign jumps. Approximate the sign outside the band $|\cos\phi+u(\theta)|\le\eta$ by continuous bounded functions and bound the error by a continuous envelope supported in a slightly wider band. The angular measure of such a band is $O(\sqrt\eta)$ uniformly over $u\in[-1,1]$, by the arcsine distribution of $\cos\phi$: the maximum mass of any interval of length $O(\eta)$ in that density is $O(\sqrt\eta)$, obtained by comparison near the endpoints. The envelope average therefore tends to zero uniformly in the slow parameter as $\eta\downarrow0$. Applying continuous averaging to the envelope proves the same mean limit for the sign profile and its products with $\cos\phi,\sin\phi$. This is valid also near values of $u$ equal to $\pm1$.

Multiplying (4) by (5) gives the local Hermite matrix limit, first as $N\to\infty$ at fixed annulus, and then extending the annular angular integral to $[0,\pi]$:
$$
iM\left[
\frac1\pi\int_0^\pi a_0(\theta)\cos((k-l)\theta)\,d\theta+
\frac1\pi\int_0^\pi a_1(\theta)\cos((k+l-1)\theta)\,d\theta
\right].
\tag{6}
$$
Here the first product term averages to $a_0$, and the second to $a_1\cos((1-k-l)\theta)$, because the phase inside it is $\Psi_N+(1-k-l)\theta$. A smooth even spatial cutoff equal to one on a slightly smaller bulk annulus and zero outside the designated annulus makes the same limit, since the difference has vanishing arcsine mass as $\delta\downarrow0$. For a fixed finite Hermite index window and target entry tolerance, the choices of small $\delta$ and then large $N$ make (6) hold to that tolerance, uniformly over all further bounded potential values off the chosen annulus, exactly as in [4, §5]. This is the full finite-window approximation, not an assertion only about a two-by-two compression.

Extend $a_0,a_1$ evenly to the circle $-\pi\le\theta\le\pi$. In the Fourier identification $e_k\leftrightarrow e^{ik\theta}$ on $L^2$ with normalized circle measure,
$$
D=-2i\partial_\theta,\quad
B_M=iM(a_0+e^{i\theta}a_1\mathcal R),\qquad (\mathcal Rg)(\theta)=g(-\theta).
\tag{7}
$$
Indeed the Fourier entry of multiplication by the even function $a_0$ is its cosine coefficient of difference $k-l$, and that of $e^{i\theta}a_1\mathcal R$ is its cosine coefficient $k+l-1$. Both match (6). For any real profile bounded by one,
$$
|a_0|+|a_1|=\max_{\epsilon,\epsilon'\in\{\pm1\}}
\frac1{2\pi}\int F(\epsilon+\epsilon'\cos\phi)\,d\phi\le1,
\tag{8}
$$
since $\epsilon+\epsilon'\cos\phi$ has constant sign and absolute mean one. Thus $\|B_M\|\le M$. The model $D+B_M$ is closed on periodic $H^1$ with compact resolvent by bounded perturbation of the diagonal.

Gauge transform a periodic function as $f(\theta)=e^{i\theta/2}g(\theta)$. Then $g(\pi)=-g(-\pi)$, and the shifted operator $D+B_M-1$ becomes
$$
\mathcal L_M=-2i\partial_\theta+iM(a_0+a_1\mathcal R)
\tag{9}
$$
on antiperiodic $H^1$ functions. The reflection transforms as claimed because $e^{i\theta}a_1 f(-\theta)=e^{i\theta/2}a_1 g(-\theta)$.

## 3. Two-dimensional shooting and the exact control threshold

For an eigenvalue $z$ of (9) write $u(\theta)=g(\theta)$, $v(\theta)=g(-\theta)$ for $0\le\theta\le\pi$, and put $X=u+v,\ Y=u-v$. The eigenvalue equation yields
$$
\begin{pmatrix}X\\Y\end{pmatrix}'=
\frac12\begin{pmatrix}
0 & iz+M(a_0-a_1)\\
iz+M(a_0+a_1)&0
\end{pmatrix}
\begin{pmatrix}X\\Y\end{pmatrix}.
\tag{10}
$$
The matching at zero is $Y(0)=0$ and antiperiodicity is $X(\pi)=0$. Every nonzero eigenfunction has $X(0)\ne0$ by uniqueness of the linear ODE, so we normalize $X(0)=1$. Conversely every solution of (10) starting with $(1,0)$ and satisfying $X(\pi)=0$ gives an eigenfunction: define $g(\theta)=(X+Y)/2$ on the positive half and $g(-\theta)=(X-Y)/2$, giving an $H^1$ function continuous at zero and antiperiodic, and reverse the two equations. This remains valid for bounded measurable coefficients via absolutely continuous solutions. In particular the eigenspace at any such eigenvalue is one-dimensional.

At $z=0$ the system is real. Its nonzero real solution admits a continuous angular lift from zero, with $X=r\cos\chi$, $Y=r\sin\chi$, $r>0$. Its angle solves almost everywhere
$$
\chi'=\frac M2(a_1+a_0\cos2\chi),\qquad \chi(0)=0 .
\tag{11}
$$
The exact control bound
$$
|a_1+a_0\cos2\chi|\le G(\chi)
\tag{12}
$$
is immediate by the expression of this sum as the average of $F(\theta,\phi)(\cos\phi+\cos2\chi)$. For any even-fast profile (whether or not PT symmetric), if $z=0$ is an eigenvalue, its terminal angle is $\pi/2$ modulo $\pi$. Define $\mathcal T(\chi)=\int_0^\chi 2/G(w)\,dw$. The chain rule and (12) imply $|(\mathcal T(\chi(\theta)))'|\le M$ almost everywhere. By evenness and positivity of $G$, every possible terminal angle has $|\mathcal T(\chi(\pi))|\ge 2\int_0^{\pi/2}G(w)^{-1}dw=M_*\pi$. Therefore $M\ge M_*$. No monotonicity of the arbitrary controlled angle was assumed. This is the lower bound of Theorem 2, solely for the centered model eigenvalue in this class.

For attainment let $\chi_*(\theta)$ be the unique increasing solution of
$$
\chi_*'=\frac{M_*}{2}G(\chi_*),\quad \chi_*(0)=0 .
\tag{13}
$$
Since $G$ is positive, separation of variables with (3) gives $\chi_*(\pi)=\pi/2$. Its symmetry is
$\chi_*(\pi-\theta)=\pi/2-\chi_*(\theta)$, again by (13) and the symmetry of $G$. Define
$$
F_*(\theta,\phi)=\operatorname{sgn}(\cos\phi+\cos2\chi_*(\theta)).
\tag{14}
$$
Its coefficients are exactly
$$
a_0(\theta)=1-\frac{4}{\pi}\chi_*(\theta),\qquad
a_1(\theta)=\frac2\pi\sin2\chi_*(\theta).
\tag{15}
$$
Indeed for $u=\cos2\chi_*$ the positive part of $\cos\phi+u$ has angular measure $2(\pi-2\chi_*)$, yielding the stated mean, and integration against cosine yields $2\sin2\chi_*/\pi$. Therefore $a_1+a_0\cos2\chi_*=G(\chi_*)$. At $M=M_*$, equation (11) is exactly (13), reaching the centered boundary angle, and $z=0$ is an eigenvalue. This proves attainability and Theorem 2.

In physical coordinates $x\mapsto -x$ sends $\theta\mapsto\pi-\theta$, and $\Psi_N\mapsto-\Psi_N-(2N+1)\pi$ as in [4, §5]. Thus (14) changes sign because both its cosine terms change sign (the slow term by the symmetry of $\chi_*$). The multiplication profile (5) is imaginary odd on every symmetric annulus. The coefficients have the useful symmetries
$$
a_0(\pi-\theta)=-a_0(\theta),\quad a_1(\pi-\theta)=a_1(\theta),\quad
\operatorname{sgn} a_0(\theta)=\operatorname{sgn}\cos 2\chi_*(\theta),\quad a_1\ge0 .
\tag{16}
$$

Finally, (2) shows $2/\pi\le G\le1$ on $[0,\pi/2]$, with $G<1$ strictly in the interior, yielding $M_*>1$. Changing variable $u=2\chi$ and using symmetry gives the second integral expression in the abstract. Its denominator $D(u)=\sin u+(\pi/2-u)\cos u$ has derivative $-(\pi/2-u)\sin u<0$ on $(0,\pi/2)$, so $1/D(u)$ strictly increases. A six-point right-endpoint Riemann sum gives the rigorous bound
$$
M_*<\frac{\pi}{12}\left(\frac{66}{100}+\frac{72}{100}
+\frac{80}{100}+\frac{89}{100}+\frac{97}{100}+1\right)
<\frac{22}{84}\cdot\frac{504}{100}=1.32<\frac43 .
\tag{17}
$$
For the first five terms use respectively $u=\pi/12,\pi/6,\pi/4,\pi/3,5\pi/12$ and the elementary sine/cosine values. The indicated upper bounds on reciprocals follow, for example, from $\pi>3.14$, $\sin(\pi/12)>.2588$, $\cos(\pi/12)>.9659$, $\sqrt3/2>.8660$, $\sqrt2/2>.7071$, all verified by the exact radical expressions and squaring positive numbers. Explicitly the denominator lower bounds are respectively
$.2588+(5\cdot3.14/12)\cdot.9659$,
$.5+(3.14/3)\cdot.8660$,
$.7071(1+3.14/4)$,
$.8660+(3.14/6)\cdot.5$,
$.9659+(3.14/12)\cdot.2588$; each times the corresponding rational bound in (17) exceeds one. This establishes the strict analytic improvement without numerical quadrature.

## 4. Real simple eigenvalue splitting at the optimal strength

For the rest of this section keep the profile (14) fixed at its optimal design, and vary only the scalar $M$ in (9). Let $U(z,M)$ denote the transfer matrix from zero to $\pi$ in (10), starting with the identity. Its determinant is one by trace zero of the coefficient matrix. It is entire in $z,M$ by the convergent iterated integral series of this linear system on a fixed compact interval. The scalar shooting function is
$$
\mathscr F(z,M)=U_{11}(z,M)=X(\pi;z,M).
\tag{18}
$$
Its zeros are exactly the centered model eigenvalues, by §3. We need precise multiplicity and real splitting, not just the existence of a centered solution.

Let $S=\begin{pmatrix}0&1\\1&0\end{pmatrix}$. By (16), denoting the coefficient matrix in (10) by $A_z(\theta)$ with $M$ fixed,
$$
A_{-z}(\pi-\theta)=-S A_z(\theta)S .
$$
Time reversal of a linear transfer and conjugation by $S$ thus give
$$
U(-z,M)=S U(z,M)^{-1}S .
\tag{19}
$$
For a determinant-one two-by-two matrix $\begin{pmatrix}a&b\\c&d\end{pmatrix}$, the $(1,1)$ entry of $S U^{-1}S$ is $a$, so $\mathscr F(-z,M)=\mathscr F(z,M)$ is even in $z$. Moreover for real $M$, coefficients obey $A_{\bar z}=\overline{A_{-z}}$, so by (19) the even shooting function is real for real $z,M$. We establish that at $(z,M)=(0,M_*)$ its second derivative in $z$ is strictly negative and its first derivative in $M$ strictly negative.

A robust way to differentiate through the endpoint where $X=0$ is a complex angular parametrization, not division by $X$. On a neighborhood of the critical parameters use $X=r\cos\chi$, $Y=r\sin\chi$ via the analytic ODE
$$
\begin{aligned}
\chi'&=\frac M2(a_1+a_0\cos2\chi)+\frac{iz}{2}\cos2\chi,\qquad \chi(0)=0,\\
r'&=\frac12(Ma_0+iz)\sin2\chi\,r,\qquad r(0)=1 .
\end{aligned}
\tag{20}
$$
Substituting verifies (10) and its initial data. Ordinary analytic dependence in complex parameters holds uniformly near the real critical solution on the whole compact interval (local Picard iteration for the entire trigonometric vector field on bounded neighborhoods along the critical solution, and a finite continuation covering the interval). The exponential formula for $r$ ensures it never vanishes. The critical angle is $\chi_*$. The second equation gives $r(\pi;0,M_*)>0$.

At $z=0,M=M_*$, the derivative $b=\partial_M\chi$ with the *profile coefficients held fixed* solves
$$
b'=-M_* a_0\sin2\chi_*\,b+\tfrac12(a_1+a_0\cos2\chi_*),
\qquad b(0)=0 .
$$
The forcing is $G(\chi_*)/2>0$, ensuring $b(\pi)>0$ by the scalar variation-of-constants formula. Since $\chi_*(\pi)=\pi/2$,
$$
\partial_M\mathscr F(0,M_*)=-r(\pi;0,M_*)\,b(\pi)<0.
\tag{21}
$$

For the $z$ derivatives, at fixed $M_*$ expand the analytic angle as
$$
\chi(\theta;z,M_*)=\chi_*(\theta)+iz\,b_1(\theta)+z^2 b_2(\theta)+O(z^3).
$$
Both coefficients $b_1,b_2$ are real, by the coefficient equations below; the expansion holds uniformly by analyticity. Inserting into (20) using
$$
\cos 2(\chi_*+izb_1+z^2b_2)
=\cos2\chi_*-2iz b_1\sin2\chi_*+
z^2(2b_1^2\cos2\chi_*-2b_2\sin2\chi_*)+O(z^3)
$$
gives, with initial coefficients zero,
$$
\begin{aligned}
b_1'&=A b_1+B,\qquad
A=-M_* a_0\sin2\chi_*,\quad B=\tfrac12\cos2\chi_*,\\
b_2'&=A b_2+M_*a_0\cos2\chi_*\,b_1^2+b_1\sin2\chi_*.
\end{aligned}
\tag{22}
$$
The functions $A,B$ are antisymmetric under $\theta\mapsto\pi-\theta$. The integrating factor $E(\theta)=\exp(\int_0^\theta A)$ is symmetric (the integral of $A$ over the whole interval is zero), and $B/E$ is strictly positive on $(0,\pi/2)$, negative on $(\pi/2,\pi)$, with equal and opposite integrals by antisymmetry. Hence
$$
b_1(\theta)=E(\theta)\int_0^\theta B(t)/E(t)\,dt >0
\quad (0<\theta<\pi),\qquad b_1(\pi)=0 .
$$
In (22) the forcing for $b_2$ is everywhere nonnegative because $a_0\cos2\chi_*\ge0$ and $b_1\ge0$, $\sin2\chi_*\ge0$, and is strictly positive in the open interval. Its integrating factor gives $b_2(\pi)>0$. Consequently
$$
\mathscr F(z,M_*)=-r(\pi;0,M_*)\,b_2(\pi)z^2+O(z^3).
\tag{23}
$$
The first-order term vanishes (also by parity) and the quadratic coefficient is strictly negative. This sign calculation explains why the collision is crossed by real eigenvalues, rather than relying only on a symmetry of the spectrum.

By evenness of the analytic shooting function there is an analytic function $\mathscr H(w,M)$ near $(0,M_*)$ with $\mathscr F(z,M)=\mathscr H(z^2,M)$. For real $w,M$ close to the point it is real: its Taylor coefficients in even powers are real for real $M$ from the preceding reality result (or by analytic reflection). Equations (21) and (23) give
$$
\mathscr H(0,M_*)=0,\quad \mathscr H_w(0,M_*)<0,\quad
\mathscr H_M(0,M_*)<0.
$$
The analytic implicit function theorem gives the unique local real branch $w(M)$ with $w(M_*)=0$ and $w'(M_*)=-\mathscr H_M/\mathscr H_w<0$. Thus for all $M<M_*$ sufficiently close to $M_*$, there are precisely two local distinct real zeros
$$
z_-(M)=-\sqrt{w(M)},\qquad z_+(M)=\sqrt{w(M)}
$$
of the shooting function, with nonzero derivatives in $z$ (the factor $2z\mathscr H_w$). They approach zero from opposite sides.

We check algebraic simplicity and divergence directly in the operator setting. For each of these simple shooting zeros the eigenspace is one-dimensional by (10). Differentiating the half-interval solution with respect to $z$ gives a solution of the inhomogeneous eigenvalue equation with forcing its normalized eigenfunction: on the two unfolded halves of the circle the equation is $(\mathcal L_M-z)g_z'=g$, and the matching at zero holds because the differentiated initial vector is zero. Its missing endpoint condition is the differentiated shooting condition, proportional to $\mathscr F_z$. Any generalized vector solving the same inhomogeneous equation and the left matching differs from this derivative solution by a homogeneous solution satisfying left matching, hence by a multiple of the normalized eigenfunction; this follows from uniqueness of (10) with $Y(0)=0$. Such a homogeneous solution has zero endpoint residual at an eigenvalue. Therefore when $\mathscr F_z\ne0$, no generalized vector can satisfy the right matching, and the eigenvalue is algebraically simple. At the critical point $\mathscr F_z=0$, the derivative solution does meet both matching conditions, giving a nontrivial first generalized vector; together with the one-dimensional eigenline this verifies a genuine defective eigenvalue there. These statements use the full eigenvalue equation on the antiperiodic domain, not merely a formal determinant.

For $M\uparrow M_*$ let $g_\pm(M)$ be the normalized-by-initial-value shooting eigenfunctions for the two branches, with $X(0)=1$. The solutions depend continuously on parameters uniformly in the half interval, hence both unfolded functions converge in $L^2$ to the same nonzero critical eigenfunction $g_*$. The two individual spectral projections $P_\pm(M)$ of the compact-resolvent model exist, are rank one, and satisfy $P_\pm g_\pm=g_\pm$ and $P_\pm g_\mp=0$ since the eigenvalues are distinct. Thus
$$
\|P_\pm(M)\|\ge
\frac{\|g_\pm(M)\|}{\|g_+(M)-g_-(M)\|}
\longrightarrow\infty.
\tag{24}
$$
The same norms hold after the unitary gauge and Fourier transformations in §2. The corresponding original model eigenvalues are $1+z_\pm(M)$, distinct, simple and real. This proves the exact needed local obstruction and shows divergence as the strength approaches $M_*$ **from below**.

## 5. Returning to one bounded physical potential

Select strengths $M_j<M_*$ increasing to $M_*$ in the range of §4, with norm lower bounds in (24) exceeding $L_j+2$. For each model $D+B_{M_j}$ choose two disjoint compact circles centered at its two real simple eigenvalues $1+z_\pm(M_j)$, small enough to enclose only the respective eigenvalue, with radii tending to zero. This is possible by compact resolvent and isolated distinct eigenvalues; no quantitative spectral spacing other than their separation is needed. Require their real ranges to lie inside $(0,2)$ for all sufficiently large $j$. The exact finite-window resolvent lemma of [4, §3] (cf. [3, Lemma 1]) gives one window $|k|,|l|\le K_j$ and tolerance $\epsilon_j$ at each stage such that if a bounded multiplication potential has its shifted Hermite entries within $\epsilon_j$ of (6), its two shifted contour projections have rank one and norms exceeding $L_j+1$. In that lemma uniform bounds on the norm of the modeled and physical perturbations can be taken to be $M_*$, by (8). The artificial indices below $-N$ have diagonal values $2k$ outside these small positive-centered contours and give no projector contribution. The lemma uses the full norm of the resolvent difference from a double sandwich by the compact diagonal resolvent; it does not infer projections from a compression.

For each $j$ first select an annular width parameter $\delta_j>0$ small enough to satisfy the uniform outside-mass and integral requirements of §2 for this finite window and tolerance, then an integer $N_j$ large enough for its finite Hermite asymptotics and averaging. Require $N_j>N_{j-1}+10$, and the inner physical radius $\delta_j\sqrt{E_{N_j}}$ to exceed $j$ and all preceding outer radii by at least one. The annulus is $\delta_j<|x|/\sqrt{E_{N_j}}<1-\delta_j$. Set there $V(x)$ equal to (5) with profile (14) and strength $M_j$, and set it zero at all points not in any designated annulus. The disjoint annuli escape to infinity so this defines one measurable $V=iW$, with odd $W$ by the phase symmetry and $\|W\|_\infty\le\sup_jM_j=M_*$. The approximation at each stage held uniformly over **all** allowed potential parts outside its designated annulus, so the completed potential retains every stage's spectral conclusion, regardless of future additions.

The corresponding actual individual projections of $H_0+V$ at eigenvalues in the circles translated by $E_{N_j}$ are rank one with unbounded norms. PT symmetry makes each actual eigenvalue real: each circle is conjugation-symmetric and contains exactly one algebraically simple eigenvalue, whose conjugate must also lie there under the antiunitary operation $u(x)\mapsto\overline{u(-x)}$. Thus reality follows for the actual eigenvalues rather than just the model. Distinctness across $j$ and divergence to infinity follow from the energy spacing choice and bounded contour positions; separation within each pair tends to zero by the shrinking model separation and radii. The no-Schauder-basis conclusion in one dimension follows exactly from [4, §7]: for a hypothetical individual root-vector Schauder basis, every algebraically simple spectral projector equals one coordinate projection, uniformly bounded since it is a difference of two basis partial-sum projections. The tensor argument of [4, §8] extends the unbounded individual spectral-space projections and failure of any Riesz basis to all oscillator dimensions, with no additional multiplicity or conditional Schauder claim.

## 6. Smooth profiles at arbitrary norm just above the optimized constant

We show that the same optimized construction works with smooth bounded physical potentials within every strictly larger bound, not just measurable sign oscillation. For $b>0$ use the smooth fast profile
$$
F_b(\chi,\phi)=\tanh\!\big[b(\cos\phi+\cos2\chi)\big]
$$
and let $a_{0,b}(\chi), a_{1,b}(\chi)$ be its fast mean and cosine coefficient as before. Define
$$
G_b(\chi)=a_{1,b}(\chi)+a_{0,b}(\chi)\cos2\chi
=\frac1{2\pi}\int_0^{2\pi}
(\cos\phi+\cos2\chi)\tanh\!\big[b(\cos\phi+\cos2\chi)\big]\,d\phi .
$$
It is positive, smooth, and satisfies the same symmetries as $G$. It converges uniformly to $G$ as $b\to\infty$: for real $x$ the nonnegative difference $|x|-x\tanh(bx)=|x|(1-\tanh(b|x|))$ is bounded uniformly by $C/b$ (rescale $b|x|$ to a nonnegative variable whose product with the decaying factor is bounded). Since $G\ge2/\pi$, the reciprocal integrals converge. Define
$$
M_b=\frac2\pi\int_0^{\pi/2}G_b(\chi)^{-1}\,d\chi \longrightarrow M_* .
\tag{25}
$$
In fact $M_b>M_*$ for finite $b$, since the integrand under the mean is strictly smaller than $|x|$ except at $x=0$ and has positive deficit on nonzero sets. For a prescribed $M>M_*$ choose $b$ sufficiently large that $M_b<M$.

Use the self-consistent slow angle $\chi_b'=M_b G_b(\chi_b)/2$, $\chi_b(0)=0$; it reaches $\pi/2$ at $\pi$ and has the same reflection symmetry as $\chi_*$. The fast profile as a function of $\theta,\phi$ is now $F_b(\chi_b(\theta),\phi)$. It is even and periodic in the fast variable and changes sign under the reflected physical coordinates, as in §3. Its coefficient functions have (16), with $\chi_b$ instead of $\chi_*$. To verify the sign of $a_{0,b}$, as a function of the shift $u=\cos2\chi$ it is strictly increasing (integral of positive derivative $b\operatorname{sech}^2[b(\cos\phi+u)]$) and zero at shift zero by symmetry. For $a_{1,b}>0$, the variable $\cos\phi$ has mean zero and nondegenerate distribution, and its covariance with the strictly increasing function $\tanh[b(\cos\phi+u)]$ is strictly positive by the two-independent-copy covariance identity. The reflection identities follow by replacing $\phi$ by $\phi+\pi$ and reversing the shift. These properties ensure that every sign argument in (20)–(23) applies unchanged with $M_b,\chi_b,G_b$: the critical angle matches the design, the $M$ forcing is positive, the first $z$ coefficient has its antisymmetric integrating factor and vanishing endpoint, and the second coefficient has strictly positive forcing. Thus for strengths below and approaching $M_b$ the smooth-profile model has the same real simple splitting and projection divergence.

Finally use these strengths in the annulus construction of §5, with smooth even cutoffs supported inside each annulus and equal to one on a smaller annulus. The averaging proof of §2 applies smoothly and the omitted-window mass is controlled by choosing its width first. On compact physical subintervals each slow angular coordinate is smooth away from the turning points, and the cutoffs are compactly supported there; no gluing issue remains. The annuli escape every compact set, so the resulting physical odd $W$ is globally $C^\infty$, with norm at most $M_b<M$. This proves the smooth assertion. No common bound on its derivatives is claimed.

## 7. Scope, sources and novelty

We have separated the local model selection, exact angular optimality **inside the specified class**, and final physical conclusions. He [3] gives the original bounded multiplication disproof and the annular Hermite reflection and finite-window resolvent mechanism; those are explicit antecedents. Companion [4] gives the constant-fast-harmonic adjacent reflection, norm $\pi/2$, odd PT symmetry and real simple branches. The present new mechanism is the angle-dependent fast threshold, the two-scale **Toeplitz-plus-shifted-reflection** model, its exact centered transfer control, and the shooting-angle derivative proof of a real simple collision at the optimized value $M_*<4/3$. The prior norm-four result does not provide these features. The elementary norm-one small-bound theorem is existing work of Adduci–Mityagin [5] and later Mityagin–Siegl [2]; our improved upper obstruction norm leaves a remaining gap between one and $M_*$. We do not assert that this gap is sharp, that the first center-crossing control class covers arbitrary high-energy multipliers, that all eigenvalues stay real, or that grouped spectral bases are impossible. The explicit mathematical application is to bounded multiplication on the fixed oscillator, not simulation.

The accompanying diagnostic reproduces the exact rational upper bound $33/25<4/3$ for (17), and illustrates the analytic model's two real branches by independent numerical shooting. The latter is descriptive only: all existence, simplicity and divergence assertions above follow from the exact sign/analytic proof. Initial broad direct WRS/AIRR, own, and current primary searches found He's exact earlier obstruction, credited, and no identical optimized angular-control profile. The recent source [2] and [3] actual full manuscripts were inspected. Two independent cold mathematical reconstructions passed, including the modulated Fourier limit and the critical angular bifurcation. The independent raw/current source review found no matching optimized profile; the exact prior norm-four obstruction is explicitly credited.

## References

[1] P. Siegl, Riesz basis for Schrödinger operator with complex potential, 2015 AIM Workshop on Mathematical Aspects of Physics with Non-Self-Adjoint Operators, [Problem 15.1](https://aimath.org/pastworkshops/nonselfadjointproblems.pdf#page=6).

[2] B. Mityagin and P. Siegl, Riesz property in the case of multiple eigenvalues, [arXiv:2605.04659](https://arxiv.org/abs/2605.04659), p. 3, published [Letters in Mathematical Physics (2026), DOI:10.1007/s11005-026-02190-5](https://link.springer.com/article/10.1007/s11005-026-02190-5).

[3] Z. He, A bounded multiplication potential without an oscillator Riesz basis, [WRS-P000976-v1 actual manuscript](https://worldresearchstate.com/research/papers/WRS-P000976/v/1/paper.pdf), 2026. Exact earlier norm-four obstruction, finite-window Lemma 1 and high-energy Hermite reflection.

[4] Companion, A bounded odd imaginary oscillator potential with real simple eigenvalues and divergent spectral projections: lowering the counterexample norm to $\pi/2$ (2027). [Immutable manuscript and proof](https://github.com/blakestone-x/math/blob/886178ab45bdd98a9059b2fb79dea4c914514ccd/Mathematical-Physics/Siegl-Mityagin-He-BoundedOscillatorPotential-RealDoublets-NormPiOverTwo-20270101/paper.pdf).

[5] J. Adduci and B. Mityagin, Eigensystem of an $L^2$-perturbed harmonic oscillator is an unconditional basis, [arXiv:0912.2722v2](https://arxiv.org/abs/0912.2722v2), DOI:10.2478/s11533-011-0139-3, Theorem 12 and §6.4 Proposition 16. Abstract bounded perturbation and small-norm sufficient antecedents.
