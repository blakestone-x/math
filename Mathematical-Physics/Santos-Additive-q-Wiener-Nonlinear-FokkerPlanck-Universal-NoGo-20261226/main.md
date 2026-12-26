# No-go theorem for additive q-Wiener representations of nonlinear Fokker–Planck equations

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `0f56768ba4a989d781c8e3d64abd4f7cf20b3f2135dd2f7b4f92d0b9cb198724`. 

Candidate research manuscript, 26 December 2026. Source Leonardo Santos, Microscopic dynamics of nonlinear Fokker-Planck equations, Phys Rev E 103 032106 (2021), DOI10.1103/PhysRevE.103.032106, arXiv:2101.09330 https://arxiv.org/pdf/2101.09330, Eq(2),(23) conjectures a universal additive nonextensive Wiener driver reproducing power-law nonlinear FPE(1); discussion identifies rigorous driver construction and connection to FPE as open. Published university-hosted article https://repositorio.usp.br/bitstreams/d4b0cfe5-9a3c-4e0b-8dd0-0778af83af29 search-indexed exact page4 and page6 confirms final Theorem1, Eqs(25)–(26),(32)–(38), corrected parameter restriction q<min{(1+d)/d,(d+4)/(d+2)} and the open discussion. (The arXiv Theorem1 has a transposed second fraction; use final published.) We give a rigorous negative answer, even allowing arbitrarily dependent increments, for all nonlinear parameters in the finite-variance regime, and explicit one-dimensional counterexample with q=3/2 within final Theorem1 range. Core argument does not require resolving existence of q-independent increments or non-injectivity of q-Fourier transform. Standard covariance polarization, fractional Brownian covariance, nonlinear heat scaling and Student scale mixture are credited. Searches exact source/title/author and q-Wiener existence/counterexample retrieved original and standard related literature, no exact no-go located. Exact live repo ID2101.09330 zero before investment. Specialist priority provisional, no accepted erratum, device validation, or broad criticism of nonlinear diffusion itself.

## 1. Statement and assumptions
Let q<(d+4)/(d+2), d≥1, with ν=2−q>0 and p_gap=2+d(1−q)>0, α=2/p_gap. Consider the source isotropic power-law FPE
 ∂_t u=−div(F(x,t)u)+D Δ(u^ν), D>0.                         (1)
For initial δ0, source conjectures one fixed drift-independent additive driver P_t with continuous paths, P_0=0, isotropic q-Gaussian increments and finite nonzero second moments
 E[P_t−P_s]=0, E[(P_t^i−P_s^i)^2]=c |t−s|^α, c>0
for each coordinate. The source's Eq(21) specifies total variance ε_qd |t−s|^α, so c=ε_qd/d if their variance is total vector variance (a constant normalization immaterial to our argument). Under isotropy and even q-Gaussian densities, ordinary mean zero follows regardless of q-expectation notation. We can permit any process satisfying these second moments, dropping all independence requirements. Ask whether the additive integral equation
 X_t=X_0+∫_0^t F(X_s,s)ds+(2D)^{1/p_gap} P_t                (2)
has marginals equal to the canonical mass-preserving solution of (1) for all drifts, even restricting linear globally Lipschitz drifts and deterministic X_0=0.

No such universal representation exists for q≠1. If α>2 no such nonzero finite variance process exists at all. For 0<α<2, α≠1, the free drift and isotropic restoring drift F=−γ x, γ>0, cannot both give the claimed solution; exact second-moment discrepancy at order t^{α+2} is given below. At α=2 (possible only d>2 in this finite-variance range), an anisotropic linear restoring drift gives a separate contradiction. At q=1, ordinary Brownian motion gives the standard linear FPE as known. In addition, source Theorem1's mean-square Riemann integral norm law (26) is impossible for p_gap≠2 throughout its stated range, even abstractly.

## 2. Literal statistical independence versus charitable dependent increments

Source arXiv Definition II.1 item3 literally says increments are statistically independent of past, while calling them q-independent; its later colored-noise Eq44 explicitly computes nonzero correlations. If statistical independence is interpreted ordinarily, centered independent increments imply Var(P_t^i)=Var(P_s^i)+Var(P_t^i−P_s^i), so t^α=s^α+(t−s)^α, e.g. t=2s forces α=1. This alone contradicts nonlinear models. The main theorem below does not rely on this possibly imprecise wording; allow dependence, including all ordinary correlations prescribed by source.

Even with dependence, if α>2, the L² triangle inequality over n equal steps gives √c t^{α/2}≤n√c(t/n)^{α/2}=√c t^{α/2}n^{1−α/2}, impossible as n→∞. If 0<α≤2, covariance of each component is forced by polarization:
 C(t,s)=E[P_t^i P_s^i]=c(t^α+s^α−|t−s|^α)/2.              (3)
This is classical fractional Brownian covariance with H=α/2, scaled by c, without any Gaussian assumption. Source's own one-dimensional Eq44 is exactly (3). We use that ordinary covariance rather than q-expectation, as variance in (21),(26),(36) is the ordinary finite second moment of centered q-Gaussian.

## 3. Theorem1 linear integral norm contradiction

