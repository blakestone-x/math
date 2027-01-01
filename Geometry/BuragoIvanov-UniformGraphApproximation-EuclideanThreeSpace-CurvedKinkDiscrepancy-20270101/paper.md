# A uniform graph at finite Gromov–Hausdorff distance from Euclidean three-space

Blake Stone — January 1, 2027

## Abstract

We construct a connected metric graph of uniformly bounded vertex degrees and edge lengths bounded above and away from zero whose distance differs from the standard Euclidean distance on a coarsely dense vertex image in \(\mathbb R^3\) by a single additive constant. This answers the three-dimensional question of Burago–Ivanov (2012/2015), repeated explicitly in the 2026 Burago–Chen–Lu–Qiu open-problems survey.

The proof extends Burago–Ivanov's layer-profile mechanism from the plane but no longer uses one-dimensional tent averaging to represent the entire profile. We construct a local Euclidean dual profile as a positive mixture of finitely many lattice-slope polyhedral profile types. A compact correction of its Taylor-matched baseline is realized exactly by a triangular max kernel and signed offset-density differentiation, absorbed in an existing positive offset density. The offsets are arranged so all three internal kink curves have nonzero curvature; a small density correction is implemented by a smooth triangular transport preserving this curvature. Fourier coefficients of the folded two-torus profiles then have a logarithmically summable absolute envelope, including the straight fold contributions. A generic Kronecker orbit gives bounded interval discrepancy simultaneously for the whole profile family. A finite linear-program rounding and globally telescoping dual potentials turn these analytic profiles into a uniform graph, and finitely many rotated cone graphs provide additive approximation in every direction.

No periodicity, limit-cone-only substitution, or growing vertex degrees are used.

## 1. Exact source question and result

A uniform metric graph in Burago–Ivanov's terminology is an undirected connected graph with positive edge lengths uniformly bounded above and below, and uniformly bounded degree. Its vertex path metric is considered; using the associated geometric edge realization gives an equivalent finite-Gromov–Hausdorff-distance question. Their paper [1] proves approximation of \(\mathbb R^2\) and says explicitly in the Introduction, before Theorem 1, that they cannot establish it even for \(\mathbb R^3\). The later Burago–Chen–Lu–Qiu survey [2], Section 3, asks literally: “Is \(\mathbb R^3\) approximable by a uniform graph?”

**Theorem.** There exist a connected uniform metric graph \(\Gamma\), a map \(\iota:V(\Gamma)\to\mathbb R^3\) with coarsely dense image, and a constant \(C<\infty\) such that
\[
       |d_\Gamma(p,q)-|\iota(p)-\iota(q)||\le C
           \qquad(p,q\in V(\Gamma)). \tag{1}
\]
In particular the Gromov–Hausdorff distance is finite.

Our construction uses a finite union of abstract copies of rotated rectangular lattices. Vertices in different copies may have the same Euclidean image; this is immaterial to the additive estimate. If an injective image on a separated net or degree at most three is desired, the elementary reduction discussed by Burago–Ivanov after their problem statement applies to existence of this approximation. We do not require this additional reduction for (1). We prove only the three-dimensional assertion, not the full arbitrary bounded-geometry-manifold problem or arbitrary dimensions.

The proof is divided into an analytic profile construction, an equally weighted bounded-discrepancy realization of that construction, and a graph implementation.

## 2. The precise analytic target

Write \(\xi=(\xi_1,\xi_2)\in\mathbb R^2\) and \(D=[-2,2]^2\). Let \(a>0\) eventually be a sufficiently small fixed number. We will construct a probability mixture of finitely many TYPES of functions
\[
 F_{\tau,\beta}(\xi)=\max_{v\in V_\tau}\{v\cdot\xi-\beta_v\},
 \qquad h_{\tau,\beta}=c-F_{\tau,\beta}, \tag{2}
\]
where every horizontal step \(v\) belongs to the fixed lattice \(a\mathbb Z^2\), every \(V_\tau\) is a finite nonempty set of uniformly bounded size, and the offsets \(\beta=(\beta_v)\) vary in bounded sets. The constant \(c\) is the same for all choices. With expectation taken over that mixture, we require
\[
 \begin{split}
 &h(\xi):=\mathbb E h_{\tau,\beta}(\xi)
     \ge \sqrt{1-|\xi|^2}\qquad (|\xi|\le1),\\
 &h(\xi)=\sqrt{1-|\xi|^2}\qquad (|\xi|<r_*) \tag{3}
 \end{split}
\]
for some fixed \(r_*>0\). In particular \(h\) is globally concave by (2). We will also keep each \(h_{\tau,\beta}\) strictly positive on \(D\) and the quantities \(c+\beta_v\) strictly positive and uniformly bounded.

The required equidistribution is not a mere weak limit. We construct a bi-infinite sequence of profile choices \(h_j\) from the mixture with
\[
 \left|\sum_{j=m}^{n-1}(h_j(\xi)-h(\xi))\right|\le C_0
       \quad(\xi\in D,\ m<n,\ m,n\in\mathbb Z). \tag{4}
\]
The constant is uniform over all intervals and parameters. It is (4), rather than an asymptotic relative averaging result, that makes the final graph approximation additive.

## 3. Exact positive mixture of polyhedral profiles

Put \(E(\xi)=1-\sqrt{1-|\xi|^2}\) on the open unit disk, extended continuously to its boundary. Its expansion at zero begins
\[
 E(\xi)=\tfrac12|\xi|^2+\tfrac18|\xi|^4+\tfrac1{16}|\xi|^6+\cdots,
 \tag{5}
\]
with all these binomial coefficients positive. In particular the three displayed terms are a lower bound on \(E\) for \(|\xi|\le1\). We construct a convex average \(F\) with \(F(\xi)-F(0)\le E(\xi)\) on this disk and equality in a neighborhood of zero. Then \(c=1+F(0)\) gives (3).

