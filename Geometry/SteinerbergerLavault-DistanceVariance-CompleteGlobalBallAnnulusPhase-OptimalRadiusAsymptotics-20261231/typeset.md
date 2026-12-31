# The complete global ball–annulus phase for Euclidean distance variance and the true high-dimensional optimal radii

## Abstract
Let X,Y be independent uniform points in a measurable set of prescribed positive finite volume in Euclidean space. In every dimension d≥2 the variance of their distance attains a global minimum, and every minimizing set is, up to translation and null sets, a single concentric spherical annulus (allowing a ball). The proof works through the relaxation to probability densities bounded by the reciprocal volume. A dimension-dependent coercivity estimate gives compactness; strict conditional negativity of Euclidean distance gives radial symmetry; and variational comparison of radial distance potentials forces saturation on a single radial interval. In dimension two a sharp classical Gini-variance inequality and the density cap instead force a disk. In d=2,3,4 we determine the minimizer exactly: the ball is uniquely optimal, with variances at unit-ball volume 1−(128/(45π))², 174/1225 and 4/3−(16384/(4725π))² respectively. In d≥5 all minimizers have a positive inner radius by the previously established cavitation instability of the ball, hence no convex body attains the global infimum. We furthermore prove that the true optimal annulus widths L_d=−d log(r_d/R_d) converge to the positive solution L_* of L=3 tanh(L/2), and obtain the corresponding sharp global expansion through order d^−2 with uniform error O(d^−3). This answers all three global questions posed by Lavault in December 2026, and Steinerberger's original convexity question. The interval result in dimension one is already known from Lavault.

## 1. Source statements and normalization

Stefan Steinerberger, *Some Open Problems*, Section 28, p. 30 of the March 31, 2026 revision (Section 31, p. 33 of the January 6, 2025 revision), https://faculty.washington.edu/steinerb/openproblems.pdf#page=30 , asks which fixed-volume Euclidean domains minimize the variance of the distance between two independent uniform samples, and whether the minimizer is convex.

Antoine Lavault, *The Ball Fails to Minimize the Variance of Euclidean Distances in Dimensions Five and Higher*, Hexagon 2612.04687v1, December 20, 2026, https://hexagonmath.org/pdf/2612.04687v1 , also indexed as aiXiv:2612.07587, https://aixiv.online/abs/2612.07587 , gives exact one-dimensional minimization (Theorem 1), a strict improving equal-volume annulus for every d≥5 (Theorem 2), local optimality of the ball in d=2,3,4 (Theorem 3), and the sharp asymptotic expansion for fixed bounded radial profiles including a preferred annulus width L_* (Theorem 5). Its §7 explicitly leaves open three finite-dimensional global questions: low-dimensional global optimality; whether every global minimizer in d≥5 is nonconvex; and existence of a global minimizing single annulus in every fixed d≥5 together with convergence of its true optimizing width to L_*. We read the full primary PDF, including §7 pp. 17–18 and Theorem 5 pp. 14–16. The present result concerns these remaining global questions. We credit the prior cavitation and fixed-profile asymptotics explicitly.

By scaling it suffices to prescribe volume v_d=|B_d|, where B_d is the unit ball. Write A_d(a,b)={x:a<|x|<b} for 0≤a<b, with A_d(0,b) interpreted as a ball modulo the origin. We use normalized probability densities, so a uniform domain Ω of volume v_d corresponds to density v_d^−1 1_Ω.

**Theorem A.** In every d≥2, a global minimizer of the distance variance exists among all measurable sets of volume v_d, and every minimizer is a translate modulo null sets of A_d(a,b) with b^d−a^d=1. The same minimizers occur in the relaxation to all probability densities 0≤ρ≤v_d^−1. In d≥5 one necessarily has a>0, and no convex body attains the global infimum. The minimum can therefore be computed as the minimum over the single scalar a≥0 of the explicit angular integral in (11).

**Theorem B.** For d=2,3,4 the unique minimizer up to translation and null sets is the unit ball. Its respective variances are 1−(128/(45π))², 174/1225 = 6/5−(36/35)^2, and 4/3−(16384/(4725π))².

**Theorem C.** For each d≥5 choose any minimizing annulus of Theorem A and write its radii a_d,b_d. Then
$$L_d=-d\log(a_d/b_d)\longrightarrow\ L_*,\qquad L_*=3\tanh(L_*/2)>0.$$
In particular (a_d/b_d)^d→e^−L_* and d(1−a_d/b_d)→L_*. If J_d^* is the global minimal variance at volume v_d, then
$$J_d^*=\frac{1}{2d}+\frac{7/16+\Psi(L_*)}{d^2}+O(d^{-3}),$$
where
$$\Psi(L)=-\log(1-e^{-L})+\frac{Le^{-L}}{1-e^{-L}}-\frac{L^2e^{-L}}{(1-e^{-L})^2}.$$
The function Ψ and its unique minimizing width L_* were obtained for fixed profiles by Lavault Theorem 5; the new claim is the actual global optimizer convergence and the uniform sharp global expansion. We do not assume uniqueness of the finite-dimensional positive optimal radius for general d.

## 2. Compactness and existence in the relaxed class

