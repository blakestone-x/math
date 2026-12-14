# Finite topological bounds with fragmented labels in the ten-square minimum (2687)

Let \(P(E;Q)\) count each internal interface exactly once in an open rectangle \(Q\), and count no wall length. A minimizer is global among all labeled BV partitions with the specified positive label areas. Use the regular representative from [2673][regularity]. A **chamber** is a geometric connected open region; one label can have several chambers. The **internal graph** has the closures of the internal interface edges, including their wall-tip endpoints, but has no wall edges. The **augmented graph** includes the rectangle boundary too. These are different connectedness conditions.

**Theorem.** Every global minimizer of the unit-square perimeter partition into ten labels of area \(1/10\) has at most 12 interior triple junctions, 32 wall tips, 23 geometric chambers, and 34 internal interface edges. Its internal graph has one component touching all four open sides and at most nine other connected components. Every other component meets just one side or two adjacent sides. The bounds admit arbitrary label fragmentation; no optimality of a specified candidate or absence of fragmentation is asserted.

Two tools used in the proof hold for any rectangle and positive prescribed label areas:

1. If each in a collection of connected internal graph components meets at most two adjacent sides, never opposite sides, the infinitesimal label-area vectors of their independent local homotheties are linearly independent. Consequently their number is at most the number of labels minus one.
2. Form a multigraph on the labels using every interface having two wall endpoints and no triple point as one edge. An area-constrained local minimum has no cycle in this multigraph containing any edge whose tips are not on opposite sides; a pair of parallel multigraph edges forms a cycle. An all-opposite-side cycle is not excluded by this assertion.

Both conclusions use actual embedded regular free-wall geometry, not signed equations for arbitrary lengths. The independent scaling in Tool 1 also counts a component meeting no walls, if present; the absence of that case for global minimizers comes separately from [2681][holes]. Tool 2 is stated and proved as a separate direct consequence of area concavity and is not needed to obtain the sharper component count in the theorem.

## 1. Independent scaling of geometric graph components

Distinct connected components are disjoint compact finite graphs with positive mutual distances. For one selected component \(G\) meeting a single side, choose a center \(z\) on the supporting line of that side. For two adjacent sides choose their common corner. For no wall contact choose any center. Regularity ensures open arcs do not meet any wall and each wall contact is an isolated perpendicular tip, not a corner. Choose smooth cutoffs \(\chi_G\) on a neighborhood of the closed rectangle, equal to one on a neighborhood of \(G\), with supports disjoint from all other graph components and other selected supports, and not meeting a wall not contacted by \(G\). They can also vanish near all corners. There are only finitely many compact graphs, so positive separation supplies these cutoffs.

For \(r>0\) near one define
\[
                     F_{G,r}(x)=x+(r-1)\chi_G(x)(x-z).
\]
Extend the cutoff by a compactly supported smooth function on the plane with the same restriction to the rectangle. For \(r\) near one, the derivative differs uniformly from the identity by less than one. The map is injective by the Lipschitz bound, is a proper local diffeomorphism and thus is a diffeomorphism onto the plane. It preserves the rectangle: each contacted side remains on its supporting line (which contains \(z\)), the other sides and every corner are fixed, and the map on each side is increasing in that side's coordinate for \(r\) near one. The boundary is mapped onto itself; the bounded interior is therefore mapped onto itself. The image is an admissible BV partition. On \(G\) the map is exactly homothety of ratio \(r\); all other edges are unchanged. Consequently the internal perimeter changes by
\[
                        \ell(G)(r-1).
\]

