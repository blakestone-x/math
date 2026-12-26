# Thin-annulus lattice fluctuations: arbitrary shrinking rates with generic random orientation, and exact constant-width obstructions

Research theorem in the randomized lattice count setting of S. Schlie, *On the randomized lattice-point count problem*, arXiv:2611.16769v1 (2026), §4.2 and §6; strengthening in the joint rotation/translation model and an exact slow-width refinement for the spherical translation-only model. Independent internal mathematical audits passed; priority provisional.

## 1. Statements and precise scope

Let d≥2, K⊂R^d a convex body containing 0 in its interior, with C∞ boundary and positive Gaussian curvature everywhere. For λ→∞ and t→0+, consider its homothetic annulus
  A_{λ,t}= (λ+t/2)K \ (λ−t/2)K,
where λ>t/2. Let R be Haar-uniform rotation in SO(d) and T independently uniform in [0,1)^d. Define N_{λ,t}=#((R A_{λ,t}+T)∩Z^d). Its mean is exactly volume m_{λ,t}=|A_{λ,t}| ∼ d|K|λ^{d−1}t. Write h(u)=sup_{x∈K} x·u for the support function on S^{d−1}, w(u)=h(u)+h(−u) for its width.

**Theorem 1.** If the spherical gradient ∇_S w≠0 almost everywhere, then
  Var(N_{λ,t})/E N_{λ,t} → 1
for every joint limit λ→∞ and t→0+, with no restriction on their relative rates. In particular the conclusion holds for every positive-curvature real-analytic boundary body whose width is nonconstant. The assertion is about second moments, not convergence to a Poisson law. Haar rotation is essential in this proof; it does not remove the restriction for the translation-only model addressed by Schlie §4.2 and Colzani–Gariboldi–Gigante (2021).

**Theorem 2.** Conversely, if K has constant width w(u)=w_0>0, there exist t_j→0 and λ_j→∞ (with t_j λ_j^ε→∞ for every ε>0) along which Var N/E N has a limit other than 1. This holds in every dimension d≥2, even if rotation is randomized. Therefore among all real-analytic positive-curvature bodies, nonconstant width is equivalent to the universal arbitrary-shrinking-rate mean/variance equivalence in the joint rotation/translation model. The same equivalence is not claimed for general merely smooth nonconstant widths with positive-measure critical sets.

**Theorem 3 (spherical exact ratios).** For K the Euclidean unit ball, joint rotation does not affect counts, so the following holds also for random translation alone. For every fixed c∈R, there exist t_j→0, λ_j→∞ with t_j λ_j^ε→∞ for all ε>0, along which
  Var N/E N → F_d(c) = (2/I_0) ∫_0^∞ [sin²(π x)/x²] cos²(2π c x−π(d−1)/4) dx,
  I_0=π²/2.
Consequently:
- d≡1 mod4: exact attainable limiting ratios include all [1,2].
- d≡3 mod4: exact attainable limiting ratios include all [0,1] (the extreme 0 previously known at order level).
- even d: exact attainable limiting ratios include [1−3log(3)/(2π), 1+3log(3)/(2π)]. In particular the ratio can tend to approximately 0.47545 or 1.52455, contradicting any universal variance/mean equivalence with arbitrary slow shrinking width even though the order Θ(mean) remains correct.
All intervals here are inclusion claims, not optimal characterization of the entire subsequential limit set.

The proof uses the classical stationary-phase expansion of the Fourier transform and its thin-annulus refinement established in Colzani–Gariboldi–Gigante, rather than claiming these analytical tools as new. Schlie §4.2 and the original 2021 paper ask if the translation-only sufficient condition t≤λ^{−α}, α>(d−1)/(d+1), can be weakened. The present companion does not settle the translation-only threshold; the linked main theorem separately establishes every positive polynomial exponent. It establishes an unrestricted-shrink-rate rotated result and a sharp shape distinction for analytic boundaries; spherical counterexamples strengthen already known critical-dimension order phenomena to explicit exact ratios, including even dimensions.

