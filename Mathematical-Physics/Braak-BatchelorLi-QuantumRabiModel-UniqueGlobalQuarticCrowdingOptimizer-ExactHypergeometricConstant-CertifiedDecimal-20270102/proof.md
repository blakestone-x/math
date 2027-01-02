# The unique global quartic crowding optimizer: exact hypergeometric constant and certified decimal enclosure

2 January 2027.

## Abstract

The global leading coefficient of the maximum number of same-parity quantum Rabi levels in an arbitrary real unit energy window was reduced in [Q27] to the attained maximum of the two-parameter quartic action increment introduced by Batchelor and Li. We now solve this remaining finite-dimensional optimization exactly. The unique maximizing window starts at the bottom of a nonzero quartic double well. Its scaled parameters are λ_*=2r_* and ξ_*=−r_*², where r_* is the unique critical point in (0,1) of a strictly concave explicit hypergeometric function satisfying the second-order equation (1−r²)J″+3J/4=0. We give an entirely analytic uniqueness proof using a semicircle-convolution identity and a monotone moment that rules out all interior-energy candidates. An independent standard-library rational certificate gives

    0.6522294 < r_* < 0.6522297,
    0.985084100 < C_* < 0.985084104.

Thus the sharp all-real asymptotic spectral count coefficient is no longer an unresolved variational constant, and the full maximizing detuning and window-center crossover parameters are uniquely specified. The global maximum has bounded additive remainder C_*√g+O(1), and every sequence within bounded count loss has the exact two parameter rates O(g^-1/4) in r and O(g^-1/2) in its own lower-well energy offset. The local quartic counting law and its universal action function are the exact antecedents of Batchelor–Li, not newly claimed here.

## 1. Source and statement

Batchelor–Li [BL26, §6, Eqs. (80)–(83)] introduce

    U_λ(y)=y⁴/16−λy²/4,
    I_λ(ξ)=∫_0^∞ √(2(ξ−U_λ(y))_+)dy,
    F_λ(a,b)=[I_λ(b)−I_λ(a)]/π.

Their quantum asymptotic holds uniformly for bounded λ and compact energy windows, with count √g F_λ(a,b)+O(1). The companion [Q27] establishes the global leading law for all real unit windows by proving escape compactness and taking the exact supremum. Its constant is

    C_* = max_{λ,ξ∈R} F_λ(ξ,ξ+1),                    (1)

and its maximizing set is known already to be nonempty and compact; every asymptotically maximizing actual Rabi sequence has scaled parameters approaching this set. We import [Q27, Theorem 1] for the quantum conclusion. The present note solves exactly the variational problem (1), independently as a scalar integral problem, and derives its consequences.

Define the following real function on 0≤r<1:

    J(E,r)=∫_0^∞ t^(-1/2) √((E−(t−r)²)_+) dt,        (2)
    Y(r)=J(1,r).

Theorem 1. There exists exactly one global maximizing pair in (1). It is

    λ_*=2r_*,     ξ_*=−r_*²,                           (3)
    C_*=(√2/π)Y(r_*),

where r_* is the unique critical point of Y in (0,1). This function is the unique solution there of

    (1−r²)Y″+(3/4)Y=0,                                (4)
    Y(0)=(1/2)B(1/4,3/2),
    Y′(0)=(1/2)B(3/4,1/2).

Equivalently, using the ordinary hypergeometric series,

    Y(r)=A ₂F₁(−3/4,1/4;1/2;r²)
                  +B r ₂F₁(−1/4,3/4;3/2;r²),

where A and B are the two positive beta values in (4). The zero of the derivative is unique and specifies the exact constant without any numerical optimization or multidimensional supremum.

The exact rational enclosure is

    0.6522294 < r_* < 0.6522297,
    0.985084100 < C_* < 0.985084104.                   (5)

Thus λ_*=2r_* is approximately 1.30446 and ξ_*=−r_*² approximately −0.42540. Decimal enclosures (5), not merely numerical fits, follow from the explicitly supplied rational certificate and its analytic quadrature error bounds.

