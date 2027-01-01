# Exact hard-edge detachment and the zero-temperature semicircle in the deep linear singular-value gas

## Abstract

The entropy and Riemannian volume of the balanced deep linear network lead to a singular-value gas with two logarithmic interactions, posed in Menon's 2024 survey and made explicit in the 2026 Math for AI Safety issue 32, Problem 2. For every fixed depth \(N\ge2\) and temperature parameter \(\kappa>0\), we prove a speed-\(d^2\) large deviation principle in width \(d\), uniqueness of the equilibrium measure, and that its support is one compact interval. We determine the exact wall-detachment phase: the support meets zero if and only if \(\kappa\ge1/2\). This includes the true hard-edge case \(\kappa=1\), whose macroscopic density is imported from the classical Muttalib–Borodin equilibrium after an exact change of variables. At \(\kappa=1/2\) the law is a scaled Marchenko–Pastur law. We also prove the zero-temperature mean-field concentration conjecture for the quadratic energy, with an exact finite-temperature mean, and identify the rescaled width and semicircular profile as \(\kappa\downarrow0\). The detachment proof uses a convex divided-difference interaction and a regularized Cauchy-transform test that excludes a hard support edge when a signed interaction coefficient is negative. We do not claim microscopic universality or an explicit density for all intermediate temperatures.

## 1. Exact model and results

Fix an integer depth \(N\ge2\), and let \(d\) be the width. Menon [1, §14.3] proposes the large-width singular-value analogue of the semicircle law for the Riemannian Langevin equation with quadratic energy. The detailed public formulation [2, Problem 2] specifies the following density on the positive layer singular values \(\lambda_i=\sigma_i^{1/N}\), with inverse-energy parameter \(\beta=d\) and entropy/temperature parameter \(\kappa>0\):
\[
 p_d(\lambda)\propto
 e^{-\frac{d}{2\kappa}\sum_i\lambda_i^{2N}}
 \prod_{i<j}|\lambda_i^2-\lambda_j^2|
 \prod_{i<j}\left(\frac{\lambda_i^{2N}-\lambda_j^{2N}}
 {\lambda_i^2-\lambda_j^2}\right)^{1/(2\kappa)} .
 \tag{1}
\]
The quotient is positive and interpreted continuously on coinciding positive arguments. The density is with respect to ordinary \(\prod_i d\lambda_i\); whether one orders the particles has no effect on the empirical measure. We work mathematically with exactly this explicit finite-width law. For clarity it also follows algebraically from the source formulas: in the real square SVD, ordinary matrix volume has pair factor \(\prod_{i<j}|\sigma_i^2-\sigma_j^2|\). The metric tensor in singular coordinates has operator inverse coefficients \(1/(N\sigma_i^{2-2/N})\) on diagonal directions and \(1/A_{ij}\) on each of the two off-diagonal directions, where
\[
 A_{ij}=(\sigma_i^2-\sigma_j^2)/(\sigma_i^{2/N}-\sigma_j^{2/N}).
\]
Thus its volume factor relative to ordinary matrix volume is a constant times \(\prod_i\sigma_i^{-(1-1/N)}\prod_{i<j}A_{ij}^{-1}\), and the substitution \(\sigma_i=\lambda_i^N\) cancels the one-body power. The entropy is \(\frac12\sum_{i<j}\log A_{ij}\) plus a constant by [1, Theorem 10, Eq. (6.2)]. Multiplication by the Gibbs factor \(e^{(-dE+S)/\kappa}\) gives (1). The volume exponent correction is already noticed in [2]; not claimed here as new. We are analyzing the stated density, not proving existence/ergodicity of its originating diffusion.

Set
\[
 y_i=\lambda_i^{2N}=\sigma_i^2,\quad
 \theta=1/N\in(0,1/2],\quad b=1/(2\kappa)>0,\quad a=1-b,\quad
 \chi=a\theta+b=\theta+(1-\theta)b>0 .
\]
Under this substitution (1) becomes
\[
 p_d(y)\propto \prod_i y_i^{\alpha-1}
 \exp\{-db\sum_i y_i-\sum_{i<j}K_b(y_i,y_j)\},\quad
 \alpha=1/(2N),
 \tag{2}
\]
where
\[
 K_b(y,z)=-a\log|y^\theta-z^\theta|-b\log|y-z|.
 \tag{3}
\]
All particles have positive coordinates; the equilibrium state space below is the closed half-line. At the diagonal use \(K_b(y,y)=+\infty\), including at zero. The correct extension there is verified in §2. Define for probability measures on \([0,\infty)\)
\[
 I_b(\mu)= b\int y\,d\mu +\tfrac12\iint K_b(y,z)\,d\mu(y)d\mu(z).
 \tag{4}
\]
The unambiguous lower-bounded pair formulation is \(\frac12\iint [b(y+z)+K_b(y,z)]d\mu^2\), allowing \(+\infty\). It agrees with (4) whenever finite.

**Theorem 1 (equilibrium and phase).** For all the stated \(N,\kappa\), the empirical squared end-to-end singular-value measure \(L_d=d^{-1}\sum_i\delta_{y_i}\) in (2) satisfies a large deviation principle with speed \(d^2\) in weak topology, good rate \(I_b-\inf I_b\), and a unique minimizer \(\mu_b\). Its support is a nondegenerate compact interval \([L_b,R_b]\). The left edge satisfies precisely
\[
 L_b=0 \iff b\le1 \iff \kappa\ge1/2,\qquad
 L_b>0 \iff b>1 \iff 0<\kappa<1/2.
 \tag{5}
\]
The same hard-support-edge/detachment dichotomy holds for the layer and end-to-end singular values after the monotone powers \(y^{1/(2N)}\) and \(y^{1/2}\). The conclusion about a hard edge here is a statement about the actual support, not a claim of Bessel or other microscopic universality. There is an exact mean for every \(b\):
\[
 \int y\,d\mu_b=\frac{\chi}{2b}=\frac{1-\theta}{2}+\kappa\theta.
 \tag{6}
\]

**Theorem 2 (two exact prior-law slices).** At \(b=1\) (\(\kappa=1/2\)), \(\mu_1\) is the Marchenko–Pastur law of mean \(1/2\), with density
\[
 \frac1\pi\sqrt{\frac{2-y}{y}}\ \mathbf1_{0<y<2}.
 \tag{7}
\]
At \(b=1/2\) (\(\kappa=1\)), if \(Z\) has the classical Fuss–Catalan distribution with parameter \(\theta\) (moments \(\frac1{\theta k+1}\binom{(\theta+1)k}{k}\)), then \(\mu_{1/2}\) is the law of \(y=\theta Z^{1/\theta}\). The layer square \(\lambda^2=\theta^\theta Z\) and end-to-end singular value \(\sigma=\sqrt\theta Z^{1/(2\theta)}\) thus have explicit classical pushforward densities. In particular the right endpoint for \(y\) is \(\theta[(1+\theta)^{1+\theta}/\theta^\theta]^{1/\theta}\). Both density identifications use known equilibrium laws, expressly not newly derived classical laws.

