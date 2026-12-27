# High-dimensional first passage of Brownian fidelity: every threshold and initial boundary layer

Internally audited theorem; mathematical result for the isotropic Fubini–Study Brownian model only. No finite-step random-walk limit uniform in dimension, experimental state-preparation efficiency, or hardware performance is claimed.

## Exact source and attribution

Gyula I. Tóth, *Isotropic random walks and Brownian diffusion on complex projective space*, arXiv:2606.11438v2 (3 Nov 2026), https://arxiv.org/abs/2606.11438 and https://arxiv.org/pdf/2606.11438v2. Brownian mean and first-passage spectrum in §4.3, Eqs. (15)–(28), Appendix A, and the fidelity SDE in §6. Accepted manuscript online IOP 2 Dec 2026, https://doi.org/10.1088/1751-8121/aec9b3 ; abstract checked, full journal text unavailable here. Any equation correction below concerns the actual arXiv v2 text only.

The source gives the exact mean and spectral representation and discusses high-fidelity asymptotics. We retain this credit. The new result is the joint high-dimensional phase theorem across *all* target sequences and initial layers, including a nontrivial atom/exponential mixture and uniform moment convergence, together with sharp principal-rate asymptotics in each phase. No priority claim about standard Jacobi/CIR/BESQ diffusion, their classical first-passage transforms, or fixed-diffusion rare exponential hitting. In particular:
- D'Onofrio, Tamborrino, Lansky, *The Jacobi diffusion process as a neuronal model*, Chaos 28 (2018), 103119, DOI 10.1063/1.5051494, Eq. (5), explicitly gives the classical Siegert moment recurrence for diffusion first passage, including Jacobi; primary accepted manuscript https://iris.unito.it/retrieve/e27ce42e-c783-2581-e053-d805fe0acbaa/Jacobi_pdf_archive_CHAOEH_vol_28_iss_10_103119_1_am.pdf .
- A.G. Nobile, L.M. Ricciardi, L. Sacerdote, *Exponential trends of first-passage-time densities for a class of diffusion processes with steady-state distribution*, JAP 22 (1985), 611–618, https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/exponential-trends-of-firstpassagetime-densities-for-a-class-of-diffusion-processes-with-steadystate-distribution/E88E1BFF2CBCFAE017C6771021DF0FA1 . Its abstract explicitly credits recursive hitting moments for the near-endpoint exponential law under a fixed diffusion. Our proof specializes this familiar mechanism to varying Jacobi coefficients and resolves a simultaneous initial layer.
- Classical explicit transforms below are derived directly to eliminate convention ambiguities, not claimed new.

Live main exact code search source ID 2606.11438 returned zero matches before derivation; direct conventional queries for high-dimensional complex-projective fidelity hitting/Jacobi rare hitting and source-ID indexed WRS/Hexagon/AI Proof Watch/LeftToSolve/certXiv searches found the source and adjacent diffusion prior above, not this phase theorem. Project Diderot direct search 2606.11438, Tóth, fidelity returned no results; first-passage had a different fixed-parameter radial model; projective space broader. Registry and indexed search are limited, and this does not establish priority.

## Model and theorem

Let n≥2 be Hilbert dimension, F in [0,1] squared fidelity with a fixed pure target, and D_n>0 arbitrary. The source's Fubini–Study curvature-4 convention gives precisely
\[
dF=4D_n(1-nF)\,dt+\sqrt{8D_nF(1-F)}\,dW_t,\qquad
L_F=4[F(1-F)\partial_F^2+(1-nF)\partial_F].
\]
Actual generator is D_n L_F. Let a_n∈(0,1) be target fidelity and f_n∈[0,a_n] starting fidelity. Set
\[
 T_n=\inf\{t\ge0:F_t\ge a_n\},\quad b_n=n a_n,\quad x_n=n f_n,\quad H_n=4D_n nT_n.
\]
If the start is already above target, hitting time is zero. No restriction on D_n is needed since this time conversion is exact.

As n→∞:

**Small target scale, b_n→0.** If f_n/a_n=x_n/b_n→r∈[0,1], then H_n/b_n converges in law and every positive moment to the hitting time of 1 by the diffusion with generator y∂²+∂ starting at r. This is BESQ(2) in half-speed convention. For q≥0 its Laplace transform is
\[
 \frac{I_0(2\sqrt{qr})}{I_0(2\sqrt q)}.
\]
Let \ell_n>0 be the principal decay rate of killed, rescaled generator G_n defined below. Then b_n \ell_n→j_{0,1}²/4, with j_{0,1} the first positive zero of J_0.

