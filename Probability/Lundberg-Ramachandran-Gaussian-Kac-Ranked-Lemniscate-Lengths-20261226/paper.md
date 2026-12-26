# Complete ranked-component length limit for Gaussian Kac lemniscates

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: a8a138e4fcfc23081a608490c628c8f3efef729c3c5cedafb2a1fce6a3038e86.

**Prior credit:** Lundberg–Ramachandran Theorem 6 in the source itself gives the finite expected arclength formula for independent complex Gaussian coefficients with distinct variances (other levels by scaling). The new scope is global compact-level-loop and ranked component-length convergence, not the Rice formula.

## 1. Source question and result

Erik Lundberg and Koushik Ramachandran, *The arc length and topology of a random lemniscate*, J. Lond. Math. Soc. 96 (2017), 621–641, DOI10.1112/jlms.12086, arXiv:1610.09791v2 https://arxiv.org/pdf/1610.09791. Direct preprint p.3 §1.4 says after Theorems1,3 (limiting expected total length and expected component count asymptotic n) that the distribution of individual component lengths merits further investigation; their Theorem4 proves only a positive n-independent probability of a component of length at least 2πr for each r<1. We identify the entire limiting ranked length distribution. This is an explicitly highlighted research direction, not a falsely named formal conjecture. Their expected total length constant is fully credited. No connection to the unrelated maximal deterministic Erdős lemniscate conjecture is claimed.

Use one iid sequence of standard circular complex Gaussians a_j (density π^-1 exp(-|z|²), E|a_j|²=1), and
    P_n(z)=Σ_{j=0}^n a_j z^j,   F(z)=Σ_{j≥0}a_jz^j, |z|<1.
Write Λ_n={z∈C:|P_n(z)|=1}, Λ={z∈D:|F(z)|=1}. Let L_n be total Euclidean arclength of Λ_n and let l^(n)=(l_1^(n),l_2^(n),...) list its connected component lengths in decreasing order with zero padding. Then:

**Theorem.** Almost surely Λ is a countable disjoint union of compact smooth simple closed curves in the open disk, with finite total arclength L. Its decreasing component-length sequence l belongs to ℓ¹. Under the same-coefficient coupling,
    E ||l^(n)−l||_1 →0.
In particular the full ranked length vector converges in probability and law in ℓ¹, L_n→L in L¹, and the maximum length, each fixed rank, and each finite collection of ranks converge jointly in law and in L¹. The number of components longer than any fixed threshold converges in probability at continuity thresholds (no atom of a positive component length at that threshold is assumed or proved). The limit L is nondegenerate, has finite expectation, and unbounded support. Its expectation is the exact Lundberg–Ramachandran prior constant (~8.3882), now interpreted as expectation of the limit random variable. The proven boundary theorem is stronger: almost surely for every sufficiently small dyadic δ there is no continuous path in {|F|≤2} crossing the annulus between radii 1−2δ and 1−δ. This yields compactness of every level-one component, not just each fixed local curve. No higher length moments or closed-form density of l_1 asserted.

Source uses the same Gaussian normalization. Prior related work *Inradius of random lemniscates*, arXiv2301.13424, explicitly notes the compact analytic-series coupling of Gaussian-coefficient polynomials in the paragraph immediately after Theorem1.5 of the preprint; it concerns inradius, not component lengths. Lerario–Lundberg rational Kostlan model arXiv1601.02295 has prescribed local loop events, different global model. Peres–Virág disk Gaussian analytic series kernel and determinantal zeros are classical; no novelty on the GAF or its zeros. Direct recent conventional exact title, authors, Kac component-length law, AI archive indexed queries, and live math repo exact sourceID1610.09791 and author terms returned no matching full result; direct later component-count paper arXiv2605.29095 uses iid uniform roots, different model. Priority remains provisional, specialist archives incomplete.

## 2. A Gaussian small-value crossing estimate

For δ∈(0,1/16), consider the closed annulus A_δ={1−2δ≤|z|≤1−δ}. Cover its middle circle |z|=1−3δ/2 with O(δ^-1) centers z_c=(1−3δ/2)e^{iθ}, so each point on the circle within δ/100 of a center. This can be done with equally spaced angles. At such center write
    H_δ,θ(w)=√δ F(e^{iθ}(1−3δ/2+δw)), |w|≤1.
