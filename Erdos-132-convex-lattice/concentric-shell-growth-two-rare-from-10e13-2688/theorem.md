# Growing a family of concentric shells: two rare distances from \(10^{13}\) onward

**Theorem.** Every set of \(n\ge10^{13}\) distinct Euclidean plane points determines two different positive distances each realized by at most \(n\) unordered pairs.

This lowers the sufficient threshold \(10^{19}\) of [1996][b1996]. It does not settle [Erdős–Pach #132](https://www.erdosproblems.com/132) at all orders, and no optimality or priority is asserted.

**Method.** The cyclic frame and angular comparison methods of [1995][b1995], [1996][b1996] are used at new parameters, not by invoking their order thresholds. First restrict the frame estimate to a conic to find a circle among sites supporting one of the two largest distances. Then keep adding shells about that center. The two squared distances to an ordered edge map each pin circle to an ellipse. Equal ellipses would have to preserve or exchange radii, and the exchange is prevented by using complementary populations. This forces the next shell to be large until at least \(0.466n\) supported sites are on large shells. A comparison of equal-distance counts then forces one circle too large for a refined angular grid. For related uses of two anchors and matched radii see [1997][b1997] and [2466 §1][b2466]. The ellipse comparison below uses only pins already on specified circles; it does not invoke an asymptotic covering theorem. All terminating decimals are exact rationals.

## 1. Supported sites and ordered profiles

Assume a counterexample. Write \(L\) for the number of realized positive distances. By [2199][b2199] the diameter graph is a forest, hence its multiplicity is at most \(n\). All smaller positive distances have multiplicity greater than \(n\), giving
\[
           (L-1)(n+1)+1\le n(n-1)/2,\qquad L\le n/2.
\]
Normalize the largest two to \(D>1\) and one. Let \(A\) consist of all diameter endpoints, and \(B\) of all remaining sites with a unit neighbor. Their union \(U\) retains both largest lengths and every unit pair. By [Vesztergombi's second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6), also stated in [Clemen–Dumitrescu–Liu §2.2](https://arxiv.org/pdf/2505.04283v5#page=5), there are at most \(3|U|/2\) unit pairs. Thus
\[
                             |U|>2n/3 .
\]
Choose one witness \(P_X\) at distance \(D\) for each \(X\in A\), at distance one for each \(X\in B\). The witness disk through \(X\) contains its entire class \(A\) or \(B\) and strictly exposes \(X\) there. These are two separately strictly convex classes; joint convexity is not assumed. All witnesses are retained as data when restricting the sets of pins or anchors.

For a pin \(X\in U\) call a target \(Y\in U\) unusable if
\[
 X=Y,\quad XY\ge1,\quad P_XP_Y=D,\quad P_XY=D,\quad XP_Y=D. \tag{1}
\]
Here juxtaposition denotes distance. Use the cyclic order in each target class. As in [1995 §2][b1995], the usable targets split into at most two linear lists per class, one on either side of the ray \(XP_X\), with distances from \(X\) strictly monotone on each. To recall why, \(X\) and the usable targets of one class are strictly exposed in their union with \(P_X\) by their respective witness disks, using (1). The targets thus occur in angular order at \(X\), up to a cyclic starting point, within the open semicircle about \(XP_X\); none can be between \(X\) and \(P_X\). If targets \(Y,Z\) on one side are at increasing angular deviations and \(XZ\ge XY\), put \(X=0\) and denote the vectors of \(P_X,Y,Z,P_Y\) by \(p,y,z,w\). Then \(y=\alpha p+\beta z\) with positive coefficients, \(\beta<1\) by perpendicular projection and \(\alpha+\beta>1\) by exposure. Squared distance comparisons give
\[
  w\cdot p\ge0,\qquad w\cdot p>w\cdot y,\qquad w\cdot z\ge w\cdot y
\]
using \(|w-p|\le1\le|p|,\ |w-p|,|w-z|\le |w-y|\), and \(|p|>|y|\). This contradicts \(w\cdot y\ge(1-\beta)w\cdot p+\beta w\cdot z\).

Select \(u\) anchors in the two classes, omitting classes with fewer than three selected sites. Use all \(u\) cyclic consecutive ordered triples, or all \(u\) cyclic ordered edges, in counterclockwise order within each class. For each of \(v\) pins keep only starts with the whole triple or edge usable and consecutive inside one linear list. Each unusable target costs at most three or two starts respectively, plus a total of at most eight or four starts per pin at list ends. Further discards are permitted. A profile is the ordered list of distance ranks from the pin to the indicated anchors, among the \(L\) lengths. Its span is its largest minus smallest rank. For any pin the sum of retained spans is at most \(8L\) for triples or \(4L\) for edges by telescoping on the lists.

Let \(E\) count ordered pairs of retained occurrences having equal profiles, including self-pairs. If at least \(\phi uv\) occurrences remain, then
\[
 \begin{array}{ll}
    E\ge 3\phi^4 u^4 v^2/(512 L^3) &\text{for triples},\\
    E\ge \phi^3 u^3 v^2/(18 L^2) &\text{for edges}.              \tag{2}
 \end{array}
\]
Indeed use weights \((1-s/T)_+\) at span \(s\), where \(T=16L/(\phi u)\) or \(12L/(\phi u)\), respectively. The retained weight is at least \(\phi uv/2\) or \(2\phi uv/3\). Over distinct possible profiles the squared weights sum to at most \(LT^2/6\) or \(2LT/3\): for triples bound the sum by \(2L\int_0^T x(1-x/T)^2\,dx\), using \(s-1\le x\) on \([s-1,s]\) for the number of intermediate choices, and for edges use \(2L\int_0^T(1-x/T)^2\,dx\). Cauchy–Schwarz proves (2).

For a set of \(u\) sites used as both pins and anchors, suppose no witness is assigned more than \(F\) of them. Then (1) costs at most \((4F+8)u\) ordered pairs. The first two tests cost at most \(6u\), by the forest bound and the same second-distance bound on this subset (if there is no retained diameter, a realized unit is the largest length and has at most \(u\) pairs by the planar diameter bound). Orient the diameter forest with outdegree at most one. For \(f(T)\) the witness counts, the third test costs at most \(2\sum_{T\to W} f(T)f(W)\le2Fu\). Each of the last two costs at most \(u+Fu\) by the same orientation, replacing one count by a site indicator. Hence for triples one may use
\[
                       \phi=1-(12F+32)/u                     \tag{3}
\]
when positive.

## 2. A circle among the supported sites

For two ordered triples of anchors \(a_i,b_i\) having equal profiles at pins \(x,y\), subtraction of squared distances gives \(y=Kx+t\) with \(K\) invertible, since both triples are noncollinear. The three polynomials
\[
                       |x-a_i|^2-|Kx+t-b_i|^2               \tag{4}
\]
are identical by construction, and vanish at the source pins. An identically zero polynomial implies congruence by comparing quadratic terms and evaluating at the anchors. Ordered triples have the same orientation, so such congruences are direct. At any one triple the profile is injective in the pin.

**Conic restriction.** A nonzero quadratic equation with nonscalar quadratic part contains at most \(6.5(n/2)^{3/4}\) sites of \(U\). This is a cyclic version of [1989 §2][b1989]. Suppose there are more; use those sites as anchors and pins, removing classes of size less than three, leaving \(u\) sites. The conic is nonsingular in homogeneous coordinates: a singular quadratic has real locus contained in two lines or a point, and no line contains three sites of either class. In particular no three of the selected sites are collinear. Each witness is used at most eight times since each of the two witness circles meets the conic in at most four points. This follows by restriction to a circle, a trigonometric polynomial of degree at most two with nonzero second harmonic. Hence (3) holds with \(F=8\).

If two triples have at least five common profiles, (4) must be a scalar multiple of this conic equation, possibly zero: five sites with no three collinear determine a quadratic up to scale, since products of the two lines pairing four sites isolate evaluation at the fifth. Hence (4) vanishes at all three source anchors; the affine map carries them to their matches and preserves their mutual distances. It is a direct isometry. The transformed conic equation likewise vanishes on the five pins, so the isometry preserves the conic up to scale. Its rotation must permute the two perpendicular eigendirections of the nonscalar quadratic part, permitting at most four angles. For each angle at most one such isometry exists: otherwise a nonzero translation preserves the equation up to scale. Quadratic terms force scale one, and the linear and constant terms would put the translation vector with last coordinate zero in the kernel of the homogeneous matrix.

Each source triple therefore has at most four target triples contributing more than four profiles, since the starts are distinct. Thus \(E\le8u^2\). With (2)–(3) and \(u>6.5(n/2)^{3/4}-4\) this would imply
\[
                   (u-128)^4\le(4096/3)L^3,
\]
impossible since \(u-128>6.2(n/2)^{3/4}\). This proves the restriction.

**First shell.** Let \(H_U\) be the maximum number of sites of \(U\) on one positive-radius circle. We claim
\[
                              H_U>.0015n.                      \tag{5}
\]
Suppose otherwise. Use all of \(U\) except classes of size less than three, with \(u=v>.666n\). Here \(F\le2H_U\) and (3) gives \(\phi>.945\). For noncongruent triples, (4) and the conic restriction give at most
\[
                 M=\max\{H_U,4,6.5(n/2)^{3/4}\}
\]
shared profiles per ordered pair of triples: a scalar quadratic part gives only a circle, line, point or empty set.

For congruent triples use the normalized-frame second moment of [1995 §4][b1995]. We detail the parameters to distinguish \(H_U\) from an ambient circle bound. Normalize each ordered congruence class of \(t\) triples to a common template by direct isometries \(g_i\). For a pin \(z\) and triple \(k\), count indices \(i\) in its class with \(g_i z\) in the image of the pin set under \(g_k\). Summing these counts bounds the congruent energy; in their second moment equal angles cost at most \(2u^3\) since a nonzero translation cannot carry three sites of a strictly convex class back into that class ([1989 §2][b1989]). For unequal angles let \(w\) be the center of \(g_i g_j^{-1}\), and \(f_w\) the maximum multiplicity of \(g_k^{-1}w\) over the class. The bound (7) of [1995][b1995] gives cost at most \(2u f_w+2\sqrt{2u}\,t\) for the ordered pair \(i,j\), by splitting the conjugate rotation domains according to output class. With \(E_w\) the number of such ordered pairs at \(w\), that same section gives
\[
                  \sum_w f_w E_w\le21t^{5/2}+(100/99)tH_U^2.
\]
Indeed the fibers for distinct center-image pairs intersect in at most one index, and a fiber uses different inverse images of any fixed template anchor other than \(w\) on a positive-radius circle. All those images are sites of \(U\), so the fiber cap is \(H_U\). This is the only circle cap needed in that second moment. Summing over classes and using Cauchy–Schwarz on the \(u^2\) counts, then adding the noncongruent cost \(Mu^2\), yields
\[
         \frac{3(.945)^4 u^3}{512L^3}
         \le \frac M u+
             \sqrt{\frac{200 H_U^2}{99u^2}+\frac{50}{\sqrt u}} .
\]
But the left side is greater than .011, and the right side less than .009 by \(n^{1/4}\ge1778\), \(u>.666n\). This proves (5).

## 3. Two-circle counting with explicit constants

We will use two related drawing estimates. The argument refines [1962 §1][b1962] and [1978 §1][b1978].

**Drawing bound.** Suppose \(b\) angular curves are tested against \(v\) angle pairs on a product of two circles. Each curve equates two nonconstant affine functions of the two respective unit vectors. Suppose any two curves meet in at most four points and at most four curves pass through any two distinct data points. The number of incidences is at most
\[
                       8(vb)^{2/3}+16v+17b.                    \tag{6}
\]
Cut the torus along seams missing the data. On each curve separately, cutting at the two critical angles of each functional costs at most eight incidences. In the resulting at most nine open rectangles the curve is empty or one monotone arc. Connect consecutive incident data on each arc. There are at least \(I-17b\) edges for \(I\) incidences, with multiplicity at most four. Distinct parent curves meet at most four times; pieces on a single curve have disjoint interiors. As in [1978 §1][b1978], resolve multiple crossings or tangencies locally by chords, using noncrossing spokes at data vertices, so there are at most \(2b^2\) crossings.

From each group of edges with the same two ends retain at most one: give each of its edges probability \(1/4\), leaving any excess probability for retaining none. Make these choices independently between groups. Then the expected size of the simple graph is a quarter of the original edge count and the expected crossings are at most \(2b^2/16\). For a simple graph drawn with \(C\) crossings the crossing bound recalled in [1962 §1][b1962] gives at most \(4v+(64v^2 C)^{1/3}\) edges. Taking expectations and using concavity yields (6).

**A plane test.** For unit vectors \(U_1,U_2\), radii \(a,b>0\), nonzero vectors \(p,q\), the equality
\[
 |aU_1-p|=|bU_2-q|
\]
is the hyperplane
\[
       2a p\cdot U_1-2b q\cdot U_2=a^2-b^2+|p|^2-|q|^2.         \tag{7}
\]
Call it unmatched if the unordered multisets \(\{a,|p|\}\), \(\{b,|q|\}\) differ. Then every affine two-plane in this hyperplane contains at most four points of the product of unit circles. Indeed if both coordinate projections have rank at most one, each leaves at most two choices. Otherwise write the plane, swapping coordinates if necessary, as \(U_2=TU_1+d\). The norm condition on \(U_2\) has at most four roots on the first circle unless identically true. An identity gives \(T^{\mathsf T}T\) scalar and \(T^{\mathsf T}d=0\) by its harmonics. The zero matrix would contradict (7); hence \(T\) is orthogonal and \(d=0\). Then \(a|p|=b|q|\) and \(a^2+|p|^2=b^2+|q|^2\) by (7), which is a match.

For fixed \(a,b\), an unmatched hyperplane specifies at most two ordered pin pairs \(p,q\), and at most one if \(a=b\). Indeed replacing \((p,q)\) by \((\lambda p,\lambda q)\) for nonzero \(\lambda\) requires
\[
        (\lambda-1)\big(\lambda(|p|^2-|q|^2)-(a^2-b^2)\big)=0 .
\]
Both differences cannot vanish in the unmatched case. This proves the assertions of the plane test, also used in [1992 §2][b1992].

**A single possible center.** Put \(\rho=3n^{3/4}\). Two circles containing at least \(\rho\) sites each must have the same center. Otherwise delete their intersection points and the other center from each list, and take \(t\ge\rho-3\) sites on each, denoted by \(X_j,Y_k\); the lists are disjoint. The number of ordered comparisons
\[
                     |X_j-Y_s|=|X_k-Y_l|
\]
is at least \(t^4/L\). Exclude the comparisons with \(X_j,X_k\) equidistant from the center of the \(Y\)-circle, or with \(Y_s,Y_l\) equidistant from the center of the \(X\)-circle. These cost at most \(8t^2\): in each direction there are at most \(2t\) equal-radius ordered pairs by nonconcentricity, then at most \(2t\) matching ordered pairs by circle intersection.

The remaining point indices \(s,l\) and curve indices \(j,k\) give (7) with \(a=b\) the \(Y\)-radius and origin its center. The hyperplanes are unmatched and distinct. Two have at most four common data pairs, indeed at most four common points on the entire product, by the plane test. Conversely at most four curves go through any two distinct data pairs by the identical argument interchanging the circles and using the exclusions on the \(Y\)-pairs. Thus (6) gives
\[
               2t^4/n\ \le\ t^4/L\ \le\ 8t^{8/3}+41t^2.
\]
This is impossible since \(t\ge2.99 n^{3/4}\) and \(2(2.99)^{4/3}>8+41/t^{2/3}\).

## 4. Adding shells by two-anchor profiles

Choose \(O\) at the center of a circle attaining \(H_U\). Each circle of any other center holds at most \(\rho\) sites of \(U\), by maximality if \(H_U\le\rho\), otherwise by §3. List all positive-radius circles about \(O\) meeting \(U\), called shells, in order of nonincreasing \(U\)-populations \(m_1,m_2,\ldots\). The possible central site is separate.

**Claim.** An initial segment of this list has total population at least \(.466n\), and every shell in it contains at least \(.0024n\) sites of \(U\).

Consider a prefix of \(s\ge1\) shells, all of size at least \(.0001n\), of total \(v=\nu n<.466n\). By (5) we can start with the first shell, and
\[
                  .0015<\nu<.466,\qquad s\le10^4\nu .
\]
There are more supported sites off the prefix since \(|U|>2n/3\). Put \(y=m_{s+1}/n\). If \(y\ge.0024\) there is nothing to check about this extension. Suppose instead \(y<.0024\).

Use all \(v\) prefix sites as pins. Take as anchors all other sites of \(U\) except \(O\) and the sites on the shells of radii \(D,1\), dropping any remaining class with less than three sites. Each of those two shells, if still present after removing the prefix, costs at most \(yn\). Thus the number of anchors \(u=\xi n\) satisfies
\[
                  \xi\ge .6618-\nu>.1958 .                    \tag{8}
\]
In particular no anchor has witness \(O\), and none is a diameter mate of \(O\). In addition to the usual edge-profile restrictions, discard anchor edges whose supporting line contains \(O\), at most two per class: a point exterior to a convex polygon lies on two supporting lines, and a boundary point lies on at most two edge lines.

We check usability even when many pins have the same witness. Let \(f(T),g(T)\) be the witness counts on the pins and anchors. For \(T\ne O\),
\[
                   f(T)\le4s,\qquad g(T)\le2\rho.
\]
The first follows by intersecting the two witness circles with the \(s\) pin shells; the second uses §3 and maximality. We have \(g(O)=0\). For pins with \(P_X\ne O\), the third, fourth and fifth columns of (1) cost at most \(2\rho v+4su,\ v+4su,\ u+2\rho v\), respectively, by the outdegree-one orientation as in §1. The fifth bound in fact applies to all pins.

For pins with witness \(O\), the fourth test is impossible by the choice of anchors. For the third test we claim
\[
                    \sum_{T:\,OT=D}g(T)\le4\rho                \tag{9}
\]
when \(O\) is a site. At most two extreme mates of \(O\) in the diameter fan can occur as witnesses of the anchors. Any intermediate mate is a leaf by [2255 §2][b2255], so could witness only \(O\) among active sites. Nor can it witness any diameter isolate: a unit disk at that isolate contains both extreme mates, hence strictly contains the open short arc between them of the \(D\)-circle about \(O\). Indeed it clips that circle in a closed arc of width less than \(\pi\), since \(1<D\), while all the mates fit in a fan of width at most \(\pi/3\). This proves (9), including the cases of at most two mates. If \(O\) is not a site there are no pins assigned to it.

Thus the unusable incidence count is at most \(8\rho v+(8s+8)n\), including at most \(6n\) from the first two tests. At most
\[
                         16\rho v+(16s+24)n
\]
pin-edge starts are lost, including list ends and the lines through \(O\). Since \(n^{1/4}\ge1778\), the retained fraction in (2) can be taken to be
\[
                            \phi=1-.0271/\xi.                  \tag{10}
\]

**Ellipse comparison.** Write coordinates about \(O\). For an ordered anchor edge \(a,b\), squared distance profiles of a pin \(z\) running around the circle of radius \(r\) form the ellipse
\[
             (r^2+|a|^2-2a\cdot z,\ r^2+|b|^2-2b\cdot z).
\]
This is a nondegenerate ellipse, parametrized injectively, by the supporting-line exclusion. For two ordered edges and two chosen prefix radii, distinct ellipses give at most four comparisons: use the second ellipse equation on the first parametrization, a trigonometric polynomial of degree at most two. If the ellipses coincide, comparison of the first-coordinate ranges gives
\[
              r^2+|a|^2=r'^2+|a'|^2,\qquad r|a|=r'|a'|.
\]
Thus the multisets \(\{r,|a|\}\) and \(\{r',|a'|\}\) agree. Exchange is impossible since pins and anchors use disjoint radii. Hence \(r=r'\) and \(|a|=|a'|\).

There are at most \(u m_{s+1}\) ordered pairs of starts at a common radius. For any such pair coincident ellipses cost at most \(v\) comparisons in all, by injectivity and equal pin radii. Therefore (2) gives
\[
        \phi^3 u^3v^2/(18 L^2)\ \le\ 4s^2u^2+u m_{s+1}v .
\]
From (8)–(10), using that \((\xi-.0271)^3/\xi\) increases in our range,
\[
 y\ \ge\ \frac{2}{9}\nu\frac{(.6618-\nu-.0271)^3}{.6618-\nu}
               -\frac{4\xi s^2}{\nu n}
 \ \ge\ \frac{2}{9}\nu\frac{(.6347-\nu)^3}{.6618-\nu}-.000019. \tag{11}
\]
The last error bound uses \(s\le10^4\nu,\ n\ge10^{13},\ \nu<.466\). The positive first term is log-concave on the interval, since its log has second derivative
\[
              -1/\nu^2-3/(.6347-\nu)^2+1/(.6618-\nu)^2<0.
\]
The right side of (11) exceeds .0001 at both endpoints of \([.0015,.466]\) and exceeds .0024 at both endpoints of \([.361,.466]\). Thus an extension always has size at least \(.0001n\), and at least \(.0024n\) if \(\nu\ge.361\).

Stop at the first prefix reaching \(.466n\); it exists by this induction since each step adds at least \(.0001n\). If the first shell already suffices the claim holds. Otherwise the last step either starts below \(.361n\) and adds more than \(.105n\), or it starts at or above \(.361n\) and adds at least \(.0024n\). Nonincreasing order proves the claim for the entire prefix.

## 5. From a large union to one large circle

Take exactly the supported sites on the prefix just obtained. Denote its number of shells by \(k\), write \(x_i=m_i/n\) and \(P=\sum_i x_i\). Thus \(P\ge.466,\ x_i\ge.0024,\ k\le417\). Suppose every \(x_i\le.105\). The number of ordered equal-distance comparisons on the \(Pn\) sites, allowing distance zero, is at least \((Pn)^4/(L+1)>1.99P^4n^3\).

Call a comparison matched if the unordered pairs of radii agree with repetition. For a fixed first ordered pair of radii \(r_i,r_j\) there are \(m_i m_j\) choices of sites. For the second ordered pair allow either order of radii, choose the first point in at most \(m_i\) or \(m_j\) ways and the second in at most two ways by circle intersection (all radii are positive). Thus all matched comparisons cost at most
\[
                            4Pn\sum_i m_i^2.                   \tag{12}
\]

For unequal radius multisets, fix the ordered shell indices \(i,j,l,d\). Put \(v=m_i m_l,\ b=m_j m_d\). In angular coordinates \(u,-\alpha,w,-\beta\) respectively, equality is
\[
 \cos(w+\beta)=\lambda\cos(u+\alpha)+\mu,\qquad
 \lambda=\frac{r_i r_j}{r_l r_d}>0,\qquad
 \mu=\frac{r_l^2+r_d^2-r_i^2-r_j^2}{2r_l r_d}.
\]
Here \((\lambda,\mu)\ne(1,0)\). As in [1978 §1][b1978], split the first coordinate of the data \((u,w)\) into two half-open semicircles, and independently that of the shifts \((\alpha,\beta)\). Within any of the four subproblems two curves meet at most four times, and two points are on at most four curves. Indeed, for translated copies of \(\cos y=\lambda\cos x+\mu\), a shift difference \((a,b')\) with \(\sin b'\ne0\) gives \((\cos y,\sin y)\) as an affine function of \((\cos x,\sin x)\). The norm test from §3 gives at most four solutions unless the map is orthogonal with no translation, forcing the excluded \((1,0)\). For \(\sin b'=0\) subtraction with sign gives a linear trigonometric test in \(x\), with at most two roots and two second coordinates per root. The only identities are zero shift and simultaneous antipodes when \(\mu=0\), excluded by distinctness and splitting. The same test in reverse gives the dual bound.

For the four populations \(v_j,b_j\) in (6), \(\sum v_j b_j=vb,\ \sum v_j=2v,\ \sum b_j=2b\). By Hölder and \(8\sqrt[3]4<12.7\), the total is at most
\[
                          12.7(vb)^{2/3}+32v+34b .
\]
Summing even over all ordered quadruples bounds the unmatched comparisons by
\[
                   12.7\left(\sum_i m_i^{2/3}\right)^4
                           +66k^2(Pn)^2 .                     \tag{13}
\]

Combine (12) and (13) **before** maximizing over the shell sizes. Divide by \(P^4n^3\) and use Jensen's inequality for the fourth power with weights \(x_i/P\) on \(x_i^{-1/3}\). We obtain
\[
 1.99<
 \sum_i \frac{x_i}{P}
       \left(\frac{4x_i}{P^2}+\frac{12.7}{n^{1/3}x_i^{4/3}}\right)
       +\frac{66k^2}{P^2 n}.
\]
But using \(P\ge.466,\ n^{1/3}\ge21544,\ k\le417\), the parenthesis is bounded by a convex function of \(x_i\) whose values at .0024 and .105, even with the final error term added, are less than 1.95. This contradiction proves that some positive-radius circle contains more than \(.105n\) sites.

## 6. The angular grid with monotone quadruples

Keep the center of that circle, now counting **all** sites on every shell. List the positive-radius shell populations again as \(m_1\ge m_2\ge\cdots\), put \(x=m_1/n>.105\). As in [1995 §5][b1995], if \(x\ge.945\), some closed semicircle supplies a chain of length \(u\ge.945n/2\). It lies on one circle and every increasing triple has its outer chord strictly longest. Since \(17u\ge16L+31\), [1957 Theorem A][b1957] gives the desired two rare distances. So \(x<.945\).

Use as targets **all** shells of size at least \(m_1/2\); let their number be \(R\) and total size \(M\). Write \(W=M/n\). Thus
\[
                 W\ge(R+1)x/2,\qquad 1\le R\le18.
\]
Use all noncentral sites as pins. Counting ordered comparisons \(|X-p|=|Y-q|\) between two target-pin pairs, including distance zero, and normalizing by \(nM^2\), gives at least
\[
                         (n-1)^2/[n(L+1)]>1.99.                \tag{14}
\]

### Matched comparisons

Write \(z_i=m_i/n\), and \(s_2=\sum_i z_i^2\) over all positive radii. For targets on the same shell the two pins must have equal radii for a match; fixing those pins and the first target leaves at most two second targets. For targets on different shells the pin radii must be reversed; fix the smaller-shell target first. Thus the normalized cost is at most
\[
     \frac{2s_2}{W}+\frac{4}{W^2}\sum_{1\le i<j\le R}z_i z_j^2 .
\]
Since \(s_2\le xW+(x/2)(1-W)\), and \(\sum_{i\le R}z_i^2\ge W^2/R\), this is at most
\[
                    (3-2/R)x+2/(R+1).
\]
Use two small improvements. For \(R=2\), put \(t=z_2/x\in[1/2,1]\), so \(W=x(1+t)\), and use \(s_2\le x^2(1+t^2)+(x/2)(1-W)\). The cost is at most
\[
 F_t(x)=\frac{1}{1+t}+x\left(\frac{1-t+2t^2}{1+t}
                           +\frac{4t^2}{(1+t)^2}\right).
\]
This is affine for \(0\le x\le X=1/(1+t)\), an interval containing every feasible \(x\). At zero it is at most \(2/3\), while
\[
        F_t(X)=2-4X^2(1-X)\le 1+X,
\]
since \((1-X)(1-4X^2)\le0\) for \(1/2\le X\le2/3\). Hence \(F_t(x)\le1+x\) throughout. Interpolating between zero and \(1/2\) also gives \(F_t(x)\le2/3+5x/3\) for \(x\le1/2\). In the table below use this last bound in the second row and \(1+x\) in the third row for \(R=2\). For \(x\ge.8\) we have \(R=1\) and may instead use \(2(x+(1-x)^2/x)\). Denote the resulting bound by \(B_R(x)\).

### Unmatched comparisons

For an ordered pair of target shells of radii \(a,b\), with sizes \(m_i,m_j\), use \(t\) contiguous angular blocks of sizes differing by at most one on each circle. We refine the grid in [1992 §2][b1992]. Write \(q_0=1\), except that for \(x\ge.8\) use \(q_0=.36\): in this latter range a pin pair with both on the largest circle is always matched. Thus there are at most \(q_0n^2\) unmatched ordered pin pairs for this shell pair.

For each unmatched pin pair, split each angular order into two arcs at the turning directions of its projected cosine in (7), assigning endpoints once. There are at most \(t+2\) resulting block pieces per circle across the two arcs. In each arc pair, solutions form a strictly monotone matching of the two orders, possibly reversed. They visit at most the sum of the two numbers of block pieces in that arc pair, as the matching can be read monotonically. Thus this pin pair gives at most \(4t+8\) visits over the four arc pairs. A visit means a nonempty solution list in one pair of block pieces; even inside the same block cell these lists are disjoint for a fixed pin pair.

For a block cell let \(N\) be its number of visits and let \(b_1,b_2\) be its two block sizes. A visit with \(d\) solutions gives at least \((d-4)_+^4\) ordered affinely independent quadruples: any three distinct solutions are noncollinear since they lie on one sphere, and their plane has at most four solutions by the plane test. **Every such quadruple is monotone in the two block orders**, in one of the two senses, after sorting by the first coordinate. Thus there are at most
\[
                2\cdot 4!\binom{b_1}{4}\binom{b_2}{4}
                     \le \frac1{12}\left(\frac{m_i m_j}{t^2}\right)^4
\]
possible ordered quadruples in the cell. Indeed for \(b_1\ge4\), \(24\binom{b_1}{4}\le(b_1-1.5)^4\le(m_i/t)^4\) by arithmetic-geometric means, and likewise for \(b_2\). An independent quadruple determines its hyperplane. It is counted at most \(\kappa\) times, where \(\kappa=1\) for \(i=j\) and \(2\) otherwise, by (7) and disjointness of visits for each pin pair. Hölder now bounds the cell's comparisons by
\[
                      4N+(\kappa/12)^{1/4}(m_i m_j/t^2)N^{3/4}.
\]
Summing over \(t^2\) cells and applying Hölder again, with \(\sum N\le(4t+8)q_0 n^2\), bounds the unnormalized cost for this ordered pair of shells by
\[
       16.01\,t q_0 n^2+
       b_{ij}\,m_i m_j n^{3/2} q_0^{3/4}t^{-3/4},\qquad
       b_{ii}=1.53,\quad b_{ij}=1.81\ (i\ne j),               \tag{15}
\]
provided \(4t+8\le4.001t\). The constants bound \((\kappa/12)^{1/4}(4.001)^{3/4}\).

### Final parameters

Take \(t=\lceil c n^{2/3}\rceil\) in (15), with the same \(c\) for every ordered shell pair. In all rows \(4t+8\le4.001t\), \(t\le(c+.001)n^{2/3}<m_1/2\). Using \(\sum_{i\le R}m_i^2\ge M^2/R\), the combined normalized matched and unmatched bound is
\[
 B_R(x)
 +\frac{16.01(c+.001) q_0}{21544\, x^2}
      \left(\frac{2R}{R+1}\right)^2
 +(1.81-.28/R)(q_0/c)^{3/4}.                                 \tag{16}
\]
Use the following closed intervals, intersected in each row with \(x\le 2/(R+1)\). At a common endpoint either applicable bound suffices.

| \(x\) | \(R\) | \(c\) | \(q_0\) | Strict upper bound in (16) |
|---|---:|---:|---:|---:|
| \([.105,.25]\) | 1 | 5 | 1 | 1.91 |
| \([.105,.25]\) | 2–18 | 3 | 1 | 1.96 |
| \([.25,.8]\) | 1–7 | 22 | 1 | 1.985 |
| \([.8,.945]\) | 1 | 36 | .36 | 1.96 |

Indeed (16) is convex in \(x\) on each row (in the third use the linear matched bound even at .8). It suffices to check the two endpoints for each feasible integer \(R\). The comparisons are rational after moving the final positive term to the other side and taking fourth powers. All bounds are below (14). This contradiction completes the proof. \(\square\)

## 7. Reproduction and scope

Run `python3 -I -B verify.py` and compare with [replay.txt](replay.txt). The checker uses exact rational inequalities for the cutoffs and induction margins, all 52 endpoint tests (including repeated endpoints), and small combinatorial diagnostics for monotone quadruples and cyclic block refinement. It does not establish the geometry by sampling. [antecedents.sha256](antecedents.sha256) lists the directly cited repository files at [commit 68d307d31c0f](https://github.com/blakestone-x/math/tree/68d307d31c0f8a2e2431eaa07c0f9f6067158c95); check from that repository root with `sha256sum -c /path/to/antecedents.sha256`.

The conclusion is a sufficient large-order cutoff, not a count of the remaining exceptional orders or a verification of any smaller one.

[b1957]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/sharp-chain-angular-rigidity-1957/theorem.md
[b1962]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/low-diameter-matching-linear-rarity-1962/theorem.md
[b1978]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md
[b1989]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md
[b1992]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/effective-unequal-target-grid-two-rare-cutoff-1992/theorem.md
[b1995]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/all-cyclic-frames-two-rare-cutoff-1995/theorem.md
[b1996]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/heavy-anchor-trim-two-rare-cutoff-1996/theorem.md
[b2199]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[b2255]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[b2466]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/convex-subset-inverse-threshold-2466/theorem.md
[b1997]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md
