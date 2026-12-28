# Finite-interval weak-driving optimization: exact quadratic cap and quadratic equality, and nonlinearity of the true optimal protocol

Internally audited mathematical theorem: two independent cold mathematical audits passed; historical priority provisional. Source Pierre Nazé, *Linear optimal protocol for physical constraints in weakly driven processes*, arXiv:2606.01988v1 https://arxiv.org/html/2606.01988v1 (direct current abstract https://arxiv.org/abs/2606.01988, v1 only, June1 2026). Sections III–V, VIII and Appendix A Eq(32) claim that the original finite-interval quadratic work functional has globally optimal constant derivative after a 2T-periodic even extension; the displayed exact equality constraint makes that claim infeasible except in the one trivial norm value. The intended upper-bound interpretation is also generally false. We give complete Hilbert-space classification, not merely a counterexample. The underlying regularized Fredholm problem and completely monotone optimal-rate theory have substantial **mandatory prior** in the mathematical finance/energy literature; the source-specific interval/equality correction and precise hard-sphere compactness phase are the present contribution. No claims of first generic trust-region or first exponential regularized solution.

## 1. Exact source statements and the distinction

Write T>0 (source τ) and d∈R (source δλ). The literal source Eqs(4)–(6) are

W(v)=½∫₀ᵀ∫₀ᵀ Ψ(t−s)v(t)v(s) dt ds,
∫₀ᵀ v=d,     ∫₀ᵀ v²=C.

Ψ is stated even, positive-definite, and 2T-periodic in III. Source VIII interprets C as a quadratic bound. We treat BOTH exact equality and ≤C, without conflating them. Velocities are real L², as constraints specify; no monotonicity constraint is stated. The exponential example below is positive for d>0 so also valid if monotonicity is wanted. For physical weak driving one may choose arbitrarily small d>0 and C scaled as d².

By Cauchy–Schwarz, C≥d²/T is necessary in both models, and equality at this minimum forces v=d/T. Thus the source literal global minimizer cannot be constant for C>d²/T, because it is not admissible. For C<d²/T there is no feasible velocity, and for C=d²/T the source result is tautological independently of kernel.

The even periodic extension step changes the operator. If v is evenly extended to [−T,T] and Ψ extended with period 2T, the full convolution on that interval at t∈[0,T] is

∫_{−T}^T Ψ(t−s)v(|s|)ds
= ∫₀ᵀ Ψ(t−s)v(s)ds + ∫₀ᵀ Ψ(t+s)v(s)ds.

The second is the Hankel term absent from the original source Eq(4)/(8). Even if one uses half-normalization to match Fourier coefficients, the effective kernel becomes (Ψ(t−s)+Ψ(t+s))/2 rather than Ψ(t−s). Source Appendix A Eq(32) equality of these operator actions is thus false in general. Repeating an ensemble of independent runs does not add the missing within-functional cross-term: the average of the same integral over each block is unchanged. No empirical numerical misconduct or physical claim is being made.

## 2. Full classification for arbitrary continuous positive semidefinite interval kernels

Let K be the compact self-adjoint operator on H=L²_R(0,T) with continuous symmetric kernel k(t,s) and nonnegative quadratic form. In the source k(t,s)=Ψ(t−s). Positive definiteness there is stronger than our nonnegative semidefiniteness assumption. Put v0=d/T, H0={w:∫w=0}, P orthogonal projection onto H0, A=PKP restricted to H0, b=PKv0. Write R²=C−d²/T. Assume R²≥0.

For v=v0+w, the quadratic work is

W(v0+w)=W(v0)+⟨b,w⟩+½⟨w,Aw⟩.                          (1)

The upper-bound constraint is ||w||≤R; the exact equality is ||w||=R. A is compact nonnegative self-adjoint. Moreover b⊥ker A: if z∈ker A, then ⟨z,Kz⟩=0, so Kz=0 by nonnegative self-adjointness.

Take a spectral orthonormal family e_j of the positive eigenvalues a_j>0 of A, counted with multiplicity; its closed span is (ker A)^⊥. Define b_j=⟨b,e_j⟩ and

D²=Σ_{a_j>0} b_j²/a_j² ∈[0,∞].

When D<∞ put w_*=-Σ b_j/a_j e_j, so Aw_*=-b, w_*⊥ker A and ||w_*||=D. Empty sums are zero.

The following rules completely determine both variants.

(i) For R=0, the unique admissible v is v0 and work is W(v0). For R>0 and R<D (including D=∞) there is a unique λ>0 solving

Σ b_j²/(a_j+λ)² = R².                                    (2)

The unique minimizer for BOTH cap and equality is v=v0+w_λ where

w_λ=−Σ b_j/(a_j+λ)e_j=−(A+λI)^{-1}b.                    (3)

