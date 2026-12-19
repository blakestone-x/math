# Five-mark diameter: a compact 49-direction certificate and strict edge stacks

December 19, 2026 UTC. Independently internally audited. This is a reduction of the remaining optimization, not a determination of C5.

## Finite reduction, valid at every orientation

Use the sheared \(K_s\) from repository batch 3827, \(0\le s\le1/2\), whose gauge in coordinates shown is
\[
 N_s(X,Y,Z)=|Y|/2+\max(|X|,(1-s)|Y|/2)+\max(|Z|,s|Y|/2).
\]
Its Euclidean inradius is at least \(r=2/3\). Indeed \(N_s\) is the maximum of the linear choices for the absolute term and the two maxima. If the choices use both \(X,Z\), the normal has Euclidean length \(3/2\); if only one, its length is at most \(\sqrt2<3/2\); if neither, it is at most one. The Euclidean circumradius is at most \(R=\sqrt5/2\). For \(u=|Y|\le1\), with \(A=(1-s)u/2\), \(D=su/2\), the two vertices of each sign quadrant that could maximize squared distance are \((|X|,|Z|)=(A+1-u,D)\) and \((A,D+1-u)\); all other quadrant vertices are dominated coordinatewise by them. Their squared length including \(Y\) is a convex quadratic in \(u\), so the maximum is attained at \(u=0\) or \(1\), where it is at most \(5/4\).

Let \(\Lambda\) be \(K_s\)-admissible, with \(\Delta=\det\Lambda\le7/25\). Choose nested independent vectors \(v_1,v_2,v_3\) attaining the successive Euclidean minima \(\lambda_1,\lambda_2,\lambda_3\), respectively. Take the shortest vector extending the span at each step; the greedy choice has each successive-minimum length because the smaller minimum ball has already been spanned, and a ball containing i independent vectors cannot be contained in the previous (i−1)-dimensional span. Minkowski's second theorem for the Euclidean unit ball gives \(\lambda_1\lambda_2\lambda_3\le6\Delta/\pi<2\Delta\). Hadamard bounds the determinant of the chosen vectors by their product, so their positive integer index is one. Choose determinant-positive signs.

Size-reduce \(v_2\) modulo \(v_1\), and then \(v_3\) by nearest-plane rounding with the first two vectors. In the oriented orthonormal frame from Gram–Schmidt the resulting basis has matrix
\[
 B=Q\begin{pmatrix}
 a_1 & a_1\mu_{12} & a_1\mu_{13}\\
 0   & a_2 & a_2\mu_{23}\\
 0   & 0   & a_3
 \end{pmatrix},\qquad Q\in\mathrm{SO}(3),\quad |\mu_{ij}|\le1/2,\quad a_i>0 .
\]
Before reduction any vector outside the span of the preceding vectors has length at least \(\lambda_i\), by the Euclidean greedy choice; after subtracting preceding vectors it is still outside that span, and its length cannot be shorter. Thus \(a_1=\lambda_1\ge r\), \(a_2^2\ge\lambda_2^2-a_1^2/4\ge3\lambda_2^2/4\), and \(a_3^2\ge\lambda_3^2-(a_1^2+a_2^2)/4\ge\lambda_3^2/2\). Here \(a_2\le\lambda_2\), since orthogonal projection cannot lengthen the original vector. Also each \(a_i\le\lambda_3\le(6/\pi)(7/25)/r^2=189/(50\pi)<121/100\).

Conversely, consider all variables \(s,Q,a,\mu\) obeying the above polynomial bounds except that we require only
\[
 a_1^2\ge4/9,\quad a_2^2\ge1/3,\quad a_3^2\ge2/9,\quad
 0<a_i\le121/100,\quad a_1a_2a_3\le7/25.
\]
Every such basis, whether Euclidean reduced or not, has a universal finite intrusion test. Write \(m=B^{-1}x\) for \(x\in K_s\). The \(3\) inverse row norms squared are bounded respectively by
\[
 r^{-2}\bigl(1+1/3+9/8\bigr),\qquad
 r^{-2}\bigl(4/3+1/2\bigr),\qquad
 2r^{-2}.
\]
Indeed invert the upper triangular matrix: the first inverse row coefficients are \(1/a_1,-\mu_{12}/a_2,(\mu_{12}\mu_{23}-\mu_{13})/a_3\); second and third rows give the displayed shorter bounds. Multiplying the maximum squared norm by \(R^2=5/4\) yields \(885/128<9\), so every integral coefficient obeys \(|m_i|\le2\). It suffices to consider primitive \(m\), since if an imprimitive vector lies in the open unit body then so does its primitive divisor. The cube contains 124 nonzero coefficient vectors, of which the 26 nonzero vectors with every coordinate even are exactly the imprimitive ones; central symmetry halves the remaining 98. Thus exactly 49 sign-paired test indices suffice.

