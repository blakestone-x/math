# Local order, curvature transport and a second rolling-radius proof

Read theorem.md and pinned [3528](https://github.com/blakestone-x/math/blob/7d11605ea1b04a04f911441451b2f61eabfec353/Square-Partitions/convex-relative-extremizer-regularity-3528/theorem.md). The endpoint Hessian and L/4 bound pass. In fact the same formulas give locally bi-Lipschitz minimizing correspondences on their realized domains and an unconditional L/3 rolling radius for these C^{1,1} extremizers.

## Independent area and length derivatives

Write d=|Q−P|, beta the chord direction, z the signed clockwise half-turn of the minor arc P→Q, and theta_P,theta_Q the wall tangent angles in CCW wall arclength. The occupied region is oriented by the wall P→Q then free arc Q→P. With chord horizontal and z>0, the free arc rises above the chord, so its contribution to signed cap area is positive. For \(B=\frac12\int_u^v X\times X'\,ds+\frac12 Q\times P\), direct differentiation gives \(B_u=(Q-P)\times T_P/2\), \(B_v=(Q-P)\times T_Q/2\). Arc area and arc length are
\[
S=d^2(z-\sin z\cos z)/(4\sin^2z),\qquad \ell=dz/\sin z.
\]
They are analytic through z=0, with \(S_z(d,0)=d^2/6\), \(\ell(d,0)=d\). Near the proper orthogonal cap, signed minor arcs of fixed cap area are valid competitors: scalar area inversion by \(S_z>0\) holds on a C¹ wall, endpoint transversality keeps a fixed small piece toward the interior at each end, and the compact middle of the original arc stays strictly inside. No requirement that nearby competitors are orthogonal or convex.

The identity \(\ell_z/S_z=2\sin z/d\) and \(\ell_d-(\ell_z/S_z)S_d=\cos z\) give the exact nearby derivatives at fixed area, without invoking a moving-boundary variational sign convention:
\[
\ell_u=-\cos(\theta_P-\beta-z),\qquad
\ell_v=\cos(\theta_Q-\beta+z).
\]
At the marked cap \(\theta_P-\beta=-(\pi/2-z)\), \(\theta_Q-\beta=\pi/2-z\), so \(d_u=-\sin z,d_v=\sin z,\beta_u=\beta_v=\cos z/d\). Then \(B_v+S_d d_v=dz/(2\sin z)\) and \(z_v=-z\sin^2z/[d(\sin z-z\cos z)]\), \(z_u=-z_v\), including \(z_v=-3/d\) at zero. Differentiate at the endpoints, using that the two cosine arguments are \(-\pi/2,+\pi/2\). This gives diagonal \(A-\kappa_P,A-\kappa_Q\) and off-diagonal \(B_0\), where
\[
 A=\frac{\cos z+z\sin^2z/(\sin z-z\cos z)}d,\qquad
 B_0=\frac{\cos z-z\sin^2z/(\sin z-z\cos z)}d.
\]
In particular \(B_0=(\sin z\cos z-z)/[d(\sin z-z\cos z)]<0\), with straight limit \(A=4/d,B_0=-2/d\). At a single differentiability jet of the wall tangent, differentiate just the one-variable length while the other endpoint is fixed. When both tangent jets exist, the gradient is differentiable at the marked pair and hence its symmetric matrix is the quadratic Taylor term; local minimality of length implies positive semidefiniteness. No C² neighborhood is required for these conclusions. For C² wall the scalar first-order equation gives a C¹ local graph by IFT when its diagonal is positive, not C∞ without more wall smoothness.

## Low-regularity local graph and null-set transport

The nearby formula for \(\ell_u\) can be continuously differentiated in v, keeping \(\theta_P\) fixed, on a C¹ wall. Similarly \(\ell_v\) in u. These two continuous expressions agree (or differentiate the explicit smooth area/length formula using only first derivatives of both endpoints), and at the marked pair equal \(B_0<0\). Shrink a rectangle of competing pairs until \(\ell_{uv}\le-c<0\) there. Every actual minimizing pair is an interior local minimizer of this two-parameter length and has \(\ell_u=\ell_v=0\).

Two minimizer pairs in the rectangle cannot have reversed endpoint orders: strict mixed derivative makes the sum of lengths of the two increasing-order swapped pairs strictly smaller than the sum at the reversed pairs (integrate \(\ell_{uv}\) over the intervening rectangle). Both swapped pairs are valid fixed-area competitors, contradiction. Nor can either coordinate coincide for two pairs, since for fixed u the function \(\ell_u(u,\cdot)\) strictly decreases, and for fixed v the function \(\ell_v(\cdot,v)\) does as well. Therefore the minimizing pairs in this rectangle form a strictly increasing graph on the subset of realized u. On a C^{1,1} wall, \(\ell_u\) is locally Lipschitz separately in u uniformly across the rectangle and \(\ell_v\) is likewise in v. Compare the \(\ell_u=0\) values at two graph points by first varying u, then v, and use mixed slope \(-c\) to obtain \(|v_1-v_2|\le C|u_1-u_2|\); the symmetric argument with \(\ell_v=0\) proves the inverse Lipschitz bound. This is transport on realized sets only. It gives no existence at a prescribed u or global single-valued correspondence.

Minimizing pairs have a compact parameter set by 3528, with distinct endpoints and arcs away from degenerate turn. Cover this set by finitely many local graph rectangles as above (countably many would already suffice for null sets). The set of v where the arclength tangent is not differentiable is null on the C^{1,1} wall. On each graph, the inverse Lipschitz bound maps that exceptional set to a null set of u. Therefore outside a null set of u, both an existing partner v and u have true curvature jets. Use the exposed contact assertion of 3528 for existence at every exposed u. Nonexposed points lie in flat interiors or countably many flat endpoints; curvature vanishes at the former, and the latter are negligible. Thus the determinant inequality applies at a.e. exposed point, with no global successor assumption.

## From the determinant to L/3

Since \(A-\kappa_P\ge0\) and \(0\le\kappa_Q\), positive semidefiniteness gives
\[
 (A-\kappa_P)A\ge (A-\kappa_P)(A-\kappa_Q)\ge B_0^2.
\]
Set \(q=z\cot z\), \(R=z^2/(1-q)\). The distance relation d=L sin z/z yields \(LA=q+R, LB_0=q-R\). The cotangent partial fractions or sine product give \(0\le q\le1,\ 0<R\le3\) (extensions \(q=1,R=3\) at zero): \(1-q=2\sum_{k\ge1} z^2/(\pi^2 k^2-z^2)\ge z^2/3\). Hence
\[
 L\kappa_P\le L(A-B_0^2/A)=\frac{4qR}{q+R}\le3.
\]
Use symmetry for the other endpoint. This is a.e. full wall after the preceding flat analysis. With \(r=L/3\), \(Z=X-rn\) has derivative \(Z'=(1-r\kappa)T\) a.e. For a given outward normal \(n_0\), choose a supporting arclength position \(s_0\). Along a period from \(s_0\), \(Z'\cdot n_0\) has sign first nonpositive (normal turns to \(\pi\)) then nonnegative; its total integral is zero by closedness. Therefore \(Z(s_0)\) attains the maximum of \(Z\cdot n_0\). Consequently the convex hull M of the offset curve satisfies \(h_M=h_K-r\), and \(K=M+r\overline B\). This yields a tangent disk of radius L/3 everywhere. No sharpness or unrestricted fixed-area maximization assertion.

Secondary corollary: compact fibers have uniformly bounded cardinality, from finitely many graph rectangles with one v per u. If an open wall interval consists entirely of exposed points (e.g. a strictly convex wall), every nearby u in this interval lies in one of finitely many closed graph domains: choose compact subrectangles about all partners at a base u and use compactness to exclude other partners when u stays close. A finite union of closed sets covers this interval, so their interiors are dense in the interval. Thus minimizing partners can be selected on an open dense subset via genuine local bi-Lipschitz branches. This is not global selection and does not eliminate flats.
