# Nadin periodic principal eigenvalues: exact transverse single-step dichotomy and every-direction ordered-sweep failure

26 December 2026. Two independent cold internal mathematical and primary-source audits passed. Frozen exact audit source SHA256: 3962270ad4b5d8a645746048d69b3a5ebc17f86a6971669f668a3fb1f7051e18. Priority remains provisional; no outside peer review or complete Lean proof claimed. This is the same source program as the previously frozen aligned phase-twist proof (not a separate named-problem count).

Dependency: Nadin-Periodic-Principal-Eigenvalue-Aligned-Steiner-Open-Question-Exact-LargeDrift-PhaseTwist-Counterexamples-Front-and-Spreading-Speeds-Review-20261226.md (14785 B). That proof gives the constant-x-slice-mean corrector and source exact aligned e=e1 counterexample, and high-background expansions for both front and radial speeds. The present companion obtains a stronger direction classification, with a new transverse positive argument and a weighted corrector for the last-coordinate case.

## 1. Exact scope

Let n≥2 and the periodic cell be the product of circles of lengths L_i>0. For continuous real periodic μ and ξ∈R^n denote by

    k_ξ(μ) = periodic principal eigenvalue of −Δ−2ξ·∇−(|ξ|²+μ).

Write S_i for periodic Steiner rearrangement of μ in x_i alone, with source centering at L_i/2; it is performed independently on each slice. Fix any unit e∈R^n. Source: G. Nadin, SIAM J. Math. Anal. 41(6), 2388–2406 (2010), DOI10.1137/080743597, author PDF https://arxiv.org/pdf/1609.01442, Definition1.1, Eq9, §1.4. The source Proposition1.3 already gives an oblique counterexample. It explicitly asks whether a positive result survives when e=e1 in the original ordered sweep. The earlier companion addresses that narrow open question and this companion extends it.

Theorem A (single step). The following equivalence holds:

    [k_{λe}(S_i μ)≤k_{λe}(μ) for every continuous real μ and every λ≥0]
         if and only if e_i=0.

The sufficiency is for each λ, and the necessity constructs a smooth μ with strict reverse inequality for every sufficiently large λ. No claim is made of failure for every fixed small nonzero λ. The n≥2 restriction is essential: Nadin's established Theorem1.2 in n=1 gives universal monotonicity even along the longitudinal coordinate.

Theorem B (complete sweep). For every order of the n distinct coordinates and every unit e, there exists smooth μ such that the successive full Steiner rearrangement S μ in that order satisfies

    k_{λe}(S μ)>k_{λe}(μ)

for every sufficiently large λ. Thus NO nonzero drift direction rescues universal full-sweep monotonicity in n≥2. This stronger statement includes the last-coordinate parallel case where one cannot use a tilted single Fourier layer with earlier coordinates absent. After adding a sufficiently large constant, each of these counterexamples also strictly reverses source Eq10 minimal pulsating-front speed. There is no arbitrary-direction radial spreading claim here (the earlier aligned companion does prove that narrower Eq8 statement).

## 2. Transverse single step: finite-time Feynman–Kac and circular concentration

Let e_i=0, fix ξ=λe, and suppress the constant −|ξ|² in k. Put H=−Δ−2ξ·∇−μ. The positive semigroup e^(−TH) is the Feynman–Kac semigroup for product Brownian motion on the circles with coordinate generator ∂²+2ξ_j∂ and weight exp(∫_0^T μ(X_s) ds). Define

    F_T(μ)=average_{x in cell} (e^(−TH)1)(x).

We claim F_T(μ)≤F_T(S_i μ) for every T≥0. This stronger finite-time inequality yields the principal comparison directly, with no need for cyclic trace asymptotics.

