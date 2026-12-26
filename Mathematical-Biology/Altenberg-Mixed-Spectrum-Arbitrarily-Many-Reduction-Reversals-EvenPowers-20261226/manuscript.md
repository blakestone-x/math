# Arbitrarily many mixed-spectrum reduction reversals in Altenberg’s commuting reversible homotopy

**Post-audit status (December 26, 2026):** Two independent cold mathematical/source audits passed: [prior-audit.md](prior-audit.md), [energy-audit.md](energy-audit.md). Pre-status text SHA-256 0b8ade1308c3694a95c13d411f0921aa3e5be73934fbfaa2623816357291a63e. Historical candidate wording below refers to the internal pre-audit version; mathematical audit completion is documented. Novelty and external review remain outstanding. See [priority review](priority-screen.md).

Candidate companion, December 26, 2026. Primary Lee Altenberg, *The Evolution of Dispersal in Random Environments and The Principle of Partial Control*, arXiv:1106.4388v1 printed p16 after Corollary 19, and author-hosted expanded 2012 published version https://dynamics.org/Altenberg/FILES/Altenberg_Evolution-of-Dispersal_2012.pdf printed p22 after Corollary 37. Both explicitly ask whether the derivative with respect to m keeps its sign for all m at fixed α, and whether it can change sign more than once on the intermediate α interval. The expanded version labels the homotopy and hypothesis exactly Corollary 37; the preprint labels it Corollary 19. This companion answers both questions strongly in the actual strictly positive commuting reversible class, including the precise hypothesis that the derivative at α=1 is positive for all m. There is no dimension-independent bound on the number of α sign changes: for dimension 2k at least 2k−1 changes are possible at any prescribed fixed interior m. The same matrices can also have a unique strict negative-to-positive switch as m varies at a fixed intermediate α. We give a universal m-single-crossing classification, prior convexity credited, and a finite n² upper on isolated α zeros; no claim optimal count in fixed dimension.

Prior: source Thm16 (published Thm33) and Cor24/Lemma25 (preprint p20) already establish spectral signs at pure-sign extremes and convexity in m for commuting reversible matrices, by the canonical Rayleigh form. The at-most-single m switch follows immediately from that prior convexity and is not claimed new. The actual strict reversal construction, unbounded α reversals despite endpoint assumption and uniform m positivity at α=1, is the candidate distinctive result. It uses standard simple symmetric eigenvalue perturbation. The parent all-matrix tree polynomial and common-reversible classification exact SHA1a1528412a16f050b6402d54923c8f0f6c3e904d9f82459041dd701f3484182f, 20660B, independently mathematically audited. Exact author source and conventional searches found no equivalent mixed-sign construction; priority provisional. No separate original Open Question count, no claim biological data or dynamical selection beyond literal spectral question.

## 1. Model and statements

For n≥2 let P,Q be strictly positive symmetric stochastic n×n matrices commuting with each other, D positive nonscalar diagonal, and write

    P_α=(1−α)I+αP,
    Q_m=(1−m)I+mQ,
    F(α,m)=ρ(P_α Q_m D), G(α,m)=∂_m F(α,m).                 (1)

Parameters α,m∈[0,1]. All matrices P,Q symmetric so original column-stochastic convention holds as well. For α>0 or m>0, P_α Q_m strictly positive, symmetric by commutation, and similar under D to H(α,m)=D^{1/2}P_α Q_m D^{1/2}. Its PF is the simple largest eigenvalue; derivatives on [0,1] refer to analytic eigenvalue continuation whenever simple. At (0,0) degeneracy might occur for tied maximum D entries; we do not rely on that corner. The general common-reversible version is equivalent after the diagonal stationary similarity.

**Theorem A (unbounded α reversals).** Given any integer k≥2 and any fixed m0∈(0,1), there are positive rational symmetric stochastic commuting P,Q of order 2k and positive nonscalar rational diagonal D such that:
- G(1,m)>0 for every m∈[0,1], exactly the source Cor19/Cor37 hypothesis and even its m=0 endpoint;
- for 2k strictly ordered parameters 1/2<α_1^-<α_1^+<α_2^-<α_2^+<...<α_k^-<α_k^+<1, G(α_i^-,m0)<0<G(α_i^+,m0) for every i;
- consequently the analytic function α↦G(α,m0) changes sign at least 2k−1 times in (1/2,1), all inside any intermediate region [α0,α1] having the source's unanimous low/high sign property;
- for the same P,Q,D, some α in (1/2,1) has G(α,m0)<0 and G(α,1)>0, i.e. both signs occur in m at one fixed α. In fact at that α there is exactly one switch from negative to positive, a strict interior minimum of F(α,·).

