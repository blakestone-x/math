# Optimal logarithmic crowding in all nonnegative pole intervals of the quantum Rabi model

2 January 2027.

## Abstract

For the quantum Rabi Hamiltonian in oscillator units, we prove a universal upper bound C log(2+g) on the number of levels of either parity in every nonnegative shifted unit pole interval [n,n+1), simultaneously for all detunings, all couplings g>0, and every integer n≥0. The logarithmic order is optimal by the exact separatrix lower asymptotic proved by Batchelor and Li (26 November 2026), which we credit and use. He [H26, Dec. 10] already proves the matching logarithmic order uniformly in detuning at each fixed nonnegative index, with constants permitted to depend on that index. Our contribution is its global matching upper growth order with one constant independent of the interval index, including small detuning, near crossing, all moving nonnegative intervals, and arbitrarily large detuning. At detuning Δ≥4g² (and g≥2), all these counts are bounded by an absolute constant. The negative shifted windows may have square-root crowding at the quartic crossover, as Batchelor and Li proved; we make no conflicting upper claim for those windows. The mechanism is an adaptive dyadic radial form comparison: the dimensionless off-diagonal rotation on a cell is precisely balanced by the ratio of the two scalar adiabatic momentum scales, with a scalar WKB remainder uniform on each cell.

## 1. Statement and antecedents

In units ℏ=ω=1, set

    H(g,Δ)=a†a+g(a+a†)σ_x+Δσ_z,

where a,a† are the oscillator annihilation and creation operators, g>0 and Δ∈R. The standard selfadjoint oscillator realization has compact resolvent. The parity Π=(−1)^{a†a}σ_z commutes with H; write the two spectra E_j^s(g,Δ), s=±, and count all multiplicities and exceptional levels by

    B_n^s(g,Δ)=#{j:n≤E_j^s(g,Δ)+g²<n+1},   n∈Z_{≥0}.

Theorem 1. There is a universal constant C<∞ such that

    sup_{Δ∈R,n≥0,s=±} B_n^s(g,Δ) ≤ C log(2+g)          (1)

for every g>0. For g≥2 and |Δ|≥4g², there is a universal bound C independent of g,Δ,n. Constants in this manuscript are not optimized.

Consequently the largest possible count at coupling g has exact order log g as g→∞, because Batchelor–Li [BL26, Eq. (21)] prove, for each fixed n≥0,

    B_n^s(g,g²−1/2)=(log g)/π+O_n(1).                 (2)

In particular no polynomial or faster growth of nonnegative pole-interval crowding is possible, even when the interval index and detuning depend arbitrarily on g. We do not assert the sharp coefficient 1/π for the global supremum, which our error estimates do not determine.

The original Braak counting conjecture has already been disproved, and the three replacement spectral inequalities have already been claimed by Han and Zhang; no novelty claim is made for these questions. Batchelor–Li directly ask how large the original interval-count violations can become, prove (2) and its compact barrier-relative analogue, and obtain exact tail restoration

    n≥g²+|Δ| ⇒ B_n^s≤2.                               (3)

We import their (3), including their endpoint convention, as a proved theorem. Their quartic crossover has square-root-in-g growth in negative shifted windows, which are outside (1). Their argument does not state a uniform matching nonnegative-interval upper growth rate; see [BL26, §§3.2,4,6]. He [H26] establishes the bound for each fixed index n, uniformly in detuning, with constants for n or any prescribed finite collection of indices. We fully credit this exact antecedent. Our theorem proves that a single absolute constant works for every moving or unbounded index n simultaneously, which does not follow from fixed-index bounds.

## 2. Half-line realization and elementary counting facts

Changing Δ to −Δ is unitarily implemented by σ_x, which swaps parity. Thus assume Δ≥0. In position coordinate q>0 the half-line operator for each parity is

    H=−(1/2)d²/dq² +(q²/2−1/2)I
                       +√2 g q σ_x+Δ σ_z .             (4)

The two components have opposite Dirichlet and Neumann boundary conditions at q=0 (the two choices correspond to the two parities), as in [BL26, §2]. All forms have the oscillator Sobolev domain H¹∩{qf∈L²}, with the appropriate zero component trace. The linear matrix potential is infinitesimally oscillator-form bounded. For Δ>0 put

    R(q)=√(Δ²+2g²q²),
    θ(q)=arctan(√2gq/Δ),    
    V_±(q)=q²/2−1/2±R(q).