Corollary 2. In the physical Rabi notation, the maximum count over all real unit windows of either parity is asymptotic to C_*√g, by [Q27]. A sequence of actual detunings and interval left endpoints is asymptotically maximizing if and only if

    (2g²−|Δ_g|)/g → 2r_*,
    E_g+|Δ_g|+1/2 → −r_*².                             (6)

In particular its left endpoint asymptotically equals the bottom of the limiting quartic lower well in barrier-relative energy. The bounded-order remainder and quantitative maximizing-sequence rates are given in §6.1; no finite-g uniqueness of a maximizing detuning is claimed. The separate original Braak problem, involving only nonnegative shifted pole intervals, has logarithmic rather than square-root maximal crowding.

## 2. Exact integral change and regularity

Put r=λ/2, c=ξ+r² and t=y²/4. Then U_λ(y)=t²−λt=(t−r)²−r² and dy=t^-1/2 dt. Consequently

    I_λ(ξ)=√2 J(c,r),
    π F_λ(ξ,ξ+1)=√2[J(c+1,r)−J(c,r)].                 (7)

Whenever r>0 the quadratic (t−r)² on t≥0 has minimum zero. Thus J(E,r)=0 for E≤0, and it is strictly increasing in E>0. For r≤0 the corresponding quartic potential U_λ on y≥0 has its minimum zero at y=0; we will directly handle that regime below.

For fixed r>0, the energy E=r² is the sole endpoint singularity in the derivative J_E away from the minimum E=0. On each open region

    0<E<r²            or           E>r²

the function J is smooth jointly in E,r. On the lower region substitute t=r+√E cosθ, 0≤θ≤π, so t stays positive, and the weight and moving square root reduce to smooth compact angular integrals locally in parameters. On the upper region set a=√E−r>0, b=√E+r>0 and t=b sin²θ, 0≤θ≤π/2. Then the square root is √((b−t)(t+a)), and all potentially singular factors t^-1/2 and (b−t)^1/2 are explicitly removed by the substitution; the resulting integrands are smooth locally in E,r (a>0,b>0). This upper-region argument also works when r=0 or r slightly negative with |r|<√E, so it justifies both initial values and derivatives at r=0 later.

The first derivative formulas on these open regions are

    A(E,r):=J_E(E,r)
             =(1/2)∫_{t>0,(t−r)²<E}
                       t^(-1/2)/√(E−(t−r)²) dt,       (8)
    B(E,r):=J_r(E,r)
             =∫_{t>0,(t−r)²<E}
                     (t−r)t^(-1/2)/√(E−(t−r)²) dt.   (9)

Each integral is finite there. The formulas can be obtained by differentiating the original square-root kernel in distributions, whose first derivatives are the locally integrable positive-part inverse square roots, and restricting to the smooth regions above. Equivalently one may justify the moving endpoints with the changes already given. In particular no differentiability *at* E=r² is asserted.

We need two exact derivative identities on these smooth regions:

    J_{rr}=4E J_{EE},                                   (10)
    E J_E+(r/2) J_r=(3/4)J.                            (11)

Homogeneity (J(E,r)=E^{3/4}J(1,r/√E)), directly by t=√E z, proves (11) for E>0. For a rigorous proof of (10), write

    J(E,r)=∫_{−√E}^{√E} √(E−x²) f(r+x) dx,
    f(t)=t_+^(-1/2)

where f is defined as zero for t≤0 and as t^-1/2 for t>0, a locally integrable function. First take f smooth, and set a=√E. Then

    J_E=(1/2)∫_{−1}^1 f(r+ay)/√(1−y²) dy,
    J_{EE}=(1/(4a))∫_{−1}^1 y f′(r+ay)/√(1−y²)dy,
    J_{rr}=a²∫_{−1}^1√(1−y²) f″(r+ay)dy.

