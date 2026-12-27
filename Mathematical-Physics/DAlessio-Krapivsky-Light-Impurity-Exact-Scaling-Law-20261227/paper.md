# Exact radial tails and strict speed/displacement dependence for the hard-sphere light-impurity scaling law

AI-assisted research manuscript, 27 December 2026. Two independent internal mathematical audits passed. Priority provisional.

## 1. Source and prior scope

Luca D'Alessio and P. L. Krapivsky, *A Light Impurity in an Equilibrium Gas*, arXiv:1009.3814v2 https://arxiv.org/pdf/1009.3814, published Phys. Rev. E83 (2011) 011107, DOI10.1103/PhysRevE.83.011107. All equation numbers below refer to arXiv v2. Section VII.B physical p11 Eq86 is a Bernoulli-number formula for every even radial moment in d=2 supported by computation to n=500. Section VII.C Eq89,95,96 pp11–12 conjecture exponential radial density tail, predict d2 prefactor by moment matching, and propose exponential rate pi sqrt(d)/2 in higher d. Section VII.D Eq98 pp12–13 conjectures strict normalized positive mixed moments for all i,j>0, numerically and partially verified, specifically in d3 though analogous lower-order formulas in d1. Eq103 suggests conditional radial even moments give a degree-i polynomial in speed after removing gamma weight. Source Eq67 and §VIII Eq126 already provide exact Fourier–Laplace transform in all dimensions and source Eq68,69 give full marginal densities in d1 and d3. We credit those and do not claim their tail consequences as newly derived from scratch. Here we prove the all-dimensional conjectured exact density asymptotic, Eq86 for all n, and Eq98/103 as rigorous consequences of the source scaling transform, including strict conditional stochastic ordering of radius in speed. We do not prove the passage from the microscopic Lorentz gas or Boltzmann process to the limiting PDE; the theorem concerns exactly the scaling law specified in source Eq67/126, hard-sphere interaction only, not general inverse power potentials.

Material prior: Harkness–Harkness, *Generalized Hyperbolic Secant Distributions*, JASA63 (1968)329–337, DOI10.1080/01621459.1968.11009246, already treats \(\operatorname{sech}^\alpha\) characteristic functions; multivariate elliptical extension explicitly identified by Holzmann, Munk, Gneiting, *Identifiability of finite mixtures of elliptical distributions*, Scandinavian J Statist33 (2006), https://www.mathematik.uni-marburg.de/~stochastik/publikationen/holzmann/20.pdf p6. The gamma-sum/subordination representation of hyperbolic functions is classical; see Biane–Pitman–Yor (2001) and Pitman–Yor *Infinitely divisible laws associated with hyperbolic functions*, CJM55 (2003)292–330 DOI10.4153/CJM-2003-014-x. They treat the cosh and sinh powers as positive infinitely divisible laws and characterize moments. The conditional transform involving coth and sinh is also classical squared-Bessel bridge integral (Pitman–Yor *A decomposition of Bessel bridges*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 59 (1982)425–457, and their earlier Bessel-process work). These laws and their Euler product decompositions are not new. Our result is direct proof and exact all-d formulas for the source-specific scaling assertions, rather than a claim about first discovery of general hyperbolic/Bessel distributions. Conventional exact source/author/Eq98/impurity tail searches returned source and adjacent literature, not a verified exact later resolution; source-ID GitHub repo search zero. Current specialist-index queries including aiXiv no matching direct result; provisional and no absolute priority conclusion. Published full-text equation numbering not verified independently from preprint.

## 2. Scaling law and statement

Let X∈R^d be the scaled displacement vector, R=|X|, V≥0 the source scaled speed, and \(\Omega_d=2\pi^{d/2}/\Gamma(d/2)\). In source normalization the joint radius/speed law has measure \(R^{d-1}V^{d-1}F(R,V)dR\,dV\) (source Eq64), its marginal radius has density \(R^{d-1}N(R)\) (Eq87); the vector X has Lebesgue density \(p_X(x)=N(|x|)/\Omega_d\). Source scaling uses length sqrt(T) times actual time and scaled speed divided by its growth parameter. The exact transform from Eq126 with k scaled by time, dimensionless Fourier variable \(\xi\) and \(s=|\xi|/\sqrt d\) is
\[
\mathbb E e^{i\xi\cdot X-zV}
=\left(\cosh s+z\,\frac{\sinh s}{s}\right)^{-d},\quad z\ge0,
\]
with continuous convention at s=0. Thus V~Gamma(d, rate1), X characteristic \((\cosh(|\xi|/\sqrt d))^{-d}\). This is exactly source Eq67 inverse Fourier (change variables \(\xi=\sqrt d\,\mathbf s\)).