Moreover Q can be chosen positive semidefinite (it need not have negative eigenvalues), and the mixed spectrum of P has k negative eigenvalues and k positive eigenvalues including 1. The construction works with thresholds a_i in any prescribed open subinterval of (1/2,1). All sign inequalities strict, so survive sufficiently small perturbations in the commuting positive symmetric class; the endpoint all-m sign also persists by compactness.

**Theorem B (m shape and universal sign phases).** For any pair of commuting reversible irreducible P,Q with common stationary distribution, whenever the affine-in-m family P_α Q_m is irreducible throughout [0,1] at a fixed α>0 (e.g. positive P,Q as above) and D is fixed positive, either F(α,·) is affine (including constant) or F''_{mm}>0 everywhere. Hence G is constant or strictly increasing. Its two endpoint signs give the full m-profile; if G(α,0)<0<G(α,1), it has a unique zero and strict global interior minimum; if an endpoint derivative is zero the affine or strict classification distinguishes strict monotonicity with endpoint tangency. No positive-to-negative switch or multiple m reversals possible.

For universal-in-D behavior at fixed α, if p_i,q_i are joint eigenvalues on nonstationary modes, Q irreducible means q_i<1. Thus the common reversible classification implies all nonscalar D have strictly negative G throughout m iff 1−α(1−p_i)>0 for all nonstationary i; weak nonincreasing iff these are all ≥0. Reverse signs analogous (strict positive iff all <0, weak nondecreasing iff all ≤0). In mixed-sign regime, for each fixed m where irreducible one can realize both signs by suitable positive nonscalar diagonals. This is an immediate specialization of the parent theorem (and prior source sufficient pure signs), not a separate contribution. It clarifies why fixed-D α sign profiles in Theorem A are not universal-in-D assertions.

**Finite dimension bound.** For fixed m0 and fixed finite dimension n in the positive symmetric commuting model, either G(α,m0) is identically zero or it has at most n² distinct zeros for α in (0,1), by a simple algebraic polynomial intersection argument in §6. Thus our unbounded theorem is across dimension; it does not assert infinite oscillations in one fixed finite matrix or optimal upper bound.

## 2. Two-state block derivative

Let J_2=(1/2)11ᵀ on R², K_2=I_2−J_2 positive semidefinite orthogonal projector onto 1⊥. Fix r∈(1,2), and define the strictly positive symmetric stochastic P_r=J_2+(1−r)K_2 and Q_0=J_2. Their two eigenvalues are 1 and 1−r<0 for P_r, and 1,0 for Q_0. Both commute. For any α,m in [0,1],

    [(1−α)I+αP_r][(1−m)I+mQ_0]
      =J_2+ z K_2,      z=(1−m)(1−α r).                        (2)

For 0<η<1 let D_η=diag(1,η) and

    f_η(z)=λ_max(D_η^{1/2}(J_2+zK_2)D_η^{1/2}).

On −1<z<1 the underlying transition block is strictly positive and simple PF. The two-state matrix is explicitly

    H_η(z)= (1/2) [[1+z, √η(1−z)],
                    [√η(1−z), η(1+z)]].

Its derivative in z is nonnegative quadratic form by K_2. If y(z)>0 unit PF, then

    f_η'(z)=yᵀ D_η^{1/2} K_2 D_η^{1/2}y
           = (y_1−√η y_2)²/2 >0.                               (3)

Strictness: equality would force D_η^{1/2}y proportional to 1. Then H_η y proportional to D_η^{1/2}1, while its eigenvector y proportional to D_η^{-1/2}1, so D_η scalar, impossible. Thus any positive scaling sD_η has block spectral radius s f_η(z) and derivative

    ∂_m [s f_η((1−m)(1−α r))]
       = s(α r−1) f_η'(z),                                      (4)

strictly negative when α<1/r, positive when α>1/r and zero at equality. At α=1, z∈[1−r,0] compact strictly inside (−1,1); (3) proves derivative bounded below by a positive constant uniformly in m∈[0,1] for each fixed η,s,r.

