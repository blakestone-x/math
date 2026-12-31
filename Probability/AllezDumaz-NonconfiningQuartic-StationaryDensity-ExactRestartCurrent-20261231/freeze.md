# Stationary density and restart current for the nonconfining quartic Dyson model

## Source and scope

Allez–Dumaz, *Random matrices in non-confining potentials*, arXiv:1404.5265v1, J. Stat. Phys. 160 (2015), DOI 10.1007/s10955-015-1258-1, Section 7 pp.17–22, studies the quartic potential U_g(x)=x²/2+g x⁴ for g<0. Their finite matrix process restarts the exploding eigenvalue at 0 on either side; the initial matrix is 0 and the law is invariant under sign reversal (p.18). Equation (7.3) is their proposed limiting weak evolution, and (7.4) its stationary equation. They explicitly leave the finite-time limit uniqueness/probability question open (p.19 first paragraph after Eq.7.3), and at the end of p.21 ask to find the limiting stationary density for g<g_c=−1/(24β) by directly analyzing (7.4), expecting a divergence at the origin. Their attempted quadratic equation (7.5) used a single Stieltjes resolvent, explicitly noting that it is not an admissible test. The known no-current density for g_c≤g<0, Eqs.7.6–7.9, is credited. Here we fully characterize symmetric probability solutions of the stationary weak equation (7.4) and compute the missing current-carrying density and flux. This establishes the actual stationary equation in the symmetry sector of the source model, **not** convergence of the matrix processes or uniqueness of the transient evolution (7.3), and not uniqueness among nonsymmetric solutions.

Set λ=−2g>0, β>0, and B(x)=x/2−λ x³. The stationary equation is
    L_μ(f):=−∫B(x) f′(x) μ(dx)
      + β/4 ∫∫ [(f′(x)−f′(y))/(x−y)] μ(dx)μ(dy)=0             (1)
for smooth test functions vanishing at 0 and infinity with x³ f′ bounded. At the diagonal the quotient is f″. For precision we take all C_c^∞ tests with f(0)=0; our necessity argument uses only these tests and our solution satisfies (1) for the larger class with bounded continuous second derivative as well, and for all source smooth tests with natural cutoff/principal-value interpretation. (If a smooth test has arbitrarily fast oscillation in its derivative at infinity, the displayed double integral need not be an absolutely convergent Lebesgue integral; whenever it is absolutely convergent our solution satisfies it literally.) The source defines C_0 as continuous functions tending to 0 at both infinities, explicitly in proof Section 9.1. No moment or density hypothesis is imposed on the symmetric probability μ.

## Theorem: exact symmetric stationary probability in all negative quartic regimes

For every λ,β>0 there is exactly one symmetric probability satisfying (1) for the compact tests.

(i) If 12βλ≤1, let Δ=√(1−12βλ), a=(1−Δ)/(3λ), b=(2+Δ)/(6λ). The known no-current solution is
    ρ(x)=(2λ/(βπ))(b−x²)√(a−x²) 1_{x²≤a}.                  (2)
In particular λ=1/(12β) has a=b=4β and agrees with source Eq.7.9.

(ii) If 12βλ>1, define for r≥0
    u=−1/(3λ)−r/2,
    v=√(12βλ+27λ²r²+12λr−1)/(6λ),
    w_0=u+i v,
    k=k(r)=r(4βλ+12λ²r²+8λr+1)/4.
There is precisely one r>0 satisfying
    v(12βλ−6λr−1)/18 = k arg(w_0).                           (3)
Set P(w)=λ²w³+λw²+(1/4+βλ)w and J=[Re P(w_0)−k log|w_0|]/β. For x≠0 put
    R(x)=P(−x²)−k log(x²)−βJ.
Then the density is
    ρ(x)=(2/(βπ)) sqrt((sqrt(R(x)²+π²k²)+R(x))/2).            (4)
It is positive on R\{0}, integrates to 1, has no atoms, and satisfies
    ρ(x) ~ (2/(βπ)) sqrt(2k log(1/|x|))     as x→0,
    ρ(x) ~ k/(βλ |x|³)                      as |x|→∞.         (5)
Its exact outward probability current is
    ρ(x)[−B(x)+β/2 PV∫ρ(y)/(x−y)dy]=(k/β) sign(x).             (6)
Thus there is reinsertion of total current 2k/β at 0, with equal flux k/β to each side. These are exact implicit-parameter/elementary density formulas, not a numerical ansatz. In the source's g variable the current-carrying regime is exactly g<−1/(24β).