**Theorem A.** For every d≥1 the source density function has exact large-R asymptotic
\[
\boxed{N(R)\sim C_d R^{(d-1)/2}e^{-a_d R},\qquad
a_d=\frac{\pi\sqrt d}{2},\qquad
C_d=\frac{2^{2-d}\pi^{d/2}d^{(3d-1)/4}}{\Gamma(d)\Gamma(d/2)}.}
\]
In particular the actual radius survival \(P(R>r)\sim (C_d/a_d)r^{3(d-1)/2}e^{-a_d r}\). All constants match source d1 Eq88, d2 Eq95, d3 exact Eq69. Eq96 interpreted as leading log-exponential is rigorously true all d; the pointwise equivalence to a bare exponential without polynomial is not literal for d>1.

**Theorem B.** There is a version of the conditional law of R given speed v defined for every \(v\ge0\), strictly increasing in the usual stochastic order in v: if \(v_2>v_1\), then \(P(R>t\mid V=v_2)>P(R>t\mid V=v_1)\) for every t>0. Consequently \(\mathbb E R^i V^j>\mathbb E R^i\,\mathbb E V^j\) for every real i,j>0, all d. More generally covariance of increasing functions of R and V is nonnegative whenever integrable, and strictly positive for strictly increasing functions with finite products. All polynomial moments are finite. Conditional even radial moments are polynomials in v of exact degree n with every coefficient strictly positive for n≥1, giving source Eq103 with the gamma normalization.

**Theorem C.** For every d≥1 and integer n≥0,
\[
\mathbb E R^{2n}=\frac{4^n n!(d/2)_n}{d^n}
 [w^{2n}]\sec^d(w).
\]
In particular d=2 source Eq86 is exact:
\[
\mathbb E R^{2n}=\frac{2^{3n+1}(4^{n+1}-1)}{n+1}
\frac{(n!)^2}{(2n)!}|B_{2n+2}|.
\]
This follows from the source transform without unproved continuation of a moment recurrence.

## 3. Marginal radial tail by the first gamma factor

Use Euler product
\[
\cosh s=\prod_{m=0}^\infty\left(1+\frac{4s^2}{\pi^2(2m+1)^2}\right).
\]
Write \(a=a_d\), \(a_m=(2m+1)a\), and let independent \(G_m\sim\mathrm{Gamma}(d,\text{rate }a_m^2)\). Sum \(T=\sum_{m\ge0}G_m\) finite a.s. since \(\sum E G_m=d\sum a_m^{-2}<\infty\). For an independent standard d-dimensional normal Z, \(\sqrt{2T}Z\) has exactly the source X characteristic, hence same law. Equivalently in law X=Y_0+W where independent isotropic vectors \(Y_m\) with Gaussian variance \(2G_m I\) sum in L², \(W=\sum_{m\ge1}Y_m\). The L² convergence follows \(\sum E|Y_m|²<∞\); characteristic factorization and uniqueness suffice. Also \(W\mid(G_m)_{m\ge1}\) is normal with variance \(2\sum_{m\ge1}G_m I\), either from finite sums or the independent variance mixture representation.

The core \(Y_0\) has density
\[
p_0(x)=\frac{a^{2d}}{(4\pi)^{d/2}\Gamma(d)}
 \int_0^\infty t^{d/2-1}\exp(-a^2 t-|x|^2/(4t))\,dt
=\frac{2a^{2d}}{(4\pi)^{d/2}\Gamma(d)}
 \left(\frac{|x|}{2a}\right)^{d/2}K_{d/2}(a|x|),
\]
by standard modified Bessel integral representation. This density is finite and continuous at zero (dominated integral at x=0), and as r→∞ classical \(K_\nu(z)\sim \sqrt{\pi/(2z)}e^{-z}\) gives
\[
p_0(re_1)\sim A_0 r^\gamma e^{-ar},\quad
\gamma=(d-1)/2,\quad
A_0=\frac{2^{(1-3d)/2}a^{(3d-1)/2}\pi^{(1-d)/2}}{\Gamma(d)}.
\]
Consequently \(p_0(x)\le C(1+|x|)^\gamma e^{-a|x|}\) globally. All formulas use ordinary vector density, not radius density.

