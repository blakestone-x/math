# Exact inverse realization of simple signed eigenstructures of singular higher-grade Hermitian polynomials, with real symmetric coefficients

Blake Stone — January 2, 2027.

## Abstract

For a singular matrix polynomial of fixed grade and normal rank, we give an explicit criterion for realizing arbitrary common minimal-index lists and any distinct simple prescribed projective eigenvalues, including mixed nonreal conjugate pairs and real eigenvalues with prescribed ordered sign characteristics. With no eigenvalue at infinity the necessary index-sum identity and the elementary bounded inertia walk are also sufficient. The same criterion is sufficient for a real symmetric polynomial, even when nonreal eigenvalue pairs occur. A rational-coefficient realization is available when the prescribed real and imaginary coordinates are rational. An arbitrary real projective chart transfers the criterion to prescribed simple infinity as well. We focus on grade at least three and the singular rank range. We credit Mackey's reported all-grade simple-root inverse characterization in the regular setting and Mackey–Tisseur's reported quadratic inverse structural-data work, rather than claim priority for either. The additional construction here is the simultaneous arbitrary singular minimal-index list, mixed nonreal pairs, exact sign-word realization, and real coefficient control.

## 1. Exact statement and scope

We work over C for the spectral data and write P*(λ) for coefficientwise conjugate transpose. At a real argument this evaluates to the ordinary adjoint. A grade-d Hermitian coefficient polynomial satisfies P*=P. Its right and left minimal-index lists coincide. Our theorem holds for every d≥1 and 1≤r≤n as an explicit realization, but its research scope is the higher-grade singular range d≥3 and r<n, for the prior reasons in §7. The empty rank r=0 has no spectral points and all its n indices zero. No repeated spectral points are asserted.

Let \mathcal E=(e_1,…,e_m) be an arbitrary list of nonnegative integers with m=n−r and a=Σe_i (if r=n this list is empty and a=0). Fix L distinct real numbers α_1<⋯<α_L with ordered crossing signs ε_i∈{−1,+1}. Let β_1,…,β_C be distinct upper-half-plane complex numbers; all 2C nonreal eigenvalues β_j,\bar β_j are prescribed. All specified points are simple, meaning exactly one linear elementary divisor at each point. Prescribe no other finite elementary divisors and no infinity elementary divisors. Also fix integer b, 0≤b≤r, as the prescribed number of positive eigenvalues of P(t) for sufficiently negative real t (zeros from singular directions not counted).

At a simple real root, the sign characteristic is the sign of the first nonzero derivative of the unique crossing eigenvalue: + for a negative-to-positive crossing and − for the reverse. The equivalence of this inertia convention and the usual simple Hermitian sign characteristic is also verified in the singular setting in our preceding [G, §3], using local Hermitian rank-one Schur complement; this is the convention of [H] and [M] for a scalar simple factor.

**Theorem 1 (exact simple inverse criterion).** Such a polynomial of grade d and exact normal rank r with both minimal-index lists \mathcal E exists if and only if

    L+2C+2a=rd;                                   (1)
    0≤b+∑_{i≤j} ε_i≤r for all j=0,…,L;            (2)
    b+∑_{i=1}^L ε_i=b      if d even,
                     =r−b  if d odd.               (3)

Moreover whenever these conditions hold, the polynomial can be chosen with real symmetric coefficients. More precisely, if all α_i and Re β_j, Im β_j lie in a specified field F⊂R, then it can be chosen with coefficients in F. No algebraic extension beyond those root coordinates is required. In particular rational root coordinates give rational symmetric coefficients, and multiplying all coefficients by a common positive denominator then yields integer symmetric coefficients, preserving the roots, signs, normal rank and minimal indices.

For a simple real root, sign is unchanged by a positive constant multiplication of the polynomial. The index sum and all rank conditions are for the specified grade, not an arbitrary degree. In this finite-root case the absence of infinity implies the degree is exactly d when r>0.

A prescribed list of distinct projective points, possibly containing one simple infinity divisor with a prescribed real sign, also has a complete test by changing to a real projective chart with infinity not in that list: see §5. This allows arbitrary simple projective eigenstructures with exact real signs and minimal indices, subject to rank, conjugacy and the stated conditions in the chosen chart. The claim is not for repeated partial multiplicities or multiple simultaneous eigenvalue blocks at one point.

