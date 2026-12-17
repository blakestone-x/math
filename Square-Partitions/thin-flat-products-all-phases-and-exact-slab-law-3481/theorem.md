# All phases under thin flat factors, and the exact Double Slab area fraction

## Abstract

For a rectangular flat two-torus of systole one and three prescribed positive areas bounded below, the perimeter-minimizing partitions remain exactly minimizing after taking products with any sufficiently small flat torus. Every minimizer is such a product. One diameter threshold works for all long periods of the base and all dimensions and shapes of the collapsing factor. This includes phase ties, even though the planar minimum need not admit a differentiable lower support there. The key is a lower support in the space of **partitions**, together with a way to shorten very long cylinders without confusing the competing phases.

In dimension three the full Double Slab region, including its boundary ties, follows for every sufficiently thin rectangular torus. Its complement has area fraction exactly linear plus quadratic in the inverse long period. We specify the universal second coefficient by an analytic one-dimensional quadrature, with no remaining minimization over partitions.

## 1. Statements

Use orthogonal products, and write \(S^1_a\) for the circle of circumference \(a\). Put
\[
                  X_H=S^1_1\times S^1_H,\qquad H\ge1 .
\]
For a labeled partition into three measurable chambers let \(P\) be half the sum of their perimeters, possibly infinite. Let \(J_H(x)\) be the minimum on \(X_H\) for areas \(x=(x_1,x_2,x_3)\), positive and summing to \(H\). Write \(I_{H,Y}(|Y|x)\) for the corresponding minimum on \(X_H\times Y\) with the indicated volumes. Sets and products of sets are understood up to null sets.

**Theorem 1 (uniform product rigidity).** For every \(\eta>0\) there is \(a_\eta>0\) such that if
\[
            \min_i x_i\ge\eta,\qquad \operatorname{diam}Y<a_\eta
\]
and \(Y\) is any positive-dimensional flat torus, then
\[
                  I_{H,Y}(|Y|x)=|Y|\,J_H(x).
\]
All minimizers are products of planar minimizers with \(Y\), and conversely. Neither the dimension nor the aspect ratios of \(Y\), nor \(H\), enter the threshold. Here \(Y\) need not be rectangular.

For \(Y=S^1_\epsilon\), every competitor of these volumes satisfies
\[
       P^2\ \ge\ \epsilon^2J_H(x)^2+(4-C_\eta\epsilon^2)\alpha^2,       \tag{1}
\]
where \(\alpha\) is the area of the set of base points whose circle fibers contain more than one label in positive length. The finite constant \(C_\eta\) is independent of \(\epsilon,H,x\). No effective estimate of \(a_\eta\) is claimed.

For the slab result define
\[
 D=2\pi/3-\sqrt3/2,\quad
 u=1/(4D),\qquad t=(3-\pi/3-\sqrt3/2)/4 .
\]
Use \(m\le n\le l\) for the sorted entries of \(x\). Let \(V(m)\), \(u\le m\le t\), be the decreasing chain-to-double-band boundary from [T]. The equation for evaluating it is given in §7.

**Theorem 2 (complete slab test and exact coefficient).** Suppose \(\operatorname{diam}Y<a_u\). The three consecutive slabs perpendicular to the long axis, of total interface measure \(3|Y|\), fail to minimize **exactly** for
\[
        m<u\qquad\text{or}\qquad
        u\le m<t,\quad m\le n<V(m).                                 \tag{2}
\]
Outside this set the full list of minimizers is the product list of [R, T]. In addition to double bands times \(Y\), there are chains times \(Y\) when \(u\le m\le t,\ n=V(m)\), and band lenses times \(Y\) when \(m=u,\ n\ge V(u)\), allowing all shortest directions, placements and label symmetries as in [R]. At \((u,V(u))\) all three types tie.

The normalized area fraction of the volume simplex where the slabs fail is
\[
 \boxed{\displaystyle
      \theta_{H,Y}=\frac{6u}{H}+\frac{K}{H^2},
      \qquad K=12\int_u^t(V(m)-m)\,dm-9u^2,\qquad
      -.318<K<-.310 .}                                              \tag{3}
\]
This holds for every \(H\ge1\). Thus for rectangular three-tori of periods \(\ell_1\le\ell_2\le h\), it suffices that \(\ell_1/\ell_2\) be sufficiently small, with \(H=h/\ell_2\). The formula gives the same second coefficient for the whole thin regime, independently of the variational formula of [U]. It does not evaluate the coefficient for arbitrary thick bases. Nor do we assert product rigidity for a vanishing normalized chamber size with a fixed nonzero fiber.

