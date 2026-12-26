# Spectral heat content of subordinate killed Brownian motion: complete subcritical expansion and coefficient corrections

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `a3a3ed187b0c9a71cf53ea856e4feeec5c6a1f42b79f1679225c91c74dcf85aa`. No external peer review or settled priority. The 2019 primary title is Small time asymptotics of spectral heat contents for subordinate killed Brownian motions related to isotropic α-stable processes; the 2022 correction is explicitly to arXiv v2, not independently checked against the journal final.

Internally audited mathematical proof. 26 December 2026. Mathematical statement and cited source correction only; no accepted erratum, priority or peer-review claim. This companion is separate from the killed symmetric stable model: here the Brownian motion is killed before subordination, so the operator is the spectral fractional Dirichlet Laplacian.

## 1. Source and scope

Hyunchul Park, Higher order terms of the spectral heat content for killed subordinate and subordinate killed Brownian motions related to symmetric alpha-stable processes in R, Potential Analysis 57 (2022), 283–303, arXiv:2005.12845v2, https://arxiv.org/pdf/2005.12845v2. Remark 1.3 explicitly asks for the third term for both models when alpha is in (0,1). The claims under examination below are the exact arXiv v2 equations (1.3), (1.4), Lemmas 4.2 and 4.9; do not claim a journal erratum without checking the final edition.

Park and Song, Spectral heat content for subordinate killed Brownian motions, Bull. London Math. Soc. 51 (2019), 371–384, DOI 10.1112/blms.12235, arXiv:1804.03622, final author-hosted paper https://rsong.web.illinois.edu/pages/shcsksbm.pdf. Theorem 1.2 and Lemma 3.8 concern the third term for alpha greater than one; the proof and final displayed limit in Lemma 3.8 are examined explicitly below. Leading terms are not new. Classical Tauberian theory, the subordinator density and spectral expansion are prior tools.

Conventional searches of the exact title, DOI and cited lemma found no accepted correction or direct match for the full subcritical law below. This is provisional, not a priority claim. Kobayashi–Park arXiv:2007.05776 studies leading time-change asymptotics; Park arXiv:2110.08238 concerns fractal boundaries. The killed-stable model is distinct and treated in the companion Acuna–Valverde–Park–Song review notes; do not transfer coefficients between the two models.

## 2. Setup and complete theorem

Let D be a nonempty bounded uniform C^{1,1} domain in R^d, d≥1, P its perimeter (in dimension one, the number of endpoints). Let Brownian motion W have generator Delta, and A be the positive Dirichlet Laplacian. Set

\[
 F(s)=|D|-\langle 1,e^{-sA}1\rangle,\quad
 b=2P/\sqrt\pi,\qquad C=b/\sqrt\pi=2P/\pi.
\]

The classical Brownian heat-content estimate is \(F(s)=b\sqrt{s}+O(s)\) at zero, in the normalization used by Park–Song (2019), Eq. (1.1). It also follows directly for intervals from reflection and the exponentially small cross-both contribution proved below. We use this classical estimate as a credited input. The proof works for any bounded D for which this estimate holds. The spectral measure \(\mu\) of the vector 1 for A is finite, of mass |D|; it is supported in (0,infinity) by Poincare. Hence

\[
 F(s)=\int(1-e^{-s\lambda})\,\mu(d\lambda)
\]
is strictly increasing for s>0 and bounded by |D|.

For alpha in (0,2), put beta=alpha/2 and let S_t be a beta-stable subordinator independent of W, with Laplace transform \(E e^{-z S_t}=e^{-tz^\beta}\). Define subordinate-killed loss
\[
 L_\alpha(t)=|D|-\langle1,e^{-tA^\beta}1\rangle
 = E F(S_t)=\int(1-e^{-t\lambda^\beta})\,\mu(d\lambda).
\]
These identities are exact by spectral calculus/Tonelli. The Levy density is
\[
 \nu_\beta(ds)=\frac{\beta}{\Gamma(1-\beta)}s^{-1-\beta}\,ds.
\]

