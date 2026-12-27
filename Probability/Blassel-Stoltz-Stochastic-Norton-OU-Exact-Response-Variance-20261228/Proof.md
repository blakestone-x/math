# Exact stochastic Norton–Thévenin equivalence for every stable multivariate OU system, optimal constraint-noise subtraction, and reciprocal-estimator correction

Internally audited;  Mathematical calibration benchmark, not a practical hardware or numerical speed claim.

## 1 Source and prior

Noé Blassel and Gabriel Stoltz, *Fixing the flux: A dual approach to computing transport coefficients*, J. Stat. Phys.191 (2024), 17, latest arXiv2305.08224v2 https://arxiv.org/abs/2305.08224 and https://arxiv.org/pdf/2305.08224. General stochastic Norton model §3, Eq(8), Eq(12) forcing martingale, estimator Eq(21), asymptotic variance Eq(22), multiple constraints §3.4 Eq(23), §5 Eq(44) uses known martingale increment as control variate, §6 compares variances; §7 explicitly asks existence/uniqueness and response equivalence including beyond linear response. Authors acknowledge finite-size non-equivalence for nonlinear single periodic particle p27. Not a universal thermodynamic-limit claim.

Latest author review Blassel–Carillo–Darshan–Gastaldello–Iacobucci–Marini–Santet–Shang–Stoltz–Vaes arXiv2605.10507v1 https://arxiv.org/pdf/2605.10507 §4.4 Eq(109)–(114) explicitly describes exact same dual stochastic model, predictable martingale subtraction, and still lists foundational equivalence questions. It cites upcoming Darshan–Stoltz mean-field theory [39]; Blassel's actual July2026 talk https://noeblassel.github.io/outreach/juliacon2026.html lists *Equivalence of Norton and Thévenin Ensembles for Mean-Field Interacting Particle Systems*, in preparation 2026. We do not claim its result or a new first mean-field equivalence. Deterministic Norton–Thévenin and resistance fluctuation formulas Evans (1993), Evans–Morriss (1985), exact source refs11,15, prior. Stochastic projected SDE and control variate already source prior; ordinary OU and transfer matrix identities classical. Contribution proposed is exact all finite dimensions/amplitudes, explicit necessary/sufficient constrained stability under nondegenerate noise, complete covariance/control-variate formula and unbounded loss under oblique forcing, plus literal reciprocal-variance correction to Eq22.

Current live repository exact source arXiv ID search returned no hits; conventional exact Norton OU covariance/control-variate searches and related direct 2026 review found no matching theorem; indexed specialist archive searches provisional. No first-priority guarantee.

## 2 Model and exact stability

Let A real d×d Hurwitz (all eigenvalue real parts negative), Σ real d×m, F real d×k, L real k×d, k≤d, LF invertible. Write R(x)=Lx (centered reference OU). Standard driven dynamics
 dX=A X dt+F η dt+Σ dW,
 η∈R^k constant.
Its stationary mean is −A^-1F η, response vector Cη where C=−L A^-1F.

Fix r∈R^k. Source stochastic Norton dynamics
 dY=A Y dt+Σ dW+F dΛ, LY=r.
The constraint gives
 dΛ=λ(Y)dt−H dW,
 λ(Y)=−(LF)^−1L A Y, H=(LF)^−1LΣ,
 dY=P A Y dt+PΣ dW, P=I−F(LF)^−1L.
P is oblique projection onto K=ker L, annihilates F, and preserves the affine-level constraint. Choose a fixed y_r with Ly_r=r, reduce to K by writing Y=y_r+Z. Constrained drift linear part B=P A|_K. If B Hurwitz, there is unique stationary Gaussian law on affine space (possibly degenerate if noise degenerate), exponentially attracting in distribution and moments from any deterministic start. This follows explicit OU integral, and degenerate stationary law still ergodic as stable Gaussian OU. If ΣΣ^T positive definite then B Hurwitz is also necessary for stationary probability: PΣ covariance on K positive definite, since P onto K. If some B eigenvalue real part≥0, select corresponding left complex eigenvector w in K complexification. Covariance of Gaussian noise accumulation on K is ∫_0^t e^{sB}(PΣ)(PΣ)^T e^{sB^T} ds; tested w gives lower≥c||w||²∫e^{2s Reλ}ds→∞. Thus maximal real covariance eigenvalue diverges, and for stationary law initial independent of future increments, conditional Gaussian translates with growing variance along unit covariance eigenvector cannot be tight (mass of any fixed Euclidean ball≤Gaussian maximal one-dimensional interval probability→0). Contradiction. In degenerate-noise unstable cases no necessity claim.

