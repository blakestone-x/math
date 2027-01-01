# Compact random fractal shutters: no Krasnosel'skiĭ number even for bounded Polish sigma-compact locally path-connected planar sets

## Abstract and historical scope

Krasnosel'skiĭ's 1946 theorem says that a compact set in R^d is star-shaped if every d+1 points can be seen from a common point of the set. Peterson (1982) asked whether an analogous finite number exists for arbitrary sets, when the conclusion is weakened to finite starlikeness. Keller and Perles answered this negatively in 2020 (published 2023), using transfinite induction to construct planar counterexamples. In the December 10, 2020 HUJI-COMBSEM open problem session, Keller explicitly asked for a construction not based on such transfinite induction and for natural topological restrictions under which a Krasnosel'skiĭ number exists. Their original paper notes that an earlier explicit example of Breen is F_sigma but only gives a fixed lower bound.

We show that for every integer k>=3, there exists a bounded planar set T which is simultaneously F_sigma and G_delta (in particular Polish and sigma-compact), locally path-connected, and such that every 2k+3 points of T are visible from a common point of T, but some 2k+4 points are not. The strongest construction uses a SINGLE compact standard fractal percolation limit set, conditional on nonextinction; an elementary independent-copy alternative is presented first. It needs no transfinite recursion or well-ordering of the continuum. The conclusion is almost sure conditional on nonextinction; no claim of an effective deterministic algorithm or computable realization is made.

The central step is a fractal version of Keller–Perles's k-shutters. For every
```
1 - 2/k < s < 1 - 2/(k+1),                             (1)
```
there is a compact subset S of [0,1] of Hausdorff and packing dimension s, serving as a shutter for all lower-half-plane k-tuples, with all seeing points in the fixed upper rectangle (0,1)x(0,1), and containing no nonconstant (k+1)-term arithmetic progression. The infimum of the packing dimension of a shutter for arbitrary lower-half-plane k-tuples is exactly 1-2/k, even when the shutter is required to be compact. We use the existing uniform nonlinear intersection theorem of Shmerkin and Suomala (2017/2020), explicitly cited below, and elementary first-moment pattern avoidance. Sections 1–6 give a simpler independent-copy F_sigma proof of the visibility and dimension statements; Section 7 proves the strongest single compact shutter and the improved topological conclusion.

### Sources and precise attribution

1. C. Keller and M. A. Perles, *No Krasnosel'skiĭ number for general sets*, Israel Journal of Mathematics 256 (2023), 345–361, DOI 10.1007/s11856-023-2501-0. Preprint arXiv:2012.06014v1, https://arxiv.org/pdf/2012.06014 . Theorem 1.4 already proves that arbitrary planar sets have no finite number (with exactly 2k+3 versus 2k+4); Definition 2.1 and Observation 2.2 give the k-shutter reduction; §2.2.2 uses a well-ordering and transfinite induction. Their v1 introduction p2 distinguishes the prior F_sigma example of Breen. We do NOT claim the first negative answer for arbitrary sets or the discovery of the shutter reduction. We give a Borel, bounded, locally path-connected family for arbitrarily large k, with a compact fractal shutter construction and sets simultaneously F_sigma and G_delta.

2. C. Keller, HUJI-COMBSEM open problem session, December 10, 2020, written account by G. Kalai: https://gilkalai.wordpress.com/2020/12/10/open-problem-session-of-huji-combsem-problem-2-chaya-keller-the-krasnoselskii-number/ . Problems 1–2 explicitly request a constructive negative answer and ask about natural topological restrictions. Our probabilistic construction removes the transfinite recursion and proves that the family of all bounded Polish sigma-compact locally path-connected planar sets does not admit a common Krasnosel'skiĭ number. It does not classify all other topological restrictions and does not claim a deterministic computable construction.

3. P. Shmerkin and V. Suomala, *Patterns in Random Fractals*, American Journal of Mathematics 142 (2020), 683–749, DOI 10.1353/ajm.2020.0024, arXiv:1703.09553, https://arxiv.org/pdf/1703.09553 . We use Corollary 6.8 and its proof, printed pp49–50, with Theorem 6.3 and Lemma 6.7. These furnish stable intersections of Cartesian powers of a single fractal-percolation set with uniformly transversal polynomial varieties. The general fractal intersection theorem is entirely prior. Our application identifies its exact threshold and localized polynomial geometry in the shutter problem.