**Theorem.** For all alpha in (0,1), put q=1/alpha>1, and \(M_j=\int\lambda^{j\beta}\mu(d\lambda)\). They are finite exactly for positive integer j<q. For noninteger q and k=floor q,
\[
 L_\alpha(t)=\sum_{j=1}^k\frac{(-1)^{j-1}}{j!}M_j t^j+
 C\Gamma(1-q)t^q+o(t^q).
\]
For integer q=k≥2,
\[
 L_\alpha(t)=\sum_{j=1}^{k-1}\frac{(-1)^{j-1}}{j!}M_j t^j+
 \frac{(-1)^{k-1}C}{(k-1)!}t^k\log(1/t)+o(t^k\log(1/t)).
\]
For each finite moment,
\[
 M_j=\frac{j\beta}{\Gamma(1-j\beta)}
 \int_0^\infty F(s)s^{-1-j\beta}\,ds.
\]

In particular the third term of the heat content itself is the opposite sign of the second loss term: if alpha<1/2, the loss is \(M_1t-M_2t^2/2+o(t^2)\); if alpha=1/2 it is \(M_1t-Ct^2\log(1/t)+o(t^2\log(1/t))\); if 1/2<alpha<1 it is \(M_1t+C\Gamma(1-1/\alpha)t^{1/\alpha}+o(t^{1/\alpha})\).

At alpha=1,
\[
 L_1(t)=\frac{2P}{\pi}t\log(1/t)+t B_D+o(t),
\]
where gamma_E denotes Euler's constant and
\[
 B_D=\frac{1}{2\sqrt\pi}\left[
 \int_0^\infty (F(s)-b\sqrt{s}\,1_{s<1})s^{-3/2}\,ds+
 b(\log 4-\gamma_E)\right].
\]
For 1<alpha<2,
\[
 L_\alpha(t)=\frac{2P}{\pi}\Gamma(1-1/\alpha)t^{1/\alpha}
 +t\int_0^\infty (F(s)-b\sqrt{s})\,\nu_\beta(ds)+o(t).
\]
All integrals displayed are absolutely convergent. The coefficient in the last formula differs strictly from Park–Song's printed 2019 coefficient as detailed in Section 5.

## 3. Full proof below one: exact spectral tail and all finite Taylor terms

Write T(x)=mu((x,infinity)). Tonelli gives
\[
 F(s)=s\int_0^\infty e^{-sx}T(x)\,dx.
\]
The bound \(T(x)\le F(1/x)/(1-e^{-1})\le K x^{-1/2}\) holds for all x>0, since F is O(sqrt(s)) near zero and bounded at infinity. For R→infinity set \(g_R(x)=R^{1/2}T(Rx)\). Then
\[
 \int_0^\infty e^{-zx} g_R(x)\,dx
 =\frac{R^{1/2}}{z}F(z/R)\to b z^{-1/2}, \quad z>0.
\]
This elementary monotone Tauberian argument is included for self-containment. Each g_R is nonincreasing and dominated by K x^{-1/2}. From any sequence R tending to infinity, Helly diagonal selection on compact subintervals of (0,infinity) yields a further subsequence converging at continuity points to a nonincreasing function. Dominated convergence for every z>0 identifies its Laplace transform as b z^{-1/2}, which by uniqueness equals the transform of \(C x^{-1/2}\) (integral sqrt(pi/z)). Equality almost everywhere of monotone limits and continuity of the latter force convergence at 1 by squeezing nearby points. Since every sequence has such a further subsequence, 
\[
 T(x)\sim C x^{-1/2}.
\]
This is the classical Karamata Tauberian mechanism, here with an elementary proof.

