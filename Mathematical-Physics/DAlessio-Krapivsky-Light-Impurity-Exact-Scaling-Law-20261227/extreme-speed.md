# Extreme displacement forces a Gaussian speed law: exact Robin first-pole companion

AI-assisted research manuscript, 27 December 2026; two independent internal mathematical audits passed. Priority provisional. Companion to DAlessio-Krapivsky-Light-Impurity-HardSphere-Scaled-Law-AllDimension-Exact-Radial-Tails-Bernoulli-Moments-Strict-Conditional-Speed-Ordering-Review-20261227.md (14854B SHA256 ff5ec3caee5d6ad3ca0b2047059c89f3ab5e0773d2a946bc6d1b4fe84d06b65b). No public edits; no additional named problem count.

Source D'Alessio–Krapivsky arXiv:1009.3814v2 §VII.C–D Eq89/98 and §VIII Eq126, https://arxiv.org/pdf/1009.3814, exact joint hard-sphere scaling distribution. Parent proves original source tail ansatz and strict positive all-real mixed-moment conjecture from this transform. Here derive exact conditional speed at extreme displacement as a further consequence of the same scaling law, not claim it was separately conjectured. Related classical gamma hyperbolic distributions, Gaussian variance mixtures and Bessel bridge integral credited in parent (Harkness–Harkness1968, Pitman–Yor1982/2003, etc.). Dirichlet–Robin interval spectrum and Hadamard product are standard; no novelty for these. Prior direct author/source/conditional velocity-displacement large tail searches also checked earlier source arXiv1007.4589v2 (related preliminary abstract), no exact conditional limit identified. This is provisional priority, not settled. Pure mathematical scaling law, no microscopic kinetic convergence or actual gas measurement claim.

## 1. Statement and precise conditioning

For fixed d≥1, source variables \(R=|X|,V\) satisfy
\[
E[e^{i\xi\cdot X-zV}]
  =(\cosh s+z\sinh s/s)^{-d},\quad s=|\xi|/\sqrt d,\quad z\ge0.
\]
Parent establishes V~Gamma(d,1), the conditional law of X given V=v as Gaussian variance mixture with mixing time \(T_v\ge H_1\sim\mathrm{Gamma}(d,\text{rate }\pi^2 d)\). In particular its vector density
\[
p_v(x)=E[(4\pi T_v)^{-d/2}e^{-|x|^2/(4T_v)}]
\]
is strictly positive continuous in x, uniformly bounded for all v≥0 by C_d E[H_1^{-d/2}]<∞. Therefore the regular conditional law of V given R=r has a concrete version for every r>0: density proportional to \(v^{d-1}e^{-v}p_v(re_1)\) in v≥0 (common sphere and r-factors cancel). This version has finite exponential speed moments of every order less than 1. All statements below at R=r refer to it, not to undefined conditioning on null event.

Put
\[
b_d=\frac{2\sqrt d}{\pi},\qquad \sigma_d^2=\frac{16\sqrt d}{\pi^3},\qquad a_d=\frac{\pi\sqrt d}{2}.
\]
As r→∞,
\[
\boxed{\mathcal L\left(\frac{V-b_d r}{\sqrt r}\mid R=r\right)
 \Rightarrow N(0,\sigma_d^2),}
\]
and the same limit holds conditioning on R>r. All absolute and signed polynomial moments of the standardized speed converge to the corresponding Gaussian moments. In particular conditional V/r→b_d in probability, conditional expectation is b_d r+o(\sqrt r), conditional variance is \(\sigma_d^2 r+o(r)\); no constant-order conditional mean correction claimed.

Moreover under R>r the excess R−r converges jointly with this standardized speed to independent Exp(rate a_d) and \(N(0,\sigma_d²)\) variables. This is a transparent mechanism for the speed/displacement correlation at the extreme tail.

## 2. Laplace tilt and Robin eigenvalue product

For any real z in a small fixed interval [-delta,delta] with 0<delta<1, define finite tilted measure of X by \(\mu_z(dx)=E[e^{-zV}1_{\{X\in dx\}}]\), total mass \((1+z)^{-d}\). Its Fourier transform is still
\[
\widehat\mu_z(\xi)=(\cosh s+z\sinh s/s)^{-d}.
\]
Indeed both sides analytic in z on the half-plane Re z>−1 for fixed real s: left dominated by Gamma speed, right nonzero denominator since potential zero corresponds to -s coth s≤−1 (s≥0), with limiting −1 at s=0. Identity theorem extends source z≥0 equality. This use of negative z remains in a strictly integrable domain.

