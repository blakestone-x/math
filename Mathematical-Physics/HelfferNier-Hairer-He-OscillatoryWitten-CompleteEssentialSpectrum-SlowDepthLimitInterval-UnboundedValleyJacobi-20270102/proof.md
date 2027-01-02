# Complete essential-spectrum classification for slowly varying oscillatory Witten depths: an interval or half-line from valley conductance limits

2 January 2027. Technical continuation of the critical valley-band theorem.

## 1. Exact statement and hypotheses

Let β>0 be fixed, and let A∈C^∞([0,∞);R) satisfy A(T)→∞ and A'(T)→0 as T→∞; monotonicity is **not** assumed. Put

    V(x)=x²−A(x²) cos(x²),    w(x)=exp(−βV(x)),                   (1)
    W=−∂_x²+β²(V')²/4−βV''/2,

with the usual nonnegative self-adjoint scalar Witten realization, unitarily equivalent to the closed weighted form E(f)=∫|f'|²w. The parent theorem [V27] proves compactness if and only if D(T)=e^{2βA(T)}/(T A(T))→0, the positive scalar gap if and only if D is eventually bounded, and an exact finite essential-spectral band when D tends to a positive finite number. We upgrade this to a full classification without assuming D has a limit, including unbounded and vanishing D.

For large T set

    q(T)=T A(T) exp(−2β A(T))=1/D(T),
    q_−=liminf_{T→∞} q(T),    q_+=limsup_{T→∞} q(T),

both in [0,∞]. Define the positive constants

    L_β=(4β/π)(cosh(βπ)−1),     U_β=(4β/π)(cosh(βπ)+1).

Theorem 1. If q_−=∞, W has compact resolvent and σ_ess(W) is empty. Otherwise the exact finite essential spectrum is

    σ_ess(W) = [L_β q_−, U_β q_+]     when q_+<∞,                (2)
    σ_ess(W) = [L_β q_−, ∞)          when q_+=∞.

In particular if q(T)→0 the essential spectrum is exactly the single point {0}, even though the high-energy scalar spectrum need not be bounded. If q has nontrivial oscillatory limit range, the essential spectrum is the full interval or half-line in (2), not a union with gaps. At a positive finite limit this reduces exactly to [V27]'s critical band. No assertion about the pure spectral type within the essential set or the continuous spectral multiplicity is made.

Independent harmonic spectator coordinates in higher configuration dimension shift this set by the discrete spectator oscillator eigenvalues, as in [V27, §8]. The union is locally finite as a union of nonempty finite-energy contributions. The fully frictional kinetic obstruction from [V27] remains as already established there; the new result here is the complete scalar essential spectrum.

## 2. Universal mass/resistance and interpolation estimates

We use notation and directly verified Gaussian asymptotics from [V27, Lemma 4]. Let T_j=2πj, x_j=sqrt(T_j), a_j=A(T_j)→∞, m_j the w mass of the complete valley cell [sqrt(T_j−π),sqrt(T_j+π)], r_j the resistance between consecutive centers ∫_{x_j}^{x_{j+1}} w^-1, and c_j=1/r_j the conductance. The Gaussian proof of that lemma uses only A→∞ and A'→0, not the finite-limit assumption on D. In particular,

    h_j= (1/(2sqrt(T_j))) sqrt(2π/(βa_j)),
    m_j~h_j exp(−β T_j+βa_j),
    r_j~h_j exp( β(T_j+π)+βa_j).                                (3)

The normalized valley w mass concentrates on its center phase T_j; normalized resistance concentrates on the barrier phase T_j+π. Each of the two half-valley masses is asymptotic to m_j/2 by the same half-Gaussian calculation. Consequently

    m_{j+1}/m_j→exp(−2πβ).                                      (4)

We now establish a new universal fluctuation estimate that does not require bounded r_j m_j. On the segment [x_j,x_{j+1}] put

    S_j(x)=∫_{x_j}^x w(y)^−1dy,
    h_j^*(x)=S_j(x)/r_j.

To avoid notational ambiguity, h_j^* is the interpolating fraction, not the Gaussian prefactor h_j in (3). Then

    δ_j=∫_{x_j}^{x_{j+1}} w(x) min{S_j(x),r_j−S_j(x)} dx
         =O(T_j^−1)→0.                                          (5)

Proof of (5). Write u=x²−T_j and v=y²−T_j, both in [0,2π]. On the left half 0≤v≤u≤π, cosine is decreasing. Because A(T_j+t)=a_j+o(1) uniformly for t∈[0,2π] and a_j>0 for large j,

    log(w(x)/w(y))
     =−β(u−v)+β[A(T_j+u)cos u−A(T_j+v)cos v]
     ≤ o(1).

Hence w(x)/w(y)≤C uniformly for y≤x in the left half. On the right half π≤u≤v≤2π cosine is increasing, so the same calculation gives log(w(x)/w(y))≤βπ+o(1), a uniform bound for y≥x in that half. For x in the left half use min≤S_j(x); for x in the right half use min≤r_j−S_j(x). Their two double integrals are bounded respectively by C∫dx∫_{x_j}^x dy and C∫dx∫_x^{x_{j+1}}dy, restricted to their half-segments. The full physical segment length x_{j+1}−x_j is O(T_j^-1/2). The sum is therefore O(T_j^-1), proving (5). This estimate is uniform over wells even if their depth makes their total mass–resistance product diverge.

Let J be a sufficiently large starting index and work first on [x_J,∞) with weighted Dirichlet endpoint, Hilbert space ℋ=L²(w) there and weighted Dirichlet form domain 𝒱. As in [V27, §6], this domain is the locally H¹ weighted Sobolev class with finite energy and norm and zero endpoint trace: expanding compact cutoffs and local smooth approximation (with zero-endpoint-preserving extension and shifts) prove equality with the completed test core.

Let ℋ_d=ℓ²({j≥J+1},m_j), with a_J=0 by convention. Define the **closed, possibly unbounded** discrete form

    E_d(a)=Σ_{j≥J} c_j |a_{j+1}−a_j|²,
    𝒱_d={a∈ℋ_d:E_d(a)<∞}.                                      (6)

The form is densely defined, since every finite-support sequence belongs to it. It is closed: if a^(n) is Cauchy for the graph form norm, it converges in ℋ_d to some a and its weighted edge differences converge in ordinary ℓ². Each individual coordinate converges, since the corresponding fixed m_j>0. Therefore the edge-coordinate limits are sqrt(c_j)(a_{j+1}−a_j), including the boundary a_J=0, and summability and norm convergence give membership in 𝒱_d. We use the maximal finite-energy domain (6); we do not assume that finitely supported sequences are a core for this possibly unbounded form. Let L_d be its nonnegative self-adjoint operator.

For a∈ℋ_d let Qa be the piecewise constant function on full valley cells with value a_j, assigning zero on the initial half-cell [x_J,sqrt(T_J+π)]. Q is an isometry. Let Pa be the piecewise weighted-harmonic interpolation on each segment:

    (Pa)(x)=(1−h_j^*(x))a_j+h_j^*(x)a_{j+1}.

The proof of [V27, Lemma 5] applies without its critical assumption: P−Q is compact from ℋ_d to ℋ. We briefly recall the proof to check this independence. On the left half of the segment the difference is h_j^*(x)(a_{j+1}−a_j). On every fixed phase neighborhood of the left valley the fraction h_j^* tends uniformly to zero by resistance concentration, and outside such a neighborhood in that half the w mass is o(m_j) by valley concentration. The right-half analogous statement holds for 1−h_j^* and mass m_{j+1}. Thus

    ∫_{x_j}^{x_{j+1}} |(P−Q)a|² w
       ≤ ε_j(m_j|a_j|²+m_{j+1}|a_{j+1}|²),   ε_j→0,

using the bounded mass ratios (4). Finite segments have finite-dimensional range, and the norm of the remaining tail is at most sqrt(2 sup_{j≥N} ε_j)→0. This proves compactness for arbitrary a∈ℋ_d and also P^*P−I compact because Q is an isometry. No conductance or total resistance bound was used. For a∈𝒱_d the interpolant is locally absolutely continuous, has zero initial endpoint, and

    E(Pa)=E_d(a),

exactly by w(Pa)'=(a_{j+1}−a_j)/r_j on each segment. Thus P maps 𝒱_d boundedly into 𝒱 (with their form norms). It is not asserted to map the entire ℋ_d into the form domain when (6) is unbounded.

## 3. Exact form decomposition and resolvent comparison in the unbounded case

Let 𝒱_D⊂𝒱 consist of functions vanishing at all vertices x_j. If g∈𝒱_D and E_j(g) denotes its weighted energy on the j-th segment, Cauchy–Schwarz from either endpoint gives

    |g(x)|²≤E_j(g) min{S_j(x),r_j−S_j(x)}.

Integrating and using (5),

    ||g||²_{L²(w;[x_j,x_{j+1}])}≤δ_j E_j(g).

The sup of δ_j on the tail tends to zero, hence the form embedding of 𝒱_D into ℋ is compact via the usual local Rellich and uniform tail argument. This is the new replacement for the bounded-mass–resistance assumption used in [V27, Lemma 6].

For any f∈𝒱 let a_j=f(x_j) be its locally well-defined vertex values. Define Pa segmentwise first, without assuming a belongs to ℋ_d, and let g=f−Pa. On each segment g has zero endpoint values. The energy cross term vanishes, because the product w(Pa)' is constant and the integral of g' on the segment is zero. Thus exact segmentwise energies split, giving Σ_j c_j |a_{j+1}−a_j|²≤E(f) and E(g)≤E(f). The local residual norm estimate immediately implies global ||g||_ℋ²≤(sup δ_j)E(f); hence ||Pa||_ℋ is bounded by the original form norm.

To finish the trace-domain check, the per-segment P−Q bound above holds for these finite local pairs of vertex values before assuming global square summability. The Q norm squared on a segment is at least (m_j|a_j|²+m_{j+1}|a_{j+1}|²)/3 for large j, because each half-valley is asymptotic to half its total mass. Since ε_j→0, the triangle inequality gives

    ||Pa||²_segment ≥ (m_j|a_j|²+m_{j+1}|a_{j+1}|²)/12

for all sufficiently late segments. Summing and using the global Pa bound proves weighted square-summability of the tail vertices. The finitely many initial vertex values are bounded by local H¹ trace estimates on fixed compact intervals, as their weight has positive minimum. Thus a∈ℋ_d with bound by the original form norm, and the finite energy already proved implies a∈𝒱_d. P a and hence g are genuine form-domain functions. We have the exact decomposition

    f=Pa+g,    a∈𝒱_d, g∈𝒱_D,
    E(f)=E_d(a)+E(g),                                            (7)

and both component maps are bounded in their form norms. Uniqueness follows from the stipulated vertex values.

Let L be the weighted half-line Dirichlet operator, R=(L+I)^−1. For h∈ℋ put f=Rh and decompose as (7). The trace map h↦a is bounded into 𝒱_d; the residual map h↦g is compact into ℋ because R maps bounded inputs into the form unit ball and 𝒱_D embeds compactly. Test the weak form equation against Pb for **every b∈𝒱_d** (this is the correct form-test class when L_d is unbounded). The energy cross term vanishes exactly by the segment identity, and all sums converge by energy Cauchy–Schwarz. This gives

    ⟨a,b⟩_m+E_d(a,b)
       = ⟨P^*h−P^*g−(P^*P−I)a,b⟩_m   for all b∈𝒱_d.          (8)

The right side is a bounded functional on the Hilbert norm of ℋ_d, since P is bounded and P^*P−I is compact. By the representation theorem for closed forms, (8) implies a belongs to the actual operator domain D(L_d), and

    (L_d+I)a=P^*h−P^*g−(P^*P−I)a.

The last two terms are compact functions of h, by the compact residual map and bounded trace map followed by the compact Gram difference. Since (L_d+I)^−1 is bounded, we obtain

    R−P(L_d+I)^−1P^* is compact.

Replacing P by Q incurs compact operators since P−Q is compact. Therefore

    R−Q(L_d+I)^−1 Q^* is compact.                                (9)

This exact half-line comparison is valid for the potentially unbounded (6); no use of bounded discrete energies, no finite-support core assertion, and no uniform mass–resistance bound was made. Since Q is an isometry, the second term is the discrete resolvent on its range and zero on the orthogonal complement. Nonzero essential spectral values of resolvents therefore coincide by compact perturbation invariance, and finite essential spectra of L and L_d coincide by self-adjoint resolvent spectral mapping.

## 4. Complete essential spectrum of the slowly varying Jacobi form

Set q_j=q(T_j)>0 for all sufficiently large j. The derivative

    (log q)'(T)=1/T + A'(T)/A(T)−2β A'(T)→0

gives

    q_{j+1}/q_j→1,                                               (10)

and more generally log q varies by o(1) uniformly on each phase interval [T_j,T_{j+1}]. Thus the liminf and limsup of q_j equal the continuous q_− and q_+ in Theorem 1.

Multiplying (3) gives

    m_j r_j ∼ (π/(2β)) exp(βπ)/q_j,
    k_j:=c_j/m_j ∼ k_* q_j,       k_*=(2β/π)exp(−βπ),           (11)
    s_j:=sqrt(m_j/m_{j+1})→s_*=exp(βπ)>1.

Under the unitary b_j=√m_j a_j from ℋ_d to ordinary ℓ² (with b_J=0), the exact discrete form is

    E_d(b)=Σ_{j≥J} k_j |b_j−s_j b_{j+1}|².                       (12)

For the boundary j=J the same formula uses the auxiliary valley mass m_J, with b_J=0. The domain is the maximal finite-energy domain corresponding to (6). On finite-support vectors the associated operator is the tridiagonal Jacobi expression

    (L_d b)_j=(k_j+k_{j−1}s_{j−1}²)b_j
                −k_j s_j b_{j+1}−k_{j−1}s_{j−1} b_{j−1}.        (13)

To justify operator-domain membership on finite-support b, the bilinear form pairing E_d(b,c) has only finitely many nonzero edge terms, and hence is bounded by a constant depending on b times ||c||₂ for all c in the form domain. The form representation theorem then gives b∈D(L_d), with precisely (13), independent of any statement about a finite-support form core.

### 4.1 Tail lower and upper essential bounds

Fix a large integer N. For b with support in {N,N+1,...} and in the form domain, the sum in (12) starts at j=N−1 with b_{N−1}=0; the index N−1 must be kept to retain the left edge. Write k_min(N)=inf_{j≥N−1} k_j and s_min(N)=inf_{j≥N−1} s_j>1 for large N. The shifted vector (s_j b_{j+1})_{j≥N−1} has norm at least s_min(N)||b||₂, whereas (b_j)_{j≥N−1} has norm exactly ||b||₂. By the reverse triangle inequality,

    E_d(b) ≥ k_min(N) [s_min(N)−1]² ||b||₂.                     (14)

No upper bound on k_j or the total energy is needed beyond b being in its form domain. The unweighted edge difference is square-summable because s_j is uniformly bounded and b∈ℓ². By (10),(11),

    lim_{N→∞} k_min(N)[s_min(N)−1]²
      = k_* q_−(s_*−1)²
      = L_β q_−,                                                (15)

with the natural interpretation when q_−=∞. If q_−<∞, every essential spectral value is at least L_β q_−: otherwise a spectral subspace below some level strictly smaller than that would be infinite-dimensional (take a small spectral neighborhood of the asserted essential point), and would contain a nonzero vector vanishing in the first finitely many coordinates. Such a vector belongs to the form domain because its spectral support is bounded, and contradicts the large-N form lower bound (14). If q_−=∞, the same argument rules out essential spectrum in every bounded interval, in agreement with compactness already proved by [V27].

If q_+<∞ then k_j is bounded globally and the form (12) is bounded on all ℓ². Write k_max(N)=sup_{j≥N−1} k_j and s_max(N)=sup_{j≥N−1} s_j. On the same tail vectors the ordinary triangle inequality gives

    E_d(b) ≤ k_max(N)[s_max(N)+1]²||b||₂.

The limiting upper constant is

    k_* q_+ (s_*+1)²=U_β q_+.

The identical finite-codimension spectral subspace argument excludes essential values above this bound. If q_+=∞ there is no upper restriction to prove. These arguments do not assert that the entire spectrum lies in the stated bounds, only the essential spectrum after arbitrary finite initial coordinates are omitted.

### 4.2 Weyl sequences for every finite cluster value

Let q_* be any finite cluster value of q_j, including zero, and take indices j_n→∞ with q_{j_n}→q_*. There exist integers M_n→∞ with M_n<j_n/2 such that

    max_{|j−j_n|≤M_n+2} |log(q_j/q_{j_n})|→0.                    (16)

For example, let η_n=sup_{j≥⌊j_n/2⌋} |log(q_{j+1}/q_j)|→0 and choose M_n no larger than both sqrt(j_n) and η_n^−1/2, with the second constraint omitted when η_n=0. The resulting neighboring increment sum is O((M_n+2)η_n)→0. In particular q_j→q_* uniformly on these increasingly long blocks; at q_*=0 this follows as well because q_j/q_{j_n}→1 uniformly and q_{j_n}→0.

By (11),(13), the tridiagonal coefficients on these blocks, including the immediate boundary neighbors, converge uniformly to the constant values

    diagonal  k_* q_*(1+s_*²),
    offdiag   −k_* q_* s_*.

The asymptotic equivalents in (11) remain uniform on sufficiently late indices, so no quantitative control of their rate is required besides the convergence and boundedness of q_j on the chosen finite-cluster blocks. These constant coefficients have band

    [ k_*q_*(s_*−1)², k_*q_*(s_*+1)² ]
        =[L_β q_*, U_β q_*].                                    (17)

Fix θ∈[0,π], choose a normalized vector whose entries on a contiguous block of length tending to infinity (inside the preceding indices) are exp(i j θ) times the inverse square root of that length, and zero outside. It is a finite-support operator-domain vector. For the constant Jacobi expression the interior recurrence gives exactly λ=k_*q_*(1+s_*²−2s_*cos θ); the two endpoint errors inside and the two immediate exterior entries have uniformly bounded coefficients and size O(length^-1/2). For the actual L_d the additional error norm is bounded by three times the supremum of the coefficient deviations on the block and its neighbors, tending to zero. This remains valid at q_*=0, in which case λ=0 for any θ. The normalized support escapes to infinity, so the vectors converge weakly to zero. The self-adjoint essential Weyl criterion proves that every λ∈(17) lies in σ_ess(L_d).

### 4.3 Filling the interval; finite and infinite endpoint cases

It remains to identify the union of these constant bands. The finite cluster values of q_j are exactly the finite points of [q_−,q_+] when q_−<∞, with the obvious meaning if q_+=∞. Indeed finite endpoints are subsequential limits by definition of liminf/limsup. For any positive finite t strictly between them, there are arbitrarily late indices on both sides of t. Infinitely many of the intervening successive crossings occur at neighboring terms, whose ratio tends to one by (10). At those crossings the terms converge to t. If q_−=0, the zero value itself is a subsequential limit. No values outside this interval can be cluster values. The case q_−=∞ has no finite cluster.

When the interval is finite, the union of [L_β q_*,U_β q_*] as q_* ranges through the connected interval [q_−,q_+] is precisely [L_β q_−,U_β q_+]. One direct justification is that the set is the continuous image under multiplication of the product of the two connected intervals [q_−,q_+] and [L_β,U_β], thus is an interval and has those extremal endpoints. The degenerate case q_+=q_−=0 gives {0}. When q_+=∞ and q_−<∞, the union similarly contains every finite value at least L_β q_−, by taking the range [q_−,R] and increasing R. The lower and upper essential bounds from §4.1 thus match exactly all the Weyl sequences of §4.2, proving (2) for the half-line weighted operator via (9).

## 5. Full line and the lift to extra harmonic directions

The argument of [V27, §8] comparing the full-line resolvent at −1 with the direct-sum Dirichlet resolvent cut at ±x_J is unchanged. The difference solves the homogeneous second-order scalar Witten differential equation on each of the three intervals, so it has finite-dimensional range and is compact. The bounded central interval has compact resolvent, and the two exterior intervals are equivalent by reflection. Therefore their identical essential spectra yield exactly (2) for the full line. This comparison concerns the essential **set**, not the spectral multiplicity or type.

If independent quadratic potential terms in extra configuration dimensions are added, the Witten operator is a tensor sum with a finite-multiplicity oscillator spectrum 2β k, k∈N_0. Since all summands are nonnegative and the harmonic levels diverge, only finitely many shifted summands contribute to any bounded spectral interval; the essential set is the union of the shifts of (2). The same statement applies to the phase-space scalar Witten sum with the appropriate velocity oscillator spectrum. In particular when q→0 and the one-dimensional essential set is {0}, adding configuration spectator modes gives the discrete essential set {2βk:k∈N_0}, not a claim that those points are isolated eigenvalues. This follows from the exact direct-sum spectral projections, and does not require any spectral type inference from compact resolvent comparisons.

## 6. Scope and source attribution

[V27] *A sharp temperature and amplitude phase diagram for oscillatory Witten operators, with an exact critical essential spectral band*, 2 January 2027, parent manuscript. Its universal Gaussian mass/resistance asymptotics, finite-critical weighted interpolation and Hardy classification are imported and explicitly extended here. Immutable parent proof: https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Mathematical-Physics/HelfferNier-Hairer-He-OscillatoryLangevinWitten-ExactTemperatureLogLogPhaseDiagram-CriticalEssentialSpectralBand-ValleyGraph-20270102/proof.md .

The previous fixed-temperature analytic logarithmic-depth theorem [L27], and the bounded-depth Helffer–Nier compactness counterexample [He26], are already credited in [V27]. This extension makes no first kinetic gap or first compactness counterexample claim. It gives an explicit scalar essential spectral set for all the slowly varying depth profiles (1), including oscillatory, vanishing, and divergent conductance scales, from the new uniform residual estimate (5) and exact unbounded-form discrete comparison. Classical Jacobi Weyl-sequence and compact-invariance facts are used explicitly and do not constitute separate novelty claims.

Independent scoped verification: the director and both independent research peers cold-reconstructed the exact 21,782-byte mathematical proof before this citation and formatting cleanup, including the universal residual estimate, maximal unbounded form closure, exact compact comparison, shifted tail norm bounds, slowly varying finite cluster Weyl sequences and all endpoint cases. No gap was found. The fresh direct focused Witten oscillatory spectral searches and live WRS/AIRR title/abstract scope gate (14,045 WRS and 5,383 AIRR entries) located no matching general slowly varying oscillatory essential interval or half-line classification. The finite critical band [V27], earlier exact logarithmic phase [L27] and compactness counterexample [He26] are explicitly credited. These are internal independent verification and scoped priority checks, not external peer review or Lean certification.
