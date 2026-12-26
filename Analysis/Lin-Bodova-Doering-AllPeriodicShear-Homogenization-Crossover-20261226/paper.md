# All periodic shear profiles: exact multiscale mixing crossover and sharp necessary-and-sufficient scale separation

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. Priority remains provisional. No external contact, physical device claim, numerical-only inference or first homogenization theorem claim.

## 1. Source and prior boundary

Zhi Lin, Katarína Bodová and Charles R. Doering, "Models and measures of mixing and effective diffusion", DCDS 28 (2010),259–274, arXiv:1011.1320, direct https://www.aimsciences.org/data/article/export-pdf?id=c6de2f56-9814-4b11-8998-de83a2d7bf79 , §3 Eqs.(11),(14),(16)–(22),(27)–(28). The exact example is a steady sinusoidal shear of RMS U and monochromatic longitudinal source, Pe=U/(κk_u), r=k_u/k_s (the reciprocal of our δ). Internal layer prior for sinusoidal shear E_0∼r^(7/6)Pe^(5/6), E_{−1}∼rPe, E_{+1}∼r^(1/2)Pe^(1/2) at fixed r (Eq28), and numerical crossover near Pe=r, are explicitly credited. We give no first-sine exponent or first scale-separation recognition claim.

S. R. Keating, P. R. Kramer, K. S. Smith, "Homogenization and mixing measures for a replenishing passive scalar field", Phys. Fluids 22 (2010) 075105, DOI10.1063/1.3456726, direct https://math.nyu.edu/~shafer/papers/KeatingKramerSmith10.pdf , §§II–IV Eq.(19) and Appendix establish the mixing efficiency formulas when sufficient homogenization condition δ≪min(1,Pe^-1) holds for general periodic stirring; explicitly the monochromatic source homogenization benchmarks E_{−1}=E_0=(E_{+1})² are the same projected enhanced diffusivity, so the small-scale benchmark is its square root, not the diffusivity itself. Their §I and Eq19 credit Lin et al. shear analysis for previously recognized Peδ crossover and numerical/special shear failures outside it. This is serious prior overlap on the sufficient regime. Our contribution is a **strict necessary-and-sufficient relative-asymptotic criterion for every fixed nontrivial smooth transverse shear profile**, exact operator crossover constants, and complete loss of relative agreement in the supercritical joint limit for all three source norms, including profiles with arbitrary zeros and flat zero regions. No claim that the prior condition was unknown.

Related A. Alexakis and A. Tzella, "Bounding the scalar dissipation scale for mixing flows in the presence of sources", arXiv1103.5011 §4.5, and Thiffeault review arXiv1105.1101 Table1 and §7.3 discuss regime V homogenization and whether its range extends beyond the usual scale separation. Here rigorously answer the question only for longitudinal monochromatic forcing in arbitrary stationary unidirectional shear, not cellular/chaotic/time-dependent flows or general source fields. In the shear regime α=2 their δ≪Pe^-1 is indeed exact for relative equivalence, not merely sufficient. Standard Taylor shear dispersion and all prior low/high-Pe sinusoidal scalings are not new.

Direct primary conventional searches for arbitrary profiles, finite crossover and exact necessary criterion found the above sources (including prior general sufficiency), but no matching universal strict relative theorem or exact scalar resolvent classification. Live repository exact source-ID search 1103.5011 returned no match before research; the related Thiffeault optimal-source duality is a distinct fixed-flow optimization, not the present fixed-source homogenization. Specialized archives remain incompletely checked, priority provisional.

## 2. Model and exact theorem

Let transverse dimension h≥1; v be a fixed real smooth mean-zero function on the normalized 2π-periodic transverse torus T^h, not identically zero, normalized ||v||₂=1 if desired (not essential). On a (1+h)-dimensional product torus with longitudinal source wavenumber k_s>0 and transverse shear wavenumber k_u>0, take
    u(x,y)=U v(k_u y)e_x,    source s(x)=Re(S e^{ik_s x}), S≠0,
with U≥0, diffusivity κ>0. Periods chosen compatibly with these wavenumbers; e.g. product periods 2π/k_s along x and 2π/k_u transversely, or common torus with integer-compatible k_s,k_u. The unique mean-zero steady scalar solves
    −κΔθ + u·∇θ = s.
Write δ=k_s/k_u>0, Pe=U/(κ k_u), a=Peδ. This is the RMS source convention of Lin et al. if ||v||₂=1; arbitrary amplitude simply rescales U through v. Define actual efficiency E_q=||θ_ref||_{dot H^q}/||θ||_{dot H^q}, q=−1,0,1, with θ_ref solving the same source problem without advection. These are ratio norms (not their squares), as in source.

