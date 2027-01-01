# Schenker's no-static-disorder diffusion conjecture without potential smoothness

Blake Stone — 1 January 2027

## Abstract

The preceding manuscript proved Schenker's 2015 almost-sure unaveraged diffusion conjecture in his original colored periodic-Brownian potential model without static disorder, imposing additional smoothness of the local potential function to construct environment-localized Fourier correctors. Here we remove that additional regularity assumption: every bounded measurable potential of positive Haar variance, hence in particular the source's piecewise continuous potential, satisfies the full almost-sure no-static-disorder conclusion. The key replacement is a finite-dependency cutoff estimate for the augmented semigroup, coupled with dimension-free Brownian heat derivative smoothing; no derivative of the potential occurs. The random-static-disorder quenched conjecture remains outside the proof.

## 1. Exact new claims

Let \(\alpha_x(t)\) be independent stationary Brownian motions on the unit circle as in Schenker [1, Eq. (1.3)]. Consider their nearest-neighbor tight-binding dynamics (Eq. (1.1))
\[
 i\partial_t\psi_t(x)=\sum_{|e|_1=1}\psi_t(x+e)
           + U(x)\psi_t(x)+g v(\alpha_x(t))\psi_t(x),\qquad g>0,
\tag{1}
\]
in any dimension d≥1, with real bounded v of positive Haar variance. For merely measurable v the bounded Hamiltonian is strongly measurable along the sample path; its norm-preserving integral solution exists as in [2, §1].

**Theorem 1.** If \(U\equiv0\), the exact a.s. conclusion of Schenker's Conjecture 1.3 holds for every such v, with no derivative assumptions. On a single probability-one event, for every normalized square-summable initial wave and all compact macroscopic time intervals, its rescaled probability measures converge uniformly weakly to the deterministic Gaussian heat profile of [1, Theorem 1.1] for \(\lambda=0\).

This strengthens [2, Theorem 1], whose proof and quantitative collision estimate [2, Theorem 2] we retain. The new technical ingredient is a potential-regularity-free localized resolvent (rather than differentiating v in [2, §5]), proved below. Afterwards the stochastic scaling/error argument of [2, §§6–7] applies with all its norm hypotheses verified.

## 2. Modified gap without differentiating v

First take U≡0 in (1). Use the one-copy Fourier fiber \(\mathscr H=L^2(\mathbb P_\alpha;\ell^2(\mathbb Z^d))\) and generator \(\mathcal L_0=-B+\mathcal A_0\) of [2, Eq. (16)]. Let P be environment constants, Q its complement, and \(f_*(\alpha,r)=1_{\{r=0\}}\) the identity vector. The hopping cancels on P at zero Fourier momentum, and \(P\mathcal A_0P=0\). The true coupling from P to Q is \(K_v p=ig(v(\alpha_0)-v(\alpha_r))p(r)\). We do not differentiate this operator.

Choose a real smooth circle function w with \(\operatorname{Cov}(w,v)>0\), possible by density and positive variance. Use instead the *test* map \(K_w p=ig(w(\alpha_0)-w(\alpha_r))p(r)\). On the subspace \(p\perp f_*\), independence gives
\[
 \operatorname{Re}\langle K_w p,K_v p\rangle
                      =2g^2\operatorname{Cov}(w,v)\|p\|^2\ge c\|p\|^2.
\tag{2}
\]
Both \(K_w\) and \(BK_w\) are bounded because w is smooth and each component involves at most two environment coordinates. For a solution \(f=p+q\perp f_*\), differentiate the equivalent norm
\(\|f\|^2-\epsilon\operatorname{Re}\langle K_w p,q\rangle\).
Its cross derivative has the positive term in (2) and errors at most \(C(\|q\|^2+\|p\|\|q\|)\), using the same computation as [2, §4] but with \(K_v p\) in the q evolution and \(K_w p\) only in the cross test. The B term moves B to the smooth test \(K_w p\); no derivative of v is taken. The product-circle Brownian gap and Young inequality then give exactly the exponential estimate [2, Eq. (18)]
\[
 \|e^{t\mathcal L_0}f\|_2\le C e^{-ct}\|f\|_2,
                         \quad f\perp f_* .
\tag{3}
\]
All generator-domain and approximation arguments are unchanged because v multiplication remains bounded and skew-adjoint. Thus the genuine no-static augmented gap needs only positive Haar variance of bounded v, not smoothness.