For a probability measure μ of finite second moment, write
$$M(\mu)=\iint|x-y|\,d\mu(x)d\mu(y),\quad S(\mu)=\iint|x-y|^2\,d\mu(x)d\mu(y),\quad J(\mu)=S(\mu)-M(\mu)^2.$$
At barycenter zero, S(μ)=2∫|x|²dμ. If the distance has finite second moment then the measure itself does after a translation, by Fubini and the triangle inequality. Measures without finite distance second moment are assigned infinite objective as in the prior source.

### Lemma 2.1 (coercivity in each fixed dimension)
There is c_d>0 such that, for every probability measure on R^d of finite second moment,
$$J(\mu)\ge c_d S(\mu). \tag{1}$$

Proof. Set k=d+2, δ=1/(10k). No k Euclidean points p_i can have all distances in [m(1−δ),m(1+δ)] for m>0. Indeed write D for their matrix of squared distances and H=I−11^T/k for orthogonal projection onto 1⊥. The centered-coordinate Gram matrix G=−HDH/2 has rank at most d. But if all distances lie in that interval, D=m²(11^T−I)+E with E_ii=0 and |E_ij|≤(2δ+δ²)m². Hence ||E||_op≤(k−1)(2δ+δ²)m²<m². It follows that G is positive definite on the (k−1)-dimensional subspace 1⊥, a contradiction.

Apply the deterministic statement to k samples from μ, with m=M(μ)>0. At least one pair has absolute distance deviation at least δm. Thus
$$\sum_{i<j}(|p_i-p_j|-m)^2\ge\delta^2m^2.$$
Taking expectations gives binom(k,2) J(μ)≥δ² M(μ)². Since S=J+M², (1) follows with c_d=δ²/(δ²+binom(k,2)). If M=0 the inequality is immediate. No sharp value of this auxiliary constant is needed.

### Lemma 2.2 (attainment)
For each d≥1 the relaxed class
$$\mathcal{P}_d=\{\rho\,dx:\ 0\le\rho\le v_d^{-1},\ \int\rho=1\}$$
admits a minimizer of J.

Proof. The unit-ball trial has finite value, so take a finite-second-moment minimizing sequence μ_j and translate each to barycenter zero. By (1), their second moments are uniformly bounded. This makes the measures tight; pass to a weakly converging subsequence μ_j→μ by ordinary probability compactness. Nonnegative continuous compactly supported tests show μ≤v_d^−1 dx, preserving the density cap. The limit has total mass one and finite second moment. Uniform second moments imply uniform integrability of the first moments, so the limiting barycenter is zero. The product measures μ_j⊗μ_j converge weakly to μ⊗μ; truncating the continuous distance at height T and bounding its first-moment tails by S(μ_j)/T gives M(μ_j)→M(μ). The second moment lower semicontinuity, S(μ)=2∫|x|²dμ, and this convergence imply J(μ)≤liminf J(μ_j). Hence μ is a minimizer.

This attainment is in the relaxation, not yet in the original class of sets.

## 3. Strict radiality and the saturated annulus

### Lemma 3.1 (strict radialization)
Every centered relaxed minimizer is radial.

For completeness use the classical conditional negativity of Euclidean distance (I. J. Schoenberg, *Metric spaces and positive definite functions*, Trans. Amer. Math. Soc. 44 (1938), 522–536), also used in Lavault's local-stability argument. We recall strictness. For any finite real signed nonzero measure σ of total mass zero with finite first moment,
$$\iint|x-y|\,d\sigma(x)d\sigma(y)<0. \tag{2}$$
Indeed |z|=c∫_0^∞(1−e^−{t|z|²})t^−3/2dt with c>0. Integrability against |σ|⊗|σ| follows from finite first moment and the same positive kernel identity. The constant part integrates to zero, and for every t>0 the Gaussian quadratic energy is strictly positive for σ≠0: its Fourier representation is a positive constant times ∫|σ̂(ξ)|²e^{−|ξ|²/(4t)}dξ>0, by continuity and uniqueness of the Fourier transform of finite measures. This proves (2).

Let μ̄ be the average of μ under rotations about the origin, using Haar probability on O(d). It has the same barycenter, second moment, and density cap. Since U_{μ̄}(x)=∫|x-y|dμ̄(y) is radial, ∫U_{μ̄}d(μ−μ̄)=0 by the definition of rotational averaging. The identity for the distance quadratic form therefore gives
$$M(\mu)=M(\bar\mu)+\iint|x-y|\,d(\mu-\bar\mu)(x)d(\mu-\bar\mu)(y).$$
By (2), M increases strictly upon rotational averaging unless μ=μ̄. Both distance means are positive, the second moment S is unchanged (centered measures), and J=S−M². Thus any centered relaxed minimizer is radial.

### Lemma 3.2 (bathtub condition)
Suppose μ=ρ dx is a centered relaxed minimizer and M=M(μ)>0. Define the continuous radial potential
$$U(x)=\int|x-y|\rho(y)dy,\qquad V(x)=|x|^2-2M U(x). \tag{3}$$
Then for some real level λ, for almost every x,
$$\rho(x)=v_d^{-1}\ \text{ if }V(x)<\lambda,\qquad \rho(x)=0\ \text{ if }V(x)>\lambda. \tag{4}$$