## 2. Fourier formula, spherical averaging and error estimates

Use Fourier convention \hat f(ξ)=∫ f(x)e^{−2πi x·ξ}dx. Conditioning on R, uniform translation implies E[N|R]=|A_{λ,t}| by tiling R^d with translated unit fundamental cubes. Thus law of total variance and Parseval on the torus give
  Var N = Σ_{k∈Z^d\{0}} ∫_{S^{d−1}} |\hat 1_{A_{λ,t}}(|k|u)|² dσ(u),
where σ is the spherical probability measure. Indeed the Fourier coefficient for the translated counting function is \hat 1_{A_{λ,t}}(R^{-1}k); SO(d) transports each nonzero lattice direction uniformly over the sphere. Sum and integral interchange by nonnegativity. The shifted counting function is bounded for each fixed compact annulus, so Parseval is legitimate.

Let x(u) be the unique boundary point with outward normal u, let a(u)=κ(x(u))^{-1/2}>0, and abbreviate h_+=h(u), h_−=h(−u), a_+=a(u), a_−=a(−u). Put φ=π(d−1)/4 and ρ=|k|. The classical stationary-phase expansion with differentiated remainder, equivalently Colzani–Gariboldi–Gigante Lemmas 2.2–2.3 (published numbering; arXiv:1807.06889v1 Lemmas 2–3), gives the leading term
  A(λ,t,ρu) = π^{-1} λ^{(d−1)/2}ρ^{−(d+1)/2}
    [a_+ e^{−2πi λρ h_+ +iφ} sin(π tρ h_+) + a_− e^{+2πi λρ h_− −iφ} sin(π tρ h_−)]
with remainder B bounded by C λ^{(d−3)/2}tρ^{−(d+1)/2} for λ≥1, 0<t≤λ, ρ≥1. Here h(u) and a(u) are smooth, bounded positive functions; signs follow from x(−u)·u=−h(−u), so the negative sine and negative coefficient cancel in the first term of the usual two-stationary-point formula.

The same estimate follows by subtracting the leading terms for radial scales λ±t/2, replacing scale amplitudes by λ^{(d−1)/2}, and using the derivative control O(|ξ|^{−(d+3)/2}) on the original stationary-phase remainder to estimate its radial finite difference. It is important that the bound is proportional to t even for arbitrarily thin annuli.

Let z=tρ. Since |sin(π z h)|≤C min(1,z), uniformly in u,
  |A|≤C λ^{(d−1)/2}ρ^{−(d+1)/2} min(1,tρ).
For 0<t≤1, dyadic ring counting gives
  Σ_{0<|k|≤1/t}|k|^{−d} = O(log(2/t)),
  Σ_{|k|>1/t}|k|^{−d−1}=O(t),
  Σ_{k≠0}|k|^{−d−1}<∞.
Thus after angular integration
  Σ 2|AB| = O(λ^{d−2}t² log(2/t)),
  Σ |B|² = O(λ^{d−3}t²).
Both are o(λ^{d−1}t) in every joint limit here. We have
  Var N = X+Y+o(λ^{d−1}t),
where the diagonal term is
  X=π^{−2} λ^{d−1} Σ_{k≠0}ρ^{−d−1} ∫ [a_+² sin²(π tρ h_+)+a_−² sin²(π tρ h_−)]dσ
and the cross term is
  Y=2π^{−2} λ^{d−1} Σ_{k≠0}ρ^{−d−1} ∫ a_+a_− sin(π tρ h_+)sin(π tρ h_−)
           cos(2π λρ w(u)−2φ)dσ.
These agree with the source decomposition after substituting the signed support functions and averaging rotation.

## 3. Uniform diagonal asymptotics