On the mean-zero complex transverse space QL² let A=−Δ_y after rescaling y to unit angular period, A_δ=A+δ²I. Q denotes projection off constants. Define
    M₀=⟨v,A^−1 v⟩>0,
    h_δ=A_δ^−1/2 v,
    K_δ=A_δ^−1/2 Q v Q A_δ^−1/2,
where v in K_δ denotes multiplication, and ⟨·,·⟩ conjugate-linear in the first slot. At δ=0 write h₀=h, K₀=K. K_δ is bounded compact self-adjoint on mean-zero space. Set
    w_δ(a)=(I+i a K_δ)^−1 h_δ,
    M_δ(a)=⟨h_δ,w_δ(a)⟩.
Then the exact solution and E_q formulas below hold at all δ>0, Pe≥0, and the appropriate Taylor-homogenization benchmarks are
    H=1+Pe² M₀,    H_0=H_{−1}=H,    H_{+1}=√H.
For each q define normalized ratio ρ_q=E_q/H_q. Always 0<ρ_q≤1. In the joint limit δ→0, Pe→∞:

1. ρ_q→1 for any one (equivalently all) q∈{−1,0,1} **if and only if** a=Peδ→0.
2. If a→a_*∈(0,∞), set w=(I+i a_*K)^−1h and M=⟨h,w⟩. Then
       ρ_{−1}→ |M|/M₀,
       ρ_0→ |M|/[M₀ sqrt(1+a_*²||A^−1/2 w||²)],
       ρ_{+1}→ |M|/sqrt(M₀ Re M).
   All three limits are strictly between 0 and1 for every fixed nonzero smooth real mean-zero v. These are exact crossover constants computable through the fixed compact transverse operator; no uniform over variable v statement.
3. If a→∞, all three ρ_q→0 for every such v, even profiles vanishing on an open set. No restriction on the order of a shear zero is needed. This asserts complete relative failure of the Taylor benchmarks, not an absolute power-law rate in this regime; the latter depends on profile regularity and stagnation geometry.

All limits along compatible torus scales; the proof uses the exact single-longitudinal-mode solution and applies equally to all positive real δ realized on rectangular product domains.

## 3. Exact Schur complement and norm formulas

Linearity, translation invariance along x and transverse periods imply the steady response has sole longitudinal harmonic ±k_s and transverse fast periodic cell. Its complex amplitude relative to S/(κk_u²) solves on the 2π transverse torus
    (−Δ_y+δ²+i a v)φ=1.
For δ>0 this operator is invertible by coercivity of its real part on H¹ and elliptic regularity. The scalar reference amplitude is δ^−2. A real sinusoidal source can be recovered by taking real part of this complex harmonic; all norm ratios coincide because ±k_s are orthogonal with the same weights. In transverse Fourier a dot H^q norm carries common k_u^q factor, cancelling from ratio, and the positive operator on the full transverse space is L_δ=−Δ_y+δ² (including its constant eigenvalue δ²). Thus
    E_q = δ^(q−2) / ||L_δ^{q/2} φ||₂.                        (1)

Write φ=m+ψ with m constant mean and Qψ=ψ. Project equation to Q:
    (A_δ+i a QvQ)ψ=−i a m v.
Sandwich by A_δ^−1/2 and solve:
    ψ=−i a m A_δ^−1/2 w_δ(a).
Mean equation δ²m+i a ⟨v,ψ⟩=1 becomes
    m=[δ²+a² M_δ(a)]^−1.                                   (2)
All expressions well-defined: self-adjointness of K_δ ensures inverse norm≤1 for I+i a K_δ, and spectral calculus gives
    Re M_δ=||w_δ||₂²>0,
    |M_δ|²≤||h_δ||₂² Re M_δ,
    |M_δ|≤||h_δ||₂²≤M₀.                                    (3)
The first identity also follows by taking real parts of ⟨w,(I+iaK)w⟩=⟨w,h⟩. Positivity ensures denominator in (2) nonzero. These identities permit exact inequalities even if M is complex (asymmetric shear profile).

The constant and mean-zero transverse pieces are orthogonal in every L_δ^{q/2} norm. From (1)–(2), putting Z=δ²+a²M_δ and defining
    D₀= sqrt(1+a²||A_δ^−1/2 w_δ||²),
    D_{−1}=sqrt(1+δ² a²||A_δ^−1 w_δ||²),
the exact formulas are
    E₀=|Z|/(δ² D₀),
    E_{−1}=|Z|/(δ² D_{−1}),
    E_{+1}=|Z|/[δ sqrt(δ²+a² Re M_δ)].