Integrating by parts in the last expression (the square root vanishes at the endpoints), its value is a∫ y f′(r+ay)/√(1−y²)dy, exactly 4E J_{EE}. For the actual locally integrable f, approximate by smooth convolutions on compact sets. The semicircle convolution is locally continuous as a distribution in (E,r), E>0; on every compact set all x arguments are bounded. The smooth approximations converge distributionally, hence so do both sides of the distributional identity (10), including multiplication by smooth E. On the open smooth regions the pointwise equality follows. This avoids second differentiation of an improper turning-point integrand.

## 3. Energy placement and derivative signs

We first locate where any maximum of (7) can occur.

### 3.1 Exclusion of λ≤0

For λ≤0, U_λ(y)=a y²+b y⁴ with a=−λ/4≥0 and b=1/16>0. Its minimum is zero and it increases strictly for y>0. For ξ>0 let y0 be the turning radius. By direct differentiation of the action and substitution y=y0 x,

    I_λ′(ξ)=∫_0^1
       [2(a(1−x²)+b y0²(1−x⁴))]^(-1/2) dx.

This derivative is positive and strictly decreasing as ξ increases, since y0 strictly increases and b>0. It is locally integrable up to ξ=0, as follows from the action's local absolute continuity or the displayed formula. It follows that the maximal action increment over a unit energy window occurs at ξ=0: for ξ>0 use the decreasing derivative, while for ξ<0 the lower endpoint action is zero and shifting the window to zero increases its upper action. Furthermore I_λ(1)≤I_0(1) pointwise from U_λ≥U_0. Thus for every λ≤0 the coefficient is at most F_0(0,1).

This bound is not globally optimal. By (7), the candidate c=0 with r=λ/2>0 has increment √2 J(1,r)/π. At r=0, (9) gives

    J_r(1,0)=∫_0^1 t^(1/2)/√(1−t²) dt>0.

Regularity near r=0,E=1 was established in §2. Therefore J(1,r)>J(1,0) for sufficiently small positive r. It follows that every global maximizing pair has r>0.

### 3.2 The allowed energy increment must straddle the barrier

Fix r>0. If c<0, its lower action J(c,r) vanishes. If c+1≤0 the increment is zero (not global maximum); otherwise increasing c up to zero strictly increases the upper action. Hence every maximizing pair has c≥0.

The density A(E,r) in (8) is strictly increasing for 0<E<r². Indeed the substitution t=r+√E cosθ gives

    A(E,r)=(1/2)∫_0^π (r+√E cosθ)^(-1/2)dθ.

Pair θ and π−θ. Since t↦t^-1/2 is strictly convex on t>0, their paired sum strictly increases with √E for every cosθ≠0, as seen by differentiating the two shifted values or comparing their convex slopes. Thus integrated A strictly increases. Its finite right-hand limit at E=0 is π/(2√r).

For E>r², substituting t=b sin²θ into (8), with a=√E−r>0 and b=√E+r, yields exactly

    A(E,r)=∫_0^{π/2}(a+b sin²θ)^(-1/2) dθ.

Both a,b strictly increase with E at fixed r, hence A strictly decreases on this region.

The density diverges logarithmically on both sides as E→r². For the upper formula, the part with θ small is comparable to ∫ dθ/√(a+C θ²)→∞. For the lower formula pair near θ=π, where r+√E cosθ is comparable to (r−√E)+C(π−θ)², giving the same divergence. The singularity is integrable in E; for example these same local comparisons give an O(1+log(1/|E−r²|)) upper bound on either side, while away from that angular endpoint the integrand remains bounded. The action is continuous across the barrier by bounded support and dominated convergence applied to its original defining square-root integral. Thus action increments are integrals of A on intervals across the barrier as well, by integrating on each side and using continuity at the join. The same is valid at E=0 with its finite one-sided density.

Consequently no maximizing unit interval [c,c+1] can lie wholly below or wholly above the barrier. If 0≤c<c+1<r², a small rightward shift increases the action increment by strict increase of A (including c=0 by its right derivative). If c>r², a small leftward shift increases it by strict decrease of A. If c+1=r², the gain from moving the upper endpoint just past the logarithmic singularity dominates the finite-density loss near c; indeed the average of A in a shrinking interval just beyond the barrier tends to infinity. If c=r², moving the lower endpoint left similarly gains more than it loses at the upper endpoint. These arguments justify strict exclusion of endpoints exactly at the barrier, without differentiating at the singularity. Hence any maximizing pair has

    c≥0,      c<r²<c+1.                               (12)