We use an elementary radial Riemann-sum fact: if f(x) is continuous for x≠0 and bounded by C min(|x|^{1−d}, |x|^{−d−1}), then
  t^d Σ_{k≠0} f(tk) → ∫_{R^d} f(x)dx
as t→0+. On any compact annulus excluding zero this is the usual Riemann sum (or include smooth truncation cutoffs). The integral and discrete sum over |x|<η have absolute values O(η), because t^d Σ_{0<|tk|<η}|tk|^{1−d}≤Ct(η/t)=Cη by lattice shell counts, with an empty sum if η≤t. The tails |x|>M similarly O(1/M). Let η→0 and M→∞ after approximation. The bound applies also to sign-changing f.

The diagonal term uses f(x)=|x|^{−d−1} ∫ [a_+² sin²(π|x|h_+)+a_−² sin²(π|x|h_−)]dσ. This f satisfies the stated bounds. Since ρ^{−d−1}=t^{d+1}|tk|^{−d−1}, dividing X by λ^{d−1}t gives π^{-2} times its Riemann-sum limit. In polar coordinates with sphere area S_{d−1}, the radial integral
  ∫_0^∞ sin²(π h x)x^{−2}dx=(π²/2)h, h>0,
by Plancherel for the rectangular interval (or integration by parts and the Dirichlet sine integral). The +/− terms have equal sphere integral. Hence
  X/(λ^{d−1}t) → S_{d−1} ∫ h(u)κ(x(u))^{-1}dσ(u).
The Gauss map pushes κ dS on ∂K to spherical area, so this is ∫_{∂K} x·ν(x) dS(x)=d|K| by divergence theorem. Therefore X/m→1, independent of t/λ. This constant uses the actual surface and support functions, not the surface area of K alone.

## 4. Nonconstant width: uniformly negligible cross term under rotation

Assume the spherical gradient ∇_S w≠0 almost everywhere. We show
  ∫ a_+a_− sin(π z h_+)sin(π z h_−) e^{2πi λρ w(u)}dσ
   = o(min(1,z²))
uniformly for all ρ≥1 in the regime λ→∞, t→0, z=tρ.

Fix η>0. By the zero-measure critical set assumption, choose δ>0 sufficiently small that the spherical measure of {|\nabla_S w|≤2δ} is less than η. Choose a smooth cutoff χ supported on {|\nabla_S w|>δ} and equal to 1 on {|\nabla_S w|≥2δ}, for instance applying a smooth one-dimensional cutoff to |\nabla_S w|². The complementary integral is bounded in absolute value by Cη min(1,z²), uniformly, using smooth bounded supports and curvatures.

On the χ support, first take 0<z≤1. The functions sin(π z h_+)/z and sin(π z h_−)/z, together with all their first derivatives in u, are bounded uniformly in z∈(0,1]. Thus the normalized amplitude χ a_+a_− sin(π z h_+)sin(π z h_−)/z² has a C¹ bound independent of z. Apply integration by parts on the sphere with vector field ∇w/|\nabla w|², localized to the cutoff region. One obtains O_δ((λρ)^{-1}) for the integral divided by z², since derivatives of the vector field there bounded. Compact boundaryless sphere ensures no boundary term; use cutoff in open region where ∇w is nonzero.

For z>1, expand the sine product as a sum of four complex exponentials with constants of modulus 1/4. Each integral now has phase
  2π λρ [w(u)+(t/(2λ))(s_+ h_+ + s_− h_−)],
where s_±∈{−1,1}. The four perturbed bracketed phases have bounded C² norms and gradients ≥δ/2 on the χ support for all sufficiently large λ and t/λ small, as h smooth fixed. Smooth amplitude χ a_+a_− is independent of ρ,z. The same integration by parts gives O_δ((λρ)^{-1}), uniformly, and here min(1,z²)=1.

As ρ≥1, the normalized integral has bound Cη+C_δ/λ for all ρ, and η arbitrary; claimed uniform little-o follows. Consequently
  |Y| ≤ o(1) λ^{d−1} Σ_{k≠0}ρ^{-d−1}min(1,t²ρ²)
       = o(λ^{d−1}t)