A smooth pointwise spin rotation U(q)=exp(−iθ(q)σ_y/2), with U(0)=I, diagonalizes the spin matrix (the order of the two bands is immaterial). Its transformed kinetic form is

    (1/2) ∫ |f′+A(q) f|² dq,    A=U*U′,
    ‖A(q)‖=gΔ/(√2(Δ²+2g²q²)).                        (5)

The covariant form and original form are exactly unitarily equivalent; on intervals with interior Dirichlet cuts the boundary is also invariant under U. On each compact interval or tail J, let N_J(E) denote the strict eigenvalue count below E, for specified Dirichlet endpoints and the original component condition at 0 if present. For scalar band V define N_J^0(E), and define its scalar classical action

    S_J(E;V)=∫_J √(2(E−V(q))_+) dq.

For arbitrary kinetic coefficient a>0 the action is a^{-1/2} S_J(E;V). All counts used below are finite, since the half-line operator is confining.

Two elementary form facts will be used repeatedly. Adding a Dirichlet cut at an interior point restricts the form domain by at most two independent scalar-component constraints, so strict counting functions differ by at most two, by the min-max principle. Adding/removing one scalar endpoint condition similarly costs at most one. Thus splitting into M intervals incurs O(M) counting error at each endpoint separately. Strict versus nonstrict endpoint counts can be handled by the strict min-max principle; for scalar separated regular 1D problems at a fixed energy their difference is at most one. The same statements apply to any finite interval or half-line with a compact-resolvent form.

Second, if a bounded connection on a cell or a tail obeys sup‖A‖≤A0, then for 0<ε≤1/2 the transformed form satisfies, with exactly the same form domain,

    (1−ε)T+V−C A0²/ε ≤ H_rot ≤ (1+ε)T+V+C A0²/ε,   (6)

where T=(1/2)(−d²/dq²) in form sense and V=diag(V_-,V_+). This is Cauchy–Schwarz in the cross term of (5) and the harmless positive A² term. For a global or tail comparison with V≥v_min I, it follows also that

    (1−ε)(T+V)+ε v_min−C A0²/ε ≤ H_rot
           ≤ (1+ε)(T+V)−ε v_min+C A0²/ε.             (7)

Consequently its strict count lies between the direct scalar band counts at energy thresholds differing from E by at most

    C[ε|E−v_min|+A0²/ε]                               (8)

(provided the right expression is evaluated with fixed absolute C and ε≤1/2). This follows directly by solving the affine inequalities in (7), not by assuming an operator norm bound on the kinetic energy.

When Δ=0, each parity Jacobi matrix is unitarily the displaced oscillator, E_j^s=j−g², and B_n^s=1. We work with Δ>0 henceforth.

## 3. Two scalar action-count bounds

We record explicit uniform estimates rather than import a parameter-dependent semiclassical theorem.

### 3.1 Uniform local WKB remainder under monotone derivative control

Let J be a finite interval contained in an interval of length s>0, let V be real C² there, and suppose the derivative has constant sign and

    c D≤ |V′|≤ C D,    |V″|≤ C D/s                    (9)

for some D>0 and fixed absolute positive c,C. For every real E, any separated endpoint Dirichlet or Neumann conditions, and kinetic a∈[1/2,3/2],

    |N_{J,a}(E)−a^{-1/2} S_J(E;V)/π|≤C_1.           (10)

The constant depends only on the two constants in (9), not s,D,E. To prove it, put p(q)=√(2(E−V(q))/a) on the allowed region. The allowed region is an interval, and p is monotone. Set p0=max(1/s,D^{1/3}). Make a finite number of cuts at its turning point and at p=p0 when these occur. The forbidden region V≥E has zero strict negative count for Neumann or Dirichlet and zero action. The allowed p<p0 region has length

    l≤min(s,C p0²/D).

On it the scalar count is at most 1+l p0/π by comparison to the constant minimum potential and Neumann endpoints, and its action at most lp0. Since p0=max(1/s,D^{1/3}), the product lp0≤C uniformly: if p0=1/s use l≤s; otherwise use l≤Cp0²/D. The cuts change counts by a bounded amount.

On the remaining interval, p≥p0. Use the exact Liouville variable ξ=∫p(q)dq and y=p^{-1/2}w(ξ) in scalar equation y″+p²y=0. Then

    w_{ξξ}+(1+ℛ)w=0,
    ℛ=−p″/(2p³)+3(p′)²/(4p⁴).