For s outside spectrum A the exact transfer determinant identity is
 det(s I_K−B)=det(sI_d−A) det[L(sI_d−A)^−1F]/det(LF).       (1)
Choose coordinates x=z+F(LF)^−1u with z∈K,u=Lx. In these coordinates A's top-left block B, F vertical block LF, output bottom identity. The lower-right resolvent block is inverse Schur complement when sI_K−B invertible, so determinant block Schur gives (1), extended over other s outside specA by rational identity. Thus constrained stability iff all roots of the polynomial on right (including any canceled poles treated by polynomial continuation) are left-half-plane; not claim every transfer zero terminology excludes cancellations. k=d gives empty drift B stable vacuously and determinant empty1.

If B Hurwitz then C invertible: Cv=0 implies x=−A^-1Fv∈K and Bx=P A x=−PFv=0, hence x=0, Fv=0 and invertibility LF implies v=0. Norton stationary mean m_r solves A m_r+F E_r λ=0 and L m_r=r, so
 E_η R=Cη,    E_r λ=C^-1 r.                              (2)
Exact equality of reciprocal response maps for all amplitudes, all finite d and k, whenever actual stationary Norton stable. Does not assert its full joint law equals unconstrained OU — it lives on level set. One can compute stationary covariance explicitly via OU Lyapunov on K; not needed for time-average formulas.

## 3 Exact full/drift fluctuation formulas

Let φ(x)=−L A^-1x, an affine linear Poisson corrector of reference dynamics: generator L0 φ=−R. Let G=−L A^-1Σ, Dφ F=C. For stationary driven process, Ito gives
 φ(X_T)−φ(X_0)=−∫_0^T(R(X_t)−Cη)dt+G W_T.
For stationary Norton,
 φ(Y_T)−φ(Y_0)=−r T+CΛ_T+G W_T.
Using Λ_T=∫_0^T λ(Y_t)dt−H W_T, rearrange
 ∫_0^T (R(X_t)−Cη)dt=G W_T−Δφ(X),
 CΛ_T−rT=−G W_T+Δφ(Y),
 C∫_0^T(λ(Y_t)−C^-1r)dt=−(G−C H)W_T+Δφ(Y).          (3)
Boundary increments have uniformly bounded L² under stationary laws, also fixed deterministic starts under stability. Dividing by √T yields joint-variable Gaussian marginal CLTs by Slutsky and exact limiting second covariance (Cauchy–Schwarz controls cross terms with boundary). Thus
 lim T Cov(average R)=GG^T,
 lim T Cov(C Λ_T/T)=GG^T,
 lim T Cov(C average λ)=(G−C H)(G−C H)^T.              (4)
The averages here linear Gaussian (including full Λ), so these are genuine second-moment limits, not merely formal CLT covariance. No claim about inverse-moment estimators without regularization (see §6).

If k=1 and compare same nonzero state point r=Cη, NEMD source mobility estimator αhat_N=average R/η has asymptotic covariance GG^T/η². Norton scalar estimator αhat_*=r/(average λ) has weak delta CLT variance C² Cov_lim(average λ)/η² = (G−CH)(G−CH)^T/η² (derivative −r/η²=−C/η). Thus ratio at equal state points is exactly squared Frobenius row norm ratio, not the drift-only variance of λ alone. Matrix response recovered from multiple fixed r directions not asserted a single scalar inverse procedure; (2)–(4) give full vector response comparison directly.