## 2. Planar inputs and a local lower bound

We use the torus classification of Corneli et al. [C], its short-axis and ordering refinement [R], and the phase diagram [T]. On a rectangular \(X_H\) the minimizing types are the standard planar double bubble \(F\), standard chain \(C\), band lens \(L\) and double band \(B\). There is no extra hexagonal tiling. The minimum depends just on \(m,n\) and equals the unit-cylinder minimum at those finite areas. In particular \(J_H\le3\). For \(n\ge4\),
\[
               J_H=\min\{2+2\sqrt{D m},3\}.                         \tag{4}
\]
Indeed a planar chamber of area \(n\) alone costs at least \(2\sqrt{\pi n}\), and a minimizing chain has \(n<1\) by [T, (1)]: its transverse chord is less than \(1/2\) and \(M(\pi/3)<1/2\) in that notation.

Fix a reference rectangular torus and a particular minimizing partition of strictly positive areas. Mark the type, the unoriented winding direction if applicable, the unordered enclosed pair of labels for \(F,C\), or the lens label for \(L\). All configurations with those marks at the reference data form a compact family of minimizers. Indeed the axes are shortest, the chain parameters are unique by [R], and the other three types have their specified dimensions; the motions, including free rotations of the planar bubble, give compact families. For the band lens the two support lines are separated on each side by the corresponding band area plus half the lens area, at unit axis length. Distinct marked families are disjoint and there are finitely many.

Here is the local fact we need. Identify nearby tori with the reference torus by linear axial scaling, retaining actual areas and perimeters in their own metrics. Let \(v\) be a vector of areas near the reference areas. There is a smooth score \(Q_H(v)\), defined also for nearby \(H\), with
\[
 \begin{split}
 Q_H(v)&\ge J_H(v),\\
 P(\mathcal V)&\ge Q_H(v)
 \quad\text{if }\mathcal V\text{ has areas }v
        \text{ and is sufficiently close in measure to the marked family}.
 \end{split}                                                       \tag{5}
\]
The first line is for compatible positive areas. The score has a smooth extension off the area plane. Its derivatives through order two are bounded in a smaller neighborhood. Importantly, the marked phase need not still win at the new areas.

More precisely the scores are:
* \(F\): the Euclidean planar minimum of the enclosed pair;
* \(B\): \(3b\), where \(b\) is the current length of the marked primitive period;
* \(L\): \(2b+2\sqrt{D v_i}\), where \(i\) is the lens label;
* \(C\): \(b\) times the unit chain score of the marked pair divided in **area** by \(b^2\), using the short chart [R, (1)].

These scores are smooth by the planar angle coordinates in [T, §3] and the nonsingular chain chart [R, §2], with signed extensions at equal areas interchanging the two cells. Each is realized locally by a continuation of the corresponding reference configuration. For \(F\) its reference diameter is strictly below one [R]; for \(C,L\) the reference networks are embedded, and smooth changes of the finite arcs and periods preserve embedding, including at the vertices by the distinct outgoing directions. For \(L\) the band widths are now the adjusted band areas divided by \(b\), with half the lens area added to each numerator. The enclosed areas and the total area specify the third. These realizations give the first line of (5), even if the marked direction is no longer shortest.

To prove the second line, minimize among partitions of the nearby data in a small closed neighborhood in measure of the fixed marked family, excluding all other reference families. Use distance equal to the area where labels disagree. The minima exist by BV compactness; there are admissible nearby realizations as just shown. As data converge to the reference, every such minimizing sequence converges after extraction to the marked family, with convergence of total length. Indeed lower semicontinuity and the upper comparison force a reference minimizer. The metric identifications have length and area distortions tending to one. Hence for sufficiently close data the constrained minima are interior to the neighborhood. We show that along every such sequence their lengths are at least the claimed score eventually.

### 2.1. Why the networks persist

Here we supply the local regularity and convergence details, since a classification of **global** minimizers alone would not justify the second line of (5).

At the limit choose two separated systems, each of two smooth vector fields supported on small regular subarcs with independent area derivatives for the two free areas. Such subarcs can be chosen on interfaces joining the three labels in a tree, using nonzero normal flux. Area derivatives, given by integrals of divergences, stay uniformly invertible by convergence in measure; second derivatives of the volume maps under the flows are uniformly bounded by smooth change of variables. Consequently the constrained minimizers are uniform local perimeter almost-minimizers in flat charts in the sense of [CLM, (1.15)–(1.16)]. In fact after any replacement compactly supported in a sufficiently small disk one system misses the disk, and restores both areas with flow parameters and perimeter cost bounded by a constant times the area of disagreement. On those supports the replacement agrees with the minimizer, whose perimeter is bounded. The correcting flows also change the labels in measure by at most a constant times their parameter size, by the BV translation estimate along smooth flows. Taking the disk small keeps the corrected partition inside the neighborhood, since the minimizing sequence approaches its center family. This proves the asserted comparison with uniform constants.

