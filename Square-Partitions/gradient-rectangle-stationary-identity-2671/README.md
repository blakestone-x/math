# Gradient-rectangle area identity for regular free-wall stationary partitions (2671)

Let \(Q=(0,a)\times(0,b)\), with \(a,b>0\). Take an actual embedded finite interface network partitioning \(Q\) into its connected geometric chambers. The interfaces are simple positive-length \(C^2\) arcs, smooth up to their ends; closed simple components are also permitted. Their interiors are disjoint, with intersections only at common endpoints. Each regular interface has two distinct neighboring chambers. The interior vertices are exactly regular \(120^\circ\) triples, with three distinct local chambers, and each wall tip is a single perpendicular interface end on an open side, away from the rectangle corners. All open arcs and entire closed components are contained in \(Q\), and the stated tips are the only contacts with \(\partial Q\). No interface lies along a wall. We assume the signed stationary curvature equation: for a directed edge whose left and right chambers are \(i,j\), the signed curvature is \(p_i-p_j\) for fixed real chamber pressures \(p_i\), with positive curvature meaning a counterclockwise turn of the directed tangent. Thus a vanishing pressure difference is an ordinary straight interface, not a collapsed arc. Chambers can have holes. If a labeling uses one label in several disconnected regions, use the connected geometric chambers separately, with the same \(p_i\) on those chambers when appropriate. No symmetry, equal area, or minimizing property is required.

Write \(A_i\) for the chamber areas, \(\bar p=(ab)^{-1}\sum_i A_i p_i\) for the area-weighted mean pressure, \(L\) for total interface length (not wall length), and \(N\) for the number of interior triple vertices. With \(n_e\) either unit normal along interface \(e\), set
\[
X=\sum_e\int_e(n_e\cdot(1,0))^2\,ds,\qquad
Y=\sum_e\int_e(n_e\cdot(0,1))^2\,ds .
\]
Thus \(X+Y=L\). The exact identity is
\[
\boxed{\quad
 \frac{XY}{ab}
  = \sum_i A_i(p_i-\bar p)^2
       -\frac12\sum_{e=ij}\bigl[(p_i-\bar p)+(p_j-\bar p)\bigr]\ell_e
       +N\frac{\sqrt3}{4}.
 \quad}
\tag{1}
\]
All interface sums include each interface once, whether or not another edge joins the same chamber pair. The pressure contribution is not asserted nonnegative. This is a necessary identity on the stated embedded stationary class, not a comparison with arbitrary partitions.

## 1. Quadratic sheets from geometric chamber crossings

