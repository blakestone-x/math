# Sharp boundary coefficient for spectral scalar-curvature width, and compatible corner gluing

## 1. Statements and conditional inputs

Write H for the trace mean curvature with respect to the outward normal (not the averaged mean curvature). On a compact connected smooth Riemannian n-manifold M with smooth boundary define, for real u in H¹(M),
\[
Q_\beta^M(u)=\int_M (4|\nabla u|^2+\mathrm{Scal}\,u^2)\,dV
+\beta\int_{\partial M} H u^2\,dA.
\]
For a compact metric space X, UW_d(X) denotes the infimum, over continuous maps to simplicial complexes of dimension at most d, of the supremum of the diameters of entire fibers; M carries its intrinsic length metric.

**Theorem A (sharp Robin spectral width).** Suppose n≥3. Conditional on the boundaryless spectral-width theorem in OpenAI family 336, if \(Q_2^M\ge\lambda\|u\|_2^2\) for some \(\lambda>0\), then
\[
 UW_{n-2}(M)\le C_n/\sqrt\lambda.
\tag{1}
\]
Here \(C_n\) is the same dimension constant as in the boundaryless theorem (with \(C_3=500\) in its three-dimensional companion). In the orientable three-dimensional case the classical torus-stabilization theorem of Gromov gives the stronger constant \(36\pi\), as recalled below. In particular continuous maps with fiber diameters arbitrarily close to this bound exist. No sign assumption on H, no orientability assumption, and no topological restriction on the boundary is required.

The coefficient 2 is unique: for every fixed real \(\beta\ne2\) and every n≥3, there is a sequence of smooth compact connected M with \(Q_\beta^M\ge\lambda_\beta\|u\|_2^2\) for a fixed \(\lambda_\beta>0\), but \(UW_{n-2}(M)\to\infty\). For \(\beta>2\) these examples even have strictly mean-convex boundary; for \(\beta<2\) strictly mean-concave boundary. This negative clause is unconditional.

**Theorem B (compatible gluing).** Let a closed connected smooth n-manifold N be assembled by finitely many compact smooth Riemannian n-manifolds with boundary, identifying all boundary components in pairs by isometries, with a compatible smooth collar structure. The result is a continuous metric smooth on each piece up to its boundary. Across each seam \(S\) let \(H_1,H_2\) be the two outward trace mean curvatures, and set \(J_H=H_1+H_2\).
Then:

(i) Define the seam form on H¹(N),
\[
Q_0(u)=\sum_i\int_{M_i}(4|\nabla u|^2+\mathrm{Scal}\,u^2)\,dV
+2\sum_S\int_S J_H u^2\,dA.
\tag{2}
\]
There exist smooth metrics uniformly converging to the glued metric for which the scalar Schrödinger quadratic forms converge to (2) with error \(o(1)\|u\|_{H^1}^2\). Their eigenvalues converge to those of (2). In particular the boundaryless family 336 theorem implies (1) for N with the glued length metric if \(Q_0\ge\lambda>0\) in the form sense. No seam sign assumption is needed in (i).

(ii) If \(J_H\ge0\) pointwise on each seam, the same metrics preserve the critical negative scalar-curvature energy:
\[
\lim_{\varepsilon\downarrow0}\int_N
  (\mathrm{Scal}_{g_\varepsilon}^-)^{n/2}\,dV_{g_\varepsilon}
=\sum_i\int_{M_i}(\mathrm{Scal}_{g_i}^-)^{n/2}\,dV_{g_i}.
\tag{3}
\]
Conditional on the asserted closed integral scalar-curvature theorem in family 335 (Theorem 1.1), if the pieces are oriented compatibly with the closed N and the gluings are compatible amenable gluings in the classical simplicial-volume additivity theorem, then
\[
\sum_i\int_{M_i}(\mathrm{Scal}_{g_i}^-)^{n/2}\,dV_{g_i}
\ge a_n\sum_i\|M_i,\partial M_i\|.
\tag{4}
\]
In particular, a compact oriented connected M with mean-convex smooth boundary, each component having amenable fundamental group, satisfies the relative inequality
\[
\int_M(\mathrm{Scal}_g^-)^{n/2}\,dV_g\ge a_n\|M,\partial M\|.
\tag{5}
\]