## 2. Necessity

The classical index-sum theorem [IS] for grade-d rank-r polynomials says the total sum of degrees of finite and infinite elementary divisors plus the sums of right and left minimal indices equals rd. Here both lists have sum a and the specified simple finite divisors total L+2C, so (1) is necessary. Hermitian coefficient matrices give conjugate pairs of nonreal elementary divisors because coefficient conjugation and transpose identifies the Smith data across conjugate spectral points. The two lists coincide by the corresponding degree-preserving left/right rational nullspace correspondence.

If there is no infinity divisor, P_d has rank r: its rank equals the number of nonzero local Smith entries of rev_d P at zero with exponent zero. All r entries have no positive exponents. At large real t, the r nonzero eigenvalues of t^{-d}P(t) have the signs of the nonzero eigenvalues of P_d by continuity, while rank cannot exceed r. Therefore the positive inertia at the two ends agrees for even d and sums to r for odd d. Each simple real root changes it exactly by its sign, and it is constant on real intervals free of eigenvalues (normal rank r on all such intervals). The inertia stays between zero and r, proving (2) and (3).

These elementary necessity restrictions are not claimed as new: they are instances of the established inertia/signature relations for Hermitian matrix polynomials, see [M, §3]. The mathematical construction below proves their simultaneous sufficiency with prescribed arbitrary singular minimal indices, all mixed simple eigenvalues, and control of the coefficient field.

## 3. Binary-lane decomposition of the real signs

The following lemma is exactly the earlier lane mechanism from [G, Lemma 3]; we restate and prove it to make this companion self-contained. It depends only on (2)–(3), on L≤rd, and when d is odd on L≡r mod 2. All of these follow here from (1)–(3).

**Lemma 2.** There are r lanes with initial states ±, exactly b initially positive, and an assignment of every real event i to exactly one lane, changing that lane's state from − to + if ε_i=+1 and the reverse if ε_i=−1. Their counts ℓ_j of assigned events can satisfy:
* even d: all counts even, difference between any two at most two, and each ≤d;
* odd d, L≥r: all counts odd, difference at most two, each ≤d;
* odd d, L<r: exactly L lanes with one event each, and r−L inactive lanes with zero events, split equally between the two initial states.

Proof. Start with b positive lanes and r−b negative ones. At each event the prescribed inertia bound ensures at least one lane in the required state; choose such a lane and switch its state. Every individual lane's event signs alternate.

For even d, equality of initial and final positive counts implies odd-count lanes of opposite initial states occur equally often. Pair any two of opposite initial states. They start opposite and end opposite, yet immediately after their first event on either lane they are equal. At an equality time interchange their entire future event assignments. Their future paths now exchange, and each returns to its own initial sign at the end, rather than the opposite. Thus the two counts become even and all event assignments remain legitimate. Repeat until every lane is even.

For odd d final positive count is r−b. The even-count lanes must therefore have equally many positive and negative initial states. If any even lane is active, pair it with an even lane of opposite initial state. Again at their first pair event their states meet equal, and swapping their future assignments makes both odd. Repeat until all remaining even lanes are inactive. Inactive lanes occur in opposite initial-state pairs. If an inactive pair exists and an odd lane has at least three events, let its initial state be s. Retain its first event (s→−s); assign its second event (−s→s) to the inactive lane initially −s, and its third event (s→−s) to the inactive lane initially s. The original lane has state −s after all three events, exactly as before, and all its subsequent events remain valid. The active-lane number rises by two; repeat. Thus either all lanes are odd-active or there are exactly L active lanes of one event each, and the others inactive in opposite pairs. This proves the small-L case completely.

In the all-same-parity cases, if lane A has at least four more events than lane B, restrict the word to their events alone. Every event flips whether their states are equal or opposite. Between two consecutive occurrences of equality in this restricted walk there are exactly two events. They can both be on A, both on B, or one on each. At most two events altogether lie outside these two-event intervals (one before the first equality, one after the last). A count difference at least four implies some interval with both events on A; otherwise every interval contributes nonpositively to the difference and the two endpoints contribute at most two. Reassign both events of such an AA interval to B. At the beginning their states were equal, so these actions are valid; at the end both states return to their original values and all other events are unaffected. The counts change from (x,y) to (x−2,y+2), keeping their parity and strictly decreasing the total sum of squares by 4(x−y)−8>0. Repeat until all counts differ by at most two. As Σℓ_j=L≤rd and the counts have the parity of d, any count above d would be at least d+2 and all others at least d, a contradiction. ∎