## 1. The corrected logarithmic Stieltjes equation

Write G(z)=∫(x−z)^{-1} μ(dx) on H={Im z>0}. For symmetric μ, G(iy) is purely imaginary positive, G(−conj z)=−conj G(z), and G(z)=∫ f_z dμ for the even resolvent
    f_z(x)=(1/2)[(x−z)^{-1}+(−x−z)^{-1}]=z/(x²−z²).
This is smooth, tends to zero as O(x^−2), has derivative O(x^−3), but f_z(0)=−1/z, so it is not itself admissible. For any z,w∈H the difference f_z−(w/z)f_w is admissible. In fact compact tests suffice: multiply by a smooth cutoff χ(x/R), equal to 1 near 0. The drift integrand B(x) times its derivative is uniformly bounded (also for the cutoff derivative because B=O(x³), f_z=O(x^−2) and χ′/R=O(R^−1) on R≤|x|≤2R), and converges pointwise. The second derivatives of these cutoffs are uniformly bounded and converge pointwise to the uncut function, so their divided differences are uniformly bounded; dominated convergence on μ and μ² proves the uncut identity. Complex tests are allowed by real/imaginary parts.

Although f_z itself is not an allowed zero-value test, L_μ(f_z) is well defined by its bounded drift integrand and bounded second derivative. Direct calculation gives
    L_μ(f_z)= d/dz [βG(z)²/4+B(z)G(z)−λ z²] =: F′(z).        (7)
For detail, the single (not evenized) resolvent has derivative −(x−z)^−2. The drift contribution is B(x)/(x−z)^2. Polynomial division gives
    B(x)/(x−z)^2=−λ x−2λ z + B′(z)/(x−z)+B(z)/(x−z)^2.
The unbounded odd term −λ x cancels pointwise on evenization, so no first moment is needed. Symmetry gives the other terms after integration as −2λz+B′G+BG′. The double divided difference of the single resolvent derivative is
    1/[(x−z)^2(y−z)] + 1/[(x−z)(y−z)^2],
including the diagonal. For the reflected resolvent, reflect both variables in the symmetric measure, observing the sign from differentiation cancels that in x−y; the same value results. The contribution is βG′G/2. This proves (7).

By the difference tests, F′(z)−(w/z)F′(w)=0. Thus F′(z)=c/z for some constant c and
    βG²/4+B G−λz²=c log(−iz)+J.                             (8)
Use the analytic log real on −i(iy)=y>0. Since F(iy) is real for positive y, c,J are real. In particular retaining the birth boundary term in the weak equation leads to a log, not just the constant in source (7.5).

Put w=−z². This maps H conformally onto Ω=C\(−∞,0], with √w=−iz on the principal branch. Completing the square in (8) yields
    (B(z)+βG(z)/2)^2=−Q(w), Q(w)=P(w)−k log w−βJ, k=βc/2,   (9)
with P as in the theorem. For w>0, z=i√w, the left side is negative real (B and G strictly positive imaginary). In particular Q(w)>0 on positive w, and its analytic square root
    S(w)= [B(i√w)+βG(i√w)/2]/i
on Ω has S(w)>0 on w>0. All zeros of Q within Ω must have even multiplicity. Since Q(w)→−∞ as w↓0 if k<0, one has k≥0.

## 2. Zero-current classification

If k=0, Q=P−βJ is a real cubic. A nonreal root would require its conjugate, both in Ω, and both of even multiplicity, impossible for degree three. A positive real root is impossible by Q>0, so all three roots are nonpositive reals. Write
    Q(w)=λ²(w+a_1)(w+a_2)(w+a_3), 0≤a_1≤a_2≤a_3.
The unique analytic square root positive on the positive real axis is λ times the product of the three principal roots √(w+a_j) on Ω. On the lower bank w=−x²−i0 for x>0, each root with x²>a_j contributes a negative imaginary factor. Consequently Re S is strictly negative if a_2<x²<a_3. But G=(2/β)(iS(−z²)−B(z)) has positive imaginary part in H and continuous limiting values for real x away from finitely many roots, so this interval must be empty: a_2=a_3=b. Since Q′ vanishes at −b and at −(b+2a_1)/3 and b≥a_1, −b is the more negative root of
    P′(w)=3λ²w²+2λw+1/4+βλ.
