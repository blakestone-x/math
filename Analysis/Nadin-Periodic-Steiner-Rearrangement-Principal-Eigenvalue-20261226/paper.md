# Nadin's aligned-direction periodic Steiner question: large-drift corrector, phase-twist counterexamples, and both speed reversals

26 December 2026. Two independent cold internal mathematical and primary-source audits passed. Frozen exact audit source SHA256: b864e7ee8b3a11fb460cce004bd8d2fc68adcec250e746b8ed484a5c6aae4687. Priority remains provisional; no outside peer review or complete Lean proof claimed. All statements are mathematical properties of the periodic reaction-diffusion model, not empirical or device claims.

## 1. Source and precise open question

Grégoire Nadin, "The effect of the Schwarz rearrangement on the periodic principal eigenvalue of a nonsymmetric operator," SIAM J. Math. Anal. 41(6), 2388–2406 (2010), DOI 10.1137/080743597; author preprint https://arxiv.org/pdf/1609.01442 (v1, 6 Sep 2016, 23 pp.; original journal 2010). Direct primary source checked 2026-12-26.

Source Eq. (9), p.4, uses the negative elliptic operator
[
  -L_\xi=-\Delta-2\xi\cdot\nabla-(|\xi|^2+\mu).
]
Its periodic principal eigenvalue is denoted k_\xi(\mu), with a positive periodic eigenfunction. Definition 1.1 (p.5) takes periodic rearrangement centered at L/2, nondecreasing from 0 to L/2, equidistributed on a period. Section 1.4 (p.6) defines successive Steiner rearrangement in coordinates x_1, ..., x_N in that order, explicitly noting that other orders can differ. Proposition 1.3 already gives a higher-dimensional counterexample, but the actual construction on pp.14–15 takes \mu_0(x+y) and drift e=(1,-1) perpendicular to x+y (a normalization of e only rescales \lambda). At the end of §1.4, p.7, the author explicitly leaves open the case e=e_1, suggesting Theorem 1.2 may hold there. Theorem 1.2 is the one-dimensional inequality k_\lambda(\mu^*)\le k_\lambda(\mu). We answer that aligned open question negatively, not Proposition 1.3, which is credited.

Source Eq. (10) defines minimal pulsating-front speed c_e^*(\mu)=inf_{\lambda>0}[-k_{\lambda e}(\mu)/\lambda]. Distinctly, Eq. (8) defines localized-invasion spreading speed w_e^*(\mu)=inf_{\xi\cdot e>0}[-k_\xi(\mu)/(\xi\cdot e)]. Both formulas apply, in particular, to smooth strictly positive logistic growth f(x,u)=\mu(x)u(1-u). We prove respective strict reversals for the same phase-twisted family by adding a sufficiently large positive constant. The source's separate conjecture Eq. (48), involving simultaneous diffusion/growth rearrangement, and unrestricted shape optimization of bang-bang sets are NOT addressed.

## 2. A reusable large-aligned-drift corrector lemma

Work on the two-torus of cell lengths L_x,L_y>0, with normalized integration denoted brackets <·>. Consider real C^\infty periodic q(x,y) satisfying

   (1/L_x)∫_0^{L_x} q(x,y) dx=0  for every y.

This assumption is not merely total mean zero. Let P=\partial_x^{-1}q be the unique periodic primitive with zero x-average on every slice, and put

   A(q)=<|\nabla P|²>=<q²+|\partial_y P|²>.

For p>0 and z∈R let j(p,z;q) be the principal eigenvalue of

   H_{p,z,q}=−\Delta−2p\partial_x−2z\partial_y−q.

**Lemma.** As p→∞,
[
 j(p,z;q)=-\frac{A(q)}{4p^2}+O(p^{-3}),
]
uniformly for z in any fixed compact interval. If a constant mean M is added to q, the eigenvalue of H is exactly j−M. The source eigenvalue of −L_{(p,z)} is j−M−p²−z². For the lemma, no rearrangement, nonlinear front, or spectral convergence assumption is made.