### 3.1 The triangular kernel

Let
\[
        P(x,y)=\max(0,x,y),\qquad
        \mathcal D=\partial_x\partial_y(\partial_x+\partial_y).
\]
As distributions on \(\mathbb R^2\),
\[
                \mathcal D P=-\delta_0. \tag{6}
\]
Indeed \(\partial_x P=\mathbf1_{\{x>0,x>y\}}\) almost everywhere. Its \(y\)-derivative is \(-\mathbf1_{\{x>0\}}\delta(x-y)\). Applying \(\partial_x+\partial_y\) cancels the derivatives of the diagonal delta and differentiates the step along it, giving minus the point mass. Equivalently one may parameterize the half-diagonal by \((s,s)\), \(s\ge0\); the derivative in its tangent direction has exactly the endpoint distribution and the coordinate normalization of \(\delta(x-y)\) cancels the arclength factor. Thus no unrecorded factor occurs in (6).

We choose the baseline offset distribution in a way that will also give curvature of all kink-line preimages for Fourier estimates. Let \(\mathcal R\) be the square \([-10,10]^2\) rotated by \(\pi/12\). Let
\[
       T_0(x,y)=(x+\gamma y^2,\ y-\gamma x^2)
 \tag{7}
\]
on a neighborhood of this square, where \(\gamma>0\) is sufficiently small and fixed. On a larger convex bounded neighborhood it is a smooth diffeomorphism onto its image: its derivative is uniformly close to the identity, and the perturbation from the identity is Lipschitz with constant less than one, giving injectivity and an invertible derivative. Let \(\Omega_\beta=T_0(\operatorname{int}\mathcal R)\) and let \(\psi\) be the probability density obtained by pushing normalized Lebesgue measure of \(\mathcal R\) forward through \(T_0\), extended by zero outside its image. It is smooth positive up to each smooth side from the interior and bounded away from zero on the compact interior neighborhood of zero that we use. Its possible nonsmoothness at the exterior boundary is not ignored.

For later Taylor expansions, the average
\[
     Q(\xi)=a\int P(\xi-\beta)\psi(\beta)d\beta
\]
is smooth in a neighborhood of zero. Here is a direct verification. The second derivatives of \(P\) are the sum of the following ray measures, with their displayed signs:
\[
 \begin{split}
 P_{xx}&=\delta(x)\mathbf1_{\{y<0\}}
              +\delta(x-y)\mathbf1_{\{x>0\}},\\
 P_{yy}&=\delta(y)\mathbf1_{\{x<0\}}
              +\delta(x-y)\mathbf1_{\{x>0\}},\\
 P_{xy}&=-\delta(x-y)\mathbf1_{\{x>0\}} .
 \end{split} \tag{8}
\]
When convolved with \(\psi\), these are integrals of a smooth density along the three rays from \(\xi\) in the directions \((0,1),(1,0),(-1,-1)\), respectively (with constant positive normalization factors, in fact one using the natural coordinate parameter on the diagonal). At zero these rays intersect the unperturbed rotated square's boundary once, transversely, in the interior of sides, not at corners. This is why we chose the rotation \(\pi/12\). For \(\xi\) close to zero and \(\gamma\) sufficiently small, their intersections with the image square likewise occur uniquely and transversely on a smooth side, depending smoothly on \(\xi\). To justify uniqueness, in the unperturbed picture all possible intersections on a bounded ray lie a positive distance from the other boundary pieces outside a small neighborhood of the single crossing. Compactness and the small \(C^1\) perturbation exclude intersections outside that neighborhood; inside it the implicit function theorem, together with the transverse derivative bounded away from zero, gives the unique crossing and its smooth dependence. The ray starts in the interior and the image is uniformly bounded. Thus each ray integral in (8) has a smoothly varying finite endpoint and smooth integrand up to that endpoint from the interior. All second derivatives of \(Q\) are smooth near zero, proving the stated smoothness.

Let \(\mathcal S\) be the eight signed-permutation matrices of order two. Define the symmetrized convex template average
\[
       T(\xi)=\frac18\sum_{O\in\mathcal S} Q(O\xi).
 \tag{9}
\]
It is invariant under independent sign changes and exchange of coordinates. Hence near zero its Taylor expansion is
\[
 T(\xi)-T(0)=q_2|\xi|^2+q_{4,a}(\xi_1^4+\xi_2^4)
                     +q_{4,b}\xi_1^2\xi_2^2+O(|\xi|^6). \tag{10}
\]
The remainder is smooth and its derivatives through order five have the corresponding orders near zero. There is also a finite constant \(C_T\) such that the absolute remainder is at most \(C_T|\xi|^6\) on the entire closed unit disk: use the Taylor bound near zero, continuity and division by \(|\xi|^6\) away from it. No global differentiability of the offset density is assumed for this last bound.

Each function averaged in (9) is a triangular profile of the desired type, namely \(aP(O\xi-\beta)\). Its slopes are \(0,aO^{\mathsf T}e_1,aO^{\mathsf T}e_2\), which belong to \(a\mathbb Z^2\). Its offsets in the max convention (2) are \(0,a\beta_1,a\beta_2\).

### 3.2 Ridge profiles and Taylor matching

Fix the above \(\gamma\) and choose \(a>0\) so small that on \(D\), all triangular profiles \(aP(O\xi-\beta)\) with \(\beta\in\overline\Omega_\beta\) have values at most \(1/8\), and all of their slopes have absolute pairing with \(\xi\in D\) at most \(1/8\), with all offsets of absolute value at most \(1/8\). This is possible because the region, slope directions and \(D\) are fixed and bounded. We may reduce \(a\) further to ensure the same bounds for all ridge profiles below with ridge offsets in \([-1,1]\).