Its norm equals R. The minimum is exactly (1) evaluated at w_λ, or equivalently W(v0)−½Σ b_j²(a_j+2λ)/(a_j+λ)². This is a convergent series for positive λ. For b=0 the condition R<D never occurs.

(ii) For D<∞ and R≥D, the cap minimizers are precisely

v0+w_*+z,      z∈ker A,     ||z||²≤R²−D².                (4)

The cap minimum is W(v0)−½Σ b_j²/a_j, finite. The exact equality has the same infimum. If R=D it attains it uniquely at v0+w_*. If R>D it attains it precisely for z in (4) of norm sqrt(R²−D²); thus equality attainment in this case is equivalent to ker A≠{0}. If R>D and ker A=0, the equality infimum is NOT attained.

Proof: (2) follows from strict monotonicity and continuity of the squared norm for b≠0, with limits D² at λ↓0 by monotone convergence and zero at λ→∞. For its candidate, (A+λ)w_λ=−b. For any feasible w, expansion of (1) gives exactly

W(v0+w)−W(v0+w_λ)
=½⟨w−w_λ,(A+λI)(w−w_λ)⟩ + (λ/2)(R²−||w||²),

nonnegative and strictly positive unless w=w_λ. For finite D, expand around w_* to get ½⟨w−w_*,A(w−w_*)⟩; it vanishes precisely when the difference is in ker A. Orthogonality yields the exact norm conditions. If R>D and ker A=0, take an orthonormal sequence z_j in the infinite-dimensional subspace H0∩w_*^⊥. Then z_j⇀0 and compactness A z_j→0; w_j=w_*+sqrt(R²−D²)z_j has norm R and work tending to the cap minimum, proving identical infimum but no equality attainment. This also covers b=0, D=0. No compactness of the norm sphere is assumed.

The active cap rate λ(C) is strictly decreasing and continuous whenever C is within the active phase, by (2); the minimum work derivative with respect to C is −λ(C)/2, from the two optimality inequalities or differentiating the resolvent parametrization. Beyond threshold the cap minimum is flat. This is the exact budget tradeoff under the source quadratic constraint, not an informal regularization proposal.

## 3. Precisely when a constant rate is optimal

For d≠0 and R>0, constant v0 is cap-optimal iff b=0 (first variation at w=0, which is interior); equivalently K1 is constant. For even continuous displacement kernel Ψ, row integral is F(t)=∫₀ᵀ Ψ(t−s)ds=∫_{t−T}^t Ψ(z)dz. By continuity F'(t)=Ψ(t)−Ψ(t−T)=Ψ(t)−Ψ(T−t). Thus the exact criterion is

Ψ(t)=Ψ(T−t) for 0≤t≤T.

If Ψ is also even and 2T-periodic as in source, this is equivalent to actual T-periodicity: for t in [0,T], Ψ(t+T)=Ψ(t−T)=Ψ(T−t)=Ψ(t), and periodic continuation yields all t. Under this extra condition the true interval convolution with period T has constant eigenfunction; the cap linear statement is correct (unique only if A injective). For merely 2T-periodic positive-definite Ψ the criterion fails generically.

A concrete literal admissible counterexample is Ψ(t)=exp(-r|t|) on [−T,T], r>0, extended 2T-periodically. Its cosine coefficient for n≥1 is 2r(1−(−1)^n e^{-rT})/[T(r²+(nπ/T)²)]>0 and constant coefficient (1−e^{-rT})/(rT)>0, so it is genuinely positive definite on the circle. On the original interval K1=(2−e^{-rt}−e^{-r(T−t)})/r, not constant. For d>0 and any cap C>d²/T, choose v=v0−ε b, with ε>0 small enough that ||v||²≤C and v≥0 (b is continuous bounded). Its work difference is −ε||b||²+ε²⟨b,Ab⟩/2<0. Thus even the monotone protocol and weak driving constraints do not repair the linear conclusion.

The exact constant-velocity work for this kernel is W(v0)=d² (rT−1+e^{-rT})/(r²T²), from ∫∫ e^{-r|t−s|}=2T/r−2(1−e^{-rT})/r². It depends on the *triangularly weighted* finite-time integral, not solely the unweighted integral of Ψ.

## 4. All finite budgets: exact exponential optimal rate