Proof: put t=(2p)^{-1}, D_z=\Delta+2z\partial_y. For a real periodic W, the pointwise quotient on a positive periodic function e^W is

   H e^W/e^W = −D_z W−|\nabla W|²−t^{-1}\partial_x W−q.

For any positive C² periodic test function this quotient bounds the principal eigenvalue between its min and max: multiply by the positive adjoint principal eigenfunction, integrate, and divide by the positive weighted integral of the test. Existence and simplicity of the periodic elliptic principal eigenpairs are standard under these smooth bounded conditions and part of Nadin's setup.

Write P_0=P and W_1=−P_0. Then −\partial_x W_1−q=0. Choose \widetilde W_2 with zero x-average solving

   \partial_x \widetilde W_2=−D_z W_1.

This is possible because x-averaging commutes with D_z and W_1 has zero x-average. Let

   A_y(y)=(1/L_x)∫_0^{L_x}|\nabla W_1(x,y)|² dx,
   A=<A_y>_y=A(q).

Choose the unique periodic zero-y-mean smooth G_2 satisfying

   −(\partial_y²+2z\partial_y)G_2=A_y−A.

The right side has zero mean. On nonzero Fourier mode k on the y-circle the multiplier of the left operator is (2πk/L_y)²−2iz(2πk/L_y), whose magnitude is at least (2πk/L_y)². This proves existence, smoothness, and all fixed derivative bounds uniformly over bounded z. Put W_2=\widetilde W_2+G_2; this leaves its x-derivative unchanged. The x-average of

   −D_z W_2−|\nabla W_1|²+A

is −(\partial_y²+2z\partial_y)G_2−A_y+A=0. Thus choose the periodic zero-x-mean W_3 satisfying

   \partial_x W_3=−D_z W_2−|\nabla W_1|²+A.

Set W=tW_1+t²W_2+t³W_3. Expanding the quotient, the constant and t terms vanish and the t² coefficient is −A:
[
 H e^W/e^W=-At^2-t^3D_zW_3-
 (|\nabla W|^2-t^2|\nabla W_1|^2).
]
The remainder is O(t³) uniformly in space and bounded z, from the explicitly constructed smooth periodic correctors. The positive test e^W and the preceding min-max bounds prove the lemma. No asymptotic interchange with an unknown eigenfunction is needed. Notice that only the transverse Poisson corrector G_2 accommodates the nonconstant x-average of the squared phase gradient; omitting it would generally give an incorrect pointwise expansion.

## 3. Strict counterexample to the exact coordinate-ordered aligned question

Let v be any nonconstant real smooth L_x-periodic profile with zero mean, symmetric about L_x/2 and nondecreasing on [0,L_x/2]. Put V=(1/L_x)∫v²>0. Let g(y) be any smooth L_y-periodic real phase, or a smooth lifted phase with g(y+L_y)−g(y) an integer multiple of L_x. Assume g' is not identically zero. Define

   q(x,y)=v(x+g(y)),  q^*(x,y)=v(x).

For every y, the profile q(·,y) is a translate of v, so its actual source periodic Schwarz rearrangement is exactly v(x), with no approximation. After the first x-coordinate Steiner step, the function no longer depends on y; the next y-step leaves it unchanged. Thus q^* is the exact ordered Steiner rearrangement requested by the source. The x-slice means are zero for both.

