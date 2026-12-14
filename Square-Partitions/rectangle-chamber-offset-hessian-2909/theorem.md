# A constrained chamber-offset Hessian for free-wall rectangle partitions (2909)

Fix an open rectangle \(Q\) and a finite regular labeled partition into \(k\ge2\) prescribed positive label areas. Use the actual embedded representative: the true interfaces are finitely many positive-length smooth straight or circular edges, including possible entire circles inside \(Q\); open edges lie in \(Q\); interior vertices are three-edge junctions with \(120^\circ\) sectors and three distinct labels; and the only wall contacts are perpendicular tips on open sides. Count each true interface once and no wall length. Boundaries may have holes and labels may be disconnected. Assume stationarity with label pressures \(p_i\) such that signed curvature on an oriented interface equals the left-label pressure minus the right-label pressure. These assumptions hold for a global prescribed-area rectangle minimizer by [2673][reg].

A **chamber** means one connected open geometric component of a label. Let there be \(m\) chambers, with pressure \(p_C:=p_{i(C)}\) on chamber \(C\) of label \(i(C)\). For each true interface \(e\) between chambers \(C,D\), let \(\ell_e\) be its length. At each interior triple endpoint \(T\) of \(e\), let \(E_T\) be the chamber other than \(C,D\). Define
\[
 W_e=(p_C-p_D)^2\ell_e+
      \frac1{\sqrt3}\sum_{T\ \text{triple endpoint of }e}
                 (p_C+p_D-2p_{E_T}).                                            \tag{1}
\]
Wall endpoints give no term, and a closed circle has none. Repeated edges of the chamber adjacency graph count with their own lengths and endpoints.

Let \(B\) be a chamber-by-interface incidence matrix under arbitrary orientations, with \(+1\) in the left-chamber row and \(-1\) in the right-chamber row. Write
\[
 L_\ell=B\operatorname{diag}(\ell_e)B^{\mathsf T},\qquad
 (Pz)_i=\sum_{C:i(C)=i}z_C .
\]

