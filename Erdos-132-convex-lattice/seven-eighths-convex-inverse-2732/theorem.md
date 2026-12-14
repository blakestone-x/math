# A \(7/8\) convex-subset criterion for concentration on concentric circles

Let \(P\) consist of \(n\ge2\) distinct sites in the Euclidean plane. Write \(D\) for the number of distinct positive distances, \(K\) for the number of these realized by at most \(n\) unordered pairs. Strictly convex subsets consist of vertices of their own convex hulls. All circles have positive radius. Write \(H(Y)\) for the largest number of sites of \(Y\) on one circle.

**Theorem A.** There are absolute \(C_0,c>0\) such that every strictly convex \(Y\subseteq P\) of size \(M\) satisfies
\[
               M\ge C_0 D^{7/8}\quad\Longrightarrow\quad
                    H(Y)\ge c M^2/D.                            \tag{1}
\]
One may choose a single center \(o\) for all such \(Y\). In fact for every strictly convex subset and every integer \(t\ge1\), the number of its sites left off its \(t\) most populated circles about \(o\) is at most
\[
                    \max\{C_0D^{7/8},D/(ct)\}.                 \tag{2}
\]
Use all occupied positive radii if fewer than \(t\); a site at \(o\) counts as uncovered.

**Theorem B.** Fix \(C\ge1\). If \(D\le Cn\) and \(P\) has a strictly convex subset of size at least \(C_0 D^{7/8}\), then for all sufficiently large \(n\) depending on \(C\) its noncentral sites lie on \(k=O_C(1)\) concentric circles. More precisely, there is a center such that this holds for all \(n'=n-\mathbf1_{\{\text{center in }P\}}\) sites other than the center. Moreover
\[
       D-K=O_C(n^{2/3}),\qquad K\ge (k+1)n'/4-O_C(n^{2/3}).     \tag{3}
\]
In particular, along any sequence with \(D=o(n)\), every strictly convex subset eventually has size below \(C_0D^{7/8}\). This last assertion follows since (3) would give \(D\ge n/2-o(n)\).

These are sufficient bounds with **implicit** constants. For Theorem B, \(C_0(Cn)^{7/8}\) convex sites suffice; no positive addition to the exponent is required. Neither an unrestricted solution of [Erdős–Pach #132](https://www.erdosproblems.com/132) nor optimality is claimed.

### Ingredients and comparisons (14 December 2026)

The inverse question appears in [jeanfelixM's extremal note][jf] and [Davis's regular-polygon argument][davis]. Compare the successive-anchor method in [1997][b1997] and its [supplement][bundles], the angular additive method in [2466][b2466], and the \(205/224+\epsilon\) criterion of [2491][b2491]. We use the common-center observation from [2483][b2483], the single-equality charge of [2710][b2710], and [1799][b1799] for the final transfer. [2725][b2725] gives the previous \(8/9\) criterion with explicit cap constants; our cap threshold here is implicit. Section 7 records the corresponding transfer of its exact one-shell conclusion. These are comparisons of hypotheses, not historical priority claims.

Here is the central change. First we obtain, for a monotone cap of size \(2m+1\),
\[
                  m^3/D^2\ll H(\text{cap})+m^{5/7}.             \tag{4}
\]
The congruent contribution uses incidences **twice**, for fibers of the isometries and for translates of the pin set. In the noncongruent contribution, the paired pin conics determine the strain without fixing an anchor. A second, dual family controls how many anchors can participate. Next, selected circles must have a common center even below the initial population scale \(D^{2/3}\) of [2483][b2483]. A second collision estimate gives (1). At the endpoint we extract structured angular sets and use pins from **other, arbitrary** radii; this is where the number of ambient sites enters.

Throughout, \(\ll,\gg\) have absolute constants unless dependence is indicated. We may take \(C_0\) sufficiently large at each absolute-constant step. A dyadic sum partitions positive sizes into intervals \([r,2r)\) with \(r\) successively doubled.

## 1. Three incidence estimates

### Lines and translates

For \(a\) planar points and \(b\) distinct lines, or \(b\) distinct translates of one graph with strictly decreasing slopes, we use
\[
                  I\ll (ab)^{2/3}+a+b.                         \tag{5}
\]
For the graph case we only need a continuous piecewise quadratic strictly concave graph over an interval, with derivative strictly decreasing on each piece and decreasing jumps at joints. Two distinct translates meet at most once, since differences of distinct horizontal shifts are strictly monotone on their common interval; likewise two points determine at most one translate (equal first coordinates are impossible). Rotation of the whole picture is allowed. For either family, join consecutive incident points on each curve. There are at least \(I-b\) edges, with no loops, multiple edges or vertices in edge interiors, and at most \(b^2\) intersecting pairs of edge interiors; any such pair has four distinct endpoints. Sampling vertices independently with probability \(p\), taking the induced drawing, and removing an edge for each intersecting pair gives \(p^2 E\le3pa+p^4 b^2\) for the original edge count \(E\), by the planar edge bound. Use \(p=6a/E\) for \(E>6a\), otherwise the linear bound. This proves (5), including multiple intersections. The line case holds for points and lines in three dimensions by generic linear projection: finitely many points remain distinct and the finitely many lines remain distinct lines, with all original incidences preserved.

Consequently among lines spanned by \(t\) points in three dimensions the number with at least \(r\ge2\) points is
\[
                              \ll t^2/r^3+t/r.                  \tag{6}
\]
For \(r\) above an absolute constant this follows by applying (5) and absorbing the linear line term. For bounded \(r\) count pairs of points.

### Quadratic loci

Take \(m\) points with no three collinear. For \(r\ge m^{3/7}\) and sufficiently large \(m\), the number \(N(r)\) of nonzero quadratic equations up to scale containing at least \(r\) of them is
\[
                     N(r)\ll m^2/r^3 + m/r.                    \tag{7}
\]
Indeed every five points determine one equation up to scale: the products of two lines pairing four of the points isolate the remaining evaluation, giving rank five on the six coefficients. The homogeneous symmetric \(3\times3\) conic matrix is nonsingular, since a nonzero singular form has real projective locus contained in a point or two lines. Hence these are genuine irreducible conics, even over \(\mathbb C\) (a product of two linear forms has singular matrix). Their projective parameter space is contained in the full degree-two projective linear system of dimension five, of complexity one. No two share a component.

Apply [Sharir–Zahl, Definition 3.1 and Theorem 1.3][sz] with family dimension five, degree two and \(\epsilon=1/210\). For \(N=N(r)\) this gives
\[
                  rN\ll m^{100/210}N^{191/210}
                              +(mN)^{2/3}+m+N.
\]
The last \(N\) is absorbed for large \(m\). If the first term controls, \(N\ll m^{100/19}r^{-210/19}\le m^2/r^3\) up to a constant, since \(m^{62}\le r^{153}\) on this range. The other terms give (7) directly. The total number of incidences \(J\) of our points with all the conics at \(r_0=m^{3/7}\) therefore satisfies
\[
                  N(r_0)\ll m^{5/7},\qquad J\ll m^{8/7}.         \tag{8}
\]
For the second bound sum \(2r N(r)\) over dyadic \(r\) starting at \(r_0\), obtaining \(O(m^2/r_0^2+m\log m)\). We will also use (7) at larger thresholds.

## 2. Two-anchor profiles

A cap here is a list of sites with increasing horizontal coordinates and strictly decreasing successive slopes, all in \((-1,1)\), in suitable orthonormal coordinates. Every subsequence is a cap, every forward chord has slope in that interval, and all forward chords have positive mutual dot products. In particular every increasing triple has the outer distance strictly largest, by squaring the sum of consecutive chord vectors. All other cap sites are on the same strict side of each oriented consecutive edge. No three sites are collinear and no two consecutive-edge lines (including nonadjacent choices of edges) are parallel.

Every finite strictly convex set supplies a cap on at least a quarter of its sites as in [1997 §1][b1997]: group one strictly exposing normal per vertex by quadrant, select a most populous quadrant, and rotate it around the upward vertical. The selected sites have strictly supporting upper lines with slopes in \([-1,1]\); between any two, horizontal coordinates differ and the chord slope is strictly between the supporting slopes.

Fix \(2m+1\) cap sites and write \(H\) for their largest circle population. Denote the first \(m+1\) by \(A_1,\ldots,A_{m+1}\) and the final \(m\) by \(X\), the pin set. Put \(e_i=(A_i,A_{i+1})\) and
\[
 F_i(z)=(|z-A_i|,|z-A_{i+1}|),\qquad
 E=\#\{(i,j,z,z'):F_i(z)=F_j(z'),\ z,z'\in X\}.
\]
Indices run from 1 to \(m\). At a fixed pin the ordered ranks of successive anchor distances strictly decrease with the anchor index. Each \(F_i\) is injective on pins, which are strictly on one side of the edge. We recall the lower bound
\[
                            E\ge4m^5/(9D^2).                    \tag{9}
\]
Indeed give each occurrence the weight \((1-g/T)_+\) for its positive rank gap \(g\), \(T=3D/m\), writing \(v_+=\max(v,0)\). Gaps sum to at most \(D\) per pin, giving total weight at least \(2m^2/3\). Over distinct profiles the sum of squared weights is at most \(D\int_0^T(1-x/T)^2\,dx=D^2/m\), using at most \(D\) choices per gap. Cauchy–Schwarz gives (9).

## 3. Congruent edges: two incidence problems

We prove for the part with \(|e_i|=|e_j|\) that
\[
                      E_{\rm eq}\ll m^{8/3}+m^2H.              \tag{10}
\]
In each edge-length class of size \(t\) take the direct isometries \(g_i\) taking its edges in order to one template edge. Their angles are all different by the edge slopes. Matched profiles give \(g_i z=g_j z'\), since the pins lie on the same specified side. Put
\[
      N_{zk}=\#\{i\text{ in the class of }k:g_i z\in g_k X\}.
\]
Then \(E_{\rm eq}\le\sum_{z,k}N_{zk}\), so \(E_{\rm eq}^2\le m^2\sum N_{zk}^2\). In the last sum the term \(i=j\) costs at most \(m\sum t^2\le m^3\). All isometries within a class use the very same template; no cross-class comparison is needed. Here and below sums over classes count equal sizes with repetition.

### 3.1. Incidence on the frame parameters

Fix one class with \(t\ge2\). For each center \(w\) of a rotation \(g_i g_j^{-1}\), \(i\ne j\), set
\[
 r_{w,y}=\#\{k:g_k^{-1}w=y\},\quad f_w=\max_y r_{w,y},
 \quad E_w=\sum_y r_{w,y}(r_{w,y}-1).
\]
Here \(i,j,k\) are in this class. Thus \(E_w\) counts the ordered distinct index pairs giving \(w\), and \(\sum_w E_w=t(t-1)\). A fiber has size at most \(H\): the inverse images of a template endpoint different from \(w\) are distinct anchor sites on a circle about \(y\).

For clarity, (6) applies to the fibers with \(r_{w,y}\ge2\). Identify the plane with \(\mathbb C\), and, by a common rotation of the template if needed, assume none of the maps \(g_k(z)=a_k z+b_k\) has \(a_k=-1\). Write \(a_k=(1+i p_k)/(1-i p_k)\) for a real \(p_k\), where \(i\) here denotes the imaginary unit. Represent the map by the point
\[
                       (p_k,b_k(1-i p_k))\in\mathbb R\times\mathbb C.
\]
The equation \(g_k(y)=w\) is incidence with the line \((p,w-y-i p(w+y))\), \(p\in\mathbb R\). Different \((w,y)\) give different lines by their intercepts and slopes.

We need two moment estimates:
\[
 \sum_w E_w^{4/3}\ll t^{7/3}+t^{4/3}H^{4/3},\qquad
 \sum_w f_w E_w\ll t^{7/3}+t H^2 .                              \tag{11}
\]
Let \(E_w(r)\) denote the part from fibers of size in \([r,2r)\), \(r=2,4,8,\ldots\). Since the fibers for a fixed \(w\) partition the \(t\) indices, and by (6),
\[
       E_w(r)\le2tr,\qquad \sum_w E_w(r)\ll t^2/r+tr .
\]
Thus \(\sum_w E_w(r)^{4/3}\ll t^{7/3}r^{-2/3}+t^{4/3}r^{4/3}\). Apply the triangle inequality for the \(\ell^{4/3}\) norm and sum over \(r\le H\): the two geometric sums in the norm are dominated at the lower and upper ends respectively. This gives the first estimate.

For the second estimate group \(w\) also by \(F\le f_w<2F\) dyadically. There are \(O(t^2/F^3+t/F)\) such centers by (6), because each supplies at least one such fiber. The cost for \(r,F\) is at most a constant times
\[
                F\min\{t^2/r+tr,\ tr(t^2/F^3+t/F)\}.
\]
* For \(r,F\le\sqrt t\) this is \(O(\min\{t^2F/r,t^3r/F^2\})\). Summing in \(F\) at the crossover \((t r^2)^{1/3}\) costs \(O(t^{7/3}r^{-1/3})\), summable in dyadic \(r\).
* For \(r\le\sqrt t<F\), the bound is \(O(t^2\min\{F/r,r\})\). Sum first over \(r\) at \(\sqrt F\), then over \(F\le H\), giving \(O(t^2\sqrt H)\).
* For \(r>\sqrt t\), use \(O(tFr)\), summing to \(O(tH^2)\).

The middle estimate is bounded by the asserted right side by splitting at \(H=t^{2/3}\). This proves (11).

### 3.2. Incidence on translates of the pin cap

Fix \(i\ne j\) with center \(w\). For each \(k\), a term in the square moment requires the input \(g_k^{-1}g_j z\) and its image under \(g_k^{-1}g_i g_j^{-1}g_k\) both in \(X\). These inputs are distinct for distinct \(z\) with \(k\) fixed. The rotations all have one fixed nonzero angle, say with rotation matrix \(R\), and centers \(y=g_k^{-1}w\); thus their images of \(X\) are \(RX+(I-R)y\). Distinct \(y\) give distinct translations.

A strictly concave graph of the type in (5) passes through the pins: on each consecutive horizontal interval \([a,b]\) add a small positive multiple of \((x-a)(b-x)\) to its linear interpolation. Since consecutive secant slopes decrease strictly, a sufficiently small common multiple keeps the derivative jumps decreasing. We may suppose \(m\ge3\). Apply (5) to translates of the rotated graph and the \(m\) pin sites.

With \(n_r\) the number of fibers at this \(w\) in \([r,2r)\), now including \(r=1\), the cost for \(i,j\) summed over \(z,k\) is
\[
 \ll\sum_r r\big((m n_r)^{2/3}+m+n_r\big)
 \ll m^{2/3}t^{1/3}(E_w+t)^{1/3}+m f_w+t .                    \tag{12}
\]
In the first sum use only nonempty groups. Indeed \(\sum r n_r\le t\), \(\sum r^2 n_r\le E_w+t\). For the first term sum
\[
         r n_r^{2/3}\le\min\{t^{2/3}r^{1/3},(E_w+t)^{2/3}r^{-1/3}\}
\]
at the crossover \(r=(E_w+t)/t\).

Multiply (12) by \(E_w\) and sum over \(w\). By (11) and \(\sum E_w\le t^2\), the class costs
\[
 \ll m^{2/3}t^{1/3}(t^{7/3}+t^{4/3}H^{4/3})
                +m(t^{7/3}+tH^2)+t^3 .
\]
Using \(\sum t^p\le m^p\) for \(p\ge1\) gives \(\sum N_{zk}^2\ll m^{10/3}+m^2H^2\), since \(m^{7/3}H^{4/3}\) is also bounded by this expression (split at \(H=m^{3/4}\)). Cauchy–Schwarz as above now gives (10).

## 4. Unequal edges: the two conic families

We prove
\[
                   E_{\rm diff}\ll m^{19/7}+m^2 H.              \tag{13}
\]
For fixed pins \(z,z'\) the matches of unequal edge lengths form a strictly increasing partial matching of starts \(i,j\), by monotonicity of the first rank. To each such match associate the next one \(k,l\) in this matching. Discard last matches and transitions with either gap larger than \(T=m^{2/7}\). They cost \(O(m^2(1+m/T))=O(m^{19/7})\), by telescoping. Each original match selects just one successor.

For fixed \(i,j,k,l\) the transitions with at most two pin pairs cost \(O(m^2 T^2)\) in aggregate. With at least three, the four corresponding anchors
\[
       A_i\mapsto A_j,\quad A_{i+1}\mapsto A_{j+1},\quad
       A_k\mapsto A_l,\quad A_{k+1}\mapsto A_{l+1}
\]
have at least three distinct positions on each side. An overlap \(k=i+1\) is equivalent to \(l=j+1\) by strict rank order. For a correspondence \(a\mapsto b\) we have \(|z-a|^2=|z'-b|^2\). Subtracting the equations at three distinct positions gives \(z'=T_*(z)=Lz+t\) with \(L\) invertible of positive determinant, since the two ordered triples are noncollinear and have the same orientation. Source pins are distinct for distinct pin pairs. Thus
\[
                         |x-a|^2-|Lx+t-b|^2                     \tag{14}
\]
is a single polynomial independent of the correspondence: differences are affine and vanish on at least three noncollinear source pins. It is nonzero, since an identity implies an isometry taking the initial edges to one another. By its linear coefficients the indicated anchors correspond under an affine map with linear part \(L^{-\mathsf T}\).

For fixed \(i,j,k\), at most one \(l\) arises in this case, as in [1997, supplement §2][bundles]. In the nonoverlapping case the intersection of the two source edge lines has a fixed affine parameter on the first one, preserved on the target side. The image intersection is exterior to the target polygon since two disjoint supporting edges meet it on disjoint faces. The two extreme rays from this intersection fix the two supporting lines, one already known. Thus the other edge is unique. The overlapping case already fixes \(l=j+1\).

Consequently all transitions with at least three but fewer than \(r_0=m^{3/7}\) pin pairs cost \(O(m^2 T r_0)=O(m^{19/7})\). For every remaining transition the polynomial (14) defines a rich pin conic \(Q\) with at least \(r_0\) sites of \(X\), and the image \(Q'\) under \(T_*\) is also a rich pin conic. Use (7)–(8) on \(X\). Throughout the argument we count original matches, not all possible witnesses to them. In particular for a fixed initial pair of edges and pins there is no additional factor for successors.

### 4.1. Nonscalar pin conics determine the strain

Represent each conic by a polynomial with homogeneous matrix of determinant **one**, using a real cube root. Write
\[
     Q(x)=x^{\mathsf T}Vx+2w^{\mathsf T}x+q .
\]
Expression (14) equals \(\lambda Q(x)\), \(\lambda\ne0\). Thus
\[
          L^{\mathsf T}L=I-\lambda V,\qquad
          b=\Phi(a)=t+L^{-\mathsf T}(a+\lambda w).              \tag{15}
\]
Suppose \(V\) is nonscalar. We claim that for fixed \(Q,Q'\) there are only \(O(1)\) maps \(T_*\), **without fixing any source anchor**.

Indeed \(Q'(y)=(\det L)^{2/3} Q(L^{-1}(y-t))\) by the determinant normalization and the affine change of variables. If the eigenvalues of \(V\) are \(v_1\ne v_2\), put \(d_i=1-\lambda v_i>0\). By the polar decomposition \(L=R(I-\lambda V)^{1/2}\), the new quadratic eigenvalues are
\[
                     (d_1d_2)^{1/3}\frac{v_i}{d_i}
                       \qquad(i=1,2).                          \tag{16}
\]
These are still distinct. If both \(v_i\ne0\), their transformed ratio determines \(\lambda\) for each ordering: \((v_1/v_2)(1-\lambda v_2)/(1-\lambda v_1)\) is injective. If one eigenvalue vanishes, as for a parabola, the nonzero eigenvalue \(v\) becomes \(v(1-\lambda v)^{-2/3}\), again determining \(\lambda\). This covers both real signatures as well as rank one.

For fixed \(\lambda\), two maps differ on the output side by a direct isometry preserving \(Q'\) up to scale. The scale is one by taking determinants of the homogeneous forms. Only two rotations can preserve a nonscalar symmetric quadratic matrix, since each eigenline must be invariant. For each rotation the translation part is unique: a nonzero translation fixing the polynomial would put its displacement with last coordinate zero in the kernel of its homogeneous matrix, by comparing linear and constant terms. This proves the claim.

### 4.2. The dual anchor loci

The constant term of (14) requires every source anchor to lie on
\[
         R(a)=|a|^2-|L^{-\mathsf T}(a+\lambda w)|^2-\lambda q=0.
                                                                    \tag{17}
\]
Write \(R'\) for its image by \(\Phi\) in (15). These are nonzero quadratics with nonscalar quadratic parts: the matrices in the displayed coordinates are \(I-L^{-1}L^{-\mathsf T}\) and \(LL^{\mathsf T}-I\), respectively, up to nonzero scale. They may initially be singular. Count anchor populations on the \(m+1\) sites \(A_i\).

If at least one of \(R,R'\) contains at most \(m^{6/7}\) anchors, each map for \(Q,Q'\) permits at most \(m^{6/7}\) choices of paired initial starts: \(\Phi\) is fixed and injective. For each such choice \(T_*\) fixes the target pin given the source pin. The total cost is bounded by
\[
                  O\big(m^{6/7} J N(r_0)\big)=O(m^{19/7})       \tag{18}
\]
using (8) for pin populations.

Otherwise both anchor conics are nonsingular by §1. There are only \(O(m^{1/7})\) possible such conics, by (7) at size \(m^{6/7}\) on \(m+1\) anchors, since \(m^{6/7}>(m+1)^{3/7}\) for large \(m\). For fixed \(Q,R,R'\) we again have just \(O(1)\) maps, **without fixing \(Q'\)**. To see this, take any one anchor \(a\) on the fixed \(R\), even if it was not used in the original transition. Equations (15) and (17) ensure that for this \(a\)
\[
                  |x-a|^2-\lambda Q(x)=|Lx+t-\Phi(a)|^2 .
\]
The right side has singular homogeneous matrix. The determinant on the left is a cubic in \(\lambda\) with nonzero leading coefficient and a root at zero. This gives at most two nonzero strains. For each, the linear part of \(\Phi\) has fixed Gram matrix \((L^{\mathsf T}L)^{-1}\), so two possible \(\Phi\)'s differ on the output side by a direct isometry preserving \(R'\) up to scale. As in §4.1 there are at most two. Equation (15) now recovers \(L,t\). This proves the second claim. Summing over \(Q,R,R'\), with at most \(m\) source starts per map, costs \(O(m J m^{2/7})=O(m^{17/7})\).

### 4.3. Scalar pin conics

Here \(L=sR_0\) with \(R_0\) a rotation and \(s>0,\ s\ne1\); otherwise (15) would preserve length. The rich pin loci are circles of centers \(c,c'=T_*(c)\) and radii \(\rho,s\rho>0\). On the source circle the identity of distances, by its linear and constant harmonics, reads
\[
          a-c=L^{\mathsf T}(b-c'),\qquad
          |a-c|^2-|b-c'|^2=(s^2-1)\rho^2 .
\]
Hence \(|b-c'|=\rho\), \(|a-c|=s\rho\). As in [1997, supplement §5][bundles], the centers are on the two respective initial perpendicular bisectors. For fixed initial edges and centers, the radii and the direct similarity are determined by these identities. This is true also for coinciding centers.

Let \(h_c\) be the largest circle population in \(X\) at center \(c\). The number of matches for the fixed edges and centers is at most \(\min(h_c,h_{c'})\), by injectivity. For \(r\ge r_0\), there are at most \(N(r)\) centers with \(h_c\ge r\). The \(m\) initial perpendicular bisectors are distinct by strict slope order. By (5) and (7) their incidence count with these centers satisfies
\[
                I(r)\ll (mN(r))^{2/3}+m+N(r)
                         \ll m^2/r^2+m .
\]
For the contribution \((m^2/r)^{2/3}\) inside this estimate, split at \(r=\sqrt m\). Sum by \(\min(h_c,h_{c'})\in[r,2r)\), starting at \(r_0\):
\[
                 \sum_{r\le H} 2r I(r)^2
                \ll m^4/r_0^3 + m^2H
                 = m^{19/7}+m^2H
\]
up to an absolute factor. This completes (13).

Combining (9), (10), (13) proves (4). In particular for a sufficiently large absolute \(B\), any cap of length \(2m+1\) with \(m\ge B D^{7/8}\) has \(H\gg m^3/D^2\): indeed \(m^{16/7}/D^2\ge B^{16/7}\). The assertion is uniform in the cap, since \(D\) need only bound its number of distances from above.

## 5. Synchronizing centers below the original marking scale

We record the single-distance estimate used to pass from (4) to (1). The proof adapts [2710 §3][b2710] and [2725 §1][b2725]. Take \(v\) pins on \(s\) positive-radius circles about the origin and \(a\ge3\) anchors distinct from the origin, all in a common cap. Pins and anchors may overlap. Use positive-length incidences only. In comparing \(|x-A|=|y-B|\) call a match radial if the two multisets \(\{|x|,|A|\}\), \(\{|y|,|B|\}\) agree. The number of **nonradial** ordered matches is at most
\[
             20v^2+\frac{4av^2}T+\frac43 s^2 a^2 T^2
                    \qquad(T>0).                               \tag{19}
\]
For this calculation \(a\) denotes the anchor count.

For fixed pins the anchor order splits at each pin into two strictly monotone lists, omitting the pin itself. In each of the at most four pairs of lists the nonradial matches form an increasing or decreasing partial matching. Use consecutive matches, in forward order on the first side, discarding transitions whose two anchors on either side are collinear with the origin. These plus the end losses cost at most 20 per pin pair. Indeed in the cyclic order of the anchor polygon two cuts suffice to separate all pairs collinear with the origin. If interior, cut by a line through it avoiding vertices; if on the boundary, separate the endpoints of the edge containing it, the only possible such pair. If exterior, use the nearer and farther chains between tangencies: intermediate rays meet each chain once, splitting a tangent edge between its endpoints and allocating a tangent vertex to just one chain. Opposite rays cannot both hit an exterior polygon viewed from the origin. Each ordered subsequence thus crosses cuts at most twice on either side.

For fixed pin radii and two retained correspondences, the pair of squared distances to the two anchors on either side describes an injectively parametrized nondegenerate ellipse, since on the pin circle the linear parts are the two independent anchor vectors times \(-2\). Their intersections give at most four pin pairs, by restricting one quadratic to the other's trigonometric parametrization of degree one. A nonzero trigonometric polynomial of degree at most two has at most four zeros per turn. An identity would give identical ellipses: in coordinates normalizing one to the unit circle any quadratic vanishing on it is a multiple of its equation. Equal first-coordinate ranges give equality of the sum of squares and product of the pin and first anchor radii, exactly the excluded multiset equality.

Weight a transition of absolute index gaps \(j,k\) in the full anchor order by \((1-(j+k)/T)_+\). Per pin pair the lost weight is at most \(4a/T\) by telescoping; each list is used at most twice. For fixed gaps there are at most \(2a^2\) choices of starts and second direction, and \(s^2\) ordered radii. Each transition occurs once by the successor rule. The weight sum over positive integer gaps is at most \(T^2/6\) by integrating the decreasing tent on the positive quadrant. This proves (19). In particular \(T=(v^2/(s^2a))^{1/3}\) gives
\[
                  O(v^2+a^{4/3}v^{4/3}s^{2/3}).                \tag{20}
\]

### A cover from the pin side

Take a cap from \(Y\) with at least \(M/4\) sites and use \(4u\) of them, \(u=\lfloor M/16\rfloor\), the first \(u\) as a common reference set and the other \(3u\) as a reservoir. Require \(u\ge B D^{7/8}\), enlarging the absolute \(B\) and then \(C_0\) as needed. Greedily remove all remaining reservoir sites of a circle furnished by (4) until at least \(u\) sites have been removed. Before each step there are more than \(2u\) remaining, so they supply a cap of \(2u+1\) sites. At each step the number removed is at least
\[
                         h_0=c_1u^3/D^2
\]
for an absolute \(c_1>0\) fixed by §4. The number of steps is at most \(3u/h_0\).

Fix one of these circles; make its center the origin and use as pins all \(v\ge h_0\) sites removed at that step. More than \(2u/3\) reference sites must lie on positive-radius circles about this center **each carrying at least \(y_0=u h_0/(32D)\) reference sites**. Otherwise, excluding also the center itself, at least \(a\ge u/4\) reference sites would be on lighter circles. Use these as anchors. There are at least \(a^2v^2/D\) matches by Cauchy–Schwarz, because the pins and anchors in this application are disjoint. In a radial match the two anchor radii must agree: the pin radii already agree. Thus there are at most \(2avy_0\) radial matches (fix the first incidence, then the second anchor, then intersect circles), at most a quarter of the lower bound. By (20) with \(s=1\), the nonradial count divided by the lower bound is
\[
                 \ll D/a^2+\left(D^{3/2}/(av)\right)^{2/3}.
\]
This is less than \(1/4\) for sufficiently large \(B\), since \(a\ge u/4\) and \(u h_0=c_1u^4/D^2\ge c_1 B^4 D^{3/2}\). This is a contradiction.

Two distinct centers among the selected circles would therefore each cover more than \(2u/3\) reference sites by at most \(u/y_0\) shells, with at most \(2(u/y_0)^2\) sites covered in common. This is below \(u/3\) for large enough \(B\), since \(y_0^2/u\gg u^7/D^6\ge B^7D^{1/8}\). Thus the selected circles are concentric.

### All ordered incidences in a covered cap

Use exactly \(u\) of the removed reservoir sites. This cap \(Z\) is covered by \(s\le3u/h_0\) shells of the same center. Take \(Z\) as both pins and anchors. There are at least \(u^2(u-1)^2/D\) equal positive-length comparisons. By (20) the nonradial cost, divided by \(u^4/D\), is
\[
             \ll D/u^2+(D^{3/2}s/u^2)^{2/3}\le 1/4
\]
in the sense that the whole ratio is at most \(1/4\) on increasing \(B\): use \(D^{3/2}s/u^2\le 3D^{3/2}/(u h_0)\). Thus for large \(B\) the radial comparisons satisfy
\[
                         E_{\rm rad}\ge u^4/(4D).               \tag{21}
\]
For fixed first incidence there are at most \(4H(Z)\) radial partners: in each of the two possible orders of the radii choose the partner anchor, then intersect the partner pin circle with a distance circle about the noncentral anchor. This includes exchanges and is an upper bound also for repeated radii. Thus \(H(Y)\ge H(Z)\ge u^2/(16D)\), with the bound witnessed on these shells, proving (1).

For (2), the resulting circle has at least \(c C_0^2 D^{3/4}\) sites and so is marked in the sense of [2483][b2483], i.e. has more than \(2+(162D^2)^{1/3}\) sites after increasing \(C_0\). All such circles of \(P\) have one center; take it, or any center if none exist. With \(R_j\) sites left after the first \(j\) shells about this center in decreasing population of any prescribed convex subset, the residual remains strictly convex. If \(R_j\ge C_0 D^{7/8}\), (1) applied with the same original \(D\) gives \(R_{j+1}\le R_j-c R_j^2/D\) by a marked circle not yet removed. For positive next remainder this increases the reciprocal by at least \(c/D\). Below the threshold the remainder never increases. This proves (2).

## 6. The ambient set at the endpoint

To obtain (3) from [1799, Theorem (1)][b1799] it suffices to force
\[
                         H(P)\ge n^{3/4+\delta}                 \tag{22}
\]
eventually for some fixed \(0<\delta<1/4\) depending at most on \(C\). At \(M\asymp D^{7/8}\) the lower bound in (1) alone does not give the strict power gain. We give the extra argument. It adapts the angular-energy extraction and unit-equation technique of [2466 §§3–5][b2466], retaining **only the target** on a structured shell and allowing the pin to be arbitrary.

Suppose no such \(\delta\) suffices. Then for fixed \(C\) there is a sequence \(n\to\infty\) under the hypotheses with \(H(P)\le n^{3/4+o(1)}\), by successively taking exponent additions tending to zero. By [Guth–Katz][gk], \(D\gg n/\log n\), so \(D=n^{1+o(1)}\). Use the covered cap \(Z\) of size \(u\) from §5 and put
\[
  W=\max\left\{\exp\sqrt{\log n},\ H(P)n^{-3/4},\ n/D,\ n^{7/8}/u\right\}.
\]
Thus \(W=n^{o(1)}\to\infty\). All subpower estimates below are uniform over the selected shells and pins along this sequence.

### 6.1. Many structured target sets

For the occupied shells of \(Z\), let \(A_i\subset[0,2\pi)\) be the angle sets, \(m_i=|A_i|\). Use **real** differences and put
\[
       E(A,B)=\#\{(a,b,a',b')\in(A\times B)^2:a-b=a'-b'\},
       \qquad E_i=E(A_i,A_i).
\]
Then \(E(A_i,A_j)\le\sqrt{E_iE_j}\), by counting \(a-a'=b-b'\) and Cauchy–Schwarz. A distance for a fixed ordered shell pair determines at most four real angle differences, by the cosine rule. Hence the number of equalities preserving that ordered pair is at most \(4E(A_i,A_j)\), by grouping difference multiplicities and squaring. Exchanges are bounded by the same count on reversing the second incidence. By (21),
\[
           u^4/(4D)\le E_{\rm rad}\le8\left(\sum_i\sqrt{E_i}\right)^2.
\]
Since \(E_i\le m_i^3\), shells with \(m_i<n^{3/4}/W^6\) contribute at most \(u n^{3/8}/W^3\) to the sum of square roots. Those with \(E_i<m_i^3/W^6\) contribute at most \(u\sqrt{H(P)}/W^3\le u n^{3/8}/W^{5/2}\). Both are negligible compared with \(u^2/\sqrt D\ge u n^{3/8}/(\sqrt C W)\).

The remaining shells each contribute at most \(H(P)^{3/2}\). Their number is therefore
\[
        \gg \frac{u^2}{\sqrt D\,H(P)^{3/2}}
            \gg_C \frac{n^{1/8}}{W^{7/2}} .
\]
Select \(\lfloor n^{1/10}\rfloor\) of them as target shells. At the same center the **ambient** set has at least \((n-1)/H(P)\ge n^{1/4-o(1)}\) occupied positive radii. Pick \(\lfloor n^{1/5}\rfloor\) of these disjoint from the selected target radii and fix **one site** on each as a pin. These pin shells need not carry many sites and need not meet \(Z\).

### 6.2. Low rank on each target shell

For completeness here are the extraction details. For one selected \(A=A_i\) write \(b=|A|\ge n^{3/4}/W^6\), and \(\eta=1/(2W^6)\). In the graph between two copies of \(A\), join \(x\) to \(y\) if \(x-y\) belongs to the set \(V\) of differences with at least \(\eta b\) representations. We have \(|V|\le b/\eta\). The other differences cost at most \(\eta b^3\) in the energy, so at least \(\eta b^2\) edges remain by \(E_i\ge2\eta b^3\) and the bound \(b\) on any one multiplicity.

Take the neighborhood \(F\) of a uniform right vertex. Mark an ordered pair in \(F^2\) bad if it has fewer than \(\eta^2 b/64\) common right neighbors in the original graph. If \(B\) is the number of bad pairs, then \(\mathbb E B\le\eta^2 b^2/64\), whereas \(\mathbb E|F|^2\ge\eta^2 b^2\). Choose \(F\) with \(|F|^2-16B\ge3\eta^2b^2/4\). Remove vertices with more than \(|F|/4\) bad partners in \(F\), leaving \(S\) of size at least \(3|F|/4\gg\eta b\). For any \(x,x'\in S\) at least \(|F|/2\) choices of \(z\in F\) are good with both. Taking common neighbors \(y,y'\) of \(x,z\) and \(x',z\), respectively, gives \(\gg\eta^5b^3\) representations
\[
                 x-x'=(x-y)-(z-y)+(z-y')-(x'-y')
\]
from \(V^4\). For fixed \(x,x'\) the tuple recovers \(y,z,y'\). Fixing one pair per difference therefore shows \(|S-S|\ll\eta^{-9} b\ll\eta^{-10}|S|\).

By [Plünnecke–Ruzsa, Petridis Theorem 1.2][petri] with \(S,-S\) this gives \(|S+S|\ll\eta^{-20}|S|\). The group generated by the finite subset \(S\) of \(\mathbb R\) is free abelian of finite rank. In its integer coordinates, [Gowers–Green–Manners–Tao, Theorem 1.3][ggmt] gives a subset \(A_i'\subseteq S\) of size at least \(\eta^{O(1)}b\) up to a constant, and affine dimension \(O(1+\log(1/\eta))\). Indeed the loss in size is polynomial in the sum-doubling bound, and the dimension logarithmic, independently of the ambient rank. The real and rational dimensions of spans of integer differences agree. Thus
\[
            |A_i'|\ge n^{3/4-o(1)},\qquad
       \operatorname{rank}\langle A_i'-A_i'\rangle=o(\log n).   \tag{23}
\]
For **every** pin angle \(\phi\), the unit complex numbers \(\exp(i(\theta-\phi))\), \(\theta\in A_i'\), generate a group of rank at most one more: use the differences and a single additional generator. Torsion cannot increase rank.

### 6.3. Lists and their intersections

For each target shell and each chosen pin take the list of distinct squared distances from the extracted target sites to that pin. The list has at least \(|A_i'|/2\) entries by the cosine rule. All unordered pairs of positive radii of these lists are different: the two radius selections are disjoint. For any two lists with target and pin radii \((a,b),(a',b')\), a common entry gives unit complex angle differences \(z,w\) satisfying
\[
       z+z^{-1}-\lambda(w+w^{-1})=\beta,\qquad
       \lambda=\frac{a'b'}{ab}>0,\quad
       \beta=\frac{a^2+b^2-(a')^2-(b')^2}{ab}.                   \tag{24}
\]
The unordered radius pairs differ, hence \((\lambda,\beta)\ne(1,0)\). Select one witness per common entry. By (23), the pairs \((z,w)\) lie in a subgroup of \((\mathbb C^\times)^2\) of rank \(o(\log n)\). We use [Evertse–Schlickewei–Schmidt, Theorem 1.1][ess]: in a subgroup of \((\mathbb C^\times)^d\) of rank \(r\), an equation with nonzero coefficients and right side one has at most \(\exp(O_d(r+1))\) solutions for which no nonempty subsum on the left vanishes. Monomial images have no greater rank.

* For \(\beta\ne0\), divide by \(\beta\) and use the injective monomial list \((z,z^{-1},w,w^{-1})\). A vanishing proper subsum can only add boundedly many **entries**. A single term is nonzero. A mixed pair would force \(\lambda=1\) by absolute values, and by conjugation the other two terms would cancel as well. A same-side pair fixes that cosine to zero. A vanishing triple fixes the remaining term. Each of the last two alternatives fixes the common squared distance for the given subsum.
* For \(\beta=0\) we have \(\lambda\ne1\). Use \(-z^2+\lambda zw+\lambda zw^{-1}=1\). Each monomial triple has at most two lifts by its first two coordinates. A vanishing pair involving the first term would imply \(\lambda=1\); the other pair fixes the second cosine to zero.

It follows that the two lists intersect in at most \(n^{o(1)}\) entries, uniformly, with no algebraicity assumption. There are \(n^{3/10+o(1)}\) lists. The sum of their sizes is at least \(n^{21/20-o(1)}\), and the sum of pairwise intersections at most \(n^{3/5+o(1)}\). Their union thus contradicts \(D\le Cn\). This proves (22) by contradiction along sequences. Now [1799][b1799], with any smaller fixed positive \(\delta<1/4\) if needed, gives Theorem B by dropping the nonnegative imbalance term of its bound.

## 7. The one-shell corollary

In the class of sets having a strictly convex subset of size at least \(C_0D^{7/8}\), the eventual minimum of \(K\) is
\[
             \lfloor n/2\rfloor-\mathbf1_{n\bmod 6\in\{0,1\}}.
\]
More generally fix \(0<\epsilon<3/4\). For sufficiently large \(n\) among this class, exactly the following sets have \(K\le (3/4-\epsilon)n\): take \(n-e\) vertices of a regular \(N\)-gon, \(N\ge n-e\), and add its center if \(e=1\), where \(e\in\{0,1\}\) and
\[
      K=\lfloor N/2\rfloor+e(1-2\mathbf1_{6\mid N})\le (3/4-\epsilon)n.
\]
Both conclusions hold also in the class specified instead by \(2 C_0 n^{7/8}\) convex sites.

Only the input exponent is changed here; compare [jeanfelixM's companion argument][jf], [1801][single] and [2725 §4][b2725]. Indeed if \(K\le(3/4-\epsilon)n\), fewer than \(n/2\) distances are nonrare by pair counting, giving \(D<5n/4\). Hence either convex-subset condition gives the hypotheses of Theorem B. With \(k\ge2\), (3) would give \(K\ge3(n-1)/4-O(n^{2/3})\), impossible. From \(k=1\) onward the one-shell proof in [2725 §4][b2725] applies unchanged: the angle difference set has size at most \(2K+3<3(n-e)/2\) eventually, so is a subgroup, and the chord of length equal to the radius occurs precisely for \(6\mid N\). For the converse that proof needs only \(N<3(n-e)/2\), automatic eventually from the displayed numerical condition, and \(n-e\) convex sites. These sites meet **both** thresholds for sufficiently large \(n\), since these examples have \(D<5n/4\). Thus the same minimum follows on taking \(\epsilon=1/8\): a regular \(n\)-gon gives \(\lfloor n/2\rfloor\), and strictly less requires \(e=1\), \(6\mid N\), \(n-1\le N\le 2\lfloor n/2\rfloor\). This means \(N=n-1\) for \(n\equiv1\pmod6\) or \(N=n\) for \(n\equiv0\pmod6\); both attain the saving of one.

**Verification.** Run `python3 -IB verify.py` and compare with [the recorded output](replay.txt). These are rational checks of the exponent bookkeeping, affine and dual equations, and finite controls. They do not prove asymptotic bounds by enumeration. [Repository antecedents](antecedents.sha256) are pinned below at commit [af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21](https://github.com/blakestone-x/math/tree/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21).

[jf]: https://github.com/jeanfelixM/open-math-agents/blob/21a60438428c648c1628e4da329c0d1feb13df8c/research/erdos-132/sharp/extremal.md
[davis]: https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/
[sz]: https://arxiv.org/pdf/1604.07877v1#page=14
[gk]: https://doi.org/10.4007/annals.2015.181.1.2
[petri]: https://arxiv.org/pdf/1101.3507#page=2
[ggmt]: https://arxiv.org/pdf/2311.05762v2#page=2
[ess]: https://arxiv.org/pdf/math/0409604v1#page=2
[b1799]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md
[b1997]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md
[b2466]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/convex-subset-inverse-threshold-2466/theorem.md
[b2483]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[b2491]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/angular-alignment-convex-inverse-threshold-2491/theorem.md
[b2710]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
[bundles]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md
[b2725]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/covered-cap-eight-ninths-2725/theorem.md
[single]: https://github.com/blakestone-x/math/blob/af621dbe9ef5ba594fb260a6d7e5b7fa1fa28f21/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/one-shell.md