Use [CLM, Theorem 5.2] locally: we have finite networks of \(C^{1,1}\) arcs and closed curves with uniformly bounded curvature and \(120^\circ\) triple junctions. To apply the local theorem one may lift periodically to open squares containing full fundamental cells, extending by exterior beyond a larger square, and take test radii below the injectivity radius, so that each change projects injectively. Local finiteness gives finiteness by compactness. Each junction has three different labels. The first variation with exact area restoration gives two pressure multipliers, taking the third pressure zero; thus each arc has constant signed curvature given by the corresponding pressure difference, and is circular or straight. Indeed the length derivative vanishes on the kernel of the two area derivatives by the correcting flows, hence factors through those derivatives. Testing inside an arc gives the equation in distributions.

For clarity, the following length argument gives convergence even at the triple points. The network length measures converge weakly to length on the reference network by localized lower semicontinuity and total length convergence. At every center and all sufficiently small radii \(s\), the ratio
\[
                 e^{A s}\,\mu(B_s)/s
\]
is nondecreasing, with a common \(A\) from the curvature bound. This follows by integrating the tangential divergence of the radial position field, with vertex terms canceling. At regular radii the radial endpoint sum is at most \(s\) times the derivative of the length in the ball by coarea, the curvature error at most \(As\mu(B_s)\), and any singular part of the length derivative is nonnegative. Thus for centers tending to a point of the limit and radii tending to zero the limsup of the unweighted ratio is at most the limiting length density there, by first using a fixed continuity radius and then sending it to zero. These densities are \(0,2,3\) off the network, in an arc interior, and at a vertex respectively.

Network points therefore approach only the limiting network and junctions only limiting junctions. No two junctions can collapse together. Otherwise choose a closest pair and rescale their distance to one; work in a Euclidean lift. Each vertex has three outgoing unit-length portions, straight up to \(o(1)\) in \(C^1\); a self-loop cannot use the same label pair twice at a vertex. In the ball of radius \(6/5\) at the first vertex count its three unit portions. An initial half-unit portion at the second can overlap these only on a joining edge of length at most \(3/2\). At most one such edge exists, by the directions. If there is one, the other two rays have limiting component \(1/2\) away from the first vertex along the joining direction, so each contributes a further \(8/25\), since \(1+8/25+(8/25)^2<(6/5)^2\). Otherwise some ray at the second has limiting component nonpositive in that direction and contributes \(1/2\), and the two others contribute at least \(19/100\) each. Both totals exceed \(3(6/5)\), a contradiction.

Every limiting junction must be approached by a junction. Otherwise uniform curvature and the presence of approximating arcs there by weak convergence give a regular arc continuing through that junction in the limit, impossible since no rays are opposite. Thus the vertices correspond one for one. Closed smooth components have length bounded below, since a short loop lifts and cannot close with bounded curvature. Joining arcs also have length bounded below by vertex separation. Extracting constant-speed parametrizations now gives regular \(C^1\) limits, each following a reference edge or a closed component without reversal, unable to pass through another vertex. Coverage and multiplicity one follow from weak length convergence. In particular a closed curve cannot disappear or multiply cover a limiting loop. Labels on opposite sides are identified by convergence in measure. This proves the same incidence and windings, with arcwise \(C^1\) convergence in flat lifts; signed curvatures converge by the constant-curvature equation.

### 2.2. Geometry of the nearby stationary networks

For \(F\), the contractible pair lifts to a planar bubble, hence costs at least the Euclidean minimum. For \(B\) the three winding loops each cost at least \(b\). In the band-lens network the unbroken winding loop between the bulk labels must be straight: a lift with constant nonzero curvature would be bounded. Their pressures therefore agree. The other bulk-to-bulk arc is straight, and the lens consists of equal-radius caps on a common chord. The angles force their half-angles to be \(\pi/3\) and the straight continuation to follow the chord, on the branch near the reference. The winding loop made of the remaining straight portion and the chord has length \(b\). The lens area is \(D R^2\) for cap radius \(R\), and the two caps minus the chord cost \(2DR\), giving the specified \(L\).