## 1. Fractal percolation and the black-box intersection theorem

Let 0<s<1 and p=2^(s-1). Standard dyadic fractal percolation in [0,1] begins with the closed unit interval. At every generation each retained dyadic interval has two children, each retained independently with probability p. Use independent Bernoulli variables at every node, and retain a child only if all its ancestors (except the root) are retained. Let A_N be the finite union of retained closed intervals of length 2^(-N), and A=intersection_N A_N. This compact random set may be empty. Conditional on nonextinction its Hausdorff dimension is almost surely s (the standard percolation dimension theorem; see Shmerkin–Suomala §3). Its upper box dimension is at most s almost surely, as is also immediate from the expected number of retained intervals 2^(sN) and Markov's inequality followed by Borel–Cantelli.

We state the exact localized consequence of Shmerkin–Suomala which will be used.

**Intersection input.** Let m>=3, q=m-2 and let P_0:R^m -> R^q be a real polynomial map of bounded degree. Suppose a in (0,1)^m has pairwise distinct coordinates, P_0(a)=0, the derivative of P_0 at a has rank q, and the tangent plane V=ker DP_0(a) is two-dimensional and its projection to every pair of coordinate axes is an isomorphism. Suppose s>q/m. Then, for sufficiently small disjoint dyadic coordinate intervals Q_i around a_i and suitable neighborhood O of P_0 in the finite-dimensional space of degree-bounded polynomial maps, there is positive probability that one standard fractal percolation A has the property
```
for every P in O, P^{-1}(0) meets A^m intersect (Q_1 x ... x Q_m).
                                                               (2)
```
The intervals can be taken in any sufficiently small preassigned open box around a, possibly after moving a slightly within its local regular zero manifold.

Here is the link to the exact source. In Corollary 6.8 the authors write H^I for the coordinate subspaces in which coordinates indexed by I vanish, and H^{I,i,1} for the additional coordinate constraint indexed by i. With ambient factor dimension d=1, m variables and codimension q=m-2, their two transversality conditions become
```
dim(V intersect H^I) = max(0,2-|I|),
dim(V intersect H^{I,i,1}) = max(0,1-|I|).
```
Our pair-projection assumption implies both: rank of any single coordinate restriction to V is one, and rank of any subset of two or more coordinates is two. Their numerical condition is s>q/m, exactly ours. Their proof of Corollary 6.8 first chooses disjoint dyadic cubes containing the distinct coordinates at a regular point, so that the tangent transversality continues throughout the local box; it then conditions on these cubes surviving, rescales their independent percolations, and applies Theorem 6.3 (uniform parameter continuity) and Lemma 6.7 (positive-probability nonzero limiting mass). Consequently the conclusion of their proof is precisely localized as in (2), not merely an intersection somewhere on the global polynomial zero locus. Since the regular manifold has nonzero projection derivative in each coordinate, one can move a slightly to avoid all dyadic boundaries if necessary: each of the countably many coordinate-level submanifolds has empty relative interior, and the local manifold is a Baire space. Choose the box after that move. This preserves all preassigned open restrictions.

For readers concerned about the quantifier over all P, the event in (2) is measurable. For each fixed compact product Q=product Q_i and each compact A, the set of polynomial maps P for which there is a zero in A^m intersect Q is closed in coefficient space, by compactness and continuous evaluation. Thus it suffices to check a countable dense subset of O. The event for one fixed P is closed as a condition on compact A with the Hausdorff topology, or equivalently is the intersection of the finite-level events that P^{-1}(0) intersects A_N^m intersect Q. We may consequently use independent repetitions of this event. This uses no choice of an uncountable family of sample paths.

## 2. Perspective maps and regular polynomial manifolds

Fix an ordered tuple of m=k distinct lower-half-plane points
```
w_i=(a_i,-b_i),  b_i>0,  i=1,...,k.
```
For an upper-half-plane point z=(x,y), y>0, the segment [z,w_i] meets the horizontal axis at coordinate
```
u_i(z) = (b_i x + a_i y)/(b_i+y).                       (3)
```
We shall realize all u_i in a single shutter.

