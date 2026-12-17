# Independent analytical audit: quadratic stability of the planar peanut

**Date:** 2026-12-17. **Verdict:** PASS for the fixed-radius statement and sharp distance exponent.

Reviewed manuscript: *Quadratic stability of the planar peanut partition*, SHA-256
`496c2feef0ef0684eb37bb150c646c42a6d9383b9d9e58be92a5a655f3387efc`.

This was an independent internal AI-assisted review. It is not formal verification, outside peer review, or a claim of historical priority. I checked the manuscript analytically and the scopes of the two published inputs, not independent proofs of those inputs.

## 1. Reduction and source checks

* [Novaga–Paolini–Tortorelli](https://arxiv.org/pdf/2312.13709) (NPT), Definitions 2.2 and 3.1, Corollary 3.4 and Theorem 4.5: the comparison fixes the global volume vector, not local areas for the two infinite cells. The corollary uses the ordinary finite-cluster theorem; the discussion directly following it explicitly covers four labels in the plane via the triple-bubble result. Theorem 4.5 covers \(N\le4\). An equal-cost compact competitor inherits local minimality by enclosing successive compact changes together. The two label exchanges when allowed by the volumes are realized by the indicated reflections.
* [Bonacini–Cristoferi–Topaloglu](https://doi.org/10.1017/prm.2025.2) (BCT), Definition 2.2, (2.8)–(2.11), (3.1), Theorems 3.2 and 3.8: the published selection theorem is for uniquely minimizing planar partitions with **at least two infinite regions**, not merely the three-label lens. The starting perturbation ball can have arbitrary center. The squared denominator and convergence of the actual aligned distance occur in (3.27). The boundary diffeomorphisms preserve the vertex set in the sense of mapping it to the new vertex set, and (i), (iii) supply fixed bounded support of the displacement and its convergence to zero in \(C^1\). Fixing the auxiliary parameter is sufficient. The proof needs neither the original radius after selection nor a uniform norm of the identity map on unbounded rays. The introduction names the peanut as a target for that method.

## 2. Standard family and area rank

In the translated stereographic formula I get \(|(b_i,p_i L)|^2=3/4\) and mutual scalar product \(1/4\); the two-dimensional Gram determinant is \(1/2\), giving \(L^2>0\). The other two vectors are \((0,\pm1/2,0)\). All six pairwise distances are one. Subtracting the centroid and negating converts the least-score rule to the nearest-site Voronoi convention of NPT.

As a further coverage check, start instead with four equidistant spherical sites, using least linear scores with pairwise distances normalized to one. At a projection pole shared by exactly the two infinite labels, subtract their midpoint and choose coordinates so they become \((0,\pm1/2,0)\), with the pole in the positive third direction. The remaining vectors have form \((b_i,0,\ell_i)\) with \(\ell_i>0\); their two planar projections have lengths \(\sqrt3/2\) and angle \(\arccos(1/3)\). After a horizontal reflection if necessary write these projections as \((\sqrt3/2)(\sin\phi_i,\cos\phi_i)\), with \(-\pi/2<\phi_2<\phi_1<\pi/2\). For fixed positive angular separation the ratio \(\ell_1/\ell_2=\cos\phi_1/\cos\phi_2\) determines both angles by strict monotonicity. The manuscript's ratio \(p_1/p_2\) ranges strictly from zero to infinity and its constructed projections have \(\ell_i=p_i L\). Thus this family covers the two-infinite-label standard shapes up to similarity. No straight finite separator need be assumed at unequal areas.

I recomputed both disk intervals, the positive-derivative separator root including \(p_1=p_2\), and the exclusion of the other root using \(g_i(0)-D_i\le\sqrt3 h\). At \(h=1\) the derivative bound \(2\) for \(D_i\) in its own angle dominates the separator contribution at most \(2/3\). The outer tails have the required monotonicity even where a slice disappears. This gives strict opposite area derivatives, the stated endpoint ratios and the nonvanishing determinant (7).

## 3. Hessian and full compact kernel

With the clockwise-normal convention,
\(H'=(u'-kv)N+(v'+ku)T\). Subtracting the signed second-area term from the second length variation leaves \(u'^2-k^2u^2-k(uv)'\). Endpoint tangential data are fixed by the compatible normal traces. Compactly supported tests with common vertex displacements admit small embedded deformations and the two independent outer-arc bumps impose exact area constraints. Density at fixed traces and the linear corrections give nonnegativity on the constrained \(H^1\) space for **every** compact support.

Variation of the two-parameter stationary family, tapering only tangential ray motion, gives (10). Its area rank and the symmetry of the Hessian remove the area restriction on the test argument of a constrained null mode. At each vertex the difference between the polarized boundary expression and (12) is proportional to the common displacement determinant times the signed curvature sum, hence cancels. Reorienting edges outward shows that the angular velocities agree. Compact support makes both ray solutions of \(u''=0\) identically zero. The resulting outer-arc Cauchy data are precisely projections of the two tip translations. At the upper inner junction the two residual tangent coefficients obey \(p_1d_1=p_2d_2\) and \(d_1\sin\theta_1=-d_2\sin\theta_2\). Positivity forces both to vanish. The central edge then has the common translation data, even when straight. There is no surviving vertical or rotational compact normal mode.

## 4. Contradiction and sharpness

The additional horizontal pin leaves the deficit and quotient distance unchanged. Tapering on an unchanged straight portion only reparametrizes a tail; a single larger truncation suffices. The prescribed affine tangential displacement is attainable by the scalar implicit reparametrization since the derivative in the new parameter stays positive near the diagonal and the endpoints already solve the equation. The two independent traces at each vertex control its displacement and hence all tangential interpolants. Ambient Lipschitz extension and interior test disks give the original label correspondence by aligned convergence in measure, so the tube bound controls the full four-label distance.

The signed area remainders are quadratic and the length remainder is \(o(r_j^2)\) by the vanishing \(C^1\) displacement. On the fixed truncation the weak limit retains all vertex traces. Lower semicontinuity and nonnegativity force zero Hessian, and convergence of the lower-order terms forces convergence of the derivative norms. Thus the limit has norm one. Its extension by zero is a null mode on the full network, since tests past the cuts are allowed in the nonnegativity argument. The horizontal pin eliminates the only such mode, giving the contradiction.

The remote ray bump leaves the finite areas unchanged and creates lower-label area above every finite-distance reference plane in the selected alignment. The original alignment attains exactly that mismatch. This gives sharp quadratic power at fixed radius. No matching lower estimate on the best coefficient as the radius varies is implied.