Indeed ||φ||²=|m|²(1+a²||A_δ^−1/2w||²), ||L_δ^−1/2φ||²=|m|²(δ^−2+a²||A_δ^−1w||²), and ||L_δ^1/2φ||²=|m|²(δ²+a²||w||²). This is the exact resolved-scale relation, not a guessed effective diffusivity.

For general mean-zero shear the classical cell corrector A^−1v gives longitudinal Taylor effective diffusivity κ(1+Pe²⟨v,A^−1v⟩), with untouched transverse molecular diffusion; this is the usual cell solution because v only depends on transverse coordinates. Thus H is the proper large-scale benchmark, and the corrected source Eq11 of Keating et al. gives √H at q=+1 for a single longitudinal source. The three normalized ratios are exactly
    ρ₀ = |Z|/[(δ²+a²M₀)D₀],
    ρ_{−1} = |Z|/[(δ²+a²M₀)D_{−1}],
    ρ_{+1} = |Z|/sqrt[(δ²+a²M₀)(δ²+a² Re M_δ)].            (4)
Inequality (3) bounds the first two by1. For the third,
    |Z|²=δ⁴+2δ² a² Re M_δ+a⁴|M_δ|²
       ≤ (δ²+a² M₀)(δ²+a² Re M_δ),
since Re M_δ≤M₀ and |M_δ|²≤M₀ Re M_δ. Hence uniform all-parameter overestimate (relative downward, never a sign reversal). This is not the universal overestimate for general incompressible flows; it is proved for this restricted shear/source model.

## 4. Small and finite crossover parameter

On mean-zero transverse space the spectral gap λ_1=1 gives A_δ^−1/2→A^−1/2 in operator norm, h_δ→h and K_δ→K in norm as δ→0. If a→a_* finite, self-adjoint resolvent identity and inverse norm≤1 show w_δ(a)→w(a_*) in L². In particular M_δ(a)→M(a_*).

At a→0, M→M₀ and both D factors→1. Formula (4) gives all ρ→1 even if relative sizes of δ² and a² vary, since replacing M by M₀ incurs a relative error bounded by |M−M₀|/M₀. This includes the known sufficient strong-scale-separation result, explicitly not claimed new.

At 0<a_*<∞, divide (4) by a² and let δ→0; Re M>0 via (3), giving exactly the three crossover constants; D_{−1}→1 and D₀→sqrt(1+a_*²||A^−1/2w||²). To prove strict deficit, it suffices to show h is not an eigenvector of K. Suppose Kh=μh (μ real). Multiplying the equation by A^1/2 on mean-zero smooth functions gives
    Q[v A^−1 v]=μ v.
Let g=A^−1v smooth; then v(g−μ) is a spatial constant. Since v is continuous mean-zero nonzero on a connected torus, it has a zero, at which the constant is zero. Therefore on the nonempty open set where v≠0, g=μ, contradicting −Δg=v there. Thus h is not an eigenvector of K, including eigenvalue zero. At a_*>0, the spectral norm contraction ||(I+i a_*K)^−1 h||≤||h|| is strict unless Kh=0, so |M|<M₀. Also equality in |⟨h,w⟩|²≤||h||²||w||² would make w parallel to h, equivalent via the resolvent equation to Kh proportional to h, impossible. Consequently |M|²<M₀ Re M. This proves strictness of all three limits with no assumption on signs or widths of shear's stagnation regions. Positive lower bounds for fixed a_* follow Re M>0, not uniform in a_* or v.

## 5. Large a without any nondegenerate-zero assumption

For the supercritical a→∞ limit, a subtlety is that K_δ→K in operator norm but a(K_δ−K) need not tend to zero; directly replacing the resolvents would be invalid. We instead give a weak-compactness argument robust to every relative rate of δ and a.

First, elementary fact: for a nonzero real smooth mean-zero function v on a connected torus, if g∈L² satisfies v g = c spatially constant a.e., then c=0. In one transverse dimension this also follows immediately from continuity if g∈H¹; here arbitrary dimension with only L² is needed. Choose one point with v>0 and one with v<0, local lifts to R^h and small open balls at the endpoints. A parallel cylinder of line segments between pairwise corresponding transverse-shift endpoints retains opposite signs by continuity; for h=1 this is a single interval, otherwise a positive-measure family of lines. On each segment v is Lipschitz with a uniform finite constant and has a zero by the intermediate value theorem. If c≠0, for almost every segment the relation v g=c holds a.e. by Fubini and g is square integrable on the segment. If v vanishes on a set of positive one-dimensional measure that relation already fails; otherwise choose an interior root t₀, and |g(t)|=|c|/|v(t)|≥|c|/[L|t−t₀|] a.e. near t₀, whose square is nonintegrable. This contradiction proves c=0, also in complex-valued g. Periodic lifts do not affect local Fubini or square integrability on the bounded cylinder (finitely many chart copies).