For any real \(\lambda\) with \(|\lambda|<3a\),
\[
E e^{\lambda e\cdot W}
=\prod_{m\ge1}(1-\lambda^2/a_m^2)^{-d}<∞
\]
for unit e, since sum \(a_m^{-2}<∞\) and largest term bounded away from one. To justify a norm exponential moment, choose a finite sphere net of directions e with \(\max e\cdot w\ge c|w|\) for all w and some \(c\in(0,1)\), e.g. c=3/4. With b chosen a<b<3ac, \(e^{b|W|}\le\sum_e e^{(b/c)e\cdot W}\), so E exponential norm at rate b finite. Therefore dominated convolution tail is valid:
\[
\frac{p_X(re_1)}{r^\gamma e^{-ar}}
=E\frac{p_0(re_1-W)}{r^\gamma e^{-ar}}
\to A_0 E e^{a e_1\cdot W}.
\]
For each fixed w, |re1−w|=r−e1·w+o(1); uniform integrable upper bound for r≥1 is \(C(2+|w|)^\gamma e^{a|w|}\), by triangle inequality and \(\gamma≥0\). This proves pointwise density equivalent rather than merely log tail or moment-ratio Tauberian guess.

The moment factor at rate a is
\[
E e^{a e_1\cdot W}=\left[\prod_{m\ge1}\left(1-\frac1{(2m+1)^2}\right)\right]^{-d}
=(4/\pi)^d.
\]
Indeed evaluate the cosine Euler product at z=pi/2 after removing its first factor, by derivative ratio \(\lim_{z\to\pi/2}\cos z/(1-4z^2/\pi^2)=\pi/4\); absolute product tail uniform near this point. Multiplication by \(\Omega_d\) to recover \(N(r)\) gives \(C_d=\Omega_d A_0(4/\pi)^d\), simplifying to the boxed formula. Since the actual radius density multiplies \(r^{d-1}\), its survival asymptotic follows by elementary integration of exponential times a power (or standard incomplete gamma). The proof is finite-dimensional, positive convolution and fixed d, no complex Fourier contour hypothesis or assumed density-tail ansatz.

## 4. Conditional scale mixture and strict stochastic ordering

Rewrite source transform as
\[
\left(\frac{s}{\sinh s}\right)^d(z+s\coth s)^{-d}.
\]
Gamma Laplace inversion identifies joint Fourier transform in X at speed \(v\) as marginal \(v^{d-1}e^{-v}/\Gamma(d)\) times
\[
\psi_v(\xi)=
 \left(\frac{s}{\sinh s}\right)^d
 \exp[-v(s\coth s-1)].
\]
To see this is a probability characteristic at every v and not merely a formal inverse transform, use Euler product and logarithmic derivative
\[
\frac{\sinh s}{s}=\prod_{m\ge1}(1+s^2/\pi^2 m^2),\qquad
s\coth s-1=2\sum_{m\ge1}\frac{s^2}{s^2+\pi^2m^2}.
\]
Both absolutely convergent for real s, including s=0 by continuity. Put \(b_m=\pi\sqrt d\,m\), and let independent \(H_m\sim\mathrm{Gamma}(d,\text{rate }b_m^2)\). For each m independently let \(J_m(v)\), \(v\ge0\), be a rate 2 compound-Poisson process with jump sizes exponential at rate \(b_m^2\). All processes independent of all H_m. Define
\[
T_v=\sum_{m\ge1}(H_m+J_m(v)).
\]
Each fixed v has finite expectation \( (d+2v)\sum b_m^{-2}\), hence finite a.s.; since nonnegative sums are monotone in v and finite simultaneously at integer v, define coherently all v. This increasing process is measurable (each summand measurable, countable sum). Laplace for u≥0:
\[
E e^{-uT_v}
=\prod_{m\ge1}(1+u/b_m^2)^{-d}
   \exp\left[-2v\sum_{m\ge1}\frac{u}{u+b_m^2}\right].
\]
Therefore \(X_v=\sqrt{2T_v}\,Z\) with independent standard \(Z\in\mathbb R^d\) has characteristic \(\psi_v\), verifying a genuine conditional version by integration over V~Gamma(d,1) and uniqueness of Fourier–Laplace transform. All moments finite at fixed v because Laplace moment generating product extends to u with \(-b_1²<u<0\). For the unconditional joint variables, V has all moments and X has all moments by marginal gamma mixture or tail of §3; Hölder gives all mixed polynomial moments finite.

