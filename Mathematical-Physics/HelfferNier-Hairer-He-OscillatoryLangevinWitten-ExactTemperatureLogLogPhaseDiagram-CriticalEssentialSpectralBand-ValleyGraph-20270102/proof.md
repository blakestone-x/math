# A sharp temperature and amplitude phase diagram for oscillatory Witten operators, with an exact critical essential spectral band

2 January 2027.

## Abstract

The earlier bounded oscillatory counterexample of He [He26] separates scalar Witten and kinetic Fokker–Planck resolvent compactness. The subsequent fixed-temperature logarithmic-depth construction [L27] places zero in the kinetic Fredholm essential spectrum even while the scalar Witten resolvent remains compact; [U27] gives one sublogarithmic potential exhibiting this separation at every positive temperature and friction, with harmonic norm-resolvent stability. Here we obtain a broader and qualitatively different scalar spectral theorem. For smooth oscillations of eventually diverging depth (without any monotonicity assumption) V(x)=x²−A(x²)cos(x²), where A(T)→∞ and A'(T)→0, we characterize scalar Witten compactness and its positive spectral gap by the single quantity e^{2βA(T)}/(T A(T)), at every fixed inverse temperature β>0. In particular log-log corrections yield a sharp intermediate regime where the Witten operator has a positive gap but **noncompact** resolvent, absent from the fixed-logarithmic amplitude phase diagram. At a finite positive limit of that quantity, we compute the entire finite essential spectrum exactly as a compactly perturbed valley Jacobi band. The proof uses uniform-phase weighted Hardy estimates, piecewise weighted-harmonic interpolation at the well centers, and compactness of fluctuations vanishing at those centers. The kinetic operator has zero in the Fredholm essential spectrum and exact norm one on its Gibbs-centered contraction semigroup at every finite time for every amplitude in the class and every positive friction, by the credited exact energy-cutoff mechanism. The new claims are the general scalar classification, sharp intermediate phase, and its exact essential spectral band, not the already known kinetic obstruction.

## 1. Setting

Let A be a smooth real function on [0,∞) satisfying

    A(T)→∞,    A'(T)→0                  as T→∞.                  (1)

A negative or zero amplitude on an initial compact interval is permitted. Equation (1) implies A(T)=o(T): integrate the eventual arbitrarily small bound on |A'| over [T_0,T], and divide by T. In one configuration dimension set

    V(x)=x²−A(x²)cos(x²),       x∈R.