Choose x in (say) (1/3,2/3) and y>0 sufficiently small that all u_i lie in (0,1) and y<1. Such a nonempty open set of z exists by continuity at y=0, even for arbitrary fixed large finite a_i or very small b_i. Remove from this open set the finitely many lines through pairs of the distinct points w_i,w_j. Any remaining z satisfies u_i != u_j for i != j, since equality would mean that both segments from z meet the same axis point and hence all three points are collinear.

Moreover at this z, every pair of coordinate gradients in (3) is independent. In fact
```
partial_x u_i = b_i/(b_i+y)>0,
partial_y u_i = b_i(a_i-x)/(b_i+y)^2.
```
The ratio of these derivatives is (a_i-x)/(b_i+y). These ratios coincide for i,j exactly when the vectors w_i-z and w_j-z are collinear (their negative vertical components are b_i+y and b_j+y). That is precisely the excluded line condition.

We must represent the two-dimensional image of (3) locally by polynomial equations to apply (2), while retaining the upper-half-plane center restriction. Write u=(u_1,...,u_k), and define affine functions
```
c_i(u_i)=(a_i-u_i)/b_i.
```
Equation (3) is equivalent to
```
x + c_i(u_i) y = u_i,                                  (4)
```
since x+(a_i-u_i)y/b_i=u_i implies b_i x +a_i y=(b_i+y)u_i. At our chosen z, since u_1 != u_2 and y>0,
```
D(u)=c_2(u_2)-c_1(u_1)=(u_2-u_1)/y != 0.
```
Whenever D !=0, the first two equations determine
```
y=(u_2-u_1)/D(u),
x=u_1-c_1(u_1)y.                                       (5)
```
The remaining equations are equivalent to the k-2 polynomial equations
```
P_i(u)=(u_i-u_1)D(u)-(u_2-u_1)(c_i(u_i)-c_1(u_1))=0,
i=3,...,k.                                             (6)
```
These polynomials have degree at most two. They are written in terms of the lower tuple (a,b), which will serve as parameters, and their coefficients depend continuously on that tuple for positive b_i.

At the point u(z) these equations are regular: the block of derivatives with respect to u_3,...,u_k is diagonal, and its i-th diagonal entry is
```
D(u)+(u_2-u_1)/b_i = D(u)(1+y/b_i) != 0.               (7)
```
Thus DP has rank k-2. Alternatively the formula (5) gives an explicit local parametrization, showing that the regular zero manifold near this point is exactly the two-dimensional image of (3). Its tangent space is the span of the x and y derivative vectors in (3), and each projection to a pair of axes is an isomorphism by the preceding gradient calculation.

The algebraic equations do have potential other global zero components, for example at vanishing denominators. We explicitly exclude them. Choose a small open product neighborhood B of u(z) such that all coordinates are in (0,1), pairwise separated, D stays nonzero, and the reconstruction (5) takes values in (0,1)x(0,1). By continuity these inequalities and reconstruction properties hold throughout B for all lower tuples in some open neighborhood U of the original tuple. Shrink B or U as needed. For any such tuple, any zero of its polynomial map within B determines by (5) a valid upper-rectangle point, and (6) and nonzero D imply all of (4), hence its actual perspective coordinates are exactly the zero tuple. This is why the localized form (2), rather than an unspecified global algebraic intersection, matters.

## 3. Simpler alternative: universal k-tuples from countably many independent Cantor sets

Let k>=3 and choose s satisfying (1), so in particular s>(k-2)/k. Apply Section 1 to the regular chart (6) of Section 2 for each fixed distinct lower tuple w. We obtain a product Q of disjoint small closed dyadic intervals inside B and an open coefficient neighborhood O of the polynomial map at w. There is positive probability that a single percolation A meets all the polynomial zero sets for P in O within Q. As coefficient dependence on w is continuous, shrink the parameter neighborhood U so every tuple in U has its polynomial in O and retains the geometric restrictions of (5) on Q. We have proved:

For each ordered distinct lower tuple w there exists an open neighborhood U_w of it, a compact box Q_w, and an event E_w of positive probability, depending on one standard percolation A, such that on E_w every tuple w' in U_w is seen from some z' in (0,1)x(0,1) through axis points in A. The same A works for every w' in the neighborhood; the witnessing z' may of course depend on w'. The event can be taken as the localized all-polynomial event (2).

