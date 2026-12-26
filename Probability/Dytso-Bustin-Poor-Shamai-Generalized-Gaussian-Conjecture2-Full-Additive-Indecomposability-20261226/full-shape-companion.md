# Complete additive deconvolution exclusion involving a super-Gaussian

Mathematical companion to the full proof of Dytso–Bustin–Poor–Shamai 2018 Conjecture 2. This is a short scope corollary, not a new named-problem count. Exact main theorem independently audited separately.

Let p,q>0 be finite, let α>0, and let X_r have density
\[
 f_r(x)=\frac{r}{2^{1+1/r}\Gamma(1/r)} e^{-|x|^r/2},\quad x\in\mathbb R .
\]
If max(p,q)>2, a real independent factor Y satisfying
\[
 X_p+Y\stackrel d=\alpha X_q,\qquad Y\perp X_p
\]
exists **if and only if** p=q>2, α=1, Y=0 almost surely. No assumption on Y's symmetry, moments, or density.

**Proof.** Suppose first q>p, regardless of whether both exceed 2. Choose M<∞ with P(|Y|≤M)>0. Independence and triangle inequality give for every t≥0,
\[
 \mathbb P(|\alpha X_q|>t)\ge\mathbb P(|Y|\le M)\mathbb P(|X_p|>t+M).
\]
For fixed r>0 and t≥1, the logarithm of the tail of X_r is −t^r/2+O_r(log(t+1)). This follows by substitution u=x^r/2 and the standard incomplete Gamma tail estimate, or elementarily from
\(\int_z^\infty e^{-u}u^{a-1}du=e^{-z}z^{a-1}\int_0^\infty e^{-v}(1+v/z)^{a-1}dv\sim e^{-z}z^{a-1}\)
by dominated convergence, since a=1/r>0. Consequently the left tail logarithm is −(t/α)^q/2+O(log(t+1)), while the lower bound logarithm is −(t+M)^p/2+O(log(t+1)). For q>p these estimates contradict the inequality as t→∞.

If p>2 and 0<q≤2, the characteristic function φ_p of X_p has a positive real zero. This is Dytso et al. 2017 Theorem 3 and 2018 Theorem 3, and follows also from the positive-definite density obstruction: if φ_p≥0 on the line, then Fourier inversion with Gaussian damping gives a probability Fourier representation of the normalized density exp(-|x|^p/2). Its twice differentiable second derivative at zero vanishes, forcing the representing random variable to have variance zero by Fatou on (1−cos(tx))/t², contradiction. More directly, the cited theorem supplies a sign crossing. For 0<q≤2 the characteristic function φ_q is strictly positive at every real t. This follows from the classical positive stable normal-mixture representation (West 1987; also Dytso et al. 2017 Theorem 3): the conditional characteristic functions are strictly positive Gaussians, and the mixing measure is a probability. In particular φ_p(t)φ_Y(t)=φ_q(αt) fails at a zero of φ_p, for every α>0.

Remaining possibilities have p≥q>2. If p>q, the full additive indecomposability theorem in the companion applies to every α>0, using even/odd and real/complex zero arguments. If p=q and α>1, it applies again. If p=q and α≤1, then Y has finite second moment: X_p+Y has the finite-second-moment law of α X_p and |Y|²≤2(|X_p+Y|²+|X_p|²) on the coupled space. Independence gives
\(\operatorname{Var}(Y)=(α²-1)\operatorname{Var}(X_p)\).
The variance of X_p is strictly positive, so α<1 impossible. If α=1, variance zero and expectation zero imply Y=0 a.s., which indeed satisfies the equality. This exhausts max(p,q)>2. ∎

Shape-dependent alternative normalizations exp(-|x|^r) reduce by fixed positive rescaling of α if p≠q; for p=q they leave α unchanged. Thus scope does not depend on the common conventions for generalized Gaussian shape scales.

## Provenance, source scope, and exclusions

- Alex Dytso, Ronit Bustin, H. Vincent Poor and Shlomo Shamai, “On Additive Channels with Generalized Gaussian Noise,” 2017 IEEE International Symposium on Information Theory (ISIT), author-hosted PDF https://shamai.net.technion.ac.il/files/2017/04/dbs-ISIT2017.pdf, PDF p.3 (printed pp.427–428): Theorem 3 real zeros and Gaussian-mixture positivity; Theorem 4 substantial prior additive exclusions; Conjecture 1 explicitly asks all α>1 in 2<q≤p<∞. It already notes the even-p/non-even-q analytic subcase. The conference statement for uniform p=q=∞ is outside our finite shape range.
- Same authors, “Analytical properties of generalized Gaussian distributions,” Journal of Statistical Distributions and Applications 5:6 (2018), DOI10.1186/s40488-018-0088-5, direct full text https://d-nb.info/1175844985/34, Eq.(58)–(59), Theorem 6 and Conjecture 2, pp.22–24. The main new proof fills their all-scale finite super-Gaussian conjecture, not the already known elementary exclusions. In particular, their prior results already exclude other ordered-shape regimes under their α≥1 convention. Our short additional proof records α>0 and arbitrary Y with simple arguments.
- Mike West, “On Scale Mixtures of Normal Distributions,” Biometrika 74 (1987), 646–648, DOI10.1093/biomet/74.3.646: classical exponential-power Gaussian normal-mixture law; Dytso et al. 2017 theorem supplies full 0<q≤2 positivity.
- Domingos S. P. Salazar, “Stable size-biasing and the positive scale-mixture order of generalized Gaussian laws,” arXiv:2606.18458v1, 16 June 2026, direct full text https://arxiv.org/html/2606.18458v1 §§1–4, already completely resolves the separate multiplicative question from 2018 Eq.(62)–(63), with independent positive V and X_p=V X_q in distribution iff p≤q. It does not claim an additive solution and we do not claim a new multiplicative result.
- The main proof's novelty and external review are not established by this corollary. No claim is made here when both shapes lie in (0,2], nor at p or q=∞. No formal verification claim.