The rearranged potential is continuous. Indeed, for two continuous functions on a circle their rearrangements differ in uniform norm by at most the uniform difference of the originals, by distribution inclusion. Each rearranged continuous circle function is continuous: every nonempty value interval inside its range has positive preimage length by continuity/connectedness, so its rearranged monotone profile has no jumps. A constant slice is immediate. Applying the uniform contraction to the continuously varying family of slices proves joint continuity (combine convergence in the transverse parameter with continuity of the fixed limiting rearranged slice).

For a circle of length L, use the centered arc E* of the same length as measurable E; the center can be translated to 0 for the following elementary concentration argument. For nonnegative f and symmetric decreasing g write f≺g if ∫_E f≤∫_{E*}g for all measurable E. Then ∫ f≤∫g. The property is equivalent to ∫_{E*} f*≤∫_{E*}g for all arcs, since the supremum of ∫_E f at fixed length equals the integral of f* over the centered arc. It implies ∫ W f*≤∫ Wg for every symmetric decreasing W≥0 by layer cake.

Two rules:
(i) If f≺g and a≥0, then af≺a*g. For any E,
    ∫ 1_E a f≤∫ 1_{E*} a* f*≤∫ 1_{E*} a*g.
The first inequality follows by layer cake of all factors and the fact that any intersection of sets has length at most the minimum of their lengths, attained for centered nested arcs. The second uses the preceding weight property. The comparison target a*g is symmetric decreasing.

(ii) If K is nonnegative symmetric decreasing convolution kernel on the circle and f≺g, then K*f≺K*g. The circular Riesz rearrangement inequality gives
    ∫_E K*f≤∫_{E*} K*f* = ∫ (K*1_{E*}) f*≤∫ (K*1_{E*})g.
The last weight is symmetric decreasing. To verify this latter fact, convolution of two centered arc indicators decreases in geodesic distance from the center: for half-lengths a,b≤L/2 and distance d∈[0,L/2], the overlap equals the ordinary line-interval overlap at d plus the overlap at L−d; the formula is constant or has slope −1 until possible wraparound overlap begins, where the added slope is +1 only when the first term also has slope −1 (if a+b>L/2 and L−d<a+b, then d> L−a−b≥|a−b|). Thus no increasing interval. Layer cake extends this to symmetric decreasing nonnegative factors. The circular Riesz inequality is classical; credit A. Baernstein II and B.A. Taylor, Duke Math J43(2) 245–268 (1976), Theorem2, DOI10.1215/S0012-7094-76-04322-2 (spherical kernel monotone in inner product, includes S¹), and A. Baernstein II, Convolution and rearrangement on circle, Complex Variables 12(1–4) 33–37 (1989), DOI10.1080/17476938908814351, with 1995 correction DOI10.1080/17476939508814799; only the classical nonnegative circular Riesz comparison is used. No novelty claimed for this rearrangement machinery.

For step Δt>0 the coordinate i transition density is the undrifted periodic heat kernel K_Δt(a−b). It is symmetric decreasing in circle distance: take smooth symmetric decreasing periodic approximate deltas; their derivatives on the open semicircle satisfy heat equation with zero endpoint values, initially nonpositive, hence remain nonpositive by the maximum principle. The evolved approximate deltas converge uniformly at positive time to the circle heat kernel (e.g. via the uniformly convergent Fourier series), proving the assertion. Other coordinate transition kernels, with any drift, are nonnegative and independent of i.

Fix T>0 and split into N equal intervals of length h. Approximate F_T by averaging exp(h∑_{r=0}^{N-1}μ(X_{rh})). For each fixed trajectory of the other coordinates at these times, the integral over the i coordinate is a chain of factors a_r(s)=exp(h μ(s,other_r)) and K_h(s_r−s_{r+1}), with uniform initial measure and final constant1. The omitted final transition to time T integrates to one. Starting from constant1, successively applying rule (i) and rule (ii) (from either end of the chain) gives comparison with each a_r replaced by a_r*, since the initial constant is already symmetric decreasing and every comparison target remains so. The exponential is increasing, so a_r*=exp(h S_i μ(s,other_r)). At the end integrate, using the concentration inequality on the whole circle. Integrate over the unchanged joint law of other coordinates; independence of coordinate Brownian motions supplies precisely the product conditional law in i. This proves the discrete-time inequality.

