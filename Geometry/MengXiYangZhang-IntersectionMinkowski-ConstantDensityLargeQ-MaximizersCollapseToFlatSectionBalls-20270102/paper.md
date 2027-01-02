# Large-index constant-density intersection Minkowski solutions collapse to flat unit section balls

## Abstract

For every section dimension 1≤k<n, the ordinary and cone intersection Minkowski problems admit nonball origin-symmetric solutions with exactly the same constant density as the Euclidean ball at all sufficiently large indices q, by the mean-normalized variational construction in a separate companion. We determine their large-index shapes. Every maximizer of the qth affine section moment at fixed arithmetic or geometric mean support converges, up to rotation, to an explicit flat k-ball. After rescaling the maximizers to have the same ordinary or cone measure as the Euclidean unit ball, both corresponding families collapse to a flat k-dimensional **unit** ball. The proof also gives the exact limiting normalized optimal value, through sharp maximum-section inequalities on the compact limiting class.

## 1. Setting and theorem

Let n≥2 and 1≤k<n, with σ spherical probability and ν rotation-invariant probability on G(n,k). Define
\[
W_{k,q}(K)=\int_{G(n,k)}\int_{E^\perp}
|K\cap(z+E)|_k^q\,dz\,d\nu(E),\qquad d_q=n+k(q-1).
\tag{1}
\]
This is the intersection integral of Meng–Xi–Yang–Zhang, *Intersection Measures and Their Minkowski Problems*, arXiv:2612.03201v1, Eqs. (1.2) and (3.1). For p=1,0 respectively define arithmetic and geometric mean support
\[
m_1(K)=\int h_K\,d\sigma,\qquad
m_0(K)=\exp\int\log h_K\,d\sigma
\tag{2}
\]
on nonzero origin-symmetric compact convex sets; the logarithm has integrable equatorial singularities even on lower-dimensional bodies. Let
\[
M_{p,q}=\max\{W_{k,q}(K):K=-K,\ K\text{ compact convex},\ m_p(K)=1\}.
\]
For q>1 this maximum exists, is positive, and all maximizers have nonempty interior. These facts and the constant-data variational characterization are proved in the separate companion *Constant-density nonuniqueness of intersection and cone intersection measures in every section dimension*; we recall the compactness estimates below. Its immutable link is https://github.com/blakestone-x/math/blob/cc4c817e4bb851d3ce07da497f3b4a9b09bb7e03/Geometry/MengXiYangZhang-IntersectionMinkowski-ConstantDensitySymmetryBreaking-AllSectionDimensions-ChordBifurcation-20270102/paper.md . We use exactly the source normalization, with \(F_{k,q}\) the ordinary first variation measure and \(G_{k,q}=h_KF_{k,q}/d_q\) the cone measure.

Let a fixed k-plane be E and \(\Theta\sim\sigma\), and put
\[
a_1=\mathbb E|P_E\Theta|,\qquad
a_0=\exp\mathbb E\log|P_E\Theta|.
\tag{3}
\]
The constants are independent of E and are positive. In Gamma/digamma notation they are
\[
a_1=\frac{\Gamma((k+1)/2)\Gamma(n/2)}
{\Gamma(k/2)\Gamma((n+1)/2)},\qquad
a_0=\exp\left(\frac{\psi(k/2)-\psi(n/2)}2\right).
\tag{4}
\]
Indeed the squared projection length has Beta(k/2,(n−k)/2) law, from independent Gaussian squared radial coordinates, and (4) is its usual moment and logarithmic moment obtained by differentiation of the Beta integral.