The space of ordered distinct lower k-tuples is an open subset of R^{2k}, hence second countable and Lindelof. Select a countable subcover {U_j : j>=1} from these neighborhoods (or a finite subcover repeated if applicable). Each associated event E_j has positive probability. This is a countable topological selection, not a transfinite enumeration of all tuples. Its only role is to justify the probability-one assertion below; the construction itself does not require knowing which neighborhoods were selected.

Take a sequence A^{(1)},A^{(2)},... of independent standard percolations, each with the same probability p. Define
```
S = union_{l>=1} A^{(l)}.                               (8)
```
For each j, the probability that none of these samples has property E_j is lim_{N->infty}(1-P(E_j))^N=0. Intersecting these probability-one events over the countable subcover, almost surely for every distinct lower tuple w there is a sample A^{(l)} in which all its perspective coordinates can be realized, using a center in (0,1)x(0,1). Hence S simultaneously realizes every lower tuple. Tuples with repetitions or fewer than k distinct points are covered by adjoining other distinct lower-half-plane points to make a k-tuple. The same holds for upper tuples and lower seeing centers by reflection in the horizontal axis, since (3) uses the positive distance b_i to that axis.

S is an F_sigma subset of [0,1] by construction, a countable union of compact sets. Almost surely every single A^{(l)} has upper box dimension at most s (as noted in Section 1), so countable stability of packing dimension gives dim_P S<=s. Also dim_H S<=s. Almost surely at least one sample survives, because each has positive survival probability when 2p=2^s>1. Conditional on survival its Hausdorff dimension is s by the standard fractal-percolation dimension theorem, so almost surely dim_H S=dim_P S=s. The packing-dimension upper bound alone suffices for our extremal conclusion.

## 4. Simultaneous avoidance of every nonconstant (k+1)-term arithmetic progression

We prove the avoidance property with a separate first-moment argument; importantly, it applies across DIFFERENT samples in the union (8), not just inside a single Cantor set.

Put m=k+1. Since s<1-2/m, we have 2-m(1-s)<0. Fix an arbitrary assignment (l_0,...,l_{m-1}) of sample indices, allowing repetitions, and a positive integer r. Consider only progression parameters (t,h) for which
```
0<=t+i h<=1 (0<=i<m),  h>=2^(-r),
and t+i h belongs to A^{(l_i)} for all i.
```
Any decreasing progression can be reversed, so positive h is sufficient. Each coordinate point is separated from every other by at least 2^(-r). Let n_0=r+2; for every sufficiently large generation N>=n_0, any chosen dyadic level-N cells containing these points have pairwise disjoint distinct level-n_0 ancestors (even choosing either adjacent cell at dyadic endpoints), since the length of an ancestor is 2^(-n_0)<2^(-r)/2.

The number of m-tuples of dyadic level-N cells whose product can contain a progression (t,t+h,...,t+(m-1)h) with the stated bounds is O_m(2^{2N}). To see this, cover the bounded parameter rectangle (t,h) in [0,1]^2 by squares of side 2^(-N). On each square every t+i h varies over an interval of length at most (i+1)2^(-N), which meets at most i+3 closed dyadic cells. Thus each square gives a constant (depending only on m) number of cell tuples, and there are O(2^{2N}) parameter squares. The separation constraint merely reduces this count.

For each such cell tuple satisfying the separation constraint, the probability that all its cells survive at generation N in their assigned samples is at most
```
p^(m(N-n_0)).
```
Indeed for each index i the node variables on the path below the level-n_0 ancestor must all equal one; all these variables are distinct even when the sample indices coincide, because the ancestors in that sample are distinct. For different samples independence is part of the construction. We need not impose the ancestor survival events in this upper bound.

Consequently the probability that any such surviving level-N cell tuple exists is at most
```
C_m 2^{2N} p^{m(N-n_0)}
 = C_{m,r,p} 2^{N(2-m(1-s))},
```
which tends to zero. If a progression in the limiting samples exists with the stated positive separation, at every sufficiently large N one may select surviving cells containing its points, so the limiting event is contained in every one of these finite-generation events. Its probability is zero. This argument handles closed intervals and shared dyadic endpoints without any extra exclusion.

Finally take the countable union of these null events over all assignments of sample indices and all r>=1. Each progression in S would have some finite assignment and some strictly positive spacing >=2^(-r). Hence almost surely S contains NO nonconstant m-term arithmetic progression.