## 3. Exponential dependency cutoffs and a localized inverse in the rough potential case

We now establish every norm required by the stochastic corrected-observable argument [2, §§6–7], without differentiating v. Fix \(p\ge2\) and let \(E_p=L^p(\mathbb P_\alpha;\ell^2(\mathbb Z^d))\). For an integer R≥0 define the projection
\[
 (\Pi_R f)(\alpha,r)=1_{\{|r|_1\le R\}}
          E[f(\cdot,r)\mid \alpha_z,\ |z|_1\le R](\alpha).
\tag{4}
\]
It is a contraction in \(E_p\) by conditional Jensen with the Hilbert norm. The projections are nested, commute with B and its semigroup, and preserve only environment coordinates in the indicated ball and relative indices in that ball. Call f **exponentially cutoff-local in \(E_p\)** if there are constants \(C_f,a_f>0\) such that
\[
 \|(I-\Pi_R)f\|_{E_p}\le C_f e^{-a_f R}
                              \qquad(R=0,1,\ldots).
\tag{5}
\]
This is a condition on environment dependency and lattice support, not just relative coordinate decay. Finite-cylinder functions of bounded r-support belong to this class. A finite linear combination of the hopping shifts used in \(\mathcal A_k\) maps this class into itself: each shift sends \(\operatorname{Ran}\Pi_R\) into \(\operatorname{Ran}\Pi_{R+1}\), has uniformly bounded \(E_p\)-norm, and applying it to \(\Pi_{R-1}f\) gives a \(\Pi_R\)-measurable function, leaving only the exponentially small complement. In fact multiplication by \(v(\alpha_0)-v(\alpha_r)\), bounded and independent of any further coordinates, preserves \(\operatorname{Ran}\Pi_R\). Thus for the full bounded \(\mathcal A_0\),
\[
 \mathcal A_0(\operatorname{Ran}\Pi_R)\subseteq\operatorname{Ran}\Pi_{R+1},
 \qquad \|\mathcal A_0\|_{E_p\to E_p}\le C,
\tag{6}
\]
with C depending on the model but not p. No derivatives of v enter (6).

Let \(S_t=e^{t(-B+\mathcal A_0)}\). Its bounded-perturbation Dyson expansion around the product heat semigroup has nth term norm at most \(C^n t^n/n!\) on \(E_p\), because each heat factor is a contraction. If \(f\in\operatorname{Ran}\Pi_{R_0}\), the nth term lies in \(\operatorname{Ran}\Pi_{R_0+n}\) by (6) and heat preservation. For any fixed \(a>0\), the tail series therefore gives
\[
 \|(I-\Pi_R)S_t f\|_{E_p}
 \le 2e^{-a(R-R_0)}e^{Ce^a t}\|f\|_{E_p},\quad R\ge R_0.
\tag{7}
\]
Indeed the terms with \(n\le R-R_0\) vanish after \(I-\Pi_R\) and the exponential generating function bounds the remaining factorial tail. For an exponentially cutoff-local general f, take \(R_0=\lfloor R/2\rfloor\) and split \(f=\Pi_{R_0}f+(I-\Pi_{R_0})f\). Apply (7) to the first and the bound \(\|S_t\|\le e^{Ct}\) to the second. Thus for some positive \(a_1\) and finite C,
\[
 \|(I-\Pi_R)S_t f\|_{E_p}\le C_f e^{Ct-a_1R}.
\tag{8}
\]