**Theorem.** For p∈{0,1},
\[
\lim_{q\to\infty} M_{p,q}^{1/q}=\kappa_k a_p^{-k},
\qquad
\lim_{q\to\infty} M_{p,q}^{1/d_q}=\kappa_k^{1/k}a_p^{-1},
\tag{5}
\]
where \(\kappa_k\) is k-dimensional unit-ball volume. If \(K_q\) is any choice of maximizer, and \(B_E=\{x∈E:|x|\le1\}\), then
\[
\inf_{E\in G(n,k)} d_H(K_q,a_p^{-1}B_E)\longrightarrow0.
\tag{6}
\]
Equivalently all subsequential limits, after rotations if desired, are flat k-balls of the indicated radius. Define the rescaled bodies
\[
\widehat K_{1,q}
=\left(\frac{W_{k,q}(B^n)}{W_{k,q}(K_q)}\right)^{1/(d_q-1)}K_q,
\qquad
\widehat K_{0,q}
=\left(\frac{W_{k,q}(B^n)}{W_{k,q}(K_q)}\right)^{1/d_q}K_q
\tag{7}
\]
in the respective arithmetic and geometric cases. They have exactly the same ordinary, respectively cone, intersection measure as the unit n-ball, by the companion variational characterization. Moreover for both p,
\[
\inf_{E\in G(n,k)} d_H(\widehat K_{p,q},B_E)\longrightarrow0.
\tag{8}
\]
In particular, the flat limiting radius after constant-density normalization is exactly one, independent of p. For sufficiently large q the solutions in (7) cannot be balls. The theorem describes this specific variational family, not every possible solution of constant data.

## 2. Sharp maximum-section bound in the compact class

For an origin-symmetric compact convex set K, define
\[
J_k(K)=\max_{E\in G(n,k)} |K\cap E|_k.
\tag{9}
\]
The maximum exists, with the general affine-section upper semicontinuity already proved in §5 of the earlier Dec31 paper, immutable https://github.com/blakestone-x/math/blob/f98e37e8e9ab5e9466f1c8b8f2fe7546b18f232b/Geometry/MengXiYangZhang-IntersectionMinkowski-ExactConcavityUniquenessEquivalence-AllSectionNonuniqueness-20261231/paper.md . Here is its central-section specialization: if \(E_i\to E\), rotate E_i to E by orthogonal maps tending to the identity. Any Hausdorff limit of the rotated sections lies in \(K\cap E\), and continuity of k-volume on compact convex subsets of E gives upper semicontinuity of the section volume. Compactness of the Grassmannian then gives attainment. The same argument shows
\[
\limsup_i J_k(K_i)\le J_k(K)
\quad\text{whenever }K_i\to K\text{ in Hausdorff distance}.
\tag{10}
\]
More explicitly, choose maximizing planes E_i, pass to a convergent subsequence, rotate the corresponding sections to the limiting E, and use Blaschke selection there. This proof includes lower-dimensional limiting K. For every offset z, symmetry and Brunn–Minkowski in E give
\[
|K\cap(z+E)|_k\le |K\cap E|_k,
\tag{11}
\]
because reflection gives an equal-volume section at −z and their midpoint Minkowski sum is contained in the central section (if the section is lower-dimensional the inequality is immediate).

**Lemma.** For p=0,1 and \(m_p(K)=1\),
\[
J_k(K)\le \kappa_k a_p^{-k}.
\tag{12}
\]
Equality holds if and only if K is a flat k-ball \(a_p^{-1}B_E\) in some plane E.

To prove this take a central section \(C=K\cap E\). If its k-volume is zero (12) is trivial. Otherwise C is an origin-symmetric full-dimensional convex body in E, and
\[
h_K(u)\ge h_C(P_Eu)=|P_Eu|h_C(v),\qquad v=P_Eu/|P_Eu|.
\tag{13}
\]
The excluded zero projection set is σ-null; for random u with law σ, v is uniform on the unit sphere of E independent of the projection length r=|P_Eu| (directly from independent Gaussian projected direction and lengths). In the arithmetic case averaging (13) gives
\[
1=m_1(K)\ge a_1 m_1^E(C).
\]
The classical Urysohn inequality in dimension k gives
\(|C|_k\le \kappa_k(m_1^E(C))^k\), with equality only for a ball since C is centered. For k=1 the same formula is immediate for a centered interval; for k≥2 it follows by averaging rotated copies in Minkowski sense, applying Brunn–Minkowski and using its homothetic equality characterization (or the classical Urysohn theorem). Thus the ordinary bound follows.