By (9) and the bounds on a,

    |p′|≤C D/p,       |p″|≤C(D/(sp)+D²/p³).

Changing variables from q to monotone p using the lower derivative bound in (9) gives

    ∫|ℛ| dξ
      ≤ C∫ (|p″|/p²+|p′|²/p³)dq
      ≤ C∫_{p0}^∞ [1/(s p²)+D/p⁴]dp
      ≤ C[1/(s p0)+D/p0³]≤C.                         (11)

The usual scalar continuous Prüfer angle of w,w_ξ satisfies θ′=1+ℛ sin²θ, with positive derivative at integer-π crossings. Thus its total rotation differs from ξ-length by at most ∫|ℛ|, and the zero count differs from that rotation divided by π by at most a fixed constant. Sturm oscillation with Dirichlet endpoints identifies the strict eigenvalue counting function up to a possible endpoint zero, and Neumann changes count by at most two. Zeros of y and w coincide. This gives (10).

We shall also use the following action difference bound under (9), when |J|≤s. For every real E and δ≥0,

    |S_J(E+δ;V)−S_J(E−δ;V)|≤C sδ/√(sD).             (12)

Indeed, the action is locally absolutely continuous as a function of E by integrating the elementary derivative of √(2(E−V)_+) and Tonelli. Monotone substitution u=V(q), with Jacobian ≤1/(cD), and with V(J) of length ≤CDs, gives uniformly in t

    ∫_{J∩{V<t}} [2(t−V(q))]^{-1/2} dq
                    ≤ C√(Ds)/D = Cs/√(sD).

Integrating from E−δ to E+δ proves (12).

### 3.2 Coarse half-line action count and bounded-convexity improvement

For either scalar V_± on a tail [b,∞), b≥0, the derivative has at most one zero in its interior (as shown below), so the potential is monotone on at most two contiguous intervals. Suppose for the thresholds under consideration that max_q (E−V(q))_+≤M², with M≥2, and that

    S(E+2;V)−S(E−2;V)≤K

on this tail. Then the scalar strict count obeys

    |N^0_J(E)−S_J(E;V)/π|
                       ≤ C(1+K+log M).               (13)

Indeed split at critical points, turning points and at p=1 with p=√(2(E−V)_+). The forbidden components contribute zero. On each allowed component p≤1, its length is bounded by C K: on it increasing E by 1 increases √(2(E−V)_+) by at least a fixed positive amount, and the action increment is bounded by the stated one. The count and action on these components are O(1+K) by constant-potential comparison. On remaining components p≥1 and monotone, the untransformed scaled Prüfer angle for y and y′/p has derivative

    θ′=p +(p′/(2p)) sin(2θ)

(up to the sign of the last term depending on angular convention, immaterial). Its integrated error is bounded by (1/2)∫|p′|/p≤C log M. The same zero count and min-max endpoint argument as above proves (13). The allowed region is bounded by confinement, so no infinite-length oscillatory piece is used.

For a stronger uniform statement, let V on [0,∞) satisfy V′(0)=0 and fixed bounds

    0<c≤V″(q)≤C<∞.                                  (14)

Then, for any E, any separated Dirichlet or Neumann endpoint at zero,

    |N^0(E)−S(E;V)/π|≤C_2,    
    S(E+δ;V)−S(E;V)≤C_2 δ   (δ≥0).                  (15)

If E≤V(0) the strict count and action vanish. Otherwise let l>0 be the turning radius V(l)=E. Then p²=2(E−V(q)) is comparable to l²−q² on [0,l], directly by (14) integrated twice. The action derivative is bounded by C∫_0^l(l²−q²)^−1/2 dq≤C, proving the second assertion including energies crossing the minimum by integration and continuity. If l≤2, action and count bounded by constant-potential Neumann comparison and a cut at l. If l>2, take a fixed sufficiently large constant multiple of l^{1/3} as cutoff p0. If p(0)≤p0 then l is bounded (because p(0)≥cl), and the preceding comparison suffices. Otherwise split off the turning region p<p0, whose length ≤C p0²/l and whose action and count are O(1), since p cutoff is of order l^{1/3}. To justify the length bound, where q≤l/2, p²≥c l², so for l large enough cutoff lies in q≥l/2 where V′≥cl. On p≥p0 the same Liouville calculation gives

    ∫|ℛ|dξ ≤ C∫_0^{q_cut}[1/p³+(V′)²/p⁵]dq
              ≤ C l/p0³+C l∫_{p0}^∞ p^(−4)dp ≤ C.