**Natural target scale, b_n→b∈(0,∞).** If x_n→x∈[0,b], H_n converges in law and every positive moment to the first time the CIR diffusion with generator x∂²+(1−x)∂, starting at x, reaches b. Its transform is
\[
 \frac{{}_1F_1(q;1;x)}{{}_1F_1(q;1;b)}.
\]
Here \ell_n→\ell(b), the smallest positive zero in \ell of {}_1F_1(−\ell;1;b).

**Rare target scale, b_n→∞.** Put
\[
 m=n-2,\qquad R_n=m\log\frac{1-f_n}{1-a_n},\qquad M_n=\mathbb E_{0}H_n.
\]
Then
\[
 M_n\sim\frac{n}{(n-1)(n-2)a_n(1-a_n)^{n-2}},\qquad \ell_n M_n\to1.
\]
If R_n→r∈[0,∞] (with e^{−∞}=0),
\[
 \frac{H_n}{M_n}\Rightarrow e^{-r}\delta_0+(1-e^{-r})\operatorname{Exp}(1),
\quad
 \mathbb E_{f_n}\big[(H_n/M_n)^p\big]\to(1-e^{-r})\Gamma(1+p)
 \quad(p>0).
\]
In particular starts separated from target in this exact logarithmic boundary coordinate have the plain exponential law, while a finite nonzero boundary-coordinate layer produces a genuine mixture, not a rescaled exponential. The exponential-branch mean is the entrance mean, not the smaller mean of the initial layer. The rare probability law approximation is uniform in f_n∈[0,a_n] in the bounded-Lipschitz metric, using r=R_n on its right side. Moment approximations are likewise uniform (each fixed p>0). No relative estimate is asserted when the starting time is vanishing.

Every threshold sequence admits subsequences in these three compactified regimes; every start below threshold admits a further subsequence with corresponding compactified coordinate. Thus no assumption of fixed physical target or target bounded away from 1 is needed. Physical principal rate is 4D_n n \ell_n.

## Proof: exact positive Green operators

The space-time scaling X_s=n F_{s/(4D_n n)} gives
\[
 G_n=x(1-x/n)\partial_x^2+(1-x)\partial_x,\quad
 \pi_n(x)=\frac{n-1}{n}(1-x/n)^{n-2},
\quad p_n(x)=x(1-x/n)\pi_n(x).
\]
The invariant probability on [0,n] is \pi_n(x)dx, and G_n=(p_n\,\partial_x)'/\pi_n. Here and below all operators are killed on attaining b_n.

For any continuous g on [0,b_n] define
\[
 (K_n g)(x)=\int_x^{b_n}\frac{\int_0^y g(z)\pi_n(z)dz}{p_n(y)}\,dy .
\]
The integral is finite, since at 0 the numerator is O(y) and p_n(y)∼\pi_n(0)y; at b_n<n coefficients are regular. This solves −G_n u=g, u(b_n)=0 with natural lower-endpoint flux p_n u'→0. Smooth g gives u smooth through the entrance endpoint (split out the factor y in the numerator and denominator). Apply Itô's formula stopped at H_n∧t to K_n1. Nonnegativity gives \mathbb E_x(H_n∧t)≤K_n1(x), so hitting occurs a.s. in finite mean. Dominated convergence then gives the exact mean and, by the same argument for K_n g, occupation identity \mathbb E_x∫_0^{H_n}g(X_v)dv=K_n g(x). For continuous g not initially smooth use uniform approximation and finite mean. The drift at 0 is positive; the square-root coefficient vanishes and Itô's formula remains valid on the closed stopped interval. For the underlying Fubini–Study Brownian process this scalar representation is already canonical; all operations involve the stated scalar diffusion.

By the strong Markov property and the identity h^k=k∫_0^h(h-v)^{k-1}dv, repeated positive integration proves
\[
 \mathbb E_x H_n^k=k!\,K_n^k1(x),\qquad
 0\le K_n^k1\le M_n^k .
\]
Indeed K_n is positive, its sup norm is K_n1(0)=M_n, and each K_n^k1 is continuous and bounded. This bound gives moment determinacy (uniform exponential moments for normalized H_n whenever M_n in that normalization is bounded). It also gives uniform integrability for every fixed positive real power from a strictly larger integer moment.

From \int_0^y\pi_n=1-(1-y/n)^{n-1}, the exact mean is
\[
 M_n=\frac{n}{n-1}\int_0^{a_n}
 \frac{(1-F)^{-(n-1)}-1}{F}\,dF.
\]
This agrees with the source mean after conversion by 4D_n n.

## Proof of small and natural targets

Move to fixed coordinate y=X/b_n; changing time by a factor b_n means \widehat Y_s=X_{b_n s}/b_n and gives
\[
 \widehat G_n=y(1-b_n y/n)\partial_y^2+(1-b_n y)\partial_y,\quad
 w_n(y)=(1-b_n y/n)^{n-2},\quad
 \widehat p_n=y(1-b_n y/n)w_n(y).
\]
Killing is at 1. The Green operator \widehat K_n for hitting time H_n/b_n is the same double-integral formula with these coefficients, where w_n need not be normalized.