For the geometric case take logarithms in (13) and integrate:
\[
1=m_0(K)\ge a_0 m_0^E(C).
\]
The logarithmic mean support also bounds volume sharply for centered symmetric C:
\[
|C|_k\le \kappa_k(m_0^E(C))^k.
\tag{14}
\]
Indeed polar volume in E is \(|C^\circ|_k=\kappa_k\int h_C^{-k}\,d\sigma_E\ge\kappa_k(m_0^E(C))^{-k}\) by Jensen, while the symmetric Blaschke–Santaló inequality is \(|C|_k|C^\circ|_k\le \kappa_k^2\). Equality in Jensen forces h_C constant almost everywhere and hence everywhere, so equality in (14) requires the centered ball and is attained there. In k=1 the polar identity is elementary. This proves (12) in both cases.

For equality take a maximizing E in (9). Equality in the chain forces C to be the centered k-ball of radius a_p^{-1}, and equality in the integrated support bound (13). The integrand gap is nonnegative. In the arithmetic case its zero integral and continuity give equality of supports everywhere. In the geometric case the logarithmic gap is nonnegative almost everywhere, integrable by the logarithmic bound for the class and the explicit projection factor on C, and zero integral forces equality almost everywhere; continuity of the support functions again gives equality everywhere (including directions with projection zero). Thus K=C, exactly the indicated flat ball. Conversely the support of that flat ball is \(a_p^{-1}|P_Eu|\), so its mean is one by (3), and the volume of its central E-section attains (12).

## 3. The large-q variational limit

We recall compactness of the normalized class from the parent result. If \(R=\max_{x∈K}|x|\) and \(Rv∈K\), symmetry gives \(R|u⋅v|\le h_K(u)\le R\). It follows that R is bounded above by a constant depending on n,p, and R≥1. The class is Hausdorff compact for p=1 by continuity of support; for p=0 the logarithmic support continuity follows from almost everywhere convergence off the zero set of the nonzero limiting support, upper bounded logarithms, and uniformly integrable negative parts bounded by the equatorial logarithms with common distribution. This also covers lower-dimensional limits. All K in this class lie in a fixed n-ball of radius R0. In particular, the measure in (1) of affine planes with potentially positive section volume is uniformly bounded by \(\kappa_{n-k} R_0^{n-k}\), since for each E the offset z is in the projection of that ball and ν is probability.

Combining this uniform bound with (11)–(12) gives
\[
W_{k,q}(K)\le \kappa_{n-k} R_0^{n-k}J_k(K)^q
\le \kappa_{n-k} R_0^{n-k}(\kappa_k a_p^{-k})^q.
\tag{15}
\]
It follows that \(\limsup M_{p,q}^{1/q}\le \kappa_k a_p^{-k}\).