Its discriminant is λ²(1−12βλ). Thus k=0 is possible only for 12βλ≤1, with b=(2+√(1−12βλ))/(6λ) and a_1=a=(1−√(1−12βλ))/(3λ) from the w² coefficient. These are both positive and a≤b. Conversely they match every nonconstant coefficient of P (choose J for the constant); Q has the required form, and define G by (9) with this square root. Its real boundary values have Im G≥0, and G(z)=−1/z+O(|z|^−3) uniformly at infinity in H, by the expansion in Section 4 below with k=0. It is continuous up to the real boundary. The harmonic minimum principle on growing upper half-disks proves Im G≥0, strictly positive by nonconstancy. The Herglotz argument of Section 4 gives that G is the probability Stieltjes transform and its density is (2). This algebraic phase is exactly the source's no-current density. Equation (1) is verified in Section 5.

## 3. Positive-current root count and unique flux parameter

Suppose k>0. For any real J, Q(w)=P(w)−k log w−βJ has exactly four zeros in Ω counted with multiplicity. Here is the argument principle in detail. It is nonzero at sufficiently small |w| because Re Q=−k log|w|+O(1)→+∞ uniformly in the slit domain, and at sufficiently large |w| by Q∼λ²w³ uniformly (log has imaginary part bounded by π). On the upper bank at w=−t+i0, Im Q=−kπ; on the lower bank Im Q=kπ, so neither has a zero. On a large annular sector δ≤|w|≤R with arguments −π+ε to π−ε, apply the argument principle and let ε↓0, then R→∞ and δ→0. Uniform nonvanishing on the finite banks follows from the continuous boundary values and their constant nonzero imaginary parts. The positively oriented outer arc runs from the lower bank to the upper one and contributes an argument change tending to 6π, by the leading cubic and uniform relative convergence. On the upper bank, oriented from −R to −δ, Q runs in the strict lower half-plane, starting near a negative real number and ending near a positive real number; its continuous principal argument thus changes by a quantity tending to +π irrespective of its real-part oscillations. The inner arc contributes a quantity tending to zero, since Q is asymptotically positive real there. On the lower bank oriented from −δ to −R, the analogous upper-half-plane argument change tends to +π. The total winding tends to four. The integer count is therefore four, all zeros included by the zero-free small/large regions. This holds for any J, without assuming that Q has a square root.

For a stationary probability, Q>0 on the positive real ray, and symmetry Q(conj w)=conj Q(w) shows that zeros come in conjugate pairs in Ω. All must be even. The four zeros therefore comprise exactly one nonreal conjugate pair w_0,conj w_0 of order two. At w_0, Q′=0 implies
    3λ²w_0³+2λw_0²+(1/4+βλ)w_0=k.                           (10)
The real cubic in (10) has a unique positive root r because its left side is zero at 0, strictly increasing for r≥0 and tends to infinity. The other two roots must be w_0 and conj w_0; Vieta gives precisely u,v,k as in theorem. More explicitly, u=−1/(3λ)−r/2, u²+v²=(1/4+βλ)/(3λ²)−2ru, hence v²=(12βλ+27λ²r²+12λr−1)/(36λ²), and k=3λ²r(u²+v²). Since J is real, Q(w_0)=0 imposes
    Im[P(w_0)−k log w_0]=0.
Use Im P(w_0)=v[λ²(3u²−v²)+2λu+1/4+βλ]=v(12βλ−6λr−1)/18. This is exactly equation (3). Its right side k arg w_0 is strictly positive. If 12βλ≤1 the left side is strictly negative, so no positive-current solution is possible.

Now assume 12βλ>1. For every r≥0, v>0 and w_0 stays strictly in the upper half-plane; k(r) is strictly increasing to infinity. Define
    H(k)= Im[P(w_0(k))−k log w_0(k)].
The critical-point identity P′(w_0)=k/w_0 cancels all derivatives of w_0 in H′, giving H′(k)=−arg w_0(k)<0. At r=0, k=0, v=√(12βλ−1)/(6λ)>0 and H(0)=v(12βλ−1)/18>0. At r=(12βλ−1)/(6λ), the first term in (3) vanishes so H<0. Continuity and strict monotonicity yield exactly one positive k and r as claimed. Let J be as stated; then Q(w_0)=Q′(w_0)=0, likewise at the conjugate, so by the root count these are exactly the four zeros, each order two.