The inputs used conditionally are the exact boundaryless width statements in OpenAI family 336, *Spectral scalar curvature and uniform Urysohn width*, October 5, 2026, Theorem 1.1 for n≥4, primary PDF https://github.com/openai/math/blob/main/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/main.pdf ; and *Spectral scalar curvature and Urysohn width in dimension three*, same date, Theorem 1.1, primary PDF https://github.com/openai/math/blob/main/preprints/Spectral-scalar-curvature-and-Urysohn-width-in-dimension-three-October-5-2026/spectral-urysohn-three-manifolds.pdf . The closed energy inequality is OpenAI family 335, *An integral scalar curvature bound for real simplicial volume*, October 5, 2026, primary PDF https://github.com/openai/math/blob/main/preprints/An-integral-scalar-curvature-bound-for-real-simplicial-volume-October-5-2026/v126-proof.pdf . These are stated theorem dependencies, not independent proofs of those headline results.

The corner smoothing mechanism is classical and explicitly credited to Miao, *Positive Mass Theorem on Manifolds admitting Corners along a Hypersurface*, arXiv:math-ph/0212025, Proposition 3.1, https://arxiv.org/abs/math-ph/0212025 . Compatible amenable simplicial-volume additivity is classical (Gromov, Kuessner, and the detailed published proof of Bucher–Burger–Frigerio–Iozzi–Pagliantini–Pozzetti, *Isometric embeddings in bounded cohomology*, arXiv:1305.2612, Theorem 1.3, https://arxiv.org/abs/1305.2612). In dimension three the family 336 companion explicitly discusses Gromov's mean-convex-boundary graph-width theorem through torus stabilization, *Four Lectures on Scalar Curvature*, §3.10.1 Theorem (G). The orientable three-dimensional positive Robin implication is itself a direct classical consequence of that theorem, as shown in Section 3. We do not claim it as new. The new transfer is the exact Robin spectral seam formulation in all dimensions and its sharp coefficient obstruction, with a direct unified form/energy argument.

## 2. A local smoothing and quadratic-form lemma

We prove Theorem B(i),(ii). Use the normal collar coordinate t crossing a seam S, negative on one piece, positive on the other. The collar metric is \(dt^2+h(t)\), a family of metrics on the same compact S. The tensors h are smooth up to zero on each side and \(h(0-)=h(0+)=h_0\). Let \(J=h'(0+)-h'(0-)\) be their jump. By the outward normal conventions,
\[
-\operatorname{tr}_{h_0}J=2(H_1+H_2)=2J_H.
\tag{6}
\]
Indeed the outward normal on the negative piece is \(+\partial_t\), on the positive piece \(-\partial_t\); the corresponding second fundamental forms are respectively \(h'(0-)/2\) and \(-h'(0+)/2\).

Fix a smooth nonnegative even mollifier \(\rho\) supported in [-1,1], integral one, and let \(\rho_\varepsilon(t)=\varepsilon^{-1}\rho(t/\varepsilon)\). Convolve h in the normal coordinate on a fixed smaller collar; blend smoothly to the original h by a fixed cutoff away from zero. More explicitly, take the original h on a collar [-δ,δ], extend the convolution evaluation only to |t|<3δ/4, and set \(h_\varepsilon=\chi(t)(\rho_\varepsilon*h)(t)+(1-\chi(t))h(t)\) there, where χ=1 on |t|≤δ/4 and χ=0 on |t|≥δ/2; use h elsewhere. For ε sufficiently small, convolution is defined and positivity holds since h is uniformly positive definite, and mixtures retain this bound. The construction is global as a tensor on S (integration acts in the normal variable on the fixed product collar). Distinct seams have disjoint collars, so do this at all seams and leave other pieces unchanged. The resulting \(g_\varepsilon\) is smooth and uniformly \(O(\varepsilon)\)-close to g, including its volume density and inverse tensors in fixed smooth background norms. This follows from the uniform Lipschitz bound in t and agreement away from collars.