Proof. For any competitor probability density g with the same cap and finite second moment, take ρ_t=(1−t)ρ+t g, t∈[0,1]. At t=0 the derivative of S is 2∫|x|²(g−ρ)dx because the original barycenter is zero; the derivative of M is 2∫U(g−ρ)dx. Thus J'(0)=2∫V(g−ρ)dx≥0. Consequently ρ minimizes the linear functional ∫Vg over such competitors. The potential V is continuous and coercive, since U(x)≤|x|+∫|y|ρ(y)dy and M is fixed. Choose λ so that |{V<λ}|≤v_d≤|{V≤λ}|; this follows from the increasing continuous-from-below sublevel volumes, finite at each finite bound and tending to infinity. A competitor that saturates below λ, vanishes above λ and fills the remaining mass on the level λ has bounded support. Subtracting its cost from that of ρ and subtracting λ times their common mass gives an integral of a nonnegative function, by the cap constraint. Optimality forces that function to vanish almost everywhere, proving (4). This also gives bounded support of any minimizer.

### Lemma 3.3 (radial potential shape)
Assume d≥3 and μ is any radial probability density satisfying the cap and finite second moment. Set
$$W(r)=\int |r e_1-y|^{-1}\rho(y)dy.$$
Both W and U are radial and continuous. For d>3, W is strictly decreasing in r>0. For d=3 it is nonincreasing, strictly decreasing once the radial mass inside r is positive.