We must also check Q positive on w>0 for this chosen J. On that ray Q′(w)=P′(w)−k/w changes sign only at r (the unique positive root of wP′(w)=k). Therefore Q has its global minimum there. For this check along the parameter family k≥0, set w_0=w_0(k), r=r(k), and use J(k)=Re[P(w_0)−k log w_0]/β whether or not H(k)=0. The difference
    D(k)= P(r)−k log r−Re[P(w_0)−k log w_0]
has derivative for k>0 equal to log(|w_0|/r), since both critical-point derivatives cancel. By Vieta |w_0|²=r²+2r/(3λ)+(1/4+βλ)/(3λ²)>r², so D′>0. As k↓0, r→0 and k log r→0 (k/r has positive finite limit), while Re P(w_0(0))=−(36βλ+1)/(108λ)<0, by substituting u=−1/(3λ), v²=(12βλ−1)/(36λ²) into P. Thus D(0+)>0 and D(k)>0. At the unique root parameter, Q(r)=D(k)>0. This establishes Q>0 on the whole positive real ray.

## 4. Constructing the probability Stieltjes transform

In the current-carrying case Ω is simply connected and all zeros of Q there are even. In detail, dividing by (w−w_0)^2(w−conj w_0)^2 yields a nowhere-zero holomorphic function on Ω; it admits a holomorphic logarithm, and multiplying the exponential of half that logarithm by (w−w_0)(w−conj w_0) gives an analytic square root. Choose its global sign so that S(w)>0 on w>0. This is possible because Q>0 there; S obeys S(conj w)=conj S(w) by identity on the positive ray. Define
    G(z)=(2/β)[i S(−z²)−B(z)].
It is analytic in H, satisfies (8), and is reflection-symmetric as needed.

At large |w| uniformly in Ω, the square root with this sign has the expansion
    S(w)=λ w^{3/2} + (1/2)w^{1/2} + (β/2)w^{−1/2}
       + O((1+log|w|)|w|^{−3/2}).
Indeed P has coefficients λ², λ, and 1/4+βλ, and taking the binomial square root of Q/(λ²w³) gives these terms; the ratio S/(λw^{3/2}) is in disjoint neighborhoods of ±1 for large |w| and equals the positive choice on the positive real ray, so by connectedness of the slit exterior it is the positive choice throughout. With √w=−iz, this implies
    G(z)=−1/z+O((1+log|z|)/|z|³)
uniformly in H as |z|→∞.

For real x>0, w=−x²−i0 is on the lower bank where Im Q=πk>0. Q has no zero there and analytically continues through a small disk around each bank point (continuing the logarithm across that bank locally). Thus S has continuous boundary values there. At large x, S∼iλx³ and, since 2 Re S Im S=πk>0, both its imaginary and real parts are positive. Along the connected lower bank neither part can vanish because their product is fixed positive, so both remain positive everywhere. By conjugation Re S also positive on the upper bank, which corresponds to x<0. Consequently Im G(x+i0)=(2/β)Re S(−x²−i0)>0 for x≠0.

Near w=0, Q=−k log w+O(1) has real part tending to +∞ uniformly and bounded imaginary part. The square root S is asymptotic to the positive square root of (−k log|w|) uniformly in Ω as w→0; the small slit punctured disk is connected and sign positive on its positive ray. Hence Im G(z)>0 for all sufficiently small |z| in H. At infinity |G(z)|→0 uniformly. Apply the harmonic minimum principle to Im G on upper half-annuli between small and arbitrarily large circles. The small arc and real sides have nonnegative boundary values, while the large arc has lower bound −sup|G|→0, so Im G≥0 everywhere. Nonconstant G then has strictly positive imaginary part in H.

For both regimes, G analytic and Herglotz with G(iy)∼−1/(iy) is the Stieltjes transform of a probability measure (Herglotz/Akhiezer theorem, the very characterization in source Thm5.1). Alternatively in the general Herglotz representation, y Im G(iy)→1 forces zero linear coefficient and total representing mass 1 by monotone convergence, and G(iy)→0 eliminates the real additive constant in the finite-measure representation. Reflection symmetry and uniqueness of the Stieltjes transform give symmetric probability μ. At every real x≠0 in the current-carrying case, G has continuous upper-boundary values, locally analytic as explained; Stieltjes inversion on intervals bounded away from 0 gives continuous density, with no singular part there. The only possible atom at 0 vanishes since y Im G(iy)=O(y sqrt(log(1/y)))→0. In the zero-current case the continuous boundary values include all real points, including the finitely many roots, and Stieltjes inversion gives the displayed density with no atoms.