by the same shell estimates as in §2, or the radial Riemann lemma. Together with X and error bounds this proves Theorem 1.

For a real-analytic C∞ positive-curvature boundary, the inverse Gauss map is real analytic by the analytic inverse function theorem and nonsingular differential, so h and w are real analytic on the connected S^{d−1} (d≥2). Nonconstant analytic w has |∇w|² a real analytic nonidentically-zero function; its zero set has spherical measure zero (standard analytic zero-set theorem in charts). Thus the condition holds for every such nonconstant-width body.

## 5. Constant width and exact phase-recurrence limits

Suppose w(u)=w_0>0. Fix any c∈R and choose t_j=1/j for j≥2, M_j=j³, ε_j=1/j. For the finite list (w_0 |k|)_{0<|k|≤M_j}, there exists arbitrarily large real (indeed integer) Λ_j with all distances of Λ_j w_0 |k| to the nearest integer at most ε_j. This elementary simultaneous recurrence needs no rational-independence assumption: the integer orbit of the vector of frequencies in a compact torus has a convergent subsequence, and differences of two sufficiently late subsequence times, separated by arbitrarily large integers, lie arbitrarily near the origin. Choose Λ_j≥j^j and set λ_j=Λ_j+c t_j. Then λ_j→∞ and t_j λ_j^ε→∞ for every fixed ε>0.

In Y along this sequence, replacing cos(2πλ_j ρ w_0−2φ) by cos(2π c t_jρ w_0−2φ) costs o(λ_j^{d−1}t_j). For ρ≤M_j the phase error modulo 2π is ≤2πε_j so, by Lipschitz continuity of cosine, aggregate error bounded by Cε_j λ_j^{d−1} Σ ρ^{-d−1}min(1,t_j²ρ²) = O(ε_j λ_j^{d−1}t_j). For ρ>M_j, absolute tail bounded by Cλ_j^{d−1}/M_j, which is little-o of λ_j^{d−1}t_j. Thus the radial Riemann lemma gives
  Y/(λ_j^{d−1}t_j) → (2/π²) S_{d−1}
       ∫_0^∞ G(x) cos(2π c w_0 x−2φ) dx,
  G(x)=x^{-2} ∫ a_+a_− sin(π x h_+)sin(π x h_−)dσ.
The integrable continuous function G on (0,∞) is bounded near zero and decays O(x^{-2}); as x→0, G(x)→π²∫ a_+a_−h_+h_−dσ>0. The cross term limit divided by m is the above expression divided by d|K|.

If d is odd then cos 2φ is ±1 and set c=0. The integral of G is strictly positive: for A,B>0,
  ∫_0^∞ sin(Ax)sin(Bx)/x² dx=(π/2)min(A,B)
by polarization of ∫sin²(ax)/x² or Plancherel of indicator intervals. Fubini is legitimate by the uniform integrable bound and the h,a ranges on the compact sphere. Thus ∫G=(π²/2)∫ a_+a_−min(h_+,h_−)dσ>0, and the cross limit is nonzero. If d is even then cos(2π c w_0 x−2φ) is ±sin(2π c w_0 x). Since G∈L¹, its sine transform cannot vanish for all c: the odd extension of G to R is nonzero in L¹, and uniqueness of the Fourier transform on L¹ would otherwise force it to vanish a.e. Hence choose c with nonzero integral. This proves Theorem 2 in all d, granting the analytic-body equivalence with Theorem 1. It also shows the obstruction is not merely perfect symmetry of K at its center; all constant-width smooth bodies fail universal arbitrary-rate convergence, for any origin strictly interior used for homothety.

## 6. Spherical explicit subsequential ratios

