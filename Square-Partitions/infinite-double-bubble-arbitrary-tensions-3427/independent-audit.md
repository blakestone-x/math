# Independent audit: infinite double bubble, asymmetric strict tensions

**2026-12-17.** Manuscript SHA-256
`1a429b5fbda9232215426698dd6e2cba6787371d29ce9ffeb37192a0023482cb`.

**Verdict:** PASS as an internal analytic check. The planar-growth
restriction from dimension eight upward is essential to the scope.

## Inputs

I checked the published [Bronsard–Novack text](https://ems.press/content/serial-article-files/51097),
especially Definitions 2.1–2.7, Theorems 2.1–2.2, Lemma 4.1
and Corollary 4.3, equation (4.22). The local comparison fixes
the extended global volume vector, not the volumes in the
comparison ball. With chamber order \((E,B,A)\), the three
strict triangle inequalities and positive weights required here
are sufficient for boundedness and the exterior expansion.
Equality of the finite-chamber tensions is a hypothesis of their
uniqueness theorem, not of those two supporting results. Their
planar growth is exactly \(t\omega_{n-1}\) in the normalization
of (2); their two-dimensional proof gives the consistent
half-space assignments at the two ends and equal ray heights.

I also checked the [Figalli–Maggi–Pratelli paper](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf),
Theorems 1.1, 2.3 and A.1. Use the interior of \(K\) in the open-body
convention; neither its support function nor its volume changes.
No central symmetry is needed. Their dimension-only quadratic
asymmetry estimate yields (5) at the stated scaling.

## Reconstruction

1. At height \(z\) the two squared-radius conditions differ by
   \(2(a+b)z=2tz\). Thus the first sphere is active below the
   rim plane, the second above it, regardless of the individual
   signs of \(a,b\). The weighted conormals cancel exactly. The
   unassigned supporting ball is strictly larger in each relevant
   support direction off the rim because the maximizing point of
   the active ball lies in the other ball's interior. This checks
   the overhanging cases without graph assumptions on the caps.
2. With phase flux coefficients \(t,b,0\) on \(A,E,B\), respectively,
   the coefficient of the outward \(E\) normal on \(EA\) is
   \(b-t=-a\), and on \(EB\) it is \(b\). The bottom flux is
   negative; the top and lateral fluxes vanish. Subtracting the
   resulting flux identity from energy recovers (4), with
   \(t(1-\nu_A\cdot e)=t|\nu_A-e|^2/2\) and the remaining
   support-function terms of the stated signs. The lens excess
   is supported on the closed lens including the deleted rim
   disk, not a larger cylindrical projection.
3. Above the bounded exterior graph and finite chamber, erasure
   of the wrong phase in a ball preserves both infinite volumes
   and compares its perimeter with the cut area. Ordinary
   isoperimetry after cutting gives the integrated lower density
   \(c r^n\). The fixed vertical core contributes at most order
   \(r\), ruling out density-one points arbitrarily high; the
   lower argument is identical with the phases reversed.
4. On the lateral sphere the radial term \(qR^{3-n}\) is constant
   and the dipole is exactly affine. Including both gives trace
   error \(O(R^{-(n-1)})\), and multiplying by the side's
   horizontal sphere area costs \(O(R^{-1})\). The slope-square
   area excess over the base disk is \(O(R^{-(n-1)})\).
   In dimension two both traces match exactly. In dimension
   three the radial term is constant, still harmless. The
   rotated lens has volume exactly \(V\), lies completely inside
   the fixed-height cylinders for large \(R\), and the changes
   to both infinite phases are compactly supported. A larger
   ball therefore allows exactly this comparison.
5. The nonnegative defects vanish by exhaustion. Off the
   translated convex body, horizontal derivatives of the phase
   indicator vanish. Almost every horizontal slice of the
   complement has all components reaching infinity, including
   both rays when the base dimension is one. The graph then fixes
   the two labels there. A difference between the exterior plane
   height and the rim height would reverse a neighbor on a
   positive-area strip of a cap, contradicting the strict support
   inequality. This determines the whole partition, not only the
   finite set.

This review does not resolve nonplanar high-dimensional ends or
assert external review, formal verification or priority.
