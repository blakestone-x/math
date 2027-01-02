# Uniform small-radius simplex minimality for nonsymmetric Funk geometry

## Abstract and exact theorem status

Faifman, Vernicos and Walsh, *Volume growth of Funk geometry and the flags of polytopes*, Geometry & Topology **29** (2025), 3773–3811, DOI 10.2140/gt.2025.29.3773, Conjecture 1.1, ask whether the Holmes–Thompson volume of a forward Funk ball of any specified positive radius, over all convex domains and centers, is minimized by a simplex with center at its barycenter. Their centrally symmetric version has now been reported solved in all dimensions by Kitamura and, including all equality cases, by Fradelizi and Lin, arXiv:2612.35348v1 (December 21, 2026). We do not claim the symmetric theorem, the full nonsymmetric all-radii conjecture, or new Mahler inequalities.

We prove a uniform small-radius regime of the nonsymmetric conjecture in every fixed dimension in which the sharp *general* Mahler inequality and its simplex equality characterization hold. Namely, for some dimension-dependent positive radius, every convex body and every center obey the simplex volume lower bound at every smaller positive radius, with equality if and only if the body is a simplex and the center is its barycenter. The conclusion is unconditional in dimensions one and two by the classical general Mahler theorem including equality. It follows in dimension three using the reported general Mahler theorem of Chen–Li–Xi–Xu (2026), and follows in every dimension on taking the OpenAI September 22, 2026 general Mahler theorem and equality classification as input. These reported inputs are explicitly separated from the new small-radius proof.

The principal mechanism is not a termwise minimization of higher pairing moments. Instead, we show that the normalized finite-radius Funk functional is a uniformly Lipschitz \(O(\tau)\) perturbation of the center-dependent Mahler functional on bounded interior configurations. Near a simplex the optimizing center moves only linearly in the shape defect, by strict convexity in the center and permutation symmetry at the simplex. Kim–Reisner's sharp *linear* local Mahler stability therefore dominates the perturbative correction at a single radius threshold valid for all nearby shapes. Away from the simplex, the exact global equality theorem gives a uniform compactness gap. A uniform polar-spike estimate first confines every minimizing center away from the boundary; it is not enough to use pointwise small-radius asymptotics alone.

This also yields a dimension-dependent linear shape-defect and quadratic center-defect stability bound throughout the same radius interval.

### Direct sources

- D. Faifman, C. Vernicos and C. Walsh, Geometry & Topology 29 (2025), 3773–3811, https://msp.org/gt/2025/29-7/gt-v29-n7-p06-s.pdf , Conjecture 1.1 (printed p. 3775–3776), Section 2.1 and Lemma 2.1 for the Funk volume representation. Preprint arXiv:2306.09268.
- M. Fradelizi and C. Lin, *On the symmetric Mahler conjecture in Funk geometry*, arXiv:2612.35348v1, https://arxiv.org/html/2612.35348v1 , Theorem 1.1 exact all-dimensional symmetric lower bound and equality cases, with Kitamura credited there. Distinct from our nonsymmetric small-radius theorem.
- J. Kim and S. Reisner, *Local minimality of the volume-product at the simplex*, Mathematika 57 (2011), 121–134, DOI 10.1112/S0025579310001555, arXiv:1001.0217v2, https://arxiv.org/pdf/1001.0217 . Theorem 1 explicitly states the local **linear** estimate \(P(K)\ge P(S)+C(n)\delta\) for \(d_{BM}(K,S)=1+\delta\) and sufficiently small positive \(\delta\). We use that estimate as an imported theorem. This source also treats local center stability for the zero-radius Mahler functional; our finite-radius center bound is derived directly below.
- OpenAI, *The Mahler Conjecture for General Convex Bodies*, September 22, 2026, Theorem 1.1, https://github.com/openai/math/blob/main/preprints/The-Mahler-Conjecture-for-General-Convex-Bodies-September-22-2026/paper.pdf . The exact all-dimensional inequality and simplex equality classification are the conditional global input. Both the primary theorem and its statement of earlier dimensional results have been inspected.
- G. Mahler, general planar inequality, and M. Meyer, planar equality classification, as explicitly cited in Kim–Reisner and the Gardner update (Version 3.0, September 14, 2026, printed pp. 38–39, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf). S. Chen, Y. Li, D. Xi and Z.-F. Xu, *The Mahler Conjecture in Three Dimensions*, arXiv:2605.09334v3 (June 15, 2026), https://arxiv.org/html/2605.09334 , Main Result: for all convex bodies containing zero in their interior, the volume product is at least \(64/9\), with equality precisely for tetrahedra whose centroid is zero. Version 3's equality is unrestricted, unlike an earlier version which characterized only polytope equality. This direct latest source is the stated dimension-three input.
- For the authors' prior exact center-existence results, see Fradelizi–Lin and Faifman–Vernicos–Walsh references to Vernicos–Walsh. We give a short uniform-in-radius center argument here for the particular use needed, not a first general existence theorem.