Push mu forward by \(y=\lambda^\beta\), write its tail U(y). Then \(U(y)\sim C y^{-q}\), with global \(U(y)\le K y^{-q}\) and q=1/(2 beta). Layer cake implies \(\int y^j\,d\mu_\beta=j\int y^{j-1}U(y)dy\), finite exactly for j<q. The displayed formula in terms of F follows from the scalar identity \(\lambda^\gamma=\gamma/\Gamma(1-\gamma)\int(1-e^{-s\lambda})s^{-1-\gamma}ds\), for gamma=j beta<1/2, by Tonelli.

Now \(L_\alpha(t)=t\int e^{-ty}U(y)dy\). For positive integer k put \(B_k(z)=e^{-z}-\sum_{l=0}^{k-1}(-z)^l/l!\). Subtracting finite moment Taylor terms through degree k gives exact remainder \(\int_0^\infty B_k(z)U(z/t)dz\). For noninteger q with k<q<k+1, the integrand after division by \(t^q\) is dominated in absolute value by \(K |B_k(z)|z^{-q}\), integrable since its endpoint orders are \(z^{k-q}\) and \(z^{k-1-q}\). DCT gives limit \(C I\), I=integral of \(B_k(z)z^{-q}\). Integrate by parts k times: all boundary terms vanish by those same orders and the derivative Taylor orders, while \(B_k^{(k)}=(-1)^k e^{-z}\). Thus \(I=\Gamma(k+1-q)/[(1-q)(2-q)\cdots(k-q)]=\Gamma(1-q)\), proving the noninteger expansion.

For integer q=k, subtract degrees 1 through k−1. The exact remainder is \(t\int B_{k-1}(ty)U(y)dy\). Split at y=M and y=delta/t with M sufficiently large and delta sufficiently small but fixed. The portion y≤M is O_M(t^k) since B starts at order k−1 and U is bounded. The portion y≥delta/t is O_delta(t^k) by changing variables and integrating \(|B_{k-1}(z)|z^{-k}\) for z≥delta; this is integrable at infinity. In the middle,
\[
 B_{k-1}(ty)=\frac{(-1)^{k-1}(ty)^{k-1}}{(k-1)!}(1+O(\delta)),
 \qquad U(y)=C y^{-k}(1+o_M(1)).
\]
Consequently the middle contribution divided by \(t^k\log(1/t)\) tends to the coefficient \((-1)^{k-1}C/(k-1)!\), up to errors O(delta)+o_M(1), using \(\int_M^{\delta/t}dy/y=\log(1/t)+\log(\delta/M)\). Send delta to zero and M to infinity. This proves the integer expansion without a claim about terms beyond the first nonanalytic scale.

## 4. Proof at and above alpha one

The beta=1/2 subordinator density equals
\[
 g_t(s)=\frac{t}{2\sqrt\pi}s^{-3/2}\exp(-t^2/(4s)).
\]
Insert F and subtract \(b\sqrt{s}1_{s<1}\). The residual times \(s^{-3/2}\) is integrable at both endpoints because the residual is O(s) at zero and bounded at infinity. DCT applies to the residual; the subtracted integral is
\[
 \int_0^1 s^{-1}e^{-t^2/(4s)}\,ds
 =\int_{t^2/4}^\infty e^{-u}\,\frac{du}{u}
 =2\log(1/t)+\log4-\gamma_E+o(1).
\]
This proves the exact critical coefficient.

For beta>1/2, use \(F(s)=b\sqrt{s}+R(s)\), where \(R(s)=O(s)\) at zero and \(O(\sqrt{s})\) at infinity. The standard positive stable density estimate and small-time limit are \(g_t(s)/t\le K_\beta s^{-1-\beta}\) and \(g_t(s)/t\to \beta s^{-1-\beta}/\Gamma(1-\beta)\) for every fixed s>0 (equivalently the large-argument tail of g_1; credited Park–Song Eq. (2.8)). Thus \(R g_t/t\) admits integrable domination and the limit is its Levy integral. By the elementary stable moment identity \(E S_1^u=\Gamma(1-u/\beta)/\Gamma(1-u)\), u<beta, scaling gives \(b E\sqrt{S_t}=(2P/\pi)\Gamma(1-1/\alpha)t^{1/\alpha}\). The stated formula follows.

