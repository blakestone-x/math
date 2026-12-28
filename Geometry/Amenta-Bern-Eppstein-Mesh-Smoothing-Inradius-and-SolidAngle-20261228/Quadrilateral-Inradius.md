# Inradius superlevel sets for a moving vertex of a convex quadrilateral are convex

Complete affirmative argument for the explicit Amenta–Bern–Eppstein §4 conjecture; three independent internal mathematical checks passed. External expert review and novelty remain provisional.

Source: Nina Amenta, Marshall Bern, David Eppstein, *Optimal Point Placement for Mesh Smoothing*, J Algorithms 30 (1999)302–322, DOI10.1006/jagm.1998.0984, arXiv:cs/9809081v1 (24 September 1998), https://arxiv.org/pdf/cs/9809081 . Section 4 physical p8 lines499–500 explicitly conjectures convex feasible regions for quadrilateral inradii; Theorem2 immediately excludes this unresolved criterion from its linear-time quasiconvex program. Source §4 concerns planar straight-line convex quadrilateral faces, one movable vertex, the other three fixed, no crossings of element diagonals. We prove the required exact property for all such quadruples and even the weakly convex closure. The algorithmic consequence uses the source's existing generalized LP Lemma2 and constant-complexity algebraic primitives, not a new generalized LP algorithm.

Priority provisional: live main8064e34cefab7e55535c3f2c4a204e356835fa52 indexed exact cs/9809081 zero, "quadrilateral inradii" hits only unrelated prior Langi–Wang tiling, "Steiner point placement" unrelated Steiner tree. Direct conventional exact phrase/author/source inquiries found original conjecture and unrelated inradius facts, no exact affirmative proof; indexed WRS/Diderot queries exact source and aliases no matches. Direct WRS and Diderot checks and current primary-source comparisons found no matching resolution in the searches conducted; priority remains provisional. Classical Tietze–Nakajima local-to-global convexity theorem credited (we give short argument to avoid reliance on technical relative-domain versions). Projective line maps and circle-offset geometry classical; new proof combines active-boundary curvature and connectedness in this problem.

## Theorem
Fix distinct noncollinear A,B,C in the Euclidean plane. Let D vary over the set of points for which A,B,C,D in this cyclic order is a strictly convex quadrilateral. Denote its inradius R(D), the largest radius of a Euclidean disk contained in the closed quadrilateral. Then for every real r≥0 the feasible region {D:R(D)≥r} within that admissible set is convex. In particular R is quasiconcave there. The same is true on the closure of the admissible set, with R the inradius of conv(A,B,C,D), allowing weak convex degeneracies. Consequently, on a bounded compact convex admissible region (e.g. closed polygonal mesh kernel with diagonal constraints), maximizing the minimum inradius of any collection of incident convex quadrilateral cells is a quasiconvex program of constant combinatorial dimension via the source Lemma2. We do not assert existence of an unconstrained optimum in an open or unbounded domain, or a bit-complexity/rational optimizer bound.

## 1. Normalize and projectively straighten
By rigid motion/reflection/similarity take A=(-1,0), C=(1,0), B=(b,-h), h>0. Define α=(b+1)/h, γ=(1-b)/h, so α+γ=2/h>0, with either sign individually allowed. Write D=(x,y), y>0, and
 u=(x+1)/y, v=(1-x)/y.
Strict convexity is exactly u>−α, v>−γ, u+v>0: at A and C these are the orientation inequalities of AB and AD, BC and CD; B and D are on opposite sides of AC and the other two turns are positive. Conversely those conditions with y=2/(u+v)>0, x=(u−v)/(u+v) give a strictly convex quadrilateral. The admissible projective domain Ω is therefore open convex. The map D↦(u,v) and inverse map line segments to line segments with positive reparametrization. Explicitly if y_t=(1−t)y_1+t y_2, then image of D_t has weights ((1−t)y_1/y_t,t y_2/y_t) on images, and every weight attained as t sweeps [0,1]. Thus convexity of the desired region is equivalent in either set of coordinates.

The case r=0 is all Ω (strict quadrilateral contains a positive disk). From here r>0 fixed. For disk center (X,Y), exact containment in quadrilateral is signed distance to each oriented side ≥r, namely
 X+1+αY≥r A0,     1−X+γY≥r C0,
 X+1−uY≥r U,      1−X−vY≥r V,                              (1)
 where A0=sqrt(1+α²), C0=sqrt(1+γ²), U=sqrt(1+u²), V=sqrt(1+v²). These follow directly by writing unit normals to four edge lines; their halfplane intersection is the closed convex quadrilateral.