Consider the self-adjoint interval Sturm–Liouville problem \(-u''=\lambda u\), \(u(0)=0\), \(u'(1)+z u(1)=0\). The quadratic form is \(\int_0^1|u'|²+z|u(1)|²>0\) for z>-1 by \(|u(1)|²≤\int|u'|²\). The only roots of its determinant \(x\cos x+z\sin x=0\), excluding spurious x=0 (because the normalized entire determinant at 0 is 1+z), are ±x_m(z) with squared eigenvalues strictly positive and simple. More explicitly \(z=-x\cot x\) on each interval (mπ,(m+1)π); derivative \((x-\sin x\cos x)/\sin² x>0\) for x>0, full real range for m≥1, and lower endpoint −1 for m=0. Hence exactly one positive root in each interval and all roots vary continuously (analytically near any fixed z) by strict derivative. At z=0, \(x_m(0)=(m+1/2)\pi\).

The entire function of s²
\[
g_z(s)=\cosh s+z\sinh s/s
\]
has order at most 1/2 in variable s², zeros exactly −x_m(z)² in that variable by the self-adjoint boundary-value equation (for complex potential roots the corresponding nonzero solution would contradict self-adjoint real spectrum), with simple multiplicities, and value 1+z at zero. Hadamard genus-zero factorization gives
\[
g_z(s)=(1+z)\prod_{m=0}^\infty(1+s²/x_m(z)^2).
\]
There is no residual nonconstant exponential factor because order strictly below one; summability follows from x_m>mπ. This is the standard spectral product, stated here to establish numerical constants and all small real z.

Set \(a_m(z)=\sqrt d\,x_m(z)\), \(a(z)=a_0(z)\). The normalized tilted probability \(\nu_z=(1+z)^d\mu_z\) is exactly Gaussian variance mixture with independent gamma factors \(G_m(z)\sim\operatorname{Gamma}(d,\text{rate }a_m(z)^2)\). This follows as parent from product and finite expected sum. We now need a uniform tail argument, not just pointwise z-fixed estimates.

## 3. Small-tilt uniform density and survival asymptotics

Write in law \(X(z)=Y_0(z)+W(z)\) under \(\nu_z\) with independent split into first gamma mixture and all remaining factors. Shrink delta if necessary so \(\max_{|z|\le\delta} a(z)=a_{\max}\) is strictly less than a common positive lower bound on \(a_1(z)\); indeed at zero ratio is 3. We may ensure \(\sup a(z)<(\inf a_1(z))/2\), for convenience. For all m≥1 the rates also satisfy a_m(z)>sqrt(d)mπ, so sums of inverse squares uniformly finite. The first-factor vector density p_{0,z} has the exact Bessel formula of parent with rate a(z), same fixed d and shape d. Consequently with \(\gamma=(d-1)/2\),
\[
p_{0,z}(re_1)= A_0(z)r^\gamma e^{-a(z)r}(1+o(1)),
\quad A_0(z)=\frac{2^{(1-3d)/2}a(z)^{(3d-1)/2}\pi^{(1-d)/2}}{\Gamma(d)},
\]
uniformly for |z|≤delta. This uses classical Bessel asymptotic at argument a(z)r, uniformly since a(z) bounded above and separated from zero. Global upper bound \(C(1+|x|)^\gamma e^{-a(z)|x|}\) uniform follows from same large argument bound and uniform bounded-density integral at x=0 for compact a-range.

Couple all W(z) using common iid \(\widetilde G_m\sim\Gamma(d,1)\), m≥1, and one common independent standard vector Z:
\[
W(z)=\sqrt{2\sum_{m\ge1}\widetilde G_m/a_m(z)^2}\,Z .
\]
The sum converges a.s. uniformly in |z|≤delta by summable expectation of the dominating series with inverse squared smallest rates. Thus W(z) continuous in z almost surely. The supremum norm is bounded by same mixture with each denominator replaced by \(\inf_{|z|\le\delta}a_m(z)^2\). By directional moment product and finite sphere net exactly as in parent, this dominating norm has a finite exponential moment at some b>a_max, since smallest residual rate is >2a_max. Explicitly choose a net with projection ≥c|w|, c>1/2, and choose b∈(a_max,c inf_z a_1(z)). Uniform convolution domination works with \(C(2+\sup|W|)^\gamma e^{a_{\max}\sup |W|}\) integrable.

Consequently
\[
\frac{p_{\nu_z}(re_1)}{r^\gamma e^{-a(z)r}}
\to A_0(z) E[e^{a(z)e_1\cdot W(z)}]
\]
uniformly for |z|≤delta. To check uniformity rigorously, any violating sequence r_j→∞, z_j in compact interval has a subsequence z_j→z_*, and W(z_j)→W(z_*) a.s.; expansion |r_j e_1−W(z_j)|=r_j−e_1·W(z_j)+o(1) a.s. follows boundedness for each sample. Dominated convergence then gives limit at z_*, while A0 and the expectation factor are continuous by same domination. Contradiction. The prefactor is positive, continuous, bounded away from zero on compact interval. This is uniform relative equivalence.

Thus the tilted radius density (not normalized to probability) has
\[
f_z(r):=\frac{\mu_z(R\in dr)}{dr}
 =(1+o(1)) B(z)r^{\eta}e^{-a(z)r},\quad
\eta=\frac{3(d-1)}2,
\]
uniformly, with
\[
B(z)=(1+z)^{-d}\Omega_d A_0(z)E[e^{a(z)e_1\cdot W(z)}]>0
\]
continuous and B(0)=C_d of parent. For survival,
\[
\mu_z(R>r)=(1+o(1)) \frac{B(z)}{a(z)}r^\eta e^{-a(z)r}
\]
uniformly on same compact interval. To justify uniform integration, relative pointwise asymptotic error uniformly small for all r'≥r as r→∞. For the power integral, let r'=r+x and dominate \((1+x/r)^\eta e^{-a(z)x}\) by \((1+x)^\eta e^{-a_{\min}x}\), giving uniform ratio of integral to \(1/a(z)\) via compactness or elementary bound. No hidden moving-tilt interchange.

## 4. Root derivatives and conditional Gaussian limits

Write \(x=x_0(z)\), \(x_*=x_0(0)=\pi/2\). Use equation \(F(x,z)=\cos x+z\sin x/x=0\) near zero. Then \(F_x(x_*,0)=-1\), \(F_z=1/x_*\), \(F_{xx}=0\), \(F_{xz}=-1/x_*^2\), \(F_{zz}=0\). Implicit differentiation yields
\[
x_0'(0)=1/x_*=2/\pi,\qquad x_0''(0)=-2/x_*^3=-16/\pi^3.
\]
Hence \(a(0)=a_d,\ a'(0)=b_d,\ a''(0)=-\sigma_d²\), and analytic Taylor:
\[
a(z)=a_d+b_d z-\sigma_d² z²/2+O(|z|³).
\]

The exact continuous conditional speed version gives
\(E[e^{-zV}\mid R=r]=f_z(r)/f_0(r)\).
This follows from parent p_v density and uniform boundedness, for all r>0, real |z|≤delta; no a.e. concern because both radical densities are continuous at each r>0 by dominated mixture. Thus for fixed real u use z=-u/\sqrt r:
\[
E\left[e^{u(V-b_d r)/\sqrt r}\mid R=r\right]
=e^{-u b_d\sqrt r}\frac{f_{-u/\sqrt r}(r)}{f_0(r)}
\longrightarrow e^{\sigma_d²u²/2}.
\]
Indeed exponent difference is \(-r[a(z)-a_d]=u b_d\sqrt r+\sigma_d²u²/2+O(r^{-1/2})\), cancellation of first term, B(z)/B(0)→1. Replace densities by uniformly asymptotic survival measures to get identical limit for conditioning R>r; extra a_d/a(z)→1. Convergence of moment generating functions on neighborhood of zero (in fact every fixed u) proves distributional Gaussian convergence. Also for each fixed u0>0, both positive and negative exponential moments of standardized speed are bounded eventually, so all polynomial absolute moments uniformly integrable and converge. Every displayed mean/variance corollary follows, with no derivative error assumptions beyond distribution and exponential UI.

For joint limit with radial excess under R>r, for each fixed x≥0, real u,
\[
E[e^{u(V-b_dr)/\sqrt r}1_{\{R-r>x\}}\mid R>r]
=e^{-ub_d\sqrt r}\frac{\mu_{-u/\sqrt r}(R>r+x)}{\mu_0(R>r)}
\to e^{-a_d x}e^{\sigma_d²u²/2}.
\]
The same uniform survival formula applies, with factor \((1+x/r)^\eta\to1\) and \(e^{-a(z)x}\to e^{-a_d x}\). At u=0 this gives excess survival exponential, so tightness; standardized speed tight by previous result. For rigor, for every x≥0, the conditional speed law restricted to R>r+x and normalized by its probability has mgf limit of Gaussian (divide by limit survival >0). Thus joint rectangle probabilities \(P(R-r>x, Z_r\le y\mid R>r)\to e^{-a_dx}\Phi(y/\sigma_d)\) for all x≥0,y real; this is joint weak convergence to independent variables (continuous marginals). No need to infer joint independence from univariate moments alone.

## 5. Scope

This is a new consequence within the exact parent source scaling law, if priority survives independent checks. Classical Robin roots, entire products and hyperbolic distributions credited. No result on actual hard-sphere microscopic convergence; no conditional speed law for soft power interaction or simultaneous d→∞. No separate named problem count. 