## 5. Park–Song 2019 Lemma 3.8 and Theorem 1.2: correction candidate

In the final author-hosted PDF, Lemma 3.8 evaluates the large-subordinator-time contribution, with its cutoff \(t^{-2/\alpha}=t^{-1/\beta}\) in unit-time coordinates. In our loss notation the integral in question is
\[
 I(t)=\int_{t^{-1/\beta}}^\infty F(t^{1/\beta}s)\,g_1(s)\,ds.
\]
The stated limit of I(t)/t is \(F(1)/\Gamma(1-\beta)\). In fact make the exact substitution u=t^{1/beta}s:
\[
 I(t)/t=\int_1^\infty F(u)\,g_t(u)/t\,du
 \longrightarrow \int_1^\infty F(u)\nu_\beta(du).
\]
The convergence follows by boundedness of F and the density bound just used. The difference from the printed value is
\[
 \Delta=\int_1^\infty [F(u)-F(1)]\nu_\beta(du)>0.
\]
Indeed \(\nu_\beta([1,\infty))=1/\Gamma(1-\beta)\); strict monotonicity of F proves positivity. Independently, on u∈[2,3] the difference is at least \(\int e^{-\lambda}(1-e^{-\lambda})\mu(d\lambda)>0\), so this is a quantitative analytic contradiction on every nonempty admissible domain, including any smooth ball in d≥2 covered by the theorem. The other terms (small-time residual and the Brownian leading-tail subtraction) are the same as in the printed splitting. Therefore the printed coefficient for heat *loss* is too small by Delta, or the printed coefficient for heat *content* too large by Delta. The corrected expression is the full Levy integral in Section 2. This is not an accepted erratum.

## 6. Park 2022 interval paper: a separate double-crossing error and exact independent check

Let D=(a,b), length ell=b−a. Write \(M_s=\sup_{u\le s}W_u\) with W starting at zero. The exact integrated probability of exiting through either endpoint by Brownian time s is inclusion-exclusion:
\[
 F(s)=G(s)-J(s),\quad G(s)=2\int_0^\ell P(M_s>y)dy,
\]
where \(J(s)=\int_a^b P_x(\sup_{u\le s}W_u>b,\inf_{u\le s}W_u<a)dx\). (Equality or strictness makes no difference to the integrated formula.) For every s>0 the joint event has positive probability for each interior x: demand W_{s/2}>b and W_s<a, an open positive Gaussian event. Clearly J≤ell. Near zero simultaneous crossing implies the displacement range exceeds ell, hence maximal absolute displacement from x exceeds ell/2. The reflection bound yields \(J(s)\le K\ell \exp(-c\ell^2/s)\). It follows by the same density domination, now for every 0<beta<1, that
\[
 \lim_{t\downarrow0}t^{-1}E J(S_t)=\int_0^\infty J(s)\nu_\beta(ds)=J_*>0.
\]
This directly contradicts the small-o(t) double-crossing estimates in arXiv:2005.12845v2 Lemmas 4.2 (order \(t^{1+1/\alpha}\)) and 4.9 (order \(t^2\log(1/t)\)). A subordinator jump may contain both Brownian boundary crossings; their stopping-time proof uses the subordinator-time index rather than the Brownian-time crossing instant. The positive limit above is independent of diagnosing that proof error.

For alpha>1, \(G(s)-b\sqrt{s}=-2\int_\ell^\infty P(M_s>y)dy\). Tonelli and Brownian scaling give
\[
 \int_0^\infty P(M_s>y)\nu_\beta(ds)
 =y^{-2\beta}\frac{E M_1^{2\beta}}{\Gamma(1-\beta)}.
\]
This follows by conditioning on M_1 and integrating s>y²/M_1²; it requires only the finite Gaussian moment. Integrating y over [ell,infinity) gives the order-t correction of the one-sided sum:
\[
 -\frac{2\ell^{1-\alpha} E M_1^\alpha}{(\alpha-1)\Gamma(1-\alpha/2)}
 =-\frac{2\alpha\ell^{1-\alpha}}{(\alpha-1)\Gamma(1-\alpha/2)}
 \int_0^\infty P(M_1>u)u^{\alpha-1}du.
\]
This is exactly the loss coefficient from printed Eq. (1.3). The actual loss coefficient subtracts J_* in addition. Thus the order-t heat-content coefficient is larger by J_* than the printed interval formula (a different source error from Section 5).