Let \(\omega_z=\tfrac12[(x_1-z_1)\,dx_2-(x_2-z_2)\,dx_1]\), so \(d\omega_z\) is area. Integrate this form along the oriented boundary of every chamber, then sum by label, using the CCW orientation. The total for a label is its area by Green's formula. Geometry here is piecewise smooth with finitely many arcs and corners; equivalently one can use the BV Gauss--Green formula. On an edge of \(G\), a homothety about \(z\) multiplies the integral by \(r^2\). All other internal edges are unchanged. The form vanishes identically on the supporting line of each wall that can move under this cutoff. All other walls are unchanged. Thus the exact area change summed by labels is
\[
                  (r^2-1)v_G,\qquad
                  (v_G)_i=\sum_{e\subset G} \int_{e\text{ as boundary of }i}\omega_z .
\]
An arc contributes only to its two incident labels and with opposite orientations, so \(v_G\) has coordinate sum zero. This formula does not need separate area constraints for geometric chambers of the same label.

The maps for simultaneously chosen components have disjoint supports. Their areas and perimeter changes add: they are the identity off their respective supports, and each diffeomorphism maps its support to itself. Alternatively this follows directly by summing the oriented changes on each moved edge and on the unchanged or zero-form wall pieces. In the parameters \(h_G=r_G^2-1\), a linear relation \(\sum_G u_Gv_G=0\) with some \(u_G\ne0\) would give an exact equal-area variation \(h_G=t u_G\) for both signs and all sufficiently small \(|t|\). Its perimeter is
\[
                 P(E;Q)+\sum_G \ell(G)(\sqrt{1+t u_G}-1).
\]
It is strictly concave because the moved graph with \(u_G\ne0\) has positive length. The value at zero is strictly larger than the average at opposite small nonzero parameters, so at least one nearby admissible partition has smaller perimeter. This contradicts even local minimality. Hence the vectors are independent in the sum-zero space of dimension one less than the number of labels.

For the separate direct-wall-edge assertion, perpendicularity to two adjacent walls forces the supporting circle center to be their common corner; a straight line cannot be perpendicular to both. The embedded edge in the open rectangle is the quarter circle of some positive radius \(r\), with length \(\pi r/2\). A small change of radius in its isolated tube sweeps signed area \(\pi(r^2-r_0^2)/4\), in one initial label and out of the other, and the same formula works at either sign. The area is the difference of concentric quarter-disk areas, irrespective of what other interfaces occur outside the tube. Two different tips on the same side similarly force an inward semicircle centered on that supporting line: a perpendicular straight line cannot meet that same side twice, and the open arc remains in the rectangle. Holding the center fixed and varying its radius in the isolated tube changes length to \(\pi r\) and sweeps signed area \(\pi(r^2-r_0^2)/2\). The endpoints stay on the original open side for a sufficiently small change, and the sweep is again the difference of the nearby nested half-disks. An edge perpendicular to two opposite walls is a straight segment: a circular support would have its center on both parallel lines. Translating along the walls sweeps signed area equal to its length times displacement and leaves its length constant. All independently moving edges have disjoint closed tubes, including at tips, since each tip belongs to only one edge. Orient a multigraph cycle and send the same sufficiently small signed swept area around it, reversing sign on an edge whose chosen orientation differs. Exact label totals cancel also on a two-edge cycle of parallel edges. Length is a strictly concave function of the swept-area parameter if at least one edge is a quarter circle or semicircle; opposite-wall terms are constant. Again one sign decreases perimeter. Distinct labels meet on each edge, so there are no loops. The proof does not presume an abstract label cycle can move unless its edges have the actual stated wall-tip geometry.

## 2. One dominant graph component in the square

The explicit competitor in [2543][fragmentation] gives \(L=P(E;Q)<4.229706<4.23\). Its independent spanning estimate excludes a perimeter-additive indecomposable piece with both opposite-wall traces of positive length below \(4.244\). Every chamber in a regular partition is such a piece: distinct chambers of one label share no boundary arc of positive length, and a connected open chamber with piecewise smooth boundary is indecomposable. For the latter assertion, a perimeter-additive split would, as an equality of variation measures, have zero distributional variation on the open chamber (where the sum indicator is constant), hence each split indicator is constant there. Thus no actual chamber has positive contact with opposite walls, in either direction.