For the second estimate change variables p on q>0 using |p′|=V′/p, with V′≤Cl; q=0 is a negligible point. Formula (15) now follows by Sturm oscillation. This proves uniform bounds independently of V(0), in particular permitting very large detuning.

## 4. Exact action increment bounds for the adiabatic potentials

We restrict to energies potentially contributing to nonnegative pole windows below the imported exact tail (3). In physical energy, the interval endpoints then lie in

    −g²≤E≤Δ+1.                                     (16)

When comparing thresholds by a fixed constant C_0 we simply enlarge this to −g²−C_0≤E≤Δ+C_0. All bounds stated below allow any fixed C_0, with constants depending on it. This freedom is important for the bounded form-comparison shifts.

The derivatives are

    V_±′=q(1±2g²/R),   
    V_±″=1±(2g²Δ²/R³).                              (17)

Thus the upper potential is increasing and the lower potential decreases and then increases if Δ<2g² (or just increases if Δ≥2g²). Also V_±≥−g²−Δ−1/2 by R≤Δ+√2gq and completing the square. In particular for Δ≤4g² and E in (16) enlarged by any fixed constant, the positive momenta are bounded by C(1+g).

An exact substitution will control all large-scale action increments. For g>0 put x=q/g, μ=Δ/g², r=R(q)/g²=√(μ²+2x²). Then

    V_±(gx)/g²=(r±2)²/4−1−μ²/4−1/(2g²),
    dx/dr=r/(√2√(r²−μ²)).                            (18)

### 4.1 Small detuning, outer tail

For 0<Δ≤g²/2 and q≥g/4 the Jacobian dx/dr in (18) is bounded by an absolute constant, because x≥1/4 and μ≤1/2. At any reduced energy e=E/g², the action derivative with respect to physical E is

    ∫_{x≥1/4,,v_±(x)<e} [2(e−v_±(x))]^{-1/2} dx,
    v_±(x)=V_±(gx)/g².

After (18), the integrand is bounded by a constant times 1/√((r−a)(b−r)) on some subinterval of real roots of the quadratic v=e. This integral is at most its full beta integral π, independently of the root separation (or zero if the allowed interval is empty). At a coincident root the allowed interval is empty; absolute continuity of the action and the bound at nearby energies suffice. Hence uniformly for all real E and all fixed finite δ,

    S_{[g/4,∞)}(E+δ;V_±)−S_{[g/4,∞)}(E−δ;V_±)≤Cδ.  (19)

No outer turning estimate with constants deteriorating at Δ→0 is needed.

### 4.2 Comparable detuning, full half-line

Now g is sufficiently large (an absolute threshold depending only on the fixed enlargement C_0) and 1/2≤μ≤4. For energies in (16) enlarged by C_0, the quantity

    L=e+1+μ²/4+1/(2g²)

is bounded above and below by fixed positive constants. In (18) the two quadratic roots a,b have bounded absolute values and b−a=4√L bounded below by a positive constant. In particular a quartic or quadratic-degenerate minimum at the origin cannot enter these energy windows: its shifted energy is negative of order g² when μ is near 2.

The Jacobian is bounded by C(1+(r−μ)^−1/2) on its relevant bounded interval. For the allowed part of the integral r∈[max(μ,a),b], put d=b−a. We claim its action derivative is at most

    C[1+log_+(1/|a−μ|)]                              (20)

when a≠μ, with infinity allowed at a=μ. The base beta integral with factors (r−a)^−1/2(b−r)^−1/2 is uniformly bounded. To add (r−μ)^−1/2, first observe that if b−μ≤d/4 then r−a≥3d/4 throughout the allowed region, and the beta integral of (r−μ)^−1/2(b−r)^−1/2 is bounded. Otherwise b−μ>d/4. Split off the region b−r<d/8, on which r−a and r−μ both have fixed positive lower bounds, so that contribution is bounded. On the remainder only the factors (r−a)^−1/2(r−μ)^−1/2 matter. Setting t=r−max(a,μ), their integral is bounded by

    ∫_0^C dt/√(t(t+|a−μ|)) ≤ C[1+log_+(1/|a−μ|)].

This proves (20), with the empty-overlap case understood.