We next establish a gradient analog without differentiating \(\mathcal A_0\). The product-circle heat estimate of [2, Eq. (22)] remains dimension-free:
\(\|\nabla e^{-tB}h\|_{L^p(\ell^2_{r,z})}\le t^{-1/2}\|h\|_{E_p}\)
for p≥2, by the Gaussian-increment Bessel proof. The unweighted \(E_p\) Duhamel formula and boundedness of \(\mathcal A_0\) therefore give
\[
 \|\nabla S_t h\|_{L^p(\ell^2_{r,z})}
 \le C(t^{-1/2}+\sqrt t)e^{Ct}\|h\|_{E_p}
 \le C t^{-1/2}e^{C't}\|h\|_{E_p},\qquad t>0.
\tag{9}
\]
For the first bound the integral of \((t-s)^{-1/2}e^{Cs}\) is at most \(2\sqrt t e^{Ct}\). Passing the gradient through that Bochner integral uses its closedness and the integrable norm bound. This proves (9) even for rough h and rough v.

To recover **spatially localized** gradients, compare with the projected semigroup
\[
 S_t^{(R)}=e^{t(-B+\Pi_R\mathcal A_0\Pi_R)}.
\tag{10}
\]
It preserves \(\operatorname{Ran}\Pi_R\). For \(f\in\operatorname{Ran}\Pi_{R_0}\), \(R_0<R\), the exact Duhamel difference is
\[
 S_t f-S_t^{(R)}f=
  \int_0^t S_{t-s}(I-\Pi_R)\mathcal A_0 S_s^{(R)}f\,ds .
\tag{11}
\]
This follows from the two-generator perturbation identity and the fact that \(S_s^{(R)}f\in\operatorname{Ran}\Pi_R\). The projected Dyson series has the same factorial bound as before, and each term of order n lies in \(\operatorname{Ran}\Pi_{R_0+n}\) (applying \(\Pi_R\) cannot enlarge support/dependency). Thus the defect in (11) vanishes for every term with \(n\le R-R_0-1\), by (6). Its norm is bounded by
\[
 \|(I-\Pi_R)\mathcal A_0 S_s^{(R)}f\|_{E_p}
                   \le C e^{Cs-a(R-R_0)}\|f\|_{E_p}.
\tag{12}
\]
Using (9) on the S factor in (11) and integrating the resulting locally integrable square-root singularity gives
\[
 \|\nabla(S_t-S_t^{(R)})f\|_{L^p(\ell^2_{r,z})}
                \le C\sqrt t e^{Ct-a(R-R_0)}\|f\|_{E_p}.
\tag{13}
\]
This is rigorous in the weak Sobolev sense by the closed gradient, just as (9). The approximate solution \(S_t^{(R)}f\) has gradient zero whenever \(|r|>R\) or \(|z|>R\). Therefore (13) bounds the exact gradient tail outside that pair ball. For f satisfying (5), again take \(R_0=\lfloor R/2\rfloor\); the initial residual gradient is controlled by the unweighted smoothing (9) applied to \((I-\Pi_{R_0})f\). Combining the two yields, for some positive \(a_2\),
\[
 \left\| \left(\sum_{\max(|r|,|z|)>R}
              |\partial_z S_t f(\alpha,r)|^2\right)^{1/2}\right\|_{L^p}
                \le C_f t^{-1/2}e^{Ct-a_2R},\qquad t>0.
\tag{14}
\]
Here \(\sqrt t\le t^{-1/2}e^t\) absorbs the polynomial in t, and the constants include small R cases. Crucially the argument involved no derivative of the bounded potential.

Taking shell sums in (8),(14) proves weighted propagation bounds for some \(\eta>0\), in the notation [2, Eq. (19)]:
\[
 \|S_t f\|_{p,2\eta}\le C_f e^{Ct},\qquad
 \|\nabla S_t f\|_{p,\eta}\le C_f t^{-1/2}e^{Ct}.
\tag{15}
\]
To see this explicitly, on the shell where \(R<|r|\le R+1\), the coefficient weight factor \(e^{2\eta|r|}\) (inside the \(\ell^2\) norm, i.e. its unsquared value) is at most \(e^{2\eta(R+1)}\); the norm of these r components is bounded by (8) at R, since \(\Pi_R f\) has no such entries. Sum the shell estimates by the triangle inequality in \(L^p(\ell^2)\) with \(2\eta<a_1\). Similarly a shell of \(\max(|r|,|z|)\) has gradient weight \(e^{\eta(|r|+|z|)}\le e^{2\eta(R+1)}\), and (14) sums if \(2\eta<a_2\). The finite initial shells use the unweighted coefficient bound and (9). In particular the derivative singularity at t=0 is integrable.

The product-circle hypercontractivity argument of [2, §5] uses only boundedness of \(\mathcal A_0\) on every unweighted \(E_q\), uniformly over q, and the spectral gap. Those hold by (6),(3). Thus for \(f\perp f_*\) the unweighted coefficient \(E_p\) norm decays exponentially after a fixed \(t_p\), and by the unit-time version of (9) so does the unweighted gradient norm after \(t_p+1\). Interpolate these decaying estimates with (15), reducing the positive weight to a sufficiently small multiple so the total exponent is still negative; the same pointwise Hölder/Lp interpolation as in [2, Eq. (23)] applies. Consequently
\[
 \|\mathcal R_0 f\|_{p,\eta'}+
 \|\nabla\mathcal R_0 f\|_{p,\eta'}<\infty,\qquad
 \mathcal R_0 f=\int_0^\infty S_t f\,dt,\quad f\perp f_*,
\tag{16}
\]
for some \(\eta'>0\), whenever f is exponentially cutoff-local in \(E_p\). The possible \(t^{-1/2}\) factor near zero is integrable. Moreover \(\mathcal R_0 f\) itself is exponentially cutoff-local in \(E_p\). Indeed for large t the unweighted tail in (8) also obeys the exponentially decaying bound \(2\|S_t f\|_{E_p}\le C e^{-ct}\), and the minimum of that bound and (8) is at most their product with exponents \((1-\theta),\theta\) for sufficiently small \(\theta>0\). Integrating gives \(\|(I-\Pi_R)\mathcal R_0 f\|_{E_p}\le C e^{-a'R}\). The finite early interval uses (8). Finally by closedness of the generator, \(\mathcal L_0\mathcal R_0 f=-f\), so \(B\mathcal R_0 f=\mathcal A_0\mathcal R_0 f+f\) has some finite positive weighted coefficient norm (both fields are cutoff-local; the direct finite-shift/multiplication bound suffices). Thus the inverse gives every B-graph and localized environment derivative norm required for Itô evaluation in [2, §6].

We have not invoked a weighted derivative bound involving v', which is unavailable for a piecewise continuous v. The local projection propagation (6), heat smoothing and the discarded-boundary Duhamel estimate (11) are the replacement.

## 4. Completion of the no-static conjecture

We can apply the corrector construction [2, Eqs. (24)–(26)] unchanged. To explicitly check its hypotheses now: \(L_j f_*\) is a finite-r, environment-constant function, hence exponentially cutoff-local. Equation (16) gives a first corrector \(f_j\) with positive weighted coefficient, B-image, gradient norms and still exponentially cutoff-local. Finite Fourier derivative shifts \(L_j,L_{jl}\) preserve that dependency condition by (6), so the source \(h_{jl}-c_{jl}f_*\) for the second corrector is also cutoff-local. Applying (16) a second time gives that \(f_{jl}\), its B-image and its gradient have finite weighted norms. For any fixed large \(p>4d+4\), choose the minimum of the finitely many positive weight exponents. Boundedness of hopping and multiplication on the **coefficient** norm then gives the same residual \(O(|k|^3)\) after the second-order corrector cancellation. Neither a derivative of the residual nor a derivative of v is required in [2, §6.4]'s martingale error bounds: only the derivatives of the corrector itself enter the stochastic coefficients. Those have been proved here.

The wave equation (1) with bounded measurable v retains the deterministic weighted propagation estimate [2, Eq. (27)] since the diagonal real potential is merely multiplied and commutes with the spatial weights; norm preservation and the stochastic product with the environment require only an absolutely continuous wave path. All remaining steps of [2, §§6.2–7] therefore apply exactly as stated. To recall the important norm matching, the environment derivative envelope at fixed time has pth moment \(O(|k|^p T^d)\) by stationarity and exponential localized derivative sums; the ordinary and B-image norms just proved give the endpoint supremum envelope \(O(|k|^p T^{d+1})\) using unit-time Itô graph approximation. The derivative coefficient in the corrected-observable martingale has absolute square bounded by the squared envelope times \(I(t)\) plus the deterministic exponentially small propagation tail, by its spatial convolution representation. Hölder and the actual colored collision estimate [2, Theorem 2] yield the same \(O(|k|^2 T^{1/2+(2d+1)/p})\) expected variation as [2, Eq. (37)]. The drift residual and endpoint correction satisfy the same smaller errors. Setting \(k=\theta/\sqrt T\) gives a polynomially decaying error uniform in macroscopic time and with polynomial theta constants. Gaussian frequency integration yields tightness uniformly in time along dyadic scales, Borel–Cantelli and scaling interpolate to all T, and the linear norm-preserving dynamics extend the result simultaneously to every normalized \(\ell^2\) initial wave. These steps are the full quantitative argument of [2, §§6–7], applied with its hypotheses actually verified.

By comparing the expectation of this corrected limit with the already established annealed Theorem 1.1 of [1] (and its general Theorem 2.1 for bounded measurable v), the quadratic heat coefficient is exactly its \(D(g,0)/(2d)\). The actual source Assumption 2.7 imposes bounded measurable v, mean zero after an immaterial constant shift, and the nondegeneracy (2.9) for \(B^{-1}v\). In this independent-circle example, after subtracting the Haar mean, \(B^{-1}v(\alpha_x)\) is a centered one-circle function of site x alone and is nonzero by positive variance and injectivity of the inverse on the mean-zero subspace. Its distinct-site cross covariance is exactly zero. Thus the left side of source (2.9) is the fixed positive \(2\|B^{-1}(v-Ev)\|_2^2\) for every nonzero displacement. The remaining source assumptions are the same bounded nearest-neighbor hopping and product-circle Brownian gap already verified, with trivial static space when \(\lambda=0\). Thus Theorem 1 holds for every bounded v of positive Haar variance, including the full piecewise continuous class of [1, Eq. (1.3)] (with its natural nonconstant-in-measure interpretation). This is the exact no-static-disorder case of the source conjecture, now without the earlier additional smoothness hypothesis.

## References and scope

[1] J. Schenker, *Diffusion in the mean for an ergodic Schrödinger equation perturbed by a fluctuating potential*, Commun. Math. Phys. 339 (2015), 859–901, DOI 10.1007/s00220-015-2432-7, https://arxiv.org/abs/1406.4932. Actual example (1.1)–(1.3) and Conjecture 1.3 no-averaging question.

[2] B. Stone, *Almost-sure diffusion in Schenker's colored random Schrödinger model without static disorder*, January 1, 2027. Prior manuscript, smooth-colored original proof and shared exact collision bound. Immutable paper: https://github.com/blakestone-x/math/blob/2cabd65f6b70b7110f082fa45810d52489bf1f9c/Mathematical-Physics/Schenker-ColoredRandomSchrodinger-NoStaticDisorder-AlmostSureDiffusion-CommonNoiseCollision-20270101/paper.md . We replace only its environmental gap-test and localized inverse; no derivative of v remains in the argument.

Nonconstant means positive Haar variance; changing v only on a Haar-null set is not a new random potential. This addresses the complete bounded piecewise-continuous local fluctuation class of [1] in its no-static example. No random-static quenched heat-profile claim is made. Two independent reviewers and a separate full proof verification reconstructed the smooth covariance test, localized Dyson cutoff and projected Duhamel derivative estimate, weighted shell/resolvent summation and the two corrector steps. The actual source assumptions and bounded-measurable nondegeneracy were checked separately. No substantive mathematical blocker was identified. Current source and repository searches did not locate a matching almost-sure no-static bounded-measurable result; the annealed source and the preceding smooth-case proof are credited.
