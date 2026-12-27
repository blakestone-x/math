# Full-dimensional convective fin with prescribed volume: unbounded positive inlet heat extraction even in a fixed box with fixed faces

Candidate mathematical theorem for independent cold audit, 2026-12-27. This is an obstruction for a constant-coefficient Robin cooling model, not a device design, heat transfer experiment, or patent claim.

## 1. Primary source and exact sign/scope

Gilles Marck, Grégoire Nadin and Yannick Privat, *What is the optimal shape of a fin for one dimensional heat conduction?*, SIAM J. Applied Mathematics 74(4) (2014)1194–1218, DOI 10.1137/130941377, arXiv:1310.2214v2 (https://arxiv.org/pdf/1310.2214v2). Their principal one-dimensional Sturm–Liouville model has already been solved by their Theorems 1–3 and is fully prior: under the volume constraint the positive inlet flux is unbounded, while under a lateral surface constraint it has a finite supremum and the specified cases have no maximizer. At the end of §4.3, printed pp.22–23, they explain that the one-dimensional hypothesis is questionable for their highly oscillating maximizing sequence and explicitly pose a more elaborated full-space model, Eq.(26):
\[
\Delta T=0\text{ in }\Omega,\quad
-k\partial_\nu T=h(T-T_\infty)\text{ on }\Gamma_{lat},
\quad T=T_d\text{ on }\Gamma_i,
\quad -k\partial_\nu T=h_r(T-T_\infty)\text{ on }\Gamma_o ,
\]
with outward normal, bounded simply connected fin, fixed inlet/outlet and prescribed volume or lateral surface as possible admissibility constraints. They state that the earlier one-dimensional techniques do not directly extend to this problem. Their Eq.(27) prints a minus outward-normal derivative integral over the inlet and describes it as a flux to maximize. With T_d>T_∞, this is the **outward signed flux**, namely minus the positive heat imported through the hot inlet. Their one-dimensional physical functional has the latter positive sign (−k times the longitudinal derivative at x=0, where inward longitudinal direction is opposite to outward normal). We explicitly prove unbounded positive inward heat flux, corresponding to the intended heat extraction objective and the magnitude of Eq.(27). With the literal signed formula and outward normal, our sequence tends to −∞ rather than +∞; we do not claim to solve maximization of that opposite signed objective or an accepted published erratum. We address the volume-constrained option only, not full area-constrained optimum or the variable coefficient one-dimensional questions.

Earlier related prior: F. Bobaru and S. Rachakonda, *Boundary layer in shape optimization of convective fins using a meshfree approach*, Int. J. Numer. Methods Eng. 60(7) (2004)1215–1236, DOI 10.1002/nme.1003, explicitly reports nonexistence for engineering fin-array optimization under an area constraint and introduces a thermal-boundary-layer nonoverlap condition. Their related *Optimal shape profiles for cooling fins of high and low conductivity*, Int. J. Heat Mass Transfer 47 (2004)4953–4966, DOI 10.1016/j.ijheatmasstransfer.2004.06.013, studies 2D cross-sections of arrays with a model for the third dimension. This earlier nonexistence concept and modeling limitation are explicitly credited. The full 2004 first paper was not accessible in the normal publisher search; its abstract and author publication listing were inspected. No first claim for unbounded fin-array behavior or use of physical boundary-layer constraints. The exact theorem below is for a complete Laplace equation on a connected full-dimensional solid with fixed entire inlet/outlet faces, exact total solid volume, fixed bounding box, and constant positive Robin coefficient on all other exposed surfaces. It uses a direct variational lower bound, not a slender-fin approximation.

## 2. Theorem

For every spatial dimension d≥2, fix the unit box B=(0,1)^{d-1}×(0,1), with axial coordinate z, and fixed inlet and outlet relatively open faces
\[
\Gamma_i=(0,1)^{d-1}\times\{0\},\qquad
\Gamma_o=(0,1)^{d-1}\times\{1\}.
\]
Fix any target solid volume V in (0,1), conductivity k>0, lateral coefficient h>0, outlet coefficient h_r≥0, and excess temperature ΔT=T_d−T_∞>0. Consider bounded simply connected Lipschitz domains Ω⊂B whose boundary contains these entire faces (up to their boundaries of codimension two) and with exactly |Ω|=V. All remaining boundary is lateral, with coefficient h. The admissible set has no uniform feature size, surface-area bound or uniform Lipschitz constant.

Let T solve the full mixed Laplace model above in the weak variational sense. Write Q_in for positive heat imported through Γ_i, equivalently the total Robin heat exported elsewhere. Then
\[
\sup_{\Omega}Q_{in}(\Omega)=+\infty.
\tag{1}
\]
In fact there are explicit simply connected polyhedral Lipschitz domains Ω_r of exact volume V, all in the fixed box with unchanged faces, for which
\[
c\,\Delta T\,r^{-1/2}\le Q_{in}(\Omega_r)\le C\,\Delta T\,r^{-1/2}
\tag{2}
\]
for all sufficiently small r>0, with c,C positive constants depending only on d,V,k,h,h_r and the fixed auxiliary geometry. Thus no finite optimizing shape exists for this version of the full-dimensional volume-only problem, even though each individual domain has finite flux. No assertion of arbitrary fixed-face geometry or smoothness beyond Lipschitz is necessary. The theorem includes the source's spatial dimension three.

## 3. Exact variational identity and sign

Put u=(T−T_∞)/ΔT. The normalized solution uniquely minimizes
\[
\mathcal E_\Omega(w)=k\int_\Omega|\nabla w|^2
 +h\int_{\Gamma_{lat}}w^2+h_r\int_{\Gamma_o}w^2
\tag{3}
\]
over w∈H¹(Ω) with trace w=1 on Γ_i. The affine set nonempty (constant one) and its homogeneous difference space satisfies a Poincaré inequality for each connected bounded Lipschitz Ω with positive-area Dirichlet face. The quadratic form is coercive there, so existence and uniqueness follow by direct minimization; Euler variation gives exactly Δu=0 with the stipulated mixed boundary conditions. Clipping to [0,1] does not increase energy and preserves trace, so uniqueness yields 0≤u≤1. No domain-uniform coercivity constant needed.

Taking w=u−1 as homogeneous weak test gives
\[
\mathcal E_\Omega(u)=h\int_{\Gamma_{lat}}u+h_r\int_{\Gamma_o}u.
\tag{4}
\]
The right-hand side is total normalized heat exported through Robin surfaces. Its equality to k∫_{Γ_i}∂_νu follows from conservation in the weak Green formula (take constant one; the conormal inlet total is defined by this balance), so
\[
Q_{in}(\Omega)=\Delta T\min_{w|_{\Gamma_i}=1}\mathcal E_\Omega(w)
= k\int_{\Gamma_i}\partial_\nu T.
\tag{5}
\]
This is positive inward flux at the hot inlet, consistent with positive exported heat. The last boundary integral may be interpreted as a total conormal pairing rather than assuming pointwise C¹ regularity across mixed corners. For reference the printed Eq.(27) with ν outward has the opposite sign. For each finite Lipschitz polyhedron the energy is finite (test w=1), so the supremum's infinitude really implies nonattainment.

## 4. Exact-volume geometry inside the fixed box

Let D=(0,1)^{d-1}. Choose a fixed open axis-aligned cube T_0 compactly contained in D and of (d−1)-volume τ∈(0,V/2). Choose a second fixed open cube A compactly contained in D with closure disjoint from closure of T_0; its side length a>0 fixed. For small r>0 construct inside A a grid of disjoint open (d−1)-dimensional cubes Q_j of side r, separated by at least r, with closures inside A. For example take a grid of cells of side 3r inside A and place the r-cube centrally in each. Their number N_r obeys c_A r^{-(d−1)}≤N_r≤C_A r^{-(d−1)} as r→0, and all are separated from T_0 and outer lateral faces. Set base slab thickness δ=r and finger height L=√r (coordinates have been nondimensionalized by fixed box length one).

The domain is the open union of:
* the full bottom slab D×(0,δ);
* the full-height trunk T_0×(0,1);
* each finger Q_j×(δ/2,δ+L), overlapping the base but with all its upper sides and tip exposed to the ambient;
* a full top cap D×(1−b_r,1), where
\[
b_r=\frac{V-\tau-(1-\tau)\delta-N_r r^{d-1}L}{1-\tau}.
\tag{6}
\]
Since N_r r^{d−1} is bounded, numerator tends V−τ>0. Thus b_r→(V−τ)/(1−τ) strictly between zero and one. For small r, δ+L<1−b_r so that fingers do not meet the top cap. The trunk is horizontally disjoint from all fingers; base/cap separated. By overlap subtraction the union has volume
\[
\delta+b_r+\tau(1-\delta-b_r)+N_r r^{d-1}L
=V
\]
exactly. The overlap of each finger with the base below δ is correctly excluded from its added volume. Inlet and outlet entire faces do not vary with r.

For each r these are finitely many open rectangles/cubes and their products, attached along full-dimensional overlaps. All are convex; the nonempty overlap pattern is a tree (bottom slab attached to trunk and each finger, trunk attached to top cap, no other intersections). By elementary repeated van Kampen union theorem (nonempty connected intersections of contractible open sets) the union is connected and simply connected; alternatively the convex-cover nerve is a tree and the union is contractible. Its boundary is a finite orthogonal polyhedron with right/reentrant corners. It is Lipschitz: away from the finitely many junction edge/vertex types it is a flat face or ordinary convex box corner. At a finger-base junction the local domain, up to a rigid coordinate reflection, is the union of the half-space z<δ and a coordinate orthant extending above δ; it is monotone in a direction pointing downward and into the orthant, with each participating planar face transverse to that direction. Consequently its local boundary is a Lipschitz graph in that direction. The trunk-base and trunk-cap junctions have identical local structure with the appropriate reflection. Disjoint positive gaps between all finger/trunk closures prevent intersecting reentrant junctions or touching corners. At outer base or cap edges the local geometry is just that of a box. Thus there are no hidden holes or self-intersections, and no uniform Lipschitz radius is claimed as r shrinks.

Each column C_j=Q_j×(0,δ+L) lies fully inside Ω_r (bottom part in the slab). Its bottom face is a subset of the fixed inlet, its sides above δ are real lateral Robin boundary, and its sides below δ are artificial interior cuts. The interiors of these columns and their exposed boundary side patches are pairwise disjoint. This gives an energy lower bound by restricting to columns and discarding every other nonnegative term. There is no artificial boundary condition imposed on the original solution: in the lower bound its trace on cut sides is simply unrestricted.

## 5. Full-dimensional energy lower bound

For any f∈H¹(Q_j), the elementary one-coordinate trace inequality is
\[
\int_{Q_j}|f|^2\le 2r\int_{F_j}|f|^2+2r^2\int_{Q_j}|\partial_{y_1}f|^2,
\tag{7}
\]
where F_j is one lateral face of Q_j. To prove it, write f(y_1,y')=f(0,y')+∫_0^{y_1}∂_{y_1}f, use |a+b|²≤2|a|²+2|b|² and Cauchy–Schwarz, integrate the first coordinate over [0,r], and then over the other coordinates. Density extends to H¹; for d=2 the cross section is an interval and F_j a point with the usual counting boundary measure. Thus for r≤k/h,
\[
k\int_{Q_j}|\nabla_y f|^2+h\int_{\partial Q_j}f^2
\ge \frac{h}{2r}\int_{Q_j}f^2.
\tag{8}
\]
This is a genuine transverse Robin coercivity inequality, uniform in r after scaling. It does not assume cross-sectional constancy of temperature.

For any competitor w in (3), let its column cross-section mean be
\[
m_j(z)=r^{-(d-1)}\int_{Q_j}w(y,z)dy .
\]
Then m_j∈H¹(0,δ+L) and m_j(0)=1 in trace sense. By Fubini and Jensen, axial gradient energy is at least k r^{d-1}∫|m_j'|². Apply (8) to slices for a.e. z>δ, where columns' sides are actual exposed Robin boundary. The original energy on each column plus its exposed lateral sides is at least
\[
r^{d-1}\left[k\int_0^{\delta+L}|m_j'|^2dz
+\frac{h}{2r}\int_\delta^{\delta+L}|m_j|^2dz\right].
\tag{9}
\]
For d≥2 the slice and trace identities follow first for smooth functions on the product box, then H¹ approximation and the bounded trace map; no extra PDE regularity is required. Discarding the tip Robin contribution, all non-column boundary/volume terms and any internal-cut side terms is safe since all true energy terms nonnegative.

The bracket in (9) is bounded below by c_0 r^(-1/2) uniformly over all m with m(0)=1. Indeed use the continuous one-dimensional representative of H¹. If at any z in [δ,δ+L] one has |m(z)|≤1/2, then |m(z)−1|≥1/2 and integral Cauchy–Schwarz implies ∫_0^{δ+L}|m'|²≥1/[4(δ+L)]≥1/(8√r) for r≤1. Otherwise |m|>1/2 throughout that interval, so its reaction integral term is at least h L/(8r)=h/(8√r). This covers both cases with c_0=min(k,h)/8. Therefore each column contributes at least c_0 r^{d-3/2}. Summing over N_r≥c_A r^{-(d−1)} disjoint columns yields
\[
\mathcal E_{\Omega_r}(w)\ge c_A c_0 r^{-1/2}
\]
for every admissible w, hence for its minimizer. Equation (5) proves the lower bound in (2) and unboundedness (1). The proof applies without axial symmetry, minimum fin thickness or any one-dimensional approximation. The many fingers approach zero total added volume (order √r) while their surface terms and total heat extraction diverge.

## 6. Matching order within this constructed sequence

For an upper bound on this explicit family only, take competitor w_r(y,z)=(1−z/L)_+ with L=√r. This is an admissible Lipschitz trial function, equal to one on Γ_i. Its gradient has norm ≤1/L and is supported in z<L, a region of volume ≤L (unit cross-section), so gradient energy ≤k/L. For small r the top cap is disjoint from z<L and outlet z=1 has zero trial trace. Exposed base-top horizontal ledges at z=δ contribute at most their projected area one, times h, and side faces of base slab at outer box at most C_d δ. Each finger has d−1 dimensional side measure 2(d−1)r^{d−2}L; its tip may be ignored since top height δ+L>L and trace zero. Summing the lateral finger measures gives ≤C N_r r^{d−2}L≤C L/r=C r^(-1/2). The trunk has fixed cross section, and its sides within z<L have area at most C L; any part above contributes zero. All exposed lateral portions below L are among these pieces. Thus the Robin term is at most C h(1+r^(-1/2)), and min energy ≤E(w_r)≤C'r^(-1/2). This gives the upper bound in (2). It does not assert a uniform bound in terms of any canonical smallest feature size for arbitrary shapes.

For comparison, at a fixed finite lateral surface budget S, (4) and 0≤u≤1 immediately give Q_in≤ΔT(h S+h_r|Γ_o|); our sequence does not have a fixed surface budget, and this trivial bound is explicitly not an exact area-constrained optimization theorem. In physical models where the ambient flow, local convection coefficient, boundary-layer interaction or minimum feature length changes with geometry, the constant positive h assumption can fail badly. The theorem illustrates the mathematical ill-posedness of carrying a fixed positive Robin coefficient across an unrestricted geometric refinement, not unlimited achievable engineering performance.

## 7. Prior and disposition

The exact repository source ID 1310.2214 returned no result before investment. Direct author publication list (Yannick Privat's public page https://yannick-privat.perso.math.cnrs.fr/publi.html) and targeted recent source/title/author/3D-volume/inlet-flux queries did not identify an exact earlier mathematical theorem with these fixed-face, fixed-box, simply connected, exact-volume hypotheses. Indexed aiXiv/LeftToSolve/Hexagon/SauersML/Zenodo exact source queries no match in inspected results. Negative priority remains provisional; the 2004 related nonexistence work explicitly credited above has uninspected full text, so do not make a first nonexistence or first true-dimensional claim until further prior review. The 2021 Alexandersen–Sigmund et al. fin revisitation arXiv:2012.04310 refers to the established 1D oscillating-design pathology and uses a model with simplified surface term; this is distinct from the exact full-dimensional energy inequality here. No hardware or physical validation claim, no area-constrained optimum, and no accepted erratum claim. Independent mathematical and source audits required prior to any release.
