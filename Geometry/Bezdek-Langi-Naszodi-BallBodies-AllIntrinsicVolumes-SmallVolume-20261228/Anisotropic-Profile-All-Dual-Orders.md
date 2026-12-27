# Universal anisotropic extremal parabolic lens and all dual intrinsic-volume asymptotics

Companion to [the exact all-n, all-k small-volume reverse-isoperimetric result for r-ball bodies](README.md). That theorem addresses Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, arXiv:2411.10302v2 June 30, 2025, https://arxiv.org/html/2411.10302, Problem 3.8, published DAM382 (2026),60–82, DOI 10.1016/j.dam.2025.11.040. We use its explicit all-k beta constant, unique isotropically rescaled k-disk limit shapes, variance-inball lemma and John localization. New here is complete anisotropic limit shape of every near-optimizer. Additionally we give an exact leading deficit for every dual intrinsic-volume order 1≤j≤n in the nearby Problem 3.5, and show the next possible quadratic term at the thin-body scale vanishes. The exact alternating mixed-volume transfer was independently observed by another research lane using the classical ball-summand identity. These are small-volume asymptotics, not finite-volume optimizer uniqueness claims.

Earlier work explicitly credited: the survey Proposition 3.2(6) gives K+(−K^r)=rB, Problem 3.5 asks the dual minimum for n>2; Remark 3.6 credits the full planar dual result to reference [25], and our planar asymptotic is not a first solution there; Problem 3.8 asks the ordinary reverse maximum. Theorem 3.7 credits complete finite-volume surface-area solutions in n=2,3. Drach–Tatarko arXiv:2511.11901v1 Theorems A–C, https://arxiv.org/html/2511.11901, concern fixed-inradius and fixed-circumradius, distinct from the present volume normalization. Bezdek's spindle circumradius volume minimization is prior (survey Theorem 3.13); containment of the diameter spindle here suffices. Standard ball duality, John ellipsoids, intrinsic volumes, mixed volumes, and support-function representation of V_1 are classical. The direct source and repository searches are those of the base manuscript; indexed exact subject searches found no matched anisotropic near-optimizer or full dual small-volume expansion. No novelty claim for the algebraic alternating mixed-volume identity independently of its application is made.

## 1. Normalizations and claims

Fix n≥2, 1≤k<n, r>0, p=n−k, q=2n−k. Use κ_j, V_j and A_r as in the base theorem; V_j are intrinsic volumes in the standard Steiner convention. Let

    L = κ_p κ_k (k/2) B(k/2,p+1) / (2r)^p,
    b=L^(−1/q),   C_{n,k,r}=κ_k b^k,
    P_b = { (x,y)∈R^k⊕R^p : |x|≤b, |y|≤(b²−|x|²)/(2r) }.

Here P_b is a full-dimensional compact convex set since the nonnegative fiber radius is concave over the k-disk. Its volume is exactly 1 by the polar beta integral. The base theorem gives M_{n,k,r}(v)~C_{n,k,r}v^(k/q) for the maximum of V_k at volume v.

**Anisotropic limit theorem.** Let v_i↓0 and K_i∈A_r with |K_i|=v_i, V_k(K_i)/(C_{n,k,r} v_i^(k/q))→1. Set a_i=v_i^(1/q). There exist translations and orthogonal rotations of each K_i for which the anisotropically scaled bodies

    diag(a_i^(-1) I_k, a_i^(−2) I_p) K_i

converge in Hausdorff distance to P_b. Conversely the r-ball hulls of shrinking k-disks, adjusted to exact volumes, give this limit and are near-optimal. The claim holds for the full original nonsmooth class, every n,k. No rate of anisotropic convergence is asserted.

**All dual orders with zero quadratic term.** For the r-dual K^r=∩_{x∈K}(x+rB) and any 1≤j≤n, put

    m_j(v)=inf { V_j(K^r): K∈A_r, |K|=v },
    A_{n,j,r}= [binom(n,j)/κ_{n−j}] j r^(j−1) κ_{n−1}/n.

Then with a=v^(1/(2n−1)),

    M_{n,1,r}(v)=C_{n,1,r} a + o(a²),                          (1)
    m_j(v)=V_j(rB)−A_{n,j,r} C_{n,1,r} a + o(a²).            (2)