This is smooth, even, proper, and bounded below. For β>0 fixed put

    w(x)=exp(−βV(x)),    W_β=−∂_x²+β²(V')²/4−β V''/2.

The measure w dx is finite by A(T)=o(T). The nonnegative self-adjoint Witten realization is equivalently the closed quadratic form of ∂_x+βV'/2 on flat L² or the unitary image of

    E(f)=∫ |f'|²w dx,     ||f||²_w=∫ |f|² w dx                (2)

under f↦w^(1/2)f. This is the normalization of [HN05], with inverse temperature incorporated in V. The equality of the actual closure with the nonnegative form realization follows from the standard smooth Witten cutoff argument, reproduced in [U27, Lemma 2] and [He26, Appendix A]. Throughout, the form domain in (2) is the completion of C_c^∞ in its form norm. It is also the set of locally H¹ functions with finite weighted energy and norm: one implication uses ordinary local H¹ control by the positive smooth weight, and the other follows by multiplication with expanding smooth spatial cutoffs, followed by compact-support H¹ approximation. The same characterization holds on a half-line with Dirichlet endpoint by additionally requiring zero endpoint trace, as justified below.

Define the asymptotic scalar parameter

    D_β(T)=exp(2β A(T))/(T A(T)),                                 (3)

for large T (where A is positive). We say W_β has a positive gap if its simple zero eigenvalue is separated by a positive distance from the spectrum of its orthogonal complement, equivalently the weighted Gibbs form satisfies a Poincaré inequality.

Theorem 1 (complete compactness and gap classification). Under (1), for every fixed β>0:

(i) W_β has compact resolvent if and only if D_β(T)→0.

(ii) W_β has a positive gap if and only if D_β(T) is bounded for sufficiently large T.

In particular, whenever D_β is bounded but does not tend to zero, the Witten operator has a positive scalar spectral gap and noncompact resolvent.

(iii) Let the fully velocity-frictional kinetic operator, at arbitrary γ>0, be the maximal accretive closure on flat L²(R²) of

    K_{β,γ}=p∂_x−V'(x)∂_p+γ(−β^-1∂_p²+βp²/4−1/2).

Then zero is in its Fredholm essential spectrum, its kernel is exactly the Gibbs square-root line, and the norm of its contraction semigroup on the Gibbs-centered orthogonal complement is exactly one at every finite time. This already-known type of kinetic obstruction is included to describe the relative phases and follows by extending the credited parent energy-cutoff proof to (1).

Theorem 2 (exact critical finite essential spectrum). Suppose in addition that

    D_β(T)→D,   0<D<∞.                                           (4)

Then the entire essential spectrum of W_β as a self-adjoint operator in one spatial dimension is precisely the single closed interval

    σ_ess(W_β) =
        [ 4β/(πD)(cosh(βπ)−1), 4β/(πD)(cosh(βπ)+1) ].         (5)

Both endpoints are strictly positive and finite. No assertion of purely absolutely continuous spectrum, nor of absence of eigenvalues outside this interval, is made.

As a concrete analytic family, choose a>0 and b,c∈R and

    A(T)=a log(e+T)+b log log(e^e+T)+c.                            (6)

The function is real analytic in an open real neighborhood of [0,∞), all of its derivatives grow at most polynomially, and (1) holds. By Theorem 1,

* If 2βa<1, W_β is compact with positive gap; if 2βa>1, it has no positive gap and is not compact.
* At 2βa=1, when 2βb<1 it is compact with positive gap; when 2βb>1 it has no positive gap and is not compact.
* At the doubly critical point 2βa=2βb=1, it has positive gap and noncompact resolvent. There D=e^{2βc}/a=2βe^{2βc}. Its exact essential spectral band is

    [ (2e^(-2βc)/π)(cosh(βπ)−1),
      (2e^(-2βc)/π)(cosh(βπ)+1) ].                              (7)

All these cases have the kinetic conclusion of Theorem 1(iii). This gives a temperature transition and a log-log intermediate phase for fixed analytic potentials (6). The physical overdamped generator in Gibbs L² has scalar decay operator β^-1 W_β; thus its essential spectral band at the critical point is (7) divided by β. The previous fixed-amplitude-logarithm result [L27] corresponds to b=c=0 at β=1 (up to an immaterial fixed phase change and harmless regularization of the logarithm), which has no intermediate phase.

## 2. Uniform-phase Hardy product

For x≥0 let T=x² and define

    M(x)=∫_x^∞ w(y)dy,       I(x)=∫_0^x w(y)^−1dy.

Lemma 3. With comparison constants depending on fixed β and A but not on T modulo 2π,

    M(x) ≍ e^(-βT) e^(β A(T))/sqrt(T A(T)),
    I(x) ≍ e^( βT) e^(β A(T))/sqrt(T A(T))                    (8)
    M(x) I(x) ≍ D_β(T).

Proof. Changing variables t=y²,

    M(x)=1/2 ∫_T^∞ t^-1/2 exp[−βt+β A(t)cos t] dt,
    I(x)=1/2 ∫_0^T t^-1/2 exp[ βt−β A(t)cos t] dt.            (9)

For every sufficiently large S, on a full period [S,S+2π], one has |A(t)−A(S)|≤2π sup_{u≥S}|A'(u)|→0. The factor exp(±β A(t)cos t) is uniformly comparable to the corresponding frozen factor with A(S), for either sign and every initial phase. The other factors t^-1/2 and exp(±βt) are comparable on that fixed-length interval to their values at S, with constants depending only on β and sufficiently large S_0. By translating phase within the complete period,

    ∫_S^{S+2π} exp[±β A(S)cos t]dt
      = exp[β A(S)] ∫_{−π}^{π}
                  exp[−β A(S)(1−cos u)]du
      ≍ exp[β A(S)]/sqrt(A(S)).

The last two-sided comparison follows from 2u²/π²≤1−cos u≤u²/2 on |u|≤π. For a lower bound integrate just |u|≤A(S)^−1/2; for an upper bound extend the resulting Gaussian majorant to the line. The factors β are fixed.

Set g(S)=exp(β A(S))/sqrt(S A(S)). Its logarithmic derivative for large S is

    (log g)'(S)=β A'(S)−1/(2S)−A'(S)/(2A(S))→0.               (10)

Consequently for all large S,T one has g(S)/g(T)≤exp((β/2)|S−T|), by integrating the eventual derivative bound β/2. Each full-period integral in (9) is comparable to exp(±β S)g(S) at its left endpoint S. For the first integral use consecutive forward periods from T: the first yields the lower estimate; the ratio of the comparison expression at S=T+2πj to that at T is at most exp(−βπj), a summable geometric bound for all sufficiently large T. For the second integral take consecutive backward periods from T whose left endpoints are ≥S_0. Its first period yields the lower estimate by the bounded log derivative; the ratios are again bounded by a summable geometric progression. The remaining initial interval has bounded length at most S_0+2π, with a finite integral (including the integrable t^-1/2 at zero). Its contribution is negligible compared with exp(βT)g(T), because A=o(T), log T=o(T), and log A(T)=o(T). This proves the two comparisons and their product. They are uniform in the phase of T because we always integrate full periods beginning at the actual endpoint, without selecting a valley phase. ∎

## 3. Exact scalar classification from the Hardy product

We include the compactness necessity, which matters at the intermediate phase.

For R≥0 put S_R(x)=∫_R^x w(y)^−1dy and B_R=sup_{x>R} M(x)S_R(x). The standard one-sided weighted Hardy inequality is

    ∫_R^∞ |f|²w ≤4 B_R∫_R^∞ |f'|²w,       f(R)=0.           (11)

Here (11) is valid when B_R<∞ in the weighted Sobolev domain. For completeness, for a smooth compactly supported f with f(R)=0, Cauchy–Schwarz yields

    |f(x)|² ≤ 2 sqrt(S_R(x))∫_R^x |f'|²w sqrt(S_R).

The factor 2 sqrt(S_R(x)) is the integral of (w sqrt(S_R))^−1 from R to x, using S_R'=1/w and the integrable square-root singularity at R. For y>R,

    ∫_y^∞ sqrt(S_R(x)) w(x) dx
      ≤ sqrt(B_R)∫_y^∞ w(x)/sqrt(M(x)) dx
      =2 sqrt(B_R M(y))
      ≤2 B_R/sqrt(S_R(y)).

Integrating the first inequality by Tonelli gives (11). The inequality extends by form-norm approximation. In particular for locally H¹ weighted functions with endpoint value zero and finite weighted energy/norm, one can approximate by compactly supported functions and smooth functions preserving the endpoint value. To see the latter detail, extend the function by zero across the endpoint (its zero trace makes the extension H¹ locally), then shift it slightly to the right, mollify with support radius smaller than that shift, and truncate on bounded intervals. This gives the correct Dirichlet core. For the Poincaré proof below f−f(0) need not be compactly supported; since w is integrable and f has finite weighted energy/norm, it belongs to this form domain after restriction to the half-line. Thus (11) applies. This is exactly the weighted Hardy mechanism of [L27], restated for the general weight.

Positive gap. If sup_{x≥0} M(x)I(x)<∞, then B_0<∞. Applying (11) to f−f(0) on the two half-lines (w is even) shows

    ∫|f−mean_w f|²w
       ≤∫|f−f(0)|²w
       ≤4 B_0∫|f'|²w.

The first inequality is the minimizing property of the mean in L²(w). Conversely, if M(L)I(L) is unbounded, take the continuous real ramp f_L equal to zero for x≤0, equal to I(x) for 0<x<L, and equal to I(L) for x≥L. It belongs to the closed weighted form domain (bounded at fixed L, derivative compactly supported), with E(f_L)=I(L). Let Z=∫_R w. Its variance satisfies

    ∫ |f_L−mean_w f_L|² w
      =1/(2Z) ∫∫ |f_L(x)−f_L(y)|² w(x)w(y) dxdy
      ≥I(L)² M(L)/2,

by retaining the two product regions x≤0,y≥L and vice versa, each of mass (Z/2)M(L) by evenness. Dividing by E(f_L) rules out a positive Poincaré constant along any sequence on which M(L)I(L)→∞. On any initial compact interval the product is finite, so eventual boundedness is equivalent to global boundedness.

The form kernel is exactly the constants: the integrable weight permits approximation of 1 by expanding cutoffs with derivative tending to zero in energy, and zero weak derivative entails constancy on connected R. After the ground-state unitary, the simple zero eigenvalue is isolated precisely when the positive Poincaré constant holds, by the self-adjoint spectral theorem. Lemma 3 therefore proves Theorem 1(ii).

Compactness sufficiency. If M(x)I(x)→0, then B_R≤sup_{x>R}M(x)I(x)→0. For a weighted form-domain function f multiply by a fixed-profile smooth cutoff vanishing on (−∞,R] and equal to one on [R+1,∞), with uniformly bounded derivative. Apply (11) to the product. This yields

    ∫_{R+1}^∞ |f|²w
      ≤8B_R[∫_R^∞ |f'|²w+C∫_R^∞ |f|²w],

with C independent of R. The symmetric negative tail has the same estimate. The weighted form unit ball thus has uniformly vanishing tails and is ordinarily H¹-bounded on each compact interval. Rellich and diagonal extraction give compact form-domain embedding into L²(w), equivalently compact resolvent of W_β.

Compactness necessity. Suppose there are L_n→∞ with M(L_n)I(L_n)≥η>0. Let R_n=L_n/√2, so the corresponding phase variables are T=L_n² and T/2. By Lemma 3 and (10),

    I(R_n)/I(L_n)
       ≤ C exp(−β T/2) g(T/2)/g(T)
       ≤ C exp(−βT/4)→0.                                      (12)

Hence S_{R_n}(L_n)=I(L_n)−I(R_n) is at least I(L_n)/2 for sufficiently large n. Define a ramp h_n vanishing for x≤R_n, equal to S_{R_n}(x)/S_{R_n}(L_n) for R_n<x<L_n, and equal to one for x≥L_n. This function belongs to the form domain for the same cutoff and local H¹ approximation as the previous test, and

    E(h_n)=1/S_{R_n}(L_n),      ||h_n||²_w≥M(L_n)>0.

Normalize it in L²(w). Then its form energy is at most 1/[M(L_n)S_{R_n}(L_n)]≤2/η, while its support escapes to +∞. The normalized sequence is weakly null (Cauchy–Schwarz against tails of any fixed L²(w) function) and has norm one, so it has no strongly convergent subsequence. The form embedding is not compact. This gives necessity regardless of whether the scalar Poincaré inequality holds. Lemma 3 now proves Theorem 1(i). The explicit phase diagram after (6) follows from

    D_β(T) ≍ T^(2βa−1) (log T)^(2βb−1),

and, in the doubly critical case, a direct asymptotic gives D=2βe^(2βc). ∎

## 4. The kinetic side: extension of the known deep-well mechanism

The fully frictional kinetic operator (4) in the normalization of [U27] is maximally accretive for every β,γ>0 by the indicated constant dilation and [HN05, Proposition 5.5]. The phase-minimum valley centers are x_j=sqrt(T_j), T_j=2πj. Consider intervals J_j=(sqrt(T_j−π),sqrt(T_j+π)), with disjoint interiors escaping to infinity, t=x²−T_j∈(−π,π), and a_j=A(T_j)→∞. The relative potential has exact form

    U_j(x)=V(x)−(T_j−a_j)
          =a_j(1−cos t)+t+[a_j−A(T_j+t)]cos t.                  (13)

Since the last term is o(1) uniformly on the phase interval, U_j≥−π−o(1); on fixed endpoint collars |t|≥2π/3 it exceeds (3/2)a_j−π−o(1), and on |t|≤a_j^−1/2 it is bounded above independently of j. The coordinate Jacobian dx/dt=1/(2sqrt(T_j+t)) is comparable to x_j^-1 uniformly.

Let H_j=p²/2+U_j(x), and choose the same smooth cutoff ψ as in [U27], equal to one on (−∞,1/3] and zero on [1/2,∞). Define F_j=exp(−βH_j/2)ψ(H_j/a_j) on J_j×R, with zero extension. The collars and lower bound in (13) make F_j smooth compactly supported for large j. Hamiltonian transport annihilates F_j exactly since X_H H_j=0. Applying the velocity oscillator cancels the Gibbs factor and leaves

    K_{β,γ}F_j
       =γe^(−βH_j/2)[−β^-1 ∂_p² ψ(H_j/a_j)
                              +p ∂_p ψ(H_j/a_j)].

The cutoff derivatives are supported where a_j/3≤H_j≤a_j/2, hence p²≤a_j+O(1); the bracket is bounded uniformly. Its output norm squared is at most C x_j^-1 sqrt(a_j) exp(−βa_j/3). In the center |t|≤a_j^-1/2, |p|≤1, H_j is bounded and ψ=1, giving ||F_j||²≥c x_j^-1 a_j^-1/2. Consequently the normalized test functions have kinetic norm at most C sqrt(a_j) exp(−βa_j/6)→0. All constants may depend on fixed β,γ,A; the potential itself does not depend on γ.

These form a weakly null orthonormal singular sequence. The simple Gibbs kernel, adjoint Gibbs invariance, non-Fredholm implication and exact semigroup norm-one conclusion now follow exactly as in [U27, §§5–6]. For the domain assertions in that argument, (1) implies |V'(x)| grows at most polynomially because A=o(T), A' ultimately bounded, and V'=2x[1−A'(x²)cos(x²)+A(x²)sin(x²)]. The confining lower bound on V ensures the Gaussian Gibbs square root and its needed first x and second p derivatives have rapidly decaying bounds; multiplying by cutoffs therefore gives graph-domain convergence even if higher derivatives of A are not polynomially bounded. The dissipation identity identifies the Gibbs kernel in precisely the same distributional way. Thus Theorem 1(iii) is valid for the entire class (1). The exact kinetic obstruction is a generalization of the prior mechanism, not a fresh claim of first zero-essential separation. ∎

## 5. Critical valley mass and resistance asymptotics

We now assume (4). Work initially on a positive half-line with Dirichlet boundary chosen at a valley center x_J for sufficiently large J, using the weighted form (2). The effect of this boundary choice on the full essential spectrum is addressed in §8.

Keep T_j=2πj, x_j=sqrt(T_j), a_j=A(T_j). Let

    m_j=∫_{sqrt(T_j−π)}^{sqrt(T_j+π)} w(x) dx
    r_j=∫_{x_j}^{x_{j+1}} w(x)^−1 dx,     c_j=1/r_j.           (14)

Here m_j is the valley cell mass, r_j is the resistance between consecutive valley centers, and c_j is the conductance. The resistance r_j in (14) is unrelated to the earlier R used as a Hardy cutoff. Write

    d_j= [1/(2 sqrt(T_j))] sqrt(2π/(βa_j)).

Lemma 4. As j→∞,

    m_j ~ d_j exp(−βT_j+βa_j),
    r_j ~ d_j exp(β(T_j+π)+βa_j).                               (15)

Moreover the first measure, restricted to its valley cell and divided by m_j, concentrates on arbitrarily small fixed phase neighborhoods of T_j; the second, restricted between x_j and x_{j+1} and divided by r_j, concentrates on arbitrarily small fixed phase neighborhoods of T_j+π.

Proof. For m_j put t=x²−T_j∈[−π,π]. In the integral, (A(T_j+t)=a_j+o(1)) uniformly, (dx=dt/(2sqrt{T_j+t})=(1+o(1))dt/(2sqrt{T_j})), and the exact exponent is −βT_j−βt+β A(T_j+t)cos t. Factoring out exp(−βT_j+βa_j), it remains to evaluate

    ∫_{−π}^{π} exp(−βt) exp[−βa_j(1−cos t)] dt.

Under the rescaling t=z/sqrt(βa_j), multiply the integral by sqrt(βa_j). The integrand tends pointwise to exp(−z²/2), and is dominated on the expanding interval (and zero outside it) by a constant times exp(−2 z²/π²), using |t|≤π and the elementary cosine lower bound. Dominated convergence gives sqrt(2π). The frozen-amplitude and Jacobian factors had uniform relative error 1+o(1); this proves the first formula.

For r_j put t=x²−(T_j+π)∈[−π,π]. Now cos(x²)=−cos t, w^-1 exponent is β(T_j+π)+βt+β A(T_j+π+t)cos t, and again A(T_j+π+t)=a_j+o(1). The same scaled integral with exp(βt) gives the second formula. The concentration assertions follow either from this dominated-convergence argument or directly from the exponential penalty exp(−βa_j(1−cos δ)) outside a fixed phase neighborhood of the relevant maximum, for δ>0. ∎

It follows from (15), A'(T)→0 and (4) that

    m_{j+1}/m_j → exp(−2πβ),
    m_j r_j → (π/(2β)) exp(βπ) D.                               (16)

Indeed d_j²=π/(2β T_j a_j), and (e^{2βa_j}/(T_j a_j)→D). Hence c_j/m_j and c_j/m_{j+1} are bounded above and below by positive constants for large j, and

    c_j/m_j → (2β/(πD))exp(−βπ),
    c_{j−1}/m_j → (2β/(πD))exp(βπ),
    c_j/sqrt(m_jm_{j+1}) → 2β/(πD).                             (17)

The middle formula uses m_{j−1}/m_j→exp(2πβ) and the first formula at j−1. Also r_j(m_j+m_{j+1}) is bounded by (16). These facts are exact and will be the compact-comparison estimates.

## 6. Weighted-harmonic interpolation and compact fluctuations

Let (ℋ=L²([x_J,∞),w,dx)) and let (𝒱) be its Dirichlet weighted form domain at x_J, defined by the closure of compact smooth functions with support in (x_J,∞). The form-domain characterization given in §1 and its zero-trace half-line argument in §3 apply, because the weight is smooth and strictly positive in every compact interval, including the endpoint. In particular f∈(𝒱) has a locally absolutely continuous representative in one dimension, so its vertex values are defined. The form energy is E(f) as in (2) on the half-line.

Let (ℋ_d=ℓ²({j≥J+1},m_j)); for a=(a_j) in this space also set a_J=0. Define the discrete nonnegative form

    E_d(a)=Σ_{j≥J} c_j |a_{j+1}−a_j|².                           (18)

By the bounded ratios in (17), (E_d(a)≤C Σ_j m_j|a_j|²); indeed apply (|a_{j+1}−a_j|²≤2|a_j|²+2|a_{j+1}|²) and sum. Thus (18) defines a bounded nonnegative self-adjoint discrete operator L_d on (ℋ_d).

For a sequence of vertex values define the weighted-harmonic interpolant P a on each [x_j,x_{j+1}] by

    S_j(x)=∫_{x_j}^x w(y)^−1dy,     H_j(x)=S_j(x)/r_j,
    (Pa)(x)=(1−H_j(x))a_j+H_j(x)a_{j+1}.                        (19)

This interpolant is continuous across vertices and

    E(Pa)=Σ_j c_j |a_{j+1}−a_j|²                                  (20)

whenever the right side is finite, because (w(Pa)'=(a_{j+1}−a_j)/r_j) on that segment. This is an exact identity, not a finite-difference approximation.

For comparison define Q:(ℋ_d→ℋ) by assigning the constant a_j on the valley cell [sqrt(T_j−π),sqrt(T_j+π)]. On the initial half-cell [x_J,sqrt(T_J+π)] assign zero. All cells with j≥J+1 are contained in the half-line and disjoint up to endpoints. By the definition of m_j, Q is an isometry.

Lemma 5. The map P extends to a bounded operator (ℋ_d→ℋ), and P−Q is compact. In particular P^*P−I is compact. Also P maps (ℋ_d) boundedly into (𝒱).

Proof. The only difference between P a and Q a on a segment is proportional to a_{j+1}−a_j: on its left half (H_j(x)(a_{j+1}−a_j)), on its right half ((1−H_j(x))(a_j−a_{j+1})). We show

    ∫_{x_j}^{sqrt(T_j+π)} H_j(x)²w(x) dx = o(m_j+m_{j+1}),
    ∫_{sqrt(T_j+π)}^{x_{j+1}}(1−H_j(x))²w(x) dx
                                           = o(m_j+m_{j+1}).   (21)

Fix a small phase radius δ∈(0,π/2). On the left valley neighborhood (T_j≤x²≤T_j+δ), H_j≤r_j^-1∫_{x_j}^{sqrt(T_j+δ)}w^-1→0 by the resistance concentration of Lemma 4. On the remaining part of the left half-segment, the w mass is o(m_j) by the valley concentration. Since 0≤H_j≤1, this proves the first assertion (even with o(m_j)). The identical reasoning on the right valley uses 1−H_j and gives the second. The ratio m_{j+1}/m_j is bounded above and below by (16); summing the squared norm of (P−Q)a on each segment using (21) gives

    ∫_{x_j}^{x_{j+1}} |(P−Q)a|²w
       ≤ ε_j( m_j |a_j|²+m_{j+1}|a_{j+1}|²),     ε_j→0.

For the first segment set a_J=0; the finite constants there cause no issue. Thus P−Q is bounded, and its restriction to segments j≥N has operator norm at most (sqrt(2 sup_{j≥N} ε_j)→0). On finitely many initial segments it has finite-rank range (only finitely many a_j occur). It is compact and P is bounded. Since Q is an isometry, P^*P−I is compact by expanding (Q+(P−Q))^*(Q+(P−Q)). Equation (20), the bound on E_d, the locally absolutely continuous interpolant with zero Dirichlet boundary, and the form-domain characterization prove P maps boundedly into (𝒱). ∎

Lemma 6. Let (𝒱_D={g∈𝒱:g(x_j)=0 for every j≥J}). Its bounded form-norm sets are relatively compact in (ℋ). Furthermore every f∈(𝒱) has the unique decomposition

    f=P a+g,   a=(f(x_j))_{j≥J+1}∈ℋ_d,  g∈𝒱_D,

with

    E(f)=E_d(a)+E(g).                                             (22)

The trace map f↦a and residual map f↦g are bounded for the respective form norms.

Proof. On [x_j,x_{j+1}], if g vanishes at both endpoints, Cauchy–Schwarz applied to the integral of g' from either endpoint gives

    |g(x)|² ≤ E_j(g) min{ S_j(x), r_j−S_j(x) },

where E_j is the energy on that segment. Define

    ε'_j =∫_{x_j}^{x_{j+1}} w(x)min{S_j(x),r_j−S_j(x)}dx.

By the same two concentration arguments as in (21), but with H_j and 1−H_j instead of their squares,

    ε'_j ≤ r_j o(m_j+m_{j+1})=o(1),                              (23)

using boundedness of r_j(m_j+m_{j+1}) from (16). Thus

    ||g||²_{L²(w;[x_j,x_{j+1}])}≤ε'_j E_j(g).

For a form-bounded g∈(𝒱_D), the tail norms are uniformly small by (23); locally Rellich applies as before. This proves the compact embedding. The subspace is closed in the form norm because each fixed vertex evaluation is continuous in local H¹.

For f arbitrary in (𝒱), initially define the vertex values and interpolant segmentwise without assuming that a∈(ℋ_d). Put g=f−Pa on each interval. Since g vanishes at endpoints, integration by parts (or the fundamental theorem of calculus) gives

    ∫_{x_j}^{x_{j+1}} w (Pa)' conj(g') dx
       = (a_{j+1}−a_j)/r_j · conj(g(x_{j+1})−g(x_j))=0.

Thus each exact energy splits:

    E_j(f)=c_j |a_{j+1}−a_j|²+E_j(g).

Summing shows the discrete energy and residual energy are each bounded by E(f). The local residual norm bound above gives ||g||²≤(sup_j ε'_j) E(f); the supremum is finite by (23) and finitely many initial intervals. Therefore ||Pa||≤||f||+||g|| is bounded by the original form norm.

It remains to verify square summability of the vertex values, not merely bounded energy of the formal interpolant. By (21) and the preceding per-segment bound on (P−Q), on a sufficiently late segment,

    ||Pa−Qa||²_segment
      ≤ ε_j(m_j|a_j|²+m_{j+1}|a_{j+1}|²).

The Q norm on that segment is the right half of valley mass m_j times |a_j|² plus the left half of valley mass m_{j+1} times |a_{j+1}|². More precisely, each contributing half-valley mass is asymptotic to half its full m_j or m_{j+1}: repeat the scaled Gaussian proof of Lemma 4 on one side of u=0, whose limiting integral is half the full Gaussian. Therefore, for all sufficiently large j, each half is at least one third of its full mass and

    ||Qa||²_segment
       ≥ (m_j|a_j|²+m_{j+1}|a_{j+1}|²)/3.

Since ε_j→0, the triangle inequality on each such segment implies (||Pa||²_segment≥(m_j|a_j|²+m_{j+1}|a_{j+1}|²)/12) for all sufficiently late j (choose (sqrt(ε_j)≤1/(2sqrt(3)))). Summation and the global Pa norm bound proves weighted square summability of the tail values. Every finite initial vertex evaluation is bounded by the global form norm, since on a fixed compact neighborhood local H¹ controls evaluation and the weight has positive minimum there. This proves a∈(ℋ_d) with a uniform trace bound and, by Lemma 5, Pa∈(𝒱). Thus g∈(𝒱_D), with the claimed form bound, and summation of the exact energy decomposition gives (22). Uniqueness holds because g has zero vertex values and P reproduces its input at vertices. ∎

## 7. Exact essential-spectrum reduction to a Jacobi matrix

Let L be the self-adjoint operator of the half-line weighted Dirichlet form (2), unitarily equivalent to the half-line flat Witten operator, and put R=(L+I)^−1. We prove

    R−Q(L_d+I)^−1 Q^* is compact on (ℋ).             (24)

For h∈(ℋ) let f=Rh and use Lemma 6 to write f=Pa+g. Since R maps bounded sets into form-bounded sets, the trace map h↦a is bounded linear and the residual map h↦g is linear with bounded values in (𝒱_D); thus as a map into (ℋ) it is compact by Lemma 6. The form resolvent equation, tested against Pb for arbitrary b∈(ℋ_d), yields

    ⟨Pa+g,Pb⟩_ℋ + E_d(a,b)=⟨h,Pb⟩_ℋ.

Here the energy cross term with g vanishes exactly by the segment integration in Lemma 6 (all sums converge by Cauchy–Schwarz in the bounded energy norms). Combining the norm pairing with E_d gives, as a bounded-operator identity on (ℋ_d),

    (L_d+I)a=P^*h−P^*g−(P^*P−I)a.                             (25)

In this expression the last two terms, as maps from h, are compact: the first of them uses compact residual embedding and bounded P^*, the second uses the compact Gram difference from Lemma 5 and the bounded trace. Therefore a−(L_d+I)^−1 P^*h is a compact function of h. Since f=Pa+g, this proves (R−P(L_d+I)^−1P^*) compact. Replacing both P by Q incurs only compact differences by Lemma 5, and (24) follows.

Under the unitary (ℋ_d→ℓ²({j≥J+1})) given by b_j=√m_j a_j, L_d has the exact tridiagonal entries

    diagonal d_j^*=(c_{j−1}+c_j)/m_j,
    off-diagonal (j,j+1) =−c_j/sqrt(m_jm_{j+1}).                (26)

By (17) they converge to

    d_* = (4β/(πD))cosh(βπ),     o_* = −2β/(πD).

Thus L_d differs by a compact operator from the constant semi-infinite Jacobi matrix with diagonal d_* and both off-diagonals o_*. Indeed a diagonal sequence tending to zero defines a compact multiplication operator on ℓ², and each off-diagonal deviation is such a diagonal times a bounded unilateral shift (or its adjoint). The boundary only creates a finite-rank change. The constant Jacobi matrix has essential spectrum exactly the interval [d_*−2|o_*|,d_*+2|o_*|]: its quadratic form is bounded between these endpoints by Cauchy–Schwarz, and for each frequency θ∈[0,π], long normalized finite blocks of the plane wave e^(i j θ) translated arbitrarily far along the half-line are weakly null approximate eigenvectors with value d_*+2o_*cos θ. Edge discrepancies in the recurrence have bounded support with norm O(blocklength^-1/2). This supplies the full interval by the self-adjoint Weyl criterion. Compact perturbation invariance gives the same essential spectrum for L_d.

The isometry Q identifies (Q(L_d+I)^{-1}Q^*) with ((L_d+I)^{-1}) on its range and zero on the orthogonal complement. By (24), for nonzero spectral parameters the essential spectrum of R is exactly that of ((L_d+I)^{-1}); the possible extra essential point zero of the resolvent corresponds only to infinity in the unbounded original spectral variable. For finite λ≥0, the usual self-adjoint resolvent spectral mapping for the essential spectrum is exact:

    λ∈σ_ess(L) iff (1+λ)^−1∈σ_ess((L+I)^−1).

It can also be seen directly from the Fredholm criterion or from the resolvent spectral projections near a finite λ. Applying it to both L and L_d proves that the half-line weighted/flat Witten essential spectrum is precisely the interval (5).

## 8. Both tails and the full line

The potential V is even, so the negative tail is unitarily equivalent by reflection to the positive tail analyzed above, with a corresponding Dirichlet endpoint −x_J. The bounded central interval [−x_J,x_J] with Dirichlet endpoints has compact resolvent by local ellipticity/Rellich. Splitting the full-line scalar flat Witten operator at these two points and imposing Dirichlet conditions changes the resolvent at −1 by a finite-rank operator. One elementary verification avoids using any special extension theorem: applied to an arbitrary right-hand side, the difference between the full-line resolvent and the direct-sum Dirichlet resolvent solves the same homogeneous second-order Witten differential equation plus one on each of the three open component intervals, since the inhomogeneous right-hand sides cancel. By local elliptic regularity these differences lie in the ordinary smooth two-dimensional solution space on each connected interval, restricted to L² there. Their restrictions together therefore lie in a fixed subspace of dimension at most six. The two resolvents are bounded at −1 by nonnegativity, so this difference is a bounded finite-rank operator.

Consequently the essential spectrum of the full-line operator is the union of that of its two equivalent half-lines, with no additional finite essential spectrum from the compact central interval. It is exactly (5). Although the diagonal comparison involves two copies at the separated-tail stage, we do not claim the continuous spectral multiplicity or spectral type of the actual full-line Witten operator is unchanged by the ensuing compact (rather than necessarily trace-class) comparison. This completes Theorem 2. ∎

For completeness, in dimension d>1 one can lift the potential by adding independent quadratic spectator coordinates. The scalar Witten tensor sum then has compact resolvent precisely when the one-dimensional Witten operator does, and the gap condition agrees as well (the spectator oscillator has positive gap). At the finite critical D, the exact essential spectrum of the d-dimensional scalar Witten operator is

    ⋃_{k∈N_0} ( E_band+2β k ),

where E_band is the interval (5). Indeed the spectator harmonic oscillator has eigenvalues 2β k with finite multiplicity; the tensor basis identifies the sum as a countable orthogonal direct sum of shifted copies of the one-dimensional operator. Since all summands are nonnegative and spectator eigenvalues diverge, only finitely many shifts can contribute to any bounded spectral interval. In a finite interval, the essential spectrum is therefore the union of the corresponding shifted essential spectra (finite multiplicities of discrete eigenvalues from finitely many summands do not add essential spectrum). The union is locally finite and hence closed. The velocity oscillator can be included by the same argument if one wants the scalar phase-space Witten essential spectrum. The kinetic norm obstruction lifts by the independent harmonic Gibbs factors as in [U27].

## 9. Scope and prior art

[He26] establishes the exact bounded analytic counterexample to the compact-resolvent direction of Helffer–Nier's conjecture, using the unweighted phase-space kinetic operator and fixed-depth narrow well energy cutoffs. [L27] already establishes, for the fixed-temperature potential x²+a log(1+x²)sin(x²), the exact threshold a≤1/2 for compact Witten resolvent and positive gap, while the kinetic zero is Fredholm-essential and centered semigroup norm one for every a>0. [U27] generalizes the kinetic obstruction and compact scalar resolvent to one fixed sublogarithmic potential for every temperature and friction and proves scalar harmonic norm-resolvent stability. These antecedents are credited without claiming the first compactness or kinetic gap separation.

The new statements here are (1) the complete scalar compactness/gap classification by the general slowly varying phase-depth profile (3), including the distinction between bounded and vanishing Hardy products; (2) the explicit logarithm/log-log critical positive-gap/noncompact phase, for arbitrary temperature; and (3) the exact finite essential spectrum band at the critical limit, obtained by a norm-compact resolvent comparison with a valley Jacobi matrix. The latter is not an implication of the earlier fixed-logarithmic-amplitude Hardy order estimates, which have no positive-gap/noncompact intermediate regime.

## References

[HN05] B. Helffer and F. Nier, *Hypoelliptic Estimates and Spectral Theory for Fokker–Planck Operators and Witten Laplacians*, Lecture Notes in Mathematics 1862, Springer 2005, DOI 10.1007/b104762. Printed p. 3 Conjecture 1.2 and Proposition 5.5, actual indexed primary monograph.

[He26] Zixuan He, *A bounded analytic perturbation separates Witten and kinetic Fokker–Planck resolvent compactness*, WRS-P005469-v1, 10 December 2026. Actual primary PDF:
https://worldresearchstate.com/research/papers/WRS-P005469/v/1/paper.pdf .

[L27] *Compact Witten resolvent and Poincaré inequality do not force kinetic relaxation: an exact analytic logarithmic-depth phase diagram*, 2 January 2027. Actual immutable predecessor (Theorem and §§2A–6):
https://github.com/blakestone-x/math/blob/603e8e96f0e675d881c69df4f03da2f6dbf84e01/Mathematical-Physics/HelfferNier-Hairer-KineticFokkerPlanck-PoincareCompactWitten-NoKineticRelaxation-LogarithmicDepthWells-20270102/proof.md .

[U27] *A single analytic sublogarithmic potential separates overdamped and kinetic relaxation at every temperature and friction, with harmonic norm-resolvent stability*, 2 January 2027. Immutable companion proof: https://github.com/blakestone-x/math/blob/030965494c3d3ad467013016813e080727ec5320/Mathematical-Physics/HelfferNier-Hairer-He-LangevinGapSeparation-AnalyticSublogPerturbation-CompactWittenZeroEssentialKinetic-AllTemperatureFriction-20270102/proof.md .

Classical weighted Hardy estimates used here are in the earlier Muckenhoupt tradition and [L27, §2A]. The proof of the particular needed estimate and the new compactness necessity are supplied above. The Jacobi comparison uses only the explicit weighted-harmonic interpolation and closed-form resolvent identities, not a numerical spectral approximation.

Independent verification: the director and two independent research peers cold-reconstructed the exact 37,484-byte phase and critical-band proof before typographical cleanup. All checked the uniform-phase Hardy order, normalized escaping ramp, kinetic cutoff, exact Gaussian valley mass/resistance constants, harmonic-interpolation and trace-domain decomposition, compact residual and resolvent identities, Jacobi coefficients and the finite-rank two-tail split. No mathematical gap was found. Fresh 12:20 UTC registry and direct scope checks (14,045 WRS and 5,383 AIRR entries) located no matching oscillatory scalar Witten log-log intermediate phase or exact essential spectral band. The earlier exact fixed-temperature logarithmic phase [L27], bounded analytic counterexample [He26], and universal sublog companion [U27] are explicitly credited. These are scoped internal verification and priority checks, not external peer review or formal Lean certification.