The disk |w|≤1 lies in D since its farthest radius ≤1−δ/2. The Gaussian analytic covariance is independent of θ:
    E H(w) conj H(v)
      = δ/[1−(1−3δ/2+δw)(1−3δ/2+δ conj v)].
It is uniformly bounded on diagonal for |w|≤1 (denominator at least 1−(1−δ/2)²≥δ/2), and converges uniformly on |w|,|v|≤1/2 to
    K(w,v)=1/(3−w−conj v).
For any fixed number m of pairwise separated points in the small square Q=[−1/4,1/4]+i[−1/4,1/4], with distances at least h>0, the covariance of H over these points has determinant bounded below by a positive constant depending only on m,h, uniformly θ and all sufficiently small δ. Indeed K is strictly positive definite on distinct points: represent it as
    ∫_0∞ e^{-(3/2−w)t} overline(e^{-(3/2−v)t}) dt.
The exponentials of distinct complex parameters are linearly independent: if their linear combination vanishes for all t≥0, differentiation at zero through m−1 gives an invertible Vandermonde system. Thus every such Gram matrix is positive definite. Compactness of separated configurations in Q and uniform covariance convergence give a uniform lower eigenvalue/determinant. A circular complex Gaussian vector with nonsingular covariance Γ has density bounded by π^-m/detΓ, so for any fixed C and distinct separated points w_j,
    P(max_j |H(w_j)|≤C√δ) ≤ C' δ^m.                (2.1)
No independence between these values or between center processes is assumed.

Uniform derivative control on Q is elementary. Expand H(w)=Σ_{l≥0}c_l w^l. By Cauchy on |w|=1 and the uniform diagonal covariance bound, E|c_l|²≤C for every l (use integral Cauchy–Schwarz). Each c_l is centered circular complex Gaussian, possibly with correlations; its tail is therefore ≤exp(−u²/C) for modulus u. For any prescribed B>0, choosing A_B sufficiently large, a union over l≥0 shows that except probability O_B(δ^B),
    |c_l|≤A_B sqrt(log(1/δ)+l+1) for all l≥0.
Consequently sup_{|w|≤1/2}|H'(w)|≤C_B√log(1/δ) by summing the differentiated Taylor series at radius 1/2. This is uniform over every center. Derivative estimate on |w|≤1/2 covers the entire Q and line segments between any two of its points.

Suppose some continuous path in {|F|≤2} crosses A_δ, i.e. has a point at each boundary radius and stays within the annulus between them (one may always take a subpath). It passes a middle-circle point within δ/100 of one chosen center. Follow it from that point in the direction of the outer-radius endpoint; it must exit the disk of radius δ/8 around this center before reaching outer radius, since any outer-radius point has distance at least δ/2 from the center. Take the path segment through its first exit. In rescaled w coordinates the segment starts |w|≤1/100, ends |w|=1/8, and stays in the smaller disk |w|≤1/8; hence it lies in Q. Its endpoint displacement has modulus at least 1/8−1/100>1/10, so one real coordinate (real or imaginary) varies by at least 1/(10√2)>1/20. Fix once and for all m=6 and h=1/(100m). In this coordinate there are at least m distinct consecutive grid slices at integer multiples of h strictly between the endpoint values, by interval length>1/20 and mh=1/100. By continuity the path meets each such slice at some point w_j∈Q. These m points have separation at least h, and |H(w_j)|≤2√δ.

On the good derivative event, replace each intersection point by a point on the same coordinate slice within distance
    ε_δ=√δ/(C_B√log(1/δ))
using a deterministic one-dimensional net on the other coordinate in [−1/4,1/4] (include endpoints or subdivide this interval). Then all grid values have |H|≤3√δ, by derivative estimate; separation along first coordinate remains at least h. There are O(ε_δ^-1) net points per slice, O_m(1) possible slice families in Q, and two orientations. By (2.1) and a union bound, probability of such a spanning segment at this center is bounded by
    C δ^m ε_δ^-m + O_B(δ^B)
       ≤ C δ^(m/2) (log(1/δ))^(m/2) + O_B(δ^B).