Every leading-deficit-optimal sequence for any dual order (i.e. V_j(K_i^r)−m_j(v_i)=o(a_i)) must be leading-optimal for V_1 of the original bodies, hence after anisotropic scaling by long-axis a_i and transverse a_i² it has the same universal spindle profile P_b at k=1. Conversely every leading-optimal V_1 sequence is leading-deficit-optimal for every dual order. No third-order coefficient or sign of the o(a²) correction is asserted.

## 2. Compactness and variance transfer at anisotropic scale

By the base theorem's John localization, after translating the common ellipsoid center and rotating the axes of any near-optimal K_i, its top k ellipsoid axes are each comparable to a_i and remaining p axes each comparable to a_i². Indeed V_k(K_i)≈a_i^k, diameter D≈a_i, the diameter-variance ball gives a shortest-axis lower bound ≳D², and the volume product supplies the matching uppers. Thus the anisotropic images C_i are uniformly bounded and each contains a fixed positive-radius Euclidean ball (after John normalization). Their volume is exactly 1, because scaling determinant is a_i^(-k−2p)=v_i^-1.

Take any subsequence; by Blaschke compactness it has a further subsequence C_i→C, a full-dimensional compact convex body with |C|=1. Its projection S onto the first k coordinates is the limit of the top-plane projections scaled by a_i. By the base theorem's sharp coefficient and unique minimizer of I_p, S is a k-dimensional disk of radius b (possibly shifted); after shifting x-coordinates assume S=bB^k. Such a shift is a physical translation by a_i times its displacement.

For any finite family (x_l,y_l)∈C and weights λ_l forming a convex combination, approximate each point by (x_{l,i},y_{l,i})∈C_i. The original points in K_i have coordinates (a_i x_{l,i}, a_i² y_{l,i}), with squared variance

    W_i = a_i² ∑λ_l |x_{l,i}−x̄_i|²
            + a_i^4 ∑λ_l |y_{l,i}−ȳ_i|².

The exact variance lemma says K_i contains the ordinary n-ball at this physical barycenter of radius r−sqrt(r²−W_i)≥W_i/(2r). In particular the transverse p-ball at the same top-coordinate barycenter is included. Under anisotropic scaling this transverse ball has radius at least W_i/(2r a_i²), which tends to ∑λ_l |x_l−x̄|²/(2r). Hausdorff closedness yields the exact property

    {x̄} × [ ȳ + (∑λ_l |x_l−x̄|²/(2r)) B^p ] ⊂ C.       (3)

This holds for every such finite mixture by separately choosing approximating points for the given mixture. It is not an assertion that the anisotropic limit itself is an r-ball body.

## 3. Equality of fibers forces an affine center map

For each x∈S=bB^k choose a convex combination of disk-boundary points x_l with mean x. Every boundary point has a nonempty fiber in C by compactness; choose arbitrary lifts y_l. Each such mixture has projected variance exactly b²−|x|². By (3) the actual transverse fiber C_x contains a p-ball of radius R(x)=(b²−|x|²)/(2r).

For interior x this radius is strictly positive. Thus |C|≥∫_S κ_p R(x)^p dx=1 by the chosen b; equality follows from |C|=1. Fubini gives exact equality of volumes for almost every interior fiber. For all interior x, convex fibers vary continuously in Hausdorff distance. Upper semicontinuity follows from compactness. For lower semicontinuity, given x_i→x and y∈C_x, write x_i=(1−ε_i)x+ε_i z_i with ε_i→0 and z_i∈S (e.g. ε_i=sqrt(|x_i−x|), using interiority); choose any bounded lift w_i∈C_{z_i}. Then (1−ε_i)y+ε_i w_i∈C_{x_i}, uniformly within O(ε_i) of y. This proves the lower inclusion uniformly in y, and hence continuity. Volume of convex fibers is continuous. Thus every interior fiber has exactly its disk's volume. A compact convex set containing a full-dimensional closed ball of the same volume equals that ball; otherwise a strictly exterior point and interior points of the ball give a positive-volume part outside. Consequently every interior fiber equals a unique disk C_x=f(x)+R(x)B^p.

