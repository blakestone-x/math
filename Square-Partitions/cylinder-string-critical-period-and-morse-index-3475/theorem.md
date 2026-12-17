# The exact longitudinal-instability threshold of the toroidal Cylinder String

## Theorem and scope

Let \(T_h=(\mathbb R/\mathbb Z)^2\times(\mathbb R/h\mathbb Z)\), \(h>0\), and use perimeter counting each interface once. Let \(0<x<\sqrt3/2\), and put \(L=\pi/6\), \(s=\sqrt3/2\), \(M=\pi/3-s\), and \(u=x/2+M/4\). In the first two coordinates \((\xi,\eta)\), put the two straight \(A,B\) separators at \(\xi=0,1/2\), each running from \(\eta=-x/2\) to \(x/2\). Between successive separators the upper and lower exterior arcs connect their corresponding endpoints, bowing outward, with circle radius \(1/2\) and length \(L\). Let \(A,B\) be the two bounded-band labels, with \(A\) on \(0<\xi<1/2\), and \(E\) the remaining label. Extend periodically in the third coordinate \(z\). Call this Cylinder String \(C_{x,h}\).

It is an embedded stationary cluster with volume fractions \((u,u,1-2u)\) and perimeter \(h(2x+2\pi/3)\). The arcs bow outward by \((1-s)/2\), so the full width is \(x+1-s<1\). All the chambers have positive volume.

Define \(a_c(x)\) to be the unique root in \(2<a<2\pi\) of
\[
 \sqrt{a^2-4}\tanh\!\left(\frac{\pi\sqrt{a^2-4}}{12}\right)
           +2a\tanh(ax/2)=2\sqrt3 ,
 \qquad h_c(x)=\frac{2\pi}{a_c(x)}>1 .                         \tag{1}
\]
Then:

