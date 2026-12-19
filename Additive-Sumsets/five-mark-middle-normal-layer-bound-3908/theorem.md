# Projected layers normal to the middle facet in the five-mark problem

December 19, 2026 UTC. Independently internally audited.

Let \(K_s\) for \(0\le s\le1/2\) be the centrally symmetric unit ball in the determinant-one shear coordinates of [3827](https://github.com/blakestone-x/math/blob/7c565734abbfc54c41a88fe5cc19c92fcc1c2727/Additive-Sumsets/five-mark-diameter-bounds-3827/theorem.md). Its norm is
\[
 |Y|/2+\max(|X|,(1-s)|Y|/2)+\max(|Z|,s|Y|/2).
\]
A lattice is admissible when no nonzero lattice point lies in the interior of \(K_s\). Write \(\Delta\) for its determinant and suppose its middle-coordinate image is the nonzero discrete group \(t\mathbb Z\), \(t>0\). Put \(a=s(1-s)\), \(m=\lfloor1/(2t)\rfloor\), \(k=\lceil1/t\rceil-1\), and \(F(y)=1/2-|y|+a y^2\) for \(|y|\le1/2\), using endpoint values as one-sided limits. Then
\[
 \Delta\ge t\max(S_0,S_e),\qquad
 S_0=\tfrac12+m-tm(m+1)+a t^2m(m+1)(2m+1)/3-\tfrac a4\,{\bf1}_{1/(2t)\in\mathbb Z},
 \qquad S_e=\sum_{j=0}^k F(1/2-jt).
\]
This is the exact supremum of the planar area test, not a claim about attainable lattice determinants. For \(s>0\) and \(t\le1/2\), \(\Delta>t S_0\). The latter is a strict obstruction, not an effective numerical improvement.

In particular, for \(2/5\le s\le1/2\), let \(t_*(s)\in(1/4,3/10)\) be the unique root of
\[
 t(3/2-2t+2s(1-s)t^2)=7/25.
\]
Every admissible lattice with this discrete middle height step \(t\ge t_*(s)\) has \(\Delta>7/25\). This exclusion holds in a uniform open neighborhood of the middle-coordinate unit normal \(e_Y\), where step is measured with the Euclidean unit normal in the sheared coordinates. It also holds on a sufficiently small relative extension of the parameter range at \(s=2/5\), using the continuously extended root. The unrestricted determinant problem, in particular for dense projected height, is not settled.

## Exact maximal area bound

At \(|y|<1/2\), set \(L=1/2-|y|/2\), \(A=(1-s)|y|/2\), \(B=s|y|/2\). In the positive \(XZ\) quadrant the section condition of \(K_s/2\) is \(\max(X,A)+\max(Z,B)\le L\). Its area is \((L-B)(L-A)-(L-A-B)^2/2=(L^2-A^2-B^2)/2\). Multiply by four to obtain \(F(y)\). The area is zero outside the interval. At the support boundary the interior-limit area is \(a/4\), and if \(s>0\) the section is a nondegenerate rectangle. At zero the section is the diamond \(|X|+|Z|\le1/2\).

The zero-height lattice \(P\) has planar determinant \(\Delta/t\): adjoin to a basis of \(P\) any lattice vector of height \(t\). Translating \(K_s/2\) by the lattice is a packing, so in each plane of height \(\theta\) that avoids all support boundaries, the sections from heights \(jt\) project as disjoint-interior sets on the planar torus with lattice \(P\). Their area sum is \(\sum_{|\theta-jt|<1/2} F(\theta-jt)\). This is \(t\)-periodic and invariant under \(\theta\mapsto-\theta\). Between the events \(\theta\equiv0,\pm1/2\bmod t\) its contributing terms are fixed-sign convex quadratics, so the supremum is the maximum of their one-sided event limits. At \(\theta=0\) include all strictly interior center layers and, when both supporting layers coincide at an event, exactly one of the two in a one-sided limit. This gives \(S_0\) by summing the squares. At \(\theta\equiv1/2\bmod t\) the one-sided limit taking the \(+1/2\) section from the interior includes exactly the heights \(1/2-jt\) with \(0\le j<1/t\). At a noncoincident support event the other one-sided limit loses \(a/4\); at coincident opposite support events the two limits agree by reflection. Hence \(S_e\) is the maximal limit at the support events; these formulas also cover overlap with the event at zero. No packing disjointness was assumed for physical plane slices lying simultaneously on two supporting faces.

## Strictness at the central limit

For \(s>0,\ t\le1/2\), the limiting stack approaching the center from one side contains both the diamond and a positive-area noncentral section (rectangle if \(t=1/2\)). Limits of these sections under the fixed translations by the height representatives still have disjoint planar interiors: any strict interior point of a section persists in nearby slices on the relevant side. If \(\Delta=tS_0\), these limiting polygons and their translates by \(P\) tile the plane, since they form a locally finite family with disjoint interiors and have total area equal to the planar torus area. Their complement is open and cannot contain any disk.

Every interior-height noncentral polygon is an octagon with vertex angles \(135^\circ\) and diagonal edge lengths \(\sqrt2(1/2-|y|)<\sqrt2/2\); this follows by clipping the four corners of the section rectangle with the lines of slope \(1\) and \(-1\). The support rectangles have no diagonal edges. Thus a diamond cannot share a nontrivial boundary segment with a rectangle; for an octagon sharing a segment, its shorter diagonal edge would force at least one octagon vertex into the relative interior of the diamond edge. At that point the diamond occupies \(180^\circ\), the octagon \(135^\circ\), and the remaining \(45^\circ\) cannot be filled by any other tile, whose interior angle there is at least \(90^\circ\). A locally finite tiling containing both tile types must have such a mixed shared segment: join interior points of opposite types by a generic segment avoiding all tile vertices and avoiding edge collinearity. Successive crossed interiors change type at some crossing, which lies in the relative interior of an edge on each side. Contradiction. This argument does not extend the strictness assertion to \(s=0\), where some axis-parallel edges disappear.

## Coarse-step threshold and orientation

For \(a\in[6/25,1/4]\), the center polynomial \(P(t)=t(3/2-2t+2a t^2)\) is strictly increasing on \([1/4,3/10]\), since \(P'(t)\ge3/2-4(3/10)>0\). It lies below \(7/25\) at \(1/4\) and strictly above at \(3/10\); its positive lower margin at \(3/10\) is already obtained with \(a=6/25\), giving \(P(3/10)=0.28296\). For \(t_*(s)\le t<1/2\) the center formula gives \(tS_0=P(t)\); it is strictly concave by \(P''=-4+12a t<0\), and \(P(1/2)\ge0.31\) using the polynomial's inward limit. Therefore it exceeds \(7/25\) except at the root, where the strict center obstruction applies.

For \(1/2\le t\le14/25\), the support-limit polynomial \(Q(t)=t[1-t+a((t-1/2)^2+1/4)]\) is concave because \(Q''=-2+a(6t-2)<0\). Its endpoint values are at least \(7/25\) and \(0.28048384>7/25\) respectively, using \(a=6/25\). Equality can occur only at \(s=2/5,t=1/2\), where \(S_e=S_0\) and the strict center obstruction applies. If \(t>14/25\), the central section alone gives \(\Delta\ge t/2>7/25\).

Since \(a\) and the root (with positive derivative) are continuous, the root extends slightly below \(s=2/5\). If the orientation or parameter conclusion failed, there would be admissible lattices at parameters tending into the claimed compact interval, determinant \(\le7/25\), with discrete projected images \(t_j\mathbb Z\), \(t_j\ge t_*(s_j)\), and unit normals \(n_j\to e_Y\). The gauges are uniformly comparable to Euclidean norm, so the lattices have shortest Euclidean vector bounded below. Mahler compactness gives convergent lattice bases after passing to a subsequence, with admissible limit at the limiting parameter. The primitive dual vectors \(n_j/t_j\) are bounded because these steps are bounded below, and bounded away from zero because the dual bases converge to an invertible matrix. Their bounded integer coefficients in the dual bases are constant after passing to a further subsequence, and remain primitive. They converge to the primitive dual vector \(e_Y/t\) for the limit lattice, and \(t\ge t_*(s)\). This contradicts the strict middle-direction result. No compactness is being claimed for dense image at arbitrarily small dual length.

This is a facet-normal counterpart to the [Z-direction area bound in 3895](../five-mark-coarse-projected-height-exclusion-3895/sections.md). Run the companion checker for exact arithmetic on test section polygons, periodization phases, and endpoint polynomials. The checker is regression, not a replacement for the area and tiling arguments.