Every boundary fiber is also a singleton. Fix boundary x and opposite boundary −x and choose any lift w of −x. For two lifts y,y' of x, averaging with w at the origin in E gives by (3) transverse balls of radius b²/(2r) in the center fiber C_0. That fiber already equals a ball of this radius; both disk centers must equal its center f(0), forcing y=y'. Denote the unique boundary lift by f(x) as well.

For every finite combination of boundary points x_l with mean x∈S, (3) gives the disk centered at ∑λ_l f(x_l) with the full radius R(x). It must coincide with the actual fiber, so

    f(x)=∑λ_l f(x_l).                                        (4)

At mean x on the boundary this holds as the disk boundary point is extreme, and the mixture must be supported only at it. For arbitrary x,x'∈S and t∈[0,1], choose boundary representations, combine their weights and apply (4) to their new mean. This gives Jensen affinity

    f((1−t)x+t x')=(1−t)f(x)+t f(x').

Because C is compact f is bounded; Jensen affinity on a full-dimensional convex set makes it affine. Thus f(x)=A x+z_0 with a linear A:R^k→R^p, and the full limit body equals

    C={ (x,y): |x|≤b, |y−A x−z_0|≤(b²−|x|²)/(2r) }.        (5)

## 4. Remove the residual affine shear by a physical rotation

The constant transverse shift z_0 is removed by physical translation (0,a_i² z_0). Before anisotropic scaling apply the orthogonal rotation

    Q_i=exp(a_i M),   M = [ 0       A^T
                           −A      0 ].

This skew-symmetric matrix gives genuine Euclidean rotations, not arbitrary affine changes of metric. On physical vectors (a_i x,a_i² y) in uniformly bounded anisotropic coordinates, the top component divided by a_i is x+O(a_i²), and the bottom component divided by a_i² is y−A x+O(a_i²). Expand exp: first-order top correction is a_i A^T times a_i² y = O(a_i³); second-order top correction O(a_i³); first-order bottom correction is −a_i A times a_i x = −a_i² A x; the remaining bottom terms are O(a_i^4). Thus the scaled transformation converges uniformly on bounded sets to the shear (x,y)↦(x,y−A x). Together with translation, the subsequential limit (5) becomes precisely P_b.

For the entire sequence, choose translations and rotations realizing the infimum Hausdorff distance of the anisotropic image to P_b up to 1/i. If these infimum distances did not tend to zero, a subsequence bounded below positively would possess a further John-normalized limit by compactness; the preceding rigid motions give distances tending to zero on that further subsequence, contradiction. Hence the full sequence can be aligned to converge to P_b.

The converse uses r-ball hulls of shrinking k-disks: their fiber formula sqrt(r²−|x|²)−sqrt(r²−b_i²) for |x|≤b_i yields the parabolic radius upon scaling, uniformly on the disk. Choose b_i by continuous strictly increasing volume from zero given by the explicit formula, so the volume is exactly prescribed. The base theorem confirms their leading optimality. All anisotropic assertions follow.

## 5. Absence of a quadratic term for the ordinary mean-width maximum

Specialize to k=1, set a=v^(1/(2n−1)), b=C_{n,1,r}/2. The intrinsic volume V_1 of a segment equals its length. For any leading-optimal sequence put K_i in canonical alignment as in Section 4. Let I_i be its projection onto the long coordinate line. Write scaled interval endpoints ℓ_i→−b, r_i→b, so the physical interval is [a_iℓ_i,a_i r_i]. All transverse coordinates of K_i are O(a_i²).

We claim

    V_1(K_i)−V_1(I_i)=o(a_i²).                               (6)

For a fixed unit direction u=(u_1,u_⊥) with u_1>0, choose a lift (a_i r_i,a_i² y_i) of the projected right endpoint. Every such scaled lift y_i tends to zero by compactness and convergence to P_b, whose limit endpoint fiber is the singleton zero. Thus the lower support difference satisfies

    [h_{K_i}(u)−h_{I_i}(u)]/a_i² ≥ y_i·u_⊥ → 0.

For the upper choose an actual maximizing point (a_i x_i,a_i² z_i). Bounded transverse coordinates and the preceding endpoint lower bound give r_i−x_i=O(a_i) for this fixed u (compare support costs and divide by a_i u_1). Thus x_i→b, and compactness again implies z_i→0 because the limit endpoint fiber is zero. The normalized support difference is at most z_i·u_⊥→0. For u_1<0 repeat with the left endpoint. The equator u_1=0 has surface measure zero. In all directions the support difference has absolute value at most C a_i² since every point is that close to its projection, and every projection has such a lift. Dominated convergence gives (6) using

    V_1(K)=[n κ_n/κ_{n−1}] ∫_{S^(n−1)} h_K(u) dσ(u),