By continuity of Brownian paths and of both potentials on the compact torus, the Riemann sums converge pathwise to the time integral. The exponential is bounded by e^(T||μ||∞) uniformly (rearrangement preserves range), so dominated convergence gives F_T comparison. For the positive periodic principal eigenfunction r of H with eigenvalue j, positive constants a,b exist with a r≤1≤b r. Semigroup positivity gives

    a e^(−Tj)r ≤ e^(−TH)1 ≤ b e^(−Tj)r.

Averaging and taking −T^−1 log as T→∞ yields j. Therefore j(S_i μ)≤j(μ); subtract the common |ξ|² to obtain Theorem A sufficiency. This proof uses no heat trace, nonselfadjoint cancellation issue or unjustified spectral radius limit.

## 3. Nontransverse step: integer tilted layers on an arbitrary rectangular torus

Fix i with e_i≠0 and any j≠i. Let ω_l=2π/L_l. Choose integers m≠0 and n≠0, and define a vector κ supported on i,j by κ_i=mω_i, κ_j=nω_j. Let v be a nonconstant, real smooth 2π-periodic function of zero mean with v=v* centered at π (for example −cos). Set μ(x)=v(κ·x), q_i(x)=v(ω_i x_i). For each x' omitting i, varying x_i traverses the v-circle exactly |m| times, with arbitrary phase; its value distribution is that of v. Thus S_i μ=q_i exactly, regardless of signs of m,n and regardless of other fixed coordinates.

The principal eigenvalue j(λ;μ)=k_{λe}(μ)+λ² is the one-dimensional periodic principal eigenvalue of

    −a d²/ds²−2λ b d/ds−v(s),

where a=|κ|²>0 and b=e·κ. This follows by lifting a strictly positive periodic one-dimensional eigenfunction (the integer κ harmonics guarantee periodicity on the full torus), then using uniqueness. The rearranged profile has a_*=ω_i², b_*=e_iω_i≠0.

If b≠0, with t=(2λ b)^−1 (possibly negative) and V=(1/2π)∫ v²>0, the Riccati test from the earlier companion gives

    j(λ;μ)=−a V/(4λ² b²)+O(λ^−3).

Explicitly use h=−tv+a t² v'−t³[a²v''+a(v²−V)], zero-mean and periodic, and the positive exponential of any periodic primitive. The quotient is −aVt²+O(|t|³) uniformly, by direct expansion; the positive adjoint bounds the actual eigenvalue. This works for either sign of b. For b=0, j(λ;μ)=j(0;μ)<0, independent of λ: the one-dimensional selfadjoint Rayleigh quotient at constant1 is 0, and equality would make 1 an eigenfunction, contrary to v nonconstant. The rearranged j tends0 since b_*≠0.

Choose κ so that either b=0, or

    a/b² > a_*/b_*² =1/e_i².

If e_j=0 take m=n=1; denominator then is e_i²ω_i² while numerator ω_i²+ω_j². If e_j≠0, let positive integer n increase, and choose m the nearest integer to −n e_jω_j/(e_iω_i). For n sufficiently large, m≠0 and |b|≤|e_iω_i|/2, while a→∞. Choose one fixed such pair, with either b=0 or the strict ratio. There is no simultaneous λ-dependent frequency approximation. The exact periodic reduction and preceding asymptotic now imply

    k_{λe}(S_i μ)>k_{λe}(μ)

for every sufficiently large λ. This proves Theorem A necessity and answers the single-step universal quantifier exactly.

## 4. Complete sweep when some nonzero drift component is not last