We use the following elementary rectangular crossing alternative. For a finite union \(K\) of mutually disjoint compact connected finite graphs, if no component meets both the top and bottom, there exists a path in the complement joining the open left and right sides. In the present use endpoints avoid \(K\), and the remaining path lies in the open rectangle. To prove it, divide the rectangle into rectangular cells with mesh much smaller than all distances between distinct components and smaller than the distance from any component to any horizontal wall it does not meet. Call a cell blocked if its closed cell intersects \(K\), otherwise clear. A top-to-bottom chain of blocked cells touching even at corners would require a single graph component, as cells touching at a grid vertex cannot see two positively separated components at this mesh. The first and last cells of that chain would force that component to meet both horizontal walls, which was excluded.

Here are the finite planar grid details for the converse. Add one artificial column at each vertical side, declare the left column reached, and include in the reached set every clear original cell obtainable from it by edge-adjacency of clear cells. Suppose none is in the rightmost original column, and leave the artificial right column unreached. Consider only grid edges between a reached and an unreached column-extended cell. At each interior grid vertex their degree is even, from the cyclic succession of four cell states; no endpoint lies on the two outer vertical sides because each artificial column has a constant state. Along the top and bottom rows each row begins reached and ends unreached, so there are odd numbers of top and bottom endpoints. In this finite graph some connected edge component joins the top to the bottom: otherwise the handshaking parity in its components would pair off the endpoints on each of those horizontal sides separately. Choose a grid-edge path between the sides. Its unreached cell on each step is a blocked original cell, because a clear original neighbor of a reached cell would have been reached, and no interface reaches the artificial right column. Consecutive such cells meet at least at a vertex. This gives the impossible blocked chain. Thus there is an edge-adjacent chain of clear cells crossing left to right. Join their centers through shared edge midpoints, and the first and last to the interior points of their vertical wall-side edges. The constructed path is disjoint from \(K\), with its two endpoints on open sides only. This proves the alternative; its \(90^\circ\) rotation is identical.

Take \(K\) to be the internal graph. A complement crossing with endpoints off \(K\) would belong to one geometric chamber, as the interior of the path is connected; both endpoints have open wall neighborhoods free of \(K\), giving positive wall intervals for that chamber. This is prohibited by the preceding spanning result. Thus some internal graph component meets the top and bottom, and some meets the left and right. Each connected finite graph has a simple path joining its two given opposite-side tips. Since all wall tips have degree one in this graph, such a path cannot meet any other wall point in its interior. The two proper Jordan crosscuts between opposite pairs meet by Jordan separation; hence they belong to the same graph component. Moreover any other component meeting opposite sides would give a crosscut that meets the first one in the transverse direction. Hence there is exactly one component with any opposite-wall contact pair, and it meets all four walls. Every remaining component meets at most two sides, which are adjacent if there are two, and may have multiple tips on any contacted side. The no-hole/connected-augmented result [2681][holes] already rules out a component disjoint from the wall, since adding the wall would not connect to it. The independence theorem in Section 1 gives at most nine remaining components. In particular the number \(c\) of components of the internal graph satisfies \(c\le10\).

## 3. A fragmented-label perimeter second-moment bound

Write \(a=1/10\), and \(\lambda_i=P(E_i;Q)\) for the entire internal perimeter of label \(i\), all its chamber contributions included. Each interface is counted twice in this sum, so \(\sum_i\lambda_i=2L<8.46\). From [2599][wallcut], each label's relative cut of area \(a\) has perimeter at least \(\sqrt{\pi a}>0.56\). This is the signed-wall-chain inequality applied to the actual labels and single CCW wall traversal; no connectivity is assumed.