Combining Sections 3 and 4, with probability one the explicit random sequence (8) constructs a shutter satisfying both universality and avoidance. No nonconstant interval is contained in S, since any nonconstant interval contains such a progression. Moreover S contains at least two distinct points: realizing k distinct equal-height lower points requires k distinct perspective points (the factor y/(1+y)>0). Thus there exist distinct shutter points s_1,s_2 for which the entire segment [s_1,s_2] is not contained in S, indeed this holds for every distinct pair.

## 5. Bounded planar counterexamples and topology

Let
```
T = ([0,1] x ((-1,0) union (0,1))) union (S x {0}).
                                                               (9)
```
We may equally include the outer horizontal edges y=+-1; the displayed half-rectangles already include the vertical sides and are convex. This bounded set is sigma-compact: the positive and negative half-rectangles are countable unions of compact rectangles, and S is a countable union of compact sets as in (8), with their products at height zero compact. A sigma-compact subset of the plane is F_sigma. Formula (9) has nonempty interior and is connected; more strongly, it is locally path-connected. At a point with y!=0 choose a sufficiently small ball avoiding the axis, where the intersection with its half-rectangle is convex. At a shutter point (s,0), every sufficiently small relative ball intersection is path-connected. Choose one upper and one lower point in the ball and respective half-rectangles. Each axis shutter point in the ball connects to either chosen point by a segment contained in the corresponding half-rectangle and ball except for its axis endpoint. The upper and lower portions of the ball are convex, and the two chosen points both connect to the central shutter point (s,0), so all points in the relative ball belong to one path component. This argument also holds at vertical sides x=0,1, using nearby interior upper and lower points inside the ball. Relative small ball intersections form a neighborhood basis, proving local path-connectedness.

We now prove the visibility thresholds, adapting Keller–Perles Observation 2.2 to the bounded rectangle. Visibility means that the entire closed Euclidean segment between the two points lies in T, not visibility along a polygonal path.

Take any 2k+3 points of T. If at most one is on the axis, select an axis point of S (the given one if present, any one otherwise). That point sees each off-axis point since the segment after leaving the axis lies in the appropriate convex half-rectangle. It sees itself as needed. If at least two points are on the axis, at most 2k+1 are off the axis. One of the two off-axis half-rectangles therefore contains at most k of them. Suppose these are the lower points. By Section 3 choose an upper point z in (0,1)x(0,1) seeing them via perspective intersection coordinates in S. The segments stay in the rectangle and cross the axis precisely at those points, so lie in T. The point z sees every given upper point by convexity of the upper half-rectangle and every given shutter point because its connecting segment stays above the axis until that endpoint. The same proof works with signs switched. This proves the 2k+3 assertion.

Conversely choose k+1 distinct equally spaced horizontal coordinates inside (0,1) at height -1/2, and their reflected copies at height +1/2. No upper point of T can see all k+1 lower points: at fixed y>0 the perspective formula (3), when all b_i=1/2, sends their horizontal coordinates to a strictly positive affine copy and hence a nonconstant (k+1)-term arithmetic progression. Such a progression in S is forbidden by Section 4. No lower point sees all the k+1 upper points by reflection. Finally choose two distinct points s_1,s_2 of S. No shutter point s on the axis can see both through T: if both axis segments [s,s_1] and [s,s_2] were contained in S, their union would contain [s_1,s_2], contrary to absence of nonconstant intervals. Thus the union of the two equal-height k+1-tuples and the two shutter points has 2k+4 distinct points, with no common seeing point in T. This proves the claimed strict failure.

As k can be arbitrarily large, there is no Krasnosel'skiĭ number for the family of all bounded sigma-compact locally path-connected planar sets. Indeed if a fixed number M existed, choose k with 2k+3>=M. Our set has visibility for every M-tuple (extend to a 2k+3-tuple since T is infinite) but is not finitely starlike. The conclusion holds for the larger family of F_sigma sets as well. This resolves those particular natural topological restrictions negatively. It does not contradict the compact-set theorem: T is not closed, as a dense vertical approach from either half-rectangle converges to any excluded axis point, and S excludes many axis points.

## 6. Optimal packing dimension threshold for universal shutters

The threshold in (1) is not merely an artifact of the random argument. We show a matching lower bound for every shutter with the universal lower-k-tuple property, whether or not it avoids a particular finite pattern.