With \(v_2>v_1\), \(T_{v_2}\ge T_{v_1}>0\) a.s., and strictly larger with positive probability already due to at least one jump in first Poisson process. Use same independent |Z| for coupled radii. For any threshold t>0, \(P(\sqrt{2T}|Z|>t\mid T)\) is strictly increasing continuous function of T>0 since Gaussian radius has strictly positive density on (0,∞). Its expectation thus strictly increases between speeds v1 and v2. This establishes strict conditional stochastic order; similarly for strictly increasing moment function r^i. For i>0 put \(M_i(v)=E R^i|V=v\); it is strictly increasing. For independent V,V' with continuous nondegenerate Gamma(d,1) distribution,
\[
\operatorname{Cov}(R^i,V^j)
=\operatorname{Cov}(M_i(V),V^j)
=\tfrac12 E[(M_i(V)-M_i(V'))(V^j-V'^j)]>0
\]
when j>0, with finiteness just shown. Increasing-function covariance follows by monotonic conditional expectation and the same independent-pair identity, under finite expectations of products and absolute integrability (strict when both functions strictly increasing). No independence of position and speed asserted; indeed this corrects any such inference from separate scaling marginals.

For integer n≥1, \(\mathbb E R^{2n}|v = 4^n(d/2)_n E[T_v^n]\) because |Z|²~Gamma(d/2,rate1/2). The cumulants of T_v are
\[
\kappa_\ell(T_v) = \sum_{m\ge1} b_m^{-2\ell}\big[d(\ell-1)!+2v\ell!\big],\quad \ell\ge1.
\]
This follows by Taylor expansion of log mgf, uniform in a fixed disc strictly within first rate. Every cumulant is affine in v with both coefficients strictly positive. Complete moment-cumulant polynomial (sum over set partitions of products of cumulants) has degree n; each coefficient from degree zero through n strictly positive already from singleton partition, and all other contributions nonnegative. Thus \(E R^{2n}|v\) polynomial with positive coefficients. In source F normalization, for almost every v>0,
\[
\int_0^\infty R^{d-1+2n}F(R,v)dR=\frac{e^{-v}}{\Gamma(d)}
 E[R^{2n}\mid V=v].
\]
The natural continuous moment version on the right supplies Eq103 polynomial exactly in all dimensions. If a pointwise in v density normalization is desired, the conditional Gaussian variance mixture defines that version directly; no dependence on exceptional v sets. For n=0 the polynomial constant is 1/Gamma(d) as source. For general real i no polynomial is claimed.

## 5. Even radial moments

Since X isotropic with finite moments and no atom at origin, \(X=R U\) in distribution with U independent uniform on unit sphere (for d1 the uniform signs). Then
\[
E X_1^{2n} = E R^{2n} \frac{(1/2)_n}{(d/2)_n}.
\]
The marginal one-coordinate characteristic gives real moment generating function \(\sec^d(t/\sqrt d)\) near zero (from gamma mixture for |t|<a). Hence \(E X_1^{2n}=(2n)!d^{-n}[w^{2n}]\sec^d(w)\). Use \((1/2)_n=(2n)!/(4^n n!)\) to obtain Theorem C. In d2 the derivative of tan expansion gives
\[
[w^{2n}]\sec^2(w)=
\frac{2^{2n+2}(4^{n+1}-1)|B_{2n+2}|}{(2n+2)(2n)!}.
\]
Multiplying by \(2^n(n!)^2\) gives the exact source formula. All this is prior-derived from known generalized hyperbolic secant moments and the source Fourier representation, rather than a newly discovered Bernoulli identity. Source d1/d3 exact marginal formulas continue to hold and are appropriately credited.

## 6. Limits

No new physical simulation or microscopic convergence theorem. No generalization of Eq107 (soft power-potential coefficient D) or actual nonhard interaction tail. Source scaling law already known; consequences of its exact transform are proved directly, with classical hyperbolic-function distributions and Bessel bridge prior. No accepted-erratum claim. All dimension and real moment quantifiers explicit, and source-specific priority remains provisional.