Use the corner account of [2543][fragmentation], Section 1, at its price \(t=3/5\). For a chamber of area \(u\) and wall length \(w\), its charged perimeter is \(P(F;Q)+tw\). Let
\[
       C_t=2\sqrt{\pi/2+\arcsin t+t\sqrt{1-t^2}},\qquad
       B_t=2\sqrt{\pi/4+\arcsin t+t\sqrt{1-t^2}+t^2}.
\]
The corner deficits below \(B_t\sqrt u+(C_t-B_t)u/\sqrt a\) have total at most \(4(C_t-B_t)\sqrt a\) over all chambers. Apply that bound just to any \(s\) selected labels: their chamber areas are at most \(a\), their total area is \(s a\), and their wall lengths sum to at most four. Since \(\sqrt u\ge u/\sqrt a\), one obtains
\[
         \sum_{i\in S}\lambda_i
             \ \ge\ ((s-4)C_t+4B_t)\sqrt a-4t .
\]
The existing corner argument applies to regular curved chambers as well: perimeter and trace sums are exact, relative-boundary arcs are split by a crosscut wholly inside the selected chamber, and anisotropic isoperimetry and the constant flux estimate use BV perimeters. Alternatively use the finite BV extension in [2543][fragmentation] for the chamber refinement before selecting the labels. At \(t=3/5\) one has \(C_t\sqrt a>1.038\) and \(B_t\sqrt a>0.9525\), giving floors 5.56 and 6.60 at \(s=8,9\). For an elementary exact check of the constants, use \(\pi>3.14159\), \(\sqrt{1-t^2}=4/5\), and the first five positive terms of the power series of \(\arcsin(3/5)\), which already exceed \(0.6433\), then square both positive comparisons.

For \(s=5,6,7\) apply the same corner account at zero wall price, with \(C_0=\sqrt{2\pi}\), \(B_0=\sqrt{\pi}\), \(D_0=C_0-B_0=B_0/(1+\sqrt2)\); details follow to avoid assuming a third tabulated price in 2543. By reflection in the single wall or both adjacent walls and planar isoperimetry, \(P(F;Q)\ge C_0\sqrt u\) if there is at most one wall contact and \(P(F;Q)\ge B_0\sqrt u\) with two adjacent contacts. For no wall contact the plane bound is stronger. The reflections double or quadruple area and perimeter with cancellation of the wall trace; contacts with other walls have zero trace in the stated cases. There are no opposite-wall chambers. For each adjacent pair choose pairwise disjoint proper wall-to-wall crosscuts inside the connected chambers using open contact intervals and simple interior paths. As in [2543][fragmentation], order by the first wall endpoint distance from the corner. All earlier chambers lie in the corner side of a later cut, since they are connected and disjoint from it. For a chamber \(F\) of area \(u\), fill the corresponding corner side to form \(U=F\cup O\); its walls are still only that adjacent pair. The cut lies in \(F\), and its perimeter does not create new boundary for \(U\), so \(P(F;Q)\ge P(U;Q)\). If any selected earlier chambers have total area \(s_0\), reflection gives \(P(F;Q)\ge B_0\sqrt{u+s_0}\). This uses only positive wall traces; extra isolated corner points do not enter perimeter.

Compare \(P(F;Q)\) to \(B_0\sqrt u+D_0u/\sqrt a\). Only adjacent-wall groups can have a positive deficit. In a single corner select just its positive deficits. The increment \(B_0(\sqrt{u+s_0}-\sqrt u)\) for \(0\le s_0\le a\) is at least \(D_0 s_0/\sqrt a\), by rationalizing and using \(u\le a\). If \(s_0\ge a\), the increment at \(a\) already makes the deficit nonpositive. For successive positive deficits, the bound \(D_0(u-s_0)/\sqrt a\) telescopes: if the current selected total grows from \(s_0\) to \(s_0+u\), then \(u-s_0\le u\), and all but the last selected chamber's \(u\) are among the preceding areas deducted from the later sum. More explicitly, \(\sum_{j=1}^m(u_j-\sum_{k<j}u_k)\le u_m\) for every \(m\ge1\), by counting each earlier \(u_k\) at least once in the deductive sum. Thus the total deficit in each corner is at most \(D_0\sqrt a\). The same selected-label perimeter sum inequality follows with \(t=0\). Using \(C_0\sqrt a>0.79\) and \(B_0\sqrt a>0.56\), it gives the floors \(3.03,3.82,4.61\) at \(s=5,6,7\), respectively.