Take any ordering τ=(τ_1,...,τ_n). If e_{τ_r}≠0 for some r<n, set i=τ_r and choose j=τ_s with s>r, for example s=n. Use §3. All coordinates earlier than i are absent from μ and their rearrangements are inert. The i step gives q_i exactly. Every later coordinate is absent from q_i, so the complete sweep Sμ=q_i. The strict high-drift comparison follows. This covers every e except those supported solely on the last coordinate, including all non-coordinate directions and all coordinate directions occurring before last.

## 5. Complete sweep with drift only along last coordinate: weighted phase correction

Now assume e=±e_i where i=τ_n. Pick any earlier coordinate j and denote x=x_i, y=x_j. Other coordinates will be absent. Let v(x) be nonconstant, zero-mean, smooth L_x-periodic source-centered unimodal profile. Let ψ(y)=−cos(2π y/L_y), centered at L_y/2, and take

    m(y)=C ψ(y),  g(y)=ε ψ(y),
    μ(x,y)=m(y)+v(x+g(y)),

where ε≠0 and C>|ε| ||v'||∞. This potential is already exactly fixed by y-Steiner for every fixed x: ψ is symmetric about L_y/2, hence so are m and g and μ(x,·). On [0,L_y/2],

    ∂_y μ=(C+ε v'(x+g(y))) ψ'(y)≥0

with strict positivity in the interior. This verifies source rearrangement monotonicity on *every* slice, not just a global distribution. Other earlier coordinates are absent. The last x-Steiner replaces the translated v by v(x), preserving m(y), so Sμ=m(y)+v(x).

We prove a weighted generalization of the previous aligned drift expansion. Let φ(y)>0 be the periodic ground state of −∂_y²−m(y) with principal eigenvalue j_0 and normalization (1/L_y)∫φ²=1. It is smooth and bounded away from zero. For any smooth q(x,y) with zero x-slice mean, the principal eigenvalue j(p;m+q) of −Δ−2p∂_x−m−q obeys, as p→+∞,

    j(p;m+q)=j_0−A_m(q)/(4p²)+O(p^−3),
    A_m(q)=<φ(y)² |∇ P(x,y)|²>,

with P the zero-x-mean primitive P_x=q, and <> the normalized product area measure.

Proof: put t=(2p)^−1, D=Δ+2(φ'/φ)∂_y. Testing with φ(y)e^W gives exactly

    H(φ e^W)/(φ e^W)=j_0−DW−|∇W|²−t^−1∂_xW−q.

Choose W_1=−P, choose \widetilde W_2 of zero x-mean satisfying ∂_x\widetilde W_2=−DW_1, and define A_y=(1/L_x)∫|∇W_1|²dx, A=A_m(q). Choose y-periodic G_2 solving

    −(∂_y²+2φ'/φ ∂_y) G_2=A_y−A.

Such a smooth solution exists: equivalently −(φ²G_2')'=φ²(A_y−A), whose RHS has zero integral by the definition of A and normalization of φ. Integrate once; choose the arbitrary additive constant in φ² G_2' to make ∫G_2'=0 (coefficient ∫φ^−2 positive finite); integrate again to a periodic smooth G_2. Set W_2=\widetilde W_2+G_2. The x-average of −DW_2−|∇W_1|²+A is zero, so choose periodic W_3 of zero x-mean with this x-derivative. Then W=tW_1+t²W_2+t³W_3 gives the quotient j_0−At²+O(t³) uniformly, precisely by the same finite polynomial expansion as the earlier companion. The positive adjoint eigenfunction bounds prove the weighted asymptotic, no spectral-limit assumption.

For the phase profiles q(x,y)=v(x+g(y)) and q^*(x,y)=v(x), the primitive is U(x+g(y)) and U(x), where U'=v and U mean-zero. If V=(1/L_x)∫v²>0, then

    A_m(q)=V[1+(1/L_y)∫φ²(g')²dy],   A_m(q^*)=V.

Since g is nonconstant and φ>0, the difference is strictly positive. Thus the actual complete-sweep comparison reverses at every sufficiently large λ=p for e=e_i, and e=−e_i is identical because the real periodic operators with opposite drift are adjoints and have the same real principal eigenvalue. The unused dimensions contribute zero derivatives to the lifted positive eigenfunctions, so uniqueness extends the exact result to every n≥2. This resolves the only remaining case from §4 and proves Theorem B in full.

## 6. Consequence for source minimal front speed, all directions

For any of our smooth μ and its rearrangement Sμ, put growth M+μ with M>||μ||∞; logistic KPP reaction is strictly positive between 0 and 1. Constants commute with rearrangement and shift j=k+λ² by −M. Source Eq10 therefore reads

    c_e^*(M+μ)=min_{λ>0}[λ+(M−j(λ;μ))/λ].

Bound |j(λ;μ)|≤Q=||μ||∞ using constant positive test, uniformly in λ, and same Q for Sμ. Coercivity and continuity give minima. Comparison at λ=√M implies every minimizer satisfies λ/√M→1, as proved in the aligned companion (divide λ+(M−Q)/λ≤2√M+Q/√M by √M). For fixed constructed μ, §3 or §5 gives j(λ;μ)<j(λ;Sμ) at all sufficiently large λ. Hence for all sufficiently large M, evaluate the original speed objective at an original minimizer: it is strictly greater there than the rearranged speed objective, which in turn is at least its own minimum. Thus c_e^*(M+μ)>c_e^*(M+Sμ). This proves reversal of the actual source front formula for every direction. For a transverse single step the pointwise favorable eigenvalue ordering also implies c_e^*(M+S_i μ)≥c_e^*(M+μ). Neither argument identifies the multidimensional radial spreading speed with c_e^*: source Eq8 allows all vectors ξ with ξ·e>0, and that different optimization is not claimed here beyond the separately proved previous aligned profile theorem.

## 7. Prior gates, credit, and limitations

Source Nadin arXiv1609.01442 and DOI10.1137/080743597 checked directly. Credit his Theorem1.2 n=1, original oblique counterexample Proposition1.3, exact coordinate order §1.4, and his use of older large-drift leading limit Eq33. The new statements here are the full single-step direction criterion (transverse sufficiency derived via classical circular inequalities) and every-direction failure of the complete ordered sweep. The arbitrary e direction result is existential in μ and large λ, not a universal fixed potential, and no statement at fixed λ>0 small.

Primary circular rearrangement literature credited above; the 1976 spherical theorem is sufficient for the classical circle case, avoiding reliance on detailed stronger claims of the corrected 1989 paper. The separate Nadin parabolic paper "The principal eigenvalue of a space-time periodic parabolic operator" DOI10.1007/s10231-008-0075-4, Theorem3.9, establishes a no-advection periodic spatial rearrangement result, using periodic Talenti-like comparison; not claimed new here. Bogosel–Mazari-Fouquer–Nadin arXiv2501.02900 §1.1 (2025) explicitly discusses earlier rearrangement theory and parabolic time/spatial issues; its problem is ∂_t−Δ−m and distinct from the elliptic constant aligned drift/ordered-sweep question. Targeted conventional primary searches for transverse drift and aligned periodic Steiner returned original Nadin and related classical circular rearrangements, no identical classification. Specialty direct access remained unavailable in the prior source gate; no definitive priority claim. Exact repo source ID was zero before prior freeze; this is a companion, not duplicate separate discovery.

No external contact, outside peer review or physical/empirical claims. Additional prior attribution: Friedberg–Luttinger, DOI 10.1007/BF00251861 (1976; earlier 1973 report), gives circular rearrangement inequalities; Nadin Proposition 3.1 already provides the generic front-speed/eigenvalue ordering equivalence, not the claimed all-direction classification.