with normalized sphere probability σ.

Every r-ball body of diameter D contains the r-ball spindle which is the r-ball hull of the diameter pair. By the explicit hull fiber formula at k=1, the volume of this spindle with half-length d=D/2 is

    V_spindle(d)=L d^(2n−1)(1+O(d²))

as d↓0. Indeed uniformly for |x|≤d its transverse radius is (d²−x²)/(sqrt(r²−x²)+sqrt(r²−d²))=(d²−x²)/(2r)(1+O(d²)). Its volume is strictly increasing and continuous in d by the same geometry. Therefore every K of volume v satisfies

    D≤2 d(v)=C_{n,1,r} a + O(a³),

with d(v) the unique spindle half-length of volume v. The base uniform bound gives D=O(a), so inversion is on the small-d branch. The equal-volume spindle has V_1≥2d(v) by containing the segment.

For an arbitrary sequence nearly attaining M_{n,1,r}(v) within o(a²), the base theorem makes it leading-optimal. Its projected interval length is ≤D, so (6) gives V_1≤C_{n,1,r} a+o(a²). The equal-volume spindle lower bound gives M≥C a−O(a³). Taking arbitrary v_i→0 proves (1); the exact positive-volume maximizer and any third-order term remain unclaimed.

## 6. Full dual asymptotics from classical Minkowski algebra

The prior ball-summand identity K+(−K^r)=rB is equivalent to K^r+(-K)=rB by symmetry of B. Standard multilinearity of mixed volumes gives the exact finite alternating identity

    V_j(K^r)
      = binom(n,j)/κ_{n−j} ∑_{l=0}^j (−1)^l binom(j,l)
           r^(j−l) [κ_{n−l}/binom(n,l)] V_l(K).              (7)

Here V_0(K)=1. No actual negative-body Minkowski sum is needed: expand the mixed volume of support functions using h_{K^r}=r−h_{−K}, or apply binomial inversion to the genuine identity K^r+(-K)=rB. The normalization is V(K[l],B[n−l])=κ_{n−l}V_l(K)/binom(n,l); reflection leaves intrinsic volumes invariant. Thus l=0 gives V_j(rB), l=1 gives −A_{n,j,r} V_1(K).

For any K of volume v, uniformly D=O(a) with a=v^(1/(2n−1)), from diameter-spindle containment. Monotonicity, translation invariance and containment in a radius-D ball give V_l(K)≤C D^l. Hence

    V_j(K^r)=V_j(rB)−A_{n,j,r} V_1(K)+O(a²)                 (8)

uniformly. The leading base V_1 theorem immediately gives the leading m_j deficit, and characterizes dual leading-deficit-optimal sequences exactly as leading-optimal V_1 sequences since A_{n,j,r}>0. This is the independently corroborated mixed-volume transfer.

For the refined o(a²) remainder, any sequence of dual near-minimizers within o(a²) is leading-deficit-optimal by (8), hence leading-optimal for V_1. John's localization has one long axis O(a) and all remaining axes O(a²). The box intrinsic-volume estimate from the base theorem then gives

    V_l(K)=O(a^(2l−1))   for each l≥2

on all these sequences. Thus higher terms in (7) are O(a³)=o(a²). Using (1) yields

    V_j(K^r) ≥ V_j(rB)−A_{n,j,r} C_{n,1,r} a+o(a²)

along every such near-minimizing sequence. For a matching upper bound choose K nearly attaining M_{n,1,r}(v) within o(a²), which also has V_l=O(a^(2l−1)). Then (7) and (1) give the matching upper asymptotic. This proves (2) along all v→0.

Every leading-deficit-optimal original K consequently has the canonical anisotropic parabolic spindle limit at k=1. This completes the all-dual-order small-volume answer to Problem 3.5 and strengthens the ordinary reverse leading shape to the full anisotropic tube profile. No exact optimizer at a specified finite v is asserted. Two independent cold mathematical/source audits passed. External review and priority remain provisional.