This proof does not assume equal spacing of roots or a particular sign order. The even-versus-odd exceptional case is the source of the two-dimensional paired blocks in the next construction.

## 4. Construct the prescribed polynomial over the real coordinate field

Fix F⊂R containing the real eigenvalues and the real and imaginary parts of the upper-half-plane roots. We build an r by r symmetric polynomial S over F, together with a nonnegative degree list u_1,…,u_r of sum a, such that weighting the i-th row and column of S by degree u_i never exceeds d. These row/column degrees will be represented by a dual minimal basis. For ease of notation λ is the variable.

### 4.1. All-even or all-odd lanes

This covers even d, and odd d with L≥r. For lane j of ℓ_j real events, its capacity

    t_j=(d−ℓ_j)/2

is a nonnegative integer by Lemma 2. Its scalar real factor has those assigned L_j=ℓ_j distinct real roots α_i in increasing order. We may allocate any number c_j≤t_j of the prescribed nonreal conjugate pairs to this lane. The total capacity is

    Σ t_j=(rd−L)/2=C+a.

Since (1) guarantees C≤Σt_j, there exist nonnegative integers c_j≤t_j summing C; simply distribute the prescribed pairs sequentially into these capacities. The actual locations are arbitrary and every pair is allocated exactly once. Set

    u_j=t_j−c_j.

These are nonnegative integers and sum a (they need not be balanced). Define

    s_j(λ)=κ_j ∏_{real i assigned to j}(λ−α_i)
                   ∏_{nonreal pair l assigned to j}
                     ((λ−Re β_l)^2+(Im β_l)^2),           (4)

with κ_j equal to +1 or −1 so that the sign as λ→−∞ is the lane's initial sign. Since the real factors have distinct roots and each quadratic factor is strictly positive on R, the signs on the real axis alternate exactly as the lane assignment dictates. An empty product is the appropriate signed constant. The degree is ℓ_j+2c_j, and

    2u_j+deg s_j=d.

Let S=diag(s_1,…,s_r). All finite divisors are exactly the prescribed simple roots because each appears in one scalar factor and every other scalar factor at that point is nonzero. This is true for both real and nonreal roots. On the real axis, the initial positive inertia and sign changes are exactly those prescribed.

### 4.2. Odd grade with fewer real events than rank

Let d=2h+1, L<r. Then r−L is even by (1). Lemma 2 gives L active one-event lanes plus P=(r−L)/2 pairs of inactive lanes with opposite initial states. Each active lane has capacity h for additional nonreal conjugate pairs, and each inactive pair has capacity d. The total capacity is

    L h+P d=(rd−L)/2=C+a.

Distribute the C nonreal conjugate pairs arbitrarily over these capacities, choosing integers c_j≤h for active lanes and c'_l≤d for inactive pairs. Again the sum is C, and choice always possible by sequential allocation.

For each active lane use (4) with its one real root and allocated c_j nonreal pairs, and set u_j=h−c_j, so 2u_j+deg s_j=d. Its sign at −∞ and crossing are correct by construction.

For each inactive pair allocated c' nonreal pairs, put

    g(λ)=i ∏_{l allocated to this pair}(λ−β_l),
    A(λ)=Re_coeff g(λ),   B(λ)=Im_coeff g(λ),
    S_pair(λ)=[[A(λ), B(λ)], [B(λ), −A(λ)]].               (5)