At a maximizer with c>0, both J(c,r) and J(c+1,r) are therefore smooth functions of both variables, and the first-order optimality conditions are

    A(c+1,r)=A(c,r),        B(c+1,r)=B(c,r).           (13)

We will now show this is impossible.

## 4. Monotone moment excludes all interior-energy stationary optimizers

For fixed r>0 define on the smooth E regions

    M(E,r)=r A(E,r)+(1/2)B(E,r)
          =(1/2)∫_{t>0,(t−r)²<E}
                t^(1/2)/√(E−(t−r)²) dt.               (14)

The exact last identity follows immediately from (8),(9). This moment has a finite continuous extension across the barrier E=r², even though A and B separately diverge. We verify the needed continuity rather than cancel divergent derivatives formally.

Near E=r²>0 the positive upper root b=r+√E stays bounded away from zero and converges to 2r. If E<r², let a=r−√E>0 and the inverse-square-root denominator be √((t−a)(b−t)). On t≤ε small (a≤t), with b−t uniformly bounded below, the absolute integral is at most

    C∫_a^ε √(t/(t−a)) dt
       ≤ C[ε+√(aε)] ≤ C′ε

when a≤ε; for a>ε it is zero there. The inequality uses √(1+a/(t−a))≤1+√(a/(t−a)). If E>r², the lower root is −a where a=√E−r>0; on t≤ε the integrand has t^(1/2)/√(t+a)≤1 and b−t bounded below, so its integral is again O(ε). At the positive upper root t=b, the inverse-square-root singularity is uniformly integrable: for t near b, all other factors stay bounded above and below by positive constants, so a cap of width ε has integral O(√ε) uniformly. On the remaining compact interior the integrand converges uniformly to its barrier expression. These two tail bounds and dominated convergence prove continuity in E across r² at fixed r.

Let P=J_{EE}, Q=J_{Er}. Differentiating (11) in r and using (10) gives

    E Q+(r/2)(4E P)=B/4,

hence

    Q=B/(4E)−2rP.

Combining this with (14) yields the exact identity on both smooth regions

    ∂_E M = r P+(1/2)Q = B/(8E).                     (15)

We now verify the sign pattern necessary for applying it.

For E<r², pair t=r+x and t=r−x for 0<x<√E in (9). The denominator is the same at both, while t^-1/2 strictly decreases in t. The weighted factor x is positive on one and negative on the other; their sum is strictly negative. Thus

    B(E,r)<0                    (0<E<r²).            (16)

For E>r², at any zero of B the derivative of B in E is strictly positive. To prove this, differentiate (11) in E,

    E P+(r/2)Q=−A/4.

At B=0, insert Q=−2rP to obtain

    (E−r²)P=−A/4,    ∂_E B=Q=r A/[2(E−r²)]>0,       (17)

since A>0,r>0,E>r². Therefore B can cross zero only from negative to positive in this upper region. More precisely, if at some E_1>r² one has B(E_1,r)<0, then B(E,r)<0 for every r²<E≤E_1: a positive or zero value beforehand would, by local positivity of the derivative at any zero and continuity, require a later first crossing into negative values with a nonpositive derivative, contradicting (17). This argument uses smoothness only at E>r².

Suppose now the stationary conditions (13) held at c>0 satisfying (12). The equality of B and (16) gives B(c+1,r)<0. Thus B remains negative for every upper-side intermediate energy by (17), while it is negative over every lower-side intermediate energy by (16). From (15), M strictly decreases on [c,r²) and on (r²,c+1]. By the proven continuity at the barrier, it follows strictly that

    M(c+1,r)<M(c,r).

But (13) and the first identity of (14) assert equality of these moments, a contradiction. Thus no such interior-energy stationary maximizing pair exists. Our proof does not require A or B to be finite at the barrier itself, does not differentiate their cancellation there, and applies only to the two separate smooth intervals before passing by continuity.