**Theorem 3 (zero-temperature width and profile).** Let \(m=(1-\theta)/2=(N-1)/(2N)\). As \(b\to\infty\) (\(\kappa\downarrow0\)), the support \([L_b,R_b]\) shrinks to \(m\). The pushforward of \(\mu_b\) by \(x=\sqrt b(y-m)\) converges weakly and in second moments to the centered semicircle distribution of variance
\[
 v_\theta=\frac{3(1-\theta)}{2(5-\theta)} .
 \tag{8}
\]
In particular the root-mean-square width in \(y\) is asymptotic to \(\sqrt{v_\theta/b}=\sqrt{2\kappa v_\theta}\), and the centered value \(y=m\) is the conjectured zero-temperature mean-field limit. Smooth changes of variables \(\lambda=y^{1/(2N)}\), \(\sigma=\sqrt y\) yield corresponding centered semicircle limits under the same normalization, with the variance multiplied by the square of the derivative at \(m\). This proves the Dirac concentration and the nontrivial width/profile asked for in [2, Problem 2(b)] for fixed finite \(N\). It is not a description of simultaneous \(d,N\to\infty\), nor of the unspecified formal infinite-depth gas.

The full arbitrary-\(\kappa\) equilibrium is uniquely characterized by (4), connected support, and the exact phase and mean. We do not give an explicit closed-form density for every intermediate temperature, the fluctuation CLT or microscopic edge laws of [2, Problem 2(c)]. These restrictions distinguish the solved questions from the rest of the broader problem.

## 2. Energy estimates, existence and large deviations

The logarithms in (3) have a useful exact combination with no signed singularity ambiguity. For \(M=\max(y,z)>0\), \(r=\min(y,z)/M<1\), let
\[
 D_\theta(y,z)=\frac{y^\theta-z^\theta}{y-z}
  =\theta\int_0^1[(1-t)z+ty]^{\theta-1}\,dt,\qquad
 l_\theta=\log D_\theta .
 \tag{9}
\]
For positive equal arguments use \(D_\theta(y,y)=\theta y^{\theta-1}\); for one zero argument the quotient is finite and positive. At \((0,0)\) set \(l_\theta=+\infty\). In particular \(D_\theta=M^{\theta-1} (1-r^\theta)/(1-r)\), where the last factor lies in \([\theta,1]\). The upper bound follows from \(r^\theta\ge r\) and the lower bound from concavity or the integral (9). Consequently
\[
 K_b=-\log|y-z|+(b-1)l_\theta(y,z)
 =-\chi\log M-\log(1-r)-a\log[(1-r^\theta)/(1-r)] .
 \tag{10}
\]
The last term is uniformly bounded for fixed \(b,\theta\). This proves that the pair kernel is continuous as an extended-valued function off and at the specified diagonal: at positive coinciding arguments the middle term tends to \(+\infty\), and at the origin the first term also does because \(\chi>0\). It gives the global lower bound
\[
 K_b(y,z)\ge -\chi\log(1+y)-\chi\log(1+z)-C_b .
 \tag{11}
\]
Thus \(H_b(y,z)=b(y+z)+K_b(y,z)\) is bounded below and
\[
 H_b(y,z)\ge c_b(y+z)-C'_b,\qquad c_b>0 .
 \tag{12}
\]
For fixed parameters its sublevel energies have bounded first moments, hence are tight. By lower semicontinuity of the pair energy (shift the bounded-below kernel by a constant and use Portmanteau for products of measures), the sublevel sets are compact in weak topology. A smooth probability density on e.g. \([1,2]\) has finite energy, so (4) has a finite-energy minimizer. Every finite-energy measure is atomless, including no atom at zero, because the pair kernel is infinite on the diagonal. It has finite first moment by (12).

We supply a direct proof of the LDP, especially because the coefficient \(a\) in (3) may be negative. Introduce the fixed probability reference measure \(\nu_b(dy)=c y^{\alpha-1}e^{-by}dy\) on the half-line. Replacing ordinary product measure by \(\nu_b^d\) transforms the unnormalized density (2), up to a constant, to
\[
 \exp\{-\sum_{i<j}H_b(y_i,y_j)\}.
 \tag{13}
\]
This follows because the \(b(y_i+y_j)\) terms sum to \((d-1)b\sum_i y_i\). In particular (12) bounds the unnormalized integral above by a finite exponential, and it is strictly positive by integration over separated configurations. The base reference has strictly positive continuous density on each positive compact interval.

Put \(H_{b,M}=\min(H_b,M)\) with \(M\) sufficiently large. The truncated kernel is bounded and continuous. For any configuration,
\[
 \sum_{i<j} H_b(y_i,y_j)
 \ge\frac{d^2}2\iint H_{b,M}\,dL_d^2-\frac{dM}2.
 \tag{14}
\]
The last term is the contribution of the \(d\) diagonal entries where \(H_{b,M}=M\). Thus for any weakly compact set \(F\) of measures the limsup of \(d^{-2}\log\) of its unnormalized probability is at most \(-\inf_F I_b\): first apply (14) for fixed \(M\), then increase \(M\) to infinity. Indeed the continuous truncated energies increase to the lower semicontinuous energy, and their infima on a compact set converge to its infimum (extract a subsequence of approximate minimizers and bound by each fixed earlier truncation). The same argument gives the upper bound on relative closed subsets of those compact sets.

For the lower bound, let \(\mu\) be any finite-energy measure and \(O\) an open neighborhood. It can be approximated weakly and in energy by bounded densities on positive compact intervals. Here are details that apply to the signed-coefficient case as well. First restrict \(\mu\) to \([\epsilon,A]\) and normalize. As \(\epsilon\downarrow0,A\uparrow\infty\) the mass tends to one, and the integrals of the bounded-below integrable \(H_b\) over these expanding product sets converge to its full integral. Choose a positive compact interval strictly away from zero containing this restriction and its small mollifications. On it \(l_\theta\) is continuous bounded, so (10) reduces the energy convergence under smoothing to that of the ordinary logarithmic kernel. For instance convolve with the uniform probability on \([-\delta,\delta]\). The averaged logarithmic kernel at a nonzero difference \(u\) tends to \(-\log|u|\), is uniformly bounded below on the compact difference range, and is bounded above by \(-\log|u|+C\): for \(|u|>4\delta\) the shift changes the distance by at most a factor two, and for \(|u|\le4\delta\) the expectation is at most \(-\log\delta+C\) because the scaled difference of two uniform variables has bounded density and the log singularity is integrable on bounded intervals. This proves the upper comparison with a fixed constant. Dominated convergence applies because the original atomless compact restriction has finite log energy. Small mollifications remain on a positive compact interval and have bounded density. This proves the approximation.

