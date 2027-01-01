# Exact support and rounded-sweep geometry for the spindle conjecture

Companion to the [full spindle conjecture manuscript](https://github.com/blakestone-x/math/tree/86a1f8675260f86eb59696f789c71c699cead7ee), the Bezdek–Lángi–Naszódi Conjecture 3.15, source arXiv:2411.10302v2 equation (22). This package proves the underlying explicit support and ball-duality geometry and scalar derivative of the support-function sweep, not the full mixed-area first variation theorem.

For every real inner-product space, positive a,b with a²+b²=1, balanced finite unit contacts P, and Q=conv P, define r(v)=1−√(b²+v²), t(v)=v/√(b²+v²), and the literal union D_l of vQ+r(v)B over v∈[0,l].

- `sweep_exact`: the scalar maximum of vz+r(v) on [0,l] is attained; the closed formula is 1−b√(1−z²) if z≤t(l), and lz+r(l) otherwise. `terminal_sweep` gives source equation (22) at l=a.
- `sweep_derivative`: derivative exactly max(0,z−t(l)), including the switching point. `uniform_sweep_derivative`: quantified two-sided uniform derivative over every z∈[0,1], including all switching regimes, for l>0.
- `exact_lens_support`: actual inner-product support maximum of the antipodal lens, attained by explicit vectors, and sharp upper bound on bB∩(ap+B). This proves source (21), via a supporting-normal combination rather than axial slicing.
- `balanced_contact_radius` and `balanced_contact_cap`: actual balanced weighted unit contacts give all admissible centers norm≤b; maximizing contact exists, its scalar coordinate lies in [0,1], and the lens bound applies.
- `rounded_sweep_in_dual`: the actual rounded union lies in the unit-ball dual of the center intersection. This uses an independent simpler argument: for x with ||x||≤b and ||x−ap||≤1, weighted interpolation gives ||x−vp||²≤b²+v² for 0≤v≤a. Convexity extends it to q∈Q, and triangle inequality then gives ||x−(vq+w)||≤1 when ||w||≤r(v). No ball-duality summand theorem is assumed.
- `sweep_set_exact_support` and `balanced_sweep_support`: actual rounded union support is attained and equals the scalar sweep formula, for all 0≤l≤a.
- `antipodal_dual_exact_support`: actual ball dual of the literal antipodal lens has attained support equal to the terminal sweep evaluated at |⟪u,p⟫| for every unit direction. This proves the support-level antipodal identity without invoking a summand theorem.
- `radius_concavity`, `roundedSweep_convex`: actual radius concavity and convexity of the rounded union, so no abstract convex hull replacement assumption is needed.

The pinned Mathlib contains convex hulls, metric balls, and inner-product geometry, but not the mixed intrinsic-volume/area-measure package (Steiner polynomials, mixed-volume variation, weak continuity and locality) used in §2.2, or spherical integration/Voronoi decomposition in §2.3. Those parts and the final intrinsic-volume inequality (24) remain prose. No full spindle conjecture formalization is claimed.

## Reproduce

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The build checks source hashes, compiles nine separate modules with fresh outputs, and imports all endpoints in a separate Lean invocation. It compares 32 source and 32 fresh-import axiom reports, allowing only the standard axioms.