If b_n→b∈[0,∞), w_n→e^{-by} and 1-b_n y/n→1 uniformly on [0,1]. All these weights (and factors) are bounded below by positive constants for large n. Write each inner integral as y∫_0^1g(yt)w_n(yt)dt and cancel y in the outer integrand. This shows \widehat K_n→\widehat K in bounded-operator sup norm on C[0,1], with
\[
 \widehat K g(r)=\int_r^1 e^{by}\int_0^1g(yt)e^{-byt}dt\,dy.
\]
Thus all integer hitting moments converge at every convergent starting coordinate, by finite operator products and continuity of the limiting functions; all positive moments follow by the uniform bound. Limit moments characterize a unique law. For b=0 the limiting generator is y∂²+∂, representing BESQ(2) run at half speed. For positive b the appropriate original normalization H_n converges to the duration b times this fixed-domain duration, equivalently the CIR hitting time as stated. The same Green and moment proof applies directly to those limiting diffusions.

For the transforms, solve G u=q u with endpoint value 1 and bounded regular entrance solution. For BESQ, the normalized analytic solution is I_0(2√(qy))/I_0(2√q) by its power series. For CIR, Kummer's equation x u''+(1−x)u'=q u gives {}_1F_1(q;1;x)/{}_1F_1(q;1;b); q≥0 denominator is positive by its series. Itô's formula for e^{−q(t∧H)}u(X_{t∧H}) with bounded u and finite H shows these are the transforms, including q=0.

Principal rates may be characterized through the common form domain on [0,1] with zero trace at 1 and finite \int_0^1 y|v'|², and ordinary L² norm. This domain is the usual radial H^1_0 unit disk domain after y=r² (up to harmless constants), so embedding in L² is compact. Weighted form numerator \int_0^1\widehat p_n|v'|² and denominator \int_0^1w_n|v|² converge multiplicatively and uniformly over all nonzero form vectors, since the weights and factors converge uniformly relatively. The principal rate of \widehat G_n is b_n\ell_n and the limit is the corresponding principal rate of y∂²+(1−by)∂. The lowest eigenfunctions solve the regular ODE: the second independent solution at zero has logarithmic singularity and infinite form energy. For b=0 the regular solution J_0(2√(\ell y)) gives first positive rate j_{0,1}²/4. For b>0 convert back to x=by to obtain smallest positive zero in \ell of {}_1F_1(−\ell;1;b). This identifies principal rates without interchanging individual spectral series with limits.

## Proof of the rare phase

Write m=n−2 and U=−log(1−a_n). By F=1−e^{−u},
\[
 I_n=\int_0^{a_n}\frac{(1-F)^{-(n-1)}-1}{F}dF
 =\int_0^U e^{mu}\frac{1-e^{-(m+1)u}}{1-e^{-u}}du
 =\int_0^U\sum_{j=0}^m e^{ju}du .
\]
Here m a_n∼b_n→∞ and mU≥m a_n→∞. The contribution u≤U/2 is at most (m+1)e^{mU/2}/m, which is o(e^{mU}/(m a_n)): ratio is at most (m+1)a_n e^{−mU/2}≤O(mU e^{−mU/2}). For u≥U/2 change v=m(U−u). Relative to e^{mU}/(m a_n), the integrand becomes
\[
 e^{-v}\frac{a_n}{1-e^{-U+v/m}}\big(1-e^{-(m+1)(U-v/m)}\big),\quad 0\le v\le mU/2.
\]
The denominator ratio is ≤2 because 1−e^{-U/2}≥a_n/2. It tends to 1 for fixed v: relative difference in denominator from a_n is ≤(e^{v/m}−1)/a_n→0. The last factor tends to 1. Dominated convergence gives integral 1, so I_n∼e^{mU}/(m a_n). This is uniform along every b_n→∞ sequence, even a_n→1 arbitrarily quickly. In particular M_n→∞ since e^{mU}/(m a_n)≥e^{m a_n}/(m a_n).

For initial f_n in [0,a_n], K_n1(x_n) uses the same integral but from u_0=−log(1−f_n) to U. In v-coordinate the upper limit is R_n=m(U−u_0). The negligible lower-half bound and dominated convergence with this additional indicator imply
\[
 K_n1(x_n)/M_n=1-e^{-R_n}+o(1).
\]
The error is uniform in x_n by the same integral L¹ convergence or sequential compactness of [0,∞]. For x in each fixed compact [0,A], eventually x<b_n, and R_n=m(U+log(1−x/n))→∞ uniformly, so K_n1/M_n→1 there.

