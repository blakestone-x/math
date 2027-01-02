# Prescribing an arbitrary closed essential spectrum by an analytic near-harmonic Witten potential while kinetic relaxation fails at every temperature

2 January 2027.

## Abstract

For any prescribed closed set S⊂[0,∞), including the empty set, and any fixed positive inverse temperature β, we construct an explicit real-analytic even confining potential on the line of the form V(x)=x²+O(log⟨x⟩) whose scalar Witten operator at temperature β has exactly S as its finite essential spectrum. The potential retains an integrable Gibbs density and a simple zero eigenvalue. Independently of the prescribed S and of the temperature chosen in the construction, the fully frictional kinetic operator for this same potential at **every** positive temperature and friction has zero in its Fredholm essential spectrum, and its centered contraction semigroup has operator norm one at every finite time. The inverse spectral construction uses a slowly decreasing phase frequency and an explicit analytic cardinal series encoding the desired valley rates. Exact weighted-harmonic interpolation reduces the scalar operator, up to compact resolvent comparison, to a possibly unbounded Jacobi operator whose off-diagonal entries tend to zero and whose diagonal has the prescribed finite cluster set. The preceding fixed-carrier oscillatory Witten theorems [V27,W27], the bounded-analytic compactness counterexample of He [He26], and the earlier logarithmic-depth kinetic obstruction [L27,U27] are fully credited. We do not claim a first generic inverse spectral theorem for unconstrained Schrödinger operators. The new scope is arbitrary essential spectral sets under an explicit analytic asymptotically quadratic confining **Witten drift potential**, with simultaneous fully kinetic obstruction.

## 1. Exact theorem and coding

Fix a target inverse temperature β>0, and choose once and for all a real number 0<α<1/2, for example α=1/4. We use the standard natural logarithm and ⟨x⟩=(1+x²)^(1/2). For T≥0 define

    l(T)=log(e+T),      ω(T)=l(T)^(-α),
    φ(T)=∫_0^T ω(t)dt,      u(T)=φ(T)/(2π).                    (1)

This phase is increasing to infinity and real analytic on a real open neighborhood of [0,∞). Define its baseline depth

    A_0(T) =
      [ log(e+T)+(1−2α)log log(e^e+T)−log π ]/(2β)
          + π/(2ω(T)).                                         (2)

The constant −log π is the precise calibration of the target diagonal rates; it is not an arbitrary normalization.

Given a sequence of positive numbers (λ_j)_{j≥1} with

    |log λ_j| ≤ C [log(e+j)]^(α/2),                               (3)

put b_j=−(log λ_j)/β, use the entire cardinal kernel

    k(z)=exp(−z²) sinc(z)²,     sinc(z)=sin(πz)/(πz), sinc(0)=1,

and the real-valued analytic amplitude modulation

    B(u)=cos²(πu) Σ_{j≥1} b_j k(u−j).                            (4)

Now define

    A(T)=A_0(T)+B(u(T)),
    V(x)=x²−A(x²)cos φ(x²).                                    (5)

The coding sequence occurs only in the explicit cardinal series (4).

Theorem 1. For every target inverse temperature β>0 and every closed set S⊂[0,∞), there exists a sequence satisfying (3) whose finite cluster set is exactly S, and the corresponding potential (5) satisfies

(a) V is even and real analytic on the entire real line, is proper and bounded below, and V(x)=x²+O(log⟨x⟩). Its derivatives of every fixed order have at most polynomial growth.