Together with §3, every global maximum is necessarily at

    c=0,       0<r<1.

At c=0 the lower action is zero and the objective reduces to J(1,r). The remaining problem is strictly concave, as seen next.

## 5. Exact ODE and uniqueness of the optimizer

Use again the Euler derivatives of (11) on E>r²:

    E P+(r/2)Q=−A/4,
    E Q+2rE P=B/4.

Solving these for P gives

    (E−r²)P=−A/4−rB/(8E).

At E=1 and 0<r<1, apply (10),(11) to obtain the exact ODE

    Y″(r)=4P
          =−[A(1,r)+rB(1,r)/2]/(1−r²)
          =−(3/4)Y(r)/(1−r²).

As Y>0, this shows strict concavity on (0,1). Since a global maximum is already known to exist and we proved that *every* global maximum has c=0 and lies strictly in 0<r<1, its derivative vanishes at an interior point. Strict concavity proves there can be only one such point. It follows that r_* is unique, and by (7) it specifies the unique maximizing (λ,ξ)=(2r_*,−r_*²).

At r=0 the value and derivative are explicitly

    Y(0)=∫_0^1 t^(-1/2)√(1−t²) dt
                  =(1/2)B(1/4,3/2),

    Y′(0)=∫_0^1 t^(1/2)/√(1−t²) dt
                  =(1/2)B(3/4,1/2);

substitute t² for the beta integrals. They are positive and finite. The ODE with these initial data has a unique analytic solution on |r|<1, which agrees with the integral by uniqueness. Writing the even and odd solutions via the substitution z=r² yields precisely

    Y(r)=A ₂F₁(−3/4,1/4;1/2;r²)
          +B r ₂F₁(−1/4,3/4;3/2;r²).

For completeness, the even solution G(z) satisfies z(1−z)G″+(1−z)G′/2+3G/16=0, the Gauss equation with a=−3/4,b=1/4,c=1/2. The odd solution after removing its r factor satisfies the same form except the derivative coefficient is 3(1−z)/2, with a=−1/4,b=3/4,c=3/2. This gives the exact closed representation. No external statement about zeros of hypergeometric functions is needed, since strict concavity already proves the unique optimization root.

Finally apply the global maximizing sequence equivalence in [Q27, Theorem 1], whose compact maximizing set is now the singleton (3). This yields exact spectral consequence (6), and the constant in that theorem is C_* from (3).

## 6. Exact rational certificate and numerical enclosure

The uniqueness conclusion is entirely analytic. A reproducible standard-library Python certificate is supplied separately as verify_optimizer.py. It uses only integer arithmetic, rational Fractions, and exact integer square roots for all assertions. Float conversion is used only to print the final rational intervals after all checks. We explain the rigorous input and tail bounds so the code is independently auditable.

First transform the two beta values into integrals of smooth functions on [0,1]:

    A=4∫_0^1 x² √(4−6x²+4x⁴−x⁶) dx,
    B=4√2∫_0^1 x²/(1+x⁴)^(3/2) dx.

For A substitute t=x_old² in Y(0), then x_old=1−x². For B substitute t=sin θ in Y′(0), use y=tan(θ/2), then y=x². All transformations preserve these exact integrals.

The second derivatives of the two displayed integrands are bounded in absolute value by 400 and 700 respectively; here is an elementary verification. Write P=4−6x²+4x⁴−x⁶=∑_{j=0}^3 (1−x²)^j. Thus on [0,1], 1≤P≤4, |P′|≤12, |P″|≤44. Hence f=√P satisfies |f|≤2, |f′|≤6, |f″|≤22+36=58. Product differentiation gives |(4x²f)″|≤4(4+24+58)=344<400. For the other integrand put Q=1+x⁴∈[1,2]. Its derivatives obey |Q′|≤4, |Q″|≤12; f=Q^-3/2 satisfies |f|≤1, |f′|≤6, |f″|≤60+18=78. Thus |(4√2 x² f)″|≤4√2(2+24+78)<700. The composite midpoint rule with N equal cells has absolute error at most M/(24N²) if the second derivative is bounded by M, by the Taylor remainder on each centrally symmetric cell. This elementary estimate applies to the smooth transformed integrands, not to the original improper beta integrals.