## 4 Optimal constraint noise subtraction and exact unbounded loss

For general F subtracting actual constraint martingale from full forcing corresponds to adding H W_T/T, yielding source drift-only estimator. More generally add K H W_T/T with arbitrary constant k×k K to full forcing; after multiplying C fluctuations the coefficient is G−C K H. If H full row rank, the optimal K in Loewner covariance is determined by C K=G H^T(HH^T)^−1, because orthogonal projection Π_H=H^T(HH^T)^−1H yields
 (G−C K H)(G−C K H)^T
 =G(I−Π_H)G^T + (G H^T(HH^T)^−1−C K) HH^T (same)^T.
The first term is the minimum simultaneously for all scalar linear combinations. If H deficient, use pseudoinverse or restrict to row span; same projection norm, coefficients nonunique. Computing optimal K may require unknown dynamics parameter C,G; no claim it is a ready black-box estimator. Source intrinsic K=I is optimal iff CH=G Π_H, by identity; otherwise no universal monotonicity of its covariance.

In the distinguished noise-conjugate case F=ΣΣ^T L^T (or F=ΣΣ^T L^T times arbitrary invertible k×k factor), LF invertible is exactly LΣ full row rank. Then C=G(LΣ)^T (with same factor), H=(LΣΣ^T L^T)^−1 LΣ (left inverse factor), so CH=G Π for Π the orthogonal projection onto row span of LΣ in Brownian noise space. Hence actual source drift-only estimator is the optimal constant constraint-martingale control variate, and
 (G−CH)(G−CH)^T=G(I−Π)G^T≤GG^T.
Equality in any contrast iff that contrast of G is orthogonal to row(LΣ); zero iff lies entirely in it. This requires stable B for actual stationary experiment; in general nonreversible A, conjugate choice alone may not ensure B stable. In reversible gradient OU dX=−D K0 X dt+√(2D)dW, D,K0 SPD, F=D L^T (conjugate up to factor), projected B is automatically Hurwitz: P D=D−D L^T(LDL^T)^−1 L D symmetric positive semidefinite with kernel range L^T, strictly positive on Euclidean K. Restriction on K of PA=−P D K0 is negative product of two SPD operators on K after restricting K0 by orthogonal projection, hence negative real eigenvalues. Thus all such reversible OU enjoy guaranteed nonincrease and exact improvement formula. More generally arbitrary full-rank Σ and F may break it dramatically.

Explicit reversible counterexample: d=2,k=1, A=−diag(1,2), Σ=I, L=(1,1), F=(2,−2+ε)^T, ε>0. LF=ε, C=1+ε/2>0, G=(1,1/2), H=(1/ε,1/ε). On K=span(1,−1) eigenvalue of B is −1−2/ε, so stable full noise. Then
 G−CH=(1/2−1/ε, −1/ε),
 ratio of drift-only Norton CLT mobility variance to standard NEMD at matched points =
 [(1/2−1/ε)²+ε^-2]/(5/4)→∞.
Both ensembles exactly equivalent means, underlying OU reversible, yet standard martingale subtraction can be arbitrarily harmful under oblique forcing. This does not contradict authors' specific favorable LJ/DPD simulations. Repeating N independent copies with force vector replicated on all and response L average over copies gives same ratio for each N and covariance divided by N: decomposition into mean block (same A,F,L with Σ/√N) and zero-sum deviations (unconstrained stable A). Thus arbitrary system-size replication does not rescue universal variance ordering. No claim concerning spatial fluid thermodynamic limit or actual conservative interparticle dynamics.

## 5 Conditional nonlinear exact-response mechanism (not universal)