Choose a small positive mixture weight \(\varepsilon\) for (9). We make up the remaining required quadratic and quartic jets using four ridge polynomials with arguments
\[
  s=\xi_1,\quad \xi_2,\quad \xi_1+\xi_2,\quad \xi_1-\xi_2 .
\]
Their coefficients are chosen as follows. Let
\[
  A_2=1/2-\varepsilon q_2,\quad
  A_4=1/8-\varepsilon q_{4,a},\quad
  B_4=1/4-\varepsilon q_{4,b}.
\]
Choose axis ridge polynomials \(P_a(s)=u_2s^2+u_4s^4\), and diagonal ridge polynomials \(P_d(s)=v_2s^2+v_4s^4\), with
\[
       v_2=A_2/4,\quad u_2=A_2/2,\quad
       v_4=B_4/12,\quad u_4=A_4-2v_4 .
\]
For sufficiently small \(\varepsilon>0\), all four coefficients are strictly positive, since their values at \(\varepsilon=0\) are positive. Their ridge sum has the prescribed Taylor terms:
\[
 \sum_{\ell}P_\ell(\ell\cdot\xi)
   =A_2|\xi|^2+A_4(\xi_1^4+\xi_2^4)
                             +B_4\xi_1^2\xi_2^2 .
 \tag{11}
\]
Here \(\ell=e_1,e_2,e_1+e_2,e_1-e_2\), with the two displayed polynomial types respectively. The identities for diagonal squares and fourth powers verify (11). Also choose \(\varepsilon\) so small that \(\varepsilon C_T\le1/32\) and \(\varepsilon<1/2\).