Use N=100,000 exact rational midpoints x=a/b=(2j+1)/(2N), and common scale S=10^15. The first integrand squared equals

    16a⁴(4b⁶−6a²b⁴+4a⁴b²−a⁶)/b^10.

The second squared equals

    32a⁴ b^8/(a⁴+b⁴)^3.

Each integrand is nonnegative. Its scaled floor is calculated exactly as the integer square root of the floor of S² times this rational square. Adding one supplies an upper bound for each scaled value (including the equality case). Summing and dividing by SN, then enlarging by the midpoint errors 400/(24N²) and 700/(24N²), gives rigorous rational intervals for A,B. The checker performs these operations directly.

Next use the power series Y(r)=∑ a_n r^n of the ODE (4). Its exact recurrence is

    (n+2)(n+1) a_(n+2) = [n(n−1)−3/4] a_n.

The even and odd basis solutions take initial pairs (1,0) and (0,1); linear combination with A,B gives Y. The absolute values of coefficients of either normalized basis are ≤1 by this recurrence: the n=0 and n=1 factors have magnitude less than one, and for n≥2 the factor is positive and less than one. Use the first T=100 terms of either basis at the rational r values in [0.6522294,0.6522297] (all less than one). The value and derivative tails have exact upper bounds

    ∑_{n≥T} r^n = r^T/(1−r),
    ∑_{n≥T} n r^(n−1)
             = r^(T−1)[T/(1−r)+r/(1−r)^2].

Combining with the intervals for A,B by ordinary exact interval arithmetic brackets Y and Y′ at any chosen rational r in this range. The code finds

    Y′(0.6522294)>0,
    Y′(0.6522297)<0

in exact rational interval arithmetic. Strict concavity then brackets the unique root r_* as claimed. At the rational midpoint r0 of this bracket, the lower bound on Y(r0) is a lower bound on the maximum Y(r_*). Concavity gives its tangent upper bound

    Y(r_*) ≤ Y(r0)+|Y′(r0)| |r_*−r0|,

and all factors here are bounded by their rigorous intervals. Multiply the resulting interval for the maximum by √2/π. For √2 use integer square-root bounds at scale 10^15. For π use the exact Machin identity π=16 arctan(1/5)−4 arctan(1/239) and 50 terms of the alternating power series for each arctan, with the next term giving a rigorous rational remainder. The identity follows from the tangent multiple-angle identity with the angles in their principal positive ranges. The checker verifies the final strict rational inequalities

    985084100/10^9 < C_* < 985084104/10^9,

rather than comparing floating-point approximate decimal values.

Observed output of an exact local replay (numbers printed for convenience after the exact assertions) was:

    J0 1.748038367844746 1.7480383711780805
    J1 1.1981402318272585 1.1981402376605927
    Jprime_left 3.737212867324402e-07 3.802060707366779e-07
    Jprime_right -4.831737756869637e-07 -4.7668899199624866e-07
    r_star 0.6522294 0.6522297
    C_star 0.9850841001523867 0.9850841030095334
    PASS exact rational assertions, unique optimizer bracket and C* enclosure.

The exact certified result is (5); the printed narrower approximate interval is not used as an exact rational output. The certificate is a finite error-controlled evaluation of the analytic ODE, not a numerical search for a global extremum.

## 6.1 Sharp bounded remainder of the maximum and quantitative optimizer stability

The exact compactness theorem of [Q27] and the singleton optimizer just established also give a stronger bounded-remainder statement than the first-order asymptotic alone:

    M_s(g):=sup_{Δ,E} #{j:E≤E_j^s(g,Δ)<E+1}
                       = C_*√g+O(1).                 (22)