**Prior attribution:** the algebraically identical single-exponential regularized rate already appears in Schied–Strehle [arXiv:1706.04844v6 Example 7](https://arxiv.org/pdf/1706.04844v6). It is rederived here solely to identify the finite hard-budget parameter and correct the source's claimed linear protocol, not as a first formula.

For the preceding kernel on [0,T], K is strictly positive (zero-extend v to the circle and use strictly positive Fourier coefficients, or use the positive real-line Fourier transform). There is no L² unconstrained minimizer on ∫v=d≠0. Indeed the stationarity K v=constant μ implies F''=r²F−2r v in distributions, F=K v, and F'(0)=rF(0), F'(T)=−rF(T). A constant F therefore has μ=0, yielding v=0, contradiction. Hence D=∞ and every C>d²/T has a unique active λ>0 and unique optimizer of both equality and cap.

The regularized Euler equation Kv+λ v=μ is classical. It yields F''=(r²+2r/λ)F−2rμ/λ with the displayed Robin boundary. Set k=sqrt(r²+2r/λ), H=kT/2 and

D_λ=2/[λ(k sinh H+r cosh H)],
w_λ(t)=1+D_λ cosh(k(t−T/2)),
Z_λ=T+(2 D_λ/k)sinh H.

Then the exact solution is

v_λ(t)=d w_λ(t)/Z_λ.                                    (5)

Indeed the symmetric solution F=μ·2/(rλ+2)+A0 cosh(k(t−T/2)) has A0=−r·[μ·2/(rλ+2)]/(k sinh H+r cosh H); substituting v=(μ−F)/λ gives the shape (5). The mean picks μ=d(rλ+2)/(rZ_λ). The finite budget λ is the unique solution

C=(d²/Z_λ²)[T+(4D_λ/k)sinh H+
                  D_λ²(T/2+sinh(kT)/(2k))].             (6)

Uniqueness and complete range of λ∈(0,∞) follow from §2 and D=∞, not a numerical root guess. The minimum work is

W_min=½(μ d−λ C).

For d>0, v_λ is positive, symmetric about T/2, strictly decreasing on (0,T/2) and increasing on (T/2,T), hence monotone control with finite smooth speed, never constant. It respects any arbitrarily small prescribed total driving amplitude d. As λ→∞ the rate tends uniformly to d/T. As λ↓0 the measures v_λ(t)dt converge weakly to the classical capacitary solution d/(2+rT)(δ₀+δ_T+r dt). For example D_λ sinh H/k tends to 1/r because λ k²→2r and coth H→1; Z_λ→T+2/r; the exponential form of cosh shows each boundary mass tends to d/(2+rT) and interior constant to dr/(2+rT). This recovers the earlier unregularized endpoint-jump result with explicit prior credit below.

## 5. General completely monotone kernels: prior-derived shape transfer

For a continuous-at-zero nonconstant completely monotone relaxation Ψ(t)=G(|t|) on the finite interval with G defined on [0,∞), the positive regularized minimizer for λ>0 is known from Schied–Strehle, arXiv:1706.04844v6, Proposition1/2 and Theorem4(a): probability-density, symmetric, completely monotone on the left and absolutely monotone on the right in the t coordinate and analytic in the interior with nonnegative even power-series coefficients about the midpoint. Scaling by d>0 and using the exact λ budget selection in §2 transfers this shape in every active phase; it is not a new shape theorem. If G(0+) derivative finite and the positive representing Laplace measure has finite second moment, then Alfonsi–Schied arXiv:1201.2756v4 Theorem2 gives nonzero endpoint atoms in the unregularized minimizer, so D=∞. We do not assert the latter D=∞ for every infinite-derivative completely monotone kernel without proof. Section2 handles either case exactly as a spectral criterion.

## 6. Source, priority and scope

Mandatory priors: Gatheral–Schied–Slynko *Transient linear price impact and Fredholm integral equations*, Math Finance22 (2012)445–474 DOI10.1111/j.1467-9965.2011.00478.x, especially existence/monotone signed-measure optimizer (Thm2.24); Alfonsi–Schied *Capacitary Measures for Completely Monotone Kernels via Singular Control*, SICON51 (2013)1758–1780 DOI10.1137/120862223, arXiv:1201.2756v4, explicit endpoint-atom theory; Schied–Strehle *On the minimizers of energy forms with completely monotone kernel*, arXiv:1706.04844v3 https://arxiv.org/pdf/1706.04844, exact regularized Eq7, Prop1/2, Thm4, later Applied Mathematics and Optimization (2021). Nazé–Deffner–Bonança earlier arXiv:2206.03937 had exact exponential jump solutions. The generic quadratic trust-region/resolvent mechanism is standard, and the exponential cosh profile is a direct prior regularization transfer, not claimed novel by itself. The present scope is the source's finite-interval operator correction, complete cap-versus-equality feasibility and nonattainment classification for arbitrary continuous PSD kernels, precise linearity iff row sum constant (and T-periodic in the stated 2T setting), explicit active budget mapping.

A Pith machine-review of the source https://pith.science/paper/2606.01988 already raised the periodic-extension concern and suggested a numerical exponential test; explicitly acknowledge this concern as publicly identified, not first identification. Direct conventional source-ID/title and criticism searches found that review and the original source, no exact full cap/equality theorem for this source. Repository exact2606.01988 code search zero. Independent current WRS/Diderot/LTS direct gate pending; no comprehensive priority assertion. The source numerical tests are not impugned; this is a mathematical counterexample to the displayed functional/constraints and its claimed universal linear answer.