1. For the real volume-constrained index form on compatible \(H^1\) normal fields, the full Morse index is \(2\#\{n\ge1:n<h/h_c(x)\}\). The bilinear kernel always contains the two horizontal translations, and consists only of them unless \(h/h_c(x)\) is a positive integer, in which case there are exactly two additional null directions. Thus the first nontranslation instability occurs when \(h\) passes \(h_c(x)\).
2. If \(h>h_c(x)\), there are smooth arbitrarily small deformations with the same prescribed volumes and strictly smaller area. If \(h<h_c(x)\), the cluster is an isolated quantitative local minimizer among **all finite-perimeter competitors of the prescribed volumes**: for some \(c,\delta>0\),
\[
 P(\mathcal F)\ \ge\ P(C_{x,h})+
           c\,d(\mathcal F,\mathcal O_{x,h})^2
 \quad\text{if }d(\mathcal F,\mathcal O_{x,h})<\delta .          \tag{2}
\]
Here \(d\) is the volume of label mismatch and \(\mathcal O_{x,h}\) is the translation orbit of this oriented Cylinder String. The constants can be chosen uniformly on compact subsets of \(0<x<s,\ 0<h<h_c(x)\). At critical period no assertion about nonlinear stability is made.
3. In the cubic torus this holds in particular in a whole neighborhood of the equal-volume line's chain–slab candidate crossing \(u_C=(3-\pi/3-s)/4\). Together with the independent Double Slab basin in [B], any global minimizer at such nearby volumes is one of the two model geometries or stays a fixed positive mismatch distance from **both** model families. This does not rule out genuinely distant three-dimensional minimizers or identify the global crossing.

For (3), take a sufficiently small compact interval about \(u_C\) inside the embedded widths. The two trial models are admissible; any global minimizer has area at most each trial's area. Apply (2) and [B] separately to each orientation, relabeling consistently. The Double Slab basins from [B] are uniform there since all chamber widths stay positive. From the area formula, the side favored among just the two families switches at \(u_C\).

## 1. An exact quadratic form, including the vertex terms

Parameterize each reference face by \((s_0,z)\in[0,L_e]\times(\mathbb R/h\mathbb Z)\), where \(\gamma_e(s_0)\) is the unit-speed planar edge, \(n_e\) the exterior normal from a chosen incident label, and \(\tau_e=\gamma_e'\). Choose the signed curvature \(\kappa_e\) so that \(\tau_e'=-\kappa_e n_e\), \(n_e'=\kappa_e\tau_e\). On the exterior faces orient normals from the finite labels to \(E\), so \(\kappa_e=2\); on the separators orient from \(A\) to \(B\), so \(\kappa_e=0\). This realizes the pressure multipliers \(p_A=p_B=2,\ p_E=0\).

A compatible horizontal displacement field on the faces has the form \(W_e=t_e\tau_e+f_en_e\); at each vertex the three incident traces are the same horizontal vector \(d_v(z)\). The normal traces determine \(d_v\) uniquely, since the three normals span the plane with their one signed cycle relation. Conversely that relation is exactly the condition needed on the normal traces. A small such field defines a deformed foam by \(F_e=(\gamma_e+W_e,z)\). At fixed \(z\), separation away from vertices and the three distinct tangent rays at a vertex ensure that every scaled displacement \(\theta W\), \(0\le\theta\le1\), keeps the planar labeled graph embedded with the same incidence. This also follows by using disjoint vertex disks and narrow edge strips: each arc has one local graph in its own cone at a vertex, and stays within its associated strip outside the disks. Thus the labeled chambers and their swept areas are well-defined.

At displacement parameter \(\theta=0\), the area Hessian of one face evaluated at \(W_e\) is
\[
 \int\big((f_{s_0}-\kappa_e t)^2+f_z^2\big)\,ds_0\,dz .
\]
Indeed the tangential and normal components of the planar derivative of the perturbed edge are \(1+\theta(\kappa_e f+t_{s_0})\), \(\theta(f_{s_0}-\kappa_e t)\). The \(z\) derivative contributes the square of the planar determinant of these derivatives with \(\theta(t_z,f_z)\). Expanding the square root proves the displayed formula and first variation \(\int(\kappa_e f+t_{s_0})\). The signed volume transferred to the label with this outward normal is swept out along \(\theta W_e\); its derivative at parameter \(\theta\) is exactly
\[
 \int \big[f+\theta(\kappa_e f^2+f t_{s_0}-t f_{s_0}+\kappa_e t^2)\big]\,ds_0\,dz . \tag{3}
\]
For example, at each \(z\) the instantaneous planar swept area is \(W_e\) paired with the outward rotation of the perturbed planar tangent. Summing this over the boundary edges of the labeled chamber and then over \(z\) gives (3). The junctions add no term: the two endpoints of a moving boundary arc use the same vertex motion. This reasoning also applies to \(C^1\) motions by piecewise smooth boundary integration.

Write \(\mathcal L=P-\sum p_i V_i\). The first variation of \(\mathcal L\) vanishes; after cancellation of the \(\kappa_e f\) terms the vertex contributions are the displacement paired with the sum of three incoming unit rays, which is zero. Subtracting \(\kappa_e\) times the second derivative in (3) gives the Hessian
\[
 Q_e(f,t)=\int (|\nabla f|^2-\kappa_e^2 f^2)\,ds_0\,dz
            -\kappa_e\int [f t]_{0}^{L_e}\,dz .              \tag{4}
\]
Hence the tangential extensions disappear from the interior. At an upper vertex of the separator \(\xi=0\), the outward exterior normals are \(n_A=(-1/2,s)\), \(n_B=(1/2,s)\), with rays into the respective edges \((s,1/2),(-s,1/2)\). Write \(d_v=(d_\xi,d_\eta)\) and \(g=d_v\cdot n_{AB}=-d_\xi\). The two endpoint terms in (4) sum to
\[
 \sqrt3(d_\eta^2-d_\xi^2)
      =\frac{2}{\sqrt3}(f_A^2+f_B^2)-\frac4{\sqrt3}g^2 .
\]
All other vertices follow by the coordinate symmetries, or by repeating the same computation rotated/reflected. The total quadratic form is therefore the sum of exterior strip energies \(\int(|\nabla f|^2-4f^2)+(2/\sqrt3)\int_{\partial}f^2\) and separator energies \(\int|\nabla g|^2-(4/\sqrt3)\int_{\partial}g^2\). Every boundary integral here is over the two end circles of that strip. This is also the continuous bilinear form on compatible \(H^1\) normal fields, by the trace inequality. Smooth compatible fields are dense in the stated \(H^1\) space: truncate the longitudinal modes, and in each finite scalar mode approximate the strip functions smoothly with their endpoints fixed. The linearized volume constraints are the vanishing sums of signed normal integrals at the faces of \(A\) and \(B\).

## 2. Fourier and parity analysis

Decompose into longitudinal Fourier modes of frequency \(a=2\pi n/h\), \(n\ge0\). Each nonzero frequency contributes independent real sine and cosine sectors and automatically satisfies the linearized volume constraints. On each sector the remaining quadratic form in the planar coordinate is (4) with \(a^2 f^2\) or \(a^2 g^2\) added to the integrands. We use three commuting planar reflections:
\[
 X:(\xi,\eta)\mapsto(-\xi,\eta),\quad
 J:(\xi,\eta)\mapsto(1/2-\xi,\eta),\quad
 Y:(\xi,\eta)\mapsto(\xi,-\eta).
\]
Only \(X\) exchanges labels \(A,B\). A normal field transforms by these maps and the associated normal orientations, especially sign reversal on the \(A\)-to-\(B\) separator under \(X\). Each real parity sector \((\varepsilon_X,\varepsilon_J,\varepsilon_Y)\in\{\pm1\}^3\) is orthogonal for both the form and the \(H^1\) inner product. The volume tangent space is invariant, so its zero-frequency fields decompose into volume-tangent sectors.

In a sector all four exterior arcs are determined by one \(f\) on the upper arc of \(A\), with \(s_0=0\) at \(\xi=0\). All separators are determined by \(g\) on \(\xi=0\), on \([-x/2,x/2]\). If \(A_0=f(0)\), the endpoint conditions are
\[
 f(L)=\varepsilon_J A_0,\qquad
 g(x/2)=(1-\varepsilon_X)A_0,\qquad
 g(-x/2)=\varepsilon_Y g(x/2).
\]
The second identity follows from \(n_{AB}=n_A-n_B\) at the upper vertex. In the \(X+\) sector the separator is identically zero since \(X\) fixes it pointwise and reverses its normal convention. The complete form in this sector, with the common squared norm of the sine/cosine (or constant) omitted, is
\[
\begin{split}
 4\left\{\int_0^L [f'^2+(a^2-4)f^2]\,ds_0+
                   \frac2{\sqrt3}(f(0)^2+f(L)^2)\right\}
 +2\left\{\int_{-x/2}^{x/2}[g'^2+a^2 g^2]\,d\eta-
                   \frac4{\sqrt3}(g(-x/2)^2+g(x/2)^2)\right\}.         \tag{5}
\end{split}
\]
At frequency zero the two linearized volume derivatives, up to the positive factor \(h\), are
\[
 (1+\varepsilon_Y)\int f+(1+\varepsilon_J)\int g,\qquad
 \varepsilon_X(1+\varepsilon_Y)\int f-(1+\varepsilon_J)\int g .
\]
These formulas use outward exterior normals and the \(A\)-to-\(B\) separator convention, with the second separator obtained by \(J\).

For any \(a\), at fixed endpoint values the Dirichlet variations have strictly positive form: on the arc this follows from \((\pi/L)^2-4=32>0\), on the separator from its first Dirichlet eigenvalue. Subtracting the respective ordinary differential equation solution leaves exactly this positive zero-endpoint remainder, since the mixed term vanishes by its equation. At \(a=0\) the arc endpoint optimum before boundary terms is \(-4A_0^2/\sqrt3\) for \(J+\) and \(4\sqrt3 A_0^2\) for \(J-\), from cosine and sine across the middle of the arc. Thus including boundary terms the respective quantities per arc are \(0\) and \(16 A_0^2/\sqrt3\). For \(X-\), the separator optimum is constant for \(Y+\) and linear for \(Y-\); its values per separator, including boundary terms, are \(-32A_0^2/\sqrt3\) and \(16 A_0^2/x-32A_0^2/\sqrt3\).

Consequently the entire unconstrained \(a=0\) form is nonnegative in all sectors except \(X-,J+,Y+\), since \(x<s\). In the constrained zero mode, the \(X+,J+,Y+\) sector must have \(\int f=0\), which removes its endpoint null optimizer. The \(X+,J+,Y-\) null is precisely translation in \(\eta\), and the \(X-,J-,Y+\) null is precisely translation in \(\xi\), as is verified by taking \(f=d\cdot n\), \(g=d\cdot n_{AB}\) for the two constant horizontal vectors \(d\). The zero-endpoint remainders have no extra nulls.

For the remaining zero mode \(X-,J+,Y+\), the constraint is \(\int f+\int g=0\). The two endpoint optimizers have integral sum \(A_0(1/\sqrt3+2x)\). For zero-endpoint corrections the capacity of this sum-of-integrals functional in the positive energy of (5) equals
\[
          c_0=\frac{1/\sqrt3-L}{16}+\frac{x^3}{24},
\]
by solving \(-w''-4w=1\) and \(-w''=1\) respectively and dividing by weights 4 and 2. Thus the correction costs at least \(A_0^2(1/\sqrt3+2x)^2/c_0\), while the endpoint optimum is \(-64A_0^2/\sqrt3\). The positive margin is proved by
\[
 (1/\sqrt3+2x)^2-64c_0/\sqrt3
   =-1+\frac{2\pi}{3\sqrt3}
       +\frac{4x}{\sqrt3}+4x^2-\frac{8x^3}{3\sqrt3}>0 .
\]
Here the constant is positive (\(\pi>3,\sqrt3<2\)), and \(x<s\) makes the sum of the quadratic and cubic terms positive. If \(A_0=0\) the plain positive Dirichlet remainder suffices. This settles the zero mode.

For every \(a>0\), all sectors other than \(X-,J+,Y+\) are strictly positive by adding \(a^2\) times the square norm to their unconstrained nonnegative \(a=0\) forms. In the exceptional sector the unique endpoint-optimized value is
\[
 8A_0^2\big[T(a^2-4)+2a\tanh(ax/2)-2\sqrt3\big],                    \tag{6}
\]
where \(T(t)=\sqrt t\,\tanh(L\sqrt t/2)\) for \(t>0\), \(T(0)=0\), and \(T(t)=-\sqrt{-t}\tan(L\sqrt{-t}/2)\) for \(-4\le t<0\). This follows by solving the two equal-endpoint equations; for a strip of length \(l\) with endpoints \(A_0,A_0\), the optimized derivative-plus-mass value is \(2A_0^2\sqrt t\,\tanh(l\sqrt t/2)\) with the indicated continuation. On the separator the endpoints are \(2A_0,2A_0\). The exceptional optimum at \(A_0=1\) strictly increases in \(a\ge0\), since the Dirichlet minimizer at a larger frequency is a valid test at a smaller one and its square norm is nonzero. At \(a=2\) the left side of (1) is \(4\tanh x<4x<2\sqrt3\). At \(a=2\pi\) the first term alone is larger than \(\sqrt{32}(2/3)>2\sqrt3\): its square-root factor is \(>\sqrt{32}\) by \(\pi>3\), and its hyperbolic tangent argument is \(>1\), where \(\tanh1>2/3\) since \(e^2>5\). This proves (1), the strict signs, and uniqueness. One may also see that \(h_c(x)\) strictly increases in \(x\), by comparing the increasing left sides at two different widths.

By the positive Dirichlet remainder, each nonzero frequency strictly below \(a_c(x)\) has exactly one negative direction per sine/cosine in the exceptional sector; the critical frequency has precisely one null direction per sine/cosine. Orthogonality gives the index and kernel as stated, where kernel means bilinear null space, not the zero set of an indefinite quadratic form. At very high \(a\), the positive derivative and mass terms dominate the boundary terms by the trace inequality (for instance, \(\int_0^x(g'^2+a^2g^2)\ge a\tanh(ax/2)(g(0)^2+g(x)^2)\)). Thus there is no accumulation of nonpositive modes. In the strictly stable range the form controls the full \(H^1\) square norm after removal of the two translations and imposition of the two linear volume constraints. For completeness, loss of coercivity at bounded parameters would give normalized fields with \(Q\to0\). Weak \(H^1\) compactness and strong \(L^2\) convergence of interior values and traces would give a null limit, orthogonal to the translations, hence zero. Then the gradient terms could not stay normalized. Rescale separator and longitudinal intervals to fixed domains when parameters vary; coefficients, constraints and the translation fields are continuous, so this also proves uniform coercivity on compact stable parameter sets.

A negative sine or cosine mode is smooth on the strips and compatible at the junctions. Realize it by a horizontal displacement with the stated normal data and any smooth extension of the appropriate junction tangential trace. Smooth volume corrections on interior patches of \(A,E\) and \(B,E\) give exact prescribed masses by the two-dimensional implicit function theorem. They have coefficients \(O(\theta^2)\) for a displacement of size \(\theta\); since the augmented first variation vanishes, the negative quadratic term still gives strict decrease. This proves the claimed actual instability above \(h_c\).

## 3. Strict stability for \(C^1\)-nearby graphs

Here are the chart and Taylor estimates needed before passing to arbitrary BV competitors. Near a vertical junction, a \(C^1\)-nearby network with the same local topology has one displaced junction curve \(v+d_v(z)\) over the \(z\) circle. For each face prescribe the tangential boundary displacement \(d_v(z)\cdot\tau_e(v)\) at each end. Its extension is chosen linearly by summing two disjoint collar extensions of the form
\[
  (\mathcal E\varphi)(r,z)=\chi(r)\int_{\mathbb R}\psi(t)\varphi(z+rt)\,dt ,
\]
where \(r\) is distance from the given endpoint, \(\chi\) is a smooth cutoff equal to one near zero, and \(\psi\) is smooth compactly supported even with integral one. This is bounded \(C^1\to C^1\) by direct differentiation. It is bounded \(H^{1/2}\to H^1\) by Fourier expansion: for a frequency \(a\) the multiplier is \(\chi(r)\widehat\psi(ar)\), and its squared \(H^1\) norm over the collar is \(O(1+|a|)\) by integrating the rapidly decreasing multipliers and their derivatives. The zero frequency uses just the cutoff. The trace map \(H^1([0,L_e]\times S_h^1)\to H^{1/2}(S_h^1)\), at both ends, is the usual strip trace estimate (also follows modewise). Since \(d_v\) is a fixed linear function of the three compatible normal traces, the full displacement satisfies
\[
       \|W\|_{H^1}\le C\|f\|_{H^1},\qquad
       \|W\|_{C^1}\le C\|f\|_{C^1}.
\]
Conversely, any actual sufficiently \(C^1\)-nearby network of this topology admits precisely such a strip chart with \(C^1\)-small data. After fixing the \(t_e\)'s from its junctions, use the oblique tubular coordinates \((s_0,r,z)\mapsto(\gamma_e(s_0)+t_e(s_0,z)\tau_e(s_0)+r n_e(s_0),z)\). The surface is a graph in \(r=f_e(s_0,z)\) by transversality, including at the endpoint since the tangential coordinates there have been matched exactly. The fixed-strip coordinates agree on overlaps as graphs of the same surface.

The exact swept-volume expression (3) and the smooth area integrand give the Taylor bound
\[
 \big|\mathcal L(\mathcal F)-\mathcal L(C)-Q(f)/2\big|
             \le C\|W\|_{C^1}\|W\|_{H^1}^2 .                         \tag{7}
\]
For area this is the pointwise integral remainder of a smooth function of the two first derivatives of the displacement in a fixed strip, where the area Jacobian is bounded away from zero. The volume difference is precisely linear plus quadratic because the motion is horizontal. Also
\[
      d(\mathcal F,C)\le C\|W\|_{L^1}.
\]
Indeed any point with a different label belongs to one of the planar swept regions in its \(z\) slice, with area bounded by the integral of the absolute planar sweep Jacobian in that strip. It is bounded by a constant times \(|W|\) when the graph is \(C^1\)-small.

Translate a nearby network horizontally so that \(f\) is \(L^2\)-orthogonal to both translation normal fields. This can be done with small translation: the differential of the two vanishing-moment equations at the reference is minus the positive definite Gram matrix of the two translation fields. In the small charts it remains uniformly close to that matrix, by the tubular-coordinate implicit function and the linear junction extension. Thus the zero is found in a small ball by the elementary inverse or contraction theorem. Precisely, solving for \(f\) along a horizontal translation preserves the graph by transversality; at the reference the derivative of the compensated tangential coordinate projects to zero on \(n_e\), so the derivative of the moment is the claimed Gram matrix. The third-coordinate translations leave the reference unchanged.

For prescribed exact volumes, (3) makes the linear volume errors of \(f\) at most \(C\|W\|_{H^1}^2\). Subtract a finite linear combination of two fixed smooth interior bump directions of size \(O(\|f\|_{H^1}^2)\) to project onto the linear tangent space; use an \(A,E\) and a \(B,E\) patch, whose two volume responses are independent. Translation-orthogonalize these two directions first, which does not change their linear volume response. The bilinear form is continuous in \(H^1\), so the coercivity from §2 and (7) now give \(P(\mathcal F)-P(C)\ge c_1\|f\|_{H^1}^2\) for sufficiently small charts and exact volumes. In particular this bounds the difference from below by a positive multiple of \(d(\mathcal F,\mathcal O)^2\). All chart and Taylor estimates are uniform on compact stable parameter sets.

## 4. Selection and the arbitrary finite-perimeter basin

First construct bounded-divergence fields \(p_i^{\,0}\) (not the scalar pressure multipliers) with \(|p_i^{\,0}-p_j^{\,0}|\le1\) everywhere and \(p_i^{\,0}-p_j^{\,0}=n_{ij}\) on every reference interface. At each junction the three oriented normals sum to zero, so choose the unique zero-sum triple of vectors with these differences. Along an edge rotate the triples from its two ends to match the current face normal, and interpolate the rotated triples. Both triples at every edge point are in the closed convex set \(\{(p_i):|p_i-p_j|\le 1,\ \sum p_i=0\}\) and have the required difference. The boundary data match at each junction and are globally Lipschitz there by the positive incidence angles and the compact separated graph. Extend each component by the scalar Lipschitz extension theorem and project the product field onto this closed convex set; projection is 1-Lipschitz and does not change the boundary data. Extend constantly in \(z\). Gauss–Green through all three reduced boundaries now gives \(P(\mathcal G)\ge\sum_i\int_{G_i}\operatorname{div}p_i^{\,0}\), with equality at \(C\). Comparing also to translates yields
\[
                 P(\mathcal G)\ge P(C)-\Lambda d(\mathcal G,\mathcal O) .       \tag{8}
\]
The Lipschitz bound is uniform on compact parameter sets away from width degeneracy.

Suppose (2) fails, for fixed stable parameters or on a compact stable parameter set. There are competitors \(\mathcal E_j\) of the corresponding exact volumes with \(r_j=d(\mathcal E_j,\mathcal O_j)>0,\ r_j\to0\), and
\(P(\mathcal E_j)\le P(C_j)+o(r_j^2)\). Use a fixed \(\lambda>\Lambda\), and take an exact-volume minimizer of
\[
             P(\mathcal G)+\lambda\big|d(\mathcal G,\mathcal O_j)-r_j\big| .
\]
It exists by BV compactness and continuity of orbit distance. Denote it by \(\mathcal G_j\). By (8) and comparison to \(\mathcal E_j\), if \(D_j=d(\mathcal G_j,\mathcal O_j)\), then
\[
    -\Lambda D_j+\lambda|D_j-r_j|\le o(r_j^2).
\]
Consequently \(c_2 r_j\le D_j\le C_2 r_j\) for large \(j\), with fixed positive constants, and \(P(\mathcal G_j)\le P(C_j)+o(r_j^2)\). Translate \(\mathcal G_j\) to realize its nearest orbit representative relative to the fixed origin of \(C_j\). Along a compact subsequence assume the parameters converge. If \(h\) varies, identify all axial circles with a fixed circle by a constant factor in that coordinate, or equivalently use the periodic lifts as explained below.

The selected clusters are uniformly local \((\Lambda',r_0)\)-perimeter quasiminimizers in their flat metrics. Here is the volume-fixing justification without any regularity assumption on the selected clusters. Choose two mutually separated pairs of smooth supports, each pair containing an interior \(A,E\) patch and an interior \(B,E\) patch of the limiting graph. Their smooth bump flows have an invertible two-volume derivative at the limit. The volume responses for the selected clusters converge to these derivatives by \(L^1\) convergence and the smooth volume Jacobian of the flows; second derivatives are uniformly bounded. Choose \(r_0\) so small that a competing ball of radius \(<r_0\) misses one whole pair (with a buffer), and its possible volume errors are within the uniform inverse-function radius. Repair the comparator outside the ball by those flows with coefficients bounded by a constant times its \(L^1\) difference from \(\mathcal G_j\). Their perimeter cost and additional \(L^1\) difference are controlled by the same quantity: the comparison agrees with \(\mathcal G_j\) on the supports and slightly larger neighborhoods, the flow is \(C^1\)-close with speed controlled by its coefficients, and the selected perimeters are uniformly bounded. The BV \(L^1\) estimate follows, for example, by smoothing local indicators and integrating the derivative under the smooth flow, then passing to \(L^1\). Orbit distance is 1-Lipschitz in mismatch, so the minimizing inequality for the penalized functional gives the required local quasiminimum estimate with fixed constants. The limiting reference is itself a local quasiminimizer by passing to the limit, or directly by (8) with the same calibration at the fixed reference.

For clarity, local improved convergence in this step applies to the periodic lifts, not by asserting a global Euclidean theorem for compact quotients. Each sufficiently small Euclidean ball in a lift projects isometrically and admits exactly the comparisons just established. The lifted clusters converge locally in \(L^1\) to the smooth limiting lifted product, even if their periods \(h_j\to h\) vary: on any fixed bounded region the mismatch from the lift of \(C_j\) tends to zero by summing over a uniformly bounded number of period cells, and the reference indicators converge locally. Thus [LM, (3.1), Theorems 3.1–3.2] apply literally. Away from the junctions they give single normal graphs converging in \(C^1\); near each junction they give local \(Y\) charts and convergence of the labeled boundary and the singular curves. More explicitly, the uniform \(C^{1,\alpha}\) bounds of the charts and their inverses give \(C^1\)-convergent subsequences on smaller charts. Their limits parameterize the corresponding reference \(Y\) sheets by the labeled Hausdorff convergence. In the local flat charts each perturbed junction therefore projects diffeomorphically to \(z\), and each face to its reference strip's local oblique coordinates, up to the junction. On overlapping charts those graphs are unique. Finitely many charts cover a period cell with buffer, and convergence of the full boundary excludes unmatched sheets or satellite components. They give the single periodic junction graphs and strip graphs used in §3, with data tending to zero in \(C^1\) relative to \(C_j\). The Euclidean local argument applies with no need for compact support of the periodic lifts.

Apply §3 to \(\mathcal G_j\), giving \(P(\mathcal G_j)\ge P(C_j)+c_3 D_j^2\). This contradicts the penalized comparison and the lower bound \(D_j\ge c_2r_j\). The proof includes nearby finite-perimeter competitors with arbitrary topology initially, and proves (2).

## Literature and boundary of this result

- [C] M. Carrión Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), §§2.1–2.2. They introduce the Cylinder String over a symmetric chain and numerically map phase candidates. Their full cubic Double Bubble phase picture is not asserted by (1)–(2).
- [BM] K. Brakke and F. Morgan, [Instabilities of cylindrical bubble clusters](https://www.kenbrakke.com/papers/downloads/clusters.pdf), especially §§8–10. They compute instability thresholds for Euclidean examples, including the one-separator two-bubble cluster between end plates, and describe the general reduction to junction quadratic forms. The closed axial circle, two-separator toroidal cross-section, full parity/volume check, and arbitrary-BV conclusion here are distinct. No priority claim is made.
- [LM] G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters, II. The three-dimensional case](https://arxiv.org/pdf/1505.06709v1), §§2–3. Only the local Euclidean results for period lifts are used.
- [B] [The Double Slab persists across all scalar slab ties on the cubic three-torus](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), §§1–4. Its explicit slab basin and invariant branch comparison are independent of the result proved here (theorem SHA-256 `dc43933be5f18dbd82891985a5bef50595b327601c2ae712ba07ded9e841974b`).

Primary literature checked December 17, 2026. The remaining cubic problem is global: rule out or find a competitor separated from both local wells. The simple coarea/Minkowski relaxation that records only the three slice volumes cannot decide it. Indeed prescribe slice volumes \((w,w,1-2w)\) with \(w(z)=u_C+\epsilon\cos(2\pi z)\), so their averages are the target volumes. The planar trial chain and bands give a slice profile at most \(3+\min(0,4\epsilon\cos(2\pi z))\). In the relaxation that adds the squared slice-volume speed under the square root, that speed is \(O(\epsilon)\) and costs only \(O(\epsilon^2)\), while the planar-envelope term drops by \(4\epsilon/\pi\). The relaxed infimum is thus strictly below 3 for small positive \(\epsilon\). This does not construct an actual nonslab competitor or rule out stronger slicing arguments that charge shape. The present result instead charges real shape changes in each local basin.