As η↓0, H_η(z) converges uniformly on z∈[−1,1] to diag((1+z)/2,0), so by variational continuity

    f_η(z)→(1+z)/2 uniformly on [−1,1].                         (5)

The use of η=0 is only to predesign the strict envelope gaps; all actual matrices have η>0, and all spectral derivatives use strict (3). This removes any numerical or singular-diagonal assumption.

## 3. Designing (2k-1) sign changes at fixed m

Fix any m0∈(0,1), β=1−m0∈(0,1). Choose thresholds 1/2<a_1<...<a_k<1 all rational (and, if desired, all inside any prescribed open subinterval of (1/2,1)). Put r_i=1/a_i, hence 2>r_1>...>r_k>1. Choose rational crossings x_i strictly between a_i and a_{i+1}, i=1,...,k−1; also take x_0=1/2,x_k=1. These are strictly ordered; a_i∈(x_{i−1},x_i). Choose rational scale s_1=1 and for the moment real positive scales recursively

    s_{i+1}=s_i [1+β−β r_i x_i]/[1+β−β r_{i+1}x_i].            (6)

Both numerator and denominator positive, as r_i<2, α≤1, β<1 ⇒ 1+β−βr_iα>1−β>0. Since r_i>r_{i+1}, s_{i+1}<s_i. Define limiting lines

    ℓ_i(α)= (s_i/2)[1+β−β r_i α].                               (7)

Adjacent ℓ_i,ℓ_{i+1} meet exactly at x_i by (6); slope of ℓ_i is strictly more negative because s_i r_i>s_{i+1}r_{i+1}. Thus ℓ_i>ℓ_{i+1} for α<x_i and reversed for α>x_i. For α∈(x_{i−1},x_i), chaining adjacent strict comparisons to all earlier and later indices shows ℓ_i strictly exceeds every other line. This gives the exact ordered upper envelope. No undesired nonadjacent crossing can affect that interval.

Pick rational samples α_i^-∈(x_{i−1},a_i), α_i^+∈(a_i,x_i); strict margins positive. Also pick α_*∈(x_1,a_2), which can be the same as α_2^-; later used for m reversal. At all these finitely many samples chosen dominant line has a positive finite gap. If m0 rational the scales in (6) rational. If fixed m0 irrational, choose rational positive s_i arbitrarily close to (6), preserving their strict descending order and every strict sampled dominance gap (finitely many continuous strict inequalities). Thus in both cases take rational s_i.

Set block matrices on R^{2k}

    P^0=diag(P_{r_1},...,P_{r_k}),
    Q^0=diag(J_2,...,J_2),
    D=diag(s_1D_η,...,s_kD_η).                                   (8)

Initially P^0,Q^0 are reducible across blocks but each block strictly positive and symmetric. They commute with each other and with J_N=11ᵀ/N, N=2k, because stochastic doubly stochastic symmetry gives P^0 J_N=J_N P^0=J_N, same for Q^0. At m=m0 the block radii in (8) are

    F_i^0(α,m0)=s_i f_η(β(1−α r_i)).

By (5), as η↓0 these converge uniformly to the corresponding lines (7) with the chosen scales. The sampled dominance gaps therefore persist for all sufficiently small rational 0<η<1. Fix such η. At each sampled α_i^± and α_*, the global unperturbed weighted symmetric matrix has unique maximizing block i (2 at α_*), and that block has simple largest eigenvalue and all others strictly lower. Hence the full largest eigenvalue simple at these finitely many parameters despite reducibility, with derivative in m given exactly by (4) for that maximizing block. Alternatively use continuity of block radii near the sample to ensure same block and then differentiate. In particular at m0 we obtain strictly alternating negative and positive G at α_i^±. These signs have nonzero magnitude for fixed η>0 and α_i^±≠a_i, although that magnitude need not uniform as number of blocks increases.

For later uniform positivity at α=1, every block has

    ∂_m F_i^0(1,m)=s_i(r_i−1) f_η'((1−m)(1−r_i))>0

for all m∈[0,1], with positive lower bound c_* common to the finitely many blocks by compactness and (3). At α=1 the largest block can change with m; no assumption of unique winning block uniformly and no differentiability of the reducible maximum at ties is used.

## 4. Strictly positive commuting irreducible perturbation and Corollary 37 hypothesis

For ε>0 define

    P^ε=(1−ε)P^0+ε J_N,
    Q^ε=(1−ε)Q^0+ε J_N.                                         (9)

