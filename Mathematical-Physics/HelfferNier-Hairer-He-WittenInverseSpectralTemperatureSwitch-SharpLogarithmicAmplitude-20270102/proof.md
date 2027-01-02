# Exact temperature switch for arbitrary essential-spectrum coding in analytic Witten operators, at the sharp logarithmic amplitude

2 January 2027.

## Abstract

An explicit near-harmonic analytic potential constructed in the companion paper [I27] can prescribe any closed set of nonnegative finite essential spectral values of the scalar Witten operator at one target inverse temperature, while the fully frictional kinetic operator fails uniform centered relaxation at every positive temperature. We identify the complete scalar essential-spectrum dependence on temperature for that *same* potential. Below the target inverse temperature its resolvent is compact, at the target it has the prescribed closed essential set, and above the target its essential spectrum is exactly the singleton zero. Moreover the construction reaches the minimal possible leading uniform logarithmic departure from a quadratic potential needed for any nonempty essential spectrum at the target temperature. This is an exact consequence of the variable-phase valley construction, not a first inverse spectral theorem or a first example of kinetic gap separation.

## 1. Statement and definitions

Fix a design inverse temperature β0>0 and any closed set S⊂[0,∞), including the empty set. Use [I27, Theorem 1 and equations (1)–(5)] to choose a positive sequence λ_j with finite cluster set S and

    |log λ_j| ≤ C [log(e+j)]^(α/2),       0<α<1/2.

Write ℓ(T)=log(e+T), ω(T)=ℓ(T)^(-α), φ(T)=∫_0^T ω(t)dt, u(T)=φ(T)/(2π), and b_j=−log λ_j/β0. Set

    A_0(T)=[log(e+T)+(1−2α)log log(e^e+T)−log π]/(2β0)
             +π/(2ω(T)),
    B(u)=cos²(πu) Σ_{j≥1} b_j exp[−(u−j)²] sinc²(u−j),
    A(T)=A_0(T)+B(u(T)),
    V(x)=x²−A(x²)cos φ(x²).

The convention is sinc(y)=sin(πy)/(πy) with removable value 1 at zero. This is exactly the single potential of [I27]; no choice in its coding is made as a function of the operating temperature below. It is proper, bounded below, even, real analytic, and differs from x² by O(log⟨x⟩).