In the current case solving S²=R(x)+iπk and Re S>0 yields precisely the elementary formula (4). As x→0, R(x)=2k log(1/|x|)+O(1), giving the first asymptotic in (5). At x→+∞, Im S∼λx³, and 2 Re S Im S=πk gives the second asymptotic. Symmetry extends both. In particular ρ∈L²(R), is smooth away from zero, has a finite first moment, and gives uniform bound on the drift integrability for the test class. The zero-current density (2) is also in L².

## 5. Verifying the stationary equation and exact current

Let Kρ(x)=PV∫ρ(y)/(x−y)dy denote the Hilbert transform with unnormalized kernel. The L² boundedness of this classical transform and convergence of its symmetric ε-truncations in L² hold for ρ∈L²; the usual normalization by π only changes the bound. Away from 0 the density in (4) is smooth, with integrable tails; its pointwise PV transform exists there and agrees with the real boundary resolvent by the Sokhotski–Plemelj relation Re G(x+i0)=−Kρ(x). For (2) the same holds almost everywhere, excluding endpoints. This relation can also be seen directly by the symmetric cancellation of the local smooth density in the real part of G and passage to the limit in the tails.

From (8), for x≠0, Im log(−i(x+i0))=−(π/2)sign x, while B(x), x² and J are real. Hence
    (B(x)+(β/2)Re G(x+i0)) πρ(x) = −(cπ/2) sign x.
This is (6) with c/2=k/β, including zero current for k=0.

For any compactly supported smooth f, the divided difference in (1) is uniformly bounded, and excluding |x−y|≤ε makes its double integral exactly
    2 ∫ f′(x) ρ(x) ∫_{|x−y|>ε} ρ(y)/(x−y) dy dx
by interchanging x,y. Let ε↓0: the left integral converges by dominated convergence (μ has density, so diagonal has μ² mass zero); on the right convergence follows in L² since f′ bounded and ρ∈L². Therefore (1) equals
    ∫ f′(x) ρ(x)[−B(x)+(β/2)Kρ(x)] dx
       = (k/β) ∫ f′(x) sign(x) dx
       = −(2k/β) f(0).
For f(0)=0 it is zero as required. This also verifies the full source test class with bounded f″ and x³f′ bounded, as then the divided difference is globally bounded and f′ is bounded; f tends to 0 at infinities and f′ integrable, so the last identity still holds. For any larger smooth source test f with x³f′ bounded, the right pairing is well defined by L² convergence (f′ bounded and ρ∈L²), and cutoff approximation χ(x/R)f yields the same value: the drift integrand converges in L¹(μ) because f(x)→0 and in fact |f(x)|≤C/(2x²) at large x by integrating f′ from infinity, while f′ cutoff converges boundedly in L²(ρ²dx). If the double divided difference is absolutely integrable, its symmetric truncations converge to that integral; otherwise the just-described cutoff/PV value is its natural weak interpretation. The exact source stationary weak equation is thus fulfilled with compact tests and the ordinary bounded-derivative test class.

Necessity used all symmetric probabilities, not just densities or moments: compact-test stationarity yielded (8), the zero-count and positivity classified all solutions of (9), and the analytic square root positive on w>0 is unique. The construction and verification above therefore prove the stated uniqueness and existence of the symmetric weak stationary probability.

## Prior scope and diagnostics

Actual source PDF Section 7 p18 sign reversal, p19 Eq7.3 and open uniqueness, Eq7.4, p21 stationary density question and expected divergence read directly, source C0 definition p27/Section9.1. Classical no-current formulas Eqs7.6–7.9 and Brézin–Itzykson–Parisi–Zuber antecedent credited. The distinct result is the positive-current stationary probability formula in the actual weak restart equation, uniquely selected by the logarithmic discriminant's conjugate double zero, not the source's no-current polynomial computation. Herglotz, Hilbert transform and argument principle classical. Targeted Allez–Dumaz arXiv1404.5265, quartic restart, reinsertion, stationary flux and logarithmic-density author/historical/current searches returned source and 2026 Le Doussal cubic followup only; raw WRS/AIRR title/source/variant queries returned no direct matches. Existing repo source prior cleared in the parallel cubic Conjecture4.2 work; this is a distinct Section7 result. See diagnostic check.py for numerical root/normalization, not used as proof. Independent cold audit requested.