The scalar curvature identity for a geodesic-normal metric \(dt^2+h\) is
\[
\mathrm{Scal}_{dt^2+h}=\mathrm{Scal}_{h}
-\operatorname{tr}_{h} h''
+\tfrac34 |h'|_h^2-\tfrac14(\operatorname{tr}_h h')^2 .
\tag{7}
\]
It follows from the Gauss equation for the parallel slices, with second fundamental form h'/2 and mean curvature derivative, or by the Christoffel formulas. Distributionally in t, \(h''=h''_{\rm pw}+J\delta_0\), where \(h''_{\rm pw}\) is the bounded piecewise second derivative. Where χ=1 the smoothed ordinary second derivative is therefore
\[
h_\varepsilon''=\rho_\varepsilon*h''_{\rm pw}+J\rho_\varepsilon(t).
\]
All terms in (7) except the last displayed singular part are uniformly bounded on the seam strip |t|≤ε, as the first normal derivatives and the first two tangential derivatives are uniformly bounded. On this strip, \(h_\varepsilon(t)-h_0=O(\varepsilon)\) uniformly. Consequently
\[
\mathrm{Scal}_{g_\varepsilon}
=2J_H\,\rho_\varepsilon(t)+O(1)\quad(|t|\le\varepsilon),
\tag{8}
\]
and the same singular coefficient holds relative to the seam volume form: \(dV_{g_\varepsilon}=(1+O(\varepsilon))dt\,dA_{h_0}\) on the strip, so replacing this factor by 1 in its leading singular term adds only another uniformly bounded scalar density. On |t|>ε the convolution does not cross the seam; ordinary smoothness up to each side, including third derivatives, gives uniform convergence of the regular scalar curvature to the piecewise scalar curvature with error O(ε). The fixed blending cutoff has uniformly bounded derivatives and lies away from the seam, preserving this estimate there.

In particular when J_H≥0, (8) bounds the negative scalar curvature by an ε-independent constant in the seam strip. Its volume is O(ε), so its contribution to the n/2-power negative curvature energy tends to zero. Off the strip curvature and volume converge uniformly to the piecewise quantities. Summing the finitely many collars proves (3). Notice why the sign restriction matters for (3) but not for the subsequent form statement: an unfavorable delta spike can have diverging n/2-power integral, but its quadratic-form mass is finite.

Fix any smooth background metric on N for H¹ norms, equivalent uniformly to all the glued/smoothed metrics. Smooth u are dense in H¹. On a fixed product collar, the one-dimensional Sobolev inequality in the normal variable, integrated over S, gives
\[
\sup_{|t|\le\delta/2}\|u(\cdot,t)\|_{L^2(S)}\le C\|u\|_{H^1(N)},
\]
and the fundamental theorem of calculus and Cauchy–Schwarz give
\[
\|u(\cdot,t)-u(\cdot,0)\|_{L^2(S)}
  \le C |t|^{1/2}\|u\|_{H^1(N)}.
\]
The latter holds for smooth u first and extends by density, with the trace at t=0. Therefore the seam integral difference tested on u² is
\[
\left|\int_{-\varepsilon}^{\varepsilon}\rho_\varepsilon(t)
\int_S J_H\big(u(x,t)^2-u(x,0)^2\big)dA\,dt\right|
  \le C\sqrt\varepsilon\|u\|_{H^1}^2.
\tag{9}
\]
This follows by factoring the difference of squares and using the sup L² estimate and the boundedness of the smooth J_H. The bounded density error in (8) has integral at most \(C\varepsilon\|u\|_{H^1}^2\), by the same sup estimate. The omitted piecewise scalar integral on the seam strip has the identical bound. Outside the seam strips ordinary scalar convergence is uniform, and the gradient energies and L² norms converge uniformly relative to their background H¹ and L² norms by the uniform metric/inverse/volume estimates.