At alpha=1, reflection conditionally on S_1 shows \(M_{S_1}\) equals \(|W_{S_1}|\) in distribution. Subordination gives a standard symmetric Cauchy, with characteristic function \(e^{-|\theta|}\), hence the exact tail \(2\arctan(1/u)/\pi\), u>0. This also gives the all-u identity suggested in source Remark 4.8 without its large-u series. Scaling and integrating,
\[
 E G(S_t)=\frac4\pi t\int_0^{\ell/t}\arctan(1/u)\,du
 =\frac4\pi t[\log(1/t)+\log\ell+1]+o(t).
\]
The primitive is \(u\arctan(1/u)+\tfrac12\log(1+u^2)\), with limiting constant 1 after subtracting log u. Printed Eq. (1.4) is precisely this sum-only expansion: its two finite-range integrals combine to the constant term of the primitive. The actual heat loss subtracts \(J_* t\).

**Independent exact spectral calculation at alpha=1.** The interval sine eigenfunctions give eigenvalues \(\lambda_k=(\pi k/\ell)^2\), with vector-1 spectral masses \(8\ell/(\pi^2 k^2)\) for k odd and zero for k even. For t>0 termwise differentiation (absolute uniform convergence on compact t>0) gives
\[
 L_1'(t)=\frac8\pi\sum_{k\ \mathrm{odd}}\frac{e^{-(\pi t/\ell)k}}{k}
 =\frac4\pi\log\coth\frac{\pi t}{2\ell}.
\]
The log series follows by subtracting even terms from \(-\log(1-z)\), or subtracting the series at z and −z. Since \(L_1(0)=0\) and the derivative near zero is integrable,
\[
 L_1(t)=\frac4\pi t[\log(1/t)+1+\log(2\ell/\pi)]+o(t).
\]
This exact spectral proof requires neither the general geometry estimate nor the large-jump crossing analysis. In particular the omitted constant is
\[
 J_*=\frac4\pi\log(\pi/2)>0,
\]
independent of length (positive approximately 0.57497). It disproves the printed critical coefficient directly in its own source normalization. Both source corrections have passed independent internal mathematical audits; they remain correction candidates pending external assessment.

## 7. Relation to killed-stable model and research status

Killing after stable subordination instead gives the exterior Dirichlet fractional Laplacian, and does not measure Brownian double-crossing over skipped subordinator intervals. The earlier independently audited killed-stable notes give second-loss corrections for alpha<1, including alpha=1/2 coefficient \(P/(2\pi)\) in the negative log term and 1/2<alpha<1 coefficient \((\alpha P/\pi)\Gamma(1-1/\alpha)\). The present spectral-fractional coefficients are respectively \(2P/\pi\) and \((2P/\pi)\Gamma(1-1/\alpha)\); these differences are intentional, not normalization changes. The present theorem resolves the subcritical third-term question for the Brownian-first model on every bounded uniform C^{1,1} domain, and in fact yields every finite Taylor term up to the first singular scale. It additionally supplies the critical all-dimensional coefficient and corrects two distinct previous order-t formulae. It does not claim higher regular/singular expansions beyond the stated remainder, arbitrary rough domains, accepted journal errata, or established historical priority.

Prior bibliography: Park (2022) and Park–Song (2019) exact sources above; standard stable subordinator estimates and moments as credited therein; classical Tauberian theory (Bingham–Goldie–Teugels, Regular Variation, 1987). No external correspondence or edits performed.