For each operating inverse temperature b>0, let W_b be the scalar nonnegative Witten operator of [I27], equivalently the closed square-form realization of

    W_b=−∂_x²+b²(V')²/4−b V''/2

on flat L²(R,dx). Its unitarily equivalent scalar diffusion form in L²(w_b dx), w_b=e^(−bV), is E_b(f)=∫w_b |f'|² dx. Denote its finite essential spectrum by σ_ess(W_b). The two equivalent Hilbert-space representations are related by f↦w_b^(1/2)f.

Theorem 1. For the single potential above:

    σ_ess(W_b) = ∅,       0<b<β0;
                 S,       b=β0;
                 {0},     b>β0.                                (1)

Each W_b has a simple Gibbs zero eigenvalue. In particular below β0 the scalar gap is positive and the resolvent compact; above β0 there is no positive scalar gap. At β0 the scalar gap is positive exactly if 0∉S, including S=∅. For the same potential, for all b>0 and friction γ>0 the kinetic zero Fredholm-essential and centered semigroup norm-one conclusions of [I27] continue to hold, as already established there.

Theorem 2. Fix β0>0. If a real smooth proper potential U obeys

    limsup_{|x|→∞} |U(x)−x²| / log(1+x²) < 1/(2β0),             (2)

then its scalar Witten operator W_{β0}[U] has compact resolvent. In contrast, the potential of Theorem 1 obeys

    limsup_{|x|→∞} |V(x)−x²| / log(1+x²) = 1/(2β0).             (3)

Consequently, for every specified nonempty closed S, the leading uniform logarithmic amplitude required to realize that S as finite essential spectrum is exactly 1/(2β0), among this class of potentials. This minimum is attained by a real-analytic asymptotically quadratic drift potential. The first assertion in Theorem 2 does not require bounds on derivatives of U.

No claim is made concerning the full positive discrete spectrum or the spectral type of the coded essential set.

## 2. Valley asymptotics at a different operating temperature

Fix b>0, and put r=b/β0. All constants in what follows may depend on this fixed b, the design parameters and the coding bound. There is no asserted uniformity as b varies simultaneously with the valley index.

Define centers t_j and barriers z_j by φ(t_j)=2πj and φ(z_j)=(2j+1)π, and physical centers x_j=√t_j and y_j=√z_j. Put ℓ_j=ℓ(t_j) and ω_j=ω(t_j), with w_b=e^(−bV). Set

    m_j=∫_{y_{j−1}}^{y_j} w_b(x) dx,
    R_j=∫_{x_j}^{x_{j+1}} w_b(x)^(-1) dx,
    c_j=1/R_j.

Here m_j,R_j,c_j all refer to the fixed operating temperature b. By the exact phase and amplitude estimates in [I27, Section 3], uniformly for |v|≤2π and φ(T)=φ(C)+v with C→∞,

    T−C=v/ω(C)+o(1),
    |A(T)−A(C)|≤o(1)+C_1 ℓ(C)^(α/2)|v|,
    A(C)∼ ℓ(C)/(2β0).

The Laplace argument of [I27, Lemma 4] works with b replacing the thermal design value in the exponential weight, but with the unchanged A(C). For clarity the phase-recentered integral after extracting the peak exponent has factor

    exp[∓b(T−C)−b A(C)(1−cos v)
                    +b(A(T)−A(C))cos v]

and Jacobian (1+o(1))/(2√C ω(C)). On z=v√(b A(C)), both non-Gaussian linear bounds have coefficients tending to zero because α<1/2. Gaussian dominated convergence gives, with

    d_b(C)= [1/(2√C ω(C))] √[2π/(b A(C))],

the exact relative asymptotics

    m_j∼d_b(t_j) exp[−b t_j+b A(t_j)],
    R_j∼d_b(z_j) exp[b z_j+b A(z_j)].                           (4)

The half-valley masses are asymptotic to m_j/2. For each sufficiently small fixed phase neighborhood of the peak, the normalized mass or resistance outside it is bounded by exp(−cℓ_j) with some c>0. Indeed the cosine penalty is of order ℓ_j outside the neighborhood and the other exponents are O(ℓ_j^α+ℓ_j^(α/2))=o(ℓ_j).

At the preceding barrier z_{j−1}, the exact cardinal data give A(z_{j−1})=A_0(z_{j−1}) and A(t_j)=A_0(t_j)+b_j. The phase estimates give t_j−z_{j−1}=π/ω_j+o(1), and A_0(z_{j−1})−A_0(t_j)=o(1). The ratio of Gaussian prefactors d_b(z_{j−1})/d_b(t_j) tends to one. Therefore

    m_j R_{j−1}
      ∼ [π/(2b t_j ω_j² A(t_j))]
               exp[2b A_0(t_j)−bπ/ω_j+b b_j].

From the exact baseline equation,

    exp[2b A_0(t_j)−bπ/ω_j]
          = [(e+t_j) log(e^e+t_j)^(1−2α)/π]^r.

In the last display, the convention is that log(e^e+t_j) is raised to the displayed power. Also exp(b b_j)=λ_j^(−r). The remaining Gaussian prefactor is asymptotic to (β0/b) π t_j^(−1) ℓ_j^(2α−1). Thus the backward jump rate L_j=c_{j−1}/m_j obeys

    L_j ∼ r π^(r−1) t_j^(1−r)
                    ℓ_j^((1−2α)(1−r)) λ_j^r.                  (5)

This calculation also checks all constants when r=1: then L_j∼λ_j, the exact calibration of [I27].

For the forward rate K_j=c_j/m_j, the succeeding barrier has z_j−t_j=π/ω_j+o(1) and the same baseline/carrier calculation instead gives

    K_j/L_j ∼ exp[−2bπ/ω_j] →0.                                 (6)

The above ratios are relative asymptotics, including cases of divergent or vanishing λ_j. The bounds on the λ_j, estimated by [I27, Lemmas 2–3] as functions of ℓ_j, imply

    |log λ_j|=O(ℓ_j^(α/2)),      ℓ_j∼log t_j.

Taking logarithms in (5) therefore gives

    log L_j = (1−r) ℓ_j + O(log ℓ_j + ℓ_j^(α/2)).

If r<1, L_j→∞. If r>1, L_j→0. No variation assumption on successive λ_j is used.

## 3. Exact compact-resolvent comparison at every fixed temperature

We justify using the compact comparison in [I27, Sections 4–5] at b rather than β0. All hypotheses used there remain valid with the same geometry.

1. Define the half-line weighted Hilbert space ℋ_b=L²([x_J,∞),w_b dx) with Dirichlet trace at x_J for an arbitrary sufficiently late valley. Define discrete ℋ_{d,b}=ℓ²(m_j) on j≥J+1 with a_J=0. The closed maximal discrete form is

    E_d(a)=Σ_{j≥J}c_j |a_{j+1}−a_j|²,
    𝒱_d={a∈ℋ_{d,b}: E_d(a)<∞}.

This is closed by coordinatewise convergence of differences and inclusion of finite sequences makes it dense; no assumption of finite-support form core is needed.

2. From (4), the two-sided adjacent mass ratio is bounded by exp(Cℓ_j^α): the log baseline drift across adjacent centers is O(ℓ_j^α), the coded difference O(ℓ_j^(α/2)), and the Gaussian prefactors have ratio tending to one. The peak-tail estimates after (4) yield the same exact inequalities for weighted-harmonic interpolation P and piecewise-constant isometric embedding Q as in [I27, Lemma 5]. On each segment, the weighted squared error is bounded by

    ε_j(m_j |a_j|²+m_{j+1}|a_{j+1}|²),       ε_j→0,

because exp(−cℓ_j) dominates the adjacent mass ratio. Consequently P−Q is compact, and P^*P−I compact. Again E_b(Pa)=E_d(a) exactly.

3. If a function vanishes at all valley centers, its segment mass divided by segment energy is bounded by the double-integral estimate of [I27, Lemma 6]:

    δ_j≤C t_j^(−1)ℓ_j^(2α)exp(Cℓ_j^α)→0.

Indeed the ratio w_b(x)/w_b(v) on each half-valley in the endpoint-to-point Cauchy–Schwarz integral is bounded by exp(Cℓ_j^α), using monotonicity of the frozen cosine, bounded phase displacement and the uniform amplitude variation. This estimate does not use a bound on L_j, K_j or m_jR_j. The zero-vertex residual subspace embeds compactly by local Rellich and this tail bound.

4. The half-valley masses tend to half the total and P−Q has arbitrarily small tail norm, so the actual trace map from the continuous weighted form domain into 𝒱_d is bounded. The exact energy splitting holds by weighted harmonicity of Pa on each segment; see [I27, equation (27)]. Thus the proof of [I27, Section 5] applies at this fixed b: if H_b is the half-line scalar diffusion operator and L_d its discrete form operator, then

    (H_b+I)^(-1)−Q(L_d+I)^(-1)Q*     is compact.                 (7)

For precision, the operator identity modulo compactness follows by testing the continuous resolvent equation against Pη for arbitrary η∈𝒱_d, then using the trace map and the compact residual, so it also applies to unbounded discrete forms. The Q embedding on the weighted Hilbert spaces need not be surjective. On its orthogonal complement the second compact-comparison representative in (7) is zero. Nonzero essential spectral values of the two bounded resolvents coincide, so equivalence of finite essential spectra for the unbounded operators follows by the self-adjoint spectral mapping λ↦(λ+1)^(-1)>0 for finite λ.

The whole-line essential spectrum is obtained from the two tails with Dirichlet splitting, since finitely many cut-point conditions have finite-codimension in the form and change the resolvent by finite rank. The remaining bounded central interval has compact resolvent, and both tails are identical by evenness. Thus at every fixed b the finite essential spectrum of W_b equals that of the discrete operator L_d.

We emphasize that (7) is not an estimate uniform in temperature, nor an assertion of compact difference of the unbounded operators.

## 4. The two temperatures away from the design point

Use the unitary map a↦g with g_j=√m_j a_j from ℋ_{d,b} onto ordinary ℓ². The normalized edge energy equals

    E_j(g)=c_j |g_{j+1}/√m_{j+1}−g_j/√m_j|²
           =|√L_{j+1}g_{j+1}−√K_j g_j|².                       (8)

For the initial edge j=J put g_J=0. This formula is exact at all operating temperatures and remains valid even when the normalized coefficients diverge.

### 4.1. Below the design inverse temperature

Suppose b<β0. From (5) and (6), L_j→∞ and K_j≤L_j/4 for sufficiently late j. Fix such a starting index N. The inequality |u|²≤2|u−v|²+2|v|² gives from (8), for every g in the maximal discrete form domain and M≥N,

    Σ_{j=N}^M L_{j+1}|g_{j+1}|²
       ≤2 E_d(g)+2 K_N |g_N|²
                 +2 Σ_{j=N+1}^M K_j |g_j|²
       ≤2 E_d(g)+2 K_N |g_N|²
                 +(1/2) Σ_{j=N+1}^{M+1} L_j |g_j|².

Every sum on this display is finite, so moving the last term to the left and letting M→∞ is valid without having presumed weighted summability. It gives

    Σ_{j=N+1}^∞ L_j |g_j|²≤4 E_d(g)+4 K_N ||g||².               (9)

Since inf_{j≥M} L_j→∞, this bounds all late ℓ² tails uniformly on the form unit ball. Finite-coordinate truncations then show that the full discrete form-domain embedding into ℓ² is compact. Equivalently (L_d+I)^(-1) is compact. Equation (7) proves compact resolvent for the continuous scalar half-line, and hence for the whole line. This reasoning is why an absolute compact off-diagonal perturbation was not needed in this temperature region; the normalized off-diagonal entries may diverge.

### 4.2. Above the design inverse temperature

Suppose b>β0. Then L_j→0 and by (6), K_j→0. In particular both sequences are bounded (the finite initial values are finite). The exact normalized discrete form (8) is bounded on all ℓ², and expansion of its absolutely summable cross terms gives diagonal L_j+K_j and neighboring off-diagonal −√(K_j L_{j+1}). Both tend to zero. Thus the operator L_d itself is compact: cutting this banded matrix to a finite initial section approximates it in norm, since the sup norm of each of the three band tails tends to zero. It acts on an infinite-dimensional ℓ², so its finite essential spectrum is exactly {0}, independently of its kernel. Equation (7) proves the same finite essential spectrum for W_b. The Gibbs eigenfunction remains simple, but zero essential precludes a positive gap.

### 4.3. At the design point

The inverse theorem [I27, Theorem 1] gives σ_ess(W_{β0})=S. Its proof uses the compact perturbation of diag(λ_j) specific to r=1. Together the three cases give (1).

The scalar simple zero and kinetic obstruction at every b,γ depend on the unchanged potential and were already proved in [I27]. The positive gap conclusions follow from nonnegativity and simple zero: if nonzero spectral values accumulate at zero, then zero belongs to the essential spectrum. Conversely if zero is both essential and has a one-dimensional kernel, it cannot be an isolated spectral point. This completes the proof of Theorem 1.

## 5. Sharpness of the logarithmic amplitude

Let U be as in Theorem 2. Choose any a strictly between the limsup in (2) and 1/(2β0), so for all sufficiently large |x| we have

    |U(x)−x²|≤a log(1+x²).

For w=e^(−β0 U), put c=2β0 a<1. On both tails this gives a two-sided weight comparison by bounded constants:

    C^(-1)|x|^(−c)e^(−β0 x²) ≤ w(x)
                              ≤ C |x|^c e^(−β0 x²).            (10)

The same tail comparison on reciprocals follows, with the reversed Gaussian exponential. On a positive tail beginning at a fixed x0>0, define

    M(R)=∫_R^∞ w(x) dx,
    I(R)=∫_{x0}^R w(x)^(-1) dx.

Standard Gaussian tail/end-point integral bounds imply

    M(R)≤C_1 R^(c−1)e^(−β0 R²),
    I(R)≤C_2 R^(c−1)e^(β0 R²)                                  (11)

for large R. For example these follow by differentiating R^(c−1) exp(∓β0 R²) and comparing the integrands x^c exp(∓β0 x²), absorbing the fixed finite initial integral in I(R). Their product is O(R^(2c−2))→0.

For completeness, the one-dimensional weighted Hardy compactness argument is as follows. Use the exact scalar weighted Dirichlet tail form on [x0,∞), as in [V27]. For each R>x0 the function h=f−f(R) vanishes at R, so the weighted Hardy inequality on [R,∞) has constant at most

    4 sup_{s≥R} [M(s) ∫_R^s w(x)^(-1) dx]
        ≤4 sup_{s≥R} M(s)I(s),

which tends to zero. The classical Hardy estimate with this factor 4 is the same one used in [V27]; it only assumes positive locally integrable weights with locally integrable reciprocals. For a form-domain f with f(x0)=0, Cauchy–Schwarz yields |f(R)|²≤I(R) E(f). Consequently

    ∫_R^∞ w |f|²
       ≤2 ∫_R^∞ w |f−f(R)|²+2 M(R)|f(R)|²
       ≤[8 sup_{s≥R}M(s)I(s)+2M(R)I(R)]E(f).

This tail tends to zero uniformly on the form unit ball; local Rellich gives compactness. One uses exactly the same argument on the reflected negative tail, with x0 and R replaced by their absolute values and no symmetry assumption on U. Finite-codimension Dirichlet splitting and central compactness give compact scalar resolvent on the whole line for the full closed form. Since scalar ground transformation is unitary, this proves the first assertion.

Finally in the inverse potential of Theorem 1,

    A(T) = log T/(2β0)+o(log T)

by the analytic cardinal growth bounds, because the loglog term, ω(T)^(-1)=O((log T)^α) and B(u(T))=O((log T)^(α/2)) are all negligible compared to log T. Thus

    |V(x)−x²|/log(1+x²) ≤1/(2β0)+o(1).

At the valley sequence x_j→∞, cos φ(x_j²)=1 exactly, so the absolute ratio there tends to 1/(2β0). This proves (3). Whenever S is nonempty the inverse theorem attains the lower bound that follows from (2), proving the optimal leading amplitude statement. The argument sets a threshold for the uniform limsup amplitude, not a pointwise lower bound on every individual valley or perturbation.

## 6. Scope, provenance and checks

[I27] The companion arbitrary-closed-set inverse construction: *Prescribing an arbitrary closed essential spectrum by an analytic near-harmonic Witten potential while kinetic relaxation fails at every temperature*, 2 January 2027, proof Sections 1–7. Immutable source: https://github.com/blakestone-x/math/blob/2118f656a6197d8f727b2500c5cfa5a2d948c582/Mathematical-Physics/HelfferNier-Hairer-He-AnalyticNearHarmonicWitten-InverseEssentialSpectrum-ArbitraryClosedSet-CardinalValleyEncoding-KineticNoRelaxation-20270102/proof.md . The exact design potential, cardinal series, base valley estimates, compact interpolation/resolvent comparison and all-temperature kinetic obstruction are imported and credited. The present companion computes the **operating-temperature** scalar phases for the unchanged construction and proves sharpness of its leading uniform perturbation amplitude.

[V27] *Exact temperature/loglog phase diagram and critical essential spectral band for oscillatory Langevin Witten operators*, 2 January 2027. https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Mathematical-Physics/HelfferNier-Hairer-He-OscillatoryLangevinWitten-ExactTemperatureLogLogPhaseDiagram-CriticalEssentialSpectralBand-ValleyGraph-20270102/proof.md . Weighted Hardy product estimates, Dirichlet splitting, earlier fixed-carrier critical band.

[U27] *Analytic sublogarithmic perturbations separate the Witten and fully kinetic relaxation gap at every temperature and friction*, 2 January 2027. https://github.com/blakestone-x/math/blob/030965494c3d3ad467013016813e080727ec5320/Mathematical-Physics/HelfferNier-Hairer-He-LangevinGapSeparation-AnalyticSublogPerturbation-CompactWittenZeroEssentialKinetic-AllTemperatureFriction-20270102/proof.md . Earlier weighted-tail compactness comparison, all-temperature kinetic obstruction, and norm-resolvent stability.

The earlier bounded-analytic compactness separation [He26] and fixed-temperature logarithmic-depth kinetic gap example [L27] are credited directly in these parents. We do not claim first failure of the Helffer–Nier compactness conjecture, first kinetic failure at spectral zero, or first inverse essential-spectrum construction for arbitrary Schrödinger operators. The stated conclusions concern only the exact thermal behavior and optimal uniform logarithmic amplitude of the constrained analytic **Witten drift** model, and import the underlying inverse theorem explicitly. The ordinary Witten operator convention in this manuscript contains no extra factor 1/b in front; multiplying the scalar operator by b^(-1) to use the physical overdamped generator simply rescales its essential set at fixed b and does not alter the compact-versus-zero thermal switch.

## Verification and scoped current-source receipt

Three independent mathematical cold reconstructions (2 January 2027) returned HARD on the complete 19,872-byte proof. The two peer reviewers and director independently verified the exact arbitrary-temperature Gaussian prefactor, backward rate and forward-rate ratio, preservation of compact weighted-harmonic comparison despite varying masses, below-design finite partial-sum absorption at unbounded rates, above-design compact tridiagonal conclusion, finite essential-spectrum transfer and sharp weighted Hardy bound. The final immutable inverse-parent citation and editorial receipt introduce no mathematical changes. Current focused temperature/amplitude screening and the immediately preceding fresh topic-wide WRS 14,045 / AIRR 5,383 scan support the constrained scope beyond the exact imported inverse construction and earlier phase/gap examples; the nearest general inverse and kinetic antecedents are explicitly credited by that parent. No absolute priority, external peer review, or Lean certification is asserted.