Importantly the net is 1D per fixed slice, not an unconditioned 2D grid with insufficient probability exponent. Union over O(δ^-1) centers gives
    P(crossing of A_δ by {|F|≤2})
      ≤ C δ^(m/2−1)(log(1/δ))^(m/2)+C_B δ^(B−1).             (2.2)
Take B=4 and m=6. Along dyadic δ=2^-j this is summable. Borel–Cantelli proves the claimed simultaneous no-crossing of all sufficiently deep shells. No use of independence across shells. All events may be formulated by a countable union of finite net conditions (or closed-set crossing); the deterministic implication from any path is enough for the Borel–Cantelli argument.

## 3. Compact regular GAF loops and exact finite-loop correspondence

Almost surely F and derivatives converge uniformly from P_n on every compact disk inside D: Gaussian tails give |a_j|≤j for all sufficiently large j, yielding absolute uniform series convergence on radius<1 with all derivatives. A.s. F is nonconstant, and the derivative F' has a discrete countable set of zeros in D. Conditional on a_j for j≥1, these zeros are fixed, whereas a_0 is independent and has a planar density. At any such zero z, probability |F(z)|=1 is zero because this constrains a_0 to a circle. Countable union shows regularity of level {|F|=1}; the same argument for all P_n,n≥1, gives simultaneous regularity. The gradient of |F|² is nonzero on the level since F≠0 and F'≠0 there.

A component of this regular level is an embedded one-dimensional manifold without boundary; it is path-connected (local path-connectedness) and relatively closed in D (components of a closed set are closed). A noncompact component must have points with modulus arbitrarily close to 1, and some fixed interior point. For every sufficiently deep shell it would admit a continuous path in the component from the fixed interior point to outside that shell, hence a crossing by a subpath. This contradicts §2. Thus every component is compact in D and is a smooth embedded circle. There are at most countably many because a second countable manifold has at most countably many components (each contains a distinct member of a countable local manifold basis). In particular no issue of two open macroscopic arcs being glued at the unit circle.

Fix any sample realization satisfying regularity/compact convergence and any finite number of distinct limit loops. Each loop has a compact tubular neighborhood inside D, disjoint from those of the other chosen loops, and from any other part of the level. To justify: for a compact regular embedded circle, gradient nonzero and implicit local uniqueness; sufficiently small normal tube via compactness has derivative of |F|²−1 in oriented normal direction uniformly positive and signs opposed on its two boundary curves. The normal orientation can be chosen by gradient. Embedded compact smooth circles have positive tubular radius, and decreasing radius preserves these properties. For large n, uniform C² convergence guarantees these same strict derivative and boundary inequalities for |P_n|²−1 throughout each tube. Unique root on every normal segment gives a smooth closed normal graph in the tube, which converges in C¹ to the old circle by implicit differentiation and uniform convergence. It is an entire connected component of Λ_n, since it is a closed embedded level curve and, by regularity, locally open in the global level; hence cannot join outside it. Distinct tubes produce distinct components. Their lengths converge. This correspondence is pathwise for every finite collection of limit loops; for n depending on realization and collection. We do not require uniform control of finite polynomials at the moving unit-circle scale, only the infinite-series shell fact and local convergence.

## 4. Uniform expected length and prior coefficient

