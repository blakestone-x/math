# A strict uniform improvement in Alexandrov's convex-surface isodiametric problem

## Abstract

For a closed convex surface of intrinsic diameter D and area A, the conjectured sharp bound is A/D²≤π/2. Stehlík recently proved A/D²≤2π/3, with strict inequality for smooth surfaces. We prove that this constant has a uniform strictly positive improvement over the entire compactified class of closed convex surfaces: there is an absolute ε>0 such that A/D²≤2π/3−ε. The argument rules out concentration sequences, not only equality among smooth surfaces. At a hypothetical extremizer, the averaged Bishop–Gromov comparison underlying Stehlík's proof forces the curvature measure onto exactly six cone-angle-4π/3 points. Equality of volume ratios and Toponogov imply that these six points must be pairwise diameter-separated, but their radius-D/2 balls then exceed the total area. The improvement is nonnumerical and does not resolve the conjectured π/2 bound.

## 1. Statement and provenance

A closed convex surface means the boundary of a compact three-dimensional convex body, with its intrinsic length distance, or the intrinsic double of a compact two-dimensional convex domain. Its area is the surface area, counting both copies in the planar case. We consider positive-diameter, positive-area surfaces.

Alexandrov conjectured the upper bound π/2 for the ratio A/D² (A. D. Alexandrov, Intrinsic Geometry of Convex Surfaces, p. 417 in the English edition, as cited by Stehlík). The double of a Euclidean disk attains π/2. The AIM problem note https://aimath.org/~farmer/tmp/Intro_P5Alexandrov.pdf describes this historical problem and Shioya's earlier bound. The exact current source is M. Stehlík, An improved isodiametric inequality for convex surfaces, arXiv:2611.08829v1, November 6, 2026, Theorems 1 and 2, https://arxiv.org/pdf/2611.08829 . Theorem 1 proves 2π/3 for every closed convex surface, and Theorem 2 proves strict inequality for smooth nonnegatively curved two-spheres. His Section 2 proves this by averaging a quadratic distance potential against curvature measure and area, then correcting the eccentricity.

**Theorem.** There exists a real number ε>0 independent of the surface such that every closed convex surface satisfies

A ≤ (2π/3−ε) D².

In particular the supremum over smooth positively curved boundaries, or over all closed convex surfaces, is strictly below 2π/3. We neither give an explicit positive value of ε nor assert the sharp supremum.

The unquantified ε is nevertheless a genuine uniform improvement: strict nonattainment on the smooth subclass alone does not rule out nonsmooth degeneration or sequences converging to the bound.

## 2. Retaining the averaged deficit in Stehlík's proof

We recall the exact inequalities used from the source so that the additional argument does not require a new comparison theorem. Normalize intrinsic diameter to 1. For a smooth closed convex surface M, let a be its area measure, A=a(M), let k=K da be Gaussian curvature measure, k(M)=4π, and write

R_p=max_{z∈M} d(p,z),  δ_p=1−R_p,

P(p)=∫_M (1−d(p,q))² dk(q).

Stehlík's Lemma 4, Equation (7), is the integrated Fiala–Hartman inequality

A ≤ π R_p² − (1/2)∫_M (R_p−d(p,q))² dk(q).        (1)

His use of Minkowski's inequality gives

√P(p) ≤ [∫(R_p−d(p,q))² dk(q)]^{1/2}+2√π δ_p,

and consequently, at every p,

A ≤ π(1−δ_p)²−(1/2)(√P(p)−2√π δ_p)_+².          (2)

Here x_+=max(x,0). Define c₀=2π/3. Set

F_c(δ)=π(1−δ)²−(1/2)(√c−2√π δ)_+², 0≤δ≤1.

For c=c₀, the function is strictly decreasing on [0,1]. On δ≤√(c₀/(4π)), expand or differentiate to obtain

F'_{c₀}(δ)=2π(√(2/3)−1)−2πδ<0,

and beyond that breakpoint it is π(1−δ)², also strictly decreasing. In particular F_{c₀}(0)=c₀. For any c>c₀, F_c≤F_{c₀} everywhere, with strict inequality at δ=0. Compactness of [0,1] and continuity therefore imply