Choose such a bounded density \(\rho\) in \(O\) with energy as close as desired to \(I_b(\mu)\). Its density relative to \(\nu_b\) is bounded above by a constant \(C_\rho\), so integration with respect to \(\nu_b^d\) dominates \(C_\rho^{-d}\) times integration with respect to \(\rho^d\). For independent \(\rho\)-distributed samples, the empirical measures converge weakly in probability to \(\rho\), and the U-statistic \(d^{-2}\sum_{i<j}H_b(y_i,y_j)\) converges in probability to \(I_b(\rho)\). For the last assertion the bounded density on a positive compact makes the squared logarithmic singularity integrable and the other terms bounded, so the variance is \(O(1/d)\) by independence of disjoint index pairs and the \(O(d^3)\) overlapping pairs. The mean converges to the claimed value. The first assertion follows, for example, by ordinary LLN for a countable dense family of continuous functions on the compact interval. With \(\rho^d\) probability tending to one both \(L_d\in O\) and this U-statistic is at most \(I_b(\rho)+\epsilon\). Integrating (13) on that event yields a lower bound of exponent \(-I_b(\rho)-\epsilon\). Approximation and \(\epsilon\downarrow0\) give the open-set lower bound.

Finally (12) implies exponential tightness of these integrals at speed \(d^2\): on the event \(\int y\,dL_d>R\) the sum in (13) is at least \(c_b d(d-1)R-C'_b d(d-1)/2\). Since \(\nu_b^d\) is a probability, the unnormalized log bound tends to \(-\infty\) as \(R\uparrow\infty\) at speed \(d^2\). Taking a simple compact smooth density in the lower bound shows the total integral is at least \(\exp(-C d^2)\) for all sufficiently large \(d\). The sets \(\{\int y\le R\}\) are weakly compact, so combining upper bounds there with these tail estimates gives the full closed-set upper bound. The total normalization has log divided by \(d^2\) tending to \(-\inf I_b\) by upper and lower bounds. Normalizing proves the good-rate LDP in Theorem 1. This proof uses no determinantal structure and applies uniformly in the sense of each fixed parameter; no large-deviation interchange in temperature or depth is claimed.

## 3. Euler inequalities, compact support and uniqueness

For a finite-energy minimizer \(\mu\), define its potential
\[
 U(y)=by+\int K_b(y,z)\,d\mu(z),\qquad \ell=\int U\,d\mu.
 \tag{15}
\]
The lower bound (11), plus the finite first moment, ensures that the negative parts of the integrals pose no ambiguity. From the first variation of \(I_b((1-t)\mu+t\rho)\), \(U\ge\ell\) Lebesgue-almost everywhere on the positive half-line, and \(U=\ell\) \(\mu\)-almost everywhere. For precision, to obtain the first inequality, any positive-measure bounded subset bounded away from zero on which \(U<\ell-\delta\) would supply a normalized indicator-density \(\rho\) of finite energy and finite cross integral \(\int U\,d\rho\), contrary to the first variation. To obtain the second, one uses instead a normalized restriction of \(\mu\) to a subset of positive \(\mu\)-measure: these have finite pair and cross integrals by finite energy and the lower bound (11), so any such subset where \(U<\ell-\delta\) is impossible. The definition of \(\ell\) gives equality \(\mu\)-a.e. All variations are finite and the derivative at zero can be taken by expanding the two quadratic integrals.

The same lower bound and Fatou show that \(U\) is lower semicontinuous. As \(y\to\infty\),
\[
 U(y)\ge by-\chi\log(1+y)-\chi\int\log(1+z)d\mu(z)-C_b\longrightarrow+\infty .
\]
Equality \(\mu\)-a.e. implies that the support is bounded. Also \(U\le\ell\) on the support: every support point is a limit of points where equality holds, and lower semicontinuity gives this inequality. Together with the Lebesgue-a.e. lower inequality, it implies \(U=\ell\) Lebesgue-a.e. on every interval contained in the support. These conclusions avoid assuming in advance a smooth equilibrium density.

We now prove uniqueness, treating the negative coefficient explicitly. We use the elementary strict conditional positivity of the ordinary logarithmic energy on compact real sets: for a real signed measure \(\xi\) of total mass zero and finite log energies of its positive and negative constituent measures,
\[
 \iint-\log|y-z|\,d\xi(y)d\xi(z)\ge0
\]
with equality only for \(\xi=0\). One proof rescales the compact set to diameter at most one, then uses
\[
 -\log|y-z|=\int_0^\infty(e^{-t|y-z|}-e^{-t})\,dt/t
\]
as an improper integral. The kernel \(e^{-t|y-z|}\) is strictly positive definite: its Fourier transform is \(2t/(t^2+\omega^2)>0\), so its energy of a nonzero signed measure is strictly positive. Cross log energies of finite self-energy positive measures are finite by Cauchy–Schwarz for these kernels integrated over \(t\ge1\), with the subtracted constant and the remaining bounded small-\(t\) integrals harmless. Thus integration for zero total mass is justified by absolute finite component energies; strictness follows from any \(t>0\). This also proves the analogous result for the pushed-forward measures under \(y\mapsto y^\theta\).

If \(0<b\le1\), then \(a\ge0\), so (3) is a nonnegative combination of two such strictly conditionally positive kernels (one coefficient \(b>0\)). For two compactly supported finite-energy minimizers their difference has strictly positive \(K_b\)-energy unless they are equal, since both finite component self-energies are ensured by (3) (the logarithmic kernels are bounded below on compact sets). This proves strict convexity along their segment.

If \(b>1\), then (10) is instead the ordinary log kernel plus \(b-1>0\) times \(l_\theta=\log D_\theta\). We prove that the latter is conditionally positive in the sense needed. First assume the signed measure is supported in a positive compact interval; write \(y=e^x,z=e^{x'}\), with zero-mass signed pushforward \(\xi\) under the logarithm. Formula (9), using exponentials, yields
\[
 l_\theta(e^x,e^{x'})
 =\frac{\theta-1}2(x+x')+
 \log\frac{\sinh(\theta |x-x'|/2)}{\sinh(|x-x'|/2)}.
 \tag{16}
\]
The diagonal value is continuous and the affine part integrates to zero. For \(u=x-x'\), the classical product \(\sinh z/z=\prod_{j\ge1}(1+z^2/(\pi^2j^2))\) yields
\[
 \log\frac{\sinh(\theta |u|/2)}{\theta\sinh(|u|/2)}
 =\sum_{j\ge1}\left[\log(1+u^2/(2\pi j/\theta)^2)
                    -\log(1+u^2/(2\pi j)^2)\right].
 \tag{17}
\]
The sum converges uniformly on compact differences. Each summand equals
\[
 -2\int_0^\infty(1-\cos(\omega u))
 \frac{e^{-2\pi j\omega}-e^{-2\pi j\omega/\theta}}{\omega}\,d\omega
\]
by the elementary Laplace identity for \(\log(1+u^2/c^2)\) (differentiate in \(u\) and integrate starting at zero). Its weight is nonnegative since \(0<\theta<1\). Against \(\xi\otimes\xi\), the constant term vanishes and the cosine term gives \(|\widehat\xi(\omega)|^2\); each summand therefore contributes a nonnegative number. Interchange in each summand is legitimate on the compact support by its integrable exponential weight and the quadratic small-\(\omega\) cancellation of \(1-\cos\). Summing using uniform convergence in (17) proves conditional positivity of \(l_\theta\) away from zero.

For compact supports touching zero this extends by truncation for the particular signed differences of two finite-energy minimizers. To see all necessary cross integrals are finite, rescale their joint compact support to \([0,1]\) (scaling adds only a constant to \(l_\theta\)); from the bounds following (9),
\[
 \log\theta\le l_\theta(y,z)\le (1-\theta)(-\log\max(y,z))
 \le(1-\theta)(-\log|y-z|).
\]
Hence \(l_\theta\) is bounded below and its positive part dominated by a constant times the classical log kernel. Finite \(K_b\)-energy for \(b>1\) implies finite ordinary log self-energy since the other component is bounded below. The cross log energy is finite by the argument above, so all \(l_\theta\) cross/self integrals are absolutely finite. Truncate the two positive measures to \([\epsilon,1]\) and normalize them separately; their difference has zero mass, and each truncated integral converges to the full one by dominated convergence because no mass lies at zero. The conditional positivity result therefore passes to the limit. The ordinary log component already gives strict positivity for any nonzero signed difference. This proves strict convexity along the segment between possible minimizers at \(b>1\) as well.

For finite-energy distinct probability measures of compact support, the energy at their midpoint is \(\frac12(I_b(\mu)+I_b(\nu))-\frac18\iint K_b\,d(\mu-\nu)^2\); the affine external term cancels. The just-established strict conditional positivity contradicts two distinct minimizers. Thus \(\mu_b\) is unique for every \(b\). Together with the LDP and goodness this also implies empirical convergence in probability: every closed set separated from the minimizer has strictly positive rate infimum by compactness of sublevels.

## 4. One interval, and why the wall is attained for \(b\le1\)

We first show the support is connected, including the signed-coefficient range. The function \(l_\theta\) is jointly convex in its two positive scalar arguments: in (9) each positive power with negative exponent \(\theta-1\) of a positive affine function is log-convex, and integration preserves log-convexity by Hölder's inequality. In fact \(l_\theta\) is strictly convex in either argument separately at positive arguments: for distinct \(y_1,y_2\), fixed \(z\ge0\), strict log-convexity of \([(1-t)z+ty]^{\theta-1}\) in \(y\) for every \(t\in(0,1)\), followed by Hölder, is strict after integration (both integrals finite for positive \(y\) and \(z\ge0\)). On sets bounded away from \(y=0\) and with \(z\) ranging over a compact nonnegative interval, \(l_\theta\) is smooth in \(y\); this is immediate for \(z\) near zero from the quotient, and for \(z>0\) near \(y\) from (9). Its derivatives of each fixed order are bounded uniformly on such sets. The convexity extends to the boundary values by limits. It is also nonincreasing in each argument by (9).

If \(b>1\), write the equilibrium potential
\[
 U(y)=V_{\rm eff}(y)-\int\log|y-z|\,d\mu_b(z),\qquad
 V_{\rm eff}(y)=by+(b-1)\int l_\theta(y,z)\,d\mu_b(z).
 \tag{18}
\]
At any open gap between positive endpoints of the support, \(V_{\rm eff}\) is convex in \(y\) and the ordinary log potential with a minus sign is strictly convex there, since \(-\partial_y^2\log|y-z|=1/(y-z)^2>0\) for every \(z\) outside the gap. Thus \(U\) is strictly convex in that gap. If \(b\le1\), instead use the variable \(x=\log y\). For any \(z\ge0\) and \(c>0\), the function \(-\log|e^{cx}-z^c|\) is convex away from \(e^x=z\): its second derivative is \(c^2 e^{cx}z^c/(e^{cx}-z^c)^2\ge0\) (at \(z=0\) the function is affine). Both coefficients in (3) are nonnegative; the external \(be^x\) is strictly convex. So \(U(e^x)\) is strictly convex in a gap in log coordinate.

To complete the support argument, suppose \((A,B)\) is a bounded open gap with \(A,B\) in the support, \(A<B\). Since the measure is atomless, if \(A=0\) and \((0,B)\) contains no support points then 0 would be isolated in the support, impossible. Thus both endpoints are positive. At both the potential is \(\le\ell\) by §3 and is finite because the negative parts have a lower bound. Approaching the left endpoint from inside the gap, each contribution of \(-\log|y-z|\) from \(z\le A\) converges monotonically to its endpoint value, while contributions from \(z\ge B\) remain bounded continuous. The same is true with \(y^\theta,z^\theta\) in the \(b\le1\) case; in the other case the correction \(l_\theta\) is smooth in a neighborhood of the positive endpoint and bounded uniformly for \(z\) in the compact support. Thus the potential tends to its endpoint value within the gap. The analogous argument holds from the right endpoint. Strict convexity (ordinary or logarithmic coordinate) now implies \(U<\ell\) at every interior gap point, contradicting its Lebesgue-a.e. lower inequality. No such gap exists; compact atomless nontrivial support is therefore a nondegenerate closed interval \([L_b,R_b]\).

If \(b\le1\) and \(L_b>0\), translate \(\mu_b\) left by any sufficiently small positive \(\delta<L_b\). Ordinary pair distances are unchanged; the transformed differences \(|(y-\delta)^\theta-(z-\delta)^\theta|\) are at least their previous values, by the monotonic decrease of the derivative of the concave power \(y^\theta\). With \(a\ge0\) this cannot increase the pair energy in (3), while the external energy strictly decreases by \(b\delta\). The measure remains on the positive line and retains finite energy. This contradicts optimality. Consequently \(L_b=0\) for every \(0<b\le1\). This includes \(b=1\), where the first log coefficient is zero.

## 5. Exact detachment when \(b>1\)

The reverse direction needs more than the convexity argument: the attractive divided-difference correction can make an interior support favorable, and we prove it always does for \(N\ge2\). Suppose to the contrary that \(\mu_b\) has interval support \([0,R]\) with \(R>0\). The effective external potential \(V=V_{\rm eff}\) from (18) is smooth on positive compact intervals. Its derivative has a negative low-coordinate singularity:
\[
 V'(y)\le b-c\,y^{\theta-1},\qquad 0<y<y_0
 \tag{19}
\]
for some \(c,y_0>0\). Indeed \(\partial_y l_\theta\le0\) by (9); choose a positive interval \([s,t]\subset(0,R]\) of positive \(\mu_b\)-mass (the measure has no atom at zero). For \(0<y<s/2\) and \(z\in[s,t]\),
\[
 \partial_y l_\theta(y,z)=
 -\theta y^{\theta-1}/(z^\theta-y^\theta)+1/(z-y)
 \le-\theta t^{-\theta}y^{\theta-1}+2/s .
\]
For sufficiently small \(y\) this is at most \(-c' y^{\theta-1}\); multiplying by \(b-1\) and the positive interval mass proves (19). Moreover \(V'\le b\) everywhere positive.

By §3, on \((0,R)\) we have the Lebesgue-a.e. identity
\[
 L(x):=\int\log|x-z|\,d\mu_b(z)=V(x)-\ell .
 \tag{20}
\]
We next derive an endpoint test valid under exactly this a.e. equality, without assuming a priori a density or a regular edge. Fix any \(\epsilon\in(0,R)\) and take
\[
 f_\epsilon(x)=\sqrt{\frac{R-x}{x-\epsilon}},\qquad \epsilon<x<R .
\]
This nonnegative test is integrable and vanishes at \(R\), with its sole inverse-square-root singularity at \(\epsilon\). We claim
\[
 \int_\epsilon^R V'(x) f_\epsilon(x)\,dx\ \ge-\pi .
 \tag{21}
\]
To prove it, regularize \(L\) by
\[
 L_t(x)=\int\tfrac12\log((x-z)^2+t^2)\,d\mu_b(z),\quad t>0 .
\]
It is differentiable with \(L_t'(x)=\int\Re(1/(x-z+it))\,d\mu_b(z)\), a bounded kernel for fixed \(t\). For \(\zeta\) off \([\epsilon,R]\) the elementary arcsine Cauchy transform gives
\[
 \int_\epsilon^R \frac{f_\epsilon(x)}{x-\zeta}\,dx
 =\pi\left(\sqrt{\frac{\zeta-R}{\zeta-\epsilon}}-1\right).
 \tag{22}
\]
One can verify it by writing \(f_\epsilon=(R-x)/\sqrt{(R-x)(x-\epsilon)}\), splitting \(R-x=(R-\zeta)-(x-\zeta)\), and using the standard substitution \(x=(R+\epsilon)/2+(R-\epsilon)\cos u/2\) for the remaining arcsine transform \(\int (x-\zeta)^{-1}/\sqrt{(R-x)(x-\epsilon)}dx=-\pi/\sqrt{(\zeta-R)(\zeta-\epsilon)}\), with the branch behaving as \(\zeta\) at infinity. In (22) the branch tends to one at infinity and is the principal square root on either nonreal half-plane, because \((\zeta-R)/(\zeta-\epsilon)=1-(R-\epsilon)/(\zeta-\epsilon)\) has imaginary part of the same sign as \(\Im\zeta\). Its real part is therefore nonnegative. Evaluating at \(\zeta=z-it\) gives a real part at least \(-\pi\) for every real \(z\). By Fubini (the regularized derivative kernel is bounded and the test integrable),
\[
 \int_\epsilon^R L_t'(x) f_\epsilon(x)\,dx\ge-\pi .
 \tag{23}
\]

We carefully pass to \(t\downarrow0\) in (23); this matters because the support endpoints were not assumed regular. On \([\epsilon,R]\), \(L_t\) is uniformly bounded above for \(0<t\le1\) since \(z\) lies in the compact support, and it is bounded below Lebesgue-a.e. by \(L(x)=V(x)-\ell\), itself bounded on this positive compact interval. Also \(L_t(x)\downarrow L(x)\) a.e. by the monotone integral limit of the logarithms, using the finite upper bound. At the interior point \(\epsilon\) and on a small closed neighborhood contained in \((0,R)\), the derivatives \(L_t'\) are bounded uniformly for \(t\downarrow0\), and \(L_t(\epsilon)\to V(\epsilon)-\ell\). Here is an elementary justification. \(L\) as a function on the whole real line is locally integrable (the log singularity has uniformly locally integrable absolute value for \(z\) in a compact set) and grows no faster than \(C+\log(1+|x|)\) at infinity. Its Poisson smoothing is precisely \(L_t=P_t*L\), \(P_t(x)=t/(\pi(t^2+x^2))\), by Fubini against the logarithm and the standard half-plane Poisson integral of \(\log|x-z|\) (equal to \(\log|x-z+it|\); alternatively differentiate in \(x\) and check the value at \(x=z\) by scaling). Near \(\epsilon\), \(L\) agrees a.e. with smooth \(V-\ell\) by (20). Use a smooth cutoff equal to one on a neighborhood of \(\epsilon\) supported strictly inside \((0,R)\). The Poisson smoothing of the cutoff smooth function has uniformly bounded derivative by convolving its bounded ordinary derivative. The residual is zero on that neighborhood, and its Poisson convolution and derivative there tend uniformly to zero by positive distance from its support, local integrability and logarithmic growth: for \(|x-y|\) bounded away from zero the kernels \(P_t(x-y)\), \(\partial_xP_t(x-y)\) are \(O(t)(1+|y|)^{-2}\) and \(O(t)(1+|y|)^{-3}\) after adjusting the constant for that fixed distance. This proves the claimed local bounds and convergence at \(\epsilon\).

Integrate the left side of (23) by parts, subtracting \(L_t(\epsilon)\) to remove the singular value at \(\epsilon\):
\[
 \int_\epsilon^R L_t' f_\epsilon
 =-\int_\epsilon^R (L_t(x)-L_t(\epsilon)) f_\epsilon'(x)\,dx .
\]
The boundary term at \(\epsilon\) vanishes by the local uniform Lipschitz bound and \(f_\epsilon=O((x-\epsilon)^{-1/2})\); the one at \(R\) vanishes because \(f_\epsilon(R)=0\) for each \(t\). Near \(\epsilon\) the integrand is uniformly bounded by \(C(x-\epsilon)^{-1/2}\); near \(R\) by \(C(R-x)^{-1/2}\) a.e. using the preceding a.e. upper/lower bounds. Both are integrable. Dominated convergence using (20) gives \(-\int (V(x)-V(\epsilon))f_\epsilon'(x)dx=\int V'f_\epsilon\), establishing (21). The last integration by parts is ordinary since \(V\) is smooth on \([\epsilon,R]\). Thus (21) holds for every fixed positive \(\epsilon\), with the lower bound independent of it.

But by (19) and \(V'\le b\),
\[
 \int_\epsilon^R V'f_\epsilon
 \le b\int_\epsilon^R f_\epsilon
       -c\int_{2\epsilon}^{\min(y_0,R/2)}
             x^{\theta-1}\sqrt{\frac{R-x}{x-\epsilon}}\,dx .
\]
The first integral is \(\pi(R-\epsilon)/2\), hence bounded. The second is bounded below by a positive constant times \(\int_{2\epsilon}^{\min(y_0,R/2)} x^{\theta-3/2}\,dx\), which diverges when \(\epsilon\downarrow0\) for every \(\theta\le1/2\), including the logarithmic divergence at \(N=2\). This contradicts (21). Therefore \(L_b>0\) whenever \(b>1\). Together with §4 this proves the exact threshold (5). The proof did not use a guessed hard-edge power law or assume that an existing log-gas endpoint formula remains valid with a singular effective potential.

## 6. Exact mean and two known distributions

Scaling both arguments in (3) by \(t>0\) adds \(-\chi\log t\) to the pair kernel. If \(m_b=\int y\,d\mu_b\), the energy of its dilation is
\(bt m_b+\frac12\iint K_b\,d\mu_b^2-\frac{\chi}{2}\log t\).
This finite smooth function has minimum at \(t=1\), since all \(t>0\) are allowed. Differentiating at one gives \(b m_b=\chi/2\), exactly (6).

For \(b=1\), \(a=0\), (4) is exactly \(\int y\,d\mu-\frac12\iint\log|y-z|d\mu^2\). Its unique probability equilibrium is the Marchenko–Pastur law with support \([0,2]\), i.e. half the usual square-Wishart limit. For example the usual density of the unit-mean square Marchenko–Pastur law is \((2\pi)^{-1}\sqrt{(4-x)/x}\) on \((0,4)\), and its equilibrium for potential \(x\) and full pair log coefficient one scales by \(1/2\) to the stated functional. This uses the classical square-Wishart equilibrium; it can equivalently be checked by its Stieltjes transform and the Euler equations. Its mean \(1/2\) also agrees with (6).

For \(b=1/2\), \(a=1/2\), (4) is one half of the ordinary Laguerre Muttalib–Borodin equilibrium energy for parameter \(\theta\), with linear potential \(y\). Multiplying an energy by a positive constant does not change its minimizer. The standard Laguerre Muttalib–Borodin model has pair factors \(|y_i-y_j||y_i^\theta-y_j^\theta|\) and potential \(e^{-d y_i}\) after scaling its original weights. Forrester–Wang [4, Proposition 1.3, Proposition 3.1 and §4.1] give the equilibrium after the transform \(Z=(y/\theta)^\theta\) as the Fuss–Catalan law of parameter \(\theta\), with moments
\[
 \int Z^k=\frac1{\theta k+1}\binom{(1+\theta)k}{k}
\]
and the usual right endpoint \((1+\theta)^{1+\theta}/\theta^\theta\). Their Proposition 1.3 explicitly covers all positive real \(\theta\), including our reciprocal integers; the earlier limited parameter range in Prop.3.1 is superseded by their full result or its credited precursor. The classical density has positive support all the way to zero. Uniqueness from §3 identifies it with our \(b=1/2\) slice after the stated transformation, notwithstanding the different one-body power and pair-strength normalization in finite-width ensembles. In particular the measure of layer square \(\lambda^2=y^\theta\) is the scaled law \(\theta^\theta Z\). Its moment \(\int y =\theta\int Z^N=\theta(1+N)/2=(1+\theta)/2\) is another check of the exact normalization at \(\kappa=1\). The density assertion is an application of the existing classical law, not an assertion that our finite-width ensemble is itself determinantal.

## 7. Zero-temperature concentration and uniform support shrinkage

In this section \(b\to\infty\), with fixed \(\theta=1/N\). From (10) the rescaled energy is
\[
 \frac{I_b(\mu)}b= \int y\,d\mu
 +\frac12(1-1/b)\iint l_\theta(y,z)d\mu^2
 -\frac{1}{2b}\iint\log|y-z|d\mu^2 .
 \tag{24}
\]
Its limit functional is \(F(\mu)=\int y\,d\mu+\frac12\iint l_\theta d\mu^2\). This statement will now be justified at minimizers rather than assumed at a collapsing distribution.

The exact mean (6) is bounded, and tends to \(m=(1-\theta)/2>0\), so the minimizing measures are tight as \(b\to\infty\). Upper bounds for (24) approaching \(F(\delta_m)=m+\frac12\log(\theta m^{\theta-1})\) are obtained by taking the uniform probability on an interval of width \(b^{-1/2}\) centered at \(m\) for sufficiently large \(b\). The divided-difference term is continuous there, and the ordinary negative-log energy is \(O(\log b)\), hence negligible after division by \(b\). Conversely for any weak limit \(\mu\) of \(\mu_b\), the negative part of the last term is \(O(1/b)\) by the uniform first moment, since \(\log^+|y-z|\le\log(1+y)+\log(1+z)\). The kernel \(l_\theta\) is lower semicontinuous extended at \((0,0)\), and its negative part is bounded by \(C+(1-\theta)(\log(1+y)+\log(1+z))\) from the bounds following (9); these logarithmic tails are uniformly integrable under the uniform first moments. Hence Portmanteau, after truncating the tails of this negative part, gives \(\liminf I_b(\mu_b)/b\ge F(\mu)\), together with lower semicontinuity of the first moment. The coefficient \(1-1/b\to1\) causes no difficulty: if the positive parts tend to infinity the liminf bound is automatic, and otherwise use boundedness along a subsequence attaining the finite liminf. All pair measures converge weakly as products.

For any probability with finite first moment \(\bar y\), joint convexity of \(l_\theta\) from §4 gives
\[
 F(\mu)\ge \bar y+\tfrac12 l_\theta(\bar y,\bar y)
 =\bar y+\tfrac12\log(\theta\bar y^{\theta-1}).
 \tag{25}
\]
Jensen is applicable to the convex extended kernel, with the integrable logarithmic negative part controlled above. If \(\bar y=0\), then \(\mu=\delta_0\) and \(F=+\infty\). For \(\bar y>0\) equality in (25) requires a point mass: convexity is strict in \(y\) separately for fixed \(z>0\), so applying Jensen first in \(y\) gives strictness for any nonpoint mass (there is positive measure on \(z>0\)), unless the energy is already infinite. The scalar right side is uniquely minimized at \(\bar y=m\) by differentiation \(1-(1-\theta)/(2\bar y)=0\) and the strict convexity in positive \(\bar y\); it grows at both zero and infinity. Thus \(F\) has the unique minimizer \(\delta_m\). The preceding liminf and trial upper bounds prove \(\mu_b\Rightarrow\delta_m\) and \(I_b(\mu_b)/b\to F(\delta_m)\). This is precisely the quadratic-energy Dirac prediction of [5, §8.3] and [2, Problem 2(b)], realized as the iterated large-width then zero-temperature limit for the stated Gibbs law. The finite-width deterministic equilibrium result in [5] is prior; this proves the distinct mean-field limit.

We also need a genuinely uniform shrinkage result on the whole support before Taylor expanding. First the support is contained in a common interval \([0,R_*]\) for all sufficiently large \(b\). Indeed \(\ell_b=\int U_b d\mu_b =2I_b(\mu_b)-b m_b\), so \(\ell_b/b\) is bounded and tends to
\(m+l_\theta(m,m)\). From (18) and the lower bounds on \(l_\theta\), \(-\log|y-z|\) used above, and the bounded means, \(U_b(y)/b\ge y-C\log(1+y)-C'\) uniformly for \(b\ge2\). Since \(U_b\le\ell_b\) on the support, the common upper bound follows.

Now for any sequence \(y_b\) in these supports with \(y_b\to y_*\in[0,R_*]\), use
\[
 U_b(y_b)/b
 =y_b+(1-1/b)\int l_\theta(y_b,z)d\mu_b(z)
          -b^{-1}\int\log|y_b-z|d\mu_b(z)\le\ell_b/b .
\]
The last term is bounded below by \(-C/b\) on the common compact interval, and \(l_\theta\) is bounded below there and lower semicontinuous. Portmanteau for \(\delta_{y_b}\otimes\mu_b\) and the convergence \(\mu_b\Rightarrow\delta_m\) give
\[
 y_*+l_\theta(y_*,m)\le m+l_\theta(m,m).
 \tag{26}
\]
The function \(y\mapsto y+l_\theta(y,m)\) is strictly convex on positive arguments by §4 and continuous down to \(y=0\) for \(m>0\); its derivative at \(m\) is \(1+(\theta-1)/(2m)=0\), either by symmetry and homogeneity of \(D_\theta\), or by differentiating (9). Strict convexity shows \(m\) is its unique minimizer on \([0,\infty)\) (continuity and strict convexity also exclude equality at the boundary zero). Thus \(y_*=m\). Compactness proves uniform support shrinkage:
\[
 \sup_{y\in\operatorname{supp}\mu_b}|y-m|\to0 .
 \tag{27}
\]
This is stronger than weak Dirac convergence and will control a uniform Taylor remainder over the full support.

## 8. Exact zero-temperature rescaled profile

Let \(\nu_b\) be the probability law of \(X=\sqrt b(y-m)\) for \(y\sim\mu_b\). Its mean is exactly
\[
 \bar X_b=\sqrt b(m_b-m)=\theta/(2\sqrt b).
 \tag{28}
\]
On a neighborhood of \((m,m)\) the smooth symmetric function \(l=l_\theta\) has first derivatives \(l_1=l_2=(\theta-1)/(2m)=-1\). Let \(A=l_{11}(m,m)=l_{22}(m,m)\), \(B=l_{12}(m,m)\). From the integral (9), its first and second derivatives are obtained by integrating \(t,t^2,t(1-t)\), whose integrals are \(1/2,1/3,1/6\). In particular
\[
 A=\frac{(1-\theta)(2-\theta)}{3m^2}
       -\frac{(1-\theta)^2}{4m^2}
  =\frac{(1-\theta)(5-\theta)}{12m^2}>0,
 \quad
 B=\frac{(1-\theta)(2-\theta)}{6m^2}
       -\frac{(1-\theta)^2}{4m^2}
  =\frac{(1-\theta)(1+\theta)}{12m^2}>0.
 \tag{29}
\]
Write \(l_0=\log(\theta m^{\theta-1})\). On the shrinking support (27), second-order Taylor expansion has remainder bounded in absolute value by
\(\varepsilon_b((y-m)^2+(z-m)^2)\), where \(\varepsilon_b\to0\) by uniform continuity of the second derivatives near \((m,m)\). This bound requires only support shrinkage, not an assumed width rate. Substitute \(y=m+x/\sqrt b\) into the unscaled energy (4) and (10), and subtract
\[
 C_b=b m+\frac{b-1}{2}l_0+\frac14\log b .
\]
The log-distance term yields the additive \(\frac14\log b\) since \(\log|y-z|=\log|x-x'|-\frac12\log b\). The large linear terms cancel because \(l_1=-1\). The resulting exact expansion with controlled remainder is
\[
 \begin{split}
 I_b(\mu_b)-C_b
 &=\frac{\bar X_b}{\sqrt b}
  +\frac{1-1/b}{2}\left(A\int x^2d\nu_b+B\bar X_b^2\right)\\
 &\hspace{4mm}-\frac12\iint\log|x-x'|d\nu_b(x)d\nu_b(x')
   +O\left(\varepsilon_b\int x^2d\nu_b\right).
 \end{split}
 \tag{30}
\]
For any fixed compactly supported probability \(\nu\) on the real line with finite log energy, the same expansion holds for the trial measure \(y=m+x/\sqrt b\) at sufficiently large \(b\), with its own fixed mean and a remainder \(o(1)\). Such trial measures lie on the positive line. Thus their centered energies converge to
\[
 J(\nu)=\frac A2\int x^2d\nu+\frac B2\left(\int x\,d\nu\right)^2
            -\frac12\iint\log|x-x'|d\nu^2.
 \tag{31}
\]

The variances of \(\nu_b\) are bounded: for large \(b\) the coefficient of the second moment in the lower bound in (30) is at least \(A/4\), since \(\varepsilon_b\to0\). The positive log growth satisfies \(\log^+|x-x'|\le\epsilon(x^2+(x')^2)+C_\epsilon\). Absorb it into that quadratic lower bound by taking \(\epsilon\) small enough, and use (28), together with a fixed smooth compact trial measure in (31), to conclude \(\sup_b\int x^2d\nu_b<\infty\). It follows that \(\nu_b\) is tight, that along weak subsequences its first moments converge to zero by uniform integrability, and that the positive part of the logarithmic kernel has uniformly integrable tails in product measures (it grows only logarithmically compared with the quadratic moment). On compact pairs the kernel \(\log^+|x-x'|\) is continuous bounded, so its integral converges along weak subsequences by the same tail estimate. The negative part \(\log^-|x-x'|\) is nonnegative lsc with its natural infinite diagonal, hence lower semicontinuous by Portmanteau. Together with the quadratic term this proves
\[
 \liminf_b[I_b(\mu_b)-C_b]\ge J(\nu)
\]
for every weak subsequential limit \(\nu\), with the Taylor error vanishing due to the bounded moments. In fact the inequality retains any excess in the liminf of the second moments with coefficient \(A/2>0\), by taking a subsequence where that liminf is achieved and keeping the moment term separate. The upper bound from any fixed compact finite-energy trial measure is \(\limsup[I_b(\mu_b)-C_b]\le J(\nu_{\rm trial})\).

The functional \(\frac A2\int x^2-\frac12\iint\log|x-x'|\) is the classical quadratic log-gas functional, with unique minimizer the centered semicircle law of variance \(1/(2A)\). The normalization follows, for instance, from its Stieltjes transform: a centered semicircle of variance \(v\) has principal-value field \(x/(2v)\) on its support, and the Euler derivative requires \(A x=x/(2v)\). Its support is \([-2\sqrt v,2\sqrt v]\), and the external-minus-log potential increases outside this support on both sides (use the real Stieltjes transform there), which verifies the equilibrium inequalities. Strict uniqueness also follows from the classical strict positivity argument of §3 combined with tightness, or from the standard quadratic equilibrium theorem. The additional term \(B(\int x)^2/2\) in (31) is nonnegative and vanishes at the centered semicircle. Hence the same law uniquely minimizes (31). It is compactly supported with finite energy, so it is an available recovery trial for (30).

All weak subsequential limits of \(\nu_b\) are therefore this semicircle, and the centered energies converge to its \(J\)-value. The excess-second-moment lower bound just described shows that second moments also converge: if a subsequence had second moments converging to some strictly larger value (boundedness gives a further convergent subsequence), the energy lower bound would be strictly above the minimum, contradiction; weak lower semicontinuity rules out a smaller value. By (29),
\[
 v_\theta=\frac1{2A}
 =\frac{6m^2}{(1-\theta)(5-\theta)}
 =\frac{3(1-\theta)}{2(5-\theta)}.
\]
This proves (8) and the precise positive RMS width. For any smooth change of coordinate \(g(y)\) near the limiting positive \(m\), uniform support shrinkage implies \(\sqrt b(g(y)-g(m))=g'(m)X+o(1)|X|\) uniformly on support, by continuity of the derivative. Bounded second moments control the error in \(L^2\), proving the corresponding weak and second-moment limits for the actual layer and end-to-end singular values, with the stated derivative factor.

## 9. Scope and references

The primary new results are the all-temperature equilibrium existence/uniqueness and connected support with the precise threshold \(1/2\), justified despite the signed coefficient in (3), and the fixed finite depth low-temperature law including its exact width and rescaled shape. The LDP proof handles the nonstandard two-body singularity directly, and the divided-difference positivity and endpoint test avoid importing determinantal theory beyond its proper scope. The known equal-weight Muttalib–Borodin law and the ordinary log-gas distributions are explicitly credited, not asserted as new. In particular we do not extend their microscopic kernel results to the unequal or signed coefficients in (3). The source asks additional questions about all-temperature density formulas, the fixed-\(\kappa\) CLT and microscopic universality, and the large-depth/infinite-depth regime; these remain outside this paper.

[1] Govind Menon, *The geometry of the deep linear network*, arXiv:2411.09004v1 (2024), actual §14.3, Eqs. (12.12),(14.6)–(14.11), Theorem 10 Eq. (6.2), and metric formula §7.2, https://arxiv.org/html/2411.09004v1 . The Riemannian metric, entropy and source Langevin formulation are fully prior.

[2] garry-gum, *Two open problems from Menon, "The geometry of the deep linear network"*, Math-for-AI-Safety/MAIS issue 32, August 31, 2026, actual Problem 2(a)–(c), https://github.com/Math-for-AI-Safety/MAIS/issues/32 . The explicit gas (1), \(\beta=d\) regime, hard-edge vs detachment question, zero-temperature conjecture and volume sign issue are credited. The issue was still open and unscreened at the January 1, 2027 inspection. Our theorem directly concerns this specified law.

[3] Classical square Wishart/Marchenko–Pastur and quadratic semicircle equilibrium laws, standard references in logarithmic potential theory and random matrix theory; these are only imported or Stieltjes-transform verified as stated. The Laplace representation of \(-\log|y-z|\), classical \(\sinh\) product, and arcsine Cauchy transform used above are elementary classical tools.

[4] Peter J. Forrester and Dong Wang, *Muttalib–Borodin ensembles in random matrix theory — realisations and correlation functions*, arXiv:1502.07147, actual Proposition 1.3, Proposition 3.1, Eqs. (3.1),(4.7), §4.1, https://arxiv.org/pdf/1502.07147 . Their classical Laguerre global-density theorem and the credited Claeys–Romano/Forrester–Liu antecedents are the source of the exact \(\kappa=1\) slice, with no priority claim for the Fuss–Catalan law.

[5] A. Chen, T. Kotwal, G. Menon, *Entropic regularization in the Deep Linear Network*, arXiv:2512.06137v1 (2025), actual Theorem 1.2 and §8.3 (Eqs. (8.2)–(8.6)), https://arxiv.org/html/2512.06137v1#S8.SS3 . Their finite-dimensional deterministic equilibrium is prior; the stated formal mean-field Dirac conjecture and fluctuation question in §8.3 are distinct from the finite-positive-temperature gas. Our quadratic-energy iterated limit verifies the specific Dirac prediction in the gas formulation, and gives the rescaled profile.

Current targeted prior checks directly retrieved these sources and classical Muttalib–Borodin theory, not a matching unequal/signed coefficient gas phase result. Fresh current targeted searches, raw WRS 14,045 and AIRR 5,212 full-record checks found no matching unequal/signed-coefficient detachment theorem or low-temperature semicircular profile. The latest untruncated own repository tree at 4158c116 (87,505 paths) had no matching normalized Menon singular-value gas, detachment or temperature aliases. Two independent complete cold reviews reconstructed the signed log-divided-difference positivity, LDP, Euler potential gap argument, arcsine regularized boundary test including its Poisson cutoff and dominated integration by parts, exact mean scaling, imported Muttalib–Borodin law normalization, and the zero-temperature support collapse, Taylor Hessian and semicircle variance. No first-priority claim beyond these scoped checks or microscopic fluctuation/universality claim is made.