Source published Definition III.2 (arXiv II.2) defines q-Itô integral by mean-square limit of ordinary weighted sums on homogeneous partitions, and Theorem1 (25)–(26) asserts for deterministic f∈L^{p_gap}([0,t]), I(f) has centered q-Gaussian law with variance ε_qd||f||_{p_gap}². Since finite sums are linear in f and L² limits preserve linearity, apply to f=1_[0,1),g=1_[1,2] on [0,2], taking a common partition. Endpoint values irrelevant: their finitely many increments have L² norms O(Δ^{α/2})→0. Their integrals are centered (source q-Gaussian evenness). For vector integral use total L² norm, or each coordinate by isotropy. Hilbert parallelogram gives
 E||I(f+g)||²+E||I(f−g)||²=2E||I(f)||²+2E||I(g)||².
Claimed norm law yields 2 ε_qd 2^{2/p_gap}=4 ε_qd, hence p_gap=2. For q≠1, p_gap≠2 and ε_qd>0, contradiction. Equivalently f±g equal absolute weights, theorem claims same variances for sum/difference, but neighboring increments with covariance (c/2)(2^α−2)≠0 forbidden. This applies even if q-independence is a mathematically consistent nonstandard dependence relation; definition cannot make a linear L² integral an isometry of a non-Hilbert L^p norm. Does not address integrals defined nonlinearly with a different convention, which are not source's Definition III.2.

## 4. Direct failure of source FPE conjecture for isotropic linear restoring drift

Take X_0=0, F=−γ x. Put σ=(2D)^{1/p_gap}>0 and absorb σ into c0=σ² c. For every continuous driver with stated moments, the additive equation is an ordinary linear Volterra equation, uniquely solved pathwise by
 X_t=σ[P_t−γ∫_0^t e^{−γ(t−s)}P_s ds].                     (4)
This follows by direct substitution and Fubini on continuous paths, or deterministic variation of constants. Same identity is the limit of any Riemann–Stieltjes integration-by-parts formula with smooth deterministic f(s)=e^{−γ(t−s)}: no Itô calculus or semimartingale requirement. All integrals also converge in L² since P is mean-square continuous from increment bound. Centered symmetry gives mean0.

Using covariance (3), exact variance at each t is
 V(t)=σ²[C(t,t)−2γ∫_0^t e^{−γ(t−s)}C(t,s)ds
       +γ²∫_0^t∫_0^t e^{−γ(2t−s−r)}C(s,r)dsdr].           (5)
Rescale s,r by t. Covariance homogeneous degree α, Taylor expansion uniformly over compact unit square yields remainder O((γ t)^3) relative to c0 t^α as t→0 for fixed γ. Compute the coefficients:
 ∫_0^t C(t,s)ds=c t^{α+1}/2;
 2∫_0^t(t−s)C(t,s)ds
   =c t^{α+2}[1/2+1/((α+1)(α+2))−1/(α+2)];
 ∫_0^t∫_0^t C(s,r)dsdr=c t^{α+2}/(α+2).
Hence
 V(t)=c0 t^α[1−γ t+(1/2+1/((α+1)(α+2)))γ²t²+O((γt)^3)]. (6)

Now the actual canonical nonlinear FPE solution follows from scaling, independently of any noise hypothesis. Write u(x,t)=e^{dγt} U(e^{γt}x,s(t)) with s'(t)=e^{p_gap γt}, s(0)=0. Direct chain rule or weak substitution cancels γ div(xu) and reduces to free ∂_s U=D ΔU^ν with initial δ0. The usual mass-preserving fundamental solution is the Barenblatt/Pattle self-similar density in the range ν>(d−2)/d and ν>0 (our stricter finite-variance condition ensures this), classical uniqueness in the canonical mass-preserving class. Source itself uses exactly this free solution in Eqs(29)–(31) and OU target Eq(36). If free additive model matches FPE as claimed, its coordinate variance is c0 s^α. Therefore the OU FPE coordinate variance must be
 V_FPE(t)=c0 e^{−2γt} ((e^{p_gap γt}−1)/(p_gap γ))^α
         =c0 [(1−e^{−p_gap γt})/(p_gap γ)]^α                 (7)
since α p_gap=2. This is precisely source Eq36 with coordinate normalization. If one worries about uniqueness for exotic weak solutions, the paper's explicit q-Gaussian OU solution claim already fixes (7), and the usual canonical source-type fundamental solution is the physical mass-preserving one considered there. 

Expanding (7) with p_gap=2/α gives
 V_FPE(t)=c0 t^α[1−γt+(1/2+1/(6α))γ²t²+O((γt)^3)].
Difference of quadratic coefficients is
 −(α−1)(α−2)/(6α(α+1)(α+2)).
For 0<α<2 it is zero iff α=1. Thus q≠1 cannot simultaneously give free and restoring-drift FPE marginals. In particular d=1,q=3/2 gives p_gap=3/2, α=4/3 in the final published Theorem1 range (q<5/3 and q<2). Coefficient difference exactly1/280:
 V(t)−V_FPE(t)=(c0 γ²/280)t^{10/3}+O(t^{13/3})>0
