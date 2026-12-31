# Actual secant directions and absolute scalar tomography for fixed Hermitian spectra

This is a companion to [exact generic spectral-orbit tomography](https://github.com/blakestone-x/math/tree/28493fcae0ddebfa2d5f93d21e9c5ae020b1a9a4/Metric-Geometry/Kelvin-Lv-Lei-Hu-Projective-Proper-Open-Balls-Exact-Metric-Dimension-20261231/Exact-Generic-Hermitian-Spectral-Orbit-Secants-All-Grassmann-Thresholds). It addresses absolute linear measurement minima rather than generic thresholds.

For a fixed Hermitian spectrum of size M over the real, complex or quaternionic field, let w be the real dimension of the ambient Hermitian matrix space, i.e. M + l M(M−1)/2 for l = 1, 2, or 4. The manuscript proves:

- Actual normalized secants form a closed set, exactly the union of the unit tangent directions of the orbit. Equivalently, a unit traceless matrix must have zero compression to every subspace of some orthogonal decomposition with the prescribed multiplicities. Injectivity, inverse-Lipschitz stability and injectivity of every tangent derivative are equivalent for scalar linear measurements.
- A simple signal spectrum admits every trace-free direction as an actual difference; indeed the difference set contains the Frobenius ball of radius 2g/√M, where g is the smallest consecutive gap. Exactly w−1 scalar measurements are required.
- Every nonconstant repeated spectrum admits at least a one-dimensional invisible subspace disjoint from actual secants and therefore admits w−2 stable scalar measurements even with independently prescribed nonconstant measurement spectra.
- When there is just one repeated eigenvalue of multiplicity p and all other eigenvalues are simple, the secant directions are exactly the traceless unit matrices with positive and negative inertia each at most M−p. If p ≤ ceil(M/2), the absolute minimum is exactly w−2, with the same prescribed-spectrum flexibility. A numerical optimum is not asserted for larger repeated multiplicity.

Both the direct Horn-inequality argument and a separate real-symmetric eigenvalue implicit-function argument for the simple spectrum are included. The general tangent characterization and exact inertia result are proved analytically, not by numerical sampling.

The underlying classical Horn spectral-sum theorem, Schur–Horn theorem, older orbital convolution and constrained tomography literature are explicitly credited; the simple-spectrum full ball is a classical-theorem consequence, not a priority claim. The central null-span argument for prescribed measurement spectra is from the pinned companion above. No claim is made for nonlinear or multicopy measurements, jointly constrained measurement batches, or the geodesic metric of general Grassmannians. Distances used here are Frobenius/chordal.

See `paper.tex` for the proof and `VERIFICATION.md` for the scope and review record.