For a chain we verify the symmetry, rather than assuming it for nearby stationary networks. We recall the dimensionless coordinates used below and in §7. In one period of the lift the transverse separator chord has length \(X\) after dividing by the period, and the outer chords have lengths \(y,z=1-y\), \(1/2\le y<1\). Put
\[
 \beta=\pi/6,\qquad
 \tan\delta=\frac{y-z}{\sqrt3+2yz/X},\quad
 v_\pm=\beta\pm\delta,\quad
 J(q)=q/\sin q,\quad M(q)=\frac{q-\sin q\cos q}{2\sin^2 q}
\]
with the continuous values at zero. For a standard chain the normalized areas and score are [R, §2]
\[
 \begin{aligned}
 A&=Xy+y^2M(v_+)-X^2M(\delta),\\
 B_0&=Xz+z^2M(v_-)+X^2M(\delta),\\
 C&=2[XJ(\delta)+yJ(v_+)+zJ(v_-)] .
 \end{aligned}                                                      \tag{6}
\]
At a minimizing reference, \(0<X<1/2\), \(0\le\delta<\beta\). Orient the period horizontally and use upper and lower for its transverse sides.

The upper and lower outer arcs of each lifted cell have **distinct centers** at the reference. In the normalized coordinates, the upper center has vertical coordinate \(X/2-z\cot(v_-)/2<0\) for the cell of chord \(z\), taking the symmetry axis at zero. Indeed
\[
        \frac{X}{z}\tan v_-=\frac{\sqrt3 X+y}{1+y+\sqrt3 yz/X}<1 .
\]
For the other cell interchange \(y,z\) in this identity and use \(v_+\). The lower center is the reflection of the upper. These distinctions and the positivity of the two enclosed pressures relative to the exterior persist in the convergent networks.

Consider one separator in a nearby lift. Reflection about its chord's perpendicular bisector exchanges its endpoints and the tangent rays along the separator there, also when straight. By the \(120^\circ\) angles it exchanges the incident upper and lower outer rays of each respective cell (the correspondence of the rays is fixed near the reference). Equal radii and the common bending toward that cell then exchange the two outer arc centers. Thus the bisectors at **both** ends of a cell coincide: each must be the perpendicular bisector of its two distinct centers. Propagating along the lift gives a single axis, necessarily parallel to the winding vector by periodicity. All transverse chords are perpendicular to it and centered on it.

To see that their lengths agree, work now in physical units. Let the two enclosed pressures be \(\kappa_i\ge\kappa_j>0\) relative to the exterior. At either end of cell \(i\), for transverse chord length \(s\) put \(\gamma=\arcsin((\kappa_i-\kappa_j)s/2)\). We are on short separator arcs, with \(0\le\gamma<\beta\). The upper outer center of cell \(i\) has ordinate
\[
                      s/2-\kappa_i^{-1}\cos(\beta-\gamma).
\]
Indeed the separator bends into the other cell, with endpoint tangent inclined by \(\gamma\) from the transverse chord, so the \(120^\circ\) junction gives the stated outer tangent angle. At equal pressure use \(\gamma=0\). The derivative with respect to \(s\) at fixed pressures is
\[
  \frac12-\frac{\kappa_i-\kappa_j}{2\kappa_i}
                        \frac{\sin(\beta-\gamma)}{\cos\gamma}>0 .
\]
The same upper center serves both ends, so the two transverse lengths agree. There are just these two separators per period. The outer chords are consequently parallel to the axis, with half-angles \(\beta-\gamma,\beta+\gamma\) respectively. The latter chord is at least as long by the pressure ordering. The curvature difference gives the tangent relation in (6). This is exactly the standard chain near the reference, and its score is the claimed local branch by the nonsingular inverse in [R]. This finishes (5).

## 3. Shortening long tori while retaining phase information

Write \(d(\mathcal U,\mathcal V)\) for area of disagreement. For a partition on \(X_H\), let \(f_i(s)\in[0,1]\) be the fraction of label \(i\) on the unit circle at axial coordinate \(s\). The set of mixed levels, where the circle has more than one label in positive length, has measure at most \(P/2\) by slicing: there are at least two jumps on each such good circle. Work on good levels with both traces equal to the slice and no perimeter charged on the cut. These have full measure.