The infimum defining \(C_5\) is therefore the minimum of \(a_1a_2a_3\) over this compact semialgebraic set with 49 additional tests \(N_s(Bm)\ge1\). Express each test as a disjunction of the just-described linear-facet evaluations being at least one; each evaluation becomes a degree-bounded polynomial of the compact variables. This gives an exact finite certificate formulation without assumptions on coordinate-axis projections, contact type, or angular orientation. To prove \(C_5=7/25\) it suffices to certify infeasibility of the strict system with \(a_1a_2a_3<7/25\). A witness already supplies the opposite inequality (3827). No infeasibility certificate is supplied here. [Betke–Henk](https://arxiv.org/abs/math/9909172) give a general fixed-polytope densest-lattice algorithm via Minkowski's contact sets; the direct reduction here instead treats the entire parameter interval with elementary Euclidean reduction.


A still smaller exact system has ten real variables, \(s\) and the nine entries of \(B\). Require \(0\le s\le1/2\), each column squared norm at most \(9/4\), \(1/4\le\det B\le7/25\), and each adjugate row satisfy
\[
 \|\operatorname{row}_i(\operatorname{adj}B)\|^2\le 7(\det B)^2.
\]
The QR representative above meets these: the new third column has squared length at most \((3/2)(121/100)^2<9/4\), the other columns are shorter, the inverse row bound is at most \(177/32<7\), and \(1/4\) is the volume lower bound already proved in 3827. Conversely any basis with these constraints has cube test completeness, since \((5/4)\cdot7<9\). Thus the same 49 disjunctions give a compact rational polynomial certificate in exactly ten variables and without any rotation parameters or square roots. In the stronger QR system only, one may even drop four indices: put \(M=\max(2|m_1|-|m_2|-|m_3|,0)\), \(N=\max(2|m_2|-|m_3|,0)\); then \(36\|Bm\|^2\ge4M^2+3N^2+8m_3^2\). Values at least \(45\) are automatically outside the open body. Precisely \((1,\pm2,0),(2,\pm1,0)\) are dropped (first nonzero positive convention), leaving 45 in that formulation.

## Independently checked strict edge stack

In the middle-normal slicing problem of batch 3908, put \(a=s(1-s)\) and \(F(y)=1/2-|y|+a y^2\) on \([-1/2,1/2]\), with endpoint values taken in the one-sided sense. If \(0<s\le1/2\) and \(0<t<1\), the lower bound \(\Delta\ge t S_e\) from the support event is strict. The one-sided stack contains precisely one supporting rectangle of area \(a/4\), including the case of simultaneous opposing support events; at \(t<1\) it also contains an interior positive-area section. If the latter include the central diamond, the strictness argument of 3908 excludes a tiling. Otherwise choose the interior height of smallest absolute magnitude. For \(1/2<t<1\), that layer is unique, so its multiplicity \(k=1\) and \(ky^2<1/4\). For \(t\le1/2\), the closest absolute height is at most \(t/2\), and the multiplicity \(k\le2\) likewise gives \(ky^2<1/4\).

At equality the limiting polygons and their planar-periodic translates tile by disjoint interiors and area saturation. In such a tiling every diagonal edge of an octagon must match one whole edge of another octagon: if one side is only partially matched, a \(135^\circ\) corner lies in the interior of an opposite straight side, leaving \(45^\circ\) which cannot be occupied by any polygon from the stack (all angles at least \(90^\circ\)). Local finiteness makes this angle argument valid at any point. Intersections of interiors of opposing facets determine the neighboring polygon; crossing edges are impossible due to overlapping interiors. Rectangles have no diagonal edges; the center diamond was excluded; equal diagonal lengths force equal \(|y|\), since that length is \(\sqrt2(1/2-|y|)\).

For that shape set \(L=(1-|y|)/2\), \(A=(1-s)|y|/2\), \(D=s|y|/2\). One diagonal facet has endpoints \((L-D,D)\) and \((A,L-A)\). Central symmetry means its exact matching shift is twice its midpoint, giving the two generators \((L-D+A,\pm(L-A+D))\), and their negatives are forced as well. For each shape center the full coset of their generated lattice \(Q_0\) consists of other shape centers. The determinant is
\[
 \det Q_0=2(L^2-(A-D)^2)
 =\operatorname{area}(\text{octagon})+a y^2.
\]
Let \(P\) be the zero-height lattice. The \(k\) centers of this shape mod \(P\) are distinct, or their interiors coincide. Comparing disk densities of the \(Q_0\) coset and the \(k\) distinct \(P\) cosets gives \(k/\det P\ge1/\det Q_0\). But the chosen shapes plus the supporting rectangle already give \(\det P\ge k\operatorname{area}(\text{octagon})+a/4>k\det Q_0\), contradiction. Thus the edge bound is strictly unattainable in the given range; no uniform positive gap or new global threshold is asserted.

Exact checker for the compact test parameters is separate and verifies the rational inequalities and candidate counts, not the optimization.