Both strictly positive symmetric stochastic for ε∈(0,1), commute by the observations above, and Q^ε positive semidefinite (convex sum of orthogonal block and global projectors). Their explicit joint eigen decomposition on orthogonal subspaces: global constant direction eigenvalue1 both; k−1 interblock constant directions summing zero eigenvalue1−ε both; k within-block alternating directions individually P eigenvalue (1−ε)(1−r_i)<0 and Q eigenvalue0. Thus P has exactly k positive and k negative eigenvalues, mixed for k≥2. All actual data rational for ε rational.

At finitely many sampled interior parameters (α_i^±,m0),(α_*,m0), unperturbed simple largest eigenvalue and derivative continuity imply that their strict derivative signs persist for sufficiently small ε. The perturbed positive H(α,m) has simple largest eigenvalue everywhere on these interior domains. In particular G(α,m0) is real analytic in α on (0,1) and the alternating signs force ≥2k−1 distinct sign reversals: each disjoint interval between successive α_i^± samples has endpoints of opposite sign; a continuous real analytic nonzero function must cross from one sign to the other somewhere inside. This gives arbitrarily many as k grows.

We must verify the actual source Cor19/Cor37 hypothesis at α=1 simultaneously for all m, not only selected examples. For ε>0 let y^ε(m) unit positive Perron vector of H^ε(1,m)=D^{1/2}P^ε Q_m^ε D^{1/2}, where Q_m^ε=(1−m)I+mQ^ε. Then

    G^ε(1,m)=(y^ε(m))ᵀ D^{1/2} P^ε(Q^ε−I)D^{1/2} y^ε(m).     (10)

Assume for contradiction there are ε_j↓0 and m_j∈[0,1] with G^{ε_j}(1,m_j)<c_*/2, where c_* above. Pass to subsequence m_j→m, y^{ε_j}(m_j)→y unit using compactness. H^ε matrices converge to block diagonal H^0(1,m), so by continuous largest eigenvalues and eigenvector equation y lies in its top eigenspace. That top eigenspace is direct sum of the simple highest eigenspaces of precisely the maximizing blocks: write y=(c_i y_i)_i over those blocks with Σ c_i²=1 and positive unit block top y_i (coefficients could be zero; sign irrelevant). Since derivative matrix in (10) converges to block diagonal derivative matrix, limiting quadratic form is Σ c_i² ∂_m F_i^0(1,m)≥c_*. Contradiction. Thus all sufficiently small ε give G^ε(1,m)≥c_*/2 uniformly on closed [0,1]. Choose one small rational ε simultaneously preserving all finite sampled signs and this uniform positive bound.

At α<1/2, all nonstationary P_α eigenvalues positive since P positive eigen minimum>−1. Then for every nonscalar D, source pure-sign reduction applies at m∈(0,1] (or see §6). By continuity and uniform α=1 positivity there is also a high-α interval with positive derivative for all m. This verifies exactly source extreme-regime conditions. In any pair α0,α1 with unanimous low/high signs as in Cor37, every observed sign reversal at fixed m0 must lie inside [α0,α1], since both outer regions have fixed strict sign. Not just in an unrelated parameter setting. The construction can place all sample points and crossings in any prescribed open subinterval of (1/2,1) by initial threshold choices and samples just before/after thresholds.

## 5. Same matrices exhibit both signs as m varies

Keep k≥2 and α_*∈(x_1,a_2), as above. At m0 block2 is unique maximum and α_*<a_2, so its derivative is strictly negative, which persists after (9). At m=1, every unperturbed block radius equals s_i f_η(0), and s_1>s_2>...>s_k so block1 uniquely wins. Since α_*>x_1>a_1, its derivative by (4) is positive at m=1 (analytic derivative from left); this sign also persists at sufficiently small ε. Choose ε in §4 smaller if needed. Therefore for identical positive commuting matrices and fixed α_*, G(α_*,m0)<0<G(α_*,1). Continuity also gives negative and positive interior m values.

For fixed α, H(α,m) affine symmetric with simple highest eigenvalue whenever family irreducible. The spectral radius equals largest eigenvalue, convex by source preprint Cor24/Lemma25 for commuting symmetrizable families. Hence derivative nondecreasing. More precise either H'(m)=K fixed, and at any m with f''(m)=0 the simple eigenvalue perturbation formula

    f''(m)=2 Σ_{j≥2} |y_jᵀ K y|²/(f−λ_j)