Suppose target areas \(x_1\le x_2\le x_3\) are fixed and a partition has areas \(v\) with \(|v-x|<1\), and \(P\le4\). Set
\[
 \tau_i=(x_i-6)_+,\qquad H'=H-\sum_i\tau_i,\qquad x'=x-\tau .
\]
There is a partition on \(X_{H'}\) with areas \(v-\tau\) and no greater perimeter. For any subset \(S\) of labels with \(\tau_i=0\) for \(i\in S\), it preserves all the moments
\[
                     \int\left(\sum_{i\in S} f_i(s)\right)^k ds,
                        \qquad k=1,2,\ldots .                     \tag{7}
\]
Whenever a positive deletion is needed, the pure good levels of that label have length at least \(v_i-2>\tau_i\). Choose compact subsets of these levels of lengths \(\tau_i\), using inner regularity and nonatomicity (one can truncate a larger compact set by a closed interval). Cover the disjoint compact sets by finite unions of intervals in disjoint open neighborhoods with total excess length tending to zero. Cut the axial circle first at a point outside these neighborhoods, possible since \(H'>0\). In each interval component of the covers take the span of the compact subset there, ignoring empty or singleton portions. Delete those spans and identify their ends by the identity in the unit-circle variable. The traces match, so this adds no perimeter. The removed lengths and areas approach the prescribed amounts, and the change in (7) tends to zero because on the deleted compact sets those integrands vanish. Rescale the axial coordinates to \(H'\) by factors tending to one and take a BV limit. This proves the assertions, since the moments are continuous under convergence in measure on bounded tori. In particular no openness of the pure-level sets is presumed.

For targets with \(x_1<1\) this gives \(1\le H'\le13\), and
\[
                            J_H(x)=J_{H'}(x').                     \tag{8}
\]
Indeed any clipped second area still gives (4); clipping only the third leaves both smaller areas unchanged.

Here is how (7) distinguishes phases when there is clipping. At compactified limiting data with \(H'\ge6\) the unique shortest axis up to sign is the unit-circle direction. The essential suprema of the retained fractions, or their sums, are determined by (7), by taking the limits of the \(k\)-th roots. If only the third label is clipped, so it has limiting area 6, and the first has limiting area at most 1, use the following tests for a limiting minimizer:

* Only \(B\) has \(\operatorname{ess\,sup}f_1=1\).
* Of the remaining types only \(L\) has \(\operatorname{ess\,sup}f_2=1\).
* Of \(C,F\) only \(C\) has \(\operatorname{ess\,sup}(f_1+f_2)=1\).

In fact \(F\) has diameter strictly below one. In \(C\) the union fills the entire circumference between the upper and lower endpoint lines; neither cell individually fills it. In that middle strip the cell of larger axial chord has width at most \(y<1\), and the other at most \(z+X\tan(\delta/2)<1\) by (6); outside the strip the widths are bounded by their own axial chords. In \(L\) the uniquely smallest label is the lens by [T], of area at most \(u\), with axial-circle projection of length at most \(\sqrt{3u/D}<1\). The straight opposite line clears the lens, leaving a pure interval of the second label. When the second and third areas tie at 6 the same observation holds for either band. In \(B\) each label has its own pure interval. If both second and third labels are clipped, only \(L,B\) are possible by (4) and [T], so only the first test is needed.

For two partitions on the **original** torus, the absolute difference of any of the moments (7) is at most \(k\) times the area of disagreement, regardless of \(H\), by the unit slice width. Consequently two sequences close in measure can be shortened independently without losing this identification of their limiting minimizing types.

## 4. A quadratic lower support in partition space

Put \(\Phi(s)=\sqrt{1+s^2}-1\) for \(s\ge0\). It is increasing, convex, 1-Lipschitz and bounded above by \(s^2/2\). Also \(\Phi(bs)\le b^2\Phi(s)\) for \(b\ge1\).

**Lemma.** There is \(A=A_\eta\ge1\) such that for every \(H\ge1\), every target \(x\) with \(\min x_i\ge\eta\), and every reference partition \(\mathcal U\) of \(X_H\), there is a vector \(p\), \(|p|\le A\), for which every partition \(\mathcal V\) of areas \(v\) satisfies
\[
 P(\mathcal V)\ge J_H(x)+p\cdot(v-x)
       -A\left[\Phi(d(\mathcal U,\mathcal V))+\Phi(|v-x|)\right].    \tag{9}
\]
Norms of area vectors are Euclidean. There is no area condition on \(\mathcal U\). We require no continuity in the choice of \(p\).

Assume otherwise, taking data indexed by \(j\) for which \(A=j\) fails. Sort each target. With \(p=0\) take a violating partition \(\mathcal V_j\). Its areas tend to the target in difference, its distance to the reference tends to zero and \(P(\mathcal V_j)<J_H(x)\le3\). We suppress subscripts on the varying data. We may take \(x_1<1\), since if \(x_1\ge1\) all nearby areas are above \(t\) and the minimum is 3 by [T].

Pass to a subsequence with the clipped labels fixed, allowing none, and \(H',x'\) converging. Apply §3 to \(\mathcal V_j\). The shortened partitions converge after extraction to a minimizing partition at the limiting data, by (8), BV lower semicontinuity and continuity of the positive-area profile on compact data. That continuity follows from BV compactness and smooth area corrections on a limiting minimizer as in §2, allowing the linear change of period. All three limiting areas are positive. At this limiting partition take its local score \(Q\) from (5), and set
\[
                         p_j=\nabla_v Q_{H'}(x').
\]
These vectors stay bounded. If some equivalent markings need different extension choices, use the same smooth score formula on the marked labels throughout.

For large \(j\) take a violating partition \(\mathcal W_j\) for \(p_j\). Again its areas \(w\) differ by \(o(1)\) from \(x\), its distance to \(\mathcal U\) tends to zero and \(P(\mathcal W_j)\le J_H(x)+o(1)\). Indeed \(|w-x|\le1+\Phi(|w-x|)\), so the bounded linear coefficient cannot offset either penalty as \(j\to\infty\). Shorten by the **same target amounts** \(\tau\), and extract a minimizing limit as before. If no labels were clipped the two limits coincide by the triangle inequality. Otherwise \(H'\ge6\) in the limit; the retained moments coincide by §3, so the type is the same. The scores then use the same formula: the axis is unique, \(F,C\) enclose precisely the first two labels if present, \(L\) uses the first, and \(B\) has constant score 3. In particular (5) applies at this second limit with the same smooth score, irrespective of its placement.

With a fixed Taylor bound \(M\), for large \(j\) we obtain
\[
 \begin{aligned}
 P(\mathcal W_j)&\ge Q_{H'}(w-\tau)\\
   &\ge Q_{H'}(x')+p_j\cdot(w-x)-M|w-x|^2\\
   &\ge J_H(x)+p_j\cdot(w-x)-M|w-x|^2 .
 \end{aligned}
\]
This contradicts the violation because \(\Phi(s)\ge s^2/3\) on \([0,1]\). This proves (9).

As a consequence, let \(\mathcal V\) be any random labeled partition with mean areas \(x\) in the stated range and \(\mathcal V'\) an independent copy. Then
\[
 \mathbb E P(\mathcal V)\ \ge\
       J_H(x)-4A\,\mathbb E\Phi(d(\mathcal V,\mathcal V')).           \tag{10}
\]
Use (9) at a fixed reference \(\mathcal U\) and average. The linear term vanishes. Then average the resulting inequality over \(\mathcal U=\mathcal V'\); no measurable selection of \(p\) is needed. Jensen and \(|v-v'|\le\sqrt3\,d(\mathcal V,\mathcal V')\) give
\(\mathbb E\Phi(|v-x|)\le3\mathbb E\Phi(d(\mathcal V,\mathcal V'))\).
This is a statement about closeness of partitions, not semiconvexity of the minimum as a function of areas.

## 5. Products with a short flat torus

Take any finite-perimeter cluster \(\mathcal E\) on \(X_H\times Y\) at volumes \(|Y|x\). Normalize Haar volume on \(Y\) to probability \(\lambda\), and let \(\mathcal E_s\) be the slices on \(X_H\). Write \(g(s)=P(\mathcal E_s)\), \(v(s)\) for their areas, and \(\mu\) for the interface measure of the product cluster. At interfaces use the norms of the horizontal and fiber components of the unit normal \(N\), independent of orientation. Under projection \(\pi\) to \(Y\), BV slicing gives
\[
 \frac1{|Y|}\pi_\#(|N_X|\mu)=g\lambda,\qquad
 \nu:=\frac1{|Y|}\pi_\#(|N_Y|\mu)=q\lambda+\nu^\perp ,
                   \quad \nu^\perp\perp\lambda .
\]
The triangle inequality for the projected vector measure yields
\[
        \frac{P(\mathcal E)}{|Y|}
          \ge\int_Y\sqrt{g^2+q^2}\,d\lambda+\nu^\perp(Y).          \tag{11}
\]

We retain some vertical cost in (10). For a fixed reference \(\mathcal U\), write \(S(s)\) for the right side of (9) on the slice. It is bounded above by \(M=3+A\), since \(r-\Phi(r)\le1\). As \(g\ge\max(0,S)\),
\[
           \sqrt{g^2+q^2}\ge S+M^{-1}\Phi(q) .
\]
Indeed \(\sqrt{b^2+q^2}-b\) decreases in nonnegative \(b\), and at \(M\ge1\) is at least \(\Phi(q)/M\). Apply (11) and average as in (10), with independent \(s,t\) of law \(\lambda\), to get
\[
 \frac{P(\mathcal E)}{|Y|}\ge J_H(x)
      +M^{-1}\mathcal R
      -4A\,\mathbb E_{s,t}\Phi(d(\mathcal E_s,\mathcal E_t)),
 \qquad
             \mathcal R=\int_Y\Phi(q)\,d\lambda+\nu^\perp(Y).       \tag{12}
\]

For \(b=\operatorname{diam}Y\le1\) we claim the dimension-independent bound
\[
       \mathbb E_{s,t}\Phi(d(\mathcal E_s,\mathcal E_t))
                              \le b\,\mathcal R.                    \tag{13}
\]
Indeed the distance of slices is the norm of the difference of their indicator vectors in \(L^1(X_H;\mathbb R^3)\) using half the sum of absolute values. Convolve the indicators in \(Y\) with a smooth nonnegative approximate identity \(\rho\) of unit \(\lambda\)-integral. At \(s\) the half-sum of the \(L^1(X_H)\) norms of the fiber gradients of these convolutions is at most \((\rho*\nu)(s)\), by the distributional derivative formula and the definition of \(\nu\). For any displacement \(w\) choose its shortest representative in the covering Euclidean space. The norm of the difference of smoothed slices at \(s,s+w\) is at most
\[
             b\int_0^1(\rho*\nu)(s+\sigma w)\,d\sigma .
\]
Apply \(\Phi\), Jensen and translation invariance, and integrate in \(s\). The bound is
\[
 \int_Y\Phi(b\,\rho*\nu)\,d\lambda
  \le b\int_Y\Phi(\rho*q)\,d\lambda+b\,\nu^\perp(Y)
  \le b\,\mathcal R ,
\]
by convexity, \(\Phi(0)=0\) and the Lipschitz bound for the singular part. Integrate in \(w\) and remove the smoothing by \(L^1\) convergence and the Lipschitz property. This proves (13).

Now (12) gives the normalized cost at least
\[
                      J_H(x)+(M^{-1}-4Ab)\mathcal R .
\]
For \(b<(4AM)^{-1}\) equality with the planar minimum requires \(\nu=0\), hence independence of the fiber coordinate by connectedness of \(Y\) and vanishing of the distributional fiber derivatives. Product competitors give the converse, proving Theorem 1 for arbitrary flat torus factors.

On a circle of circumference \(\epsilon\), the distance of almost every pair of slices is at most \(\alpha\). By (10) the horizontal cost is at least \(\epsilon(J_H-2A\alpha^2)_+\). The vertical cost is at least \(2\alpha\) since a mixed circle has at least two jumps. The triangle inequality for the two components now gives
\[
 P^2\ge \epsilon^2(J_H-2A\alpha^2)_+^2+4\alpha^2
       \ge \epsilon^2J_H^2+(4-12A\epsilon^2)\alpha^2 .
\]
This proves (1), including for arbitrary circle lengths.

## 6. The slab region

In the notation of [T], \(u=m_1\) and \(t=m_b\). The sections in that theorem give \(J_H<3\) exactly on (2), with the equality types stated in Theorem 2. In particular for \(m<u\) the band-lens score is already below 3, whether or not that phase wins. Whenever \(J_H<3\), the lifted planar competitor gives strict improvement even without a lower bound on \(m\). For \(J_H=3\) we have \(m\ge u\), so Theorem 1 applies with \(\eta=u\), proving (2) and the complete tie statement.

We give the area calculation with respect to the coordinates \(x_1,x_2\); the constant metric Jacobian cancels in the fraction, and total coordinate area is \(H^2/2\). The union of the three strips \(x_i<u\) has fraction \(1-(1-3u/H)^2\), subtracting the inner simplex. In the remainder, the corner piece \(u\le m<t,\ m\le n<V(m)\) has the third entry strictly largest because
\[
                          t+2V(u)<1                                \tag{14}
\]
as shown next. There is no clipping at any \(H\ge1\). The six permutations are disjoint off area-zero ties, contributing coordinate area \(6\int_u^t(V(m)-m)\,dm\). Adding the strip fraction gives (3).

## 7. A nonvariational quadrature and elementary bounds

For \(1/2\le y\le .62\), solve (6) for \(X=X(y)\) by \(C=3\). This is a strictly increasing equation in \(X\) here: \(J'\) is nonnegative and increasing on the angles in use, \(\delta_X\ge0\), and \(yJ'(v_+)-zJ'(v_-)\ge0\). At \(X=.4\), \(\delta<.09\) and \(v_+<.614\), so \(C/2<1.5\) by \(J(q)\le1/(1-q^2/6)\). On the other hand \(C/2\ge X+J(\beta)\) by convexity and \(yv_++zv_-\ge\beta\). Thus
\[
                         .4<X(y)<.453 .
\]
Set \(m(y)=B_0(X(y),y)\), \(n(y)=A(X(y),y)\). Then \(m\) strictly decreases and \(n\) strictly increases: the determinant of \((A,B_0)\) with respect to \((X,y)\) is negative by [R, §2], and both area derivatives of the chain score are positive by [R, §3]. For example \(m'=C_n\det(\partial(A,B_0)/\partial(X,y))/C_X\), using \(C_n\) in area coordinates. The starting values are \(m(1/2)=n(1/2)=t\) from the diagonal formula \(C=4m+\pi/3+\sqrt3/2\).

At \(y=.62\), the tangent formula gives \(.08<\delta<.09\), so \(v_-<.444\). The bound
\[
            M(q)\le \frac{q}{3(1-q^2/6)^2}
\]
follows by integrating \(2\sin^2 q\) for its numerator. Therefore
\[
     m(.62)<.453\cdot .38+.38^2\cdot .159+.453^2\cdot .031<.203<u.
\]
There is a unique \(y_*\in(1/2,.62)\) with \(m(y_*)=u\). On this segment
\[
                       V(m(y))=n(y).
\]
Indeed (6) gives the same short level curve \(C=3\) starting at \(t,t\) as [T]. The local graph in \(m\) is unique since \(C_n>0\); continuity and the nonsingular chart through the endpoints give the identity throughout. Equivalently the integral in (3) is
\[
                 \int_{1/2}^{y_*}(n(y)-m(y))(-m'(y))\,dy .
\]

For \(u<m<t\), the pressure ratio in [T, (2)] simplifies by the tangent formula to
\[
         -V'(m)=\frac{C_m}{C_n}
           =\frac{y\sin v_-}{z\sin v_+}
           =\frac{y+\sqrt3 X}{z+\sqrt3 X}
           <1+\frac{.24}{.38+.4\sqrt3}<1.225 ,
\]
and it is strictly greater than one. Consequently
\(t+2V(u)<3t+2.45(t-u)<1\), proving (14). Integrating the bounds on \(-V'\) gives
\[
           12(t-u)^2-9u^2<K<13.35(t-u)^2-9u^2 .
\]
The decimal bounds in (3) and all the elementary comparisons above follow with \(3.141592<\pi<3.141593\), \(1.732050<\sqrt3<1.732051\), and \(\arctan s\in[s-s^3/3,s]\) for \(s\ge0\).

## Dependencies and scope

* [C] J. Corneli et al., [The double bubble problem on the flat two-torus](https://arxiv.org/pdf/math/0308262), Theorem 6.1 and the geometry in §7.
* [R] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md), especially §§2–4.
* [T] [The two triple points and all phase transitions of the cylindrical double bubble](https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md), especially §§1–3, 5–6.
* [CLM] M. Cicalese, G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. I. The planar case](https://arxiv.org/pdf/1409.6652), local almost-minimality and Theorem 5.2. The short-edge exclusion in §2.1 follows the length argument of [the surface frame reduction, §§2–3](https://github.com/blakestone-x/math/blob/ef24fe1a5928e6558ed3df17bf8ace7d08f47390/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md).
* [S] [Saddle points of double-bubble profiles and exact minimizers on thin three-tori](https://github.com/blakestone-x/math/blob/7c2ccb5c3fe8b0d029be82e08ca9b32be83c7c86/Square-Partitions/double-bubble-thin-three-tori-saddle-3375/theorem.md). Its Theorem 2 gives an effective product regime inside one strict chain patch. Here the local support, compactification and fiber argument address all phases and their crossings for rectangular bases, without an effective threshold.
* [U] [Uniform large-bulk double bubbles and the eventual exact quadratic law for long rectangular tori](https://github.com/blakestone-x/math/blob/ef24fe1a5928e6558ed3df17bf8ace7d08f47390/Square-Partitions/uniform-capillary-and-exact-exception-area-3476/theorem.md). This gives a profile-defined coefficient for general rectangular bases. The proof here does not use that result or the capillary classification on which it relies.

A limited literature check on December 17, 2026 included [Carrión-Álvarez et al.](https://arxiv.org/abs/math/0208120) on the three-torus and the single-region product problems of [Ritoré–Vernadakis](https://arxiv.org/abs/1312.1581) and [Ruiz–Vázquez Juárez](https://arxiv.org/abs/2601.06421v2). The two-volume result here does not classify all phases of the cubic three-torus. No historical priority, formal verification or external peer review is claimed.