Proof. The kernel |z|^−1 and the second derivatives of |z| are locally integrable; with the bounded density and first moment the standard convolution differentiation identities hold:
$$\Delta U=(d-1)W,\qquad \frac{U'(r)}r=(d-1)\int_0^1 t^{d-1}W(tr)dt. \tag{5}$$
The radial derivative formula follows by integrating (r^{d−1}U')'=(d−1)r^{d−1}W with U'(0)=0. One can justify C² regularity of U directly: truncate a neighborhood of its kernel singularity, whose derivative integrals are uniformly O(ε^{d−1}), and use continuity under translation in the remaining integral. At infinity the derivatives are bounded; W itself is continuous and bounded by splitting |x−y|≤1 and >1.

For d>3, the inverse-distance kernel has distributional Laplacian (3−d)|z|^−3, with no point mass because the flux at a vanishing sphere is O(ε^{d−3}). This latter kernel is locally integrable for d>3. Its convolution with the capped finite-mass density is everywhere finite, continuous, and strictly positive. The same truncation argument for the second derivatives of W gives C² regularity. Hence ΔW=(3−d)∫|x−y|^−3ρ(y)dy<0. Integrating its radial Laplacian yields W'(r)<0 for r>0.

For d=3 use Δ|z|^−1=−4πδ_0, or equivalently Newton's shell formula. With g(s)=ρ(se_1) a radial density representative,
$$W(r)=4\pi\left(\frac1r\int_0^r g(s)s^2ds+\int_r^\infty g(s)s\,ds\right),\qquad W'(r)=-\frac{4\pi}{r^2}\int_0^r g(s)s^2ds. \tag{6}$$
These follow from the average of inverse distance between r e_1 and a point uniform on a sphere of radius s, which is 1/max(r,s) by direct integration over the cosine of the angle. The derivative formula is continuous for r>0 and proves the claims.

Now for the minimizing μ of Lemma 3.2, write r=|x|. Equations (3) and (5) give
$$\frac{V'(r)}r =2-2M(d-1)\int_0^1 t^{d-1}W(tr)dt. \tag{7}$$
This is nondecreasing in r, strictly increasing for d>3. For d=3 let a_0 be the infimum of radii at which the cumulative mass inside the radius is positive. Then the integral in (7) is constant on (0,a_0), and strictly decreases on (a_0,∞): for r_2>r_1>a_0 there is a positive-measure interval of t near 1 with both tr_i>a_0 and strict decrease of W in (6). If r_1≤a_0<r_2 the same argument uses the flat inner value and strict decrease beyond a_0. The density vanishes inside a_0 by definition.

It follows that V is first nonincreasing and then nondecreasing in r, with at most one turning radius; any flat open interval in d=3 must lie inside (0,a_0) where the density is zero. There cannot be a second flat region outside it, by strict monotonicity of (7). In d>3 there is no flat open radial interval. The only possible flat interval in d=3 occurs when (7) vanishes in the central mass-free region, and then V is strictly increasing thereafter, so this flat region is its minimum level. Because a bathtub minimizer has mass one and no density in that region, λ in (4) must be strictly above the minimum in that flat case. In all other cases the level set at λ is at most two radii (possibly one or zero), thus Lebesgue null. Indeed V is strictly monotone on each branch except for the flat region just considered, and V(r)→∞. Hence in all cases the threshold set {V=λ} is null. By (4), the density is the cap times the indicator of {V<λ}, a single radial interval, which may include radius zero. Its mass fixes b^d−a^d=1.

This proves the shape and relaxation assertions of Theorem A for d≥3; Section 7 proves the remaining d=2 case. In particular the relaxed global optimum is realized by a true domain. Conversely any minimizing set is a relaxed minimizer because the two infima coincide, so all such sets have this shape.

For d≥5, Lavault Theorem 2 exhibits a strict annular improvement to the ball. Consequently every minimizing annulus here has a>0. A set equal almost everywhere to an annulus with positive inner radius cannot agree almost everywhere with a convex body: any convex body agreeing almost everywhere contains the open annulus in its closure (otherwise an open subset of positive volume is missing), and its convex hull is the full closed outer ball, contrary to omission of the inner ball of positive volume. Thus no convex global minimizer exists. This answers Lavault §7 Question 2 in its stronger every-minimizer form. The direct answer is about attainment of the global infimum; we do not require an independent quantitative gap over convex bodies.

## 4. Scalar representation and exact d=3

For an annulus of volume v_d write h=a/b∈[0,1) and b=(1−h^d)^−1/d. Its radial lengths divided by b are independent with density d u^{d−1}/(1−h^d) on [h,1]. If T is the inner product of two independent uniform directions on S^{d−1}, it has density
$$c_d(1-t^2)^{(d-3)/2}1_{[-1,1]}(t),\qquad c_d=\frac{\Gamma(d/2)}{\sqrt\pi\Gamma((d-1)/2)}. \tag{8}$$
Thus the normalized mean and second moment are
$$\mathcal{M}_d(h)=\frac{d^2}{(1-h^d)^2}\int_h^1\int_h^1 u^{d-1}v^{d-1}\int_{-1}^1\sqrt{u^2+v^2-2uvt}\,c_d(1-t^2)^{(d-3)/2}dt\,du\,dv, \tag{9}$$
$$\mathcal{S}_d(h)=\frac{2d}{d+2}\frac{1-h^{d+2}}{1-h^d}. \tag{10}$$
For d≥2 our theorem reduces the entire original shape optimization to
$$J_d^*=\min_{0\le h<1}(1-h^d)^{-2/d}\big[\mathcal{S}_d(h)-\mathcal{M}_d(h)^2\big]. \tag{11}$$
This is the promised explicit one-dimensional integral formula; all minimizing h give all global domains. The minimum is attained by Theorem A. In d≥5 h>0.

When d=3 the cosine t is uniform on [−1,1]. For u≥v the angular mean distance equals
$$\frac12\int_{-1}^1\sqrt{u^2+v^2-2uvt}\,dt=u+\frac{v^2}{3u}.$$
Integrating over h≤v≤u≤1 in (9) gives
$$\mathcal{M}_3(h)=\frac{72-105h^3-42h^5+75h^7}{70(1-h^3)^2}.$$
For example the ball mean is 36/35. Write p(h)=72−105h³−42h⁵+75h⁷ and
$$N(h)=5880(1-h^5)(1-h^3)^3-p(h)^2.$$
By (10)–(11) the variance along the annuli is
$$J_3(h)=\frac{N(h)}{4900(1-h^3)^{14/3}}.$$
Its derivative has the sign of H(h)=3(1−h³)N'(h)+42h² N(h). Direct polynomial multiplication gives the exact factorization
$$H(h)=(1-h)^4 h^2 Q(h),$$
where
$$\begin{aligned}
Q(h)={}&6552+26208h+68040h^2+177030h^3+171360h^4\\
&+85428h^5-46368h^6+3150h^7+37800h^8.
\end{aligned}$$
For 0<h<1 every term is positive or zero except the sixth-degree term, which is dominated by the preceding term because 85428h⁵−46368h⁶>0. Hence J_3'(h)>0 for 0<h<1. The unique minimizing ratio is h=0. Substituting gives J_3(0)=6/5−(36/35)^2=174/1225. By Theorem A this is the unique global shape up to translation and null sets, not just a comparison within annuli. The above exact integer identity can be checked by expanding the displayed p and N; the identity also admits an exact integer replay.

## 5. Uniform high-dimensional asymptotic for true optimizers
The main issue in passing from Lavault's fixed-profile asymptotic to actual minimizing domains is uniformity when h, hence the annulus width, varies with d. We show such uniformity on the region forced by a simple lower bound.

### Lemma 5.1 (uniform angular expansion)
Let T_d have the cosine density (8). Uniformly for 0≤κ≤1 as d→∞,
$$\mathbb{E}\sqrt{1-\kappa T_d}=1-\frac{\kappa^2}{8d}-\frac{15\kappa^4}{128d(d+2)}+O(d^{-3}). \tag{12}$$
Indeed its odd moments vanish and its even moments are E T_d^{2k}=(2k−1)!!/[d(d+2)$\cdots$(d+2k−2)] by direct beta integration. On |T_d|≤1/2, Taylor-expand sqrt(1−z) through degree five, with remainder bounded by C|T_d|^6 uniformly in κ. The first coefficients are 1,−1/2,−1/8,−1/16,−5/128, and a bounded fifth-degree coefficient. Odd terms vanish on the symmetric truncated interval; restoring the full even moments changes the result by O(d^−3), since P(|T_d|>1/2)≤64 E T_d^6=O(d^−3), and the function and polynomial are both bounded on the full interval. This yields (12), using E T_d^4=3/[d(d+2)].

For two fixed radii u,v>0, the distance is sqrt(u²+v²) sqrt(1−κ T_d) with κ=2uv/(u²+v²). From (12),
$$\operatorname{Var}_{\rm angles}(D\mid u,v)=\frac{u^2v^2}{d(u^2+v^2)}+O((u^2+v^2)d^{-2}), \tag{13}$$
uniformly in both radii. We shall use its sharp leading coefficient for nearly unit radii.

### Lemma 5.2 (thin-shell exclusion)
For h>0 put L=−d log h∈(0,∞), with L=∞ at h=0. The outer radius is b=(1−e^−L)^−1/d. There is a numerical L_0>0 independent of sufficiently large d such that every minimizing annulus satisfies L≥L_0.

Proof. If 0<L≤1, both radii divided by b lie in [e^{-1/d},1]. Equation (13) and the law of total variance imply
$$J_d(h)\ge b^2\left(\frac{1}{2d}-\frac{C}{d^2}\right). \tag{14}$$
Indeed u²v²≥e^−4/d, u²+v²≤2 for the normalized radii. The conditional error is bounded uniformly by C/d². By the unit-ball trial (L=∞), whose variance is 1/(2d)+O(d^−2) either from Lavault Theorem 5 or from Lemma 5.3 below, an optimizer with L≤1 must satisfy
$$b^2\le \frac{1+O(1/d)}{1-O(1/d)}=1+O(1/d).$$
Since b²=exp((−2/d)log(1−e^−L)), this forces −log(1−e^−L) bounded by a constant independent of the optimizer and d, hence L≥L_0>0. If L>1 the statement is automatic by choosing L_0≤1.

### Lemma 5.3 (uniform distance expansion)
For every fixed L_0>0, uniformly for all L∈[L_0,∞], with e^−∞=0, the corresponding annulus has variance
$$J_d(L)=\frac{1}{2d}+\frac{7/16+\Psi(L)}{d^2}+O_{L_0}(d^{-3}),\qquad \Psi(\infty)=0. \tag{15}$$

Proof. Let T,T' be independent exponential(1) random variables conditioned to lie in [0,L], the case L=∞ meaning no conditioning. The actual radii equal e^{A/d}, e^{B/d}, where
$$A=\ell(L)-T,\quad B=\ell(L)-T',\quad \ell(L)=-\log(1-e^{-L}).$$
This follows from uniform volume in the radial variable r^d. For L≥L_0, $\ell$(L) is uniformly bounded and T has moments of every order uniformly bounded, even a uniform exponential moment for any fixed exponent <1. Write m=EA, v=Var A. Since A≤$\ell$(L_0), the exponential expansion with uniformly bounded third-moment remainder gives
$$\mathbb{E} D^2=2\mathbb{E} e^{2A/d}=2+\frac{4m}{d}+\frac{4(m^2+v)}{d^2}+O_{L_0}(d^{-3}). \tag{16}$$
The angular cosine is independent of A,B. Write
$$F=\sqrt{e^{2A/d}+e^{2B/d}},\qquad \kappa=\operatorname{sech}((A-B)/d).$$
By (12), ED=E[F(1−κ²/(8d)−15κ^4/[128d(d+2)]+O(d^−3))]. F is uniformly bounded, and 1−κ²=tanh²((A−B)/d)≤(A−B)^2/d², while 1−κ^4≤2(1−κ²). Thus replacing κ², κ^4 by one and d(d+2) by d² incurs total expectation error O_{L_0}(d^−3).

On |A|+|B|≤d/4 the map (A/d,B/d)↦sqrt(e^{2A/d}+e^{2B/d}) has uniformly bounded third derivatives, so Taylor expansion gives
$$\frac{F}{\sqrt2}=1+\frac{A+B}{2d}+\frac{3(A^2+B^2)-2AB}{8d^2}+O\left(\frac{(|A|+|B|)^3}{d^3}\right).$$
Outside that event the uniform exponential tails make the expectation of the bounded F and of all displayed polynomial terms exponentially small; the uniform third moments control the remainder on the event. Hence
$$\mathbb{E} D/\sqrt2=1+\frac{m-1/8}{d}+\frac{m^2/2+3v/4-m/8-15/128}{d^2}+O_{L_0}(d^{-3}). \tag{17}$$
Squaring (17) and subtracting from (16) gives
$$J_d(L)=\frac{1}{2d}+\frac{7/16+m+v}{d^2}+O_{L_0}(d^{-3}).$$
Direct integration of the exponential conditional density yields ET=1−Le^−L/(1−e^−L), Var T=1−L²e^−L/(1−e^−L)^2; at infinity these become 1,1. Therefore m+v=Ψ(L), with Ψ as in Theorem C. This proves uniformity, not merely the known fixed-profile pointwise expansion.

### Conclusion of Theorem C
As in Lavault's Theorem 5, direct differentiation gives
$$\Psi'(L)=\frac{Le^{-L}(1+e^{-L})}{(1-e^{-L})^3}\left[L-3\tanh(L/2)\right].$$
The bracket h(L)=L−3tanh(L/2) starts at zero with derivative −1/2; its derivative 1−(3/2)sech²(L/2) strictly increases on (0,∞) to one. Thus the bracket decreases and subsequently increases to infinity, with exactly one positive root L_*. It follows that Ψ has a unique global minimizer at L_*, and Ψ(L_*)<lim_{L→∞}Ψ(L)=0. This is the known fixed-profile minimizer, now applied to a uniform expansion.

Choose L_0 in Lemma 5.2 smaller if necessary so that L_0<L_*. For any true global minimizing annulus width L_d, comparison with the admissible fixed width L_* and (15) gives
$$\Psi(L_d)\le\Psi(L_*)+O(d^{-1}).$$
The interval [L_0,∞] is compact after adding infinity, and Ψ is continuous there. Its unique minimizer is L_*, not infinity. Hence every such L_d converges to L_*; in particular no optimizing radius subsequence can escape to zero or infinity. Substituting the matching upper comparison and the global lower Ψ(L_d)≥Ψ(L_*) into (15) yields the sharp expansion claimed in Theorem C. The ratio limits follow directly from h_d=e^{-L_d/d}. In fact the strict positive second derivative Ψ''(L_*) implies |L_d−L_*|=O(d^−1/2), although uniqueness of L_d in finite d is not claimed.

## 6. Dimension four: strict annulus monotonicity and the unique ball

We now prove the d=4 clause of Theorem B by an analytic comparison using Lavault's exact spherical mean. This is not a finite numerical optimization.

### 6.1. Differentiating along annuli
Write x=a^4 for the removed inner volume in units of |B_4|, b=(1+x)^{1/4}, and h=a/b∈[0,1). Let μ_x be the uniform probability on the annulus, and U_x(r)=∫|r e_1-y|dμ_x(y). Put M_x=∫U_x dμ_x and J(x)=Var(|X−Y|). The radial volume variable r^4 has uniform density on [x,x+1]. For x>0, differentiating the one- and two-variable integrals in this volume variable (continuous kernel) gives
$$J'(x)=2(b^2-a^2)-4M_x[U_x(b)-U_x(a)]. \tag{18}$$
For clarity, the squared distance mean is 2∫_x^{x+1}t^{1/2}dt, since the annulus is centered, and the derivative of the ordinary distance mean is 2(U_x(b)−U_x(a)) by the two boundary strips of its double integral. Continuity at x=0 is immediate from the same integral representation. No derivative at zero is needed.

Rescale radii to outer radius one. Denote the radial distribution of Y by density 4s³/(1−h⁴) on [h,1], independent of uniform direction. Write μ for its probability measure in the unit-radius shell and let M_bar and U_bar be its mean distance and radial distance potential. Define
$$q=\frac{\bar U(1)-\bar U(h)}{1-h^2}.$$
Then (18) has the sign of 1−2M_bar q by scaling: M_x=bM_bar, U_x(b)−U_x(a)=b[U_bar(1)−U_bar(h)]. Also q>0 because the radial distance potential is strictly increasing in radius r>0: for a radial probability density, ΔU=3∫|r e_1-y|^−1dμ(y)>0, so integrating its radial Laplacian gives U'(r)>0. Thus upper bounds for both positive factors suffice.

### 6.2. Spherical mean and a sign-preserving truncation
Let F(s) be the expected distance between a fixed unit vector and a uniformly random point of radius s in R⁴, s∈[0,1]. Lavault's Lemma 1 gives the absolutely uniformly convergent series
$$F(s)={}_2F_1(-1/2,-3/2;2;s^2)=\sum_{k=0}^\infty c_k s^{2k},$$
with c_k=(-1/2)_k(-3/2)_k/[(2)_k k!]. Its first coefficients are c_0=1, c_1=3/8, c_2=−1/64, and every c_k for k≥2 is strictly negative (exactly one negative factor in the first rising factorial and exactly two in the second). Set P(s)=1+3s²/8−s⁴/64. The pointwise bound F≤P immediately gives an upper bound for the mean distance M_bar when the spherical mean over radii u≥v is u F(v/u).

For the difference of boundary potentials, pointwise truncation alone would not suffice, because F appears with two signs. The key is the following integral sign property. For h∈(0,1), k≥0, define
$$I_k(h)=\int_h^1 s^3[s^{2k}-h^{2k}s^{1-2k}]\,ds.$$
Then I_k(h)≥0 for every k. Indeed set L=−log h and s=e^−t. For the second integral after this substitution also reverse t↔L−t. The difference becomes
$$I_k(h)=\int_0^L e^{-2kt}\,[e^{-4t}-e^{-5(L-t)}]dt.$$
The bracket is positive for t<5L/9 and negative for t>5L/9, with nonnegative unweighted integral
$$(1-e^{-4L})/4-(1-e^{-5L})/5=\int_0^L(e^{-4t}-e^{-5t})dt\ge0.$$
Multiplying by the decreasing positive function e^−2kt preserves this integral sign: on the positive part the weight is at least its value at 5L/9, and on the negative part the weight is at most that value. This proves the assertion. For h=0 the conclusion follows by taking the limit in each expression (I_0=1/4−1/5, I_k=1/(4+2k) for k>0); our derivative proof uses h>0 only.

Using the spherical mean formula for the boundary potentials gives
$$\bar U(1)-\bar U(h)=\frac{4}{1-h^4}\int_h^1 s^3[F(s)-sF(h/s)]ds=\frac{4}{1-h^4}\sum_{k\ge0}c_k I_k(h).$$
The series interchange is justified by absolute uniform convergence of F and h/s∈[0,1]. As all higher coefficients beyond k=2 are negative and every I_k≥0, the truncation at k=2 now provides an upper bound for this difference as well as for the mean itself.

### 6.3. Exact rational comparison
Integrating the three-term truncation against the shell radial density yields the following simple polynomial bounds, for all 0<h<1:
$$\bar M\le M_+(h)=\frac{m(h)}{2160(1-h^4)^2},\qquad q\le q_+(h)=\frac{w(h)}{1920(1-h^4)(1-h^2)},\tag{19}$$
where
$$m(h)=2385-3456h^4-1440h^6+135h^8+2376h^9,$$
$$w(h)=849-960h^2-1800h^4+2376h^5-480h^6+15h^8.$$
To verify (19) explicitly, for M_bar integrate first over the ordered radii h≤v≤u≤1 and double, using the truncated polynomial u P(v/u):
$$M_+(h)=\frac{32}{(1-h^4)^2}\sum_{k=0}^2\frac{c_k}{4+2k}\left[\frac{1-h^9}{9}-h^{4+2k}\frac{1-h^{5-2k}}{5-2k}\right].$$
For q use the sign-preserving truncation just established:
$$q_+(h)=\frac{4}{(1-h^4)(1-h^2)}\sum_{k=0}^2c_k\left[\frac{1-h^{4+2k}}{4+2k}-h^{2k}\frac{1-h^{5-2k}}{5-2k}\right].$$
Substitution of c_0=1,c_1=3/8,c_2=−1/64 gives the stated m,w. Both bounds are positive because they dominate positive M_bar,q.

The key exact polynomial identity is
$$2160\cdot1920(1-h^4)^3(1-h^2)-2m(h)w(h)=(1-h)^4 R(h),$$
where
$$\begin{aligned}
R(h)={}&97470+389880h+1406700h^2+3677400h^3+9744138h^4\\
&+10815552h^5+8641080h^6+4970160h^7-1513350h^8\\
&+262872h^9+686988h^{10}+1551960h^{11}-289170h^{12}-71280h^{13}.
\end{aligned}$$
This identity follows by direct multiplication. Every negative term is dominated by a preceding positive term for 0≤h≤1:
4970160h⁷−1513350h⁸≥0 and
1551960h¹¹−289170h¹²−71280h¹³≥0.
All remaining coefficients are nonnegative, and the constant is positive. Therefore R(h)>0 on [0,1], giving
$$2\bar M q\le 2M_+(h)q_+(h)<1\quad(0<h<1).$$
By (18), J'(x)>0 for every x>0, proving the strict monotonicity along annuli. The only minimizing shell is the ball at x=0. The global annulus theorem of Section 3 turns this scalar strict comparison into unique global shape.

The ball's exact mean distance 16384/(4725π) follows from the prior source Theorem 2(1), Eq. (5), with d=4:
$$M(B_4)=\frac89\frac{\Gamma(3)\Gamma(5)}{\Gamma(7/2)\Gamma(9/2)}=\frac{16384}{4725\pi}.$$
Its second moment is 2d/(d+2)=4/3. The elementary expression in the theorem follows. No new spherical integration formula is claimed; the new mechanism is the positivity of the coefficient weights in the boundary-potential difference, which makes a low-degree truncation rigorous for the derivative comparison.

### 6.4. Exact audit aids
The following small integer polynomial operations independently reproduce the two identities, with coefficient arrays in increasing degree order; no floating arithmetic is used.
```python
from fractions import Fraction as F
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def sc(a,k): return [k*x for x in a]
def mon(i,c): return [0]*i+[c]
def terms(xs):
    a=[]
    for i,c in xs: a=add(a,mon(i,c))
    return a
m,w=[],[]
for k,c in enumerate([64,24,-1]):
    a,b=4+2*k,5-2*k
    m=add(m,terms([(0,F(c*1080,a*9)),(9,-F(c*1080,a*9)),
                    (a,-F(c*1080,a*b)),(9,F(c*1080,a*b))]))
    w=add(w,terms([(0,F(c*120,a)),(a,-F(c*120,a)),
                    (2*k,-F(c*120,b)),(5,F(c*120,b))]))
assert m==[2385,0,0,0,-3456,0,-1440,0,135,2376]
assert w==[849,0,-960,0,-1800,2376,-480,0,15]
f4=[1,0,0,0,-1]
f2=[1,0,-1]
H=add(sc(mul(mul(mul(f4,f4),f4),f2),2160*1920),sc(mul(m,w),-2))
R=[97470,389880,1406700,3677400,9744138,10815552,8641080,
   4970160,-1513350,262872,686988,1551960,-289170,-71280]
assert H==mul([1,-4,6,-4,1],R)
```


## 7. Dimension two: the disk is the unique global minimizer

### 7.1. A sharp distance-mean bound from the scalar Gini inequality

For a real random variable Z of finite variance, with independent copy Z' and quantile function Q on (0,1), one has
$$\mathbb{E}|Z-Z'|=2\int_0^1(2u-1)Q(u)\,du
\le \frac{2}{\sqrt3}\sqrt{\operatorname{Var}Z}. \tag{20}$$
The identity follows by integrating |Q(u)−Q(v)| over the unit square, using monotonicity of Q. The inequality is Cauchy–Schwarz after subtracting the mean, since ∫(2u−1)du=0 and ∫(2u−1)²du=1/3. This is the classical sharp Gini mean difference inequality; see Pham Xuan Binh, *Acta Mathematica Vietnamica* 36 (2011), 685–694, for the scalar bound. We include the proof so the application is self-contained.

For any centered planar probability measure of finite second moment, let X,Y be independent samples and θ a unit direction. Apply (20) to Z=θ·X and average over uniform θ. The average absolute projection of a planar vector of length D is 2D/π, and the mean directional variance equals E|X|²/2=S/4. Cauchy–Schwarz in θ therefore gives
$$\frac{2}{\pi}M\le\frac{2}{\sqrt3}\int_{\mathbb{S}^1}\sqrt{\operatorname{Var}(\theta\cdot X)}\,d\sigma(\theta)
\le\sqrt{\frac{S}{3}},\qquad M^2\le\frac{\pi^2}{12}S. \tag{21}$$
Here σ is uniform probability on the unit circle. In fact (21) is sharp without the density cap: project a uniform sphere of radius R in R³ orthogonally onto the plane. Its projection in every planar line is uniform on [−R,R], giving equality in both inequalities. The cap excludes this singular-at-the-edge density, but sharpness is not needed for the following argument.

### 7.2. The density cap and strict radial monotonicity of the minimizing potential

Take a centered relaxed minimizing probability μ from Lemma 2.2 in d=2. It is radial by Lemma 3.1. The unit disk is an admissible trial, with S=1 and M=128/(45π), the d=2 case of the ball-mean formula in Lavault Eq. (5). Hence
$$J(\mu)\le 1-\left(\frac{128}{45\pi}\right)^2
<\frac{12}{\pi^2}-1.$$
The strict inequality is equivalent to 2π²<12+16384/2025 and follows, for example, from π<22/7. By (21),
$$J(\mu)=S-M^2\ge \left(\frac{12}{\pi^2}-1\right)M^2,$$
so M<1.

For any x in the plane,
$$W(x)=\int_{\mathbb{R}^2}|x-y|^{-1}\rho(y)dy\le \frac1\pi\int_{|z|\le 1}|z|^{-1}dz=2. \tag{22}$$
Indeed the mass-one densities under the cap 1/π maximize the integral against the strictly radially decreasing kernel centered at x by placing that mass at full cap on the unit disk around x. Equivalently subtract the kernel value at radius one and compare the signs inside and outside that disk. The integral is finite because the singularity 1/|z| is locally integrable in dimension two.

The identity ΔU=W remains valid in two dimensions, and the same kernel differentiation justification as in Section 3 gives
$$\frac{U'(r)}r=\int_0^1tW(tr)dt\le1.$$
Thus, for the minimizing potential of Lemma 3.2,
$$\frac{V'(r)}r=2-2M\frac{U'(r)}r\ge2-2M>0\qquad(r>0).$$
The potential is strictly increasing, so its threshold level set has Lebesgue measure zero and its sublevel set is a centered disk. By the bathtub condition (4), μ is the full-cap uniform probability on that disk; by mass one the radius is one. Every relaxed minimizer has this form up to translation, and the disk is an original admissible set. Theorem A in dimension two and the d=2 clause of Theorem B follow. Together with Sections 3, 4 and 6 this completes the claimed global convexity phase in all dimensions d≥2.

## 8. Exact scope, antecedents, and remaining questions
The structural minimization and relaxation-attainment arguments answer Lavault §7 Question 2 and the single-annulus/existence clause of Question 3 for every d≥5; the uniform asymptotic establishes the optimizing-width clause of Question 3 for every choice of globally minimizing annuli. Theorem B answers all three low-dimensional parts of Question 1, using the separate planar estimate of Section 7 and strict annulus comparisons in dimensions three and four. Together with the source's interval theorem in d=1, this identifies exactly which dimensions have a convex minimizer: d≤4. The source does not require uniqueness of the positive scalar minimizing radius in any fixed d≥5, and we make no such claim.

The source already gives the ball's strict cavitation instability for d≥5, the classical conditional-negative-type ingredient, and the asymptotic Ψ minimizer among fixed bounded radial profiles. Those are antecedents, not new discoveries. The shape result's distinct steps are the coercivity and density relaxation, strict rotational averaging, use of the radial superharmonic potential to obtain bang-bang annular saturation, and the combination of the classical planar Gini projection estimate with a density-cap inverse-distance bound, together with the true optimizer asymptotic via uniformity and thin-shell exclusion. Related attractive–repulsive interaction studies include Davies, Lim and McCann, *Classifying minimum energy states for interacting particles: spherical shells*, SIAM J. Appl. Math. 82 (2022), 1520–1536, arXiv:2107.11718; and Burchard, Choksi and Topaloglu, *Nonlocal shape optimization via interactions of attractive and repulsive potentials*, Indiana Univ. Math. J. 67 (2018), 375–395, arXiv:1512.07282. These concern related fixed-kernel interaction minimization and density constraints, whereas the present problem has the endogenous distance mean M in its variance objective. No priority is asserted over their classical variational machinery.

Initial priority screen: actual Steinerberger March 2026 list and Lavault December 20, 2026 full primary PDF verified, including the precise open questions. Own repository exact Hexagon2612.04687 and aiXiv2612.07587 queries find no matches. Current targeted searches identify Lavault's own Q2/Q3 and prior local/pointwise results, not a matching subsequently resolved global structural theorem. Independent cold mathematical reviews of the structural, d=3, d=4, planar, and asymptotic components and current/historical source-specific priority checks were completed. The classical Gini and fixed-profile results are credited rather than claimed as new.