Let U be the zero-mean periodic primitive of v. Then P(x,y)=U(x+g(y)) is periodic even if the phase has integer winding, has zero x-average, and P_x=v(x+g(y)), P_y=g'(y)v(x+g(y)). Direct integration gives

   A(q)=V[1+(1/L_y)∫g'(y)²dy],  A(q^*)=V.

The difference B=A(q)−A(q^*) is strictly positive. Apply the lemma at z=0:

   k_{p e_1}(q^*)−k_{p e_1}(q)
     =B/(4p²)+O(p^{-3})>0

for every sufficiently large p. This disproves the source's aligned open suggestion on any fixed rectangular torus. It is not the already-known perpendicular-drift counterexample: e=e_1, and that is exactly the first coordinate rearranged, with q nonconstant along it. In any dimension N≥2 take q independent of x_3,...,x_N, obtaining the identical positive lifted eigenfunction, with unused Steiner steps inert. The dimension-2 theorem alone resolves the multidimensional open suggestion.

At p=0 the ordering is the ordinary symmetric variational one, as known in the source. For the simple diagonal family on equal periods, it is strict in that opposite direction: q(x,y)=v(x+y) reduces to the one-dimensional selfadjoint operator −2d²/ds²−v(s), while q^*=v(x) reduces to −d²/ds²−v(s). Evaluating the latter at the positive normalized principal eigenfunction of the former strictly lowers its Rayleigh quotient, since a constant eigenfunction would force v constant. Hence k_0(q^*)<k_0(q). This exact reversal at high drift is not a monotonicity-in-diffusivity statement for all drifts.

## 4. A concrete fully bounded finite witness, no numerical solver

Take L_x=L_y=2π, v(s)=−cos(s) (maximum at π, correct source centering), g(y)=y. For the q and q^* respectively the actual 2D principal eigenvalues reduce, by substitution of a positive one-dimensional eigenfunction and uniqueness, to those of

   H_{a,p}=−a d²/ds²−2p d/ds−v(s),

minus p², with a=2 and a=1. Denote the eigenvalues j_a(p), and take t=(2p)^−1. The following simple Riccati test also proves the expansion independently in the diagonal case.

For a=1 or 2 write h=h_1t+h_2t²+h_3t³ with

   h_1=−v; h_2=a v'; h_3=−a²v''−a(v²−1/2).

All h_i have zero period average. Let W be any periodic primitive of h. Then

   H_{a,p}e^W/e^W = −a t²/2 −a t³ h_3'−a(h²−t²v²).

For 0<t≤1/100, |h_1|≤1, |h_2|≤2, |h_3|≤5, |h_3'|≤8. Consequently |h−t h_1|≤(21/10)t² and |h|+t|h_1|≤(21/10)t. The remainder is bounded by

   (2·8+2·(21/10)²)t³ <25 t³.

Hence Δ(k)=j_1−j_2≥ t²/2−50t³>0 for all p≥100 (t≤1/200). In particular p=100 is an explicit finite aligned counterexample with smooth positive growth after adding, e.g., any constant M>1, which shifts the two eigenvalues equally. It involves only exact integer/fraction estimates, not a computed spectrum.

For the exact front-speed inequality below one may take M=40000 in this witness. The constant test function gives |j_a(p)|≤1 for all p. Thus the minimizing p of p+(M−j_a(p))/p is >100, since at p≤100 this objective is at least p+(39999)/p≥49999/100=499.99, whereas p=200 gives at most 400+1/200=400.005. At all p≥100, j_2<j_1, so at the minimizer p_2 of the original profile the original objective is greater than the rearranged objective, which is at least the rearranged infimum. This is a finite exact witness for reversal of Eq. (10), not just an asymptotic existence result.

## 5. Both exact source speeds and their sharp high-background comparison

More generally let q be any smooth x-slice-zero profile as in §2, and M>Q=||q||∞. For logistic growth M+q, the two source speeds in direction e_1 are
[
 c(M;q)=\min_{p>0}\{p+(M-j(p,0;q))/p\},
\quad w(M;q)=\min_{p>0,z\in\mathbb R}\{p+z^2/p+(M-j(p,z;q))/p\}.
]
These are source Eqs. (10) and (8), respectively. They need not agree exactly in 2D. The uniform bound |j(p,z;q)|≤Q follows from the constant positive test independent of p,z. The principal eigenvalue is continuous in p,z (standard bounded-cell elliptic dependence; equivalently smooth local perturbation of the simple principal eigenvalue with fixed H² domain). Since M>Q, each objective tends uniformly to infinity for p→0 or p→∞, and z unbounded with p bounded is also coercive. Both minima are attained.

Consider any minimizing pair (p_M,z_M) for w; the c case is the same with z_M=0. At p=√M,z=0 the objective is at most 2√M+Q/√M. Thus

   p_M+(M−Q)/p_M+z_M²/p_M ≤2√M+Q/√M.

Divide by √M. Since the first two terms have unique limiting minimizer p/√M=1, the displayed bound forces p_M/√M→1 and z_M/√M→0 (coercivity of u+(1−Q/M)/u on (0,∞) gives compactness). In fact z_M=O(1): subtract the bound p+(M−Q)/p≥2√(M−Q) to get z_M²/p_M≤2√M+Q/√M−2√(M−Q)=O(M^-1/2). Since p_M=O(√M), z_M²=O(1). These estimates hold uniformly over all minimizers, not merely a selected branch.

The large-aligned-drift lemma therefore applies uniformly at every minimizing pair:
[
 -j(p_M,z_M;q)/p_M
 =A(q)/(4p_M^3)+O(p_M^{-4})
 =A(q)/(4M^{3/2})+o(M^{-3/2}).
]
The remaining objective p_M+M/p_M+z_M²/p_M is ≥2√M. This gives the sharp lower bound. The matching upper bound is the trial p=√M,z=0, using the same lemma. Therefore
[
 c(M;q)=2\sqrt M+\frac{A(q)}{4M^{3/2}}+o(M^{-3/2}),
\qquad
 w(M;q)=2\sqrt M+\frac{A(q)}{4M^{3/2}}+o(M^{-3/2}).
]
No assertion that the minimizing direction for w is exactly e_1 is used. Note that the eigenvalue drift parameter p is not a physical velocity field in the original KPP equation; it is the exponential-weight parameter determining the front/spreading speed.

For the phase-twisted profile of §3, A(q)>A(q^*), and adding M commutes with ordered Steiner rearrangement. Consequently both
[
 c(M;q)>c(M;q^*),\qquad w(M;q)>w(M;q^*)
]
for every sufficiently large M, with the same strictly positive leading gap B/(4M^{3/2}). For the diagonal finite witness the Eq.(10) inequality additionally has the explicit M above. The w-asymptotic proof is fully 2D and uses the actual vector minimization, not an incorrect identification of Eqs. (8) and (10).

The proof also reveals the mechanism: large longitudinal exponential tilting averages the growth to its common slice mean at leading order, but the first nonzero correction is the gradient energy of its longitudinal primitive. A transverse phase twist adds positive energy to this primitive while preserving every longitudinal growth-rate distribution. Ordered longitudinal Steiner rearrangement erases exactly that contribution, reversing the naive order. Nothing here proves that every fragmented configuration is faster, nor identifies global optimizing shapes.

## 6. Direct prior and scope gates

Source primary checked directly: arXiv1609.01442 pp.4–7, 14–15, and SIAM DOI10.1137/080743597. Explicitly credit Nadin's one-dimensional result, original higher-dimensional oblique counterexample, the actual x-then-y ordering, source large-drift limit Eq.(33) credited to Berestycki–Hamel–Nadirashvili, and source front/spreading formulas Eq.(8)/(10). Eq.(33) alone only gives the common leading mean-zero limit for our phase twists, not their second-order strict comparison. Periodic elliptic principal eigenfunction/min–max testing is standard, no novelty claim for it. The proof is a finite corrector estimate rather than a new principal eigenvalue existence theory.

Exact live GitHub code search of blakestone-x/math default branch for 1609.01442 returned zero results before investment. Targeted primary-index searches for the title/author plus aligned drift, coordinate e_1, Steiner, large drift, and later counterexamples (including recent 2024–2026) returned Nadin's original and broadly related work, not the exact aligned result. Nadin's own HDR 2018 Chap.5 still discusses the oblique counterexample and higher-dimensional limitations. Bogosel–Mazari–Nadin "Optimisation of space-time periodic eigenvalues" 2025 is about time-periodic parabolic rearrangement and related problems, not an established exact overlap from accessible abstract (a further direct review is useful). Direct aiXiv public search URL for source ID and keywords was inaccessible by available web open; indexed specialty searches returned no matching result. No full-catalog priority clearance, no exclusive claiming of novelty. Two independent mathematical and primary-source audits passed. Explicit prior credit: Nadin Proposition 3.1 (p.14) already establishes the general equivalence between all-parameter longitudinal eigenvalue comparisons and all-background front-speed comparisons. The exact quantitative high-background expansions and radial-speed analysis here are distinct.

No external researcher contact or acceptance claim.