## 2. Two offset wedges and exact cone intersection criterion
The first two constraints of (1) define shifted upward wedge with apex (X_B,Y_B), where
 Y_B=[r(A0+C0)−2]/(α+γ),
 X_B=−1+r A0−α Y_B.
Its recession cone consists of (a,b') with b'≥0 and −α b'≤a≤γ b'. The last two constraints define shifted downward wedge with apex (X_D,Y_D), where
 Y_D=[2−r(U+V)]/(u+v),
 X_D=−1+r U+uY_D=1−rV−vY_D.
Negative of its recession cone consists of (a,b') with b'≥0 and −v b'≤a≤u b'. The wedges intersect iff apex displacement (ΔX,ΔY)=(X_D−X_B,Y_D−Y_B) is in sum of these two upward cones. At any nonnegative height, each cone's horizontal slope spans its own closed interval; their Minkowski sum spans exactly the interval of outer extremes (convex hull of the two intervals, allowing zero summands). Therefore disk feasibility is exactly
 ΔY≥0,
 ΔX≥−max(α,v) ΔY,
 ΔX≤max(γ,u) ΔY.                                         (2)
These continuous inequalities show the feasible set relatively closed in Ω.

The first inequality of (2) is equivalent (multiply positive u+v) to
 r(U+V)+Y_B(u+v)≤2,                                       (3)
a convex-function sublevel in u,v. We prove that the remaining left/right inequalities are each locally convex at every point satisfying all (2); we do NOT claim their unrestricted sublevels convex separately. Right follows by reflection exchanging α,γ and u,v, so analyze left.

## 3. Easy left branch v>α
Here ΔX≥−vΔY is X_D+vY_D≥X_B+v Y_B. Since the first side equals1−rV, this is exactly
 r sqrt(1+v²)+vY_B≤1−X_B,                                 (4)
a convex one-variable sublevel. This remains valid in a neighborhood of any point v>α.

## 4. Hard left branch v<α: local active-boundary concavity
Set s=u+α, t=α−v. Then 0<t<s, since u+v=s−t>0 and u>−α. Define
 g(z)=sqrt(1+(z−α)²), A0=g(0), F(z)=[g(z)−A0]/z (z≠0), F(0)=−α/A0.
In particular U=g(s), V=g(t). F strictly increases on positive z by strict convexity of g (derivative of secant from0). On z>0 its range is (−α/A0,1).

Here left inequality is X_D+αY_D≥X_B+αY_B=−1+r A0. Substitute X_D=1−r g(t)−vY_D and Y_D=(2−r[g(s)+g(t)])/(s−t) into it:
 2−r[g(t)+A0]+t Y_D≥0.
Multiplying by s−t and simplifying yields
 g(t)+t F(s)≤C_* := 2/r−A0.                               (5)
If strict then locally no restriction. At any feasible equality point, write
 w(t)=(C_*−g(t))/t, so F(s)=w.
The inverse of F on z>0 has explicit form by solving g(s)=A0+w s:
 I(w)=2(α+A0 w)/(1−w²)
     =(α+A0)/(1−w)+(α−A0)/(1+w),                           (6)
for −α/A0<w<1. The positive root and sign are valid because A0+w s=g(s)>0 by original relation; direct substitution confirms inverse, and F increasing. Thus near equality (5) is exactly s≤I(w(t)). It remains to prove local concavity of this boundary graph at all feasible equality points. This is the central step.

Equality in (5) gives O_D on fixed AB offset line and ΔX=−α ΔY. Because ΔY≥0 and α+γ>0, automatically O_D also satisfies fixed BC offset inequality (its displacement from O_B lies on AB upward edge inside fixed wedge). At equality the apex ordinate simplifies:
 Y_D = [2−r(g(s)+g(t))]/(s−t) = −r w.
Indeed g(s)=A0+s w and g(t)=C_*−t w, A0+C_*=2/r. Since O_D satisfies fixed BC and exactly moving CD,
 0≤1−X_D+γY_D−r C0
   =r(V−C0)+(γ+v)Y_D
   =r[V−C0−(γ+v)w].
Here γ+v>0 by strict convexity. Use strict convexity of φ(z)=sqrt(1+z²):
 [C0−V]/(γ+v)=[φ(γ)−φ(−v)]/(γ−(−v)) > φ'(−v)=−v/V=g'(t).
Therefore
 w≤(V−C0)/(γ+v)<−g'(t).                                  (7)
This is exactly where feasibility of the OTHER fixed side matters: unrestricted boundary portions of (5) need not be concave. Set z0=−g'(t)−w>0. Since |g'(t)|<1, we also have z0<1−w.

Differentiate w(t). At fixed C_*,
 w'=z0/t,    w''=−g''(t)/t−2 z0/t².
The derivative I_w>0 is sum of positive terms (α+A0)/(1−w)² and (A0−α)/(1+w)². Its logarithmic derivative I_ww/I_w is a weighted average of 2/(1−w) and −2/(1+w), with those two positive weights. Consequently
 I_ww/I_w ≤2/(1−w).
The second derivative of the boundary s=I(w(t)) is
 d²s/dt²=−I_w/t² [t g''(t)+2 z0−(I_ww/I_w) z0²].
The bracket is strictly positive, because g''(t)>0 and
 (I_ww/I_w) z0² ≤ 2 z0²/(1−w) < 2 z0.
Thus d²s/dt²<0 at every feasible equality point. By smoothness, strictly negative persists in a sufficiently small interval of t around the point; the hypograph s≤I(w(t)) is locally convex there. Since (u,v)↔(s,t) affine, hard left constraint locally convex at every feasible point (strict case open, equality case concave boundary).

## 5. Switching branch v=α, including exact parallel threshold
At t=α−v=0, the left constraint at either definition in (2) becomes r≤1/A0: use (4), V=A0, X_B+1+αY_B=r A0. Thus if r>1/A0 there is no feasible point on switch. If r<1/A0 constraint strict by continuity, no local restriction.

Consider equality r=1/A0 at a feasible switch point. On t>0 the hard constraint (5), C_*=A0, is
 F(t)+F(s)≤0.
At t=0, (3) gives Y_D≥Y_B and Y_D=[2−r(g(s)+A0)]/s=−r F(s). Also
 Y_B/r=(C0−A0)/(α+γ) >−α/A0
by the strict convex secant of φ(z)=sqrt(1+z²) from −α to γ, interval length α+γ>0. Thus
 F(s)≤−Y_B/r<α/A0=−F(0).
As F continuous, F(t)+F(s')<0 for nearby s', small positive t, so this side imposes no restriction locally. On t<0 the easy constraint (4) becomes r(g(t)−A0)−tY_B≤0, or F(t)≥Y_B/r by division by negative t. But F(t)→F(0)=−α/A0<Y_B/r; this is impossible for small negative t. At t=0 itself constraint holds with equality independent s. Hence in a neighborhood of every feasible point on this critical switch, the left constraint is precisely the halfspace t≥0. This checks the branch transition without differentiability assumptions. Right constraint has same conclusion by swapping u↔v, α↔γ.

Combining (3), the local convex neighborhood of left constraint, and symmetric right, choose small common convex neighborhood inside Ω: their intersection with it is convex. Thus full feasible set is locally convex everywhere, including simultaneous active constraints/corners.

## 6. Connectedness by nested triangle growth and strip directions
Local convexity alone insufficient; prove global path connectedness by geometry. Let (u,v) be feasible. Its triangle ACD is intersection Y≥0, X+1≥uY, 1−X≥vY. Decreasing u and v componentwise while staying in Ω expands triangle ACD (these three halfplanes), hence expands quadrilateral ABCD = triangle ABC ∪ triangle ACD (diagonal AC). Thus feasibility downward closed in both coordinates subject to Ω. Any affine path from feasible (u,v) to smaller coordinate pair in Ω stays feasible.

The two slope intervals (−v,u) and (−α,γ) have nonempty intersection because u+v>0, α+γ>0, u>−α, v>−γ. Choose q in their intersection. All vertices of ABCD satisfy |X−qY|≤1: A,C on opposite bounding lines, B strictly between since −α<q<γ, D strictly between since −v<q<u. The quadrilateral therefore fits the parallel strip of Euclidean width 2/sqrt(1+q²), so r≤1/sqrt(1+q²). In fact strict inequality holds for a positive contained disk: equality would require its two tangent points at the two strip lines, and each line meets quadrilateral only in its unique vertex A or C (other vertices strict). A disk of positive radius cannot touch a strictly convex polygon at a sharp vertex (two nonparallel support sides through that vertex cannot both be tangent to the disk there; a disk at that point has unique supporting line). Thus r<1/sqrt(1+q²).

For sufficiently small ε>0, (u',v')=(q+ε,−q+ε) in Ω and componentwise ≤(u,v), hence feasible; connect by affine segment, remain feasible. Now compare any two feasible starting points and corresponding q1,q2. Both belong to the same open interval
 (−α,γ) ∩ {q: r sqrt(1+q²)<1}.
This interval is convex and (if feasible nonempty) r<1. On compact interval between q1,q2, strict margin 1−r sqrt(1+q²)>0 uniform. Set Y*=r+1. For every q in this interval and sufficiently small common ε>0, the quadrilateral represented by (q+ε,−q+ε) contains radius-r disk centered at (qY*,Y*) entirely in top triangle. Indeed center distance to horizontal base y=0 is Y*>r, signed distances to moving sides are
 (1−εY*)/sqrt(1+(q+ε)²), (1−εY*)/sqrt(1+(−q+ε)²),
both >r by uniform margin. Also such coordinates stay in Ω for all q (compact margin to −α,γ), and ε can be chosen so that each end pair is componentwise ≤ its original feasible pair. Thus connect the two smaller pairs through q↦(q+ε,−q+ε), an affine feasible path. Joining the initial downward paths gives full path connectedness. This argument also handles an empty feasible set trivially.

## 7. Local-to-global convexity within open Ω
For any two feasible points, the just-constructed compact path is contained in Ω. Since Ω is open convex cut out by finitely many strict affine inequalities, the path's convex hull lies at positive margin from all boundary hyperplanes, hence lies in a larger compact convex subset C⊂Ω. Intersection of feasible set with C is compact (relative closure from (2)) and locally convex (intersection of local convex neighborhoods with C). It contains path between the two points. By the classical compact connected locally convex subset theorem (Tietze–Nakajima), its connected component containing the path is convex. For clarity, the needed special case has direct proof: cover the compact path by locally convex neighborhoods, use Lebesgue number/partition to replace pieces by line segments, obtaining rectifiable path. In compact feasible intersection, shortest rectifiable path exists by Arzelà–Ascoli on a minimizing sequence with uniformly bounded Lipschitz parametrizations, endpoints fixed and lengths lower semicontinuous. Any sufficiently small portion in convex neighborhood can be replaced by straight chord, so shortest path locally straight (arclength parametrization); then globally straight since overlapping straight subsegments of nonzero length have same direction. Thus the segment connecting points is feasible. This proves global convexity in Ω and, by positive projective segment reparametrization, convexity in original D.

## 8. Closure and source optimization consequence
If desired allow D on boundary of strictly convex admissible domain in original coordinates, with quadrilateral interpreted as convex hull of four vertices. Its inradius continuous under Hausdorff convergence: for convex bodies K,L, uniform support-function difference ≤Hausdorff distance; disk condition <x,e>+r≤h_K(e) for all unit e implies |inrad(K)−inrad(L)|≤Hausdorff distance (negative radius lower bound harmless). Fixed triangle ABC nondegenerate ensures positive inradius throughout closure. Every boundary feasible point approximated by strict points (domain convex open nonempty); then for every ε>0 approximate both endpoints by strict points with radius≥r−ε via continuity. Segment radius≥r−ε by strict theorem, limit yields ≥r on closure. Thus weak degeneracies included without imposing projective y=0.

For mesh application fix any compact convex allowed domain contained in intersection of the closed admissible domains of all incident cells (and conventional fixed kernel/diagonal constraints). For each cell the above superlevels intersect allowed domain in compact convex sets nested/closed in radius (radius continuous). Choose a large common radius bound on compact domain to reverse radius into nonnegative minimization parameter. Source Lemma2 yields GLP dimension ≤2·2+1=5, including possible plateau (no need continuously shrinking hypothesis). Constraint violation test uses constant-dimensional circle-center LP with four halfspaces and radius variable, or simply given radius feasibility. Constant-size subproblem optimizing at most five cells is semialgebraic with constant variables and degree (one center pair each, distance inequalities squared restricted to correct sign, bounded allowed domain if constant-complexity or include its halfspace constraints separately). The source model assumes exact constant-complexity algebraic primitive operations. Thus source Theorem2's quasiconvex applicability extends to inradius alone or weighted max with other proven nested families within compact admissible domain. The claim of linear-time randomized generalized LP primitive count is inherited from source; no assertion ordinary bit complexity, deterministic linear solver beyond source, or an attained optimum in open domain. The geometric conjecture itself does not depend on algorithm.

## Independent review checklist
Verify left/right normal inequalities, projective admissible domain, cone sum extremes, active AB identity (5), O_D BC slack via ΔY≥0 and active left, strict secant (7), inverse F and logarithmic derivative bound, exact parallel switch r=1/A0, and connectedness strip direction strictness/compact path. The key is curvature only at truly feasible active boundary; unrestricted functions need not be convex. Direct source exact §4 line499–500. No computer experiment used in proof; initial random search served only as exploratory check.