(b) The nonnegative scalar Witten operator

    W_β=−∂_x²+β²(V')²/4−β V''/2                               (6)

on flat L²(R,dx), defined by its standard closed square form, has a simple zero eigenvalue and

    σ_ess(W_β)=S.                                               (7)

In particular S may be a positive singleton, a disconnected finite set, a Cantor set, any closed unbounded subset of [0,∞), {0}, or the empty set (compact resolvent). These are exact statements about the finite essential spectrum, not its spectral type or continuous multiplicity.

(c) For this same V and any inverse temperature β'>0 and friction γ>0 (not necessarily the β in its construction), the fully velocity-frictional kinetic operator

    K_{β',γ}=p∂_x−V'(x)∂_p
              +γ(−β'^−1∂_p²+β'p²/4−1/2)                      (8)

has zero in its Fredholm essential spectrum. Its kernel is the Gibbs square-root line C G, and its contraction semigroup satisfies

    ||exp(−tK_{β',γ})−P_G||=1        for every t≥0,              (9)

where G is the normalized square root of its phase-space Gibbs density and P_G is the orthogonal projection. Thus for every target essential set, kinetic uniform Gibbs-centered relaxation fails at every positive temperature and friction, including cases in which the scalar Witten gap is positive or the scalar resolvent is compact.

If S is nonempty and bounded away from zero, W_β has a positive gap: by nonnegativity and the simple zero, any nonzero spectral values tending to zero would make zero essential, contradicting (7). The same is true for S empty. In the case 0∈S there is no positive gap. The theorem prescribes only the essential spectral set at the chosen β, not the full sequence of discrete eigenvalues below or within gaps of S.

We prove the theorem in Sections 2–7.

## 2. Exact sequence coding and analytic interpolation

Lemma 2. For every closed S⊂[0,∞), including empty, there exists a positive sequence satisfying (3) whose finite cluster set is S.

Proof. If S is empty, take λ_j=exp([log(e+j)]^(α/2)); the sequence tends to infinity. Otherwise choose any countable dense list s_1,s_2,... in S (repeating elements when S is finite, and including zero if it is an isolated point). The existence of such a list follows from separability of the real line, and every s∈S is a limit of elements in the list. For each n≥1 let

    t_{n,k}=min(n,max(1/n,s_k)),      1≤k≤n.

Choose increasing integers J_n→∞, with J_{n+1}−J_n≥n and log n≤[log(e+J_n)]^(α/2). One may choose them recursively by taking the smallest integer above the preceding index plus n and the displayed explicit lower bound, or any faster growing sequence. On the block J_n≤j<J_{n+1}, let λ_j cycle through t_{n,1},...,t_{n,n}; for the finitely many omitted initial indices set λ_j=1. This immediately gives (3). Any fixed positive s_k occurs without truncation in every sufficiently late block and hence is a finite cluster value; if s_k=0, the values 1/n tend to zero in the corresponding successive blocks. Since the finite cluster set of a real sequence is closed, it contains all S.

For the other inclusion, consider a convergent subsequence λ_{j_l}→t≥0 with j_l→∞. Its block numbers n_l tend to infinity. Upper truncation to n_l cannot occur infinitely often along a finite convergent subsequence. If lower truncation to 1/n_l occurs infinitely often, the corresponding s_k lie in S and satisfy 0≤s_k≤1/n_l→0, so t=0∈S by closedness. Otherwise infinitely many selected values belong to S without truncation, giving t∈S by closure. This includes the case S={0}, and also unbounded S; every finite limit is handled, with possible divergence to infinity not treated as a finite cluster point. ∎

Lemma 3. Formula (4) defines an entire function B of a complex variable, real on the real axis; at every positive integer j and each half-integer,

    B(j)=b_j,   B(j−1/2)=0.                                      (10)

For each fixed derivative order k and real u≥0,

    |B^{(k)}(u)|≤C_k[log(e+u)]^(α/2).                            (11)

Proof. The removable value of sinc at zero makes k entire. On any strip |Im z|≤M, one has

    |exp(−(z−j)²)|≤exp(M²) exp(−(Re z−j)²),
    |sinc(z−j)|≤exp(πM),

the latter, for example, by the integral representation sinc(z)=∫_0^1 cos(πzt)dt. Thus the series in (4) converges absolutely and locally uniformly in the entire complex plane; its summands are entire and the logarithmic growth of b_j is dominated by the Gaussian in j on each compact set. This yields an entire B, including termwise local differentiation. At integer j the only nonzero kernel term is that with the same integer (sinc vanishes at all other nonzero integers and k(0)=1); cos²(πj)=1. At half-integers the prefactor cos² vanishes and the sum is a finite analytic value. This proves (10) exactly, with no interpolation error.

Cauchy estimates on a fixed-radius complex disk around a real u show each fixed derivative of the translated kernel is bounded by C_k exp(−c(u−j)²), for some c>0: on the disk the real shift is bounded by its radius, and completing the square gives the asserted Gaussian majorant. The derivatives of cos²(πu) are bounded on the real line. For u≥0,

    log(e+j) ≤ log(e+u)+log(1+|j−u|).

Together with (3), the Gaussian summation bounds the differentiated series by C_k[log(e+u)]^(α/2), since the weighted Gaussian sums of fixed powers of log(1+|j−u|) are uniformly bounded in real u. This proves (11). The construction is real on the real axis because all b_j and the kernel are real there. ∎

The functions in (1),(2) are real analytic for T≥0 (all logarithm and fractional-power arguments stay strictly positive in a real neighborhood of that half-line). Since φ'(T)=ω(T)>0 and ((Tω(T))'=ω(T)(1+o(1))), l'Hôpital gives

    φ(T)∼Tω(T),     log(e+u(T))∼log T                             (12)

as T→∞. Thus B(u(T))=O(l(T)^(α/2)), and

    A(T)∼(log T)/(2β),    A(T)>0 eventually.                    (13)

In particular V is proper and V(x)=x²+O(log⟨x⟩). Analyticity in x follows by composition with x²; it is even. Derivatives of ω, φ and A_0 have at most polynomial growth on the positive real axis by the explicit logarithmic formulas (they are smooth in a neighborhood of zero). Derivatives of the composed cardinal series on that axis are bounded by the chain rule and (11),(12), hence of polynomial growth as well. Finally the cosine composition and x² preserve such fixed-order growth. This establishes (a).

## 3. Variable-phase valley and resistance asymptotics

Define the valley centers t_j by φ(t_j)=2πj, the intervening barrier-center phases r_j^0 by φ(r_j^0)=(2j+1)π, and set x_j=sqrt(t_j), y_j=sqrt(r_j^0). The symbol r_j^0 is a location in phase-coordinate T, not a resistance. Write

    l_j=l(t_j),       ω_j=ω(t_j),      A_j=A(t_j).
    
The valley cell associated to x_j is the interval [y_{j−1},y_j]; adjacent centers are [x_j,x_{j+1}]. All j below will be sufficiently large, so initial arbitrary cells have no effect on the essential spectrum.

We first establish the precise phase-coordinate estimates. For any center C→∞ and phase displacement v with |v|≤2π, let T=T_C(v) be given by φ(T)=φ(C)+v. Then uniformly over such v,

    |T−C|≤C_1/ω(C),   ω(T)/ω(C)→1,
    T−C = v/ω(C)+o(1).                                          (14)

Indeed on [C/2,2C] the ratio ω(T)/ω(C)→1 uniformly due to logarithmic variation. Integrating ω from C to either endpoint gives a quantity diverging with C, so a fixed phase displacement lies inside that interval for C large. The mean value theorem gives the first bound. On the resulting shorter interval,

    |ω'(T)| ≤ C_2 l(C)^(−α−1)/C.

Taylor's formula for φ, divided by ω(C), then bounds the error in the last equality of (14) by C_3 |ω'| ω(C)^−3 = O(l(C)^(2α−1)/C)=o(1). Also (A_0'(T)=O(1/T)+O(l(T)^{α−1}/T)), so (A_0(T_C(v))−A_0(C)=o(1)) uniformly. By (11) and (12),

    |B(u(T_C(v)))−B(u(C))| ≤ C_4 l(C)^(α/2)|v|.                (15)

No global uniformity in the coding sequence is needed beyond its fixed bound (3).

Let w(x)=exp(−βV(x)). Define the valley mass and between-valley resistance

    m_j=∫_{y_{j−1}}^{y_j} w(x) dx,
    R_j=∫_{x_j}^{x_{j+1}} w(x)^−1 dx,      c_j=1/R_j.           (16)

We use capital R_j for resistance to distinguish it from r_j^0. Define for large centers C

    d(C)= [1/(2sqrt(C)ω(C))] sqrt[2π/(β A(C))].

Lemma 4. The exact asymptotic formulas are

    m_j ~ d(t_j) exp[−β t_j+β A(t_j)],
    R_j ~ d(r_j^0) exp[β r_j^0+β A(r_j^0)].                     (17)

Each half of the valley mass is asymptotic to m_j/2. Moreover for each fixed δ>0 sufficiently small, the normalized valley mass outside |φ(T)−2πj|<δ and the normalized resistance outside |φ(T)−(2j+1)π|<δ are bounded above by exp(−c_δ l_j) for all sufficiently large j, with some c_δ>0 independent of j.

Proof. At a valley center C=t_j use v=φ(T)−φ(C)∈[−π,π], so cos φ(T)=cos v. In that coordinate

    dx/dv=1/(2sqrt(T)ω(T))=(1+o(1))/(2sqrt(C)ω(C))

uniformly by (14). Factoring the exponent exp[−βC+βA(C)], the remaining integrand is

    exp[−β(T−C)] exp[−β A(C)(1−cos v)]
                        exp[β(A(T)−A(C))cos v].                 (18)

At a barrier center C=r_j^0 the cosine has reversed sign and the reciprocal weight instead has the exact same expression (18) with the first factor exp[+β(T−C)]. In either case put z=v sqrt(β A(C)), whose integration interval expands to the real line. For each fixed z, (13),(14) imply |T−C|≤ |z|/[ω(C)sqrt(β A(C))]+o(1)→0, since α<1/2 and A(C)∼log C/(2β). Similarly by (15) and the baseline variation o(1), A(T)−A(C)→0 for fixed z. The middle exponent tends to −z²/2.

For all z in the rescaled interval, the first and third factors are bounded by exp(C_5(1+|z|)) for large C: their linear coefficients are bounded because 1/(ω(C)sqrt A(C))=O(l(C)^(α−1/2)) and l(C)^(α/2)/sqrt A(C)=O(l(C)^(α/2−1/2)), both tending to zero. The cosine factor is bounded by exp(−2z²/π²) on |v|≤π. Therefore a fixed integrable Gaussian times a linear exponential majorizes the integrand. Dominated convergence gives the scaled integral sqrt(2π). It also gives half this value when the phase interval is restricted to either side of zero. This proves (17) and the half-valley assertion.

For the quantitative concentration, outside |v|<δ the cosine penalty satisfies β A(C)(1−cos v)≥c l(C) for a fixed c>0, while by (14),(15) the magnitudes of the other two exponents in (18) are bounded by O(l(C)^α)+O(l(C)^(α/2))=o(l(C)). The normalized integral of (18) is of order 1/sqrt A(C) by the preceding proof; hence the relative tail is bounded, for sufficiently large C, by C_6 sqrt A(C) exp(−c l(C)+o(l(C)))≤exp(−c_δ l(C)). The barrier and adjacent valley coordinates satisfy l(C)∼l_j with difference tending to zero, so the same type of bound holds uniformly with l_j in the stated normalized cells. This proves all assertions. ∎

### 3.1. Exact calibration of the diagonal rates

The **preceding** barrier center r_{j−1}^0 satisfies

    t_j−r_{j−1}^0=π/ω_j+o(1),                                    (19)

and the succeeding one satisfies r_j^0−t_j=π/ω_j+o(1), by (14). At the valley, A(t_j)=A_0(t_j)+b_j exactly from (10). At the two neighboring barriers, A(r_{j−1}^0)=A_0(r_{j−1}^0) and A(r_j^0)=A_0(r_j^0) exactly, since B vanishes at the half integers, and both baseline values differ from A_0(t_j) by o(1). There is no accumulated phase or interpolation error in these statements.

The Gaussian prefactors d(t_j), d(r_{j−1}^0), d(r_j^0) have ratios tending to one: their center coordinates and frequencies have ratios tending to one by (14), and their A values are all asymptotic to (log t_j)/(2β) by (13). From (17),(19),

    m_j R_{j−1}
      ~ [π/(2β t_j ω_j² A(t_j))]
            exp[2β A_0(t_j)−βπ/ω_j+β b_j].                    (20)

By the exact formula (2),

    exp(2β A_0(T)−βπ/ω(T))
       = (e+T)[log(e^e+T)]^(1−2α)/π.

The prefactor in (20) times this expression tends to one, since (A(T)sim(log T)/(2β)) and (ω(T)^2=l(T)^{-2α}). This computes the π and all temperature constants. Consequently

    m_j R_{j−1} ~ exp(β b_j)=1/λ_j,
    c_{j−1}/m_j ~ λ_j.                                          (21)

The analogous calculation at the succeeding barrier instead gives

    m_j R_j ~ exp(β b_j+2βπ/ω_j),
    c_j/m_j ~ λ_j exp(−2βπ/ω_j).                                (22)

These are relative asymptotics even if λ_j tends to zero or infinity on a subsequence. They use all coding coefficients exactly at their cardinal phases, and do not require λ_j convergence.

The valley mass ratios need not converge to a positive number in this construction; rather the exact asymptotic ratio from (17), (14), and the bounds (3), gives

    max(m_j/m_{j+1},m_{j+1}/m_j) ≤ exp(C_7 l_j^α)                (23)

for large j. To verify this, take logarithms in (17): the T term changes by O(1/ω_j)=O(l_j^α); the baseline depth changes by o(1); b changes by O(l_j^(α/2)); and the Gaussian prefactor has ratio tending to one. In fact m_{j+1}/m_j→0, because the increasing T phase spacing dominates the subleading b differences. The weaker two-sided bound (23) is what will be used for interpolation.

## 4. Compact harmonic interpolation despite unbounded mass ratios

We repeat the necessary parts of [W27]'s compact valley comparison because (23) is weaker than its bounded adjacent-mass-ratio hypothesis. Work on the half-line [x_J,∞) with a fixed sufficiently late valley-center Dirichlet endpoint, Hilbert space ℋ=L²(w dx), and weighted Dirichlet form domain 𝒱, the closure of the compact smooth functions in the open half-line. As in [V27,W27], it equals the locally H¹ finite weighted norm and energy functions vanishing at x_J, by spatial cutoffs and local zero-trace H¹ approximation.

Let ℋ_d=ℓ²({j≥J+1},m_j) and set a_J=0. Use the possibly unbounded discrete form

    E_d(a)=Σ_{j≥J} c_j |a_{j+1}−a_j|²,
    𝒱_d={a∈ℋ_d: E_d(a)<∞}.                                     (24)

It is closed by coordinatewise convergence of the edge differences, as proved in [W27], and densely defined by inclusion of finite-support sequences; we do not assume those are a form core. Let L_d denote its nonnegative self-adjoint operator.

Define the interpolating weight

    S_j(x)=∫_{x_j}^x w(v)^−1dv,      H_j(x)=S_j(x)/R_j,

and on [x_j,x_{j+1}] define (Pa=(1−H_j)a_j+H_j a_{j+1}). The weighted harmonic property gives exactly

    E(Pa)=E_d(a)                                                (25)

whenever P a is in the weighted space and the discrete energy is finite. Let Qa assign a_j on the full valley cell [y_{j−1},y_j], and zero on the initial half-valley [x_J,y_J]. It is an isometry ℋ_d→ℋ by definition of m_j.

Lemma 5. P maps ℋ_d boundedly to ℋ, P−Q is compact, P^*P−I compact, and P maps the discrete form domain 𝒱_d boundedly into 𝒱.

Proof. On the left half-segment [x_j,y_j] the difference (P−Q)a equals H_j(a_{j+1}−a_j); on the right half [y_j,x_{j+1}] it equals (1−H_j)(a_j−a_{j+1}). Fix δ∈(0,π/2). On the portion of the left half within phase displacement δ of the valley, H_j≤exp(−c l_j) by the **quantitative** resistance concentration in Lemma 4: the integrated reciprocal weight lies entirely outside a fixed phase neighborhood of the barrier y_j. On the rest of that half, the w mass is ≤m_j exp(−c l_j) by quantitative valley concentration. Therefore

    ∫_{x_j}^{y_j} H_j² w ≤ C m_j exp(−c l_j).

On the analogous right valley neighborhood, the normalized remaining resistance 1−H_j is exponentially small in l_j, and outside that neighborhood the w mass is a similarly small fraction of m_{j+1}. Hence also

    ∫_{y_j}^{x_{j+1}}(1−H_j)² w ≤ C m_{j+1} exp(−c l_j).

All constants can be decreased to common positive c and increased to common C. Combining the two estimates, their sum is bounded by (C e^{-c l_j}(m_j+m_{j+1})), which by (23) is

    ≤ ε_j min(m_j,m_{j+1}),        ε_j→0,

because α<1 and exp(C_7 l_j^α−c l_j) tends to zero. This strengthening relative to the **smaller** valley mass is essential; a mere o(m_j+m_{j+1}) estimate would not suffice with the mass ratios in (23). Consequently

    ||(P−Q)a||²_{segment}
        ≤ 2 ε_j [m_j |a_j|²+m_{j+1}|a_{j+1}|²].                (26)

Summing gives boundedness, with tail operator norm tending to zero. The finite initial segments have finite-rank range because only finitely many vertex coordinates occur. Thus P−Q compact, P bounded, and P^*P−I compact since Q is an isometry. Finally for a∈𝒱_d the interpolant is locally absolutely continuous, has zero endpoint, lies in ℋ and has its exact finite energy (25), proving form-domain membership and the bounded form map. ∎

Lemma 6. The weighted form subspace 𝒱_D of functions vanishing at every x_j embeds compactly into ℋ. Every f∈𝒱 has the exact decomposition

    f=Pa+g,  a=(f(x_j))∈𝒱_d,  g∈𝒱_D,
    E(f)=E_d(a)+E(g),                                            (27)

with bounded trace and residual maps.

Proof. For any g zero at both ends of a segment, Cauchy–Schwarz from either endpoint gives

    ||g||²_segment ≤ δ_j E_j(g),
    δ_j=∫_{x_j}^{x_{j+1}} w(x) min{S_j(x),R_j−S_j(x)}dx.

We now show δ_j→0 directly without any total mass–resistance estimate. On the left half-segment x≤y_j, for v≤x the phase cosine is decreasing from its valley value to the barrier. Freeze A at A(t_j)>0. Its variation across the entire segment is O(l_j^(α/2)) from (14),(15), and the T-length of the segment is O(l_j^α). Consequently

    log(w(x)/w(v))
       =−β(x²−v²)+β[A(x²)cosφ(x²)−A(v²)cosφ(v²)]
       ≤ C l_j^(α/2)

there: the first term is nonpositive and the frozen-amplitude cosine difference is nonpositive. On the right half x≥y_j take v≥x; the cosine is increasing and again its frozen-amplitude difference is nonpositive, while the exponential base term is at most C l_j^α. Thus the corresponding ratio is ≤exp(C l_j^α). Integrating the two double integrals (using min≤S_j on the left and min≤R_j−S_j on the right) proves

    δ_j ≤ C(x_{j+1}−x_j)² exp(C l_j^α)
         =O(t_j^−1 l_j^(2α) exp(C l_j^α))→0.                   (28)

Here (14) gives the stated physical interval length, and (l_j^alpha=o(l_j)). Equation (28) is a uniform compact fluctuation bound independent of the coded mass–resistance products, even when individual valley rates become arbitrarily small.

The resulting uniform tail estimate plus local Rellich proves compact embedding of 𝒱_D. For arbitrary f∈𝒱, take its segmentwise vertex values and interpolant, at first without assuming summability. The exact energy cross term with g=f−Pa vanishes because w(Pa)' is constant and g vanishes at both endpoints, giving segmentwise energy splitting. Summation and (28) bound E(g) and ||g|| in terms of the original form norm; hence ||Pa|| is likewise bounded. To verify a∈ℋ_d, use (26) on each segment (valid algebraically before any global summability) and note that the Q norm on that segment is at least (m_j|a_j|²+m_{j+1}|a_{j+1}|²)/3 for late j by the half-valley asymptotics of Lemma 4. The triangle inequality and ε_j→0 give a uniform lower bound of ||Pa||²_segment by a positive constant times that same mass-weighted sum. Summation proves tail square-summability; finite initial vertex values are controlled by ordinary local H¹ trace bounds. The split energy then gives a∈𝒱_d and g∈𝒱_D. All bounds are uniform on sets of bounded original form norm and the decomposition is unique by vertex values. This proves (27). ∎

## 5. Exact unbounded-form resolvent comparison and prescribed essential set

Let L be the half-line weighted Dirichlet form operator in ℋ and R=(L+I)^−1. The decomposition (27) and compactness lemmas give precisely the same form resolvent comparison as [W27], now for the variable carrier:

    R−Q(L_d+I)^−1 Q^* is compact.                                (29)

For direct verification, f=R h has bounded form norm for bounded h; write f=Pa+g by Lemma 6. Then h↦a is bounded into 𝒱_d, while h↦g as a map into ℋ is compact. Test the exact weak form equation against Pb for every b∈𝒱_d. The energy orthogonality in (27) and norm pairing give

    ⟨a,b⟩_m+E_d(a,b)
        =⟨P^*h−P^*g−(P^*P−I)a,b⟩_m.

This shows the pairing E_d(a,·) is bounded in the Hilbert norm on the form domain, so by form representation a is in the actual operator domain D(L_d), and

    (L_d+I)a=P^*h−P^*g−(P^*P−I)a.

Both correction terms are compact functions of h, by Lemmas 5–6. Thus R−P(L_d+I)^−1P^* compact, and replacing P by Q incurs only compact errors. This proves (29) without requiring the discrete operator to be bounded and without assuming a finite-support form core.

Under the unitary from ℋ_d to ordinary ℓ² given by b_j=√m_j a_j, with b_J=0, the Jacobi diagonal and off-diagonal entries are

    d_j=(c_{j−1}+c_j)/m_j,
    o_j=−c_j/sqrt(m_jm_{j+1}).                                  (30)

Equations (21),(22) show exactly

    d_j∼λ_j,
    |o_j|∼sqrt(λ_jλ_{j+1}) exp(−βπ/ω_j)→0.                     (31)

For the second statement use the product (|o_j|²=(c_j/m_j)(c_j/m_{j+1})); the second factor is the backward rate at valley j+1 (21). The convergence to zero follows because (|log λ_j|=O((log(e+j))^{α/2})=O(l_j^{α/2})), (omega_j^{-1}=l_j^alpha), and α/2<α. In particular the sequence o_j is bounded and defines a compact symmetric off-diagonal operator C on ℓ², since it is the sum of a shift times a diagonal sequence tending to zero and its adjoint.

We must also justify the **operator** decomposition into this compact off-diagonal operator and a possibly unbounded diagonal, rather than only a matrix formula for finitely supported inputs. The discrete form (24) in b coordinates is a sum of nonnegative edge expressions. Expanding finitely many edges yields diagonal nonnegative square terms plus their associated cross terms, the latter with off-diagonal coefficients o_j. For every b∈ℓ² the absolute sum of cross terms is finite, bounded by (2(sup_j |o_j|)sum |b_j b_{j+1}|≤2sup_j|o_j| |b|²). The diagonal contributions are nonnegative and monotone in the number of included edges, and their limiting sum is exactly Σ_{j≥J+1} d_j|b_j|², including the left Dirichlet edge at j=J. Thus the maximal finite-energy form domain in (24) is exactly the form domain of the nonnegative multiplication operator D b=(d_j b_j); on it the full form equals the diagonal form plus the bounded symmetric compact perturbation C. The representation theorem now identifies the associated self-adjoint operator as

    L_d  unitarily equivalent to  D+C,   D(D+C)=D(D).           (32)

Here no boundary condition at discrete infinity has been introduced; the exact closed maximal form identifies the operator domain. By compact perturbation invariance its essential spectrum is exactly that of D.

The finite essential spectrum of a real diagonal multiplication operator with finite entries d_j is their finite cluster set: for a real number λ, its spectral projection on any open neighborhood has infinite rank precisely when infinitely many diagonal entries lie there, which is equivalent to λ being a finite cluster value. By (31), d_j/λ_j→1. Hence their finite cluster sets coincide: if either sequence has a finite convergent subsequence then the other is bounded along that subsequence and their absolute difference tends to zero; unbounded values cannot produce a finite subsequential limit. By Lemma 2 this common set equals the prescribed S. This includes empty S, in which case λ_j→∞ in the chosen coding and the discrete diagonal resolvent is compact; it also includes 0 as a cluster but individual λ_j remain strictly positive.

Since Q is an isometry, (29) and self-adjoint compact perturbation theory identify the **nonzero essential values of the half-line resolvent** with those of ((L_d+I)^{-1}), the potential extra point 0 corresponding only to infinite original spectral parameter. Self-adjoint resolvent spectral mapping for finite λ therefore gives the half-line weighted, and equivalently flat Witten, essential spectrum exactly S. For example, if S is empty, the discrete resolvent and hence the continuum resolvent are compact.

To pass to the full line, split the even potential at ±x_J with Dirichlet conditions. The middle bounded-interval scalar Witten resolvent is compact. The two exterior intervals are equivalent by reflection. As in [V27,W27], the full resolvent minus the direct-sum Dirichlet resolvent at −1 solves the homogeneous scalar second-order differential equation plus one on each of the three component intervals, so its range is contained in a subspace of dimension at most six. It is a bounded finite-rank difference. Hence the full-line essential spectrum is the union of the two tail essential sets, exactly S. No consequence about continuous spectral type or multiplicity is inferred from the compact comparisons.

Finally w=e^-βV is integrable by (a). The constant f=1 belongs to the weighted form domain by expanding spatial cutoffs and has no gradient energy. Conversely zero energy implies weak derivative zero and hence constancy on connected R. Thus the flat scalar Witten kernel is the simple Gibbs-square-root line. This completes (b).

## 6. Fully frictional kinetic obstruction for the same potential at all temperatures

Fix any β'>0 and γ>0, not necessarily the β fixed for inverse design, and use the kinetic normalization (8). Its maximal accretive test-core closure is justified by [HN05, Proposition 5.5] and the constant dilation in [U27] (replace there β by β'). We extend the parent exact Gibbs energy cutoff to the slowly widening phase intervals. We give the estimates explicitly because the neighboring phase spacing is now increasing.

Use the valley cells J_j=(y_{j−1},y_j), each containing x_j. Write (U_j(x)=V(x)−V(x_j)), and a_j=A(t_j)∼l_j/(2β) by (13). In terms of local phase v=φ(x²)−2πj∈(−π,π), we have the exact identity

    U_j(x)=(x²−t_j)+a_j(1−cos v)+[a_j−A(x²)]cos v.

By (14),(15), the first term is O(l_j^α), and the last difference is O(l_j^(α/2))+o(1) on the whole cell. Hence U_j≥−O(l_j^α)=−o(a_j). In fixed endpoint collars |v|≥2π/3, U_j≥(3/2)a_j−O(l_j^α)>a_j/2 for large j. In the narrow center |v|≤a_j^−1/2, (14) gives x²−t_j=O(1/(ω_j sqrt(a_j)))+o(1)=o(1), and (15) gives A(x²)−a_j=o(1). Thus |U_j| is bounded independently of j throughout that center. The cell x-length is O(1/(sqrt(t_j)ω_j)) by (14) and the x-length of the narrow center is bounded below by c/(sqrt(t_j)ω_j sqrt(a_j)), via the phase Jacobian. These estimates are uniform at fixed design parameters and sequence bound (3).

Let H_j=p²/2+U_j(x), and on J_j×R use the test function

    F_j(x,p)=exp(−β' H_j/2) ψ(H_j/a_j),

with ψ the smooth cutoff equal to one on (−∞,1/3], zero on [1/2,∞) as in [U27]. Extend it by zero outside the cell. The endpoint collar estimate and the lower bound U_j≥−o(a_j) make F_j smooth and compactly supported for large j, with momentum support |p|=O(sqrt(a_j)). Hamiltonian transport annihilates it *exactly* since H_j differs from the Hamiltonian p²/2+V only by a constant on the cell. The velocity term reduces exactly to

    K_{β',γ}F_j
      =γ exp(−β'H_j/2)
          [ −β'^−1 ∂_p² ψ(H_j/a_j)+p ∂_p ψ(H_j/a_j)].

Only cutoff derivatives remain, supported where a_j/3≤H_j≤a_j/2. Since there p²≤a_j+o(a_j), the bracket is bounded uniformly in j. The output squared norm is therefore bounded by

    C (sqrt(t_j)ω_j)^−1 sqrt(a_j) exp(−β'a_j/3).

On the narrow center and |p|≤1, H_j is bounded, ψ is one for large j, and the squared norm of F_j is at least

    c (sqrt(t_j)ω_j)^−1 a_j^−1/2.

After normalization,

    ||K_{β',γ}(F_j/||F_j||₂)||₂
           ≤ C sqrt(a_j) exp(−β'a_j/6)→0.

The cells have disjoint interiors and escape to infinity, so this is a weakly null orthonormal singular sequence. The exact dissipation identity, graph-domain Gibbs kernel and adjoint invariance, Fredholm obstruction, and Duhamel argument for the centered semigroup norm from [U27, §5] apply verbatim since V here is smooth, proper and all its derivatives have at most polynomial growth. Their proofs rely only on those domain facts and the sequence just constructed. Specifically the Gibbs square root lies in the operator and adjoint domains by Gaussian decay and compact cutoff approximation, the dissipation identity forces every zero vector to have the velocity Gaussian ground-state form, and transport then identifies the configuration Gibbs factor. Subtracting the projection onto that ground state from the singular sequence and normalizing gives unit centered domain vectors z_j with ||K z_j||→0. Contractivity and ||exp(−tK)z_j−z_j||≤t||Kz_j|| give (9), and weak-nullness rules out Fredholmness at zero just as in [U27]. This completes (c) and Theorem 1.

## 7. Examples and interpretation

At fixed β the user can prescribe S by selecting its dense list and the sequence blocks in Lemma 2; (1)–(5) are then explicit analytic formulas, rather than an abstract inverse spectral existence argument. A few examples illustrate the precise scope.

* For a positive singleton S={λ}, take λ_j=λ for all j. The diagonal rates in (31) tend to λ and the off-diagonals tend to zero, so σ_ess(W_β)={λ}. The scalar Witten ground state is simple and isolated, and the scalar gap is positive, but the scalar resolvent is noncompact. Kinetic centered norm is nevertheless one for every finite time.
* For a two-point set S={λ_1,λ_2} with 0<λ_1<λ_2, take the alternating positive sequence. Its Witten essential spectrum has exactly those two isolated essential points, not the interval between them. No claim is made that the operator has eigenvalues of infinite multiplicity at those points: an isolated point of the essential set can be a limit point of discrete eigenvalues or otherwise have infinite-rank spectral projections in every neighborhood.
* For a Cantor set in [1,2], choose the dense-list coding. The exact essential set is that Cantor set, and zero remains a simple isolated scalar eigenvalue.
* For S=[0,∞) or any closed unbounded subset, the growing-block coding handles all finite limit points while allowing arbitrarily large diagonal rates. The exact form/operator comparison in Section 5 is what makes this case valid without a bounded-coefficient assumption.
* For the empty set take λ_j→∞ sufficiently slowly as in Lemma 2. The Witten resolvent is compact even though the underdamped kinetic operator has zero in the Fredholm essential spectrum. For S={0} the opposite choice λ_j→0 provides exactly that singleton essential point.

The potential is always asymptotically quadratic up to logarithmic additive oscillations. The underlying Witten Schrödinger potential β²(V')²/4−βV''/2 itself is not a bounded or asymptotically quadratic perturbation; it includes derivative-generated narrow wells and barriers. This distinction is crucial for the scope of the inverse-spectrum statement. The result does not prescribe absolute-continuous, singular-continuous or pure-point spectral type on S, isolated eigenvalue locations, or any multi-dimensional arbitrary-set theorem. Harmonic spectator directions give predictable shifts of S, not the same arbitrary S.

## References and scope of priority

[HN05] B. Helffer and F. Nier, *Hypoelliptic Estimates and Spectral Theory for Fokker–Planck Operators and Witten Laplacians*, LNM 1862, Springer 2005, Proposition 5.5.

[He26] Zixuan He, *A bounded analytic perturbation separates Witten and kinetic Fokker–Planck resolvent compactness*, WRS-P005469-v1, 10 December 2026, actual primary PDF https://worldresearchstate.com/research/papers/WRS-P005469/v/1/paper.pdf . Exact prior compactness counterexample.

[L27] *Compact Witten resolvent and Poincaré inequality do not force kinetic relaxation: an exact analytic logarithmic-depth phase diagram*, 2 January 2027, immutable proof:
https://github.com/blakestone-x/math/blob/603e8e96f0e675d881c69df4f03da2f6dbf84e01/Mathematical-Physics/HelfferNier-Hairer-KineticFokkerPlanck-PoincareCompactWitten-NoKineticRelaxation-LogarithmicDepthWells-20270102/proof.md .

[U27] *A single analytic sublogarithmic potential separates overdamped and kinetic relaxation at every temperature and friction, with harmonic norm-resolvent stability*, 2 January 2027, immutable proof:
https://github.com/blakestone-x/math/blob/030965494c3d3ad467013016813e080727ec5320/Mathematical-Physics/HelfferNier-Hairer-He-LangevinGapSeparation-AnalyticSublogPerturbation-CompactWittenZeroEssentialKinetic-AllTemperatureFriction-20270102/proof.md .

[V27] *A sharp temperature and amplitude phase diagram for oscillatory Witten operators, with an exact critical essential spectral band*, 2 January 2027, immutable proof:
https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Mathematical-Physics/HelfferNier-Hairer-He-OscillatoryLangevinWitten-ExactTemperatureLogLogPhaseDiagram-CriticalEssentialSpectralBand-ValleyGraph-20270102/proof.md .

[W27] *Complete essential-spectrum classification for slowly varying oscillatory Witten depths: an interval or half-line from valley conductance limits*, 2 January 2027, immutable proof:
https://github.com/blakestone-x/math/blob/74dba8b5c6ad12dfcc28095532afe3cfd035825b/Mathematical-Physics/HelfferNier-Hairer-He-OscillatoryWitten-CompleteEssentialSpectrum-SlowDepthLimitInterval-UnboundedValleyJacobi-20270102/proof.md .

Classical inverse spectral theory and essential spectral limits for Schrödinger and Jacobi operators are substantial existing subjects. Explicit examples include J. Behrndt and A. Khrabustovskyi, *Construction of self-adjoint differential operators with prescribed spectral properties*, Math. Nachr. 295 (2022), 1063–1095, arXiv:1911.04781 (rough domains, singular potentials and nonstandard boundary conditions), and G. A. Agafonkin, *Reconstruction of the Schrödinger operator with a singular potential on half-line by its prescribed essential spectrum*, Moscow Univ. Math. Bull. 78 (2023), 203–206, DOI 10.3103/S0027132223040022, whose actual primary abstract expressly realizes every closed semibounded set by countably many delta interactions on the half-line. These are distinct from the smooth analytic confining drift and simultaneous kinetic requirement used here. See also Y. Last and B. Simon, *The essential spectrum of Schrödinger, Jacobi, and CMV operators*, Journal d'Analyse Mathématique 98 (2006), arXiv:math/0503391, on essential spectra via operators at infinity. We use only elementary compact-diagonal perturbation theory for the engineered discrete operator, and explicitly prove the new analytical reduction and coding; no generic inverse Schrödinger spectral realization or first diagonal cluster theorem is claimed. The particular constrained, explicit **analytic Witten drift-potential** construction with simultaneous fully frictional kinetic obstruction is the scoped contribution.

## Verification and scoped current-source receipt

Three independent mathematical reconstructions of the complete base inverse argument returned HARD (2 January 2027): the two independent reviewers checked the 38,115-byte mathematical version, and the director reviewed the 38,862-byte version with expanded actual priority references. All three reconstructed the positive sequence coding and entire cardinal modulation, phase estimates, Gaussian peak asymptotics and exact π calibration, uniform small fluctuation bound, interpolation compactness despite unbounded mass ratios, maximal discrete form and compact resolvent comparison, normalized diagonal plus compact off-diagonal operator at all coded rates, finite cluster identity, and every-temperature kinetic energy-cutoff singular sequence. No mathematical gap remained in these reviews. Final additions here are immutable parent links and review/source receipts only.

The fresh topic-wide source gate at 12:30 UTC, 2 January 2027, screened the then-live WRS 14,045 and AIRR 5,383 catalogues across Witten/Fokker/Helffer and inverse essential-spectrum scope. It found the exact compactness antecedent [He26] and unrelated papers, not the stated constrained analytic drift arbitrary-set inverse result. Focused current searches and direct primary review also identified the distinct singular/general inverse works credited above. This supports the stated narrow scope, not an absolute priority assertion. Internal cold reconstructions are independent proof checks, not external refereeing or a Lean kernel certification.