For the opposite inequality we recall and rederive the symmetric case of the fixed-body limit already established as Eq. (6), §5, in the Dec31 paper pinned above:
\[
\lim_{q\to\infty} W_{k,q}(K)^{1/q}=J_k(K)
\qquad\text{for a full-dimensional symmetric convex body }K.
\tag{16}
\]
The upper bound is (15) without normalization. To show that the essential supremum equals the central maximum, take a maximizing plane E, C=K∩E, and choose r>0 so rB^n⊂K. Fix 0<ε<1. Convexity gives \((1-\varepsilon)C+\varepsilon r B^n\subset K\). For every plane E' sufficiently close to E, choose an orthogonal map U close to the identity with UE=E'. For every offset \(z\in(E')^\perp\) with |z| sufficiently small, the set \(z+(1-\varepsilon)UC\) lies in K: the displacement of each point of (1−ε)C is bounded by \(|z|+(1-\varepsilon)\|U-I\|\max_{x∈C}|x|\), which can be made less than εr uniformly. This subset lies in \(z+E'\) and has k-volume \((1-\varepsilon)^kJ_k(K)\). The set of such planes E' is a nonempty open Grassmann neighborhood of strictly positive Haar measure; for each such E' the allowable offsets contain a fixed-radius (n−k)-ball. Thus a set of affine planes of positive measure has section volume at least \((1-\varepsilon)^kJ_k(K)\). Taking qth roots and q→∞, then ε→0, proves (16).

Fix a plane E and approximate the flat normalized maximizer \(L=a_p^{-1} B_E\) in the compact limiting class by full-dimensional symmetric bodies \(L_\delta=(L+\delta B^n)/m_p(L+\delta B^n)\), \(\delta>0\). Continuity gives \(m_p(L+\delta B^n)\to1\), so \(|L_\delta\cap E|_k\to\kappa_k a_p^{-k}\) (indeed the section before normalization is the k-ball with radius a_p^{-1}+δ). For every fixed δ>0, (16) and maximality give \(\liminf_{q\to\infty} M_{p,q}^{1/q}\ge J_k(L_\delta)\ge |L_\delta\cap E|_k\). Letting δ→0 proves the first limit (5). The second follows from \(q/d_q\to1/k\).

Now choose arbitrary maximizers K_q. Equation (15) and (5) imply \(J_k(K_q)\to\kappa_k a_p^{-k}\), since the uniform factor in (15) has qth root tending to one. Any sequence of indices tending to infinity has a compact-class Hausdorff convergent subsequence \(K_q\to K_\infty\). Upper semicontinuity (10) gives \(J_k(K_\infty)\ge\kappa_k a_p^{-k}\), which is equality by the sharp bound. The equality characterization of the lemma identifies \(K_\infty=a_p^{-1}B_E\) for some E. If (6) failed, some sequence would have distance bounded away from zero to every such flat ball, contradicting this subsequence limit. This proves (6) without choosing a canonical orientation.

## 4. Exact normalization to constant data

The previous constant-density theorem proves that every maximizer K_q in the p=1 class has \(F_{k,q}(K_q)=d_q W_{k,q}(K_q)\sigma\), by maximizing with centered additive Wulff tests, and every p=0 class maximizer has \(G_{k,q}(K_q)=W_{k,q}(K_q)\sigma\). The ordinary measure scales by degree d_q−1, and the cone measure by d_q. Therefore the dilations in (7) give exactly the measures of B^n. These are full-dimensional bodies at every finite q>1, by compact variational existence.

The fixed-body limit (16) for B^n gives \(W_{k,q}(B^n)^{1/q}\to\kappa_k\). With (5), the scaling factors in (7) both tend to
\[
\left(\frac{\kappa_k}{\kappa_k a_p^{-k}}\right)^{1/k}=a_p,
\]
since \(q/(d_q-1)\to1/k\) and \(q/d_q\to1/k\). Combined with (6) and bounded radii, this proves (8). In particular, no ball of dimension n can be a member of this exact constant-data family for all sufficiently large q: such a centered ball with the specified measure would have to be the unit n-ball by homogeneity, whose distance from every flat unit k-ball is at least one. This completes all stated limits.

## Scope

The prior constant-data existence and source variational identities are explicitly credited. The present theorem concerns the precise q→∞ behavior of that maximizer family; neither an asymptotic rate nor a classification of all constant-data solutions is claimed. The Dec31 predecessor is explicitly credited for the maximum-section upper semicontinuity and fixed-body affine-section Lq limit; the new content is the sharp uniform extremum under the two mean-support constraints, its equality class, and its consequence for the varying maximizing bodies and their exact constant-data scales. Classical Urysohn and symmetric Blaschke–Santaló are used in a sharp limiting section comparison, not claimed new. The compact and Ess-sup arguments are included to cover arbitrary choices of maximizers, possible degeneracies, and exact rather than heuristic shape limits. No external referee review or formal verification is asserted.

## Independent verification and scoped prior check

Three independent cold readers, including the director, reconstructed the mathematical proof: exact sharp section upper and equality, arithmetic Urysohn and geometric polar Jensen/Santaló, support equality forcing a flat ball, normalized compactness including logarithmic equator issues, rotating-plane upper semicontinuity, strictly positive affine Haar/offset neighborhoods for fixed-body essential sup, thickening and limit of arbitrary maximizing sequences, two distinct measure scaling degrees and the common flat unit-radius limit. No gap was found conditional only on the pinned constant-data variational characterization. The Dec31 predecessor was directly read and is explicitly credited for the fixed-body Lq section limit and upper semicontinuity. Fresh 09:05 UTC World Research State (14,045 records) and AI Research Review (5,368 records) broad constant intersection/chord measure aliases returned no exact; additional focused q→∞ mean-support maximum section and constant cone-data searches found classical Urysohn and related geometry, not this varying-maximizer collapse. No claim of global priority, formal verification or external referee review is made.