## 1. Functionals and statement

Let \(K\subset\mathbb R^n\) be a convex body, \(p\in\operatorname{int}K\), and \(R>0\). Put \(\tau=1-e^{-R}\in(0,1)\) and let \(\kappa_n\) be the volume of the Euclidean unit ball. The standard forward Funk ball is
\[
 B_{K,p}(R)=p+\tau(K-p).
\]
For \(z\in\operatorname{int}K\), write
\[
 g_K(z)=|(K-z)^\circ|,\qquad
 P(K,z)=|K|g_K(z),\qquad
 P(K)=\min_{z\in\operatorname{int}K}P(K,z).
\tag{1}
\]
The Holmes–Thompson volume of the Funk ball is
\(\kappa_n^{-1}\int_{p+\tau(K-p)}g_K(z)\,dz\). Define its normalized form by
\[
 F_\tau(K,p)=\int_K g_K\big((1-\tau)p+\tau x\big)\,dx,\qquad
 F_0(K,p)=P(K,p).
\tag{2}
\]
This is the volume times \(\kappa_n/\tau^n\) when \(\tau>0\). The normalization removes the vanishing volume factor, not a shape-dependent quantity.

Let \(\Delta\) be a fixed regular \(n\)-simplex with barycenter zero. Let \(d(K,\Delta)=d_{BM}(K,\Delta)\) denote the affine Banach–Mazur distance, in the convention of Kim–Reisner:
\[
 d(K,\Delta)=\inf\{c\ge1:A(\Delta)\subset B(K)\subset c A(\Delta),
                   \ A,B\text{ invertible affine maps}\}.
\tag{3}
\]
Its value one is equality of affine classes. Define \(\epsilon(K)=d(K,\Delta)-1\ge0\).

**Theorem.** Fix a dimension \(n\ge2\) in which the following *global input* is valid:
\[
    P(K)\ge P(\Delta)=\frac{(n+1)^{n+1}}{(n!)^2},
       \quad\text{with equality precisely for simplices}.
\tag{M}
\]
Then there exist constants \(\tau_n\in(0,1)\) and \(c_n>0\), depending only on \(n\), such that for every full-dimensional convex body \(K\), every interior point \(p\), and all \(0<\tau\le\tau_n\),
\[
                F_\tau(K,p)\ge F_\tau(\Delta,0).
\tag{4}
\]
Equality holds if and only if \(K\) is a simplex and \(p\) is its barycenter. More quantitatively, choose any John normalization \(A\) of \(K\), i.e. an invertible affine map with \(B_2^n\subset A(K)\subset n B_2^n\). If \(p_\tau(K)\) denotes the unique minimizing center of \(F_\tau(K,\cdot)\) (whose existence in this interval is proved below), the constants can be chosen to give
\[
 F_\tau(K,p)-F_\tau(\Delta,0)
      \ge c_n\left(\epsilon(K)+|A(p)-A(p_\tau(K))|^2\right).
\tag{5}
\]
The theorem is unconditional for \(n=2\) by (M) in the plane; for \(n=3\) it follows from the reported Chen–Li–Xi–Xu theorem; for arbitrary \(n\ge2\) it follows conditionally on the reported general Mahler theorem and equality classification (OpenAI 2026). For \(n=1\), every interval is a simplex and the corresponding center claim follows directly from strict convexity and reflection symmetry (or the method below without any shape gap).