For the unit ball h_+=h_−=a_+=a_−=1, w_0=2 and S_{d−1}=d|K|. From §5 and X/m→1, the variance ratio along the same recurrence satisfies
  1+(2/π²)∫_0^∞ [sin²(π x)/x²] cos(4π c x−2φ)dx
   = (2/I_0)∫_0^∞ [sin²(π x)/x²] cos²(2π c x−φ)dx,
where I_0=π²/2. This is F_d(c). It is continuous in c by dominated convergence.

For odd d the integral reduces to ±the cosine transform of sin²(π x)/x². By Plancherel or the elementary Fourier transform of a tent function, that transform equals I_0 (1−2|c|)_+ at frequency 4π c. Thus d≡1 mod4 gives 1+(1−2|c|)_+ and d≡3 gives 1−(1−2|c|)_+, with indicated intervals.

For even d the cross term is ±sine transform. At c=1/4 the integral is, up to sign,
  ∫_0^∞ sin³(π x)/x² dx.
Integration by parts is justified since sin³(πx)/x→0 at both endpoints. Using sin³y=(3sin y−sin 3y)/4, this is
  (3π/4)∫_0^∞ (cos πx−cos3πx)/x dx=(3π/4) log3.
The last conditional integral converges by Dirichlet; its value follows from the elementary cosine Frullani identity, obtained by damping with e^{−εx}, differentiating frequency, and taking ε→0 (or standard Dirichlet integral). At c=−1/4 the sign reverses, so continuous F_d attains every value between 1−(3log3)/(2π) and 1+(3log3)/(2π). This proves Theorem 3. The mean diverges along these examples because λ_j≥j^j/2 and d≥2. They concern variance/mean, not convergence in distribution or impossibility of a Poisson weak limit in a distinct regime.

## 7. Prior work and limitations

Primary source Schlie arXiv:2611.16769v1 §§4.2 and 6 was inspected; its Theorem 4.9 credits Colzani–Gariboldi–Gigante and explicitly says weakening their sufficient polynomial rate for translation-only remains open. Colzani–Gariboldi–Gigante, *Variance of Lattice Point Counting in Thin Annuli*, J. Geom. Anal. 31 (2021), 8903–8924, DOI10.1007/s12220-020-00479-y, arXiv:1807.06889v1 Theorem 1/Lemmas 2–4 and published Remark 3.1, already prove the thin-annulus Fourier expansion, variance decomposition and translation-only fast-rate asymptotic, and credit prior slow-width failures. Their normalization and formulas are directly used, not claims of novelty.

L. Parnovski and N. Sidorova, *Critical Dimensions for Counting Lattice Points in Euclidean Annuli*, Math. Model. Nat. Phenom. 5(4) (2010), 293–316, DOI10.1051/mmnp/20105401, §5 (especially Lemma10, Thms11,13), directly prove upper O(mean) for spherical thin annuli, lower Ω(mean) for d not congruent to 3 mod4, and exceptional slow-width sequences in d congruent to 3 mod4 with variance/mean tending to zero. Their proof already uses simultaneous recurrence/pigeonhole to produce small coefficients. These order results and the d≡3 ratio zero are credited. The new spherical refinement here is the exact one-parameter ratio family, notably nonunit limits in every even dimension (no conflict with Θ(mean)) and explicit d≡1 limit 2. Do not claim discovery of critical dimensions, failure of arbitrary shrink rates in general, or recurrence itself.

The rotated generic-width result and constant-width obstruction are a separate shape-classified extension. The 2026 Schlie survey's open condition concerns translation-only, so this is not a full resolution in that original model. No universal weak-limit law or translation-only threshold claim within this companion, no claims for nonsmooth K or unaveraged rotations, and no classification of all smooth width functions with large critical sets. Conventional searches on 26 Dec 2026 for random rotations plus thin annulus variance, exact odd/even spherical limiting ratios, and critical dimensions identified the primary prior above but no direct matching shape theorem or exact even ratio family; priority remains provisional and specialist archive coverage incomplete. No Lean verification or external peer review.