The lower-root function a(e) is either 2−2√L or −2−2√L, according to the band. Its derivative has magnitude 1/√L bounded above and below on the bounded energy range under consideration. A collision a=μ, if possible, therefore has a simple energy parameter. In particular, on every reduced-energy interval of length η≤1, the integral of (20) is bounded by Cη[1+log(1/η)], by a monotone change of variable or the elementary integral of log_+(1/|t|). Uniformity includes intervals that contain the collision.

Since a physical interval of fixed width C has reduced length O(g^-2), while S=g² times the reduced action, integrating (20) proves

    S_{[0,∞)}(E+C_1;V_±)−S_{[0,∞)}(E−C_1;V_±)
                                  ≤ C_2 log(2+g)    (21)

for every fixed C_1 and energies in the stated range, with a sufficiently enlarged C_0 covering the endpoints. This is an action-increment estimate, not an assertion of a pointwise bounded derivative at the saddle.

When g is in a fixed compact interval, Δ≤4g² is bounded, so the norm-perturbation estimate |E_j^s−(j−g²)|≤Δ from [BL26, Eq. (17)] gives a uniform bound directly. This also covers any g below the large absolute threshold in the preceding argument.

### 4.3 Large detuning

For Δ≥4g², (17) gives

    1/2≤V_±″≤3/2,       V_±′(0)=0.

Hence the full half-line scalar action and count bounds (15) apply with absolute constants. No logarithmic bound involving Δ is incurred, even if Δ is enormous relative to g.

## 5. Uniform dyadic matrix-to-scalar comparison at small detuning

This is the main additional estimate required when the pointwise spin rotation varies rapidly near zero. Assume g≥2 and 0<Δ≤g²/2. Consider any closed cell J=[s,t] with 1/g≤s<t≤min(2s,g/4). Put

    B=gs,    R0=max(Δ,B),    W=B²/R0,
    r0=min(B/Δ,Δ/B)≤1.

On this cell, R(q)≈R0, with universal comparison constants. Since q≤g/4 and Δ≤g²/2, one has R(q)≤√(3/8)g²<g². Equation (17) gives, for each band,

    cW/s≤|V_±′|≤CW/s,    |V_±″|≤CW/s²,               (22)

with the lower derivative negative and upper positive. To see the second inequality note 2g²Δ²/R³≤2g²/R≤C W/s² and 1≤C g²/R; the first follows from the signed factor 1±2g²/R, comparable in magnitude to g²/R. Further all values of both V_± on this cell differ from each other by at most C R0, by the band gap 2R and q² variation ≤C gs≤C R0. Finally the connection satisfies

    A0:=sup_J‖A(q)‖ ≤ C r0/s,                         (23)

directly from (5), since gΔ/(Δ²+g²s²)≤C r0/s.

We prove that at *every real energy* E, the two-component cell strict Dirichlet count satisfies

    |N_J(E)−[S_J(E;V_-)+S_J(E;V_+)]/π|≤C,          (24)

uniformly in g,Δ,s,t,E. No need to restrict to (16) in this cell estimate.

Set

    P=max(1/s,√(1+max_{q∈J}(E−V_-(q))_+)).

First if Ps≤C_* for a fixed sufficiently large absolute constant, then the maximum oscillatory momentum of either band is at most √2 P, so the sum of classical actions is O(1). The original unrotated matrix potential is bounded below by min_J V_- times the identity. Constant-potential Neumann comparison gives at most O(1) strict eigenvalues below E on a cell of length≤s, for both components. Thus (24) holds in this case.

Otherwise choose ε=A0/P (A0>0 since Δ>0). Increase C_* if necessary so ε≤1/8 and all constants times ε occurring below are smaller than 1/8. By (6), the count is bracketed by sums of scalar counts at coefficients a=1±ε and thresholds E±δ, where

    δ=C A0 P.

In particular δ≤CεP² and we may assume δ≤P²/8. The scalar local error (10) is O(1) by (22). Thus it remains to bound, for either V=V_±,

    |(1±ε)^(-1/2) S_J(E±δ;V)−S_J(E;V)|

by an absolute constant. The factor (1±ε)^(-1/2) contributes at most C ε s P≤C A0 s≤C from (23), since p at E±δ is bounded above by CP.

For the potential-threshold shift there are two cases.