To see this carefully, [Q27] shows that the global maximum is finite for each g and that its normalized ratio tends to C_*>0. Hence for every sufficiently large g it is attained in some fixed compact set of scaled parameters, uniformly in g and parity: otherwise choose maximizing parameters (or ones within one count of the supremum) with scaled norm tending to infinity along g→∞, contradicting the escape statement of [Q27]. More explicitly, if no such eventual compact set contained *all* parameters coming within one count of the maximum, then for each growing compact radius one could select a parameter outside it at a correspondingly large g; the nonvanishing normalized counts and escape theorem would contradict each other. Integer-valued bounded counts also mean that an actual maximum exists on the unrestricted parameter set. The imported Batchelor–Li compact local estimate now bounds the maximum by C_*√g+O(1) on that fixed compact set, and the exact single maximizing crossover pair attains C_*√g+O(1) from below by the same estimate. This proves (22) uniformly for either parity. No assertion is made about the exact integer correction.

We can further give a precise rate characterization of *every* parameter sequence coming within bounded count loss of this maximum.

Theorem 3. For arbitrary (g,Δ_g,E_g,s_g) with g→∞, define

    r_g=(2g²−|Δ_g|)/(2g),       ξ_g=E_g+|Δ_g|+1/2,
    c_g=ξ_g+r_g².

The actual same-parity number of levels in [E_g,E_g+1) equals C_*√g+O(1) (equivalently it is within O(1) of M_{s_g}(g)) if and only if

    |r_g−r_*|=O(g^-1/4),     |c_g|=O(g^-1/2).          (23)

In particular the two parameter rates are different: near-optimal detuning varies on scale O(g^{3/4}) in the physical parameter, whereas the left endpoint relative to its own limiting lower-well bottom must agree up to O(g^-1/2) in physical energy.

Proof. We show that the scalar objective in (7) has locally the exact defect order

    C_*−F_{2r}(c−r²,c−r²+1)
                       ≍ (r−r_*)²+|c|.               (24)

First, because Y is smooth near r_* with Y′(r_*)=0 and Y″(r_*)<0 by (4), the defect of Y(r) is bounded above and below by positive constants times (r−r_*)² there. It remains to prove that changing c from zero loses a first-order quantity of magnitude |c|, uniformly for r near r_*.

For small negative c the objective is simply J(1+c,r) since J(c,r)=0. Its derivative with respect to c is A(1+c,r)>0 bounded above and below by positive constants in a neighborhood of (c=0,r=r_*), because 1>r_*² and all points there lie in the smooth upper region. Thus its loss compared with J(1,r) is comparable to |c|.

For small positive c the derivative is A(1+c,r)−A(c,r). We prove it is strictly negative at the one-sided boundary using the same moment as before:

    A(1,r_*) < A(0+,r_*).                             (25)

Indeed B(1,r_*)=0 by the critical point condition, and 1>r_*². Equation (17) shows B_E(1,r_*)>0, so B(E,r_*)<0 for E<1 sufficiently close to 1. The no-downward-crossing argument used in §4 implies B(E,r_*)<0 over the entire interval r_*²<E<1; on 0<E<r_*² this sign is (16). Therefore ∂_E M=B/(8E)<0 on the two smooth regions, and continuity through the barrier gives

    M(1,r_*)<M(0+,r_*).

At E↓0 the lower angular substitution in §3 gives A(0+,r_*)=π/(2√r_*), and B(E,r_*)→0 directly from the symmetric integral (its factor |t−r_*|≤√E tends to zero while A remains bounded). Hence M(0+,r_*)=r_* A(0+,r_*), whereas M(1,r_*)=r_* A(1,r_*) because B(1,r_*)=0. Dividing by r_*>0 proves (25). This argument does not require differentiability of M at E=0 or at the barrier; only its one-sided finite limit at zero and the proved continuity through the barrier are used.

The angular formula for A(c,r) when 0<c<r² is jointly continuous down to c=0 (from the right), uniformly on r in a small neighborhood of r_*>0. The upper A(1+c,r) is smooth there. Thus (25) supplies a constant lower bound on the magnitude of the negative derivative A(1+c,r)−A(c,r) for all sufficiently small positive c and nearby r, and its magnitude is also bounded above. Integrating yields the positive-c loss comparable to c. Together with the negative-c argument, multiplying by √2/π as in (7), and the quadratic r defect, we obtain (24).