max_{0≤δ≤1} F_c(δ)<c₀       for every c>c₀.        (3)

We do not need a closed formula for this maximum. It follows that for any sequence of smooth closed convex surfaces of diameter 1 with areas A_j→c₀,

limsup_j max_{p∈M_j} P_j(p) ≤ c₀.                (4)

Indeed if P_j(p_j)≥c₀+η for some fixed η>0 along a subsequence, (2) and monotonicity in c imply A_j≤max F_{c₀+η}<c₀, contradiction.

For any smooth M, Bishop–Gromov comparison and diameter 1 yield

a(B(q,r))≥A r²,   0<r<1.

Define

I= (1/A)∫_M ∫_M (1−d(p,q))² da(p) dk(q).

By the layer-cake identity (Stehlík Equation (6)),

I = ∫_M ∫_0^1 2(1−r) a(B(q,r))/A dr dk(q)
  ≥ 4π∫_0^1 2(1−r)r² dr = c₀.                 (5)

On the other hand I≤max_p P(p). Equations (4)–(5) force I_j→c₀ for every putative sequence attaining the constant. Thus the key point is that the *averaged positive deficit* in (5) must vanish. Stehlík's strict smooth bound follows from positive curvature on a set of positive area; it does not itself preclude a limit with atomic curvature. That possible concentration is the issue addressed below.

## 3. Compactness without dimension loss

Suppose, contrary to the theorem, there are closed convex surfaces of diameter 1 and areas tending to c₀. Planar doubles have A≤π/2 by the planar isodiametric inequality and the fact that intrinsic distance dominates the Euclidean distance of projected points. Hence eventually all surfaces are nondegenerate boundaries. By the smooth convex approximation and intrinsic distance/area continuity stated and used in Stehlík's proof of Theorem 1 (Alexandrov convergence and continuity of Euclidean surface area), we may replace each member by a smooth positively curved boundary, normalize its intrinsic diameter to 1 again, and preserve the limit A_j→c₀.

Write M_j=∂C_j. Translate to have 0∈C_j. Euclidean distances between boundary points are bounded by their intrinsic distances; the Euclidean diameter of C_j is attained on its boundary. Thus C_j⊂closed unit ball. Blaschke selection gives, after a subsequence, C_j→C in Hausdorff distance. The convex surface-area functional extends continuously to lower-dimensional convex compact sets as twice the second intrinsic volume. Its value there is twice planar area for dimension two and zero for dimension at most one. Since diam_E C≤1, if C had dimension two its surface-area value would be at most π/2 by the planar isodiametric inequality; lower dimensions give zero. But the surface-area limit is c₀>π/2. Therefore C has nonempty three-dimensional interior.

Let M=∂C. The boundary convergence theorem of Alexandrov gives

d_{M_j}(x_j,y_j)→d_M(x,y) whenever x_j∈M_j→x∈M and y_j∈M_j→y∈M.       (6)

This also gives intrinsic diameter convergence, by compactness and recovery of each boundary point; hence M has intrinsic diameter 1 and area c₀.