Multiplying (4) by \(\tau^n/\kappa_n\) proves the nonsymmetric Funk ball conjecture in the whole dimension-dependent radius interval
\[
                   0<R\le -\log(1-\tau_n).
\]
There is no restriction on the domain, boundary regularity, number of vertices, or the selected center. The interval is uniform over all shapes and centers in the fixed dimension, not merely a separate sufficiently small radius for each body. We do not give an explicit sharp numerical threshold \(\tau_n\), and do not prove (4) for all positive \(\tau\).

Affine invariance of (2) is worth recording. If \(A(x)=Tx+b\) is invertible affine, then \(A(K)-A(z)=T(K-z)\) and its polar is \(T^{-T}(K-z)^\circ\). The factor \(|\det T|^{-1}\) from the polar volume cancels the factor \(|\det T|\) from integration, while \(A((1-\tau)p+\tau x)=(1-\tau)A(p)+\tau A(x)\). Therefore
\[
                    F_\tau(A(K),A(p))=F_\tau(K,p).
\tag{6}
\]
All subsequent coordinate normalizations are thus legitimate.

## 2. Uniform polar regularity and minimizing centers

We first give general estimates for a normalized class
\[
                       r B_2^n\subset K\subset L B_2^n
\tag{7}
\]
where \(0<r\le L<\infty\) are fixed. Constants in this section depend only on \(n,r,L\). Let \(h_K\) be the support function and \(d\sigma\) ordinary (unnormalized) spherical area. Polar integration gives
\[
                    g_K(z)=\frac1n\int_{S^{n-1}}
                             (h_K(u)-u\cdot z)^{-n}\,d\sigma(u).
\tag{8}
\]
This follows because the radial length of \((K-z)^\circ\) in unit direction \(u\) is exactly \(1/(h_K(u)-u\cdot z)\), a positive number for every interior \(z\). In particular \(g_K\) is smooth on the interior of \(K\), with
\[
 \begin{aligned}
 \nabla g_K(z)&=\int_{S^{n-1}}u
                         (h_K(u)-u\cdot z)^{-n-1}\,d\sigma(u),\\
 \nabla^2 g_K(z)&=(n+1)\int_{S^{n-1}} uu^T
                         (h_K(u)-u\cdot z)^{-n-2}\,d\sigma(u).
 \end{aligned}
\tag{9}
\]
On any compact interior subset the support denominator has a positive lower bound, so differentiation is justified there by a common integrable bound, which proves smoothness without any boundary regularity assumption on \(K\).

For \(z\in\operatorname{int}K\), the denominator in (8) is at most \(2L\); by (9) and
\(\int_{S^{n-1}} uu^T d\sigma=\kappa_n I\), it follows that
\[
                         \nabla^2g_K(z)\succeq
                   (n+1)\kappa_n(2L)^{-n-2}I .
\tag{10}
\]
Here \(\succeq\) is the order on symmetric matrices by positive semidefinite difference. Thus the Hessian lower bound is uniform even as \(z\) approaches the boundary.

We use the elementary support-distance formula
\[
               \operatorname{dist}(z,\partial K)
                          =\min_{u\in S^{n-1}}(h_K(u)-u\cdot z).
\tag{11}
\]
In fact \(z+sB_2^n\subset K\) if and only if \(z\cdot u+s\le h_K(u)\) for every \(u\), so the largest such \(s\) is the stated minimum; this radius is the distance to the boundary.

For fixed \(p\in\operatorname{int}K\), every \(q=(1-\tau)p+\tau x\), \(x\in K\), is at distance at least \((1-\tau)\operatorname{dist}(p,\partial K)\) from the boundary: the ball of this radius about \(q\) lies in \(K\) by convex combinations of the ball about \(p\) with \(x\). Thus differentiation under the integral (2) is locally justified in \(p\), by (8)–(9), and for \(0\le\tau\le 1/2\)
\[
 \begin{aligned}
 \nabla_pF_\tau(K,p)&=(1-\tau)\int_K
                  \nabla g_K((1-\tau)p+\tau x)\,dx,\\
 \nabla_p^2F_\tau(K,p)&=(1-\tau)^2\int_K
                  \nabla^2g_K((1-\tau)p+\tau x)\,dx \succeq \mu I,\\
 \mu&=\tfrac14\kappa_n r^n(n+1)\kappa_n(2L)^{-n-2}>0 .
 \end{aligned}
\tag{12}
\]
We used \(|K|\ge\kappa_n r^n\). This strict convexity estimate is uniform on the entire open convex set of centers.

We next prove that minimizers are uniformly interior as \(\tau\downarrow0\), which is essential for a uniform radius threshold. Let \(d=\operatorname{dist}(p,\partial K)\), choose by (11) a unit \(u\) with \(h_K(u)-u\cdot p=d\), and set \(q=(1-\tau)p+\tau x\). Then
\[
       0<h_K(u)-u\cdot q
              =(1-\tau)d+\tau(h_K(u)-u\cdot x)
              \le d+2L\tau .
\]
The polar \((K-q)^\circ\) contains the fixed ball \(B_2^n/(2L)\) (because \(K-q\subset2L B_2^n\)) and the point \(u/(h_K(u)-u\cdot q)\). Its volume is therefore at least the volume of the convex hull of this point with the \((n-1)\)-dimensional radius-\(1/(2L)\) base disk in the hyperplane \(u^\perp\) through zero:
\[
     g_K(q)\ge \frac{\kappa_{n-1}}{n(2L)^{n-1}}
                    \frac1{d+2L\tau}.
\]
Integrating over \(x\in K\) yields
\[
                F_\tau(K,p)\ge\frac{\gamma}{d+2L\tau},
      \qquad \gamma=\frac{\kappa_n r^n \kappa_{n-1}}
                            {n(2L)^{n-1}}>0.
\tag{13}
\]
This inequality is valid including \(\tau=0\).

On the other hand, at \(p=0\), if \(\tau\le r/(2L)\), then \(|\tau x|\le r/2\) and \(K-\tau x\) contains the radius-\(r/2\) ball. Hence
\[
                 F_\tau(K,0)\le |K|\kappa_n(2/r)^n
                                     \le \kappa_n^2 L^n(2/r)^n=:M.
\tag{14}
\]
Choose \(d_0>0\) sufficiently small, \(d_0<r/2\), and then \(\tau_0>0\) sufficiently small, \(\tau_0\le\min(1/2,r/(2L))\), so that
\[
                   \frac{\gamma}{d_0+2L\tau_0}>M+1.
\tag{15}
\]
All choices depend only on \(n,r,L\). Equations (13)–(15) show that every center at distance \(<d_0\) from the boundary gives a value strictly larger than the center zero. Therefore the infimum is achieved on the nonempty compact set of centers in \(K\) at distance at least \(d_0\) from the boundary, on which (2) is continuous. The minimizing center \(p_\tau(K)\) lies in the interior and is unique by (12). For \(\tau=0\) it is the Santaló point.

Finally, the Hessian estimate (12), integrated along any center segment from the minimizer, gives
\[
 F_\tau(K,p)-F_\tau(K,p_\tau(K))
                           \ge \frac{\mu}{2}|p-p_\tau(K)|^2,
        \qquad p\in\operatorname{int}K,\quad0\le\tau\le\tau_0.
\tag{16}
\]
At the minimizer the gradient vanishes because it is interior. This quantitative center bound is thus global in the center for the small-radius interval, including those near the boundary. We will use (16) in John normalization (7) with \(r=1,L=n\).

## 3. Perturbative estimates for small \(\tau\)

Write
\[
              D_\tau(K,p)=F_\tau(K,p)-P(K,p).
\tag{17}
\]
By the fundamental theorem of calculus on the segment from \(p\) to \((1-\tau)p+\tau x\),
\[
 D_\tau(K,p)
  =\tau\int_0^1\int_K
     \nabla g_K\big(p+t\tau(x-p)\big)\cdot(x-p)\,dx\,dt .
\tag{18}
\]
Whenever (7) holds, the center is at distance at least \(d_0\) from \(\partial K\), and \(\tau\le\tau_0\le1/2\), every interpolation point in (18) is at distance at least \(d_0/2\) from the boundary. The gradient formula (9), volume bound and \(|x-p|\le2L\) give the uniform estimate
\[
                       |D_\tau(K,p)|\le C\tau.
\tag{19}
\]
This bound alone, while sufficient on shapes separated from the simplex, is not enough near it because the Mahler gap tends to zero linearly in the shape defect. We need an extra factor of that defect.

We will also use the straightforward comparison of polar derivatives. Suppose \(K,\widetilde K\) and interior points \(z,\widetilde z\) satisfy
\[
       h_K(u)-u\cdot z,\ h_{\widetilde K}(u)-u\cdot\widetilde z
                       \ge a>0\qquad (u\in S^{n-1}).
\]
Then the one-variable mean-value bound for the powers in (8), (9) gives
\[
 \begin{aligned}
 |g_K(z)-g_{\widetilde K}(\widetilde z)|
   +|\nabla g_K(z)-\nabla g_{\widetilde K}(\widetilde z)|
       &\le C_a\left(\|h_K-h_{\widetilde K}\|_\infty
                                  +|z-\widetilde z|\right).
 \end{aligned}
\tag{20}
\]
The constant depends on \(a,n\); indeed the derivatives of the scalar functions \(s^{-n}\) and \(s^{-n-1}\) are bounded on \([a,\infty)\). The same assumption bounds both gradients individually by a uniform constant. It is immaterial that the two bodies might have different boundary smoothness: all the estimates concern the positive denominators of their support functions.

## 4. Local comparison near the simplex

Fix the regular simplex \(\Delta\) centered at zero and with vertices on the unit sphere. It contains a fixed radius-\(r_\Delta>0\) ball and lies in the unit ball, with \(r_\Delta\) depending only on \(n\). Kim–Reisner's exact Theorem 1 provides positive constants \(\epsilon_*,c_*\) depending only on the dimension such that
\[
     P(K)\ge P(\Delta)+c_*\,\epsilon(K)
                      \quad\text{if }0<\epsilon(K)<\epsilon_*.
\tag{21}
\]
This local input is unconditional in every dimension and is not our new theorem.