It follows that h is orthogonal to ker K: for f∈ker K, set g=A^−1/2 f∈H¹⊂L² meanzero. Q(vg)=0 because A^−1/2 injective on Q, so vg is constant and hence zero by the lemma. Therefore ⟨h,f⟩=⟨v,g⟩=0. A second consequence: if z∈QL² solves iKz=h, set g=A^−1/2z. The equation gives Q(vg)=−i v; hence v(g+i) constant, necessarily zero by the lemma. Integrating vg=−iv gives ⟨h,z⟩=−i⟨v,1⟩=0. This latter property covers even profiles with open zero regions where h may belong to the range of K. It is essential for the small-scale q1 conclusion.

Now abbreviate w=w_δ(a). Uniformly ||w||≤||h_δ||≤√M₀. The resolvent equation gives K_δ w=(h_δ−w)/(ia)→0 in norm. Since K_δ→K in norm, any subsequential weak limit of w lies in ker K. Orthogonality of h and h_δ→h imply M_δ=⟨h_δ,w⟩→0 along every sequence; e.g. failure would yield a bounded weak subsequence contradicting orthogonality. Consequently by (4) and δ²/a²=Pe^-2→0,
    ρ₀,ρ_{−1} ≤ (δ²+a²|M_δ|)/(δ²+a²M₀) →0.

For q=+1 the simple M→0 is insufficient because Re M→0 simultaneously. Write f=w/||w||, well-defined by h_δ≠0, and observe
    ρ_{+1} ≤ δ/(a√M₀) + |⟨h_δ,f⟩|/√M₀.               (5)
The first term tends to zero (1/(Pe√M₀)). We prove the second does too. The resolvent equation gives a||w||≥a||h_δ||/(1+a||K_δ||), bounded below by a positive constant for sufficiently large a (use a uniform upper bound on K_δ and h norm→√M₀). Consider any subsequence. It has a further subsequence with either a||w||→∞ or a||w|| bounded.

If a||w||→∞, divide resolvent equation by ia||w||, giving K_δ f→0 strongly, hence every weak subsequential limit of normalized f belongs to ker K. Therefore ⟨h_δ,f⟩→0 by orthogonality as above.

If a||w|| bounded, take subsequence along which aw converges weakly to z. Then w→0 in norm and iK_δ(aw)=h_δ−w→h, so iKz=h. The second consequence of the elementary lemma proves ⟨h,z⟩=0. Thus ⟨h_δ,aw⟩→0; divide by a||w|| uniformly bounded below away from0 to yield ⟨h_δ,f⟩→0. This works whether that equation admits an actual z or not; if no z exists, bounded subsequence is impossible. Every subsequence has a further subsequence with vanishing scalar, proving full limit. Inequality (5) now gives ρ_{+1}→0. No assumption about isolated simple zeros, zero-set measure, spectral density, invertibility of K, or uniform effective-diffusion approximation beyond the transition.

Together with §4, if a does not tend to zero there exists a subsequence bounded away from zero and a further subsequence with a→finite positive a_* or a→∞. The corresponding strict limits are below one for all q. Thus convergence of any one normalized efficacy to1 is equivalent to a→0. This completes the exact all-profile criterion.

## 6. Interpretation and limitations

The scalar parameter Peδ=U k_s/(κ k_u²) compares source transport time with transverse diffusion time. The source's known sinusoidal noncommuting limits now extend rigorously to every fixed smooth transverse mean-zero nontrivial shear profile, with exact intermediate relative constants and all norms, and necessity rather than merely usual sufficient small-parameter theory. In particular finite Peδ>0 does not give asymptotically exact Taylor normalization; the discrepancy remains a strict constant even with infinite geometric scale separation. If Peδ→∞, all three source-efficacy ratios vanish relative to their Taylor benchmarks, including small-scale efficiency corrected by source prior to √H. This does not mean absolute efficacy necessarily vanishes, nor that Taylor's long-time tracer diffusivity formula is wrong. It means that object is not the correct measure of actual sustained-source fluctuations outside its scale separation regime. No claim of exact supercritical exponent for arbitrary shear zeros or universal criterion for general multidirectional flows. No claims about full Navier–Stokes, chaotic mixing, physical measurement/device or arbitrary sources.