A useful extension of the algebra is conditional on actual existence/integrability of stationary diffusions. Let b smooth general drift, Σ constant, F,L constant as above, R=Lx, source NEMD dX=(b+Fη)dt+ΣdW, Norton dY=P b(Y)dt+PΣdW. Suppose reference generator L0 admits smooth vector φ with L0φ=−R pointwise and Dφ F=C constant invertible. Then Hessian of each component annihilates F because F constant; contraction with difference PΣΣ^TP^T−ΣΣ^T vanishes (each term has F on left or right). Consequently along either process Ito gives exact analogues of (3) with G W replaced by ∫Dφ(X_t)Σ dW or ∫Dφ(Y_t)Σ dW. If stationary laws exist and φ,L0φ,λ integrable and stochastic integrands square integrable, expectations give (2) exactly. With stationary ergodicity, φ∈L² and appropriate martingale square moments, scaled martingales converge in law to Gaussian covariance by ergodic quadratic variation, boundary negligible. NEMD covariance averages DφΣΣ^T Dφ^T under its own stationary law, Norton drift averages (DφΣ−CH)(...)^T under its own law. No universal ordering across different invariant laws claimed, even with noise conjugate. In OU G constant so exact equality and ordering above. This is sufficient mechanism, not general nonlinear Norton equivalence or thermodynamic-limit result.

## 6 Literal source variance Eq(22): reciprocal estimator requires regulation

The source Eq(21) estimates scalar mobility by r/(T^-1∫λ); Eq(22) defines lim T Var of this reciprocal and formally identifies it by delta method. The printed PDF equations are (21)–(22); the HTML autogenerated numbering differs. The correlation time must use centered covariance divided by variance, since the printed uncentered correlation is not integrable at a nonzero mean. The delta method valid for weak CLT does NOT automatically imply moment convergence. In any scalar example above at r≠0 for which average λ is nondegenerate Gaussian (e.g. the oblique example ε small, positive projected noise and nonconstant linear λ), stationary finite-time average is Gaussian with mean η=C^-1 r≠0 and strictly positive variance at every T>0. Strict positivity follows from stationary OU covariance or direct Brownian stochastic integral near T when λ not orthogonal to tangent noise; alternatively in 2D, scalar tangent OU stationary positive covariance function and nonzero λ coefficient. Gaussian density is strictly positive around zero. Thus E|r/(average λ)|²=∞ and E absolute reciprocal=∞ at every finite T, by integrating x^-2 or |x|^-1 near0. The signed ordinary expectation is undefined (both positive and negative parts infinite). The literal variance in Eq(22) cannot in general be deduced via delta or equal its stated finite expression; correct as a CLT variance or regulated estimator.

For actual moment asymptotics, take a bounded smooth regularization ψ of r/x agreeing with it on |x−η|≤|η|/2 (choose an even smaller smooth cutoff near boundary and agreement on core), possible since η≠0. Define regulated αhat=ψ(average λ). Gaussian centered fluctuations variance O(1/T), exceptional probability exp(−cT), Taylor around η on core and bounded fourth moments of scaled fluctuations (the unscaled centered Gaussian fourth moment is O(T^-2)) imply √T(αhat−C) has same weak Gaussian limit and converges in second moments to it. More precisely Taylor remainder O((average−η)²) on core gives L² of √T remainder O(T^-1/2), outside bounded ψ and Gaussian tail exponential (linear term moments too). Mean error O(1/T); T Var converges to delta variance in §3. Could choose practical fixed clip near zero if sign known and matching actual mean away from clip; no claim unknown parameter-free regularizer universally optimal. Raw reciprocal itself has same weak CLT because denominator converges to η≠0, despite infinite moments. This distinction precisely corrects Eq22's literal second-moment interpretation, not a disproof of consistent point estimation or CLT.

## 7 Scope and review

All OU dimensions, multiple linear fluxes and constant forcings, exact stability criterion under full noise, all-amplitude reciprocal mean law, exact full/drift variance and optimal intrinsic martingale comparison, unbounded oblique counterexample, literal reciprocal finite-moment issue. No proof of general nonlinear ergodicity, interacting-fluid thermodynamic limits, arbitrary discretization, or practical speed gains. Conditional nonlinear corrector criterion only when exact pointwise equations and stationarity assumptions verified. Direct latest source and earlier deterministic/mean-field work credited. Two independent internal cold audits passed.