Writing \(Q_\varepsilon=\int_N(4|\nabla_{g_\varepsilon}u|^2+\mathrm{Scal}_{g_\varepsilon}u^2)dV_{g_\varepsilon}\), these observations establish
\[
|Q_\varepsilon(u)-Q_0(u)|\le C\sqrt\varepsilon\|u\|_{H^1}^2,
\quad
\big|\|u\|_{2,\varepsilon}^2-\|u\|_{2,0}^2\big|
\le C\varepsilon\|u\|_{2,0}^2.
\tag{10}
\]

The signed seam term is infinitesimally form-bounded: for each η>0,
\[
\|u|_S\|_2^2\le \eta\|\nabla u\|_2^2+C_\eta\|u\|_2^2.
\]
For a direct proof use a normal interval of length l and the one-dimensional fundamental theorem, Cauchy–Schwarz and averaging to bound the left by \(C l^{-1}\|u\|_2^2+C l\|\partial_tu\|_2^2\); take l small. Thus some fixed c,C>0 satisfy
\(Q_0(u)+C\|u\|_{2,0}^2\ge c\|u\|_{H^1}^2\).
This proves the shifted form is closed and coercive, and compact H¹-to-L² embedding yields a discrete lower-bounded spectrum. The same holds uniformly for ε small by (10). Furthermore (10) implies the shifted forms \(Q_\varepsilon+C\|\cdot\|_{2,\varepsilon}^2\) and \(Q_0+C\|\cdot\|_{2,0}^2\) differ by a multiplicative factor 1+O(√ε) in each direction. Applying Rayleigh quotient min–max to these nonnegative shifted forms, and using the norm convergence, proves convergence of every ordered eigenvalue, repeated with multiplicities.