Here Re_coeff and Im_coeff take coefficientwise real and imaginary parts, not real and imaginary parts of the value at a complex parameter. The leading coefficient of g is purely imaginary, hence deg B=c' and deg A≤c'−1 (with the zero polynomial allowed, including c'=0, when A=0 and B=1). The coefficients of both real polynomials A,B lie in F because each β_l has both components in F. We have

    det S_pair=−(A²+B²)=−g \bar g_coeff ,

where \bar g_coeff denotes coefficient conjugation. Its zeros are exactly the allocated distinct conjugate pairs, each simple since the roots of g and \bar g_coeff are disjoint. As a nonzero determinant with a simple zero means precisely one simple elementary divisor at that point, the prescribed pair data is realized. For real t, g(t)≠0, so eigenvalues of the real symmetric S_pair(t) are ±|g(t)|. It has exactly one positive and one negative eigenvalue always, as required for the two inactive lanes' combined inertia.

Put w=d−c', choose the two column-degree weights u,v as floor(w/2), ceil(w/2), nonnegative. The off-diagonal entry degree obeys u+v+deg B=d. For the diagonal entries, if w even, 2max(u,v)=w and the bound is immediate; if w odd, 2max(u,v)=w+1, but deg A≤c'−1, so again the weighted degree is ≤d. This is precisely why the real block can replace the complex off-diagonal g,\bar g without enlarging the grade, even when the column degrees differ. The pair contributes u+v=w=d−c' to their sum.

Take S to be the direct sum of the active scalar factors and these real symmetric paired blocks. The total column-degree sum is

    Σ_j(h−c_j)+Σ_l(d−c'_l)
       =Lh+Pd−C=a.

Each weighted scalar or paired entry obeys the degree restriction, S has all and only the prescribed simple finite eigenvalues, and its inertia path is exactly the desired path. The labels of the two inactive directions do not need individual fixed eigenvector signs at each t; their total inertia is constantly one of each, which is exactly the data prescribed.

### 4.3. Arbitrary singular minimal-index lists by dual minimal bases

In either case S is r by r symmetric over F with det S not identically zero, and a list u_1,…,u_r of nonnegative column degrees of sum a. By De Terán–Dopico–Mackey–Van Dooren [Z, Theorem 6.1], which explicitly works over any field F, there exist dual minimal bases N(λ) of size r by n with row-degree list u and M(λ) of size m by n with row-degree list \mathcal E. Their defining identity is NM^T=0 and their row ranks are full at every evaluation over an algebraic closure. Row degrees are exactly those lists. This constructive equal-sum theorem uses polynomial zigzag matrices and does not require extending F. We use it as an exact established input.

Let U=N^T. The columns admit a square unimodular polynomial completion V over F (standard completion of a minimal basis, e.g. [S, discussion following Theorem 3.5]). Define

    P(λ)=U(λ) S(λ) U(λ)^T
        =V(λ) diag(S(λ),0_m) V(λ)^T.            (6)

Each entry of the outer product has degree bounded by u_i+deg S_ij+u_j, hence ≤d as proved in §§4.1–4.2. Thus P is symmetric of grade d with coefficients in F. Its normal rank is r because U has full column rank, U^T full row rank and S is rationally invertible. Its rational right nullspace is exactly ker N, because P v=0 iff N v=0 by injectivity of U and invertibility of S over F(λ). The rows of M are a dual minimal basis, so M^T is a polynomial basis for that right nullspace of exactly the prescribed minimal indices \mathcal E. The left list equals it by symmetry. This remains true over C: their full-rank-evaluation and row-leading-rank minimal-basis properties are preserved by field extension, as guaranteed by the source theorem and standard minimal-basis characterization. For r=n, a=0 forces every u_i=0, and one may simply take U=I and omit M and the zero block; this is a credited regular limiting case.

The unimodular equivalence (6) gives precisely the finite Smith divisors of S with the additional zero directions. For every real λ, V is an invertible real matrix, so congruence preserves the inertia exactly. Thus the crossing signs and positive initial inertia coincide with those of S. Finally (1) exhausts the index sum for grade d with these prescribed finite roots and arbitrary minimal indices, leaving no infinity divisors. This completes Theorem 1, including exact field realizability. If F=Q, clear denominators with a common positive scalar. No exact polynomial factorization into mixed real irreducibles in F is required beyond the specified root coordinates.

## 5. Simple projective data, with infinity signs

We extend the criterion to any distinct prescribed projective points in the Riemann sphere, invariant under conjugation, with at most one simple real infinity point. We use exactly the infinity sign convention in [M, Definition 1.10]: the crossing sign at μ=0 of the **negative** grade-d reversal −rev_d P(μ)=−μ^d P(1/μ). This is not the sign of the positive reversal, which would be its negative for a simple divisor. In particular grade and chart matter.

Choose a real invertible fractional-linear map

    λ=(A t+B)/(C t+D),    Δ=AD−BC≠0,                (7)

whose t=∞ maps to a real projective point outside the prescribed eigenvalue list. Such a map always exists; for example pick a real finite rational s not among the finitely many prescribed real roots and use λ=s+1/t, which maps t=∞ to s. Define

    Q(t)=(Ct+D)^d P((At+B)/(Ct+D)).

This is an invertible linear degree-d homogeneous change of variables in coefficient space. Rank, projective Smith exponents, and both minimal-index lists are preserved. To see the last property, identify polynomial degree≤J vectors with homogeneous binary vector polynomials of degree J; the invertible substitution gives identical dimensions of all truncated polynomial kernels, which recover the full minimal indices by predictable degree, as in [G] and [MB]. Local Smith invariance is the direct local-chart invertible analytic coordinate change and a nonvanishing homogeneous rescaling. The map preserves real symmetric or Hermitian coefficient structure, and commutes with conjugation of the spectral points. If (7) has coefficients in F, then field F is preserved.

For a finite original real root λ_0, its new finite preimage t_0 is not the vanishing denominator Ct+D. At that point the nonzero scaling and derivative of λ(t) give the transferred sign

    ε_Q(t_0)=sign(Δ) sign((Ct_0+D)^d) ε_P(λ_0).     (8)

For the original infinity root, if present, its finite preimage satisfies Ct_0+D=0, At_0+B≠0. Write Q in the reciprocal coordinate μ=(Ct+D)/(At+B):

    Q(t)=(At+B)^d (rev_d P)(μ(t)).

This derivative μ'(t)=−Δ/(At+B)^2 has opposite sign, whence

    ε_Q(t_0)=sign(Δ) sign((At_0+B)^d) ε_P(∞).       (9)

The two minus signs cancel: μ' has sign −sign(Δ), and the specified infinity sign of −rev_d P is the negative of the positive reversal's crossing sign. If using positive-reversal convention instead, the formula has a leading minus.

For a simple real root these formulas also follow directly from the local analytic Schur scalar of [G, §3]: multiplication by a real scalar nonzero at the root changes its derivative sign by that scalar's sign, and composing with a real local analytic coordinate changes it by the nonzero coordinate derivative sign. There is no ambiguity from the singular zero space. We credit the established more general sign-change and Möbius results in [M], rather than claim a new sign-transfer formula.

All new spectral points are finite because t=∞ maps to a nonspectral point. Sort the transferred real roots and signs by t, leave the transferred nonreal conjugate pairs unordered, and apply Theorem 1 to this affine chart with the prescribed \mathcal E. Thus the original projective data is realizable if and only if (1) holds counting every simple projective point, and there exists an integer 0≤b≤r satisfying (2)–(3) for the transformed real word. If a particular initial inertia in that chart is specified, test that b exactly. If the criterion succeeds, take the real symmetric realization Q and invert the homogeneous Möbius map. Its prescribed projective data and signs are those originally specified by the inverse of (8)–(9). Necessity is the same transfer from any existing P. The criterion is therefore independent of which real nonspectral chart is chosen. A chart with rational coefficients avoids any finite list of roots, so rational coordinate inputs also give a rational realization in the original chart, including infinity.

This handles at most one infinity elementary divisor because the projective points are assumed distinct and each simple. It is not a claim for multiple elementary divisors at infinity, repeated real roots with higher Jordan exponents, or arbitrary coincident spectral blocks.

## 6. Examples and checks

Example 1 (singular mixed spectrum and prescribed nonbalanced indices). Let d=6, n=5, r=2, \mathcal E=(0,0,3), so a=3. Choose four real points −3,−1,2,4 with signs +,+,−,−, b=0, and one nonreal pair 5±2i. Then L+2C+2a=4+2+6=12=rd and the inertia path 0,1,2,1,0 fits [0,2]. Assign one positive and one negative crossing to each lane. Allocate the nonreal pair to the first two-root lane, making u=(1,2). For instance take

    s_1(λ)=−(λ+3)(λ−2)((λ−5)^2+4),
    s_2(λ)=−(λ+1)(λ−4).

An explicit N with row degrees (1,2) is

    N(λ)=[[1,λ,0,0,0],
          [0,1,λ²,0,0]].

Its rational dual minimal basis has rows [λ³,−λ²,1,0,0], [0,0,0,1,0], [0,0,0,0,1], degrees (3,0,0). Formula (6) constructs the required integer symmetric polynomial of grade six, rank two, simple four real and two nonreal eigenvalues, and exactly the desired signs and minimal indices. This is a finite worked example, not an additional theorem.

Example 2 (odd grade inactive pair, mixed degree). Let d=3, n=3,r=2,\mathcal E=(1), a=1. No real roots, b=1, and two prescribed nonreal conjugate pairs, say ±i and 2±i. Then (1) is 0+4+2=6. Use one inactive pair with c'=2, u=0,v=1, and g=i(λ−i)(λ−(2+i)). Its real part has degree≤1 and its imaginary part degree two, so weighting the second diagonal by degree two still gives grade≤3. Use N=[[1,0,0],[0,1,λ]] and S_pair from (5). Formula (6) has rank two and desired minimal index 1, all four nonreal simple finite divisors, no infinity, and positive inertia constantly one. This demonstrates the grade-sensitive real paired-block construction.

## 7. Exact prior attribution

[G] Blake Stone, *Generic complete eigenstructures and sign characteristics of rank-bounded Hermitian matrix polynomials of every grade*, SP-36, immutable 2027-01-02 pin [f0bd2ba18e22936d7ed55df6e1f20b4d397c5156](https://github.com/blakestone-x/math/tree/f0bd2ba18e22936d7ed55df6e1f20b4d397c5156). Its Theorem 2 and Lemma 3 give the ordered real sign-word realization when all finite roots are real, in the generic balanced-index case. The present mixed-spectrum degree allocation, real two-dimensional paired blocks, arbitrary common index lists and projective/field formulation extend that mechanism. It independently proves the singular generic closure list; no new closure claim is made here.

[Z] Fernando De Terán, Froilán M. Dopico, D. Steven Mackey and Paul Van Dooren, *Polynomial zigzag matrices, dual minimal bases, and the realization of completely singular polynomials*, Linear Algebra and its Applications 488 (2016), 460–504. Actual author PDF https://gauss.uc3m.es/fdopico/papers/laa2015.pdf . Section 2 explicitly states the results hold over an arbitrary field F, and Theorem 6.1 gives the constructive equal-row-degree-sum dual minimal bases over F. This is the exact source of the arbitrary minimal-index construction here.

[S] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Generic symmetric matrix polynomials with bounded rank and fixed odd grade*, arXiv:1911.01408 primary https://arxiv.org/pdf/1911.01408 . Theorem 3.5 credits [Z]; the discussion following it recalls unimodular completion. Its §4 gives symmetric inverse spectral constructions in the complex transpose-symmetric setting. We credit these polynomial factorization and realization methods; the exact Hermitian ordered signs, real symmetric mixed spectrum and degree-weight construction are the additional aspects.

[IS] Fernando De Terán, Froilán M. Dopico and D. Steven Mackey, *Spectral equivalence of matrix polynomials and the Index Sum Theorem*, Linear Algebra and its Applications 459 (2014), 264–333, Theorem 6.5. Also De Terán, Dopico and Van Dooren, *Matrix polynomials with completely prescribed eigenstructure*, SIAM Journal on Matrix Analysis and Applications 36 (2015), 302–328, DOI 10.1137/140964138. The latter gives the general unstructured inverse theorem with prescribed elementary divisors and left/right minimal indices. We do not claim that theorem anew; sign restrictions and maintaining real/Hermitian structure are the relevant extra requirements.

[H] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Generic eigenstructures of Hermitian pencils*, primary arXiv:2209.10495 https://arxiv.org/pdf/2209.10495 , Theorem 2.1 and §2. Established Hermitian sign convention and pencil structural data. The pencil case of the present inverse criterion is credited to the prior canonical theory.

[M] Volker Mehrmann, Vanni Noferini, Françoise Tisseur and Hongguo Xu, *On the sign characteristics of Hermitian matrix polynomials*, Linear Algebra and its Applications 511 (2016), 328–364, primary https://eprints.maths.manchester.ac.uk/2415/1/mntx15.pdf . Established sign conventions at infinity, general signature constraints, and changes under analytic parameter transformations including Möbius. Our elementary simple-root transfer and necessary inertia walk use the same prior geometry; no priority claimed for those in isolation.

[MB] D. Steven Mackey, Niloufer Mackey, Christian Mehl and Volker Mehrmann, *Möbius transformations of matrix polynomials*, Linear Algebra and its Applications 470 (2015), 120–184. Standard grade-preserving projective elementary divisor/minimal-index transfer.

[MT24] D. Steven Mackey, *An inverse problem for quadratic Hermitian matrix polynomials*, DW75 workshop at KU Leuven, May 9 2024, actual primary program and abstract https://sites.google.com/view/dw75atkuleuven/program (lines headed 09:30 May 9). Explicitly describes joint work with Françoise Tisseur on the quadratic inverse structural-data problem including finite/infinite elementary divisors, minimal indices and sign characteristics. We have not located the full associated proof. We explicitly do not claim the quadratic inverse problem or first quadratic singular structural-data realization. Also Peter Lancaster and Françoise Tisseur, *Hermitian quadratic matrix polynomials: Solvents and inverse problems*, Linear Algebra and its Applications 436 (2012), 4013–4026, primary https://eprints.maths.manchester.ac.uk/1390/1/paper4.pdf , established structured quadratic inverse methods.

[MK25] D. Steven Mackey, *Sign characteristic in the inverse problem for Hermitian matrix polynomials*, ILAS 2025, June 24, printed program p. 80 (PDF p. 84), primary indexed program abstract https://pureportal.spbu.ru/files/150788304/ILAS2025_program.pdf#page=84 . This abstract reports a complete characterization of realizable sign words and the simple-eigenvalue inverse problem at all degrees, illustrating the regular n by n case with dn simple real eigenvalues; it does not discuss singular prescribed minimal-index lists. We have not retrieved the full proof, and accordingly credit its reported characterization and make no first all-degree regular simple-root inverse, sign-word question or regular classification claim. The earlier D. Steven Mackey 2024 WCLAM talk *On the Sign Characteristic of Higher Degree Hermitian Matrix Polynomials*, program https://uregina.ca/~sfallat/WCLAM-program24.pdf#page=6, explicitly posed and explored these sign-word issues.

The substantive scope of the present manuscript is singular rank r<n and d≥3, arbitrary common minimal-index lists together with exact distinct simple mixed projective spectral points, their ordered real crossing signs and real/rational coefficient realization, using the explicit lane and weighted dual minimal basis construction. Regular and quadratic specializations are included as mathematical checks but are not asserted new. We do not claim full general Hermitian inverse spectral theory with arbitrary higher partial multiplicities or repeated eigenvalue locations, or priority over unpublished material that is not available for exact comparison. Final prior scope: directly read [Z] §2 and Theorem 6.1, [M] Definition 1.10 (negative reversal at infinity) and parameter-transfer discussion, [MT24] actual KU Leuven program abstract, [MK25] actual indexed ILAS program printed p.80/PDF p.84 and WCLAM earlier abstract. Both reported inverse antecedents expressly credited; targeted current searches do not surface a full accessible higher-grade singular arbitrary-index mixed projective realization. Live raw WRS14,045/AIRR5,356 at 07:10 broad inverse aliases only unrelated. Own complete tree at f0bd2ba18e22936d7ed55df6e1f20b4d397c5156 has no matching Hermitian prescribed realization paths; adjacent own structured even-degree signed spectra file surfaced under broader path gate at fb13df05 but actual file was inaccessible by direct raw/API and director path fetch returned missing, so no priority assertion about it; the theorem is explicitly singular arbitrary-index and not regular even-degree. Independent prior, comb and director cold audits all HARD on frozen 30,591-byte proof with corrected standard negative-reversal convention. Exact example checker `MackeyTisseur-SingularHermitianSimpleInverse-20270102-verify.py`, 1,243 bytes, ran SymPy exact Smith forms, dual row-leading degrees/ranks, NM^T=0, leading matrix rank and determinant factors for both worked examples; PASS. No mathematics changed in this receipt.