For definiteness, the weak convergence of both area measure and curvature measure here can be viewed in the common ambient Euclidean space. They are the position marginals of convex support measures, with fixed normalizing constants, and support measures are weakly continuous under Hausdorff convergence (e.g. D. Hug and R. Schneider, Hölder continuity for support measures of convex bodies, arXiv:1501.06214, introduction and local Steiner formula; https://arxiv.org/abs/1501.06214 ). For a smooth surface the position marginals in question are its ordinary surface-area measure and Gaussian curvature measure; for the convex limit they give the intrinsic Hausdorff area and the classical intrinsic curvature measure, the latter equivalently the area of the spherical normal image. Thus a_j⇒a and k_j⇒k, with a(M)=c₀ and k(M)=4π. These facts may also be obtained from the classical convex-surface theory of Alexandrov.

We spell out the convergence of the double integral, rather than treating the varying distances as fixed functions. Choose an interior point of C; it lies in the interiors of all sufficiently large C_j, since the support functions converge uniformly and an interior ball of C has a strictly positive supporting margin. Radial projection from this point gives homeomorphisms between M and M_j with displacements uniformly tending to zero (the radial functions converge uniformly for convex bodies with a common interior ball). Equation (6), by a compactness contradiction, gives uniform convergence on M×M of the pulled-back intrinsic distances to d_M. The pullbacks of a_j,k_j converge weakly to a,k on the fixed compact M, since the homeomorphism displacements tend uniformly to zero, and their masses are bounded. Products of these finite measures converge weakly (approximate continuous functions on the product uniformly by finite sums of products of continuous functions). Hence

I_j → I_M = (1/A)∫_M ∫_M (1−d_M(p,q))² da(p) dk(q).

We conclude from (5) and (4) that I_M=c₀.

## 4. The six curvature points

The metric of M is a compact boundaryless two-dimensional Alexandrov space of curvature at least zero. Its metric balls satisfy the Bishop–Gromov volume comparison

a(B(q,r))≥A r², 0<r<1.                          (7)

This can either be invoked intrinsically on the convex Alexandrov surface or obtained from the smooth approximation and the corresponding ball convergence at continuity radii. The layer-cake formula still holds by Tonelli. Since I_M=c₀, (5) is an equality. Consequently for k-almost every q,

a(B(q,r))=A r² for Lebesgue-almost every r∈(0,1).

In fact equality holds for every 0<r<1 at each such q: the area of the open ball is left-continuous as a monotone function of r, because B(q,r)=∪_{s<r} B(q,s). Choose an increasing sequence of equality radii converging to r. Thus there is a k-conull measurable set E of centers with

a(B(q,r))=c₀ r² for all 0<r<1, q∈E.             (8)

We use two standard intrinsic facts of convex-surface geometry. The space of directions at a point q is a circle of length θ(q)∈(0,2π]; the tangent metric cone has that total angle. The point mass of the curvature measure is

k({q})=2π−θ(q),                                  (9)

and the small-ball area density is

lim_{r↓0} a(B(q,r))/r²=θ(q)/2.                   (10)

Equation (9) is the intrinsic angle-defect formula for convex surfaces (equivalently the spherical area of the normal cone at q). Equation (10) follows from the tangent cone theorem and noncollapsing Hausdorff-volume convergence for Alexandrov spaces on rescaling; the area of a Euclidean cone ball of total angle θ is θr²/2. These facts are classical; see Alexandrov's Intrinsic Geometry of Convex Surfaces, the tangent-cone and curvature-measure chapters; D. Burago, Y. Burago and S. Ivanov, A Course in Metric Geometry, Alexandrov geometry chapters; and the volume convergence results of Burago–Gromov–Perelman, A. D. Alexandrov spaces with curvatures bounded below, Russian Math. Surveys 47 (1992), no. 2, 1–58. For an accessible statement of the general convex-surface point-curvature formula, see the survey https://armj.math.stonybrook.edu/html-articles/Files-2015-2024/16-61/index.html .

Equations (8)–(10) give θ(q)=2c₀=4π/3 and

k({q})=2π/3 for each q∈E.

A finite measure of total mass 4π has at most six distinct atoms of this mass. Since E is conull, E must consist of exactly six distinct points q₁,...,q₆, each of mass 2π/3, and there is no additional curvature measure. We do not need any classification of the resulting polyhedral metric.

## 5. Elementary equality rigidity of radial volume comparison

We give a direct lemma using only Toponogov comparison; it avoids requiring a full metric-cone rigidity theorem or a classification of singular Alexandrov surfaces.

**Lemma.** Let X be a compact geodesic two-dimensional Alexandrov space with curvature at least zero, endowed with its two-dimensional Hausdorff measure a of full support. Suppose q∈X, R>0, and 0<t<1 satisfy

a(B(q,tR))=t² a(B(q,R)).

Then every p∈B(q,tR) with p≠q belongs to the interior of a minimizing geodesic segment from q with endpoint strictly farther from q than p.

**Proof.** For each x∈B(q,R), choose any minimizing segment γ_x from q to x, parametrized proportionally on [0,1]. Define F(x)=γ_x(t). By the zero-curvature Toponogov triangle comparison for the triangle with vertices q,x,y and the chosen sides from q,

d(F(x),F(y)) ≥ t d(x,y).                         (11)

Indeed the corresponding intermediate points on Euclidean comparison sides have distance exactly t d(x,y), and the actual triangle is no thinner. Hence F is injective and the inverse on its image is 1/t-Lipschitz. We do not need a measurable choice of segments: Hausdorff outer measure obeys the Lipschitz image inequality for all subsets, giving

a^*(F(B(q,R)))≥t² a(B(q,R))=a(B(q,tR)).

Since this image is contained in B(q,tR), it must be dense therein. Otherwise a nonempty relatively open metric ball U⊂B(q,tR) would be disjoint from the image closure; full support gives a(U)>0. The image would be contained in the Borel set B(q,tR) minus U, contradicting the preceding lower bound for its outer measure.

For p as in the lemma take x_n∈B(q,R) with F(x_n)→p. The compact space and uniform Lipschitz bounds on γ_{x_n} allow a uniformly convergent subsequence of the geodesics by Arzelà–Ascoli. Its limit γ is a minimizing segment from q since distances between any two fixed parameter times converge. Moreover γ(t)=p and d(q,γ(1))=d(q,p)/t>d(q,p); thus p is an interior point of the segment. □

A point whose space of directions has total circle length θ<2π cannot be an interior point of any minimizing geodesic segment. The two directions to opposite sides of such a segment would have angular distance π (the comparison angles along a minimizing segment are π), whereas the diameter of its direction circle is θ/2<π.

Now fix distinct q_i,q_j from Section 4 and suppose d(q_i,q_j)<1. Choose R<1 and t∈(0,1) such that d(q_i,q_j)<tR. The equality of the ball volumes (8) centered at q_i meets the lemma's hypothesis. Then q_j is interior to a minimizing geodesic and must have two directions at angle π, impossible because θ(q_j)=4π/3. Thus

d(q_i,q_j)=1 for all i≠j.

Therefore the six open intrinsic balls B(q_i,1/2) are pairwise disjoint by the triangle inequality, and each has area A/4 by (8). Their total area is 6A/4>A, contradiction.

## 6. Conclusion

No diameter-normalized sequence of closed convex surfaces can have area converging to 2π/3. Combined with Stehlík's universal upper bound, this means the supremum C_* over the entire closed-convex-surface class satisfies C_*<2π/3. One may set ε=(2π/3−C_*)/2>0. The argument proves an absolute gap from 2π/3, without providing an explicit numerical lower bound on that gap. The sharp Alexandrov target π/2 and the classification of actual optimizing surfaces remain open.

The key distinction from smooth strictness is the curvature-concentration obstruction: equality in the averaged potential forces exactly six atoms, and equality in radial volume comparison forces a separation impossible under area packing.

## References

- A. D. Alexandrov, Intrinsic Geometry of Convex Surfaces, English translation, Selected Works Part II, Chapman & Hall/CRC, 2005. Historical conjecture and convex-surface intrinsic convergence, angles, curvature measures.
- M. Stehlík, An improved isodiametric inequality for convex surfaces, arXiv:2611.08829v1, November 6, 2026, https://arxiv.org/pdf/2611.08829 , especially Proposition 3, Lemmas 4–5, Equations (7)–(11), and proof of Theorem 1.
- D. Hug, R. Schneider, Hölder continuity for support measures of convex bodies, arXiv:1501.06214, https://arxiv.org/abs/1501.06214 .
- Y. Burago, M. Gromov, G. Perelman, A. D. Alexandrov spaces with curvatures bounded below, Russian Math. Surveys 47 (1992), no. 2, 1–58.
- D. Burago, Y. Burago, S. Ivanov, A Course in Metric Geometry, Graduate Studies in Mathematics 33, AMS, 2001.