**Theorem.** For every \(v\in\mathbb R^m\) with \(P L_\ell v=0\), there is a two-sided small, exactly label-area-preserving variation whose initial normal speed on \(e=CD\), outward from its left chamber \(C\), is \(v_C-v_D\), and whose second derivative of total interface length is
\[
 \mathcal Q(v)=-\sum_{e=CD}W_e(v_C-v_D)^2.                                       \tag{2}
\]
The area-null space modulo constant vectors has dimension exactly \(m-k\). Consequently any local minimum in the labeled \(\sum_i\|\mathbf1_{A_i}-\mathbf1_{A_i'}\|_1\) distance, among partitions of the same label areas, must have \(\mathcal Q(v)\ge0\) on this space. In particular a negative direction gives an actual shorter nearby competitor, not just a formal test.

This does not test every interface deformation. It is neither a sufficient stability condition nor a proof that arbitrary minimizing labels are connected.

## 1. Compatible motion and the area map

Orient \(e\) with chamber \(C\) on the left, and use its original arclength parameter. Write \(T_e\) for the unit tangent, \(n_e\) for the clockwise normal (outward from \(C\)), and \(\kappa_e=p_C-p_D\). Thus \(T'_e=-\kappa_e n_e\), \(n'_e=\kappa_e T_e\), and \(\det(T_e,n_e)=-1\).

Put \(u_e=v_C-v_D\) along \(e\). At a triple orient its three interfaces outward from the vertex. The three corresponding right normals sum to zero and span the plane. Their three signed normal requirements also sum to zero, since they are the cyclic differences of the three chamber values. Hence one unique common vertex velocity has these three normal projections. At a wall tip choose the velocity \(u_e n_e\), tangent to its side, using the chosen orientation of \(e\). Set \(U_e=w_eT_e+u_e n_e\), choosing smooth tangential functions \(w_e\) with the prescribed endpoint projections from these velocities. On a closed curve choose a periodic \(w_e\), for example zero.

The edge maps \(X_e+tU_e\) agree at all common vertices; wall tips lie on their original sides and corners are fixed. For small signed \(t\) they give an embedded network with the old labels. Indeed, away from the finitely many vertex neighborhoods, disjoint narrow tubes separate distinct arcs and preserve the embedded normal-graph description of each regular arc or entire circle. At a common moving vertex, each initial incident piece has derivative in a small cone around its corresponding original outgoing ray, so integration from the moving vertex keeps those pieces in disjoint cones. At a wall tip transversality is open, and the short inward piece remains inside the rectangle. The edge tubes, cyclic sector orders and wall-tip orders give the same labeled complementary chambers, for instance by extending the transverse tube homeomorphisms over the vertex sectors. These piecewise smooth geometric variations do not require a globally smooth ambient field. The same construction works when additional small smooth edge bumps vanish near all vertices.

For each chamber orient its whole boundary with the chamber on the left, including its wall traces and any negatively oriented inner cycles. For the corresponding signed Green area, the differential of \(\frac12\int X\wedge X'\) is the flux \(\int U\wedge X'\) plus endpoint terms \(\frac12[X\wedge U]\). The endpoint terms cancel in each boundary cycle. The flux along a true oriented unit-speed interface is \(\int u_e\), and the wall traces have zero normal flux. Thus the derivative vector of the \(m\) geometric areas is \(L_\ell v\), and the derivative of the \(k\) actual prescribed areas is \(P L_\ell v\). The first variation of interface length is \(\sum_e([w_e]+\int_e\kappa_e u_e)\). The endpoint terms vanish in sum by triple tangent balance, perpendicular wall contact, and periodicity on circles, giving the stated pressure first variation.

## 2. Lagrangian computation and volume correction

For the edgewise linear variation \(X_e+tU_e\), the initial second derivative of \(L_e\) is \(\int_e(u'_e-\kappa_e w_e)^2\). The second Green derivative on each oriented edge is \(\int_e U_e\wedge U'_e\), where
\[
 U_e\wedge U'_e=u_e w'_e-w_e u'_e+\kappa_e(u_e^2+w_e^2).
\]
On a wall subsegment choose a linear interpolation between the endpoint velocities along the fixed line, so the second area determinant there is zero. In the sum \(\sum_i p_i A_i\) over the whole-label areas, oppositely oriented true edge occurrences yield coefficient \(\kappa_e\). Subtracting these weighted area derivatives from the length derivatives and integrating the product derivative yields the exact Lagrangian Hessian
\[
 \sum_e\left\{\int_e\big((u'_e)^2-\kappa_e^2u_e^2\big)\,ds
                          -\kappa_e[u_e w_e]_e\right\}.                          \tag{3}
\]
There are no seam terms on entire circles and \(w_e=0\) at wall tips.

At a triple, take the outgoing tangent on \(C/D\) as \((1,0)\) and the other outgoing side of the sector of \(C\) as \((-1/2,\sqrt3/2)\). The two outward normals from \(C\) are \((0,-1)\) and \((-\sqrt3/2,-1/2)\). Taking the corresponding projections of the common velocity gives \(U_y=v_D-v_C\) and
\[
                 w_e=U_x=(2v_E-v_C-v_D)/\sqrt3
\]
at this outgoing end. At an arriving end the same formula with the reversed tangent changes the sign. The contribution of the triple to (3) is therefore
\[
 -\frac1{\sqrt3}\sum_{(C,D,E)\ {\rm cyclic}}
          (p_C-p_D)(v_C-v_D)(v_C+v_D-2v_E).
\]
By \((v_C-v_D)(v_C+v_D-2v_E)=(v_C-v_E)^2-(v_D-v_E)^2\), its coefficient on \((v_C-v_D)^2\) is \(-(p_C+p_D-2p_E)/\sqrt3\). The bulk term is \(-\kappa_e^2\ell_e(v_C-v_D)^2\) because \(u_e\) is constant. This proves the claimed Lagrangian value.

Exact area correction is necessary to deduce the local-minimum test. The chamber adjacency graph is connected: a slightly perturbed polygonal path joining interior points of two chambers can avoid all vertices and meet the finitely many line and circle arcs only in transverse crossings, still inside \(Q\). Its label quotient is connected too. Choose one actual edge representing each edge of a spanning tree of this label quotient. An interior-supported smooth normal bump on each chosen edge gives a nonzero first volume-transfer multiple of the corresponding tree incidence column, including on a circle if needed. The bump parameters give full rank for the \(k-1\) independently specified areas. In the combined family with our original linear motion and these independent small bumps, the implicit function theorem gives exact area correction parameters \(s(t)\). They have \(s(0)=s'(0)=0\) because \(P L_\ell v=0\). Area and length are \(C^2\) in the parameters (Green formulas and nonvanishing tangent length suffice), and their fixed-pressure Lagrangian is stationary in every parameter at zero by the first variation. Hence the corrections leave its second derivative unchanged. In the corrected family the areas are constant, so (2) is its second derivative of length. This family is two-sided and converges to the original in label measure. A strict negative second derivative with zero first derivative gives a shorter equal-area partition for small nonzero \(t\).

## 3. Rank, sign consequences and convex-chamber check

Since all \(\ell_e>0\), \(\ker L_\ell\) consists of chamber-constant vectors by connectedness. A row relation on \(P L_\ell\) is thus a vector \(a\) with \(P^{\mathsf T}a\) constant, which means precisely that \(a\) is constant over the labels (each occurs). The rank is \(k-1\); quotienting its kernel by the constants gives dimension \(m-k\).

If every \(W_e\ge0\) and the strictly positive-weight edge subgraph is connected on all chambers, (2) requires \(v\) constant for every feasible offset. Thus this sufficient **test** on a local minimum implies \(m=k\). More generally let \(B_-\) be the incidence matrix restricted to negative-weight edges and \(c_{\ne0}\) the number of connected components of the nonzero-weight edge subgraph, including its isolated chambers. For \(v\) in the area-null space, if all negative-edge differences vanish, (2) and local minimality force all positive-edge differences to vanish too. Apply rank-nullity to \(B_-^{\mathsf T}\) on the area-null space modulo constants:
\[
       m-k\ \le\ \operatorname{rank}B_-+c_{\ne0}-1.                             \tag{4}
\]
Neither condition is claimed to hold for every minimizer or to close a particular ten-square branch.

As a check, for the individual chamber coordinate \(v=\mathbf1_C\), the two incident edge contributions at a true triple add to the sum of the two curvature jumps outward from \(C\), divided by \(\sqrt3\). Thus
\[
 \mathcal Q(\mathbf1_C)
   =-\sum_{e=CD}\left((p_C-p_D)^2\ell_e+
                    \frac{b_e}{\sqrt3}(p_C-p_D)\right),
\]
where \(b_e\) counts this edge's triple endpoints. In particular this is negative if \(p_C\ge p_D\) on all its edges and some inequality is strict. For a family sharing no true edges with each other the quadratic form on their individual coordinates has no cross terms. At a local minimum the first area-transfer columns \(P L_\ell\mathbf1_C\) for any such family with negative diagonal values are linearly independent, by (2). This is a free-wall version of the classical planar negative area-character argument.

## 4. Actual controls and prior work

* **A fragmented stationary partition which the test rejects.** In the unit square take two quarter disks of radius \(r=1/5\) based at opposite corners, both labeled \(A\), and label the complement \(B\). They are separated from each other, meet the corresponding sides only in perpendicular tips, and have \(p_A-p_B=1/r\). The two true edges have \(W=\pi/(2r)\) each. Offsets \(1,-1\) on the two \(A\) chambers, zero on \(B\), preserve first-order label areas and give \(\mathcal Q=-\pi/r\). Independently, use radii \(r+t,\sqrt{2r^2-(r+t)^2}\) for sufficiently small signed \(t\). This preserves both label areas exactly and yields this second perimeter derivative directly.
* **A stationary flat repeat for which the test is silent.** Label the outer two strips \(0<x<1/4\) and \(3/4<x<1\) of the unit square \(A\), and the central strip \(B\). Both true interfaces have zero curvature and weights zero. Translating the two cuts together preserves the areas and total length \(2\). This is not a global minimizer (a single equal-area bisection has length \(1\)); the formula does not claim sufficiency.
* **Mixed signs in a genuine embedded multi-label network.** In the exact ten-square Cox stationary reference [2544][cox], label types \(I,J,K,H\) have pressures \(0,-a,-b,h\) with \(.37<a<.39,\ .64<b<.66,\ .85<h<.88\), and the literal \(BD,BS\) lengths are respectively \(<.120,\ <.262\). These are outward rational bounds from the published certified root. Arc \(BD\) separates \(I,K\), with thirds \(J,H\); \(BS\) separates \(K,J\), with only interior third \(I\). Hence \(W_{BD}<.053-1.10<0\) and \(W_{BS}<.023-.505<0\), using \(\sqrt3<2\). This reference has one chamber per label, so neither negative edge weight produces a nonconstant feasible offset in this test.

The interior triple coefficient in (3) is classical: [Wichiramala's 2002 thesis][thesis], Proposition 4.8, proves the planar second-variation formula with this same pressure-sum coefficient; Lemma 4.21 and Theorem 4.24 give the associated planar negative-character independence method. Here we give a direct free-flat-wall derivation, restrict to the simultaneous chamber-difference offsets, identify the exact label-area kernel, and state its finite sign/rank tests. There is no novelty or priority claim.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[cox]: https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md
[thesis]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf
