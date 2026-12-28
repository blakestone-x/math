# Lean: actual weighted normalized one-dimensional finite-volume CDI, exact mesh-uniform gain

Extends unchanged MeshCDI proof (actual all-positive unweighted Bregman boundary coercivity, manuscript Eq5) to the actual weighted finite-volume source. Source Maas–Matthes *Long-Time Behavior of a Finite Volume Discretization for a Fourth Order Diffusion Equation*, arXiv1505.03178v2 §4.4.2; audited research manuscript `Maas-Matthes-QDD-AllFixedBoxes-AllMeshSizes-FullyDiscrete-Uniform-Additive-CDI-Boundary-Gain-WeightedLogSlope-Jensen-Poincare-Companion-20261229.md` Eqs1,3–5.

## Exact formal scope
The new `WeightedCDI.actual_unit_interval_cell_average_CDI` theorem proves the actual normalized 1D finite-volume Fisher dissipation inequality on [0,1], for all N=n+1≥2 equally sized cells, h=1/(n+1), arbitrary positive displayed f (normalization not needed by homogeneity), real potential V continuous on [0,1] with V(x)−λx²/2 convex, λ≥0, and bounds lo≤V(x)≤hi. Smooth C² potentials with V''≥λ are included by the standard strong-convexity implication (this implication itself is not a new theorem here). Exact averaged potential Vh_j=(1/h)∫_0^h V(jh+x)dx and source rates use exp of adjacent differences; normalized equilibrium mass is explicitly defined and sums to one. The new module proves discrete strong convexity of these actual cell averages by midpoint convexity integrated over the common relative coordinate, and bounds their oscillation.

Let t=1−exp(−λ h²/2), O=hi−lo, a_j=right rate with zero at right endpoint, b_j=left rate zero at left, c_j=π_j a_j=π_(j+1)b_(j+1), I=Σ c_jΨ(f_j,f_(j+1)), L the actual backward finite-volume generator. The exact local derivative theorem `actual_Fisher_derivative` identifies the negative directional derivative of I along f+z Lf with `rawJ`. The theorem proves
`(4*t/h^2 + exp(-3*O/2-lam/2)/1458) * I ≤ rawJ`.
This is precisely J≥2(λ^h+δ)I, λ^h=2h^-2t, δ=exp(−3O/2−λ/2)/2916 from the paper, for the actual 1D normalized finite-volume model. The positive δ does not depend on N.

Substantive checked mechanisms:
- Geometric log mean bound via real sinh inequality, exact Ψ·√xy≤(x−y)² and nonnegativity; local coalescence term for rates a b=h^-4 and γ=t a+g, η=t b+e, nonnegative g,e, is ≥(4t/h²+g+e)Ψ.
- Actual finite rate generator; gradient pair formulas; local edge identity and signed adjacent shift pairing by detailed balance. `actual_weighted_edge_identity` exactly expresses J as sum over adjacent edge pairs of weighted forward/reverse Bregman terms plus actual per-edge coalescences. `actual_Fisher_derivative` explicitly computes real directional derivative, not a presumed dissipation equality.
- Weighted residual lower retains both endpoint excess penalties and all pair terms; for N=2 both on sole edge. Actual imported `MeshCDI.actual_all_positive_path_coercivity` gives the 1458 constant. Generic weighted CDI bound includes a coefficient q/(1458N²C) where q controls shift and boundary excess coefficients and C upper-bounds conductance.
- Exact exponential rates, product and reversibility, source curvature inequalities, source bounds on conductance and shifts, endpoint excess equality and exp(−λ h²/2) lower factor. Exact cancellation via h=1/N and normalization yields exp(−3O/2−λ/2)/1458.
- Actual cell integrals, midpoint strong convexity and potential range passed into the source coefficient theorem.

The source's arbitrary-dimensional product tensorization, fully discrete Euler and global-in-time flow transfer, continuum PDE and geometric conclusions remain mathematically audited prose, not part of this Lean module. The exact positive 1D weighted CDI is stronger than just a central unweighted estimate and is the load-bearing input to source tensorization. Independently, TwoCellQDD Lean proves actual spectral-gap replacement counterexample; it is not an imported dependency here.

## Reproduce and exact receipt
Use unchanged previously frozen MeshCDI.lean (26840 bytes SHA256 fbe0180227f5030126e0571f0f36b0c251507f73ccf1cd986c781172ad85f1b9), plus these new exact files in the same directory:
- WeightedCDI.lean 31830 bytes SHA256 bee66dd1b545727d3d31d92c82d8f489fc6e1c3db47f3bc6aa5822d20927cce0.
- Check.lean 5783 bytes SHA256 bddc8bd9aa99a5e56ae5ac5ec68396eb674109956aafd100fbe4c6a0e68526b1.
- build.sh 1643 bytes SHA256 24749a659f3c906f18fcf97e6040b4327c9a14fcbb86f4a7ba433e5ccbe5bbe0.

Pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and eight transitive git pins in wrapper. With pinned checkout and prebuilt dependency artifacts, set LEAN_BIN to pinned executable and WEIGHTEDCDI_DEPS to .lake/packages directory including mathlib; run `bash build.sh`. Compiles base MeshCDI and new WeightedCDI proof objects in a fresh directory, then separate Check importer.

Author actual combined clean build EXIT0, fresh object directory /tmp/weighted-cdi-build.XEi7cu, 74 distinct theorems (36 previous +38 new), 148 axiom reports all exactly {propext, Classical.choice, Quot.sound}, zero warnings/errors/admissions. Log SHA256 4ab5d2ed7aaeb50dd50ba2d46c998715e9a318ab389dde27a37df050ea2bf626. Local pinned replay, not public CI or external acceptance. Independent root replay pending. No public edits or external communications by authoring lane.

## Independent fresh-object replay, 28 December 2026

Exact input hashes matched, including unchanged 36-declaration MeshCDI dependency. Pinned Lean 4.30.0-rc1; fresh object and separate combined importer all exited 0. 38 new weighted statements, 74 distinct total, 148 standard-only axiom reports [propext, Classical.choice, Quot.sound]; zero warnings, errors, sorry, admissions or additional axioms. Exact base log SHA 4d663d81fbb979c4673a419a042b19a27de13a7a4e1d8f0135767a7bb9d7aab2, weighted log d82d9adfa30e61a3572a97743d3d5b7370580df2d7fff243d40ee58589937fc0, importer log 7fe696ab564550850fab10c302c892bbc4fb981dba6d9aaa8fa1a127a5dcefd7. [Base](base.log) · [Weighted](weighted.log) · [Importer](importer.log). Actual normalized one-dimensional finite-volume CDI and integral cell-average curvature are kernel checked, not merely conditional constants. General product tensorization, global flow and implicit Euler transfer are not claimed formalized by this module. Local pinned replay, not public CI or independent human acceptance.
