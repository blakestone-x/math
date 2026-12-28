# Compact resolution and mixed-state periods

**Verdict.** The proposed mod-two proof is valid. For the actual normalized Hermitian readings the period vanishes integrally on the lifted defect-two stratum. Consequently the rational sixth-power test also holds on the compact resolution.

## Resolution and restriction

Write \(X=\widetilde L\subset\mathbb P(S^{\oplus4})|_{\mathcal B}\) for the incidence of a kernel line \(K\). Varying the off-diagonal blocks while keeping the four code conditions fixed gives transversality of the incidence for generic inputs. Its real dimension is \(24+14-18=20\). The lift of defect \(j\) has dimension \(24-2j(j+1)+2(j-1)=22-2j^2\). The first exceptional stratum \(E_2\) thus has real codimension six, and all higher strata have codimension at least sixteen. Restriction from \(X\) to \(L\) is an isomorphism in degree one and injective through degree five, with integral or mod-two coefficients. Restriction to \(X^\circ\), the complement of the higher strata, is injective through degree fifteen.

Along a loop in \(E_2\) take the transverse Schur chart for the remaining map from a two-dimensional kernel to the three-dimensional cokernel \(W_3\). Fixing the kernel line leaves a free column in \(\operatorname{Hom}(\ker B/K,W_3)\), which is the normal bundle of \(E_2\) in \(X^\circ\). Choose a nowhere-zero column along the loop, possible since complex bundles on a circle are trivial. A small displacement along it gives a loop in \(L\). The two-dimensional cokernels over that loop extend continuously to the perpendicular complement of the column's image in \(W_3\) at zero displacement. To justify this with varying charts, project onto the cokernel after eliminating an invertible minor. The remaining column divided by the displacement converges to its nonzero normal derivative uniformly on the loop. The eliminated left null lines correspond smoothly to the original left null lines.

The integral dual of the cooriented hypersurface evaluates on the displaced loop, up to a global choice of sign, as the degree of the normalized difference over this projective-line bundle. This is the signed boundary degree of the density-ball family. It is unchanged on taking the limit by the homotopy just constructed and the absence of pure zeros. Trivialize \(W_3\) along the loop by first trivializing the limiting two-plane and then its orthogonal line. The period is now the degree over \(S^1\times\mathbb{CP}^1\) of the restriction of a map on \(S^1\times\mathbb{CP}^2\). For arbitrary such maps the mod-two claim follows from \(Sq^2(uh)=uh^2\ne0\), with \(u,h\) the degree-one and degree-two generators respectively, while the generator pulled back from the three-sphere has zero second square.

## Stronger integral vanishing

Here the map on \(S^1\times\mathbb{CP}^2\) is a normalized vector of four expectations, after subtracting the scalar targets. We prove its restriction has degree zero over the integers. Approximate the loop of four Hermitian three-by-three matrices by a smooth semialgebraic loop, for example by trigonometric polynomials. A further arbitrarily small generic constant translation makes the four affine equations transverse to zero on the total rank-two density stratum and on that stratum for one fixed two-plane. This follows from Sard applied to the two reading maps. Compactness of the pure-state parameter space guarantees a homotopy without pure zeros throughout these perturbations.

Let \(D\) be the space of all rank-two density solutions in the three-space, parameter retained. The smooth rank-two stratum has dimension seven, since it fibers over \(\mathrm{Gr}_2(\mathbb C^3)\) with positive definite density balls as fibers. Thus \(D\) is a smooth oriented four-manifold. It is compact because pure solutions are absent. The support map
\[
 q:D\longrightarrow\mathrm{Gr}_2(\mathbb C^3)\simeq\mathbb{CP}^2
\]
has the fixed two-plane as a regular value. The signed preimage count is the signed count of interior zeros of the fixed-plane density-ball family over the circle, up to one orientation sign. Indeed local product coordinates for the rank-two stratum consist of the support and the positive definite density matrix on it, with the latter three-space oriented by the connected unitary structure group. The zero count is precisely the boundary degree in question.

For a fixed parameter the feasible set of all density matrices is compact convex. If it has a positive definite point, it has affine dimension at least \(8-4=4\). Its relative boundary is exactly the rank-two solutions. A singular point cannot be interior because moving away from a positive definite point across it would violate positivity on its kernel. Thus this boundary is a sphere of dimension at least three. If there is no positive definite solution, any two solutions with different supports would average to one. Two different solutions on the same support would give a pure solution by extending their affine line to the boundary. Thus each nonempty fiber of \(D\) over the circle is a point or a sphere of dimension at least three. Proper base change or Vietoris–Begle over the closed semialgebraic image in the circle gives \(H^2(D;\mathbb Z)=0\). Hence \(q^*(h^2)=0\) for the hyperplane class and the degree is zero. This proves integral vanishing on every loop in \(E_2\).

## Chern classes on the compact space

Put \(C(t)=(1+kt)c_t(S)^{-5}\) with coefficients \(C_j\). This is the virtual cokernel class of the map \(S^{\oplus4}/K\to S^\perp\) of ranks seven and nine. On \(X^\circ\) its simple rank-drop locus is \(E_2\). In particular \([E_2]=C_3\) by the corank-one degeneracy formula. Equivalently, projectivize the rank-seven source, cut by the section of the rank-nine target tensored with the dual tautological line and integrate its top Chern class. The projective bundle formula gives the degree-three coefficient of the target Chern class divided by the source Chern class.

For the mod-two calculation,
\[
 C_3=a^3+k(a^2+b_2).
\]
The two identities \(\beta k=\beta a\) and \(\beta b_2=\beta a^2\) extend by injectivity in degrees three and five. Since \(\beta\) restricts to zero on \(E_2\), the projection formula gives \(\beta C_3=0\), hence \(\beta a^3=0\). The higher strata do not affect this calculation in degree seven.

In fact, on \(X^\circ\) every \(C_j\) for \(j\ge3\) restricts to zero on \(L\), where the cokernel has rank two. It therefore lies in the image of the Thom pushforward from \(E_2\). Projection gives \(\beta C_j=0\) integrally, using the integral lift of \(\beta\). No degeneracy formula is needed for this argument. Also \(\beta(C_1^2-4C_2)=0\) integrally on \(L\), since the cokernel is two copies of one line on the mixed-state hypersurface. This identity extends in degree five. Rationally set \(c=C_1/2\). Then
\[
 \beta(1+ct)^2 c_t(S)^5=\beta(1+kt)
\]
through degree four in the variable \(t\) on \(X^\circ\). The same regular-sequence computation as in the manuscript places every weight-six polynomial in \(a,b_2,c\) in the ideal of the three vanishing coefficients. It follows that \(\beta a^6=0\) rationally in degree thirteen on \(X^\circ\), hence on \(X\).

These identities give conditional tests on a compact smooth resolution. They do not prove any Lefschetz-type injectivity there.