If P≤C_3√R0 for a sufficiently large fixed C_3, apply (12) and (22):

    S_J(E+δ;V)−S_J(E−δ;V)
        ≤ Csδ/√W
        ≤ C r0 √R0/√W
        = C r0 R0/B ≤ C.                            (25)

The last inequality is immediate by distinguishing Δ≥B and Δ≤B: in the first case r0=B/Δ and R0=Δ, in the second r0=Δ/B and R0=B.

If P>C_3√R0, then we are in the case Ps>C_* so the floor 1/s does not determine P. In addition R0≥B=gs≥1. Thus E−min V_- =P²−1, and the variation of all band values on J is at most C R0. Choosing C_3 large enough guarantees that for both bands, throughout the cell and for energies between E−δ and E+δ, the allowed kinetic energy is ≥c P². Therefore the derivative of either action has absolute bound C s/P. Hence its E±δ change is at most

    Csδ/P≤C A0 s≤C.                                 (26)

This proves (24) uniformly. The argument is valid for a partial terminal dyadic cell t<2s: all upper estimates use |J|≤s, and monotone Jacobian estimates in (10),(12) do not require equality of lengths.

As another consequence of (12), for any unit energy window,

    S_J(E+1;V_±)−S_J(E;V_±)
                      ≤ C s/√W = C√R0/g ≤ C         (27)

because R0≤max(g²/2,g²/4)≤g². Combining (24) at its two endpoints and (27), the actual two-component cell count in any half-open unit window is at most an absolute constant. In particular no dependence on the number of oscillations within the cell or smallness of Δ enters the cell window bound.

## 6. Proof of the main theorem

By the exact tail theorem (3), only n<g²+Δ needs consideration. Thus (16) holds at the endpoints. Work first with g large enough; bounded-g cases are discussed below.

### 6.1 Small detuning 0<Δ≤g²/2

Split the half-line at q=1/g and q=g/4, and insert consecutive dyadic cell cuts between them: start s=1/g, double s until reaching g/4, truncating the last cell at g/4. There are O(log(2+g)) cuts, uniformly in Δ. Use Dirichlet conditions at every new cut. At each energy the count changes by at most twice the number of cuts, so the window count is bounded by the sum of the block window counts plus O(log(2+g)). This applies to either original parity condition at 0.

On the central interval [0,1/g], the original matrix potential is bounded below by min V_-≥−Cg² (for g≥2 and Δ≤g²/2); the threshold E+1≤Δ+2≤Cg². Comparison with constant potential and Neumann endpoints on an interval of length 1/g bounds the entire count below this upper endpoint by an absolute constant, not simply the window count. The original mixed condition is more restrictive than Neumann.

Every dyadic cell has O(1) window count by (24),(27). Their sum is O(log(2+g)).

On the outer tail [g/4,∞), q≥g/4 and Δ≤g²/2 imply from (5) that A0≤C/g. Take ε=g^-2 (or a fixed smaller multiple if necessary to ensure ε≤1/2). The scalar diagonal form has a global lower potential bound v_min≥−g²−Δ−1/2≥−Cg², and by (16) |E−v_min|≤C g². Thus (8) gives an absolute, g- and Δ-independent threshold shift. The tail strict count is sandwiched by the two band counts at E±C_4. For these shifted thresholds, (19) gives uniformly bounded action increments and (13) gives scalar count errors O(log(2+g)), because max allowed momentum≤Cg and each band has at most two monotone pieces. Subtracting the lower count bound at E and upper at E+1, the tail window count is O(log(2+g)). Together with all cuts and cells this proves (1) in small detuning.

### 6.2 Comparable detuning g²/2≤Δ≤4g²

Here on the entire half-line the connection from (5) satisfies A0≤C/g. No spatial cuts are needed (one may change the mixed condition at zero to both Dirichlet at a cost of at most one, so boundary rotation is exact). Again take ε=g^-2, v_min≥−Cg². The direct sum of scalar band counts at E±C_4 brackets the exact count by (7),(8). Using (21) at these shifted energy thresholds, the action increase across the full bounded-width window is O(log(2+g)). Applying (13) at the two thresholds gives count errors of the same order. Therefore (1) holds uniformly in this detuning regime.

### 6.3 Large detuning Δ≥4g²