Orient an interface edge \(e\), with unit tangent \(T\) and clockwise normal \(n_e=J_{\rm cw}T\), the outward normal of its left chamber \(i\). Put \(k_e=p_i-p_j\), where \(j\) is the right chamber. The directed Frenet equation gives \(n_e'=k_e T\), and hence
\[
 c_e=n_e-k_ex,\qquad
 d_e=-\tfrac12 k_e|x|^2-c_e\cdot x
\tag{2}
\]
are constant on the interface: for \(d_e\) differentiate and use \(n_e\cdot T=0\). The same reasoning on a full loop gives constants around the loop, without making the loop into a physical vertex. Orientation reversal negates \(k_e,c_e,d_e\).

At an interior triple orient its three edges outward. The three normals then sum to zero, since the tangents meet by \(120^\circ\), and the \(k_e\)'s sum to zero since the three outward-directed edges visit the neighboring chamber pressures in a cyclic order. Thus the outgoing sums of \(c_e\) and \(d_e\) separately vanish, by (2) at the common point.

Here is path independence for the vector and scalar crossing increments, without assuming that the individual chambers are simply connected. For a generic oriented path, crossing from right to left of a directed interface adds \(c_e,d_e\), and going the other way subtracts them. Consider a counterclockwise simple polygonal loop lying in \(Q\), transverse to the interfaces and avoiding vertices. Its bounded interior also lies in \(Q\) by convexity. Clip the directed interfaces to this interior. For each constant weight separately, signed endpoint contributions of the clipped arcs cancel at every interior triple; a closed component wholly inside contributes no endpoints. The boundary sum equals the crossing integral: a physical arc exits the polygon exactly when the loop crosses from its right side to its left side, with the chosen orientations. Therefore the integral vanishes. For a general generic polygonal closed path, subdivide at self-crossings to split its oriented chain into finitely many simple loops, and apply the same argument with orientation signs. Generic small perturbations preserve the finitely many transverse interface crossings and their signs, and avoid coincidences of polygon vertices or self-crossings with the network. Such paths suffice to connect points in any two chambers. In particular, a closed full-circle interface, a hole in a chamber, or distinct connected chambers having the same original label does not introduce a period. Each connected open chamber is polygonally path connected internally and the increments there are zero.

Choose a common gauge in one chamber and integrate along these paths. This gives constants \(u_i\in\mathbb R^2,\ v_i\in\mathbb R\) such that \(u_i-u_j=c_e,\ v_i-v_j=d_e\) for every oriented edge. Put
\[
 \psi_i(x)=\frac12p_i|x|^2+u_i\cdot x+v_i .
\]
Then on each interface
\[
 \psi_i=\psi_j,\qquad \nabla\psi_i-\nabla\psi_j=n_e .
\tag{3}
\]
The first condition includes every endpoint by continuity. This construction is per connected geometric chamber; it does not claim that disconnected pieces of the same label have the same \(u_i,v_i\).

## 2. A strongly convex function and its exact gradient rectangle

Choose any \(M>\max_i p_i\), and define the continuous piecewise quadratic function on \(\overline Q\)
\[
 h(x)=\tfrac12 M |x|^2-\psi_i(x) \quad\text{in chamber }i.
\]
It is well-defined on interfaces, by (3) and continuity. Its almost everywhere gradient in chamber \(i\) is \(g_i(x)=(M-p_i)x-u_i\). Across a directed interface \(e=ij\) from its left to its right, the gradient jump is \(g_j-g_i=n_e\). Differentiating this piecewise field distributionally gives
\[
 D^2h=(M-p_i)I\,dx\quad\text{in each bulk chamber},\qquad
 D^2h=(n_e\otimes n_e)\,ds\quad\text{on each interface}.
\tag{4}
\]
There is no point term: this follows by integration by parts of the bounded piecewise smooth gradient on the finite chambers, or by excising radius-\(r\) disks around the finitely many vertices and letting \(r\to0\). Thus \(h\) is strongly convex with modulus \(m=M-\max_i p_i>0\). For instance (4) shows that the Hessian of \(h-m|x|^2/2\) is positive semidefinite in distributions; mollify in compact convex subsets of \(Q\), then take the limit and extend continuously to its closure.

On each vertical side the one-sided horizontal derivative of \(h\) is constant along a single occupied side interval; the \(x\)-coordinate is fixed there. At a tip the gradients of the two adjacent sheets have equal horizontal components, because their jump in (3) is normal to the perpendicular interface and hence parallel to the wall. Therefore there are common horizontal derivatives \(d_L,d_R\) along the full two vertical sides. Likewise \(d_B,d_T\) are the common vertical derivatives along the horizontal sides. These one-sided normal-coordinate derivatives exist at tips as well, because the finitely many local sheet expansions have the same linear normal part. Corners meet only one nearby chamber, so the corresponding side derivative holds there, including along the other adjacent side when moving along a coordinate direction. Define the **full** widths \(W_x=d_R-d_L,\ W_y=d_T-d_B\).

For every \(x\in Q\) and any \(\zeta\in\partial h(x)\), restrict \(h\) to the horizontal and vertical segments through \(x\). Strong convexity and the side derivatives give \(d_L<\zeta_x<d_R\) and \(d_B<\zeta_y<d_T\); for example the differences from left and right endpoints are bounded below by \(m\) times the respective horizontal distances to the sides. Conversely, any \(\zeta\) in the open rectangle of these values minimizes \(h(x)-\zeta\cdot x\) at some \(x\in\overline Q\), by compactness. A minimizer on a side or corner is impossible since moving inward along at least one incident normal coordinate decreases this functional by the strict side-derivative inequality. Hence \(\zeta\in\partial h(x)\) at an interior point. Also \(\partial h(x)\) and \(\partial h(y)\) are disjoint for distinct interior \(x,y\): a common supporting slope would give two minimizers of the same strongly convex functional. The full interior subgradient image is therefore exactly the open rectangle, with no multiplicity between distinct base points. Boundary points are not counted; constrained supporting slopes there need not lie in the open gradient rectangle.

## 3. Exact decomposition of its area

At a smooth chamber point the subgradient consists of its ordinary gradient. At a point on an open interface it is the segment between the two limiting gradients. At a triple it is the convex hull of the three limiting gradients. For the latter two assertions, each limiting gradient is a subgradient by closure of supporting-plane inequalities. Conversely, any slope outside the convex hull can be strictly separated from it by some direction; along that direction the one-sided increment of \(h\) is at most the maximum of the incident limiting slopes, by the finite local quadratic expansions, a contradiction. The three differences at a triple are the three unit normals, so the convex hull there is an equilateral triangle of side one and area \(\sqrt3/4\).

The bulk image has area \((M-p_i)^2 A_i\) for each chamber. For an edge of length \(\ell_e\) parametrize \(x=\gamma(s)\) by oriented arclength and its gradient ribbon by
\[
 (s,t)\longmapsto (1-t)g_i(\gamma(s))+t g_j(\gamma(s)),
 \qquad 0<s<\ell_e,\quad 0<t<1 .
\]
The \(t\) derivative is \(n_e\), and the \(s\) derivative is \([(1-t)(M-p_i)+t(M-p_j)]T\). Thus its positive absolute Jacobian is the coefficient in brackets. The parametrization is injective, by disjointness of distinct-point subgradients and \(|n_e|=1\) at the same point. Its area is \(\ell_e[M-(p_i+p_j)/2]\), including when \(p_i=p_j\). On a full circle take \(s\) on its open arclength interval after a marked start and omit the one missed subgradient segment, of zero planar area. Ribbon parameter sides \(t=0,1\) are curves and likewise null. The listed subgradients account for every interior base point. Different parts of the decomposition have disjoint images, by disjointness at different base points and by the deliberate exclusion of edge endpoints from the ribbon parameter intervals. The omitted ribbon sides and a marked full-loop segment have zero planar area. The ordinary change-of-variables formula and the subdivision therefore give exactly
\[
 W_xW_y=\sum_i (M-p_i)^2 A_i+
           \sum_{e=ij}\left(M-\frac{p_i+p_j}{2}\right)\ell_e
          +N\frac{\sqrt3}{4}.
\tag{5}
\]

## 4. Widths and cancellation

For almost every horizontal line through \(Q\), the change of \(h_x\) from the left side to the right side is the integral of \(M-p_i\) in that slice and the sum of \(|(n_e)_x|\) at crossings. The latter is a nonnegative jump regardless of which way the line crosses the oriented edge. Tangencies and any horizontal interface segment occur only at exceptional heights and contribute consistently by the arclength coarea formula; here the interfaces are circular or straight by their constant curvature. Integrating over horizontal heights uses \(|dy/ds|=|(n_e)_x|\), giving
\[
 b W_x = ab(M-\bar p)+X,\qquad a W_y=ab(M-\bar p)+Y.
\tag{6}
\]
The second relation is the vertical-slice version. In particular on a unit square \(W_x=M-\bar p+X,\ W_y=M-\bar p+Y\) are full widths, not half widths. Substituting (6) into (5), using \(X+Y=L\), cancels the common terms \(ab(M-\bar p)^2+(M-\bar p)L\). The remaining equality is (1).

## 5. Controls and scope

- **Vertical straight bisection**: take \(\psi_L=x-a/2,\ \psi_R=0\), zero pressure and a straight interface of length \(b\). The image rectangle has widths \(Ma+1,Mb\); \(X=b,Y=0,N=0\). The two bulk images have total area \(M^2ab\), and the intervening ribbon area is \(Mb\), matching the rectangle. This checks signs and the full-width normalization.
- **Full circular interface and holed exterior**: a centered disk of radius \(r<1/2\) in the unit square has pressures \(1/r,0\), with \(\psi_{\rm disk}=(|x-x_0|^2-r^2)/(2r)\) and \(\psi_{\rm out}=0\). Thus \(X=Y=\pi r\), \(N=0\), \(\bar p=\pi r\). The variance term is \(\pi(1-\pi r^2)\) and the half charge is \(\pi-2\pi^2r^2\), so their difference is exactly \(XY=\pi^2r^2\).
- **Exact stationary ten-square control**: the companion uses only the immutable [2544 interval root](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md) to check outward enclosures for all terms of (1) and its consistency residual. For an oriented circular arc of initial bearing \(\alpha\), turn \(\tau\) and length \(\ell\), the code uses \(\int(n_e)_x^2\,ds=(\ell/2)[1-\cos(2\alpha+\tau)\operatorname{sinc}\tau]\); this follows by integrating the squared sine of the tangent bearing. The reflection copies give the same contribution for each arc type. This is a diagnostic of the normalization and signs, **not** the proof of the identity or a numerical minimization. Run `sha256sum -c SHA256SUMS` and `python3 -IB verify.py | diff -u replay.txt -` with the unchanged reference code.

Prior art checked 2026-12-14: the reciprocal/Voronoi description of planar foams goes back at least to [C. Moukarzel, Phys. Rev. E 55 (1997), arXiv:cond-mat/9701006](https://arxiv.org/abs/cond-mat/9701006); compare [D. Eppstein, arXiv:1207.3761](https://arxiv.org/abs/1207.3761) for the local-to-global pressure characterization in planar bubbles, and [M. Mancini and C. Oguey, arXiv:cond-mat/0501334](https://arxiv.org/abs/cond-mat/0501334) for free wall incidence. Subgradient images as a convex Monge--Ampère measure are standard; for a primary example see [Colesanti, Ludwig and Mussnig, Steiner formulas and mixed Monge--Ampère measures](https://doi.org/10.1007/s00526-022-02288-3). The local sheet construction is not claimed novel. The exact statement here is the specialized rectangle-area decomposition and identity (1); no priority claim, global perimeter bound, or optimal topology classification is made.