for every sufficiently small positive t, γ fixed. Choose D=1/2 if desired, so the printed exponent mismatch in source Eq(33) versus Eq(23) is immaterial (both prefactors1). This is a genuine population-level contradiction with a single deterministic start, smooth linear drift, and absolutely no need for independent increments or initial-law mixture issue. It is stronger than merely finding an algebra error in source integral theorem.

## 5. Exceptional α=2 does not rescue universal drift conjecture

If α=2 (equivalently q=1+1/d), (3) reads C(t,s)=c ts. Thus each centered coordinate P_t^i=t Z_i in L² with Z_i=P_1^i. Equality holds simultaneously on all rational times, extends to all times on continuous paths. In this special case scalar isotropic OU variance indeed equals (7), with p_gap=1; do not falsely claim discrepancy there. However finite-variance q<(d+4)/(d+2) and q=1+1/d require d>2. Choose diagonal restoring drift F_i(x)=−γ_i x_i with γ_1≠γ_2>0 and all rates positive. The additive solution has X_i(t)=σ a_i(t)Z_i, a_i=(1−e^{−γ_i t})/γ_i, so coordinate variances V_i=c0 a_i². Then
 V_i'(t)+2γ_i V_i(t)=2c0 a_i(t).
These values are unequal across γ_i at every t>0, since a_i=∫_0^t e^{−γ_i s}ds strictly decreases in γ_i.

On the other hand any such marginal density solving (1) necessarily satisfies
 V_i'(t)+2γ_i V_i(t)=2D∫u(x,t)^ν dx
for every i. Just multiply PDE by x_i² and integrate by parts. Justification in this case explicit: X(t) is invertible diagonal scaling of isotropic q-Gaussian Z, so density smooth, decays as |x|^{-2d}, its ν power as |x|^{-2d+2}, integrable for d>2, finite second moment; use cutoff tests x_i² χ(x/R) with Δ bounded uniformly and drift term controlled by second moment, dominated convergence locally uniformly in t away from0. Thus both equations cannot hold. This proves genuine universal linear drift no-go even at α=2. It is not a contradiction to the free+isotropic OU pair at α=2, nor to q=1 ordinary Wiener. 

## 6. What CAN be salvaged: correct correlated driver and linear response
For q>1 in finite variance range and 0<α≤2, the centered isotropic q-Gaussian is a multivariate Student law with degrees of freedom r=2/(q−1)−d>2. Let B_H have independent standard fractional Brownian coordinates at H=α/2 (H=1 interpreted B_1(t)=t G with G standard Gaussian vector), and S independent reciprocal chi-square scale (r−2)/χ²_r with E S=1. Then
 P_t=√(c S) B_H(t)
has continuous paths and isotropic q-Gaussian increments with the desired variance c|t−s|^α. Standard Student scale-mixture identity follows by integrating conditional Gaussian over inverse-gamma S; exponent (r+d)/2=1/(q−1). The construction may not satisfy source's q-independence relation, and we make no claim it does; it fulfills increment distribution and covariance only. Its additive linear-filter output, including OU, is again a Student scale mixture of Gaussian (same common S), with *correct* variance (5) rather than the source L^p formula; general linear dynamics can be evaluated using the covariance kernel (3). This valid process is not a universal microscopic representation of nonlinear FPE. In q<1 compact-support case we make no increment-existence claim; the no-go applies if a process exists.

For 1<α<2 one can express (5) more simply as
 V(t)=c0 α(α−1)/2 ∫_0^t∫_0^t e^{−γ(u+v)} |u−v|^{α−2} dudv
after replacing time lag variables and differentiating integrable mixed covariance. Approximation by smooth deterministic integrands or integration by parts justifies this identity. In particular stationary limit
 V(∞)=c0 Γ(α+1)/(2γ^α).
Indeed integrate over u≥v, let r=u−v, inner ∫_0∞e^{−2γv}dv=1/(2γ), remaining ∫_0∞e^{−γr}r^{α−2}dr=Γ(α−1)γ^{1−α}. Source formula instead c0[p_gap γ]^{−α}. This reinforces the small-time mismatch. No universal thermal-noise circuit calibration formula claimed; a correlated driver may still model empirical noise if validated, but source integral theorem cannot justify it.

## 7. Scope and prior
Source final DOI and institutional PDF pages4,6 directly corroborate theorem and OU formulas. The arXiv primary DefII.1 and Eq44 explicitly specify covariance; Eq46 claims a sign-dependent delta limit which we do not need to assess. Ordinary covariance relation (3), fBm/Student construction, linear deterministic Stieltjes integration and Barenblatt nonlinear diffusion scaling are classical. Prior generalized stochastic representations of nonlinear FPE usually employ density-dependent noise, as Borland cited by Santos, and remain unaffected. No new negative statement about every conceivable stochastic representation: only a fixed additive driver with source finite-variance increment structure and linear mean-square integral. The source open construction under special q-independence alone may still have solutions if the incompatible integral law is dropped, and for q>1 above we explicitly preserve a correlated stationary-increment alternative. Direct exact-source conventional searches found original, not matching no-go; no first-priority assertion pending independent review.