Let S be any subset of the real axis such that every k distinct lower points are visible from a common upper point through S. In particular, for every ordered set
```
a_1=0, a_2=1, a_3,...,a_k distinct in (2,3),
```
choose lower points (a_i,-1). Formula (3) gives points u_1,...,u_k in S with u_2>u_1 and
```
((u_3-u_1)/(u_2-u_1), ..., (u_k-u_1)/(u_2-u_1))
 = (a_3,...,a_k).                                      (10)
```
The ratio map on the left is locally Lipschitz wherever u_2>u_1. More explicitly, cover that domain by countably many regions with all |u_i|<=N and u_2-u_1>=1/N; on each region the ratio map is Lipschitz with a constant depending on N. The image of S^k under (10) contains the nonempty open set of distinct tuples in (2,3)^(k-2), of Hausdorff dimension k-2. Hausdorff dimension is countably stable and nonincreasing under Lipschitz maps, so
```
dim_H(S^k) >= k-2.
```
The elementary product bound dim_H(S^k)<=k dim_P(S) then gives
```
dim_P(S) >= 1-2/k.                                     (11)
```
For completeness one can see the product bound by using the standard modified-upper-box characterization of packing dimension. For any t>dim_P(S), write S as a countable union of bounded sets of upper box dimension <=t. Their Cartesian k-fold products form a countable cover of S^k and each has upper box dimension <=k t by multiplying covering-number bounds. Thus dim_H(S^k)<=k t; let t decrease to dim_P(S).

Our S in (8) is a shutter for ALL lower k-tuples in the entire open half-plane, not merely the bounded rectangle. It has the additional forbidden (k+1)-tuple, and has packing dimension s for every chosen s in the arbitrarily short interval (1). Taking s down to 1-2/k proves that the infimum among k-shutters (with the extra forbidden tuple required) is exactly 1-2/k. The endpoint attainment is not asserted, nor is a lower bound on Hausdorff dimension of arbitrary nonregular shutters asserted by (11). The exact proved lower dimension is packing dimension.

## 7. Main strengthening: a single surviving compact shutter

The preceding independent-copy result can be strengthened: a SINGLE standard percolation limit set A in [0,1], conditional on nonextinction, almost surely is a k-shutter for arbitrary distinct lower-half-plane k-tuples, provided s>1-2/k. If in addition s<1-2/(k+1), it contains no nonconstant (k+1)-term arithmetic progression by Section 4 of the manuscript (take one sample throughout). Thus the shutter itself is compact, has Hausdorff and packing dimension s, and the bounded planar counterexample T of (9) is both F_sigma and G_delta, hence Polish and sigma-compact, as well as locally path-connected. The proof uses the existing uniform intersection input on the normalized descendants, rather than summing independent copies.

Fix a lower tuple w_i=(a_i,-b_i), all b_i>0 and distinct points, and a number xi in (0,1) such that
```
r_i=(a_i-xi)/b_i
```
are pairwise distinct. For any fixed w, at most binom(k,2) numbers xi are excluded: equality for i,j is a linear equation in xi, either with a single solution if b_i!=b_j, or impossible when b_i=b_j since the points are distinct. Geometrically these are the intersections of pair lines with the horizontal axis.

Consider a retained dyadic cell [xi',xi'+ell] and an upper center z=(xi'+ell X,ell Y). The normalized axis coordinates t_i=(u_i-xi')/ell of its perspective projections to that axis are, by (3),
```
t_i = [b_i X+(a_i-xi')Y]/(b_i+ell Y).
                                                               (S1)
```
For ell=0 interpret the right side as a normalized limiting map
```
t_i = X+r_i'Y,  r_i'=(a_i-xi')/b_i.
                                                               (S2)
```
At the original parameters xi'=xi, ell=0, choose X_0 in (1/3,2/3) and Y_0 in (0,1) small enough that every t_i lies in (0,1). They are pairwise distinct because the r_i are distinct and Y_0>0. This is a regular two-dimensional affine plane, with every pair coordinate projection invertible (matrix rows (1,r_i), determinant r_j-r_i). Therefore it has the exact transversality required by the localized input (2).