Inductively set g_{k,n}=K_n^k1/M_n^k. They all lie in [0,1]. Suppose g_{k-1,n}→1 locally uniformly on [0,∞) in the above eventual sense (true for g_0=1). Since \pi_n converges locally uniformly to e^{−x} and defines a tight probability family (indeed its tail at A is (1−A/n)^{n-1}→e^{−A}), the weighted integral deficit \delta_n=\int_0^{b_n}(1-g_{k-1,n})\pi_n dx→0. On an outer integration range y≤A, the unnormalized K_n1 contribution is bounded uniformly in large n by the compact coefficient estimate and cancellation at 0. On y≥A>0, compare the inner deficit to the full probability \int_0^y\pi_n: their ratio is at most \delta_n/\pi_n([0,A])→0. Consequently
\[
 \sup_{0\le x\le b_n}\left|\frac{K_ng_{k-1,n}(x)}{M_n}-\frac{K_n1(x)}{M_n}\right|\to0
\]
(first small-y part divided by M_n→∞, second bounded by the ratio). This closes the local induction and gives the uniform moment approximation for integer k≥1. For arbitrary convergent R_n→r, the normalized duration has limiting moments k!(1−e^{−r}), exactly those of the stated mixture, with factorial uniform bounds giving moment determinacy and tightness. Larger integer moments imply UI for each p>0; hence all positive moments converge. Compactness of the layer coordinate and continuity in r of this mixed law and each p-moment extend to the advertised uniform bounded-Lipschitz and absolute moment approximations.

## Rare principal rate and literal source normalization

The finite-interval form proof already establishes existence of a positive lowest eigenfunction \phi_n (positive interior by the variational absolute-value choice and ODE uniqueness; regular entrance solution must have nonzero constant term). Normalize \phi_n(0)=1. Divergence ODE gives
\[
 p_n(x)\phi'_n(x)=-\ell_n\int_0^x \pi_n(y)\phi_n(y)dy .
\]
Hence \phi_n decreases, 0≤\phi_n≤1, and the boundary \phi_n(b_n)=0 gives 1=\ell_n K_n\phi_n(0)≤\ell_n M_n.

For fixed A>0 and large n with b_n>A, take a form trial v=1 on [0,A] and
\[
 v(x)=\frac{\int_x^{b_n} p_n^{-1}}{\int_A^{b_n} p_n^{-1}},\quad A<x\le b_n .
\]
Energy is (\int_A^{b_n}p_n^{-1})^{-1}, L² mass at least \pi_n([0,A]). Also M_n≤C_A+\int_A^{b_n}p_n^{-1}, where C_A uniformly bounds the Green contribution on [0,A]. Since M_n→∞, this last scale integral diverges. Rayleigh quotient therefore gives limsup \ell_n M_n≤[1−e^{−A}]^{-1}. Sending A→∞ yields \ell_n M_n→1. physical decay is 4D_n n\ell_n. In the source's notation the eigenvalue of L_F, not D_n L_F, consequently obeys
\[
 |\lambda_1|\sim4(n-1)(n-2)a_n(1-a_n)^{n-2}
\]
throughout b_n→∞. Compare arXiv v2 Eq. (28), which lacks factor 4 despite preceding Eq. (22) and explicit \lambda=-4\rho(\rho+n-1). Appendix A leading asymptotic is for \rho(\rho+n-1), not its fourfold multiple. This corrects the normalization, not the source's exponentially slow physical search conclusion.

A separate literal boundary slip: Eq. (21) gives an ordinary derivative zero at F=0. The source's regular hypergeometric eigenfunction {}_2F_1(−\rho,\rho+n−1;1;F) has derivative −\rho(\rho+n−1) at zero, nonzero for positive rate. The natural endpoint condition in F is bounded regularity (equivalently removal of the logarithmic solution in the eigen-ODE, and zero weighted derivative flux F(1−F)^{n−1}\phi'→0), not derivative zero. In angle \theta at \pi/2, the derivative condition follows from F=\cos²\theta and bounded F derivative, so the angle boundary condition itself is consistent. This distinction agrees with the source's actually used regular hypergeometric branch.

## Scope and checks

The atom at zero in the rare limiting mixture is allowed although finite-n hitting from strictly below threshold is positive a.s.; it describes vanishing normalized durations in the starting layer. At r=0 all normalized moments vanish; at r=∞ they converge to exponential moments. At b→0 r=1 likewise gives the degenerate zero limit. For q=0 the transforms are identically one and do not assert nonzero durations. No uniform *relative* moment error near an already attained target. No interchange of the large n limit with any finite-step random walk or physical open-system evolution. An independent cold mathematical/source audit and separate coordinating reconstruction passed the Green operator, all-threshold, initial-layer, moment and eigenvalue arguments and the arXiv v2 conventions. External review and priority remain provisional.