Take ε=1/(2(1+Δ)) and A0≤C g/Δ on the full half-line. By (16) and v_min≥−g²−Δ−1/2, |E−v_min|≤C(1+Δ), while A0²/ε≤C g²/Δ≤C for g≥2. Hence (8) yields absolute threshold shifts. For both scalar bands we have uniform convexity by (17), so the precise count and action bound (15) makes the scalar summed count across this bounded-width interval O(1), independent of Δ and g. The exact count is sandwiched by these scalar shifted counts, proving the stronger assertion of the theorem.

### 6.4 Small g and final quantifiers

If g lies in a fixed compact interval and Δ≤4g²+4, the exact displaced-oscillator comparison |E_j^s−(j−g²)|≤Δ from [BL26, Eq. (17)] bounds every window count by 2Δ+2, an absolute constant in this regime. Otherwise Δ≥4 and Δ≥4g², and the large-detuning proof still applies: A0²/ε≤C g²/Δ≤C, |E−v_min|≤C(1+Δ), and ε≤1/2. Thus (1) holds over all g>0, including the bounded values excluded for the comparable-regime action proof. The case Δ=0 was treated exactly. If n≥g²+|Δ|, (3) gives B≤2 directly. Finally Δ<0 merely swaps parity. All constants can be made common, and (2) supplies the matching lower growth order for the supremum.

## 7. Exact primary scope

[BL26] Murray T. Batchelor and Zi-Min Li, *Spectral rigidity beyond Braak's conjecture in the quantum Rabi model*, arXiv:2611.38075v1 (26 November 2026), https://arxiv.org/html/2611.38075v1 . Their exact count convention is Eq. (3), lower logarithmic crowding Eq. (21), compact barrier-relative leading count Eq. (25), displaced-oscillator perturbation Eq. (17), and uniform exact tail restoration Eq. (7), derived in §4. We expressly import Eq. (7); our proof is not independent of that tail result. They also establish a universal quartic crossover with counts of order √g for windows at negative shifted energies (§6), entirely compatible with our positive shifted restriction.

[H26] He, *Uniform logarithmic crowding in fixed shifted Rabi windows*, WRS-P006651 v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006651/v/1/ . The actual primary text, Theorem 1, treats a fixed integer n≥0 uniformly in Δ, or a prescribed finite collection of indices, and obtains Θ_n(log(2+g)). Section 2 permits a threshold shift C_n; §3.1 uses reduced energy |e+1|=O_n(g^-2), near −1. The large detuning bound is O_n(1). These prior results cover exactly the fixed-window theorem and are fully credited. The present bound C log(2+g) with one absolute C for every n≥0, even n=n(g,Δ) unbounded, is a distinct strengthening; likewise the absolute constant in the large-detuning regime is uniform in n.

Our repository's December 26 local-spacing study, *Batchelor–Li Rabi separatrix and quartic local spacings*, is preserved at the immutable source https://github.com/blakestone-x/math/tree/60fe06b002fc13891444a2e309762eec992dc3ba/Mathematical-Physics/Batchelor-Li-Rabi-Separatrix-Quartic-Local-Spacings-20261226 . Its README explicitly excludes uniform fastest crowding and arbitrary simultaneous parameter paths. The global theorem here is not asserted there, and no mathematical premise is taken from that study.

OQP M18, https://openquantumproblems.com/p/M18 , current 2 January 2027, identifies the maximum possible growth over nonnegative pole intervals as a remaining question following Batchelor–Li. This catalogue statement is motivation, not a priority source. Our contribution is precisely the global uniform upper order over all nonnegative intervals, not first fixed-window logarithmic growth, first disproof of Braak's original bound, the sharp global logarithmic coefficient, nor the replacement spectral inequalities by Lanuza, Han and Zhang.

Independent cold mathematical reconstructions by the director, prior specialist and discovery specialist each verified the full proof, including the monotone Liouville estimate, scalar action bounds, two-scale dyadic matrix comparison, all detunings, and imported exact tail. The final scoped literature gate at 13:53 UTC independently ranked the complete 14,045 WRS and 5,391 AIRR records using two normalized title/statement comparison strategies. WRS-P006651 was the top result in both rankings; its actual fixed-index scope is credited above. No matching uniform moving-index result was found; the AIRR closest records were unrelated. The direct current query returned Batchelor–Li and no exact all-n bound. Our own repository complete main 60fe06b002fc13891444a2e309762eec992dc3ba was checked; the sole relevant local-spacing antecedent is explicitly credited. This is a scoped literature check, not a claim that every unpublished or worldwide source has been exhausted.