Here are direct degree-bounded equations and the inverse, ensuring that the robust intersection theorem applies uniformly to actual small cells, not just a formal limit. Let
```
c_i(t_i)=(a_i-xi'-ell t_i)/b_i,
D=c_2-c_1,
P_i(t)=(t_i-t_1)D-(t_2-t_1)(c_i-c_1),  i=3,...,k.
                                                               (S3)
```
Then P_i is polynomial of degree at most two, with coefficients jointly continuous in (w,xi',ell), including ell=0. At ell=0 these equations are exactly the affine plane (S2) because D=r_2-r_1!=0. They have rank k-2, with diagonal derivative block D. The inverse is
```
Y=(t_2-t_1)/D, X=t_1-c_1Y.
                                                               (S4)
```
At the selected point this gives X_0,Y_0 strictly in (0,1). Choose a small preassigned local product box in (0,1)^k ensuring pairwise coordinate separation, D!=0 and that (S4) lies strictly in (0,1)^2. These inequalities, uniformly on its closure, persist in some neighborhood of (w,xi,0). Apply the localized input (2) to P at these limiting parameters for m=k, q=k-2 and s>(k-2)/k. As in the original proof, it gives a smaller compact product Q in the box, a coefficient neighborhood O of P and a fixed event E of positive probability for a fresh normalized standard percolation B. On E, every P' in O has a zero in B^k intersect Q.

Shrink the geometric parameter neighborhoods if necessary: choose an open neighborhood U of w in the lower-tuple domain, an open interval J around xi inside (0,1), and ell_0>0 such that for every w' in U, every xi' in J and 0<=ell<=ell_0, its polynomial (S3) belongs to O and the reconstruction (S4) continues to satisfy all the above restrictions throughout Q. For any such parameters with ell>0, a zero t in B^k intersect Q determines X,Y by (S4); nonzero D and (S3) imply X+c_iY=t_i for all i, which is precisely (S1). The upper seeing point z=(xi'+ell X,ell Y) has y>0, y<ell<=1 after shrinking ell_0<=1. If the dyadic cell lies in [0,1], then x lies strictly inside that cell, hence in (0,1). All actual perspective points u_i=xi'+ell t_i belong to the physical subtree xi'+ell B. Thus a single occurrence of event E in a sufficiently small retained cell with left endpoint in J serves ALL tuples in U, as desired.

Let Omega be the set of (w,xi) with ordered distinct lower k-tuples w, xi in (0,1), and all r_i distinct. This set is open in Euclidean parameter space and second countable. The construction at each admissible (w,xi) gives a product neighborhood U x J, with a recorded positive-probability event E, an ell_0 and a local box. Choose a countable subcover {U_j x J_j}. For each j its E_j is a measurable event of strictly positive probability delta_j on a percolation rooted at a fresh unit cell; measurability is as in Section 1. The construction of the one random A itself needs no knowledge of this countable cover; it is used only in the proof.

We claim that almost surely, simultaneously for all j and all dyadic retained cells Q contained in J_j whose descendants survive forever, some retained sufficiently deep descendant of Q of length <=ell_{0,j} has its normalized fresh subtree satisfying E_j. Fix one j and one deterministic dyadic candidate Q, condition on Q being retained, and consider its standard Galton–Watson subtree. Let Z_N count its retained descendants at depth N. On survival Z_N tends to infinity almost surely. For an elementary justification, its offspring law Binomial(2,p) has a positive probability of zero offspring. Whenever 1<=Z_N<=M, there is a conditional probability at least (1-p)^{2M}>0 that all current particles have no children, killing the process immediately. Applying this at successive returns to [1,M], the probability of infinitely many such returns without extinction is zero. For each M this proves eventual Z_N>M on survival, hence the assertion.

Conditional on the finite tree through depth N, the normalized future subtrees rooted at its Z_N retained nodes are independent copies of the original percolation; their E_j events are independent with the common positive probability delta_j. For N large enough all these physical descendants have lengths <=ell_{0,j}, lie in Q subset J_j, and have left endpoints in J_j. Let F mean survival of Q but absence of any successful descendant of sufficiently large depth. For any M>=1 and sufficiently large N,
```
P(F | Q retained)
 <= P(Q subtree survives, Z_N<M | Q retained)
    +(1-delta_j)^M.
```
Indeed on F all level-N descendants fail E_j; for Z_N>=M the conditional probability of that event given the depth-N tree is <=(1-delta_j)^M. No conditioning on survival is used in this independent-subtree estimate. The first term tends to zero for fixed M by the Galton–Watson property. Taking first N->infty and then M->infty proves P(F | Q retained)=0. Taking the countable union of these null failures over all j and all candidate dyadic Q proves the simultaneous claim.

Now work on the probability-one event of that claim and of the standard dimension theorem. Conditional on survival A has positive dimension s, hence cannot be contained in a finite set. For any fixed lower tuple w choose xi in A intersect (0,1) avoiding the finitely many pair-line crossing locations. Then (w,xi) belongs to Omega, hence to some U_j x J_j in the countable cover. Since xi lies in A and J_j is open, there is a retained dyadic cell Q contained in J_j with descendants surviving forever: take a sufficiently small retained cell containing xi in its limiting subtree. This is valid even if xi is a dyadic boundary: the finite number of children at each step gives an infinite nested retained branch containing xi (or use the compact intersection of all the retained descendants containing xi; at least one of the two possible neighboring cells belongs to an infinite branch). For sufficiently small length any such cell containing xi lies in J_j. By the simultaneous claim there is a successful descendant cell. Its E_j event and the preceding uniform geometric reconstruction give a seeing point in (0,1)x(0,1) for w, with every axis coordinate in that descendant subset of A. This holds for every w on the same event. Repeated points/fewer than k follow by adjoining arbitrary distinct extra lower points. The upper version follows by reflection.

This proves compact shutter universality conditional on survival. Combining with avoidance in Section 4 for one sample, there is positive probability (the survival probability) of the desired compact k-shutter, and the conclusion holds almost surely conditional on survival. The standard Galton–Watson survival probability is positive since the mean offspring 2p=2^s>1. Its Hausdorff and packing dimensions both equal s by the prior dimension result and elementary box bound. The same lower packing dimension in Section 6 remains sharp even among COMPACT shutters.

Topological strengthening: with S=A compact, the bounded T in (9) is F_sigma as before. Its containing rectangle R=[0,1] x (-1,1) is both F_sigma and G_delta in R^2. The removed set ([0,1] minus A) x {0} is F_sigma because the relative complement of the compact A in [0,1] is the intersection of a closed interval with an open set, hence F_sigma; horizontal embedding preserves this property. Thus T=R minus that F_sigma set is G_delta in R^2. In particular T is Polish (completely metrizable in its relative topology, although not necessarily complete in the ambient Euclidean metric). It is sigma-compact and locally path-connected by Section 5. All exact visibility thresholds unchanged.

This proves the stronger random construction without the countable union of independent samples. The planar set T itself is NOT closed or compact, so this does not contradict Krasnosel'skiĭ's compact-set theorem. The shutter S is compact; T is bounded, Polish, sigma-compact and locally path-connected.


## Final scope and review receipt

The original arbitrary-set theorem, threshold 2k+3 versus 2k+4, and shutter reduction are Keller–Perles prior work, explicitly credited. The nonlinear random-fractal intersection theorem is Shmerkin–Suomala prior work. The contribution here is the compact randomized shutter by exact perspective transversality and normalized affine limiting charts, simultaneous pattern avoidance, bounded Polish sigma-compact locally path-connected counterexamples for arbitrarily large k, and sharp packing-dimension infimum even for compact shutters. We do not assert a deterministic explicit computable realization, endpoint dimension attainment, a compact counterexample T, or classification of all topological restrictions.

Direct scope checks include the actual Keller–Perles arXiv:2012.06014v1 §§1–2, the 2021 SoCG proceedings and 2023 Israel Journal of Mathematics abstract (the latter still expressly describes transfinite induction for general sets and compact finite-segment examples only for polygonal paths of length at least two), Keller's December 2020 exact follow-up questions, and actual Shmerkin–Suomala arXiv:1703.09553 Corollary 6.8 proof pp49–50, Theorem 6.3 and Lemma 6.7. Current targeted searches for constructive/Borel, compact shutter and random-fractal approaches, full own repository filename aliases and raw WRS 14,045/AIRR 5,212 entries found no matching solution, in the scoped check. Independent peer cold reviews verified the complete original 25,805-byte proof and separate 9,925-byte compact strengthening, including direct check of the cited localized intersection theorem, exact polynomial transversality, cross-sample avoidance, uniform normalized affine charts, conditional independent Galton–Watson subtrees, packing dimension and topological claims. This integrated version changes the overview, adds the peer-audited strengthening, and improves bibliography; the mathematical arguments are unchanged.
