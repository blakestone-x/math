# C¹ local stability of the stationary ten-cell square network

For the exact [stationary ten-cell competitor](root2544.py) certified in 2544, the interior length is a **strict local minimum among embedded networks sufficiently close in \(C^1\) with its labeled incidence and the same ten areas**, with no axis-reflection restriction. This is not an unrestricted BV or global minimality assertion. In a parametrization by free vertex coordinates and the signed turns of the circular edges, the least Euclidean constrained Hessian eigenvalue is strictly between \(0.0099\) and \(0.00992\). The Euclidean convention here uses coordinates in the unit square and turns in radians.

More precisely, in a sufficiently small neighborhood choose the circular replacement of every edge as below, and let \(z\) denote its endpoint-and-turn vector, \(z_*\) that of the reference. For each directed edge, let \(f_e,g_e\) denote the height functions of the given curve and its circular replacement above the moving chord, with coordinate \(s\in[0,c_e]\) along that chord. Then
\[
L-L_* \;\ge\; \frac{1}{250}\,\lVert z-z_*\rVert^2
   + \frac16\sum_e\int_0^{c_e} (f'_e-g'_e)^2\,ds.
\]
The neighborhood is described by sufficiently small \(C^1\) distance in edge charts, without an explicit numerical radius. This result neither rules out topology changes nor identifies the global minimizer.

## Incidence and independent areas

The reference network is that of 2544. The two \(M\) joins (top and bottom) are **not** variables: they lie on smooth matching circles and each pair is treated as one arc. The axis segment through \(O\) is one straight reference edge, free to move and curve. Write \(\sigma,\eta\in\{-1,1\}\) for the horizontal and vertical reflection signs. The interior triples are \(A_\sigma\) and \(B_{\sigma\eta},D_{\sigma\eta}\), giving twenty unconstrained coordinates. Each of the eight endpoints \(S_{\sigma\eta},T_{\sigma\eta}\) explicitly stays on its particular wall, giving one tangential coordinate each. The ten labels are interior \(I_\eta\), left or right side \(J_\sigma\), top or bottom side \(H_\eta\), and corner \(K_{\sigma\eta}\). The 19 edges, with one signed-turn variable each, are as follows:
- \(A_{-}\to A_+\) separates \(I_+\) from \(I_-\), has reference turn zero, and free ends.
- The four copies of each of \(AB,BD,BS,DT\) have reference turns \(\sigma\eta u,\sigma\eta v,-\sigma\eta u,\sigma\eta t\). Their left/right labels before switching for an orientation-reversing reflection are \((I_\eta,J_\sigma),(I_\eta,K_{\sigma\eta}),(K_{\sigma\eta},J_\sigma),(H_\eta,K_{\sigma\eta})\).
- \(D_{+\eta}\to D_{-\eta}\) is the single reference \(DMD\) arc of length \(2g\), with turn \(-2\eta w\); it has \(I_\eta\) on the left and \(H_\eta\) on the right for \(\eta=+1\), with these sides reversed for \(\eta=-1\).

Hence there are 47 variables before the area equations. The wall segments are oriented around the square counterclockwise. On each wall the label adjacent to a corner is its \(K\), and the segment between the two tips is the corresponding \(J\) or \(H\). The wall ends stay away from the corners in this local chart.

In the circular class use each endpoint pair \(U,V\) and its signed total turn \(\tau\) to specify the unique minor arc; this is well-defined near the reference, where \(|\tau|<\pi\) and all chords are nonzero. Put \(d=V-U\), \(c=|d|\),
\[
A(\tau)=\operatorname{sinc}(\tau/2)^{-1},\qquad
B(\tau)=\frac{A(\tau)^2}{2}\frac{(\tau/2)-\sin(\tau/2)\cos(\tau/2)}{2(\tau/2)^2}.
\]
Values at zero are by continuity. Then edge length is \(cA\) and the directed area contribution is \(S_e=\det(U,V)/2+c^2B\); this is just the chord determinant plus the signed minor segment from 2544. The area derivative with respect to its turn is \(c^2B'\) for the left label and its negative for the right label. All these \(c^2B'\) are positive at the reference by the checker. The dual graph is connected, which can be seen directly from the edge list or by the checker's spanning tree. Thus the area Jacobian has rank at least nine already in the turn columns, and at most nine since total area is identically one. The area-preserving networks form a smooth local manifold of dimension 38 by the implicit function theorem.