If the actual counts are within bounded loss of the global maximum, [Q27] first forces the scaled variables to the singleton optimizer, so we are in a neighborhood where (24) holds. The imported local uniform count law says that the count differs from √g times the scalar F by O(1) on any fixed compact. Equation (22) and bounded count loss therefore imply C_*−F=O(g^-1/2). Using (24) gives precisely (23). Conversely (23) places the parameters in that same neighborhood for g large, and gives C_*−F=O(g^-1/2) by the other inequality in (24). The local count law then yields C_*√g+O(1), proving sufficiency. This establishes the exact different two scale rates without assuming a nondegenerate two-dimensional Hessian: the energy variable has a cusp at its lower-well minimum, not a quadratic differentiable defect. ∎

## 7. References and exact scope

[BL26] Murray T. Batchelor and Zi-Min Li, *Spectral rigidity beyond Braak's conjecture in the quantum Rabi model*, arXiv:2611.38075v1 (26 November 2026), https://arxiv.org/html/2611.38075v1 . The local quartic scaling and universal action are Eqs. (80)–(83); Eqs. (85),(86) give the elliptic density for positive reference energy and the explicit λ=0 increment. We credit these exact local ingredients. The new calculation is the unique global variational optimizer over both λ and real energy windows; it does not claim the first quartic local counting law.

[Q27] *The exact global square-root crowding law for the quantum Rabi spectrum*, 2 January 2027, immutable repository source https://github.com/blakestone-x/math/blob/f1d48764cfc8a8a3a5f0e35b949e9f369569e980/Mathematical-Physics/Braak-BatchelorLi-QuantumRabiModel-GlobalAllEnergyCrowding-ExactQuarticVariationalLeadingConstant-20270102/proof.md . Proves that (1) is the exact leading constant for all real energy windows and characterizes optimizing sequences by its compact maximizing set, without solving that finite-dimensional maximization. We use those conclusions exactly and resolve its remaining optimization.

WRS-P006176 v1 (10 December 2026) treats local parity-resolved gaps and a microscopic fixed-index expansion in the bounded quartic scaling rather than the global optimization; see exact scope in [Q27]. Our own earlier local-spacing packet (26 December 2026) is at https://github.com/blakestone-x/math/tree/60fe06b002fc13891444a2e309762eec992dc3ba/Mathematical-Physics/Batchelor-Li-Rabi-Separatrix-Quartic-Local-Spacings-20261226 and expressly excludes uniform fastest crowding; it does not contain the present variational optimizer. The nonnegative shifted-pole logarithmic problem is a separate companion and does not use this quartic maximum.

Independent cold reconstructions of the complete 30,635-byte mathematical proof by the director, prior specialist and discovery specialist each verified the semicircle PDE, barrier density and finite-moment arguments, unique concave optimizer, hypergeometric representation, certified enclosure, bounded-remainder theorem and unequal stability rates. The exact standard-library certificate was replayed independently by the prior specialist and reproduced all strict rational assertions and printed outputs. At 14:18 UTC the scoped dual normalized title/statement search covered 14,045 WRS and 5,393 AIRR records. The closest actual source WRS-P006176 concerns local parity-resolved gaps and fixed-index quartic asymptotics and is credited above; WRS-P003461 concerns Airy variational actions, WRS-P006404 a fixed-center quartic density, and the closest AIRR records concern Bender–Wu strong-coupling radius and Montgomery oscillator critical points, not this unit-window variational optimization. Direct current and explicit Hexagon-domain searches returned no matching unique optimizer, hypergeometric constant, or quantitative optimizer rates. The exact global all-real parent and previous own local-spacing packet are pinned. This is a scoped literature check, not exhaustive universal priority. This includes a sharp bounded remainder for the global maximum and distinct quantitative stability. No first local quartic theorem claim is made.