We give an independent elementary bound sufficient for uniform integrability of the total length via expectation matching; the source Theorem1 and Eq11 already establish this leading expectation constant. For a circular complex analytic Gaussian at radius r>0 let A=E|P_n|², b=E[P_n' conj P_n], c=E|P_n'|². Conditional on P_n=e^{iθ}, its derivative is complex Gaussian of mean b e^{iθ}/A and circular variance σ²=c−|b|²/A. Since |∇|P_n||=|P_n'| on the level, the standard one-point Kac–Rice/coarea formula gives the expected arclength density with respect to planar area
    ρ_n(r)= (2/A)e^{-1/A} E|b/A+σ Z|,                           (4.1)
where Z standard circular complex Gaussian. Explanation: |P_n| has radial density 2s A^-1 e^{-s²/A}, evaluated at s=1; the conditional derivative modulus distribution is independent of θ. On compacts these fields have smooth sample paths, jointly nondegenerate (P_n,P_n') for n≥1, smooth densities for |P_n| near1 and continuous finite conditional derivative moments; the usual Kac–Rice first moment hypotheses hold (equivalently source coarea/Crofton first-moment method). Same argument for F on compact disks, then monotone exhaustion. It is not a second-moment Kac–Rice assertion.

Useful bounds follow without computing Rice distribution. Put q=r², A=Σ_{j=0}^n q^j, and integer J weighted by P(J=j)=q^j/A. Then |b|/A=EJ/r and σ²=A Var(J)/r². Dropping exp(-1/A)≤1 and using triangle inequality gives
    ρ_n(r) ≤ C[(EJ)/(r A)+ sqrt(Var J)/(r sqrt A)].           (4.2)
For r<1, S_1=Σ j q^j≤q A²: for 1≤j≤n the coefficient of q^j in q A² is j. Similarly S_2=Σ j² q^j≤2q A³ since its q^j coefficient there is 2 binom(j+1,2)≥j²; extra coefficients nonnegative. Consequently
    EJ/(r A)=S_1/(r A²)≤r,
    sqrt(Var J)/(r sqrt A) ≤ sqrt(S_2)/(r A)≤sqrt(2A)≤sqrt(2/(1−r²)).
Thus a fixed integrable bound on D, also harmless at r=0 by continuity. For fixed r<1, covariance A,b,c converge to those of F, so pointwise ρ_n(r)→ρ(r), expected length density for F. Explicitly A∞=1/(1−r²), |b∞|/A∞=r/(1−r²), σ∞²=(1−r²)^−3. Thus
    ρ(r)=2e^{-(1−r²)}(1−r²)^−1/2 E |Z+r√(1−r²)|.          (4.3)
The total expected arclength E L=∫_Dρ dA is finite by above bound.

For r>1 reverse J via J'=n−J having weights (r^-2)^j/A', A'=Σ_{j=0}^n r^-2j, so A=r^(2n)A', Var J=Var J'. Since EJ≤n and the preceding S_2 bound applies with q'=r^-2,
    ρ_n(r)≤C [n r^(-2n−1)/A' + r^(-n−2) sqrt(A')].
The geometric sum identity gives 1/A'≤C[(1−r^-2)+1/(n+1)] because 1−q'^(n+1)≥c min(1,(n+1)(1−q')); also A'≤1/(1−r^-2). Integrate in planar polar coordinates on r>1:
    ∫_1∞ n r^-2n [(1−r^-2)+1/(n+1)] dr = O(1/n)
for n≥1 (direct integrals 1/(2n−1),1/(2n+1)).
And
    ∫_1∞ r^(-n−1)(1−r^-2)^−1/2 dr
       = (1/2)B(n/2,1/2)=O(n^-1/2).
Hence exterior expected total length vanishes, with explicit O(n^-1/2) upper. Interior dominated convergence yields
    E L_n → E L=∫_Dρ dA.
This is the source's constant by its Theorem1, independently recovered as the expected infinite-function length. Formula (4.3) uses absolute complex derivative rather than real projection; integrating over all rotations equivalently yields source Eq11 (the equality of constants also follows from uniqueness of the same expectation limit). More generally expected length of Λ_n outside any fixed inner disk r0<1 is at most C√(1−r0)+O(n^-1/2), from (4.2) and the exterior estimate; likewise for Λ. The argument does not imply a summable error across every n, so no full-sequence a.s. total convergence claim.

## 5. Sequence convergence

By compact loop correspondence, for each realization with full probability and any finite number of components of Λ, the corresponding Λ_n components' total lengths converge to their sum. Taking increasing finite collections gives liminf_n L_n≥L almost surely (including possibly infinitely many loops). By §4, L integrable, E L_n→E L. Hence (L−L_n)_+→0 a.s. by liminf and bounded above by L; dominated convergence yields
    E|L_n−L| = E L_n−E L +2E(L−L_n)_+ →0.                 (5.1)
In particular {L_n} is uniformly integrable, not merely bounded in mean.

All component lengths are positive, countably many with finite sum; hence decreasing order exists, with ties harmless. Fix the first M limiting loops (or all if fewer), use their eventual matching lengths l'_{n,1},...,l'_{n,M}. Pair each with its limit counterpart; pair remaining entries arbitrarily with zero padding or leave unmatched, paying at most the sum of remaining entries on the two sides. The ℓ¹ distance between decreasing rearrangements is no larger than any such pairing cost (finite sequences by swapping inverted pairs using |a−c|+|b−d|≤|a−d|+|b−c| for a≥b,c≥d; truncate and pad zeros for summable sequences). Thus for all sufficiently large n on this realization,
    ||l^(n)−l||_1
       ≤ Σ_{j≤M}|l'_{n,j}−l_j|
        + L_n−Σ_{j≤M}l'_{n,j} + L−Σ_{j≤M}l_j
       ≤ |L_n−L|+2 Σ_{j>M}l_j + 2Σ_{j≤M}|l'_{n,j}−l_j|.
As n→∞ the last finite sum vanishes almost surely for every M. Let M→∞ to conclude that the positive part of (||l^(n)−l||_1−|L_n−L|) tends to zero a.s. (on full event, any arbitrary finite M eventually matched). Together with (5.1), distance→0 in probability. Its upper bound L_n+L is uniformly integrable by (5.1); probability convergence therefore upgrades to L¹ convergence of distance. This is the asserted complete ranked limit. The ranked vectors can be regarded as measurable random elements by local regular compact-loop continuity and countable exhaustion; equivalently countably many compact radial disks and rational tubes detect all compact level components a.s., and sums/ordering are limits of measurable finite-dimensional length lists. In particular max and each coordinate are 1-Lipschitz in ℓ¹. At threshold t>0 almost surely unequal to all positive l_j, only finitely many l_j≥t/2 exist, with positive gap from t, and uniform coordinate convergence forces same threshold count; continuous mapping applies in probability. This takes nothing away from the source's small components result: total count may diverge while their combined length vanishes after sufficiently many largest components.

## 6. Nondegenerate limit with unbounded support

For any large positive integer m, place m² pairwise disjoint closed disks of equal radius r_m=c/m in a fixed interior square of D, with c>0 small fixed, e.g. square side1/2 centered at origin and c=1/10. On each disk centered z_j prescribe analytic affine function H_j(z)=2(z−z_j)/r_m. Their disjoint union is a compact set with connected complement. Classical Runge polynomial approximation (or Mergelyan on this set) produces one polynomial Q approximating these prescriptions uniformly by <1/8. The law of F gives positive probability of uniform approximation of Q by <1/8 on a fixed compact disk containing this union: force finitely many early independent complex Gaussian coefficients into small neighborhoods of those of Q (positive probability); the expectation of the absolute uniformly weighted tail Σ_{j>N}|a_j|R^j→0 for R<1, so with positive independent probability the tail sup is <1/16. These yield the desired full-support event.

On it, |F(z)|<1 for |z−z_j|≤r_m/4 and |F(z)|>1 for |z−z_j|=r_m, simultaneously m² disks. Restrict to the almost sure regularity event; the sublevel component containing the inner disk is contained inside outer disk, as any path leaving must cross the >1 boundary. It has a smooth compact outer boundary level circle enclosing the inner disk (finite compact regular curves and Jordan theorem); its Euclidean length at least 2π r_m/4, e.g. projection onto every direction has width≥2(r_m/4) and Cauchy perimeter formula on convex hull, or integrating angular winding about z_j gives length≥2π(r_m/4). Each disk gives a distinct component. Thus L≥m²(π r_m/2)=π c m/2 with positive probability for every m. Since E L finite, L cannot be constant; in fact its support is unbounded above. This uses classical approximation and full support, not a new giant arbitrary-single-loop tail claim. The source's original giant positive-probability statement remains credited.

## 7. Scope

The limit is the ranked arclength vector of the explicitly specified infinite hyperbolic GAF (unweighted iid complex coefficients); compactness and ℓ¹ convergence are new candidate conclusions. No inference of i.i.d. component lengths, independence from total count, distribution density, exact tail asymptotics, higher total moments, or other coefficient models. The no-crossing proof uses circular complex Gaussian joint density and derivative tails; real-coefficient Kac polynomials may require distinct work near the real line. No claim about components of rational Kostlan lemniscates, roots sampled independently, the deterministic extremal problem, or boundary behavior of F along arbitrary analytic paths. Two independent cold mathematical/source audits passed, with the preprint pinpoint and expected-length prior clarified.