For an exact basis \(N\) of the tangent space, delete the nine turn variables corresponding to a spanning tree of the dual graph, leaving 38 free parameters. For each tree edge \(e\), split the tree by deleting it, and take the component of labels on the left endpoint of the oriented dual edge (the left incident cell in the plane). Sum the linearized area equations of these labels. The other deleted turn variables cancel because their tree edges do not cross the cut; the coefficient of the turn of \(e\) is \(c_e^2B'_e>0\). Solving this single equation recovers its row of \(N\); the other rows of \(N\) form the identity. These equations give the true tangent space, since the tree-turn columns have rank nine. This construction includes all reflection-breaking directions.

## Euclidean spectral certificate

Let \(p_i\) be the reference pressures, and let \(W=L-\sum_i p_i |E_i|\). By arcwise first variation, the curvature difference identities, and vertex and wall force balance in 2544, \(DW(z_*)=0\). This holds for independent endpoint-and-turn variations as well: the arcwise release of endpoint work requires only agreement of the endpoint velocities, not extension to an ambient differentiable field. The relevant Hessian \(H_*\) is the Hessian of \(W\) at \(z_*\); the weighted wall determinants have no quadratic terms because the endpoints of each wall edge move on a fixed line parallel to a coordinate axis.

For a directed edge with \(k=p_{\rm left}-p_{\rm right}\), its term in \(W\) is \(c A-k(c^2B+\det(U,V)/2)\). Ignoring the determinant temporarily, the Hessian blocks in \((d,\tau)\) are
\[
H_{dd}=\frac{A}{c}\left(I_2-\frac{dd^{\mathsf T}}{c^2}\right)-2kB I_2,\quad
H_{d\tau}=(A'/c-2kB')d,\quad
H_{\tau\tau}=cA''-kc^2B''.
\]
Substitute \(d=V-U\) linearly and add the cross derivative between \(U,V\) of \(-k\det(U,V)/2\), with blocks \(-\frac{k}{2}\begin{pmatrix}0&1\\-1&0\end{pmatrix}\) and its transpose. The Jacobian of \(S_e\) has chord part \(2 B d\) for the \(d\) derivative, turn part \(c^2B'\), and endpoint determinant gradients \((V_y,-V_x)/2\) and \((-U_y,U_x)/2\). Wall segments contribute the same endpoint determinant gradients with no arc term. These formulas are assembled in [stability.py](stability.py).

The checker encloses the exact root using the same box and contraction as [2544](root2544.py) and uses only standard-library integer and rational interval arithmetic. The 32-term Taylor enclosures for first and second derivatives are checked on the same ranges as in 2544: the absolute first omitted monomial and its two derivatives are bounded by \(65\cdot64\cdot2^{64}/64!\); all following term magnitudes have ratio less than \(1/2\), and the doubled bound is less than one interval grid unit. There is no numerical eigenvalue calculation in the certificate. Exact interval elimination in the fixed coordinate order verifies the positive pivots of
\[
N^{\mathsf T}(H_*-0.0099 I_{47})N.
\]
All 38 \(LDL^{\mathsf T}\) pivots are in \((1/200,28)\). For the upper bound, a rational vector in the 38 free coordinates is mapped by the **exact** \(N\) to a tangent vector with Rayleigh quotient \(<0.00992\); interval bounds certify this quotient directly. Thus the Euclidean Hessian on the true tangent space has the stated strict lower and upper bounds for its least eigenvalue.

Taylor expansion in the 38 free coordinates now gives circular-network quadratic growth. Indeed the exact area-constrained change of \(W\) equals the change of \(L\); since \(DW(z_*)=0\), the quadratic term is \(\frac12 \delta z^{\mathsf T}H_*\delta z\) and the first-order displacement \(\delta z\) is tangent. The actual displacement differs from that tangent displacement by \(O(\|\delta z\|^2)\). The Euclidean margin \(0.0099\) therefore gives the coefficient \(1/250<0.0099/2\) on the actual squared displacement in a sufficiently small neighborhood.

## All nearby curves of the same incidence

Each open reference arc has strictly forward projection onto its own oriented chord (each tangent differs from that chord angle by at most half the absolute turn). This condition persists in a sufficiently close \(C^1\) parametrized chart and is independent of reparametrization. Hence each nearby oriented arc is the graph of a height \(f\) over its moving chord, with zero endpoint heights. Its signed area contribution beyond the chord determinant is \(-\int_0^c f(s)\,ds\). Since \(B'(\tau)>0\) at its reference turn, a unique nearby minor arc has exactly this signed area and the same endpoints. Its graph \(g\) has constant signed curvature. Both heights and their slopes vary continuously; the reference slopes in chord coordinates have absolute value \(<1\), and we may take the neighborhood small enough that all \(|f'|,|g'|\le1\).

The replacements can be made simultaneously. Take disjoint small balls at vertices. At each triple the three outward tangent rays have disjoint narrow cones, so sufficiently close \(C^1\) edges near that vertex lie in the corresponding cones translated to the moved vertex: integrate the tangent from their common endpoint. With cone half-angle less than \(\pi/4\), distance from that endpoint increases strictly while the edge is near it, since the displacement and tangent have positive scalar product. The same argument at a wall tip is one-sided and the inward tangent cone is transverse to the wall, keeping the edge inside the square there. The remaining compact portions of all different edges, once trimmed away from shared endpoints, have positive pairwise separation and positive distance from the walls except at designated tips. These separations persist for sufficiently small \(C^1\) changes. This proves openness of this embedding and incidence in the relevant local vertex-and-edge charts. Since the original and replacement curves use the same new chords, interpolating their height functions keeps this proximity, and hence keeps the same embedding and cyclic ordering throughout. Each face retains its label, and the wall and edge determinant identities give preservation of each labeled area.

For \(\psi(x)=\sqrt{1+x^2}\), \(\psi''(x)\ge1/(2\sqrt2)\) when \(|x|\le1\). Therefore
\[
\begin{aligned}
\ell(f)-\ell(g)
 &\ge \int_0^c \psi'(g')(f'-g')\,ds
       +\frac1{4\sqrt2}\int_0^c(f'-g')^2\,ds\\
 &=\frac1{4\sqrt2}\int_0^c(f'-g')^2\,ds .
\end{aligned}
\]
The vanishing linear term follows by integration by parts: \(\psi'(g')\) has derivative equal to the constant signed curvature of \(g\), the endpoint heights agree, and \(\int(f-g)=0\). In particular equality can occur in the local-minimum assertion only when the embedded curves coincide up to reparametrization. Summing and using \(1/(4\sqrt2)>1/6\) proves the quantitative inequality.

Replay:
```bash
set -eo pipefail
env -u PYTHONPATH python3 -B stability.py | diff -u stability.txt -
```