A ridge polynomial \(P_\ell\) is realized locally by a positive measure of absolute-value profiles \(a|\ell\cdot\xi-z|\). Choose a common small \(B>0\), \(B<1\). Put
\[
        d\nu_\ell(z)=\frac{P_\ell''(z)}{2a}
                     \mathbf1_{[-B,B]}(z)\,dz .
 \tag{12}
\]
These measures are strictly positive smooth densities on their closed intervals; their total masses \(p_\ell=P_\ell'(B)/a>0\) can be made arbitrarily small by taking \(B\) small. Choose \(B\) so \(\sum_\ell p_\ell+\varepsilon<1\). The function \(\int a|s-z|\,d\nu_\ell(z)\) minus its value at zero equals \(P_\ell(s)\) for \(|s|\le B\), because its second derivative there is \(P_\ell''(s)\), its value at zero is zero after subtraction, and its first derivative at zero vanishes by evenness. Outside that interval it is the linear tangent extension of the polynomial at the corresponding endpoint, hence is at most the polynomial everywhere by convexity.

Each ridge profile has two affine pieces with slopes \(\pm a\ell\), offsets \(az,-az\) in the max convention. Let
\[
       F_0(\xi)=\varepsilon T(\xi)
             +\sum_\ell\int a|\ell\cdot\xi-z|\,d\nu_\ell(z).
 \tag{13}
\]
It is exactly the probability average of eight triangular types of mass \(\varepsilon/8\), four ridge types of masses \(p_\ell\) and a zero profile of remaining mass \(1-\varepsilon-\sum p_\ell\). Conditional offset distributions are normalized as usual. The Taylor matching (10)–(11) proves near zero
\[
 F_0(\xi)-F_0(0)=\tfrac12|\xi|^2+\tfrac18|\xi|^4+O(|\xi|^6).
\]
For all \(|\xi|\le1\), (10)'s global remainder bound and the ridge tangent upper bounds give
\[
 F_0(\xi)-F_0(0)
 \le\tfrac12|\xi|^2+\tfrac18|\xi|^4+\varepsilon C_T|\xi|^6
 \le E(\xi).
 \tag{14}
\]
The last inequality follows from (5).

### 3.3 Exact compact correction by a small positive-density perturbation

Let \(\chi\) be a smooth cutoff on \(\mathbb R^2\), \(0\le\chi\le1\), equal to one on the ball of radius \(1/2\) and zero off the unit ball. For a sufficiently small \(r_0>0\), define
\[
   \Delta(\xi)=\chi(\xi/r_0)
              [E(\xi)-(F_0(\xi)-F_0(0))]
 \tag{15}
\]
inside the small disk and zero elsewhere. The support is contained where both functions are smooth and all ridge arguments lie in \((-B,B)\). Their jets agree through degree five: degree zero was subtracted, the quadratic and quartic terms match, and odd terms vanish by symmetry. Therefore, for every derivative order \(j\le5\),
\[
           \|\nabla^j\Delta\|_\infty=O(r_0^{6-j}). \tag{16}
\]
This follows by Taylor's theorem and the product rule for the scaled cutoff. By (14) the correction is nonnegative and no larger than the gap to \(E\) anywhere in its support.

Define the signed compactly supported smooth offset density
\[
                w(\beta)=-a^{-1}\mathcal D\Delta(\beta).
\]
It has integral zero by integration by parts, and \(\|w\|_{C^2}=O(r_0)\) by (16). The convolution identity (6) gives exactly
\[
                 \int aP(\xi-\beta) w(\beta)d\beta=\Delta(\xi)
                    \quad(\xi\in\mathbb R^2).
 \tag{17}
\]
Indeed convolution with the compactly supported smooth \(\Delta\) commutes with the distributional derivatives, and \(-\mathcal D P=\delta_0\). The integrals are well defined since \(P\) is continuous of at most linear growth.

Modify just the \(O=I\) triangular offset measure from \((\varepsilon/8)\psi(\beta)d\beta\) to
\[
          [(\varepsilon/8)\psi(\beta)+w(\beta)]\,d\beta .
 \tag{18}
\]
As \(\psi\) is uniformly positive near zero, for small enough \(r_0\) this density remains positive there, and elsewhere it is unchanged. Its mass is still \(\varepsilon/8\). Thus (18) is a legitimate positive mixture component; the other component masses and distributions remain those in (13). The final average equals \(F=F_0+\Delta\) by (17), with \(F(0)=F_0(0)\). Equations (14)–(15) imply
\[
 F(\xi)-F(0)\le E(\xi)\quad(|\xi|\le1),\qquad
 F(\xi)-F(0)=E(\xi)\quad(|\xi|<r_0/2).
\]
Taking \(c=1+F(0)\) and \(h=c-F\) proves (3) with \(r_*=r_0/2\).

Every actual component \(F_{\tau,\beta}\) of the positive mixture is nonnegative and bounded above by \(1/8\) on \(D\), by the choice of \(a\), including the ridge profiles because \(B<1\). Its offsets are bounded by \(1/8\) in absolute value and its slopes pair with \(D\) by at most \(1/8\). In particular \(1\le c\le9/8\), \(h_{\tau,\beta}\ge7/8\) there, and all costs \(c+\beta_v\ge7/8\) and at most \(5/4\). These explicit slack bounds will be used in the graph.

## 4. Uniform super-fast averaging in two variables

It remains to realize the continuous offset distributions by equal-weight layer samples with (4). This is the other essential step. We construct parametrizations of the offset distributions for which the family of triangular max profiles on a two-torus has a single sufficiently summable Fourier envelope.

### 4.1 Offset parametrizations and persistent curved kinks

For the seven unmodified triangular types and also the baseline of the eighth, the offset \(\beta\) is obtained by choosing a uniform point of \(\mathcal R\) and applying \(T_0\) in (7). A uniform point of \(\mathcal R\) can itself be obtained by affine transformation from the unit square \([0,1]^2\).

For the modified type (18), its conditional density after normalization by \(\varepsilon/8\) is \(\psi+(8/\varepsilon)w\). Pull it back through \(T_0\) and the affine map from the unit square. Its density on the square is a smooth strictly positive probability density of the form \(1+\eta\), whose \(C^2\) distance from 1 is as small as desired by (16). The perturbation is supported away from the boundary. This last assertion uses that \(T_0\) and the affine map are fixed smooth diffeomorphisms and the density change is compactly supported inside their image; their Jacobians and the needed derivatives on the compact neighborhood are bounded. There is a smooth transport of the uniform square measure to this perturbed density, \(C^2\)-close to the identity. For a direct construction, let \(p(x,y)=1+\eta(x,y)>0\), \(p_1(x)=\int_0^1p(x,y)dy\); first invert the cumulative distribution of \(p_1\) to map the first coordinate. Conditional on that result \(x\), invert the cumulative of \(p(x,y)/p_1(x)\) in the second coordinate. All maps are smooth up to the closed square, as the denominators in the implicit differentiation are uniformly positive. The first and second implicit derivatives give convergence in \(C^2\) to the identity as \(\|p-1\|_{C^2}\to0\). (For example the second conditional derivatives involve at most second partial derivatives of the integrated density and the uniformly positive first derivative in the inversion coordinate.) This is the standard triangular conditional-distribution transform, here with its smallness justified directly. Compose it with the affine map and \(T_0\), obtaining a perturbed offset map \(T_1\). Expressed on the original rotated square it is a \(C^2\)-small perturbation of (7), and it is smooth (of all orders for this fixed choice).

We verify the key geometry for BOTH offset maps. The three possible internal kink equations for \(P(\zeta-\beta)\) are
\[
       \beta_1=\zeta_1,\qquad
       \beta_2=\zeta_2,\qquad
       \beta_1-\beta_2=\zeta_1-\zeta_2 . \tag{19}
\]
They are subsequently restricted to the portion where the tied branches are maximal. For the map (7), their full preimages in \(\mathcal R\) are level sets of
\[
 x+\gamma y^2,\qquad y-\gamma x^2,\qquad
       x-y+\gamma(x^2+y^2).
 \tag{20}
\]
On the fixed bounded neighborhood, for sufficiently small \(\gamma>0\), each gradient is uniformly separated from zero, with the first gradient close to \((1,0)\), the second to \((0,1)\), the third to \((1,-1)\). On a unit tangent vector to the respective level set, the first Hessian is bounded uniformly below by a positive multiple of \(\gamma\) (the tangent is close to vertical and the \(yy\) derivative \(2\gamma\)), the second uniformly above by a negative multiple of \(\gamma\) (the tangent is close to horizontal and the \(xx\) derivative \(-2\gamma\)), and the third is exactly \(2\gamma I\). The implicit-curve curvature formula therefore gives a uniform nonzero lower bound for the absolute curvature of every such level curve, with a fixed sign within each family. All these strict properties persist under sufficiently small \(C^2\) perturbation, so hold for \(T_1\) as well by taking \(r_0\) sufficiently small.

These curves have uniformly bounded total length and a uniformly bounded number of connected arcs in the square. Here are details to avoid relying on arbitrary complexity of smooth level sets. For each family a fixed coordinate direction has gradient component bounded away from zero (for the third, take the \(x\) direction). Thus the level set is locally a graph over the complementary coordinate with uniformly bounded slope, and intersects each line of that coordinate in at most one point within the convex rectangle, by strict monotonicity in the first direction. For any straight edge of the rectangle, a point where the derivative of the level function along the edge direction is zero has that edge direction tangent to its level curve. At every such stationary point the second derivative along the edge is uniformly strictly of the same sign, by the Hessian property above. Therefore the one-variable derivative along a straight edge has at most one zero in its interior: two simple zeros crossing in the same direction would require an intervening opposite crossing (or a nonsimple zero), neither of which is possible. The restriction of the level function to each edge consequently crosses a given value at most twice, apart from endpoint conventions. Combined with the graph property, this bounds the number of curve components (no closed level component can occur), and total length is bounded by the horizontal graph range times its uniform slope factor. Equivalently one can use the fixed curvature sign and graph derivative. Along a level curve of one of (19), the remaining independent offset coordinate is strictly monotone on each connected arc, because the offset map is a diffeomorphism and its Jacobian is nonzero. Thus restricting to the active part of a tie (requiring the third branch not larger) cuts at most once on each arc. This proves the stated uniform bounds.

We now fold the coordinate torus \(\mathbb T^2=(\mathbb R/\mathbb Z)^2\) onto the unit square by the separate tent maps
\[
       s(z)=2z\quad(0\le z\le1/2),\qquad
       s(z)=2(1-z)\quad(1/2\le z\le1).
\]
They push uniform circular measure to uniform interval measure. On each of the four fold squares the map is affine invertible (up to its edges). Following it by the affine map to \(\mathcal R\) and \(T_0\), or by the perturbed transport and the corresponding offset map, produces a continuous periodic parameter map \(\beta(z)\) for the exact required offset distribution. On each fold square, all nontrivial internal kink curves of (19) retain uniformly nonzero curvature by the affine change of coordinates, with bounded lengths, number of arcs and smooth derivatives. The fold lines themselves are straight coordinate lines and will be treated separately.

Thus for every \(\xi\in D\) and every triangular type \(O\) (modified or not), the periodic function
\[
             z\longmapsto aP(O\xi-\beta(z))
 \tag{21}
\]
is continuous, piecewise smooth, with uniformly bounded smooth derivatives up to any fixed order within its branches for these fixed maps, and with the explicitly controlled kink arcs just proved. We need derivatives only up to three in the following estimate. The parameter \(\xi\) affects the levels but not these bounds.

### 4.2 A uniform Fourier envelope

For clarity we prove the complete estimate needed from this geometry. Let \(G_\xi\) denote any of the functions (21), and write \(\widehat G_\xi(k)=\int_{\mathbb T^2} G_\xi(z)e^{-2\pi i k\cdot z}dz\) for \(k\in\mathbb Z^2\). There is \(C<\infty\), independent of \(\xi\), with
\[
 |\widehat G_\xi(k)|\le
 C|k|^{-2}\left[|k|^{-1/2}
                 +\frac1{1+|k_1|}+\frac1{1+|k_2|}\right],
                    \qquad k\ne0. \tag{22}
\]

To prove it, the distributional Laplacian of \(G_\xi\) consists of its classical, bounded, piecewise smooth interior Laplacian, and measures on all interfaces whose densities are the jumps of the normal derivative. This follows by integration by parts on its branch regions: continuity removes any derivative-of-delta term, and endpoints or corners have length zero and create no extra point measure. Regions are cut by the controlled finite graph arcs and fold segments, so this integration by parts is valid for their piecewise smooth boundaries (at a tangency the contribution can equivalently be obtained by restricting away from the finitely many junctions and taking a limit). The interior classical Laplacian, extended branchwise, has a uniform bounded-variation norm on the torus: its branch derivatives through order three are uniformly bounded, and the total length of its jump interfaces is uniformly bounded. Its Fourier coefficient is \(O(|k|^{-1})\), by integration by parts in a coordinate with \(|k_i|\ge |k|/\sqrt2\).

On a curved internal kink arc, the jump measure density relative to arclength is a bounded function of the smooth branch gradients, with uniformly bounded first derivative along that arc (use the smooth offset map and its bounded second derivatives). Its total variation and absolute value are uniformly bounded because arc lengths and counts are uniform. The Fourier integral of such a measure along a curve of uniformly nonzero curvature has a bound \(C|k|^{-1/2}\). Here the elementary one-dimensional oscillatory argument is as follows. Parameterize by arclength \(\gamma(s)\), and consider phase \(\widehat k\cdot\gamma(s)\), \(\widehat k=k/|k|\). Its first derivative is the dot product with the tangent, and its second derivative is the signed curvature times the dot product with the unit normal. Partition into subarcs on which either the absolute tangent dot product is at least \(1/2\), or it is at most (say) \(3/4\) and the absolute second derivative is bounded below by a positive constant. A bounded number of such intervals is sufficient: the tangent angle is monotone (the curvature has fixed sign), and its total variation is uniformly bounded by the curvature upper bound and length. In the first case elementary integration by parts, with bounded amplitude variation and phase second derivative, gives \(O(|k|^{-1})\). In the second case the standard van der Corput second-derivative estimate gives \(O(|k|^{-1/2})\), also with amplitude of bounded variation by integration by parts against its Stieltjes measure. All constants are uniform. Summing over the uniformly bounded number of arcs proves the curved contribution.

On a fold segment the measure lies on a horizontal or vertical straight line. Its jump-density function along that line has bounded variation uniformly: away from the finitely many intersections with internal branch boundaries it is a smooth bounded function with bounded derivative. The number of intersections is uniformly bounded by the straight-edge argument in Section 4.1; corners and branch switches contribute only bounded jumps. Ordinary one-dimensional integration by parts for a BV function on an interval (including endpoint contributions) therefore bounds its Fourier integral by \(C/(1+|k_\parallel|)\), where \(k_\parallel\) is \(k_1\) or \(k_2\) according to the line's tangent direction. This bound includes the perpendicular-frequency case \(k_\parallel=0\). Summing all fold contributions and the preceding terms, and dividing by \(4\pi^2|k|^2\) using \(\widehat{\Delta G}(k)=-4\pi^2|k|^2\widehat G(k)\), proves (22).

Let \(M_k\) denote the right-hand envelope in (22). Its crucial property is
\[
      \sum_{k\in\mathbb Z^2\setminus\{0\}}
          M_k(1+\log_+(1/M_k)) <\infty .
 \tag{23}
\]
For verification, on a dyadic shell \(R\le |k|<2R\) the first term in (22) sums to \(O(R^{-1/2})\), as there are \(O(R^2)\) lattice frequencies. The fold term with denominator \(1+|k_1|\) sums to at most \(C R^{-2}\,(CR)\sum_{|k_1|\le2R}(1+|k_1|)^{-1}=O((\log R)/R)\); similarly for the other coordinate. The envelope itself is bounded below on the shell by a positive fixed multiple of \(R^{-5/2}\) (the first term), hence its logarithmic factor is \(O(1+\log R)\). All resulting shell series converge. This proves (23), including near-coordinate directions rather than just generic frequencies.

For each one-dimensional ridge type, its conditional density from (12) is strictly positive smooth on its closed interval. Parameterize it by the inverse scalar CDF composed with the one-dimensional tent fold. The inverse is smooth up to the endpoints by strict positivity. The family \(a|\ell\cdot\xi-z(s)|\), \(s\in\mathbb T\), is continuous piecewise smooth with uniformly bounded variation of its first derivative: the fold gives finitely many fixed derivative jumps and each absolute-value kink crosses the strictly monotone inverse at most once per half circle. The ordinary two-integration-by-parts BV estimate gives a uniform envelope \(C/k^2\) for nonzero Fourier coefficients, satisfying (23) in one dimension. The zero profile is constant and needs no averaging.

### 4.3 A generic Kronecker orbit gives uniform interval bounds

The following elementary small-divisor statement applies in either dimension \(d=1\) or \(d=2\). Suppose a continuous periodic function family has a common Fourier envelope \(M_k\ge0\) on its nonzero coefficients satisfying (23). There exists a vector \(\alpha\in\mathbb T^d\) such that
\[
       \sum_{k\ne0}\frac{M_k}{\operatorname{dist}(k\cdot\alpha,\mathbb Z)}
                      <\infty . \tag{24}
\]
Terms with \(M_k=0\) may be omitted. Indeed choose \(\alpha\) Haar-uniform on the torus. For every fixed nonzero integer vector \(k\), \(k\cdot\alpha\bmod1\) is uniform on the circle. Its distance \(d_k\) to an integer has density two on \((0,1/2)\). For small \(M_k\), we have
\[
 \Pr(M_k/d_k>1)\le 2M_k,\qquad
 \mathbb E[(M_k/d_k)\mathbf1_{\{M_k/d_k\le1\}}]
       \le C M_k\log(1/M_k).
\]
The finitely many \(M_k\) which are not small do not matter. The first summable estimate and Borel–Cantelli imply only finitely many of the ratios exceed one almost surely. The second summable estimate implies the sum of truncated ratios is almost surely finite, by monotone convergence of expectations. Every denominator is nonzero almost surely, by countability. This proves (24), without any independence assumption across frequencies.

For such an \(\alpha\), use the sequence \(z_j=j\alpha\) on that torus, \(j\in\mathbb Z\). The Fourier expansion of each family member is absolutely and uniformly convergent since \(\sum M_k<\infty\) (the limit equals the continuous function by uniqueness of Fourier coefficients). Termwise summation of the nonzero geometric progressions gives, for every member \(\varphi\) and every integer interval \(m<n\),
\[
 \left|\sum_{j=m}^{n-1}\left(\varphi(j\alpha)-\int_{\mathbb T^d}\varphi\right)\right|
 \le C\sum_{k\ne0}M_k/d_k .
 \tag{25}
\]
Here \(|\sum_{j=m}^{n-1}e^{2\pi i j k\cdot\alpha}|
 \le 2/|1-e^{2\pi i k\cdot\alpha}|\le 1/(2d_k)\).
Thus the bound is uniform over both the family parameter and all translated intervals. It is a genuinely bounded discrepancy, not a logarithmic one. Apply this to each of the finitely many triangular and ridge types, using (22)–(23) and the one-dimensional envelope, respectively. The integral of the parameterized profile equals its intended conditional offset average by construction.

### 4.4 Interleave the finitely many types

Let the positive component masses be \(p_\tau\), summing to one (omit any zero-mass type). There is a bi-infinite type sequence such that the number of occurrences of each type in any integer interval of length \(N\) is \(N p_\tau+O(1)\), with a uniform constant because the number of types is finite. One construction on the positive half is to merge in increasing time order the events \(j/p_\tau\), \(j=1,2,\ldots\), for each type, breaking exact ties arbitrarily. At any prefix ending at time \(s\), the number of each type differs from \(s p_\tau\) by at most a fixed constant (including a possible last tied event), and the total differs from \(s\) by at most a constant depending on the number of types. Hence every prefix count differs from its requested proportion by a fixed constant. Use a reflected construction for the negative half and anchor at zero. Subtracting prefixes gives the uniform interval conclusion.

In the occurrence order of each type, use the successive samples of its bi-infinite Kronecker sequence (25) to choose its offsets. Occurrences of a fixed type within any contiguous interval of layer indices correspond to a contiguous interval of its occurrence indices. Thus its conditional offset sum differs from its count times its conditional expectation by a bounded amount, uniformly in \(\xi\in D\). Its count discrepancy adds another bounded amount because the profiles are uniformly bounded on \(D\). Summing over finitely many types proves (4) for \(F_j\), and hence also for \(h_j=c-F_j\).

This completes the analytic construction. In particular the convex profile is approximated by equal-weight discrete layer samples with bounded translated-interval discrepancy; positive weights were not silently used as variable layer spacings.

## 5. A uniform chart graph with an exact additive cone

We now give the metric implementation, explicitly including integer displacement rounding and nonmonotone paths.

Let the horizontal vertex lattice be \(a\mathbb Z^2\) and vertical levels the integers. The chart has vertices \((x,j)\). Inside each level, connect horizontal nearest coordinate neighbors of step \(a\) by undirected edges of length \(2a\). Thus horizontal motion at any level has cost \(2\|w\|_1\). In layer \(j\) between levels \(j,j+1\), the chosen profile \(h_j(\xi)=\min_{v\in V_j}(c+\beta_{j,v}-v\cdot\xi)\) supplies an undirected edge
\[
        (x,j)\longleftrightarrow(x+v,j+1)
            \quad\text{of length }c_{j,v}=c+\beta_{j,v}
                    \qquad(v\in V_j).
 \tag{26}
\]
Every step is in the same horizontal lattice. The chart is connected and its degree bounded uniformly (there are finitely many profile types and bounded size of each step set). Edge lengths lie between the fixed positive minimum of \(2a\) and \(7/8\), and the fixed maximum of \(2a\) and \(5/4\), respectively. The Euclidean vertex positions form a separated coarse net in \(\mathbb R^3\).

### 5.1 Lower bound for arbitrary chart paths

For \(\xi\in D\), define level sums \(H_0(\xi)=0\) and \(H_{j+1}(\xi)-H_j(\xi)=h_j(\xi)\) for all integers. The real-valued function
\[
               P_\xi(x,j)=\xi\cdot x+H_j(\xi)
\]
on vertices is 1-Lipschitz for the chart edge metric. For horizontal edges this follows from \(|\xi_i|\le2\). For an upward edge in (26), the increment is \(\xi\cdot v+h_j(\xi)\le c_{j,v}\) by the definition of the minimum. It is also nonnegative: \(h_j\ge7/8\), \(|\xi\cdot v|\le1/8\). Therefore its absolute value is bounded by the edge length, including when the edge is traversed backwards. This establishes the Lipschitz bound for arbitrary paths, with no assumption that shortest graph paths are monotone in height.

For a pair \((x,m),(y,n)\) with \(n\ge m\), let \(w=y-x\), \(N=n-m\). For every \(|\xi|\le1\), (4) and (3) imply
\[
 d_\Gamma((x,m),(y,n))
 \ge \xi\cdot w+\sum_{j=m}^{n-1}h_j(\xi)
 \ge \xi\cdot w+N\sqrt{1-|\xi|^2}-C_0. \tag{27}
\]
For \(N=0\), the sum is zero and the estimate still holds. Maximizing over the Euclidean unit disk gives \(\sqrt{|w|^2+N^2}\) by Cauchy–Schwarz with the appropriate equality vector. Reversing endpoints covers \(n<m\). Thus every chart distance is bounded BELOW by its Euclidean distance minus a fixed constant. This global lower bound will prevent cross-chart shortcuts.

### 5.2 Upper bound on an open vertical cone

Assume \(N>0\). Consider the following finite linear optimization problem, a fractional version of a path with one upward edge in each layer and a horizontal correction:
\[
 \min\left\{\sum_{j=m}^{n-1}\sum_{v\in V_j} s_{j,v}c_{j,v}
                    +2\|r\|_1:
   s_{j,v}\ge0,\quad \sum_v s_{j,v}=1,\quad
   \sum_{j,v}s_{j,v}v+r=w\right\}. \tag{28}
\]
Write \(r=r^+-r^-\) with nonnegative coordinate slack variables. This is a feasible finite linear program with bounded optimum (all costs positive, layer simplices compact and the slack cost coercive); optimal slack can always be taken without simultaneous positive and negative parts of a coordinate. The standard linear-program dual is
\[
        \max_{\xi\in D}\left[\xi\cdot w+
                              \sum_{j=m}^{n-1}h_j(\xi)\right].
 \tag{29}
\]
Indeed the slack variables impose \(|\xi_i|\le2\), and each simplex has a dual variable bounded above by \(\min_v(c_{j,v}-\xi\cdot v)\). Strong duality of finite linear programming gives equality.

If \(\xi_* = w/\sqrt{|w|^2+N^2}\) satisfies \(|\xi_*|<r_*\), then in a neighborhood of \(\xi_*\) the mean profile equals \(\sqrt{1-|\xi|^2}\). Consequently the concave function \(\xi\cdot w+N h(\xi)\) has derivative zero at the interior point \(\xi_*\), so its global maximum over \(D\) occurs there. Its value is exactly \(\sqrt{|w|^2+N^2}\). Equation (4) therefore bounds (29), and hence (28), by that Euclidean distance plus \(C_0\).

It remains to turn the fractional allocation into an actual path with a bounded cost increment. In the slack-linearized program (28) there are \(N\) simplex equations and 2 displacement equations. A basic feasible optimal solution has at most \(N+2\) positive variables (this is the usual rank bound; a basic optimum exists in this feasible standard form, with no line because all variables nonnegative and a finite minimum). Every layer has at least one positive variable, so there are at most TWO layers with more than one positive choice, regardless of \(N\) (positive slack variables can only reduce this count). Round each of these layers to any one of its positive choices, leaving all other layers unchanged. The total vertical-edge cost changes by at most a fixed constant, since only two layers with uniformly bounded costs are changed. The horizontal displacement changes by at most a fixed amount depending on the finite step bound. The residual displacement \(w-\sum v_j\) is now an actual vector of \(a\mathbb Z^2\), and its horizontal cost \(2\|w-\sum v_j\|_1\) exceeds the previously charged slack cost by at most another fixed amount. Traverse the selected upward edge for each consecutive layer, and at the final level make this horizontal correction. Their combined cost is at most (28) plus a fixed constant. This constructs a genuine chart path and proves
\[
 d_\Gamma((x,m),(y,n))
       \le \sqrt{|w|^2+N^2}+C_1
 \quad\text{if }N>0,\quad
   |w|/\sqrt{|w|^2+N^2}<r_* .
 \tag{30}
\]
Reversing endpoints gives the opposite cone. The cone opening is fixed and positive. No growing number of edges at a vertex, growing Euclidean step reach, or subdivision into arbitrarily short edges was used.

## 6. Glue finitely many rotated charts

Choose finitely many rotations of this entire chart so their vertical axes' double cones of strictly smaller opening than in (30) cover all nonzero Euclidean directions. This is possible by compactness of the unit sphere: for example, take a finite sufficiently fine spherical net and choose the axis in each net direction. The smaller opening leaves a fixed angular margin to the boundary of the cone in (30).

Take the disjoint union of these finitely many chart vertex graphs, mapping each copy to \(\mathbb R^3\) by its rotated lattice positions. Fix \(R\) sufficiently large that every point of \(\mathbb R^3\) is within \(R\) of a vertex of each chart; such a fixed covering radius exists for the rectangular lattice. Between every pair of vertices in different charts whose Euclidean images are within \(R\), put an undirected cross edge of a common length \(M\ge R+C_0+1\) (increase \(C_0\) if desired to a common chart lower-bound constant). There are only uniformly many such nearby vertices, because each individual lattice is separated and the number of chart copies is finite. Thus the union graph remains uniformly bounded degree and with strictly positive lower and finite upper edge-length bounds. It is connected since each chart is connected and every vertex can transfer to another chart within the fixed radius.

Consider any path in the combined graph. Split it into within-chart portions and cross edges. Each within-chart portion has length at least the Euclidean distance between its endpoints minus \(C_0\), by the established lower bound (27). Each cross edge has length at least its Euclidean endpoint distance plus \(C_0\). If there are \(l\) cross edges, there are at most \(l+1\) within-chart portions, including possibly empty ones. Adding all inequalities and using the Euclidean triangle inequality yields path length at least the Euclidean distance of the original endpoints minus \(C_0\). Taking the infimum proves the lower bound in (1) even for paths with arbitrarily many chart switches.

For the upper bound, given two vertices with a sufficiently large Euclidean separation, select a rotated chart whose smaller cone contains the direction of their Euclidean displacement. Transfer each endpoint to a vertex of this chart within distance \(R\), with at most one cross edge at each end (no transfer needed if already there). The displacement between the two transferred vertices differs from the original one by at most \(2R\), so for all sufficiently large original separations its direction remains in the chart cone of (30) by the fixed angular margin. Its chart distance is thus at most its own Euclidean separation plus \(C_1\). Including the at most two cross edges proves the desired upper bound with another uniform additive constant.

The bounded-separation pairs are also controlled uniformly: transfer to one fixed chart, and its two transferred vertices then differ by a bounded vertical level count and bounded horizontal coordinates in that chart. Traverse any upward or downward edge for the required number of levels (at most a fixed number), accumulating only a bounded horizontal displacement, and correct the bounded residual distance by horizontal lattice edges. This has uniformly bounded cost. It covers all remaining pairs.

Therefore the combined uniform graph satisfies (1). Its image is coarsely dense because every one of its chart images is a lattice net. The standard characterization of finite Gromov–Hausdorff distance by a coarsely onto correspondence with bounded additive distortion now gives the stated conclusion. If one includes the open edges in the metric graph rather than just vertices, every point is within a bounded edge length of a vertex, so the same finite-distance conclusion follows.

## 7. Scope, source, and antecedents

[1] Dmitri Burago and Sergei Ivanov, *Uniform approximation of metrics by graphs*, Proc. Amer. Math. Soc. **143** (2015), 1241–1256, DOI 10.1090/S0002-9939-2014-12299-4; arXiv:1210.2435v2, https://arxiv.org/html/1210.2435v2 . Their original Problem in the Introduction is to characterize complete Riemannian/Finsler spaces admitting a uniform graph approximation. They explicitly say they cannot prove this for Euclidean three-space, while Theorem 1 solves the plane. Their dual layer profile average, Lemma 3.5, rhombus/tent construction, Lemmas 3.6–3.7, and the one-dimensional Fourier bounded-discrepancy lemma 4.1 are essential antecedents and are not claimed here. Their Section 2 also asks about super-fast approximation of multivariable integrals. The present new steps are the two-dimensional positive profile realization (including an exact local correction), the controlled curved-kink Fourier envelope and generic-orbit summation, and the finite graph assignment rounding and calibration in three dimensions.

[2] Dmitri Burago, Dong Chen, Jinpeng Lu and Hongda Qiu, *Some open problems of geometric origin*, Groups Geom. Dyn. **20** (2026), 1245–1270, DOI 10.4171/GGD/1020, Section 3, actual open question (1), primary source https://ems.press/content/serial-article-files/54803 . It repeats literally the question whether \(\mathbb R^3\) is approximable by a uniform graph, including its precise definition; other questions there (all bounded-geometry manifolds, spheres, etc.) are not answered here.

We use only standard background tools in addition to the credited graph mechanism: distributional differentiation of piecewise linear functions, finite-dimensional convex geometry and linear-programming duality, the inverse and implicit function theorems, one-dimensional van der Corput oscillatory integral estimates, Fourier uniqueness and elementary Haar/Borel–Cantelli arguments. They are not asserted to be novel. We do not assert that arbitrary two-dimensional Lipschitz families admit bounded interval discrepancy: the curved-kink and straight-fold geometry is essential to the explicit summable envelope (22).

A recent related computational-geometry work, Zixi Cai, Kuowen Chen, Shengquan Du, Arnold Filtser, Seth Pettie and Daniel Skora, *The Squishy Grid Problem*, SoCG 2026, DOI 10.4230/LIPIcs.SoCG.2026.27, https://drops.dagstuhl.de/storage/00lipics/lipics-vol367-socg2026/html/LIPIcs.SoCG.2026.27/LIPIcs.SoCG.2026.27.html , explicitly studies the fixed planar nearest-neighbor integer grid and proves multiplicative convergence; its Section 1.1 credits Burago–Ivanov's different, nonplanar weighted graph with a bounded additive error in dimension two. The fixed-topology planar question and randomized first-passage problem there are not covered by the present construction, which imposes only uniformly bounded degrees and edge lengths as in [1]–[2]. The stated result concerns only three-dimensional Euclidean space; it does not identify the full class of uniformly graph-approximable metric spaces.