Sort the ten \(\lambda_i\)'s increasingly. The lower bounds for the sums of the \(s=1,\ldots,9\) smallest are the corresponding partial sums of the increasing vector
\[
          z=(.56,.56,.56,.56,\ .79,.79,.79,\ .95,\ 1.04,\ 1.86).
\]
This uses \(0.56s\) for \(s\le4\), then \(3.03,3.82,4.61,5.56,6.60\) for \(s=5,\ldots,9\). The vector sums to \(8.46\). Increase only the largest actual \(\lambda_i\) to make its total \(8.46\), without decreasing any squared term or changing any of the nine lower partial sums. By the convex-square majorization inequality (compare largest partial sums at equal total),
\[
              \sum_{i=1}^{10}\lambda_i^2\le\sum_{i=1}^{10} z_i^2=8.5704 .
\]
All \(\lambda_i\) here are label perimeters, not chamber perimeters.

## 4. Stationary identity and Euler count

The regularity theorem [2673][regularity] supplies stationary pressures constant by label. Use [2671][identity], whose pieces are geometric chambers but whose area and perimeter integrals can be regrouped by label even when the same label occupies many chambers. Let \(q_i\) be the label pressure centered to have \(\sum_i a q_i=0\), and let \(X,Y\) be the sums of the integrals of the squared Cartesian normal components on the interfaces, so \(X+Y=L\), \(X,Y\ge0\). With \(N\) interior triples, its exact identity on the unit square is
\[
                      XY=\sum_i a q_i^2-\frac12\sum_i q_i\lambda_i
                              +\frac{\sqrt3}{4}N .
\]
In the linear term we may subtract \(2La\) from \(\lambda_i\). Completing squares yields
\[
 \frac{\sqrt3}{4}N\le XY+\frac1{16}
               \left(\sum_i\frac{\lambda_i^2}{a}-4L^2\right)
       \ \le\ \frac1{16}\sum_i \frac{\lambda_i^2}{a}.
\]
Indeed the discarded sum of squares is nonnegative and \(XY\le L^2/4\). Therefore \(4\sqrt3\,N\le85.704<52\sqrt3\); the strict rational comparison follows by squaring positive sides. Thus \(N\le12\), unconditionally on label connectedness.

Let \(W\) be the number of wall tips, \(e\) internal edges, \(m\) geometric chambers and \(c\) internal graph components. The internal graph has \(N+W\) vertices (all triples or single-edge tips) and \(e\) edges; there are no vertex-free loops, by [2681][holes]. Its degree sum and elementary connected-component edge bound give
\[
                     2e=3N+W,\qquad e\ge N+W-c,\qquad W\le N+2c.
\]
Augment by the rectangle boundary. The connected graph has \(N+W+4\) vertices, \(e+W+4\) edges and \(m+1\) faces including the exterior, by [2681][holes] and the geometric, not label, definition of a chamber. Euler gives \(e=N+m-1\), equivalently \(N+W=2m-2\). With \(N\le12\) and \(c\le10\), this proves
\[
                     W\le32,\qquad m\le23,\qquad e\le34 .
\]
These are uniform quantitative bounds for actual minimizers, not a classification, the exact optimum value, nor a conclusion that any label is connected.

Related prior art: [Cox and Flikkema, Electron. J. Combin. 17 (2010), R45](https://doi.org/10.37236/317) investigates candidate equal-area partitions numerically with a connected-regions assumption. The analytic bounds above do not assume this; no broader novelty or priority claim is made.

[regularity]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[fragmentation]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[wallcut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[identity]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