Suppose \(0<\epsilon=\epsilon(K)<\epsilon_*\). By definition (3) of the affine distance, choose affine maps and an inclusion with dilation factor \(c\le1+2\epsilon\). After applying another affine map to send the inner simplex exactly to the fixed centered \(\Delta\), the transformed body \(K'\) satisfies
\[
                   \Delta\subset K'\subset a+c(\Delta-a),
                     \qquad a\in\Delta.
\tag{22}
\]
For completeness, if the original inclusion uses \(A(\Delta)\subset B(K)\subset cA(\Delta)\), then the containment \(A(\Delta)\subset cA(\Delta)\) with \(c>1\) implies \(0\in A(\Delta)\): for any \(x\in A(\Delta)\), the repeated inclusions give \(c^{-j}x\in A(\Delta)\) for all \(j\) and compactness gives zero there. The inverse affine map sending \(A(\Delta)\) to \(\Delta\) sends the dilation about zero to a dilation about \(a\in\Delta\). This proves (22). We do not assume that the infimum in (3) is attained; the chosen factor exists for every \(\epsilon>0\).

Equation (22) gives all the following estimates uniformly for small enough \(\epsilon\):
\[
 \begin{aligned}
       r_\Delta B_2^n&\subset K'\subset L_\Delta B_2^n,\\
       \|h_{K'}-h_\Delta\|_\infty&\le 2\epsilon\,\operatorname{diam}\Delta,\\
       |K'\setminus\Delta|&\le (c^n-1)|\Delta|\le C\epsilon ,
 \end{aligned}
\tag{23}
\]
where for example \(L_\Delta=3\) works if the allowed \(\epsilon\) is sufficiently small. The support bound follows by representing every outer point as \(a+c(x-a)\) with \(x\in\Delta\), whose distance to \(x\) is at most \((c-1)\operatorname{diam}\Delta\). The volume bound follows from the volume of the outer homothetic simplex. These estimates avoid the need for a general quantitative comparison between Hausdorff distance and symmetric-difference volume.

For the rest of this section take \(K=K'\) in the coordinates (22). By (6) its Mahler and normalized Funk values are unaffected by this affine change. All constants below depend only on the dimension. Apply Section 2 with the class \(r=r_\Delta,L=L_\Delta\), and restrict \(\tau\) further if necessary to a fixed positive bound.

The regular simplex has orthogonal permutation symmetries of its vertices, with no common nonzero fixed vector. Equation (2) is equivariant under those symmetries, so \(\nabla_pF_\tau(\Delta,0)\) is a common fixed vector and must vanish. By strict convexity (12), its unique minimizing center is zero. In particular this is true for every \(\tau\) in our interval, not just at \(\tau=0\).

We first show that the finite-radius minimizing center \(p_\tau(K)\) is within \(O(\epsilon)\) of zero. Using the first line of (12) at \(p=0\), compare the integral over \(\Delta\) of \(\nabla g_\Delta(\tau x)\) with the analogous integral over \(K\) of \(\nabla g_K(\tau x)\). If \(\tau\le r_\Delta/(4L_\Delta)\), all their evaluation points lie in the radius-\(r_\Delta/4\) ball. Both \(K\) and \(\Delta\) contain \(r_\Delta B_2^n\), so the support denominators at these points have the common lower bound \(3r_\Delta/4\). For common \(x\in\Delta\), inequality (20) and (23) bound the gradient difference by \(C\epsilon\). For the additional region \(K\setminus\Delta\), the gradient norm is uniformly bounded while its volume is \(O(\epsilon)\). Thus
\[
             |\nabla_pF_\tau(K,0)-\nabla_pF_\tau(\Delta,0)|
                                         \le C\epsilon .
\tag{24}
\]
Since \(\nabla_pF_\tau(\Delta,0)=0\), apply the strong monotonicity of the gradient from (12) on the segment from \(0\) to \(p_\tau(K)\), both interior centers:
\[
 \mu|p_\tau(K)|^2
 \le \big(\nabla_pF_\tau(K,0)-\nabla_pF_\tau(K,p_\tau(K))\big)
                         \cdot (0-p_\tau(K))
 \le C\epsilon |p_\tau(K)|.
\]
The gradient at the minimizing center vanishes, and this gives
\[
                               |p_\tau(K)|\le C'\epsilon .
\tag{25}
\]
This is uniform in \(\tau\) throughout the chosen small interval, including \(\tau=0\). We may shrink the allowed shape neighborhood once so that \(|p_\tau(K)|\le r_\Delta/4\).

We now estimate the difference of the correction terms in (18) **to first order in both radius and shape defect**. Let \(p=p_\tau(K)\). For \(x\in K\), the interpolation point \(z=p+t\tau(x-p)\) has norm at most \(|p|+\tau(|x|+|p|)\), and by taking the fixed \(\tau\) bound smaller (depending only on \(r_\Delta,L_\Delta\)) this is at most \(r_\Delta/2\). For \(x\in\Delta\) compare this point to \(\widetilde z=t\tau x\) in the expression for \(D_\tau(\Delta,0)\); their difference is \((1-t\tau)p\), of norm at most \(|p|\). Both support denominators have common lower bound \(r_\Delta/2\). By (20), (23), (25), the gradients differ on this common integration region by at most \(C(\epsilon+|p|)\le C'\epsilon\). The vectors \(x-p,x\) differ by \(p\), and all involved vectors and gradients have uniformly bounded norms. Thus
\[
 \left|\nabla g_K(p+t\tau(x-p))\cdot(x-p)
                  -\nabla g_\Delta(t\tau x)\cdot x\right|\le C\epsilon
        \quad (x\in\Delta,\ 0\le t\le1).
\]
On \(K\setminus\Delta\) the first integrand is uniformly bounded and the measure of this region is at most \(C\epsilon\). Integrate these bounds over \(x,t\) and use the explicit prefactor \(\tau\) in (18) to obtain
\[
             |D_\tau(K,p_\tau(K))-D_\tau(\Delta,0)|
                                      \le C\tau\epsilon .
\tag{26}
\]
This is the crucial estimate that permits a **single uniform radius bound** even among bodies arbitrarily close to the minimizing simplex.

Using \(P(K,p_\tau(K))\ge P(K)\), (17), (21), (26), we conclude
\[
 \begin{aligned}
 F_\tau(K,p_\tau(K))-F_\tau(\Delta,0)
     &=P(K,p_\tau(K))-P(\Delta,0)
          +D_\tau(K,p_\tau(K))-D_\tau(\Delta,0)\\
     &\ge P(K)-P(\Delta)-C\tau\epsilon\\
     &\ge (c_*-C\tau)\epsilon .
 \end{aligned}
\tag{27}
\]
Here \(P(\Delta,0)=P(\Delta)\) because its Santaló point is zero, as also follows from the symmetry and strict convexity above at \(\tau=0\). By taking \(\tau\le c_*/(2C)\) we get
\[
                   F_\tau(K,p_\tau(K))-F_\tau(\Delta,0)
                          \ge \tfrac12 c_*\epsilon .
\tag{28}
\]
Restoring the original affine coordinates via (6) does not change the scalar estimate. The case \(\epsilon=0\) is a simplex, whose unique center is its barycenter by the affine invariance and regular-simplex symmetry. This proves the comparison and a linear shape gap throughout a fixed simplex neighborhood, without using the all-body global Mahler input (M).

## 5. Uniform exclusion of the remaining shapes

We now use exactly the global inequality and equality classification (M). By John's ellipsoid theorem and (6), each body can be put into the normalization
\[
                          B_2^n\subset K\subset nB_2^n .
\tag{29}
\]
The class of such convex bodies is compact for the Hausdorff distance by the Blaschke selection theorem: all are uniformly bounded, and the common inner ball is preserved by limits. We give detailed center and Mahler continuity arguments so that no hidden assumption about the uniform location of Santaló or Funk centers is needed.

Section 2 in the class (29) provides constants \(d_0,\tau_0>0\) valid for every such \(K\), both at \(\tau=0\) and for every sufficiently small \(\tau>0\), ensuring that the Santaló and Funk minimizing centers have distance at least \(d_0\) from the boundary. We use this to see directly that \(P(K)\) is continuous on class (29). Indeed if \(K_j\to K\) in Hausdorff distance, \(h_{K_j}\to h_K\) uniformly and \(|K_j|\to|K|\) (the standard continuity of convex-body volume). Let \(p_j\) be the Santaló centers of \(K_j\); they lie in a common compact ball and every convergent subsequence with limit \(p\) satisfies \(h_K(u)-p\cdot u\ge d_0\) for every unit \(u\), by (11) and uniform support convergence. In particular \(p\) is an interior point of \(K\). Formula (8), or (20), yields \(P(K_j,p_j)\to P(K,p)\ge P(K)\) along this subsequence. Conversely the Santaló center \(q\) of \(K\) has all support denominators bounded below by \(d_0\), so for large \(j\) it is interior to \(K_j\) with denominators at least \(d_0/2\). We then have
\(\limsup P(K_j)\le\lim P(K_j,q)=P(K)\).
These two statements prove continuity.

Fix a positive shape-neighborhood threshold \(\epsilon_0\) smaller than all local thresholds of Section 4. Under (M) there is a uniform positive gap
\[
 \gamma_0>0,\qquad
 P(K)\ge P(\Delta)+\gamma_0
   \quad\text{for every \(K\) in (29) with }\epsilon(K)\ge\epsilon_0 .
\tag{30}
\]
To see this even without appealing to continuity of the Banach–Mazur distance as a separate theorem, suppose otherwise. By compactness and the continuity just proved, a subsequential limit \(K_\infty\) has \(P(K_\infty)=P(\Delta)\). By the exact equality input (M), it is a simplex. Since \(B_2^n\subset K_\infty\), any Hausdorff perturbation of size \(\eta_j\to0\) obeys
\((1-\eta_j)K_\infty\subset K_j\subset(1+\eta_j)K_\infty\) for \(\eta_j<1\), by comparing the support functions and using \(h_{K_\infty}\ge1\). These inclusions yield
\(d_{BM}(K_j,\Delta)=d_{BM}(K_j,K_\infty)
 \le (1+\eta_j)/(1-\eta_j)\to1\),
contrary to the fixed \(\epsilon_0\). This proves (30).

For the bodies in (30), the uniform interior center bounds of Section 2 and (19) give
\[
 \begin{aligned}
 F_\tau(K,p_\tau(K)) &\ge P(K)-C\tau,\\
 F_\tau(\Delta,0)&\le P(\Delta)+C'\tau.
 \end{aligned}
\]
For the second inequality one may apply (19) to the fixed regular simplex class or to a fixed John normalization, using (6). Consequently
\[
        F_\tau(K,p_\tau(K))-F_\tau(\Delta,0)
                                   \ge \gamma_0-(C+C')\tau .
\tag{31}
\]
Restricting \(\tau\) by an additional dimension-only positive constant makes the right side at least \(\gamma_0/2\). Combining with (28), the local simplex equality characterization, and (16) in the John normalization, proves (4) for every \(K,p\) at every \(0<\tau\le\tau_n\), for a single positive threshold \(\tau_n\) chosen as the minimum of the finite list of earlier bounds.

For the quantitative statement, there is a dimensional upper bound on \(d_{BM}(K,\Delta)\) in the class (29): a fixed regular simplex scaled to lie inside \(B_2^n\) also contains a dimensional radius ball, and some fixed further dilation of that simplex contains \(nB_2^n\). These two inclusions supply a dimension-only admissible factor in (3). Therefore on the globally separated shapes in (31), the constant gap \(\gamma_0/2\) is bounded below by a positive dimension-only multiple of \(\epsilon(K)\). On the nearby bodies (28) already gives such a linear gap, and on simplices the shape gap is zero. Taking the minimum of these positive constants yields
\[
      F_\tau(K,p_\tau(K))-F_\tau(\Delta,0)
                                  \ge c'_n\epsilon(K)
\]
everywhere. Adding the center penalty (16) for the John-normalized pair and using (6) proves (5) after decreasing \(c_n\) as necessary. Equality in (4) therefore forces shape defect zero and \(p=p_\tau(K)\): the body is a simplex and the minimizing center is its barycenter. These and only these pairs attain equality.

## 6. Scope and related prior

The proof is a stable transfer from a sharp extremal theorem at zero radius to a **uniform interval of positive radii**. The exact global Mahler equality characterization is indispensable in our compactness step (30); the local estimate (28) does not rely on that global input. In particular the uniform small-radius conclusion is proved using the classical planar general Mahler theorem, and in higher dimensions with the specified reported results as inputs. It is not merely a restatement of the known pointwise asymptotic \(\mathcal V_\tau(K,p)\sim\tau^n P(K,p)\): that pointwise fact alone allows the minimizing bodies and centers to approach the equality locus at rates depending on \(\tau\), a difficulty overcome by the extra factor of \(\epsilon\) in (26).

The symmetric all-radii case of Faifman–Vernicos–Walsh Conjecture 1.1 is already reported solved by Fradelizi–Lin, following Kitamura, and is not a new contribution of this paper. Existing symmetric small-radius pairing-moment results, including T. Correia aiXiv:2612.03117 (December 8, 2026) for restricted three-dimensional symmetric polytopes, concern different hypotheses and are credited; the current theorem concerns general nonsymmetric domains and an interval uniform over all shapes and centers of fixed dimension. Our prior internal December 28 repository packet, *Exact all-radius flag envelope in Funk geometry and weighted Makai pairing domination*, Geometry/Faifman-Vernicos-Walsh-Funk-Flag-Envelope-Eventual-Ratio-20261228, supplies a different finite-radius upper envelope and eventual large-radius ratio behavior, principally symmetric; its exact text at canonical short pin 1a04fcc was checked and does not give this uniform nonsymmetric simplex lower comparison. No new first claim for Mahler, Kim–Reisner local linear stability, exact Funk center existence, or the full all-radius or ratio conjectures is made.

Prior screen and internal verification: the direct Faifman–Vernicos–Walsh original, Fradelizi–Lin symmetric theorem, Kim–Reisner Theorem 1, Chen–Li–Xi–Xu latest v3 statement, and OpenAI087 general Mahler Theorem 1.1 were inspected at their cited primary sources. At 00:40 UTC January 2 the live WRS (14,045 records) and AIRR (5,302 records) broad Funk, simplex, volume and nonsymmetric aliases returned no matching uniform small-radius nonsymmetric lower bound; the exact prior internal December 28 flag-envelope/eventual-ratio note was checked directly at canonical pin 1a04fcc as recorded above. Independently, comb, discovery and prior cold-reconstructed all displayed estimates and the exact conditional global transfer (29,594-byte mathematical baseline), including the uniform polar spike bound, center Hessian, near-simplex correction \(O(\tau\epsilon)\), and compact shape gap. Director independently reconstructed the uniform polar spike, center confinement, the Lipschitz perturbative estimate, linear shape gap, and compactness argument; directly checked the Kim–Reisner local stability and Chen–Li–Xi–Xu v3 primary result. The global Mahler dependency remains explicit.