forces K y proportional to y (denominators strictly positive). H(s)y = [f(m)+(s−m)(yᵀ K y)]y for every s; since y positive, irreducibility and nonnegativity identify it as Perron vector all along family. Thus f affine. If f is not affine, f''>0 everywhere (including one-sided endpoints), so derivative strictly increasing. This yields Theorem B fixed-D taxonomy: check the two endpoint derivative values; if equal, the function is affine and their sign decides monotonicity (constant if zero). Otherwise derivative strictly increases; both ≤0 gives strict decrease except possibly zero at right, both ≥0 strict increase except possibly zero at left, and if f'(0)<0<f'(1) exactly one interior root and strict global minimum. This last possibility occurs for our same matrices at α_* by sign checks. The at-most-one-m-switch implication of convexity is entirely prior, but the actual strict mixed m behavior under the original endpoint hypothesis is constructive here. We do not claim nonreversible m-convexity.

## 6. Universal sign criteria and finite-dimensional zero bound

For common reversible commuting P,Q transform to symmetric by positive stationary similarity. They are simultaneously orthogonally diagonalizable with common first stationary unit vector u, eigenvalues (p_i,q_i), p_1=q_1=1. The common reversible difference between endpoints m=0 and m=1 at a fixed α has nonstationary eigenvalues (1−α+α p_i)(1−q_i). Irreducibility of Q means q_i<1 for i≥2, even if periodic. The parent theorem on common-reversible affine families implies universal weak/strict decrease exactly PSD/positive definite on u⊥ of that difference, giving Theorem B criteria; universal weak/strict increase similarly. At a fixed (α,m) with M symmetric nonnegative irreducible, for any positive x one may choose D_i=x_i/(M x)_i so H=D^1/2 M D^1/2 has positive unit-normalized Perron vector proportional to D^-1/2 x. Its derivative sign equals sign xᵀ (∂_m M)x. The derivative matrix annihilates u, so for any joint eigenmode w⊥u adding a small signed multiple to u yields positive x and the quadratic sign of that mode. Therefore if 1−α+αp_i has both signs among nonstationary i, at any fixed m there exist nonscalar D giving both derivative signs. This is an immediate corollary, not an assertion any given D has both signs. Source's pure positive/negative sufficient signs long prior, parent theorem gives the exact iff.

For fixed m=m0 and real matrix data, let χ(α,z,m)=det(z I−P_α Q_m D), characteristic polynomial. At m0, χ0(α,z) has total degree≤n in (α,z), monic in z. Let g be its irreducible real polynomial factor that contains the simple Perron branch for α∈(0,1); it is unique and contains branch globally by prior open/closed simple-root argument. Set B(α,z)=∂_m χ(α,z,m0), polynomial in α,z of total degree≤n, as derivative of entries affine in α does not increase degree. Along branch, G=−B(α,F)/χ_z(α,F,m0), with denominator nonzero. If B identically zero or g divides B, G identically zero. Otherwise g and B have no common nonconstant factor in real polynomial ring, hence also no common complex factor (a complex factor and its conjugate can be normalized to yield a real common factor; equivalently use nonzero resultant in real rational function field). By Bézout bound their complex common points are finite with count ≤deg(g) deg(B)≤n², counting distinct points below intersection multiplicities. Each α with G=0 produces a different point on the branch. Thus ≤n² zeros on (0,1). This is only a broad finite-dimensional upper, not sharpness of n². It is compatible with our linear-size construction giving at least n−1 sign changes in even dimension.

## 7. Scope

Both literal questions after the source's Corollary 19 (preprint) / Corollary 37 (published) receive explicit answers under the exact hypothesis: derivative sign can vary with m (at most once, known convexity; actual example above), and as α varies it can change sign more than once, arbitrarily often as dimension grows despite unanimous signs at the two ends. No claim optimal finite-dimensional maximum, no new first result on pure sign spectra or prior convexity, and no general nonreversible mixed-sign classification. The matrices are finite exact rational positive commuting symmetric stochastic and their growth diagonal rational nonscalar, so no reducible or asymptotic diagonal artifact. The limiting block mechanism is backed by strict finite sample gaps and uniform all-m endpoint continuity, not numerical conjecture. The theorem remains candidate pending independent cold audits and contemporary priority check.
