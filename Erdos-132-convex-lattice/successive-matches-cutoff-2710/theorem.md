# Successive matches of two-anchor profiles: two rare distances from \(10^8\) onward

**Theorem.** Every set of \(n\ge10^8\) distinct points in the Euclidean plane determines at least two distinct positive distances each realized by at most \(n\) unordered pairs.

This improves the sufficient threshold \(10^{10}\) of [2703][b2703]. It does not settle [Erdős–Pach #132](https://www.erdosproblems.com/132) for all sizes. No optimality or priority is asserted.

**Method.** We adapt the next-match argument of [1997][b1997] and its [conic-bundle supplement][b1997b] from a cap to two complete cycles. In the noncongruent case the two lags of a consistent match form a partial bijection. Congruent matches use the frame moment of [2703 §2][b2703]. This finds one circle. A weighted count of successive equalities then forces many sites onto concentric shells. The same charging rule controls the overlap of distance distributions for different shell pairs, including a three-match variant for arbitrary sites off the selected shells. No asymptotic input is needed. Terminating decimals denote exact rationals.

## 1. Monotone lists and lag weights

Assume a counterexample. Let \(L\) count the distinct positive distances. The diameter graph is a forest by [2199][b2199], so the diameter occurs on at most \(n\) unordered pairs and every smaller distance on more. Hence \((L-1)(n+1)+1\le n(n-1)/2\), giving \(L\le n/2\). Normalize the two largest distances to \(D>1\) and one. Among the sites let \(A\) be the diameter endpoints, \(B\) the other sites having a unit neighbor, \(U=A\cup B\). Call the sites of \(U\) supported. As in [1995 §1][b1995], all unit pairs remain in \(U\), so by [Vesztergombi's bound](https://doi.org/10.1016/0012-365X(87)90027-6) (also [Clemen–Dumitrescu–Liu §2.2](https://arxiv.org/pdf/2505.04283v5#page=5)) their count is at most \(3|U|/2\). Thus \(|U|>2n/3\).

Choose a witness \(P_X\) at distance \(D\) for each \(X\in A\), at distance one for each \(X\in B\). The disk centered at \(P_X\) through \(X\) contains the entire class of \(X\) and strictly exposes \(X\) there. Thus the two classes separately are strictly convex. Keep these original witnesses when restricting pins or anchors.

For a pin \(X\in U\), discard an anchor \(Y\in U\) if any of these conditions holds, writing juxtaposition for distance:
\[
\begin{array}{ll}
 X=Y\text{ or }XY\ge1; \\
 P_XP_Y=D &\text{and at least one of } X,Y\text{ is in }B;\\
 P_XY=D &\text{and }X\in B;\\
 XP_Y=D &\text{and }Y\in B .
\end{array}                                                       \tag{1}
\]
In particular the last two tests can only affect mixed classes.

The usable anchors in each class split into at most two linear lists in that class's counterclockwise cyclic order, one increasing and one decreasing in distance. Here (1) relaxes the exclusions of [1995 §2][b1995], so we check the proof. Translate \(X\) to zero and put \(p=P_X\). Each usable \(Y\) satisfies \(|Y-p|\le|p|\), and its witness disk contains both \(X\) and \(p\) by (1). Thus \(X\) and all usable anchors of any one class are strictly exposed in their union with \(p\). The rays to them from \(X\) lie within the open semicircle about \(p\); none equals that direction because \(|Y|<1\le |p|\) and \(Y\) is exposed. Taking the usable anchors in increasing angle gives a cyclic shift of their class order: delete \(p\) and use the order of the rays from a vertex of a strictly convex polygon. For one or two targets one can take that same angular order directly. The two lists are on the two sides of \(p\).

If \(y,z\) are usable anchors in one list at increasing angular deviation from \(p\) with \(|z|\ge|y|\), write \(y=\alpha p+\beta z\), both coefficients positive. Then \(\beta<1\) by projection perpendicular to \(p\), and \(\alpha+\beta>1\) by exposure. For \(w=P_y\), (1) gives
\[
 |w-p|\le |p|,\qquad |w-p|,|w-z|\le|w-y|.
\]
Subtracting squares and using \(|p|>|y|\) gives \(w\cdot p\ge0,\ w\cdot p>w\cdot y,\ w\cdot z\ge w\cdot y\), contradicting \(w\cdot y\ge(1-\beta)w\cdot p+\beta w\cdot z\). This proves the monotonicities. In particular every retained consecutive pair of anchors in one list sees \(X\) on its left when directed forward: the ordered rays have positive angular difference less than \(\pi\).

**Lag weights.** For a vector of positive integer gaps \(j_i\) we will weight a transition by
\[
        \left(1-\sum_{i=1}^d j_i/T_i\right)_+,\qquad T_i>0.
\]
The sum over all positive integer vectors is at most \(\prod T_i/(d+1)!\), by integration over the nonnegative orthant: the decreasing integrand on \(\prod[j_i-1,j_i]\) majorizes that weight, and integrating the linear tent on the simplex gives the stated value. For \(d=2\), \(T_1=T_2=T\), the sum over a partial bijection of gaps is at most \(T/4\). Indeed by convexity each weight is at most the average of \((1-2j_1/T)_+\) and \((1-2j_2/T)_+\), and each individual gap occurs at most once on its side.

## 2. The initial circle from cyclic edges

Let \(H\) be the largest population of \(U\) on any positive-radius circle. We prove
\[
                              H>.006n .                         \tag{2}
\]
Suppose not. Remove classes with fewer than three sites from \(U\), leaving \(Z\) of size \(u>.666n\), used as both pins and anchors. Write \(u_A,u_B\) for the surviving class sizes. For a possible witness \(T\), write \(f_A(T), f_B(T)\) for its assignment counts from those classes. Each is at most \(H\) by the two witness radii.

Orient the diameter forest with outdegree at most one. Among ordered pairs of \(Z\), the first row of (1) costs at most \(6u\) by the diameter and second-distance bounds (a retained unit is either largest or second largest). For each oriented diameter edge \(T\to V\), the second row costs at most
\[
   2\big[f_A(T)f_B(V)+f_B(T)(f_A(V)+f_B(V))\big]
         \le 2H\big[f_A(T)+2 f_B(T)\big].
\]
The last two rows together cost at most \(2(Hu_A+u_B)\), summing \(2[\mathbf1_{T\in Z\cap A} f_B(V)+f_B(T)\mathbf1_{V\in Z\cap A}]\) over those edges. Thus (1) costs at most \((4H+8)u\).

Use the \(u\) oriented cyclic edges of the two classes, including wrap edges. Retain an edge at a pin if both ends are usable and consecutive in one linear list, in forward order. A discarded anchor loses at most two starts, and list ends lose at most four more per pin. Thus at least \(\phi u^2\) occurrences remain with
\[
                \phi=1-(8H+24)/u>.927 .
\]
We have allowed extra endpoint slack. The ordered profile consists of the two distance ranks among the \(L\) lengths. Their absolute gap \(j\) is positive, and per pin the sum of retained gaps is at most \(4L\) by telescoping. Weight the profiles by \((8-j)_+\). Their total weight is at least \(8\phi u^2-4Lu\), and the sum of squared weights over distinct profiles is at most \(2L\sum_{j=1}^7(8-j)^2=280L\). Cauchy–Schwarz gives for the number \(E\) of ordered pairs of equal retained profiles, including self-pairs,
\[
             \frac E{u^3}\ge \frac u{2L}\frac{(8\phi-4L/u)^2}{140}
                              >.092 .                           \tag{3}
\]

### Equal edge lengths

Only direct isometries are needed: both matched pins lie strictly on the left of their respective edges and the two distances determine a unique point on that side. Partition the edges by length, writing \(t\) for a class size. Within each class take the direct maps \(g_i\) to the same oriented template edge. By the frame calculation of [2703 §2, congruent pairs][b2703], the equal-length contribution \(E_c\) satisfies
\[
             E_c/u^3\le \sqrt{2/u+2(H/u)^2+7/\sqrt u}.          \tag{4}
\]
We give the transfer to edges, in particular the angle condition that changes for two anchors.

The \(g_i\) are distinct, and at most two have any one angle: the oriented boundary directions of each strictly convex class are distinct. Each endpoint at a fixed position in the template has distinct inverse images, since each surviving site is once a start and once an end. For \(z\in Z\) and edge \(k\), count indices \(i\) in its length class with \(g_i z\in g_k Z\), giving \(N_{zk}\). Then \(E_c\le\sum N_{zk}\) and \((E_c/u^3)^2\le \sum N_{zk}^2/u^4\). Equal angles cost at most \(2u^3\) in the sum of squares.

For \(i,j\) of unequal angles in a length class, let \(w\) be the center of \(g_i g_j^{-1}\), and \(f_w=\max_y r_{w,y}\), where \(r_{w,y}\) counts \(k\) with \(g_k^{-1}w=y\). The bound for this pair summed over \(z,k\) is \(2uf_w+2\sqrt{2u}\,t\): the distinct inputs \(g_k^{-1}g_jz\) for fixed \(k\) are sent from \(Z\) into \(Z\) by rotations of common angle and centers \(g_k^{-1}w\). Split domains by output convex class. For each output class domains for distinct centers meet in at most two sites since the images on common inputs differ by a nonzero translation, which matches at most two sites in a strictly convex set ([2703 §2][b2703]). Thus each class's sum \(W\) of domain sizes over \(k\) satisfies \(W^2/u\le f_w W+2t^2\), as needed.

Over centers arising in the length class let \(E_w=\sum_y r_{w,y}(r_{w,y}-1)\), the number of ordered pairs of unequal angles giving \(w\). A fiber has size at most \(H\), using the inverse images of a template endpoint different from \(w\), lying on a circle about \(y\). Distinct fibers meet in at most one index since two direct isometries agreeing at two points coincide. For \(J_w=\sum_y(r_{w,y}-\sqrt t)_+\) one has \(\sum J_w\le t\): for \(B_0\) fibers above \(\sqrt t\) with total size \(R\), Cauchy–Schwarz gives \(R^2/t\le R+B_0^2\), whence \(R\le t+B_0\sqrt t\). Therefore
\[
 E_w\le t^{3/2}+H J_w,\qquad
 (f_w-\sqrt t)_+\le\min(H,J_w),\qquad
 \sum f_w E_w\le 2t^{5/2}+H^2 t
\]
using \(\sum E_w\le t^2\). Sum the pair bound over length classes, use \(\sum t=u\), \(\sum t^p\le u^p\) for \(p\ge1\), and \(4+2\sqrt2<7\) to obtain (4).

### Unequal edge lengths: the next match

Fix an ordered pin pair \(X,Y\). Within any pair of linear lists, the retained edge-profile matches of **unequal** edge lengths form an increasing partial matching of start positions. Indeed the sign of the rank change requires the same list monotonicity, and the first ranks are strictly monotone. Thus at most eight list pairs arise, each list used with at most two opposite lists (that is, lists on the other side of the matching).

Order each matching by the first list. Charge every match except the last to its successor, with weight \((1-(j+k)/T)_+\), \(T=180\), where \(j,k\) are the forward gaps between starts in the **full** respective class cycles. Per pin pair the sum of both gaps is at most \(4u\) over the matchings: the monotone lists partition the usable part of each cycle into intervals in the induced order, so their total lengths in cyclic steps are at most that cycle size, and subsequences only shorten the traversed intervals. Each list can be used twice. Therefore the uncharged weight is at most
\[
                            (8+4u/T)u^2.                       \tag{5}
\]
The current match determines its list pair and successor uniquely for the fixed pin pair.

For fixed initial edges and gaps consider all pin pairs giving this transition. There are four anchor correspondences between the two edges on each side, counting any common endpoint twice. They obey
\[
                         |X-a|^2=|Y-b|^2                        \tag{6}
\]
for each matched pair of anchors \(a,b\). The two successive edges on one side share an endpoint exactly when the other two do, by the strict rank ordering. Indeed the only possible overlap in one list is the second endpoint of the initial edge with the first of the successor. Thus either \(j=k=1\) or both sides have four distinct positions. The first three distinct correspondences give \(Y=KX+t'\) by subtracting squared lengths. The two ordered triples of anchors are noncollinear and have the same orientation, so \(\det K>0\).

Transitions with at most four pin pairs contribute at most \((2/3)u^2 T^2\), by the two-gap weight bound and at most \(u^2\) initial edge pairs. With more than four, the source pins are distinct by invertibility of the affine correspondence, and include three noncollinear pins since each convex class meets a line at most twice. For any fourth correspondence, the difference between its equation and the first, after substitution, is affine and vanishes on these three pins. Thus
\[
              |x-a|^2-|Kx+t'-b|^2                              \tag{7}
\]
is one polynomial independent of all matched anchors. It is nonzero, since an identity would give an isometry carrying the first edge to the second, contrary to unequal lengths. Its linear terms show that the affine map on the anchors with linear part \(K^{-\mathsf T}\), taking the initial anchor to its mate, sends **all** these anchors to their mates.

For fixed initial edges these transitions with more than four pin pairs form a **partial bijection of gaps**. Indeed \(j=1\) forces \(k=1\). Otherwise intersect the two source edge lines. If nonparallel they intersect at a fixed affine parameter on the initial line, so their target lines must intersect at that same parameter on the initial target line. This point is exterior to the target class polygon: both lines support that polygon at disjoint edges. Through an exterior point there are only two supporting lines, the extreme rays subtending the polygon. One line is known, so the other and hence its edge are fixed. For parallel source lines, the target lines must also be parallel; a parallel supporting edge different from the first is likewise unique. This determines \(k\) from \(j\); interchange the classes of source and target anchors in this argument for the converse. It uses only the two polygons of the current list pair, even if they are the same polygon. This adapts [1997, supplement §2][b1997b] to cyclic edges.

Consequently transitions with more than four and at most \(4\sqrt u\) pin pairs cost at most
\[
                          4\sqrt u\, u^2(T/4).                 \tag{8}
\]

### Heavy transitions

Every remaining transition gives a source conic \(Q\) defined by the vanishing of (7), and a target conic \(Q'\) by its image under \(x\mapsto Kx+t'\). Consider all nonzero quadratic equations up to scale carrying at least \(4\sqrt u\) sites of \(Z\). As in [2703 §2][b2703], their homogeneous matrices are nonsingular (a point or two lines cannot suffice). On each, five sites determine the equation uniquely up to scale, by the products of two lines pairing four sites to isolate evaluation at the fifth. Thus distinct members share at most four sites. For their number \(N\) and total incidence count \(J\),
\[
        J^2/u\le J+4N^2\le J+J^2/(4u),\qquad
        J\le4u/3,\quad N\le\sqrt u/3.
\]

If the quadratic part is nonscalar, for fixed initial source edge and fixed \(Q,Q'\) there are at most eight maps. Indeed (7) equals \(\lambda Q\) using a fixed representative of \(Q\). The determinant of the homogeneous matrix of \(|x-a|^2-\lambda Q(x)\) must vanish since it represents \(|Kx+t'-b|^2\); this cubic has a root zero and nonzero leading coefficient. For either possible nonzero \(\lambda\), \(K^{\mathsf T}K\) is fixed. Two maps differ on the target side by a direct isometry preserving \(Q'\) up to scale. The quadratic part of \(Q'\) is also nonscalar: for \(V\) the source quadratic matrix, \(K^{\mathsf T}K=I-\lambda V\), so \(K^{-\mathsf T} V K^{-1}=(K^{-\mathsf T}K^{-1}-I)/\lambda\). There are at most four rotations permuting the perpendicular eigendirections, and at most one translation part for each rotation. A nonzero translation preserving the equation fixes its scale and forces the homogeneous matrix to be singular by comparing coefficients. This proves the bound. For each map and fixed \(\lambda\) the initial target edge is fixed by the linear terms of (7). Each source pin on \(Q\) gives at most one current match for these data, irrespective of the successor. The nonscalar cost is therefore at most \(8uJN\le(32/9)u^{5/2}\).

In the scalar case the large source locus is a circle with center \(c\) and radius \(r>0\). We have \(K=sR\) with \(R\) a direct rotation, \(s>0,\ s\ne1\), and the image center is \(c'=Kc+t'\). The first and constant harmonics of (7) on that circle give
\[
  a-c=K^{\mathsf T}(b-c'),\qquad
  |a-c|^2-|b-c'|^2=(s^2-1)r^2.
\]
Thus \(|b-c'|=r,\ |a-c|=sr\) for both endpoints of the initial edges. The two centers lie on the respective perpendicular bisectors. Count the distinct centers of heavy circles on the bisector of edge \(i\) by \(d_i\). Any two centers occur together on at most four such bisectors because their line fixes the edge direction up to sign, and each convex class has at most two parallel boundary edges. Hence
\[
             \sum_i d_i\le u+\sum_i\binom{d_i}2
                    \le u+4\binom N2\le11u/9 .
\]
For fixed initial edge pair and centers \(c,c'\), \(r,s\) and the rotation \(R\) are forced by the endpoint equations. Thus there are at most \(H\) pin pairs, with no extra factor for successor choices or other circles sharing a center. This is the radius exchange of [1997, supplement §5][b1997b]. The scalar cost is at most \(H(11u/9)^2\).

Combining the bounds, with \(q=.006/.666\), \(\sqrt u>8160\), we get
\[
 \frac E{u^3}\le \sqrt{2/u+2q^2+7/\sqrt u}
     +8/u+4/T+\frac{2T^2}{3u}+\frac{T+32/9}{\sqrt u}
     +(11/9)^2 q <.091.
\]
This contradicts (3) and establishes (2).

## 3. Radial comparisons by two successive matches

Take \(O\) to be the center of a circle attaining \(H\). Every circle of any other center has at most \(\rho=.00744n\) sites of \(U\). Indeed this is immediate if \(H\le\rho\); otherwise [2483, common-center theorem][b2483] applies, since \(2+(162L^2)^{1/3}<\rho\) by \(n^{1/3}\ge464\). Use coordinates centered at \(O\). List all occupied positive-radius circles about \(O\) (shells) in order of nonincreasing \(U\)-population \(m_i\), extending by zeros when necessary. A possible central site is separate. Write \(\nu_s=(m_1+\cdots+m_s)/n\).

Fix \(1\le s\le8\), use the \(v=\nu n\) supported sites of the first \(s\) shells as pins, \(\nu=\nu_s>.006\), and put \(y=m_{s+1}/n\). Take as anchors the other sites of \(U\), excluding \(O\), the shells of radii \(D,1\), and any remaining class with fewer than three sites. Each of the excluded shells costs at most \(yn\) if not already in the prefix. Thus the number \(u=\xi n\) of anchors satisfies
\[
                         \xi\ge.666-\nu-2y .                   \tag{9}
\]
We use the argument only when \(\xi\ge.06\).

### Usability with a possibly heavy central witness

Let \(v_A,v_B\) count pins in each class and \(v_A^0,v_B^0\) those assigned to \(O\). A site other than \(O\) witnesses at most \(4s\) pins by intersecting two witness circles with the prefix shells. It witnesses at most \(\rho\) anchors **per class** by the other-center bound. No anchor has witness \(O\) or is a diameter mate of \(O\).

For the second row of (1), first count pins with witness different from \(O\). By the forest orientation the cost is at most
\[
                 \rho(v_A-v_A^0)+2\rho(v_B-v_B^0)+4su .
\]
Indeed a directed diameter edge from pin witness to anchor witness allows only class \(B\) targets for class \(A\) pins and both classes for class \(B\) pins. In reverse direction each anchor costs at most \(4s\).

For pins with witness \(O\), at most two diameter mates of \(O\) can witness any anchor. As in [2703 §3][b2703], the mates lie on a short arc of width at most \(\pi/3\) on the \(D\)-circle. Intermediate mates are leaves by [2255 §2][b2255], so cannot witness a class \(A\) anchor other than \(O\). Nor can they witness a class \(B\) anchor: its unit disk contains the two extreme mates and hence strictly contains the open arc between them, since \(1<D\) and the disk clips that circle in a closed arc of width less than \(\pi\). Thus the extra cost is at most \(2\rho v_A^0+4\rho v_B^0\). If \(O\) is not a site there is no extra cost.

For the third row of (1), no violation with a central pin witness is possible by the choice of anchors; otherwise the bound is \(v+4su\) by the same orientation. The fourth costs at most \(\rho v_A+u\). Including at most \(6n\) from the first row, the total is at most
\[
                    4\rho v+(8s+8)n\le.03nv .
\]
By Cauchy–Schwarz the number \(\mathcal E\) of ordered comparisons \(|X-a|=|Y-b|\) of usable incidences is at least
\[
                  (2u^2v^2/n)(1-.03/\xi)^2.                   \tag{10}
\]
Comparisons with \(|X|=|Y|\) and \(|a|=|b|\) cost at most \(2uvyn\): there are at most \(uyn\) choices for the anchors \(a,b\) and, given \(X\), at most two choices for \(Y\) since \(b\ne O\). All other comparisons are called ordinary.

### The weighted two-match rule

For fixed pins, in each pair of target lists the ordinary comparisons form a strictly monotone partial matching, possibly reversed. Order it forward on the first side. Consecutive comparisons give correspondences \((a,b),(a',b')\). Discard the transition if \(a,a'\) or \(b,b'\) are collinear with \(O\).

This costs at most four transitions per list pair. In fact a cyclic strictly convex class not containing the site \(O\) can be split with at most two cuts so that in each piece no two vertices are collinear with \(O\). For \(O\) inside the polygon cut by a line through it avoiding all vertices. If \(O\) lies on the boundary but is not one of these vertices, the only offending pair is the two endpoints of the edge containing it: cut inside that edge and at any other edge. For exterior \(O\) use the two tangencies from \(O\): each ray strictly between the extreme rays meets each of the near and far boundary chains only once, by convexity. Cut between the two endpoints when an entire edge is tangent, and assign a tangent vertex to either chain. Opposite rays cannot both hit the polygon. In particular in each case an offending pair must straddle the cuts. Thus a traversal of a subsequence in either direction along a linear part of the cycle crosses at most two cuts. This also covers wraparound and omitted anchors.

For retained transitions, fix both positive pin radii. The two squared distances from \(X\) to \(a,a'\) give an injectively parametrized nondegenerate ellipse as \(X\) ranges over its circle: the linear parts are \(-2a,-2a'\). The same holds on the other side. Distinct ellipses give at most four pin pairs, since restricting a quadratic equation to the other parametrization gives a trigonometric polynomial of degree at most two (multiply by the square of the unit-circle parameter for the quartic root bound). In an identity the ellipses coincide. Their first-coordinate ranges would then give
\[
          |X|^2+|a|^2=|Y|^2+|b|^2,\qquad |X|\,|a|=|Y|\,|b|.
\]
Thus \(\{|X|,|a|\}=\{|Y|,|b|\}\) as multisets. Pin and anchor radii are disjoint, so this would contradict ordinariness. The bound is therefore \(4s^2\) pin pairs for fixed correspondences.

Use weight \((1-(j+k)/T)_+\) for the positive gaps in the full cyclic orders, measuring the second gap in the corresponding direction. For fixed pins at most \(16\cdot5=80\) comparisons are lost from the ends and cuts, and the sum of gaps costs at most \(8u/T\): each list is paired with at most four on the other side. For fixed gaps the two starts and the second direction give at most \(2u^2\) choices. The pin pair and correspondences can be counted only once. By §1 the ordinary comparisons are at most
\[
          (80+8u/T)v^2+(4/3)s^2u^2 T^2 .                      \tag{11}
\]
Take \(T=(3\nu^2 n/(\xi s^2))^{1/3}\), not necessarily integral. Dividing (11) by \(2u^2v^2/n\) gives
\[
            40/(\xi^2 n)+
             (6/\sqrt[3]3)n^{-1/3}\big(s/(\xi\nu)\big)^{2/3}.
\]
The second coefficient including the power of \(n\) is below .009. Comparing with (10) yields
\[
 \boxed{\quad \frac y{\nu\xi}\ge B_s(\nu,\xi)
  :=1-\frac{.06}\xi+\frac{.0008996}{\xi^2}
               -.009\left(\frac s{\nu\xi}\right)^{2/3} .\quad} \tag{12}
\]
This increases in each population separately for \(\xi\ge.06\).

## 4. Shell population tests

Start with \(\nu_1>.006\). For \(s=1,\ldots,4\), take the consecutive pairs \(a,b\) of
\[
                       .006,\ .008,\ .0102,\ .0125,\ .015 .
\]
If \(\nu_s>a\) but \(\nu_{s+1}\le b\), then \(y\le b-a\) and \(\xi\ge c=.666-2b+a\) by (9). Yet \(ac B_s(a,c)>b-a+.00007\) in all four cases. Hence \(\nu_5>.015\).

Next, for \(s=5,\ldots,8\) respectively the following intervals are impossible for \(\nu_s\):
\[
              [.015,.255],\ [.255,.295],\ [.295,.325],
              [.325,.345].
\]
Indeed \(y\le\nu/s\) by ordering, so put \(c=.666-\lambda\nu\), \(\lambda=1+2/s\). Throughout each interval,
\[
  \xi B_s(\nu,\xi)\ \ge
       c-.06-.009 s^{2/3} c^{1/3}\nu^{-2/3} >1/s .              \tag{13}
\]
For the first inequality use (9), (12) and positivity of the lower bound. For the second, the middle expression is concave: the second derivative of \(c^{1/3}\nu^{-2/3}\) has sign \(10+4t-2t^2\) with \(t=\lambda\nu/c\le2\). Both endpoints exceed \(1/s+.001\). This contradicts (12). In particular
\[
             \nu_5>.255,\quad\nu_6>.295,\quad
             \nu_7>.325,\quad\nu_8>.345.                       \tag{14}
\]

Define thresholds on the fractions \(m_i/n\)
\[
     (\tau_2,\ldots,\tau_8)=(.008,.008,.01,.025,.036,.036,.036).
\]
If a threshold fails, let \(s+1\) be the first such index, so \(y<\tau_{s+1}\). The table gives strict lower bounds on \(\nu_s\) in its last column.

| \(s\) | \(\tau_{s+1}\) | interval breakpoints | lower bound |
|---|---:|---|---:|
| 1–2 | .008 | .05, .25, .45, .55, .57, .58 | .58 |
| 3 | .01 | .15, .35, .51, .56 | .56 |
| 4 | .025 | .20, .35, .45, .47, .485 | .485 |
| 5–7 | .036 | .255, .31, .35, .38, .40, .41 | .41 |

In fact (14) and ordering place \(\nu_s\) above the first breakpoint. For each consecutive pair \(a,b\) in the row, \(\nu_s\in[a,b]\) gives \(\xi\ge c=.666-2\tau_{s+1}-b\). With \(s'\) the **largest** index of the row,
\[
                   ac B_{s'}(a,c)>\tau_{s+1}+.0001,
\]
contradicting (12). All lower bounds on \(\xi\) used in this section are at least .06. The scalar comparisons here reduce to rational arithmetic by isolating the positive fractional power and cubing.

## 5. Distance distributions on shell pairs

Select \(k\) positive-radius shells about \(O\), and on them subsets of sizes \(x_i n\), ordered by nonincreasing \(x_i\). We will always have \(x_i\ge.008\). For a tag \(ij\), \(1\le i\le j\le k\), write \(P_{ij}\) for the probability distribution of the distance between independent uniform samples on the two chosen subsets, the first called target and the second pin. Include zero. Use the inner product \(\langle\ ,\ \rangle_n\) equal to \(n\) times the usual one. Then
\[
 \|P\|_n^2\ge n/(L+1)>1.99\quad\text{for every probability vector on these labels},
 \qquad
 \|P_{ij}\|_n^2\le2/x_i .                                      \tag{15}
\]
The upper bound follows because from a fixed noncentral pin there are at most two targets per length on a circle about \(O\).

### Unequal tags

For two distinct tags write \(a,b\) for the first target and pin fractions, \(c,d\) for the second target and pin fractions. The inner product of their distributions is at most
\[
      \frac{20}{ac n}+\left(\frac{144}{abcd n}\right)^{1/3}
          < .0032+.01132(abcd)^{-1/3}.                         \tag{16}
\]
Indeed for fixed pins split each angular target order at the two turns of its projected cosine, assigning endpoints once, giving two strictly monotone lists. The argument of (11) applies with four list pairs, and four possible pin pairs per fixed two correspondences: coincident ellipses are impossible since the unordered radius tags differ. This does not require distinct target circles. Now use independent lag scales \(T_1,T_2\). Per pin pair the cost of list ends and cuts is at most 20 and the lag losses are at most \(2an/T_1+2cn/T_2\), since each list is paired with at most two opposite lists. For fixed gaps there are at most \(2ac n^2\) choices of correspondences. Thus after normalizing the total by \(abcd n^3\) the upper bound is
\[
             \frac{20}{ac n}+\frac2{cT_1}+\frac2{aT_2}
                                 +\frac{4T_1T_2}{3bd n}.
\]
Choose the last three terms equal, giving (16).

### A weighted mixture and its extreme populations

Use each tag \(ij\) with weight \(x_i\), normalized by the total \(S=\sum_{i\le j}x_i\). Put \(Z_*=\sum_{j=1}^k j/x_j\). By (15), the diagonal costs at most \(2/S\). For products of different tags use (16), majorizing their sum by the full square and applying Hölder:
\[
 \sum_{i\le j}x_i^{2/3}x_j^{-1/3}\le S^{2/3} Z_*^{1/3}.
\]
Hence the squared norm of the mixture is at most
\[
                 \frac2S+.0032+.01132 (Z_*/S)^{2/3}.          \tag{17}
\]

If no threshold in §4 fails, use the first eight shells with their \(U\)-sites; each has fraction at least .036. By ordering and (14),
\[
   S=\sum_{s=1}^8\nu_s>3\cdot.255+.295+.325+.345=1.73,\qquad
   Z_*\le36/.036 .
\]
Thus (17) is below \(1.98\), impossible by (15).

If the first failure is at \(k+1\) with \(3\le k\le7\), take the \(U\)-sites of the first \(k\) shells. In the table, \(\tau\) is a lower bound for \(x_k\) and \(M\) for \(\sum x_i\), by §4.

| \(k\) | \(\tau\) | \(M\) | \(q\) |
|---:|---:|---:|---:|
| 3 | .008 | .56 | 5.5 |
| 4 | .01 | .485 | 6.5 |
| 5 | .025 | .41 | 5.5 |
| 6 | .036 | .41 | 6 |
| 7 | .036 | .41 | 6.5 |

In (17) use the tangent bound \(z^{2/3}\le 2z/(3q)+q^2/3\) at \(z=q^3\). We check
\[
               \frac{2+.01132\cdot 2Z_*/(3q)}S
                     +.0032+.01132\,q^2/3 <1.98.               \tag{18}
\]
It suffices to take \(\sum x_i=M\), since lowering all excesses above \(\tau\) proportionally to reach this equality decreases \(S\) and increases \(Z_*\). After multiplication by \(S\), the left side minus the right side is convex in the \(x_i\). For each row it is therefore enough to test
\[
        x_1=\cdots=x_l=(M-(k-l)\tau)/l,\quad
        x_{l+1}=\cdots=x_k=\tau,\qquad 1\le l\le k .
\]
Indeed these are the simplex vertices: with \(x_{k+1}=\tau\), the nonnegative differences satisfy \(\sum i(x_i-x_{i+1})=M-k\tau\). All 25 tests give (18), contradicting (15).

## 6. An arbitrary exterior pin set

Only a first threshold failure at 2 or 3 remains. Enlarge the preceding one or two shells to **all** their sites, reordering the selected shells by these full populations. Write \(x\) for the largest selected fraction, and \(y\) for the second if present. The sum of selected fractions is greater than .58.

We have \(x<.945\). Otherwise a closed semicircle has a chain of length \(m\ge.945n/2\), with no three collinear and every increasing triple having its outer chord strictly longest. Then \(17m\ge16L+31\), so [1957 Theorem A][b1957] gives two rare distances.

Take any nonempty set \(R\) of noncentral sites off the selected shells, with \(|R|=rn\). Define \(P_{1R}\) using the \(x\)-shell as target and \(R\) as pins, with the same uniform independence as before. Again \(\|P_{1R}\|_n^2\le2/x\). Call the tags on selected shells alone ordinary. For an ordinary tag with target and pin fractions \(a,b\) we claim
\[
 \langle P_{ij},P_{1R}\rangle_n \le
 F(a,b,x,r):=\frac8{axn}
              +5\left(\frac{(1/a+1/x)^4}{15brn}\right)^{1/5}. \tag{19}
\]

### Weighted triples

For fixed pins \(p\) from the ordinary tag and \(q\in R\), split the two target orders into two monotone arcs each as in (16). In each of the four paired lists use three successive solutions, ordered forward on the first list. These give three correspondences \(A_i,B_i\) with
\[
                     |p-A_i|=|q-B_i|,\qquad |p|=C,
\]
where \(C>0\) is fixed. There are at most four pin pairs for fixed correspondences. Indeed, the \(A_i\) are distinct on a circle of radius \(A>0\) about \(O\), the \(B_i\) likewise of radius \(B>0\). Subtraction gives \(q=Kp+t'\) with \(K\) invertible (either orientation). The common difference of squared distances, as in (7), restricted to \(|p|=C\), gives at most four solutions unless an identity there. Its second and first harmonics in the latter case give
\[
                K^{\mathsf T}K=s^2 I,\quad s>0,\qquad
                A_i=K^{\mathsf T}(B_i-t').
\]
The triples have the same circumcenter \(O=0\), so \(t'=0,\ A=sB\). The constant term now gives \((s^2-1)(B^2-C^2)=0\), whence \(|q|=C\) or \(|q|=A\), both excluded. This argument is also the geometric core of [2703 §6][b2703].

Use a common lag scale \(T\) on the four positive gaps between the three solutions. Each pin pair loses at most eight comparisons at list ends and at most \(4(a+x)n/T\) in lag weights, since each successive gap is used at most twice in triples, and each list is paired twice. For fixed gaps, start and direction choices number at most \(2axn^2\). Each correspondence triple and pin pair is counted at most once. The four-gap weight sum is at most \(T^4/120\). After normalizing by \(axbr n^3\) the upper bound is
\[
        \frac8{axn}+\frac4T(1/a+1/x)+\frac{T^4}{15brn}.
\]
Take \(T^5=15brn(1/a+1/x)\), proving (19).

### Final population ranges

If \(x\ge.55\), use **only** that shell as selected and all other noncentral sites as \(R\). Give \(11,1R\) equal weights. The squared norm is at most \(1/x+F(x,x,x,r)/2<1.98\): on \([.55,.65]\) use \(x\ge.55,r\ge.349\), and on \([.65,.945]\) use \(x\ge.65,r\ge.054\).

Otherwise we have two shells, \(.29<x<.55,\ x\ge y>.03\). If \(x+y\ge.75\), apply (17) to just these two: \(S\ge1.125,\ Z_*\le3/.20\), again giving less than \(1.98\). Assume \(x+y<.75\), and take \(R\) to be all noncentral sites off both shells. Then \(r\ge .999-\min(.75,2x)\).

Use the ordinary tags in the table plus \(1R\), weighted by their respective target fractions as in §5. Let \(S\) be the total weight and \(\gamma=x/S\). For the first row take **each consecutive interval** between the listed breakpoints, and likewise for the second.

| ordinary tags | breakpoints in \(x\) | \(S\) | \(a_0\) | \(p_0\) | \(w\) |
|---|---|---|---|---|---:|
| \(11,12,22\) | .29, .30, .32, .35, .38, .42 | \(3x+y\) | \(y\) | \(y^4\) | \(3/8\) |
| \(11,12\) | .42, .50, .55 | \(3x\) | \(x\) | \(x^2y^2\) | \(2/9\) |

The diagonal contribution is at most \(2/S\). The off-diagonal products among ordinary tags have total weight fraction at most \(w\): in the first row \(\gamma\ge1/4\), and three tags of combined weight fraction \(1-\gamma\) have distinct ordered products totaling at most \(2(1-\gamma)^2/3\); in the second row all three tags have equal weight. The four-fraction product in (16) is at least \(p_0\). The remaining products have weight fraction \(2\gamma(1-\gamma)\). Since the ordinary target fraction is at least \(a_0\) and the pin fraction at least \(y\), an upper bound is
\[
 \frac2S+w(.0032+.01132 p_0^{-1/3})
                  +2\gamma(1-\gamma)F(a_0,y,x,r).              \tag{20}
\]
For each interval \([l,h]\) put \(x\ge l,\ y\ge.58-h,\ r\ge.999-\min(.75,2h)\) in the decreasing bounds. In the first row use \(S\ge2l+.58\) and \(\gamma\le h/(2h+.58)\); in the second use \(S\ge3l,\gamma=1/3\). These give (20) below \(1.98\) in every interval, again contrary to (15). This completes the proof. \(\square\)

**Reproduction.** Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The bounds are checked by exact rational comparisons (for the last mixtures, rational upper enclosures verified by taking powers). The small combinatorial tests are diagnostics, not a substitute for the charging proofs. [antecedents.sha256](antecedents.sha256) lists the repository sources with paths relative to the repository root at commit `09c8b65915ddd9ba99a38cf55aea064c43d3b703`.

[b1957]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/sharp-chain-angular-rigidity-1957/theorem.md
[b1995]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/all-cyclic-frames-two-rare-cutoff-1995/theorem.md
[b1997]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md
[b1997b]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md
[b2199]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[b2255]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[b2483]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[b2703]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/shell-collision-cutoff-2703/theorem.md