If \(Q_0\ge\lambda\|\cdot\|_{2,0}^2\) with λ>0, coercivity also implies \(\|u\|_{H^1}^2\le C'Q_0(u)\). Hence directly from (10), \(Q_\varepsilon\ge(\lambda-o(1))\|\cdot\|_{2,\varepsilon}^2\). This and uniform metric convergence prove the conditional width transfer in B(i): rescale the smooth metric by the factor \(\lambda-o(1)>0\), so its normalized spectral lower bound is 1, apply family 336, then convert diameters back and pass to the infimum defining width. Uniform multiplicative closeness of metric tensors gives the same for their length distances, by taking lengths and the infimum over curves. There is no need to take a limit of the maps themselves; for each ε a map on the same topological N is available and its fibers have diameter bounds in the glued distance converging to \(C_n/\sqrt\lambda\).

## 3. Doubling and the sharp positive theorem for boundary

Let N=DM be the reflected double of M. The seam satisfies J_H=2H; in the form (2) its coefficient is 4H, so for all u∈H¹(DM),
\[
Q_0^{DM}(u)=Q_2^M(u|_{M_+})+Q_2^M(u|_{M_-}).
\]
The two traces agree on the seam, and the equality follows by summing the two piece energies and their boundary terms. Therefore the Robin lower bound implies the corresponding seam lower bound on DM with exactly the same λ. By Section 2 and the stated family 336 input, UW_{n-2}(DM)≤C_n/√λ. The inclusion of M into its reflected double with the glued length metric is an isometry: the folding retraction maps both identical halves isometrically to M piecewise, is 1-Lipschitz for the length metric (locally in a collar it is t↦|t| with metric h(|t|)), and is the identity on the chosen half. Conversely any path in M is a path in DM. Thus restricting the continuous maps giving the width bound to M gives (1) in the intrinsic metric; again, this uses the infimum rather than claiming an attained optimal map.

For clarity, the stronger orientable n=3 antecedent can be obtained directly without family 336. Let u>0 be the smooth first eigenfunction for \(Q_2^M\), so \((-4\Delta+\mathrm{Scal})u=\lambda_1u\), \(\lambda_1\ge\lambda\), and \(4\partial_\nu u+2Hu=0\). The existence and positivity are the standard principal Robin eigenfunction theorem on a compact smooth connected manifold. For integer m≥1, extend the metric by m circle directions with each warping factor \(\phi_i=u^{2/m}\). The multiply-warped scalar and mean-curvature formulas give
\[
\mathrm{Scal}_{\rm ext}
=\mathrm{Scal}-4\Delta u/u-(4/m)|\nabla\log u|^2
=\lambda_1-(4/m)|\nabla\log u|^2,\qquad
H_{\rm ext}=H+2\partial_\nu\log u=0.
\]
Indeed the scalar correction is \(-2\sum_i \Delta\phi_i/\phi_i-2\sum_{i<j}\langle\nabla\log\phi_i,\nabla\log\phi_j\rangle\), which gives exactly the displayed identity. Since u is positive on the compact closure, the error tends uniformly to zero. Theorem (G) in Gromov's *Four Lectures on Scalar Curvature*, §3.10.1, applies to complete orientable 3-manifolds with a torus extension of positive scalar curvature and mean-convex boundary; hence \(UW_1(M)\le36\pi/\sqrt\lambda\) by taking m→∞. This is a prior implication of the classical theorem. Our seam argument instead applies also without orientability in dimension three and in every dimension n≥4 under the separate family 336 dependent input.

For the energy comparison, assume J_H≥0. Apply the closed family 335 energy inequality to g_ε, then use (3). It gives the lower bound \(a_n\|N\|\). Under compatible amenable gluings the classical additivity theorem identifies \(\|N\|\) with \(\sum_i\|M_i,\partial M_i\|\), proving (4). Here compatibility means matching kernels of the two induced maps from the seam fundamental group to the adjacent piece fundamental groups (the usual π₁-injective case suffices); Bucher–Burger–Frigerio–Iozzi–Pagliantini–Pozzetti Theorem 1.3 gives equality for finite compatible gluings along amenable boundary components. For the reflected double, the identity seam gluing automatically matches the kernels, even when boundary inclusion is not injective. With each boundary component having amenable π₁, the compatible gluing additivity theorem yields \(\|DM\|=2\|M,\partial M\|\). Mean convexity gives J_H=2H≥0. Cancel two from the curvature energy and volume norm to obtain (5). The geometric inequality prior to additivity holds regardless of the seam topology, with \(\|N\|\) on the right.

## 4. Unconditional counterexamples: every coefficient other than 2 fails

Fix n≥3, put k=n−1 and fix \(\beta\ne2\). Let \(\mathbb T_L^k=\mathbb R^k/L\mathbb Z^k\) with its flat metric, and set on the product
\[
M_L=[-1,1]\times\mathbb T_L^k,\qquad
g=dt^2+a(t)^2 g_{\mathbb T_L^k},\qquad
a(t)=1+s\varepsilon t^2,
\quad s=\operatorname{sign}(\beta-2).
\tag{11}
\]
Take ε∈(0,1/2) sufficiently small depending on β,k but independent of L. At the two boundary components, \(H(1)=k a'(1)/a(1)\) and \(H(-1)=-k a'(-1)/a(-1)\), both of sign s and nonzero, so the asserted mean-convex/concave distinction holds.

For u write \(w(t,x)=a(t)^{k/2}u(t,x)\). Its Lebesgue L² norm in dt dx equals the Riemannian L² norm of u. The warped-product scalar formula from (7) is
\[
\mathrm{Scal}=-2k\,a''/a-k(k-1)(a'/a)^2.
\]
Writing b=a'/a and integrating the cross term of
\(4a^k|\partial_tu|^2=4|\partial_tw-(k/2)b w|^2\) in t gives the exact form
\[
\begin{split}
Q_\beta^{M_L}(u)
=&\int_{\mathbb T_L^k}\int_{-1}^1
 \big(4|\partial_tw|^2+4a^{-2}|\nabla_xw|^2-k b^2|w|^2\big)\,dt\,dx\\
 &+(\beta-2)k\int_{\mathbb T_L^k}
 \big(b(1)|w(1,x)|^2-b(-1)|w(-1,x)|^2\big)dx.
\end{split}
\tag{12}
\]
To check the cancellation, the cross term contributes \(2k b'|w|^2\) and the boundary term \(-2k[b|w|^2]_{-1}^1\); the other normal square contributes \(k^2b^2|w|^2\). Combining the scalar terms and \(b'=a''/a-b^2\) leaves exactly \(-kb^2|w|^2\). The tangential term is unchanged except the metric factor a^{-2}. The original Robin boundary term has boundary measure a^k, giving exactly βk[b|w|²]. These verify every factor and sign in (12).

Now \(|b|\le4\varepsilon\), and both boundary coefficients in (12) equal \(2|\beta-2|k\varepsilon/(1+s\varepsilon)\), bounded below by \(c_{\beta,k}\varepsilon>0\). For every \(v\in H^1[-1,1]\),
\[
\int_{-1}^1|v|^2\le C\left(\int_{-1}^1|v'|^2+|v(-1)|^2+|v(1)|^2\right)
\tag{13}
\]
by integrating the fundamental theorem of calculus and Cauchy–Schwarz (one endpoint suffices). Thus with ε≤1 the sum of the normal gradient and positive boundary terms in (12) is at least \(c'_{\beta,k}\varepsilon\int|w|^2\), integrating (13) over x; tangential gradient is nonnegative. The negative interior term is at most \(16k\varepsilon^2\int|w|^2\). Choosing ε>0 sufficiently small gives
\[
Q_\beta^{M_L}\ge\tfrac12 c'_{\beta,k}\varepsilon\|u\|_2^2
\]
uniformly in L. This extends from smooth u to H¹ by density.

Nevertheless every continuous map from M_L to a simplicial complex of dimension k−1=n−2 has a fiber of diameter at least \((\min a)L/2\). Indeed restrict the map to the cube \(B=\{0\}\times[-L/4,L/4]^k\) inside the mid-slice torus. Opposite faces in any coordinate have distance in M_L at least \((\min a)L/2\), since the torus projection decreases lengths by at most the factor 1/min a and their corresponding torus coordinates differ by half the period. The classical Lebesgue covering theorem for the k-cube implies some fiber of a continuous map from B to a complex of dimension ≤k−1 meets opposite faces. For completeness: if no fiber meets opposite faces, each value in the compact image has a neighborhood whose inverse image misses at least one face of every opposing pair; this follows by separating the image value from the finitely many compact faces it is not in. Refine this finite open cover of the image to an open cover of multiplicity at most k (the covering dimension of a subspace of a simplicial complex is at most the complex dimension; equivalently use successive sufficiently fine stars on the relevant finite subcomplex). Its inverse images cover B at multiplicity at most k and none meets any opposite-face pair, contradicting the Lebesgue covering theorem. This yields the lower width bound and divergence as L→∞.

It also clarifies why neither replacing the natural coefficient by another fixed number nor simply omitting the curvature boundary term can give the general width theorem. The degeneration uses only smooth warped products and finite-dimensional topology, not a conditional scalar-curvature result.

## 5. Conclusion and scope

The exact seam coefficient 2 in the Robin boundary form is forced by the scalar curvature distribution under doubling. The spectral form proof works for either sign of mean-curvature jumps and yields all eigenvalue convergence; the critical negative-curvature energy proof requires the favorable jump sign. The unconditional warped-cylinder construction shows coefficient 2 cannot be changed for a universal codimension-two width statement. The boundaryless width and simplicial-volume inequalities themselves are used conditionally as stated in the cited contemporary primary research.
