# Review record · 20 December 2026

The [original release](https://github.com/blakestone-x/math/commit/e5d041fa6fed0925dcc74f94ce8c8b427d066673) left three principal questions. This follow-up offers candidate answers. See the [24-page paper](Black-hole-optics-extensions.pdf) for the claims with their full hypotheses, and page 24 for related work. Each construction uses classical free electromagnetic probes on a fixed four-dimensional background.

## 1. Can the collisionless matter be smooth?

[Sections 1 and 2](source/smooth_pair.tex) propose that every finite area ratio is possible with nonnegative, smooth distributions of neutral unit-mass particles, compactly supported on static slices. The measured mass includes the shells. All comparisons of free electromagnetic fields place the sources and detectors in a common exterior.

Two narrow bands of particle orbits allow independent changes to density and radial pressure. An iteration on shrinking widths uses an adjoint and a contraction at low frequencies to recover the exact desired moments. A signed correction fits within a positive population for a sufficiently small conformal deformation. The convergence argument requires both a polynomial bound on high derivatives and faster-than-polynomial decay of the error. For derivative order j the estimate in the paper uses initial Sobolev order 22 + 10j.

A [second shell](source/smooth_amplification.tex) lets each copy fit in the vacuum region of the preceding block. The lapse in the overlap must be matched with the same time change for both geometries. Individual shell factors multiply. A finite number of shells suffices for each finite contrast. The proof gives no realistic shell count, microscopic cutoff or uniform control of curvature as the contrast grows.

## 2. Can any finite scalar sample list be matched at unbounded contrast?

Yes in the separate prescribed-stress construction, subject to review. The first manuscript had a local argument for exact matching and a distinct high-contrast argument for approximate matching. A maximal-rank argument combines them. A stronger [control lemma](source/control.tex) gives an open set of common scalar data.

The [matched-temperature version](source/matching.tex) fixes the mass, the Schwarzschild value of surface gravity, the shadow edge and returning rays for observers outside the outer photon sphere. Equality of all Maxwell waves is between the two shell systems only. Exact scalar data are common for the selected pairs. The cutoff estimate compares those two systems for a finite range of angular degrees. The proof fixes scalar readings along a subsequence of shell lengths. It allows different electromagnetic responses between different pairs.

An earlier idea of taking a direct limit of the inner transfer matrix fails to control the long propagation phases at fixed temperature. The argument uses compactness and passes to a subsequence. The inner photon sphere also prevents a general claim about returning rays for observers inside 3M.

## 3. Can the horizons rotate?

[Section 5](source/rotating.tex) attaches genuine Kerr regions at both ends of a smooth anisotropic shell. One must estimate the change of normal stress at the vanishing-density edge by the local mass difference, since a bound by density alone is too weak. The total angular momentum and horizon angular momentum are distinct. The paired geometries have equal total angular momentum and different horizon angular momenta.

The returning-ray construction permits fixed positive surface gravity across the sequence. A separate construction matches both the Kerr temperature and angular velocity at the observed total mass and angular momentum, with no claim of returning-ray agreement in that variant. Neither claims all waves agree with a pure Kerr black hole.

## Evidence and limitations

All review so far is internal and AI-assisted. The mathematical arguments still need scrutiny by independent specialists in general relativity, kinetic theory and inverse scattering.

* The reservoir shell integration gave mass 0.596127 and y(6) = −0.112086 at order 96, preserving a vacuum overlap in this diagnostic.
* In the moment check a direct comparison to the orbital potential caught a mistaken algebraic factor in the initial test implementation. The corrected formula in the script and on page 6 uses numerator (r−2)c−4r. The proof defines the factor by a difference quotient. The maximum matrix error falls from 5.36 × 10⁻⁵ to 8.38 × 10⁻⁷ as width falls by a factor of eight.
* The four-mode test has 13 independent rows at sampled resolutions, with the smallest row-normalized singular value about 3.31 × 10⁻⁵ on the finest grid. This suggests conditioning problems even where exact local inversion is possible.
* The rotation program passed 7 second derivative tests, 28 polarized first derivative tests and 243 rational null tangency examples.
* Both scripts reproduced their saved results. Rebuilding the manuscript in a clean directory reproduced text and rendered pages for all 24 pages.

## Best next test

Try to falsify Theorem 2.1 by testing dynamical stability of its individual components. The stable circular-orbit condition is a property of a one-particle effective potential. It gives no proof of collective Einstein–Vlasov stability. Examine radial perturbations of the reservoir, then transmission across the joins, then nonradial modes. A demonstrated growing mode would be a substantive physical limitation. In parallel, check whether a gravitational perturbation coupled to matter can separate every optically indistinguishable pair in a specified model. Keep the microscopic and effective-stress questions separate.
